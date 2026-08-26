import os
import platform
import subprocess
import tkinter as tk
from tkinter import ttk
from concurrent.futures import ThreadPoolExecutor

# Lista de IPs para monitorar
ips_para_testar = [
    "10.9.4.129",
    "10.9.4.130",
    "10.9.4.255"
]

class MonitorRedeApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Painel de Diagnóstico de Rede")
        self.root.geometry("450x350")
        self.root.configure(bg="#1e1e1e") # Fundo Dark elegante
        
        # Título Principal
        titulo = tk.Label(
            root, text="STATUS DA REDE EM TEMPO REAL", 
            font=("Helvetica", 14, "bold"), fg="#ffffff", bg="#1e1e1e", pady=15
        )
        titulo.pack()

        # Container para os cards dos IPs
        self.container = tk.Frame(root, bg="#1e1e1e")
        self.container.pack(fill="both", expand=True, px=20, py=10)

        # Dicionário para guardar as referências visuais de cada IP
        self.cards = {}
        
        # Criando a estrutura visual para cada IP da lista
        for ip in ips_para_testar:
            card = tk.Frame(self.container, bg="#2d2d2d", height=45, bd=1, relief="flat")
            card.pack(fill="x", pady=5, ipady=5)
            card.pack_propagate(False)
            
            # Canvas para desenhar o círculo de status (Bolinha)
            canvas = tk.Canvas(card, width=20, height=20, bg="#2d2d2d", highlightthickness=0)
            canvas.pack(side="left", padx=15)
            circulo = canvas.create_oval(2, 2, 18, 18, fill="#888888") # Começa cinza
            
            # Texto do IP
            label_ip = tk.Label(card, text=f"IP: {ip}", font=("Consolas", 11, "bold"), fg="#ffffff", bg="#2d2d2d")
            label_ip.pack(side="left", padx=5)
            
            # Texto do Status
            label_status = tk.Label(card, text="Verificando...", font=("Helvetica", 10), fg="#aaaaaa", bg="#2d2d2d")
            label_status.pack(side="right", padx=15)
            
            # Salva os elementos para podermos atualizá-los depois
            self.cards[ip] = {
                "canvas": canvas,
                "circulo": circulo,
                "status": label_status,
                "frame": card
            }

        # Rodapé com aviso de atualização
        self.rodape = tk.Label(root, text="Atualizando a cada 2 segundos...", font=("Helvetica", 9, "italic"), fg="#777777", bg="#1e1e1e", pady=10)
        self.rodape.pack()

        # Inicia o loop de atualização automática
        self.atualizar_painel()

    def testar_um_ip(self, ip):
        """Dispara o ping em segundo plano"""
        sistema = platform.system().lower()
        if sistema == "windows":
            comando = ["ping", "-n", "1", "-w", "1000", ip]
        else:
            comando = ["ping", "-c", "1", "-W", "1", ip]
            
        resultado = subprocess.run(comando, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return ip, resultado.returncode == 0

    def atualizar_painel(self):
        """Dispara os pings em paralelo e atualiza os componentes visuais"""
        with ThreadPoolExecutor(max_workers=len(ips_para_testar)) as executor:
            resultados = executor.map(self.testar_um_ip, ips_para_testar)
            
            for ip, online in resultados:
                card = self.cards[ip]
                if online:
                    # Altera para Verde se estiver online
                    card["canvas"].itemconfig(card["circulo"], fill="#2ecc71")
                    card["status"].config(text="ONLINE", fg="#2ecc71")
                    card["frame"].config(highlightbackground="#2ecc71", highlightthickness=0)
                else:
                    # Altera para Vermelho se cair
                    card["canvas"].itemconfig(card["circulo"], fill="#e74c3c")
                    card["status"].config(text="FORA DE LINHA", fg="#e74c3c")
        
        # Agenda a próxima atualização para daqui a 2000 milissegundos (2 segundos)
        self.root.after(2000, self.atualizar_painel)

if __name__ == "__main__":
    app_root = tk.Tk()
    app = MonitorRedeApp(app_root)
    app_root.mainloop()