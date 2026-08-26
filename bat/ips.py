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

# 1. Estrutura Fixa de IP (Exatamente como você estruturou)
estrutura_rede = {
    "NUC 21": {
        "Nuc": "192.168.212.21",
        "Pop": "192.168.212.11",
        "Câmera 1": "192.168.212.41",
        "Câmera 2": "192.168.212.42",
        "Antena 1": "192.168.212.81",
        "Antena 2": "192.168.212.82",
        "Impressora": "192.168.212.90"
    },
    "NUC 23": {
        "Nuc": "192.168.212.23",
        "Pop": "192.168.212.13",
        "Câmera 3": "192.168.212.43",
        "Câmera 4": "192.168.212.44",
        "Antena 3": "192.168.212.83",
        "Antena 4": "192.168.212.84"
    },
    "LINK": {
        "Hongdian": "192.168.212.1",
        "DNS Padrão": "8.8.8.8",
        "DNS Secundário": "8.8.4.4",
        "Ip Teste 1": "192.168.1.1",
        "Ip Teste 2": "192.168.1.255"
    }
}

def extrair_ips_do_servidor_linux(ip_servidor, usuario, senha, caminho_arquivo_linux):
    """Conecta via SSH, processa a linha separada por vírgulas e isola puramente o IP"""
    dispositivos_encontrados = {}
    ssh = paramiko.SSHClient()
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        print(f"Conectando ao servidor {ip_servidor} via SSH...")
        ssh.connect(hostname=ip_servidor, username=usuario, password=senha, timeout=8)
        
        comando = f"echo '{senha}' | sudo -S cat {caminho_arquivo_linux}"
        stdin, stdout, stderr = ssh.exec_command(comando)
        conteudo_arquivo = stdout.read().decode('utf-8')
        
        encontrou_secao_dispositivos = False
        
        for linha in conteudo_arquivo.splitlines():
            linha_limpa = linha.strip()
            if not linha_limpa:
                continue
                
            if "DISPOSITIVOS" in linha_limpa.upper():
                encontrou_secao_dispositivos = True
                continue
                
            if encontrou_secao_dispositivos:
                if linha_limpa.startswith("["):
                    break
                if linha_limpa.startswith(("#", ";")):
                    continue
                
                # Tratamento focado na sua linha: IDENTFID2,TCP,192.168.0.91:857,2001
                if "," in linha_limpa:
                    # Quebra a linha pelas vírgulas
                    partes = linha_limpa.split(",")
                    
                    # Baseado no seu print, o bloco com o IP é a 3ª parte (índice 2) -> "192.168.0.91:857"
                    if len(partes) >= 3:
                        bloco_ip_porta = partes[2].strip()
                        
                        # Remove a porta (:857) se ela existir para isolar o IP limpo
                        ip_puro = bloco_ip_porta.split(":")[0] if ":" in bloco_ip_porta else bloco_ip_porta
                        ip_puro = ip_puro.strip()
                        
                        # Força o destino a ser SEMPRE a coluna existente "NUC 21"
                        nome_tabela = "NUC 21"
                        
                        if nome_tabela not in dispositivos_encontrados:
                            dispositivos_encontrados[nome_tabela] = {}
                            
                        # Salva na estrutura temporária
                        dispositivos_encontrados[nome_tabela][f"Concentrador: {ip_puro}"] = ip_puro
                        print(f"[SSH] IP Extraído com Sucesso: {ip_puro}")
                        
    except Exception as e:
        print(f"Aviso: Falha na leitura dinâmica SSH ({e}).")
    finally:
        ssh.close()
        
    return dispositivos_encontrados


# --- MESCLAGEM DIRETAMENTE NA COLUNA NUC 21 ---
dados_remotos = extrair_ips_do_servidor_linux(IP_DO_SERVIDOR, USUARIO_LINUX, SENHA_LINUX, CAMINHO_ARQUIVO)

for nome_tabela, dispositivos in dados_remotos.items():
    # Atualiza diretamente a tabela "NUC 21" existente com o novo concentrador
    estrutura_rede[nome_tabela].update(dispositivos)

# Lista unificada de IPs finais para o motor de ping funcionar
todos_os_ips = []
for tabela, dispositivos in estrutura_rede.items():
    for nome, ip in dispositivos.items():
        if ip not in todos_os_ips:
            todos_os_ips.append(ip)


class MonitorRedeApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Painel de Diagnóstico de Rede Unificado")
        self.root.geometry("900x550")
        self.root.configure(bg="#1e1e1e")
        
        titulo = tk.Label(
            root, text="STATUS DA REDE EM TEMPO REAL (SSH ATIVO)", 
            font=("Helvetica", 14, "bold"), fg="#ffffff", bg="#1e1e1e", pady=15
        )
        titulo.pack()

        # --- SCROLL SYSTEM ---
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

        # --- MONTAGEM INTERFACE GRAFICA ---
        tables_wrapper = tk.Frame(self.scrollable_frame, bg="#1e1e1e")
        tables_wrapper.pack(fill="both", expand=True, padx=10)

        self.cards = {}

        for titulo_tabela, dispositivos in estrutura_rede.items():
            tabela_frame = tk.Frame(tables_wrapper, bg="#1e1e1e")
            tabela_frame.pack(side="left", fill="both", expand=True, padx=10)

            lbl_titulo = tk.Label(tabela_frame, text=titulo_tabela, font=("Helvetica", 12, "bold"), fg="#3498db", bg="#1e1e1e", anchor="w")
            lbl_titulo.pack(fill="x", pady=(5, 10))

            for nome_dispositivo, ip in dispositivos.items():
                card = tk.Frame(tabela_frame, bg="#2d2d2d", height=50, bd=1, relief="flat")
                card.pack(fill="x", pady=4, ipady=3)
                card.pack_propagate(False)

                canvas_status = tk.Canvas(card, width=16, height=16, bg="#2d2d2d", highlightthickness=0)
                canvas_status.pack(side="left", padx=12)
                circulo = canvas_status.create_oval(2, 2, 14, 14, fill="#888888")

                text_frame = tk.Frame(card, bg="#2d2d2d")
                text_frame.pack(side="left", fill="both", expand=True, pady=2)

                lbl_nome = tk.Label(text_frame, text=nome_dispositivo, font=("Helvetica", 10, "bold"), fg="#ffffff", bg="#2d2d2d", anchor="w")
                lbl_nome.pack(fill="x")

                lbl_ip = tk.Label(text_frame, text=ip, font=("Consolas", 9), fg="#aaaaaa", bg="#2d2d2d", anchor="w")
                lbl_ip.pack(fill="x")

                label_status = tk.Label(card, text="Verificando", font=("Helvetica", 9, "italic"), fg="#888888", bg="#2d2d2d")
                label_status.pack(side="right", padx=12)

                if ip not in self.cards:
                    self.cards[ip] = []
                
                self.cards[ip].append({
                    "canvas": canvas_status,
                    "circulo": circulo,
                    "status": label_status,
                    "frame": card
                })

        self.rodape = tk.Label(root, text="Atualizando pings a cada 2 segundos...", font=("Helvetica", 9, "italic"), fg="#777777", bg="#1e1e1e", pady=10)
        self.rodape.pack()

        self.atualizar_painel()

    def ajustar_scroll(self, event):
        self.canvas.configure(scrollregion=self.canvas.bbox("all"))

    def ajustar_largura_janela(self, event):
        self.canvas.itemconfig(self.canvas_window, width=event.width)

    def _on_mousewheel(self, event):
        self.canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")

    def testar_um_ip(self, ip):
        sistema = platform.system().lower()
        suprimir_janela = None
        
        if sistema == "windows":
            suprimir_janela = subprocess.STARTUPINFO()
            suprimir_janela.dwFlags |= subprocess.STARTF_USESHOWWINDOW
            suprimir_janela.wShowWindow = subprocess.SW_HIDE
            comando = ["ping", "-n", "1", "-w", "1000", ip]
        else:
            comando = ["ping", "-c", "1", "-W", "1", ip]
            
        resultado = subprocess.run(
            comando, 
            stdout=subprocess.DEVNULL, 
            stderr=subprocess.DEVNULL,
            startupinfo=suprimir_janela
        )
        return ip, resultado.returncode == 0

    def atualizar_painel(self):
        if not todos_os_ips:
            self.root.after(2000, self.atualizar_painel)
            return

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

if __name__ == "__main__":
    app_root = tk.Tk()
    app = MonitorRedeApp(app_root)
    app_root.mainloop()