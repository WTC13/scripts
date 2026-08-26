import os
import paramiko

def extrair_ips_do_servidor_linux(ip_servidor, usuario, senha, caminho_arquivo_linux):
    dispositivos_encontrados = {}
    
    # Cria o cliente SSH (Igual o MobaXterm faz por baixo dos panos)
    ssh = paramiko.SSHClient()
    # Linha necessária para aceitar chaves de servidores desconhecidos automaticamente
    ssh.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        print(f"Conectando ao servidor {ip_servidor} via SSH...")
        # Faz o login no servidor usando as credenciais que você já usa no Moba
        ssh.connect(hostname=ip_servidor, username=usuario, password=senha, timeout=10)
        
        # Como o arquivo exige 'sudo' para ser lido, nós executamos o comando 'cat' com sudo.
        # O parâmetro -S faz o sudo aceitar a senha via texto direto do Python
        comando = f"echo '{senha}' | sudo -S cat {caminho_arquivo_linux}"
        
        print(f"Lendo o arquivo remoto: {caminho_arquivo_linux}")
        stdin, stdout, stderr = ssh.exec_command(comando)
        
        # Captura o texto que o comando retornou
        conteudo_arquivo = stdout.read().decode('utf-8')
        erros = stderr.read().decode('utf-8')
        
        # Se houver erro de permissão ou caminho errado, avisa aqui
        if "incorrect password" in erros.lower():
            print("Erro: A senha do sudo está incorreta!")
            return dispositivos_encontrados
            
        encontrou_secao_dispositivos = False
        
        # Processa o texto linha por linha, exatamente igual ao nosso parser anterior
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
                if linha_limpa.upper().startswith("DEV"):
                    partes = linha_limpa.split()
                    if len(partes) >= 3:
                        tabela_num = partes[1]
                        ip_e_porta = partes[2]
                        
                        ip = ip_e_porta.split(":")[0] if ":" in ip_e_porta else ip_e_porta
                        nome_tabela = f"Tabela {tabela_num}"
                        
                        if nome_tabela not in dispositivos_encontrados:
                            dispositivos_encontrados[nome_tabela] = {}
                            
                        dispositivos_encontrados[nome_tabela][f"Concentrador: {ip}"] = ip
                        
    except Exception as e:
        print(f"Erro na conexão SSH: {e}")
    finally:
        # Fecha a conexão com o servidor de forma limpa
        ssh.close()
        
    return dispositivos_encontrados

# --- EXEMPLO DE CONFIGURAÇÃO E TESTE ---
if __name__ == "__main__":
    # Coloque aqui os dados que você usa para entrar no MobaXterm
    IP_DO_SERVIDOR = "192.168.212.21"          # Exemplo: IP da máquina onde está o arquivo
    USUARIO_LINUX  = "pi"     # Seu usuário de acesso
    SENHA_LINUX    = "SemParar"    # A senha que o sudo nano te pede
    CAMINHO_ARQUIVO = "/var/SuperService/SuperService.ini" # O caminho que você digita no nano
    
    dados = extrair_ips_do_servidor_linux(IP_DO_SERVIDOR, USUARIO_LINUX, SENHA_LINUX, CAMINHO_ARQUIVO)
    
    print("\n--- RESULTADO DA BUSCA NO SERVIDOR REMOTO ---")
    print(dados)