import os
import platform
import subprocess
import time
from concurrent.futures import ThreadPoolExecutor

# Lista de IPs para monitorar
ips_para_testar = [
    "10.9.4.129",
    "10.9.4.130",
    "10.9.4.255"
]

def testar_um_ip(ip):
    """Função que testa um único IP de forma ultra rápida"""
    sistema = platform.system().lower()
    
    # -w 1000 (Windows) ou -W 1 (Linux) diz para o ping esperar no máximo 1 segundo pela resposta
    if sistema == "windows":
        comando = ["ping", "-n", "1", "-w", "1000", ip]
    else:
        comando = ["ping", "-c", "1", "-W", "1", ip]
        
    resultado = subprocess.run(comando, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    
    status = "[ ONLINE ]" if resultado.returncode == 0 else "[ FORA DE LINHA ]"
    return ip, status

def monitorar_rede():
    # Limpa a tela uma vez no início (funciona em Windows e Linux)
    os.system('cls' if os.name == 'nt' else 'clear')
    
    print("=" * 45)
    print("      MONITORAMENTO EM TEMPO REAL         ")
    print("   (Pressione Ctrl + C para encerrar)    ")
    print("=" * 45)
    
    # O ThreadPoolExecutor cria "trabalhadores" em paralelo para testar tudo junto
    with ThreadPoolExecutor(max_workers=len(ips_para_testar)) as executor:
        # Dispara o teste para todos os IPs ao mesmo tempo
        resultados = executor.map(testar_um_ip, ips_para_testar)
        
        for ip, status in resultados:
            print(f"IP: {ip:<15} ---> {status}")
            
    print("=" * 45)

if __name__ == "__main__":
    try:
        # Loop infinito para atualizar em tempo real
        while True:
            monitorar_rede()
            # Espera 2 segundos antes de testar todos novamente para não sobrecarregar a rede
            time.sleep(2) 
    except KeyboardInterrupt:
        print("\nMonitoramento encerrado pelo usuário.")