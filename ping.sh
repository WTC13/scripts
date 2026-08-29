#!/bin/bash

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

MOVER_TOPO="\033[H"     # Move o cursor para o topo sem limpar a tela (evita piscar)
LIMPAR_LINHA="\033[K"    # Apaga do cursor até o final da linha atual

# Símbolo do Círculo
CIRCULO="●"

# Função de ping rápido (timeout de 1s, silent mode)
ping_rapido() {
    ping -c 1 -W 1 "$1" > /dev/null 2>&1
    return $?
}

# Limpa o terminal completamente só na inicialização
clear

# 1. BUSCA O CONCENTRADOR VIA SSH (Uma vez na inicialização para economizar recursos)
echo -e "${AMARELO}Buscando Concentrador via SSH no servidor...${RESET}"
IP_CONCENTRADOR=$(sshpass -p "$SENHA_LINUX" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=3 "${USUARIO_LINUX}@${IP_SERVIDOR}" "echo '$SENHA_LINUX' | sudo -S cat $CAMINHO_ARQUIVO" 2>/dev/null | grep -i "DISPOSITIVOS" -A 5 | grep "," | head -n 1 | cut -d',' -f3 | cut -d':' -f1 | tr -d ' ')

clear

# Loop principal de atualização estática sem piscar
while true; do

    # Move o cursor de volta para o topo da tela
    echo -ne "${MOVER_TOPO}"

    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}         PAINEL DE DIAGNÓSTICO DE REDE (TERMINAL EM TEMPO REAL)         ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}         Desenvolvido por: Wendell Timóteo | v1.0                       ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}         DATA CRIACAO  : 2026-08-25                                     ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}         VERSAO        : 1.0.0                                          ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}         Copyright (c) 2026 Wendell Timóteo.                            ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"

    echo -e "${LIMPAR_LINHA}"

    # 2. VARREDURA DAS NUCS E DISPOSITIVOS (.21 até .39)
    for final in $(seq 21 39); do
        ip_nuc="192.168.212.${final}"

        if ping_rapido "$ip_nuc"; then
            # Regra dos finais de dispositivos
            d1=$((final % 10))
            d2=$((d1 + 1))
            num_pop=$((final - 10))

            ip_pop="192.168.212.${num_pop}"
            ip_cam1="192.168.212.4${d1}"
            ip_cam2="192.168.212.4${d2}"
            ip_ant1="192.168.212.8${d1}"
            ip_ant2="192.168.212.8${d2}"

            echo -e "${AZUL}--- NUC $final ---${RESET}${LIMPAR_LINHA}"

            # Array de teste da NUC atual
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

                if ping_rapido "$ip"; then
                    printf "  ${VERDE}%s${RESET} %-14s %-16s [ ${VERDE}ONLINE${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
                else
                    printf "  ${VERMELHO}%s${RESET} %-14s %-16s [ ${VERMELHO}FALHOU${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
                fi
            done
            echo -e "${LIMPAR_LINHA}"
        fi
    done

    # 3. SEÇÃO TOOLS
    echo -e "${AMARELO}--- TOOLS ---${RESET}${LIMPAR_LINHA}"
    tools=(
        "Impressora:192.168.212.90"
        "Hongdian:192.168.212.1"
        "DNS Padrão:8.8.8.8"
        "DNS Secundário:8.8.4.4"
    )

    if [ -n "$IP_CONCENTRADOR" ]; then
        tools+=("Concentrador:$IP_CONCENTRADOR")
    fi

    for item in "${tools[@]}"; do
        nome=$(echo "$item" | cut -d':' -f1)
        ip=$(echo "$item" | cut -d':' -f2)

        if ping_rapido "$ip"; then
            printf "  ${VERDE}%s${RESET} %-14s %-16s [ ${VERDE}ONLINE${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
        else
            printf "  ${VERMELHO}%s${RESET} %-14s %-16s [ ${VERMELHO}FALHOU${RESET} ]${LIMPAR_LINHA}\n" "$CIRCULO" "$nome" "$ip"
        fi
    done

    # 4. TABELA IP'S DA REDE
    echo -e "${LIMPAR_LINHA}"
    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}                       TABELA IP'S DA REDE (hostname -I)                ${RESET}${LIMPAR_LINHA}"
    echo -e "${AZUL}========================================================================${RESET}${LIMPAR_LINHA}"
    
    # Exibe o IP da máquina e limpa restos de linha
    printf "%s${LIMPAR_LINHA}\n" "$(hostname -I)"

    echo -e "${LIMPAR_LINHA}"
    echo -e "${AMARELO}Atualizando pings em tempo real... (Pressione Ctrl+C para sair)${RESET}${LIMPAR_LINHA}"

    # Aguarda 3 segundos antes da próxima varredura
    sleep 5
done