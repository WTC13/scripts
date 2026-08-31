#!/bin/bash
# ==============================================================================
# PROJETO       : Painel de Diagnóstico de Rede
# AUTOR         : Wendell Timóteo
# DATA CRIACAO  : 2026-08-25
# VERSAO        : 1.0.0
# LICENÇA (MIT) : Copyright (c) 2026 Wendell Timóteo.
# ==============================================================================

# --- CONFIGURAÇÕES SSH / ARQUIVO ---
IP_SERVIDOR="192.168.212.21"
USUARIO_LINUX="pi"
SENHA_LINUX="SemParar"
CAMINHO_ARQUIVO="/var/SuperService/SuperService.ini"

# Cores e Controles de Cursor ANSI
VERDE="\033[1;32m"
VERMELHO="\033[1;31m"
AMARELO="\033[1;33m"
AZUL="\033[1;34m"
RESET="\033[0m"

# Posiciona o cursor exatamente na Linha 9 (abaixo do cabeçalho de patente)
POSICIONAR_CORPO="\033[9;1H"
LIMPAR_LINHA="\033[K"    # Limpa até o fim da linha

CIRCULO="●"

# Função de ping rápido silencioso
ping_rapido() {
    ping -c 1 -W 1 "$1" > /dev/null 2>&1
    return $?
}

# 1. LIMPEZA INICIAL DA TELA
clear

# 2. RENDERIZAÇÃO ÚNICA DO CABEÇALHO (FIXO - NÃO REESCREVE)
echo -e "${AZUL}========================================================================${RESET}"
echo -e "${AZUL}         PAINEL DE DIAGNÓSTICO DE REDE (TERMINAL EM TEMPO REAL)        ${RESET}"
echo -e "${AZUL}         Desenvolvido por : Wendell Timóteo                            ${RESET}"
echo -e "${AZUL}         Criado em        : 2026-08-25 | Versão: 1.0.0                  ${RESET}"
echo -e "${AZUL}         Copyright (c) 2026 Wendell Timóteo. Todos os direitos reserv. ${RESET}"
echo -e "${AZUL}========================================================================${RESET}"
echo -e "${AMARELO}Buscando Concentrador via SSH no servidor...${RESET}"

# 3. BUSCA O CONCENTRADOR VIA SSH (Ignorando linhas comentadas com # ou ;)
IP_CONCENTRADOR=$(sshpass -p "$SENHA_LINUX" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=3 "${USUARIO_LINUX}@${IP_SERVIDOR}" \
"echo '$SENHA_LINUX' | sudo -S cat $CAMINHO_ARQUIVO" 2>/dev/null \
| awk '/\[DISPOSITIVOS\]/{flag=1; next} /^\[/{flag=0} flag' \
| grep -v '^[[:space:]]*[#;]' \
| grep ',' \
| head -n 1 \
| cut -d',' -f3 | cut -d':' -f1 | tr -d ' ')

# Limpa a linha de "Buscando Concentrador..." para iniciar a área de atualização
echo -ne "\033[7;1H${LIMPAR_LINHA}"

# Loop principal de atualização em tempo real (Apenas do corpo)
while true; do

    # Salta o cursor diretamente para a linha 9, preservando as 8 linhas do topo
    echo -ne "${POSICIONAR_CORPO}"

    # Direcionador de Pings Paralelos
    DIR_PING="/tmp/pings_status"
    mkdir -p "$DIR_PING"

    # PING PARALELO DE NUCS E DISPOSITIVOS
    for final in $(seq 21 39); do
        ip_nuc="192.168.212.${final}"
        (
            if ping_rapido "$ip_nuc"; then
                echo "ONLINE" > "$DIR_PING/$ip_nuc"
            else
                echo "FALHOU" > "$DIR_PING/$ip_nuc"
            fi
        ) &
    done

    # PING PARALELO DO TOOLS
    tools_ips=("192.168.212.90" "192.168.212.1" "8.8.8.8" "8.8.4.4")
    [ -n "$IP_CONCENTRADOR" ] && tools_ips+=("$IP_CONCENTRADOR")

    for ip_tool in "${tools_ips[@]}"; do
        (
            if ping_rapido "$ip_tool"; then
                echo "ONLINE" > "$DIR_PING/$ip_tool"
            else
                echo "FALHOU" > "$DIR_PING/$ip_tool"
            fi
        ) &
    done

    # MAPEAMENTO E PING DOS DISPOSITIVOS DE CADA NUC
    for final in $(seq 21 39); do
        ip_nuc="192.168.212.${final}"
        d1=$((final % 10))
        d2=$((d1 + 1))
        num_pop=$((final - 10))

        disps_nuc=(
            "192.168.212.${num_pop}"
            "192.168.212.4${d1}"
            "192.168.212.4${d2}"
            "192.168.212.8${d1}"
            "192.168.212.8${d2}"
        )
        for ip_disp in "${disps_nuc[@]}"; do
            (
                if ping_rapido "$ip_disp"; then
                    echo "ONLINE" > "$DIR_PING/$ip_disp"
                else
                    echo "FALHOU" > "$DIR_PING/$ip_disp"
                fi
            ) &
        done
    done

    # Aguarda todos os pings em segundo plano finalizarem
    wait

    # 4. RENDERIZAÇÃO DO CORPO ABAIXO DO CABEÇALHO
    for final in $(seq 21 39); do
        ip_nuc="192.168.212.${final}"
        status_nuc=$(cat "$DIR_PING/$ip_nuc" 2>/dev/null)

        if [ "$status_nuc" == "ONLINE" ]; then
            d1=$((final % 10))
            d2=$((d1 + 1))
            num_pop=$((final - 10))

            ip_pop="192.168.212.${num_pop}"
            ip_cam1="192.168.212.4${d1}"
            ip_cam2="192.168.212.4${d2}"
            ip_ant1="192.168.212.8${d1}"
            ip_ant2="192.168.212.8${d2}"

            echo -e "${AZUL}--- NUC $final ---${RESET}${LIMPAR_LINHA}"

            dispositivos=(
                "Nuc:$ip_nuc"
                "Pop:$ip_pop"
                "Câmera $d1:$ip_cam1"
                "Câmera $d2:$ip_cam2"
                "Antena $d1:$ip_ant1"
                "Antena $d2:$ip_ant2"
            )

            for item in "${dispositivos[@]}"; do
                nome=$(echo "$item" | cut -d':' -f1)
                ip=$(echo "$item" | cut -d':' -f2)
                st=$(cat "$DIR_PING/$ip" 2>/dev/null)

                if [ "$st" == "ONLINE" ]; then
                    printf "  ${VERDE}%s${RESET} %-14s %-16s [ ${VERDE}ONLINE${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
                else
                    printf "  ${VERMELHO}%s${RESET} %-14s %-16s [ ${VERMELHO}FALHOU${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
                fi
            done
            echo -e "${LIMPAR_LINHA}"
        fi
    done

    # SEÇÃO TOOLS
    echo -e "${AMARELO}--- TOOLS ---${RESET}${LIMPAR_LINHA}"
    tools=(
        "Impressora:192.168.212.90"
        "Hongdian:192.168.212.1"
        "DNS Padrão:8.8.8.8"
        "DNS Secundário:8.8.4.4"
    )
    [ -n "$IP_CONCENTRADOR" ] && tools+=("Concentrador:$IP_CONCENTRADOR")

    for item in "${tools[@]}"; do
        nome=$(echo "$item" | cut -d':' -f1)
        ip=$(echo "$item" | cut -d':' -f2)
        st=$(cat "$DIR_PING/$ip" 2>/dev/null)

        if [ "$st" == "ONLINE" ]; then
            printf "  ${VERDE}%s${RESET} %-14s %-16s [ ${VERDE}ONLINE${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
        else
            printf "  ${VERMELHO}%s${RESET} %-14s %-16s [ ${VERMELHO}FALHOU${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
        fi
    done

    # TABELA IP'S DA REDE
    echo -e "${LIMPAR_LINHA}"
    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}                       TABELA IP'S DA REDE (hostname -I)                ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"
    printf "%s${LIMPAR_LINHA}\n" "$(hostname -I)"

    echo -e "${LIMPAR_LINHA}"
    echo -e "${AMARELO}Atualizando pings em tempo real... (Pressione Ctrl+C para sair)${RESET}${LIMPAR_LINHA}"

    sleep 3
done