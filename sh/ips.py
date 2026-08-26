import os
import platform
import subprocess
import tkinter as tk
from tkinter import ttk
from concurrent.futures import ThreadPoolExecutor
import paramiko

# --- CONFIGURAÇÕES DE ACESSO SSH (MobaXterm) ---
IP_DO_SERVIDOR = "192.168.212.21"
USUARIO_LINUX  = "pi"
SENHA_LINUX    = "SemParar"
CAMINHO_ARQUIVO = "/var/SuperService/SuperService.ini"


def ping_rapido(ip):
    """Realiza um ping único e rápido para validação de presença na rede"""
    sistema = platform.system().lower()
    suprimir = None
    if sistema == "windows":
        suprimir = subprocess.STARTUPINFO()
        suprimir.dwFlags |= subprocess.STARTF_USESHOWWINDOW
        suprimir.wShowWindow = subprocess.SW_HIDE
        cmd = ["ping", "-n", "1", "-w", "500", ip]
    else:
        cmd = ["ping", "-c", "1", "-W", "1", ip]
        
    res = subprocess.run(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, startupinfo=suprimir)
    return res.returncode == 0


def extrair_ips_do_servidor_linux(ip_servidor, usuario, senha, caminho_arquivo_linux):
    """Conecta via SSH e extrai puramente o IP do concentrador do arquivo .ini"""
    ip_concentrador = None
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        print(f"Conectando ao servidor {ip_servidor} via SSH...")
        ssh.connect(hostname=ip_servidor, username=usuario, password=senha, timeout=5)
        
        comando = f"echo '{senha}' | sudo -S cat {caminho_arquivo_linux}"
        stdin, stdout, stderr = ssh.exec_command(comando)
        conteudo_arquivo = stdout.read().decode('utf-8')
        
        encontrou_secao = False
        for linha in conteudo_arquivo.splitlines():
            linha_limpa = linha.strip()
            if not linha_limpa:
                continue
            if "DISPOSITIVOS" in linha_limpa.upper():
                encontrou_secao = True
                continue
            if encontrou_secao:
                if linha_limpa.startswith("["):
                    break
                if linha_limpa.startswith(("#", ";")):
                    continue
                if "," in linha_limpa:
                    partes = linha_limpa.split(",")
                    if len(partes) >= 3:
                        bloco = partes[2].strip()
                        ip_puro = bloco.split(":")[0] if ":" in bloco else bloco
                        ip_concentrador = ip_puro.strip()
                        print(f"[SSH] Concentrador Encontrado: {ip_concentrador}")
                        break
    except Exception as e:
        print(f"Aviso: Não foi possível obter o Concentrador via SSH ({e}).")
    finally:
        ssh.close()
        
    return ip_concentrador


def construir_estrutura_dinamica():
    """Varre do IP .21 ao .39 e mapeia exatamente o padrão do usuário"""
    print("Iniciando varredura inicial de NUCs ativos (.21 até .39)...")
    
    estrutura = {}
    
    # 1. Checagem das NUCs de 192.168.212.21 até 192.168.212.39
    for final in range(21, 40):
        ip_nuc = f"192.168.212.{final}"
        
        if ping_rapido(ip_nuc):
            print(f"[ONLINE] NUC encontrada no IP: {ip_nuc}")
            nome_nuc = f"NUC {final}"
            
            # DIGITO FINAL DO IP DA NUC (Ex: 21 -> 1 | 23 -> 3 | 25 -> 5)
            d1 = final % 10
            d2 = d1 + 1
            
            # Pop segue o mesmo final da NUC (Ex: NUC 21 -> Pop 11)
            pop_final = final - 10
            
            # Mapeamento dinâmico sem erros
            estrutura[nome_nuc] = {
                "Nuc": ip_nuc,
                "Pop": f"192.168.212.{pop_final}",
                f"Câmera {d1}": f"192.168.212.4{d1}",
                f"Câmera {d2}": f"192.168.212.4{d2}",
                f"Antena {d1}": f"192.168.212.8{d1}",
                f"Antena {d2}": f"192.168.212.8{d2}"
            }

    # 2. Construção da Seção TOOLS
    ip_concentrador = extrair_ips_do_servidor_linux(IP_DO_SERVIDOR, USUARIO_LINUX, SENHA_LINUX, CAMINHO_ARQUIVO)
    
    estrutura["TOOLS"] = {
        "Impressora": "192.168.212.90",
        "Hongdian": "192.168.212.1",
        "DNS Padrão": "8.8.8.8",
        "DNS Secundário": "8.8.4.4"
    }
    
    if ip_concentrador:
        estrutura["TOOLS"]["Concentrador"] = ip_concentrador

    return estrutura


# Executa a montagem prévia da rede
estrutura_rede = construir_estrutura_dinamica()

# Unifica lista global para o motor de ping contínuo
todos_os_ips = []
for tabela, dispositivos in estrutura_rede.items():
    for nome, ip in dispositivos.items():
        if ip not in todos_os_ips:
            todos_os_ips.append(ip)


class MonitorRedeApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Painel de Diagnóstico de Rede")
        self.root.geometry("1000x700")
        self.root.configure(bg="#1e1e1e")
        
        titulo = tk.Label(
            root, text="STATUS DA REDE EM TEMPO REAL", 
            font=("Helvetica", 14, "bold"), fg="#ffffff", bg="#1e1e1e", pady=10
        )
        titulo.pack()

        # --- SCROLL SYSTEM PARA TABELAS ---
        canvas_container = tk.Frame(root, bg="#1e1e1e")
        canvas_container.pack(fill="both", expand=True, padx=10, pady=5)

        self.canvas = tk.Canvas(canvas_container, bg="#1e1e1e", highlightthickness=0)
        self.canvas.pack(side="left", fill="both", expand=True)

        scrollbar = ttk.Scrollbar(canvas_container, orient="vertical", command=self.canvas.yview)
        scrollbar.pack(side="right", fill="y")

        self.canvas.configure(yscrollcommand=scrollbar.set)
        
        self.scrollable_frame = tk.Frame(self.canvas, bg="#1e1e1e")
        self.canvas_window = self.canvas.create_window((0, 0), window=self.scrollable_frame, anchor="nw")

        self.scrollable_frame.bind("<Configure>", self.ajustar_scroll)
        self.canvas.bind("<Configure>", self.ajustar_largura_janela)
        self.root.bind_all("<MouseWheel>", self._on_mousewheel)

        # --- CARDS DE DISPOSITIVOS ---
        tables_wrapper = tk.Frame(self.scrollable_frame, bg="#1e1e1e")
        tables_wrapper.pack(fill="both", expand=True, padx=10)

        self.cards = {}

        for titulo_tabela, dispositivos in estrutura_rede.items():
            tabela_frame = tk.Frame(tables_wrapper, bg="#1e1e1e")
            tabela_frame.pack(side="left", fill="both", expand=True, padx=10)

            cor_titulo = "#f39c12" if titulo_tabela == "TOOLS" else "#3498db"
            lbl_titulo = tk.Label(tabela_frame, text=titulo_tabela, font=("Helvetica", 12, "bold"), fg=cor_titulo, bg="#1e1e1e", anchor="w")
            lbl_titulo.pack(fill="x", pady=(5, 10))

            for nome_dispositivo, ip in dispositivos.items():
                card = tk.Frame(tabela_frame, bg="#2d2d2d", height=48, bd=1, relief="flat")
                card.pack(fill="x", pady=3, ipady=2)
                card.pack_propagate(False)

                canvas_status = tk.Canvas(card, width=14, height=14, bg="#2d2d2d", highlightthickness=0)
                canvas_status.pack(side="left", padx=8)
                circulo = canvas_status.create_oval(2, 2, 12, 12, fill="#888888")

                text_frame = tk.Frame(card, bg="#2d2d2d")
                text_frame.pack(side="left", fill="both", expand=True, pady=2)

                lbl_nome = tk.Label(text_frame, text=nome_dispositivo, font=("Helvetica", 9, "bold"), fg="#ffffff", bg="#2d2d2d", anchor="w")
                lbl_nome.pack(fill="x")

                lbl_ip = tk.Label(text_frame, text=ip, font=("Consolas", 8), fg="#aaaaaa", bg="#2d2d2d", anchor="w")
                lbl_ip.pack(fill="x")

                label_status = tk.Label(card, text="...", font=("Helvetica", 8, "italic"), fg="#888888", bg="#2d2d2d")
                label_status.pack(side="right", padx=8)

                if ip not in self.cards:
                    self.cards[ip] = []
                
                self.cards[ip].append({
                    "canvas": canvas_status,
                    "circulo": circulo,
                    "status": label_status
                })

        # --- SEÇÃO INFERIOR: TABELA ARP ---
        arp_container = tk.LabelFrame(root, text=" Tabela ARP da Rede (arp -a) ", font=("Helvetica", 10, "bold"), fg="#3498db", bg="#1e1e1e", padx=5, pady=5)
        arp_container.pack(fill="x", padx=15, pady=10)

        self.txt_arp = tk.Text(arp_container, height=6, bg="#111111", fg="#00ff00", font=("Consolas", 9), bd=0)
        self.txt_arp.pack(fill="both", expand=True)

        self.atualizar_painel()
        self.atualizar_tabela_arp()

    def ajustar_scroll(self, event):
        self.canvas.configure(scrollregion=self.canvas.bbox("all"))

    def ajustar_largura_janela(self, event):
        self.canvas.itemconfig(self.canvas_window, width=event.width)

    def _on_mousewheel(self, event):
        self.canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")

    def testar_um_ip(self, ip):
        return ip, ping_rapido(ip)

    def atualizar_painel(self):
        if todos_os_ips:
            with ThreadPoolExecutor(max_workers=len(todos_os_ips)) as executor:
                resultados = executor.map(self.testar_um_ip, todos_os_ips)
                
                for ip, online in resultados:
                    if ip in self.cards:
                        for card in self.cards[ip]:
                            if online:
                                card["canvas"].itemconfig(card["circulo"], fill="#2ecc71")
                                card["status"].config(text="ONLINE", fg="#2ecc71")
                            else:
                                card["canvas"].itemconfig(card["circulo"], fill="#e74c3c")
                                card["status"].config(text="FALHOU", fg="#e74c3c")
        
        self.root.after(2000, self.atualizar_painel)

    def atualizar_tabela_arp(self):
        """Executa o comando arp -a e exibe no terminal inferior"""
        try:
            saida = subprocess.check_output(["arp", "-a"]).decode('utf-8', errors='ignore')
            self.txt_arp.delete("1.0", tk.END)
            self.txt_arp.insert(tk.END, saida)
        except Exception as e:
            self.txt_arp.delete("1.0", tk.END)
            self.txt_arp.insert(tk.END, f"Erro ao executar comando ARP: {e}")
            
        self.root.after(10000, self.atualizar_tabela_arp)

if __name__ == "__main__":
    app_root = tk.Tk()
    app = MonitorRedeApp(app_root)
    app_root.mainloop()