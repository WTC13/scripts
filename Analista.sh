clear
# Consulta os lados e inicializa variáveis
ini1=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)
ini2=$(cat /var/abastece/SLT/configpista/ifadapter.ini | grep -E 'plaza_name=' | cut -c12-)
ld_1=$(grep -ia "pista" /etc/abastece/lado1/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r' | xargs | awk '{print "LADO "$1}')
ld_2=$(grep -ia "pista" /etc/abastece/lado2/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r' | xargs | awk '{print "LADO "$1}')
ld1=$(grep -ia "pista" /etc/abastece/lado1/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r')
ld2=$(grep -ia "pista" /etc/abastece/lado2/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r')

# Abastecimentos por lado
ald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
ald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)

# Abastecimentos hoje
abast0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mHOJE ABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep $(date +%Y-%m-%d) | sort | grep -ia "LADO:$ld1" | tail -n1)
abast1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep $(date +%Y-%m-%d) | cut -c 1 | grep $ld1 | wc -l  | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;31mSEM TRANSAÇÕES HOJE - ÚLTIMO ABASTECIMENTO NO\033[0m LADO:"$1," ",$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}' | sort | grep -ia "LADO:"$ld1 | tail -n1)
abast3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mHOJE ABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep $(date +%Y-%m-%d) | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep $(date +%Y-%m-%d) | cut -c 1 | grep $ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;31mSEM TRANSAÇÕES HOJE - ÚLTIMO ABASTECIMENTO NO\033[0m LADO:"$1," ",$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}' | sort | grep -ia "LADO:"$ld2 | tail -n1)

# Abastecimentos bico
abast6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep $(date +%Y-%m-%d) | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep $(date +%Y-%m-%d) | sort | grep -iaE "^$ld2" | awk '{print $2}')

# Combustíveis
comb_0=$(grep -A7 "bombas" /etc/abastece/lado1/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed -r 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')
comb_1=$(grep -A7 "bombas" /etc/abastece/lado2/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed -r 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')
datav=$(date '+%d/%m/%Y às %H:%M:%S' | awk '{print "EFETUADO CONSULTA NO DIA: "$1,$2,$3,$4}')

# Reincialização
rein0=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO HOJE\033[0m"} else {print "\033[1;31mA SOLUÇÃO FOI REINICIADA",$1,"VEZ(ES)\033[0m"}}')
rein1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log | tail -n1 | cut -c12-19 | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO OCORREU ÀS :"$1 "\033[0m"}')
rein2=$(who -b)

# NUC
nuc_1=$(hostname -I | grep -oP "192\.168\.(1|2|212)\.(2[13579]|31)" | head -n1 | awk 'BEGIN {FS = "."} {print "VOCÊ ESTÁ ACESSANDO A NUC "$4}')
nuc_acesso=$(hostname -I | grep -oP "192\.168\.(1|2|212)\.(2[13579]|31)")
so_0=$(arch | grep -ia "64" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mIMAGEM COM 32 BITS\033[0m"} else {print"\033[1;32mIMAGEM COM 64 BITS\033[0m"}}')
hd_0=$(df -h | tail -n6 | head -n1 | awk '{print"\033[1;32mHD TOTAL: ",$2"\033[0m  \033[1;31mUTILIZADO:",$3"\033[0m  DISPONÍVEL:",$4}') > /dev/null
mem_1=$(free -m -t | head -n2 | tail -n1 | awk '{print "\033[1;31mMEMÓRIA UTILIZADA :"$3"\033[0m"}') > /dev/null
cpu_1=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' | awk '{print "A CPU UTILIZA",$1,"%"}') > /dev/null
temp_1=$(cat /sys/class/thermal/thermal_zone0/temp | cut -c1-2 | awk '{print "NUC COM "$1,"ºC"}') > /dev/null
vers_1=$(echo 'SemParar' | sudo -S sudo dmidecode -t system | grep "Manufacturer" | awk -F: '{print $2,$3,$4}' | sed 's/^[ \t]*//' | awk '{print "\033[0;35mMODELO: " $1 "\033[0m"}') > /dev/null
vers_2=$(echo 'SemParar' | sudo -S sudo dmidecode -t system | grep "Product" | awk -F: '{print $2,$3,$4}' | sed 's/^[ \t]*//' | awk '{print "\033[0;35mFABRICANTE: " $1"\033[0m"}') > /dev/null
bios_year=$(echo 'SemParar' | sudo -S sudo dmidecode | grep -ia "release" | awk '{print $3}' | cut -d'/' -f3 | awk '{print "\033[0;35mFABRICAÇÃO DA PILHA: "$1"\033[0m"}') > /dev/null

range1=$(hostname -I | grep -oP "192\.168\.(1|2|212)\.(2[13579]|31)" | head -n1 | awk 'BEGIN {FS = "."} {print$1"."$2"."$3"."}')
ant_1=$(grep -ia "pista" /etc/abastece/lado1/posto.json | awk '{print$2}' | tr ',' ' ' | awk '{print "8"$1}')
ant_2=$(grep -ia "pista" /etc/abastece/lado2/posto.json | awk '{print$2}' | tr ',' ' ' | awk '{print "8"$1}')
cam_1=$(grep -ia "pista" /etc/abastece/lado1/posto.json | awk '{print$2}' | tr ',' ' ' | awk '{print "4"$1}')
cam_2=$(grep -ia "pista" /etc/abastece/lado2/posto.json | awk '{print$2}' | tr ',' ' ' | awk '{print "4"$1}')
conv_1=$(grep -iao 192.168.*1. /etc/abastece/lado1/sensor.json | sed 's/"//g')
conv_2=$(grep -iao 192.168.*1. /etc/abastece/lado2/sensor.json | sed 's/"//g')
imp_0=$(grep -ia "192.168." /etc/abastece/lado[1,2]/impressora.json | awk '{print $3}' | sed 's/[^0-9.]//g' | uniq)

# CONCENTRADOR
retorno=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep "DEV01" | awk 'BEGIN {FS = ","} {print $3, $4}' | awk 'BEGIN {FS= ",|:"} {print $1}')
# Testa se o retorno não está vazio
if [[ -n "$retorno" ]]; then
    conc_0=$retorno
    ping -c 1 -q "$conc_0" > /dev/null
    if [[ $? -eq 0 ]]; then
        conc="\033[1;32m$conc_0 - OK \033[0m"
    else
        conc="\033[1;31m$conc_0 - NOK\033[0m" 
    fi
else
    conc="\033[1;31mNÃO ENCONTRADO\033[0m" # Não encontrado"
fi

# TESTE DE CONECTIVIDADE ANTENAS
        ping -c 1 -q $range1$ant_1  > /dev/null
  if [[ $? -eq 0 ]]; then
      ant1="\033[1;32m$range1$ant_1 - OK \033[0m"
  else
      ant1="\033[1;31m$range1$ant_1 - NOK\033[0m"
  fi

  ping -c 1 -q $range1$ant_2  > /dev/null
      if [[ $? -eq 0 ]]; then
          ant2="\033[1;32m$range1$ant_2 - OK \033[0m"
  else
          ant2="\033[1;31m$range1$ant_2 - NOK\033[0m"
  fi
#CAMERAS
  ping -c 1 -q $range1$cam_1  > /dev/null
      if [[ $? -eq 0 ]]; then
          cam1="\033[1;32m$range1$cam_1 - OK \033[0m"
  else
          cam1="\033[1;31m$range1$cam_1 - NOK\033[0m"
  fi
  ping -c 1 -q $range1$cam_2  > /dev/null
      if [[ $? -eq 0 ]]; then
          cam2="\033[1;32m$range1$cam_2 - OK \033[0m"
  else
          cam2="\033[1;31m$range1$cam_2 - NOK\033[0m"
  fi
#IMPRESSORA
  ping -c 1 -q $imp_0  > /dev/null
      if [[ $? -eq 0 ]]; then
          imp="\033[1;32m$imp_0 - OK \033[0m"
  else
          imp="\033[1;31m$imp_0 - NOK\033[0m"
  fi
#CONVERSOR
if [[ "$conv_1" == "$conv_2" ]]; then
	ping -c 1 -q $conv_1 > /dev/null
	if [[ $? -eq 0 ]]; then
		conv0="CONVERSOR \033[1;32m$conv_1 - OK \033[0m"
	else
		conv0="CONVERSOR \033[1;31m$conv_1 - NOK\033[0m"
	fi
else
	ping -c 1 -q $conv_1 > /dev/null
	if [[ $? -eq 0 ]]; then
		conv1="CONVERSOR \033[1;32m$conv_1 - OK \033[0m"
	else
		conv1="CONVERSOR \033[1;31m$conv_1 - NOK\033[0m"
	fi
	ping -c 1 -q $conv_2 > /dev/null
	if [[ $? -eq 0 ]]; then
		conv2="CONVERSOR \033[1;32m$conv_2 - OK \033[0m"
	else
		conv2="CONVERSOR \033[1;31m$conv_2 - NOK\033[0m"
	fi
fi

# Verifica o status do VPN
vpn_status=$(hostname -I | grep -E "172\.25\." &>/dev/null && echo "VPN" || echo "NoVPN")

# Define os IPs do host para excluir do retorno
ip_vpn=$(hostname -I | awk '{print $2}')
ip_novpn=$(hostname -I | awk '{print $1}')

# Função para validar e listar IPs válidos quando VPN está ativo
validar_ips_VPN() {
  local ips_base=$(hostname -I | awk '{print $2}' | grep -Eo "192\.168\.(1|2|212)\.")
  local finals=(23 25 27 29 31 33)
  local valid_ips=()

  for final in "${finals[@]}"; do
    local ip="${ips_base}${final}"
    
    # Verifica se o IP responde ao ping e não é o próprio IP do host
    if [[ "$ip" != "$ip_vpn" ]] && ping -c 1 -W 1 "$ip" &>/dev/null; then
      valid_ips+=("$ip")
    fi
  done

  # Retorna os IPs válidos
  echo "${valid_ips[*]}"
}

# Função para validar e listar IPs válidos quando VPN não está ativo
validar_ips_NoVPN() {
  local ips_base=$(hostname -I | awk '{print $1}' | grep -Eo "192\.168\.(1|2|212)\.")
  local finals=(21 23 25 27 29 31 33)
  local valid_ips=()

  for final in "${finals[@]}"; do
    local ip="${ips_base}${final}"
    
    # Verifica se o IP responde ao ping e não é o próprio IP do host
    if [[ "$ip" != "$ip_novpn" ]] && ping -c 1 -W 1 "$ip" &>/dev/null; then
      valid_ips+=("$ip")
    fi
  done

  # Retorna os IPs válidos
  echo "${valid_ips[*]}"
}

# Verifica o status do VPN e armazena os IPs válidos na variável correspondente
if [ "$vpn_status" == "VPN" ]; then
  validar_ips_VPN=$(validar_ips_VPN)
else
  validar_ips_NoVPN=$(validar_ips_NoVPN)
fi

# DATAS
data1=$(date +"%A, %d %b %Y")
data2=$(date -d "yesterday" +"%A, %d %b %Y")
data3=$(date -d "2 day ago" +"%A, %d %b %Y")
data4=$(date -d "3 day ago" +"%A, %d %b %Y")
data5=$(date -d "4 day ago" +"%A, %d %b %Y")
data6=$(date -d "5 day ago" +"%A, %d %b %Y")
data7=$(date -d "6 day ago" +"%A, %d %b %Y")
data8=$(date -d "7 day ago" +"%A, %d %b %Y")
data9=$(date -d "8 day ago" +"%A, %d %b %Y")
data10=$(date -d "9 day ago" +"%A, %d %b %Y")
data11=$(date -d "10 day ago" +"%A, %d %b %Y")
data12=$(date -d "11 day ago" +"%A, %d %b %Y")
data13=$(date -d "12 day ago" +"%A, %d %b %Y")
data14=$(date -d "13 day ago" +"%A, %d %b %Y")
data15=$(date -d "14 day ago" +"%A, %d %b %Y")
data16=$(date -d "15 day ago" +"%A, %d %b %Y")
data17=$(date -d "16 day ago" +"%A, %d %b %Y")
data18=$(date -d "17 day ago" +"%A, %d %b %Y")
data19=$(date -d "18 day ago" +"%A, %d %b %Y")
data20=$(date -d "19 day ago" +"%A, %d %b %Y")
data21=$(date -d "20 day ago" +"%A, %d %b %Y")
data22=$(date -d "21 day ago" +"%A, %d %b %Y")
data23=$(date -d "22 day ago" +"%A, %d %b %Y")
data24=$(date -d "23 day ago" +"%A, %d %b %Y")
data25=$(date -d "24 day ago" +"%A, %d %b %Y")
data26=$(date -d "25 day ago" +"%A, %d %b %Y")
data27=$(date -d "26 day ago" +"%A, %d %b %Y")
data28=$(date -d "27 day ago" +"%A, %d %b %Y")
data29=$(date -d "28 day ago" +"%A, %d %b %Y")
data30=$(date -d "29 day ago" +"%A, %d %b %Y")
data31=$(date -d "30 day ago" +"%A, %d %b %Y")
data32=$(date -d "31 day ago" +"%A, %d %b %Y")


show_main_menu() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "ANALISTA" --title "" \
            --menu "Selecione a opção desejada:" 17 80 12 \
            1 "CONSULTA - ANTENA" \
            2 "CONSULTA - CÂMERA" \
            3 "CONSULTA - CONCENTRADOR" \
            4 "CONSULTA - SENSOR" \
            5 "CONSULTA - MONITOR" \
            6 "CONSULTA - POSTO" \
            7 "EFETUA   - CORREÇÕES" \
            8 "EFETUA   - BACKUP" \
            9 "CONSULTA - CHECKOUT" \
            0 "SAIR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_antena
                ;;
            2)
                consulta_camera
                ;;
            3)
                consulta_concentrador
                ;;
            4)
                consulta_sensor
                ;;
            5)
                consulta_monitor
                ;;
            6)
                consulta_posto
                ;;
            7)
                efetua_correcoes
                ;;
            8)
                efetua_backup
                ;;
            9)
                consulta_checkout
                ;;
            0)
                exit_script
                ;;
        esac
    done
}

consulta_antena() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "ANTENA" \
            --menu "Selecione uma opção e pressione enter:" 15 80 5 \
            1 "CONSULTA - HOJE" \
            2 "CONSULTA - OUTRA DATA" \
            3 "CONSULTA - ÚLTIMOS 30 DIAS" \
            4 "CONSULTA - LEITURA CRUZADA" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_antena_hoje
                ;;
            2)
                consulta_antena_outra_data
                ;;
            3)
                consulta_antena_ultimos_30_dias
                ;;
            4)
                consulta_leitura_cruzada
                ;;
            0)
                break
                ;;
        esac
    done
}

consulta_antena_hoje() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS ANTENA - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
# TIPO DE SERVIÇO
tipo_servico=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)")
if echo "$tipo_servico" | grep -q "saturno3"; then
    serv_slt="O SERVIÇO UTILIZADO É O SATURNO 3"
    echo "$serv_slt" >> /home/pi/Analista.sh
elif echo "$tipo_servico" | grep -q "slt"; then
    # Verifica o tipo de serviço SLT1 ou SLT2
    servico1=$(ls /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) 2>/dev/null | wc -l | awk '{if ($1 == 0) {print "O SERVIÇO UTILIZADO O SLT"} else {print "O SERVIÇO UTILIZADO A SLT"}}')
    echo "$servico1" >> /home/pi/Analista.sh
    serv_slt="$servico1"
else
    serv_slt="\033[1;31mVALIDAR O ARQUIVO /usr/bin/autoStart.sh COM O TIPO DE SERVIÇO CORRETO\033[0m"
    echo "$serv_slt" >> /home/pi/Analista.sh
fi
GAUGE 5
# LÓGICA BASEADA NO SERVIÇO DETECTADO
if grep -q "O SERVIÇO UTILIZADO É O SATURNO 3" /home/pi/Analista.sh; then
    leitura_cruzada1=$(grep -ia "290 07" /var/abastece/SLT/log/current.txt | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO IDENTIFICAMOS LEITURA CRUZADA\033[0m"} else {print "\033[1;31m"$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    config_antena1=$(grep -oP '(fs=".."|rssie="...")' /var/abastece/SLT/sltStatus.xml | paste -d' ' - - | awk '{print $2,$1}' | head -n1)
    config_antena2=$(grep -oP '(fs=".."|rssie="...")' /var/abastece/SLT/sltStatus.xml | paste -d' ' - - | awk '{print $2,$1}' | tail -n1 | head -n1)
elif [[ "$servico1" == "O SERVIÇO UTILIZADO A SLT" ]]; then
    leitura_cruzada1=$(grep -ia "290 07" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO IDENTIFICAMOS LEITURA CRUZADA\033[0m"} else {print "\033[1;31m"$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    antena_p_l1=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | head -n1)
    antena_p_l2=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | tail -n2 | head -n1)
    antena_r_l1=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | head -n1 | cut -c7-)
    antena_r_l2=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | tail -n2 | head -n1 | cut -c7-)
elif [[ "$servico1" == "O SERVIÇO UTILIZADO O SLT" ]]; then
    leitura_cruzada1=$(grep -ia "290 07" /var/abastece/SLT/Log/SLT7_$(date +%Y%m%d*.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO IDENTIFICAMOS LEITURA CRUZADA\033[0m"} else {print "\033[1;31m"$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    antena_p_l1=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | head -n1)
    antena_p_l2=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | tail -n2 | head -n1)
    antena_r_l1=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | head -n1 | cut -c7-)
    antena_r_l2=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | tail -n2 | head -n1 | cut -c7-)
fi
GAUGE 15
# Resultado geral
rg_ant0=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM VEÍCULO(S) LIDO(S)\033[0m"} else {print "\033[1;32m"$1" VEÍCULO(S) LIDO(S)  \033[0m"}}')
rg_antv00=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ABAIXO DE 30 MINUTOS \033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ABAIXO DE 30 MINUTOS\033[0m"}}')
rg_antv000=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ACIMA DE 1 HORA\033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ACIMA DE 1 HORA\033[0m"}}')

rg_ant1=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log | awk '{print $8}' | uniq | wc -l| awk '{if ($1 == 0) {print "\033[1;31mSEM VEÍCULO(S) LIDO(S)\033[0m"} else {print "\033[1;32m"$1" VEÍCULO(S) LIDO(S)  \033[0m"}}')
rg_antv01=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ABAIXO DE 30 MINUTOS \033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ABAIXO DE 30 MINUTOS\033[0m"}}')
rg_antv001=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ACIMA DE 1 HORA\033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ACIMA DE 1 HORA\033[0m"}}')

#Modelo da antena
model_ant=$(grep -oP 'IF1.1' /var/abastece/SLT/sltStatus.xml | wc -l | awk '{if ($1 == 0) {print "Acura                "} else {print "Honneywell - Intermec"}}')

GAUGE 30
# LEITURA DE TAG DO ABASTECE (HOJE) BASEADO NA HORA
ant00=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "00:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant01=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "00:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant02=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "01:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant03=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "01:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant04=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "02:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant05=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "02:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant06=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "03:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant07=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "03:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant08=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "04:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant09=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "04:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant10=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "05:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant11=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "05:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant12=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "06:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant13=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "06:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant14=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "07:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant15=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "07:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant16=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "08:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant17=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "08:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant18=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "09:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant19=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "09:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant20=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "10:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant21=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "10:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant22=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "11:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant23=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "11:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant24=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "12:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant25=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "12:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant26=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "13:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant27=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "13:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant28=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "14:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant29=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "14:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant30=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "15:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant31=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "15:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant32=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "16:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant33=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "16:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant34=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "17:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant35=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "17:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant36=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "18:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant37=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "18:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant38=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "19:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant39=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "19:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant40=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "20:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant41=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "20:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant42=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "21:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant43=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "21:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant44=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "22:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant45=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "22:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant46=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | grep -ia "23:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant47=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | grep -ia "23:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
GAUGE 35
# LEITURA (VIRTUAL) DE TAG DO ABASTECE BASEADO NO TRAVAMENTO DA ANTENA ATÉ 30 MINUTOS
antv00=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv01=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv02=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv03=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv04=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv05=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv06=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv07=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv08=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv09=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv10=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv11=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv12=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv13=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv14=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv15=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv16=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv17=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv18=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv19=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv20=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv21=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv22=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv23=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv24=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv25=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv26=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv27=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv28=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv29=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv30=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv31=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv32=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv33=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv34=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv35=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv36=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv37=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv38=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv39=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv40=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv41=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv42=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv43=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv44=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv45=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv46=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv47=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 40
# LEITURA (VIRTUAL) DE TAG DO ABASTECE BASEADO NO TRAVAMENTO DA ANTENA ACIMA DE 1 HORA
antv000=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv001=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv002=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv003=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv004=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv005=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv006=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv007=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv008=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv009=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv010=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv011=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv012=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv013=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv014=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv015=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv016=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv017=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 50
antv018=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv019=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv020=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv021=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv023=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv022=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv024=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv025=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv026=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv027=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv028=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv029=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv030=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv031=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv032=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv033=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv034=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv035=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv036=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv037=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv038=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv039=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv040=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv041=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv042=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv043=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv044=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv045=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv046=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv047=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

ant_status2=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log)
ant_status3=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log)
ant_status4=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log)
ant_status5=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log)

# lado ofensor (&)
if [[ "$ant_status2" -gt "$ant_status3" ]]; then
    ofensor_ant1=$"\033[1;31m$ld_1 É OFENSOR EM FALHA(S) INTERMITENTE (&)\033[0m"
elif [[ "$ant_status3" -gt "$ant_status2" ]]; then
    ofensor_ant1=$"\033[1;31m$ld_2 É OFENSOR EM FALHA(S) INTERMITENTE (&)\033[0m"
else
    ofensor_ant1=$"\033[1;31mAMBOS LADOS COM FALHA(S) (&) IGUAIS          \033[0m"
fi

# lado ofensor (!)
if [[ "$ant_status4" -gt "$ant_status5" ]]; then
    ofensor_ant2=$"\033[1;31m$ld_1 É OFENSOR EM FALHA(S) PERSISTENTE (!)\033[0m"
elif [[ "$ant_status5" -gt "$ant_status4" ]]; then
    ofensor_ant2=$"\033[1;31m$ld_2 É OFENSOR EM FALHA(S) PERSISTENTE (!)\033[0m"
else
    ofensor_ant2=$"\033[1;31mAMBOS LADOS COM FALHA(S) (!) IGUAIS          \033[0m"
fi

GAUGE 60
#CONECTIVIDADE ANTENA(S)
      ping -c 1 -q $range1$ant_1  > /dev/null
if [[ $? -eq 0 ]]; then
    ant1="\033[1;32m$range1$ant_1 - OK \033[0m"
else
    ant1="\033[1;31m$range1$ant_1 - NOK\033[0m"
fi
ping -c 1 -q $range1$ant_2  > /dev/null
    if [[ $? -eq 0 ]]; then
        ant2="\033[1;32m$range1$ant_2 - OK \033[0m"
else
        ant2="\033[1;31m$range1$ant_2 - NOK\033[0m"
fi
GAUGE 70
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 75
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_0     $hd_0     $mem_1     $temp_1" >> /home/pi/Analista.log
echo -e "$vers_1          $vers_2          $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------STATUS DO SERVIÇO-------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$serv_slt     $leitura_cruzada1      $config_antena1$antena_p_l1 $antena_r_l1    $config_antena2$antena_p_l2 $antena_r_l2"  >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------RESULTADO HOJE----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$rein0 $rein1         $rein2" >> /home/pi/Analista.log
echo -e "ANTENA $ant_1: $rg_ant0 \t\t$rg_antv00 \t\t     $rg_antv000" >> /home/pi/Analista.log
echo -e "ANTENA $ant_2: $rg_ant1 \t\t$rg_antv01 \t\t     $rg_antv001" >> /home/pi/Analista.log
echo -e "MODELO DO LEITOR: $model_ant        $ofensor_ant1         $ofensor_ant2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33m$ld_1\t\t\t\t     $ld_2\t\t\t\t $ld_1\t\t\t\t     $ld_2\033[0m" >> /home/pi/Analista.log
GAUGE 85
echo -e "\033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m           \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m  \t\t \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m           \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m" >> /home/pi/Analista.log
echo -e "ÀS 00: $ant00 \t $antv00 \t $antv000 \t\t $ant01 \t $antv01 \t $antv001 \t\t ÀS 12: $ant24 \t $antv24 \t $antv024 \t\t $ant25 \t $antv25 \t $antv025" >> /home/pi/Analista.log
echo -e "ÀS 01: $ant02 \t $antv02 \t $antv002 \t\t $ant03 \t $antv03 \t $antv003 \t\t ÀS 13: $ant26 \t $antv26 \t $antv026 \t\t $ant27 \t $antv27 \t $antv027" >> /home/pi/Analista.log
echo -e "ÀS 02: $ant04 \t $antv04 \t $antv004 \t\t $ant05 \t $antv05 \t $antv005 \t\t ÀS 14: $ant28 \t $antv28 \t $antv028 \t\t $ant29 \t $antv29 \t $antv029" >> /home/pi/Analista.log
echo -e "ÀS 03: $ant06 \t $antv06 \t $antv006 \t\t $ant07 \t $antv07 \t $antv007 \t\t ÀS 15: $ant30 \t $antv30 \t $antv030 \t\t $ant31 \t $antv31 \t $antv031" >> /home/pi/Analista.log
echo -e "ÀS 04: $ant08 \t $antv08 \t $antv008 \t\t $ant09 \t $antv09 \t $antv009 \t\t ÀS 16: $ant32 \t $antv32 \t $antv032 \t\t $ant33 \t $antv33 \t $antv033" >> /home/pi/Analista.log
echo -e "ÀS 05: $ant10 \t $antv10 \t $antv010 \t\t $ant11 \t $antv11 \t $antv011 \t\t ÀS 17: $ant34 \t $antv34 \t $antv034 \t\t $ant35 \t $antv35 \t $antv035" >> /home/pi/Analista.log
echo -e "ÀS 06: $ant12 \t $antv12 \t $antv012 \t\t $ant13 \t $antv13 \t $antv013 \t\t ÀS 18: $ant36 \t $antv36 \t $antv036 \t\t $ant37 \t $antv37 \t $antv037" >> /home/pi/Analista.log
echo -e "ÀS 07: $ant14 \t $antv14 \t $antv014 \t\t $ant15 \t $antv15 \t $antv015 \t\t ÀS 19: $ant38 \t $antv38 \t $antv038 \t\t $ant39 \t $antv39 \t $antv039" >> /home/pi/Analista.log
echo -e "ÀS 08: $ant16 \t $antv16 \t $antv016 \t\t $ant17 \t $antv17 \t $antv017 \t\t ÀS 20: $ant40 \t $antv40 \t $antv040 \t\t $ant41 \t $antv41 \t $antv041" >> /home/pi/Analista.log
echo -e "ÀS 09: $ant18 \t $antv18 \t $antv018 \t\t $ant19 \t $antv19 \t $antv019 \t\t ÀS 21: $ant42 \t $antv42 \t $antv042 \t\t $ant43 \t $antv43 \t $antv043" >> /home/pi/Analista.log
echo -e "ÀS 10: $ant20 \t $antv20 \t $antv020 \t\t $ant21 \t $antv21 \t $antv021 \t\t ÀS 22: $ant44 \t $antv44 \t $antv044 \t\t $ant45 \t $antv45 \t $antv045" >> /home/pi/Analista.log
echo -e "ÀS 11: $ant22 \t $antv22 \t $antv022 \t\t $ant23 \t $antv23 \t $antv023 \t\t ÀS 23: $ant46 \t $antv46 \t $antv046 \t\t $ant47 \t $antv47 \t $antv047" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datav--------------------------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 95
sed -i '/^$/d'  /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_antena_outra_data() {

echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS ANTENA - OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
# Data da pesquisa
datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)
GAUGE 5
# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort |  cut -c 1 | grep $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | cut -c 1 | grep $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 10
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')

GAUGE 15
# TIPO DE SERVIÇO
tipo_servico=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)")
if echo "$tipo_servico" | grep -q "saturno3"; then
    serv_slt="\033[0;35mO SERVIÇO UTILIZADO É O SATURNO 3\033[0m"
    echo "$serv_slt" >> /home/pi/Analista.sh
elif echo "$tipo_servico" | grep -q "slt"; then
    # Verifica o tipo de serviço SLT1 ou SLT2
    servico1=$(ls /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) 2>/dev/null | wc -l | awk '{if ($1 == 0) {print "\033[0;35mO SERVIÇO UTILIZADO O SLT\033[0m"} else {print "\033[0;35mO SERVIÇO UTILIZADO A SLT\033[0m"}}')
    echo "$servico1" >> /home/pi/Analista.sh
    serv_slt="$servico1"
else
    serv_slt="\033[1;31mVALIDAR O ARQUIVO /usr/bin/autoStart.sh COM O TIPO DE SERVIÇO CORRETO\033[0m"
    echo "$serv_slt" >> /home/pi/Analista.sh
fi
GAUGE 20
# Resultado geral
rd_ant0=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM VEÍCULO(S) LIDO(S)\033[0m"} else {print "\033[1;32m"$1" VEÍCULO(S) LIDO(S)  \033[0m"}}')
rd_antv00=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ABAIXO DE 30 MINUTOS \033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ABAIXO DE 30 MINUTOS\033[0m"}}')
rd_antv000=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ACIMA DE 1 HORA\033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ACIMA DE 1 HORA\033[0m"}}')

rd_ant1=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | uniq | wc -l| awk '{if ($1 == 0) {print "\033[1;31mSEM VEÍCULO(S) LIDO(S)\033[0m"} else {print "\033[1;32m"$1" VEÍCULO(S) LIDO(S)  \033[0m"}}')
rd_antv01=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ABAIXO DE 30 MINUTOS \033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ABAIXO DE 30 MINUTOS\033[0m"}}')
rd_antv001=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM TRAVAMENTO ACIMA DE 1 HORA\033[0m"} else {print "\033[1;31m"$1" TRAVAMENTO(S) ACIMA DE 1 HORA\033[0m"}}')
GAUGE 25

# LEITURA DE TAG DO ABASTECE (HOJE) BASEADO NA HORA
ant00=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant01=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant02=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant03=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant04=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant05=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant06=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant07=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant08=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant09=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant10=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant11=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant12=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant13=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant14=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant15=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant16=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant17=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant18=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant19=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant20=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant21=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant22=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant23=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant24=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant25=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant26=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant27=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant28=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant29=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant30=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant31=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant32=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant33=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant34=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant35=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant36=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant37=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant38=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant39=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant40=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant41=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant42=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant43=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant44=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant45=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant46=$(grep -iaE "I 7 ${ld1}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant47=$(grep -iaE "I 7 ${ld2}" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')

# LEITURA (VIRTUAL) DE TAG DO ABASTECE BASEADO NO TRAVAMENTO DA ANTENA ATÉ 30 MINUTOS
antv00=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv01=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv02=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv03=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv04=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv05=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv06=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv07=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv08=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv09=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv10=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv11=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv12=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv13=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv14=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv15=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv16=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv17=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv18=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv19=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv20=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv21=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv22=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv23=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv24=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv25=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv26=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv27=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv28=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv29=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv30=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv31=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv32=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv33=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv34=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv35=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv36=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv37=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv38=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv39=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv40=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv41=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv42=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv43=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv44=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv45=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv46=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv47=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

# LEITURA (VIRTUAL) DE TAG DO ABASTECE BASEADO NO TRAVAMENTO DA ANTENA ACIMA DE 1 HORA
antv000=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv001=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv002=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv003=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv004=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv005=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv006=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv007=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv008=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv009=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv010=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv011=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv012=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv013=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv014=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv015=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv016=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv017=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv018=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv019=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv020=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv021=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv022=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv023=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv024=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv025=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv026=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv027=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv028=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv029=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv030=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv031=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv032=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv033=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv034=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv035=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv036=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv037=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv038=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv039=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv040=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv041=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv042=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv043=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv044=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv045=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv046=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv047=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

ant_status2=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia})
ant_status3=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia})
ant_status4=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia})
ant_status5=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia})

# lado ofensor (&)
if [[ "$ant_status2" -gt "$ant_status3" ]]; then
    ofensor_ant1=$"\033[1;31m$ld_1 É OFENSOR EM FALHA(S) INTERMITENTE (&)\033[0m"
elif [[ "$ant_status3" -gt "$ant_status2" ]]; then
    ofensor_ant1=$"\033[1;31m$ld_2 É OFENSOR EM FALHA(S) INTERMITENTE (&)\033[0m"
else
    ofensor_ant1=$"\033[1;31mAMBOS LADOS COM FALHA(S) (&) IGUAIS          \033[0m"
fi

# lado ofensor (!)
if [[ "$ant_status4" -gt "$ant_status5" ]]; then
    ofensor_ant2=$"\033[1;31m$ld_1 É OFENSOR EM FALHA(S) PERSISTENTE (!)\033[0m"
elif [[ "$ant_status5" -gt "$ant_status4" ]]; then
    ofensor_ant2=$"\033[1;31m$ld_2 É OFENSOR EM FALHA(S) PERSISTENTE (!)\033[0m"
else
    ofensor_ant2=$"\033[1;31mAMBOS LADOS COM FALHA(S) (!) IGUAIS          \033[0m"
fi

echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_0     $hd_0     $mem_1     $temp_1" >> /home/pi/Analista.log
echo -e "$vers_1          $vers_2          $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------RESULTADO DO DIA ${dia}-${mes}-${ano} ----------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
echo -e "ANTENA $ant_1: $rd_ant0          $rd_antv00                 $rd_antv000" >> /home/pi/Analista.log
echo -e "ANTENA $ant_2: $rd_ant1          $rd_antv01                 $rd_antv001" >> /home/pi/Analista.log
echo -e "                                            $ofensor_ant1       $ofensor_ant2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------STATUS DO SERVIÇO--------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33m$ld_1\t\t\t\t     $ld_2\t\t\t\t $ld_1\t\t\t\t     $ld_2\033[0m" >> /home/pi/Analista.log
echo -e "\033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m           \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m  \t\t \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m           \033[1;32mTAG LIDO\033[0m \t \033[1;31m&\033[0m \t \033[1;31m!\033[0m" >> /home/pi/Analista.log
echo -e "ÀS 00: $ant00 \t $antv00 \t $antv000 \t\t $ant01 \t $antv01 \t $antv001 \t\t ÀS 12: $ant24 \t $antv24 \t $antv024 \t\t $ant25 \t $antv25 \t $antv025" >> /home/pi/Analista.log
echo -e "ÀS 01: $ant02 \t $antv02 \t $antv002 \t\t $ant03 \t $antv03 \t $antv003 \t\t ÀS 13: $ant26 \t $antv26 \t $antv026 \t\t $ant27 \t $antv27 \t $antv027" >> /home/pi/Analista.log
echo -e "ÀS 02: $ant04 \t $antv04 \t $antv004 \t\t $ant05 \t $antv05 \t $antv005 \t\t ÀS 14: $ant28 \t $antv28 \t $antv028 \t\t $ant29 \t $antv29 \t $antv029" >> /home/pi/Analista.log
echo -e "ÀS 03: $ant06 \t $antv06 \t $antv006 \t\t $ant07 \t $antv07 \t $antv007 \t\t ÀS 15: $ant30 \t $antv30 \t $antv030 \t\t $ant31 \t $antv31 \t $antv031" >> /home/pi/Analista.log
echo -e "ÀS 04: $ant08 \t $antv08 \t $antv008 \t\t $ant09 \t $antv09 \t $antv009 \t\t ÀS 16: $ant32 \t $antv32 \t $antv032 \t\t $ant33 \t $antv33 \t $antv033" >> /home/pi/Analista.log
echo -e "ÀS 05: $ant10 \t $antv10 \t $antv010 \t\t $ant11 \t $antv11 \t $antv011 \t\t ÀS 17: $ant34 \t $antv34 \t $antv034 \t\t $ant35 \t $antv35 \t $antv035" >> /home/pi/Analista.log
echo -e "ÀS 06: $ant12 \t $antv12 \t $antv012 \t\t $ant13 \t $antv13 \t $antv013 \t\t ÀS 18: $ant36 \t $antv36 \t $antv036 \t\t $ant37 \t $antv37 \t $antv037" >> /home/pi/Analista.log
echo -e "ÀS 07: $ant14 \t $antv14 \t $antv014 \t\t $ant15 \t $antv15 \t $antv015 \t\t ÀS 19: $ant38 \t $antv38 \t $antv038 \t\t $ant39 \t $antv39 \t $antv039" >> /home/pi/Analista.log
echo -e "ÀS 08: $ant16 \t $antv16 \t $antv016 \t\t $ant17 \t $antv17 \t $antv017 \t\t ÀS 20: $ant40 \t $antv40 \t $antv040 \t\t $ant41 \t $antv41 \t $antv041" >> /home/pi/Analista.log
echo -e "ÀS 09: $ant18 \t $antv18 \t $antv018 \t\t $ant19 \t $antv19 \t $antv019 \t\t ÀS 21: $ant42 \t $antv42 \t $antv042 \t\t $ant43 \t $antv43 \t $antv043" >> /home/pi/Analista.log
echo -e "ÀS 10: $ant20 \t $antv20 \t $antv020 \t\t $ant21 \t $antv21 \t $antv021 \t\t ÀS 22: $ant44 \t $antv44 \t $antv044 \t\t $ant45 \t $antv45 \t $antv045" >> /home/pi/Analista.log
echo -e "ÀS 11: $ant22 \t $antv22 \t $antv022 \t\t $ant23 \t $antv23 \t $antv023 \t\t ÀS 23: $ant46 \t $antv46 \t $antv046 \t\t $ant47 \t $antv47 \t $antv047" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datap ----------------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d'  /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_antena_ultimos_30_dias() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS ANTENA - ÚLTIMOS 30 DIAS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
#Serviço utilizado
servico_slt1=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)" | wc -l | awk '{if ($1 == 2) {print "\033[1;31mSerá Necessário validar o serviço ativo na pasta /usr/bin/autoStartabastece.sh \033[0m"} else {print ""}}')
servico_slt2=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)" | grep -ia "Saturno3" | wc -l | awk '{if ($1 == 1) {print "\033[1;32mO SERVIÇO ATIVO É O SATURNO3\033[0m"} else {print ""}}')
servico_slt3=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)" | grep "slt" | wc -l | awk '{if ($1 == 1) {print "\033[1;32mO SERVIÇO ATIVO É O SLT /usr/bin/autoStartabastece.sh \033[0m"} else {print ""}}')
GAUGE 5
# Leitura de tag - Por dias (LADO 1)
ant_l1_00=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_01=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_02=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_03=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_04=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_05=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_06=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_07=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_08=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_09=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_10=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_11=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_12=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_13=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_14=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_15=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_16=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_17=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_18=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_19=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_20=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_21=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_22=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_23=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_24=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_25=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_26=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_27=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_28=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_29=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l1_30=$(grep -iaE "I 7 "$ld1 /var/abastece/logs/lado*/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
GAUGE 10
# Leitura de tag - Por dias (LADO 2)
ant_l2_00=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_01=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_02=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_03=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_04=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_05=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_06=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_07=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_08=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_09=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_10=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_11=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_12=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_13=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_14=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_15=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_16=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_17=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_18=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_19=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_20=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_21=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_22=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_23=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_24=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_25=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_26=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_27=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_28=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_29=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ant_l2_30=$(grep -iaE "I 7 "$ld2 /var/abastece/logs/lado*/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{print $8}' | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
GAUGE 20
# Leitura Virtual (LADO 1)- Abaixo de 30 min
antv_l1_00=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_01=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_02=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_03=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_04=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_05=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_06=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_07=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_08=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_09=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_10=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_11=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_12=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_13=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_14=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_15=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_16=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_17=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_18=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_19=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_20=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_20=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_21=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_22=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_23=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_24=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_25=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_26=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_27=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_28=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_29=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l1_30=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 30
# Leitura Virtual (LADO 2)- Abaixo de 30 min
antv_l2_00=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_01=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_02=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_03=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_04=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_05=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_06=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_07=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_08=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_09=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_10=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_11=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_12=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_13=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_14=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_15=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_16=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_17=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_18=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_19=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_20=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_20=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_21=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_22=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_23=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_24=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_25=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_26=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_27=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_28=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_29=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antv_l2_30=$(grep -iac "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

GAUGE 40
# Leitura Virtual (LADO 1)- Acima de 1 hora
antvv_l1_00=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_01=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_02=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_03=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_04=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_05=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_06=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_07=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_08=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_09=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_10=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_11=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_12=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_13=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_14=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_15=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_16=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_17=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_18=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_19=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_20=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_20=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_21=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_22=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_23=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_24=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_25=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_26=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_27=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_28=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_29=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l1_30=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 50
# Leitura Virtual (LADO 2)- Acima de 1 hora
antvv_l2_00=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_01=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_02=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_03=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_04=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_05=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_06=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_07=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_08=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_09=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_10=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_11=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_12=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_13=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_14=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_15=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_16=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_17=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_18=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_19=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_20=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_20=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_21=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_22=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_23=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_24=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_25=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_26=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_27=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_28=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_29=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
antvv_l2_30=$(grep -iac "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

GAUGE 60
consulta="/var/abastece/logs/lado1/abastece.log.$data"
consulta="/var/abastece/logs/lado2/abastece.log.$data"

f_pers_l1=0  # Inicializa o contador de falhas persistente (!)
f_pers_l2=0
f_int_l1=0  # Inicializa o contador de falhas intermitente (&)
f_int_l2=0

# Verifica os logs de hoje (sem extensão)
if [[ -f "/var/abastece/logs/lado1/abastece.log" ]]; then
  count=$(grep -iac "eva;01 07........ ....... !" "/var/abastece/logs/lado1/abastece.log")
  f_pers_l1=$((f_pers_l1 + count))

  count=$(grep -iac "eva;01 07........ ....... &" "/var/abastece/logs/lado1/abastece.log")
  f_int_l1=$((f_int_l1 + count))
fi

if [[ -f "/var/abastece/logs/lado2/abastece.log" ]]; then
  count=$(grep -iac "eva;01 07........ ....... !" "/var/abastece/logs/lado2/abastece.log")
  f_pers_l2=$((f_pers_l2 + count))

  count=$(grep -iac "eva;01 07........ ....... &" "/var/abastece/logs/lado2/abastece.log")
  f_int_l2=$((f_int_l2 + count))
fi

# Verifica os logs de ontem
data=$(date -d "yesterday" +%Y-%m-%d)
consulta="/var/abastece/logs/lado1/abastece.log.$data"
if [[ -f "$consulta" ]]; then
  count=$(grep -iac "eva;01 07........ ....... !" "$consulta")
  f_pers_l1=$((f_pers_l1 + count))

  count=$(grep -iac "eva;01 07........ ....... &" "$consulta")
  f_int_l1=$((f_int_l1 + count))
fi

consulta="/var/abastece/logs/lado2/abastece.log.$data"
if [[ -f "$consulta" ]]; then
  count=$(grep -iac "eva;01 07........ ....... !" "$consulta")
  f_pers_l2=$((f_pers_l2 + count))

  count=$(grep -iac "eva;01 07........ ....... &" "$consulta")
  f_int_l2=$((f_int_l2 + count))
fi

# Loop de "2 days ago" até "30 days ago"
for ((i=2; i<=30; i++)); do
  data=$(date -d "$i days ago" +%Y-%m-%d)

  # Verifica os logs do lado 1
  consulta="/var/abastece/logs/lado1/abastece.log.$data"
  if [[ -f "$consulta" ]]; then
    count=$(grep -iac "eva;01 07........ ....... !" "$consulta")
    f_pers_l1=$((f_pers_l1 + count))

    count=$(grep -iac "eva;01 07........ ....... &" "$consulta")
    f_int_l1=$((f_int_l1 + count))
  fi

  # Verifica os logs do lado 2
  consulta="/var/abastece/logs/lado2/abastece.log.$data"
  if [[ -f "$consulta" ]]; then
    count=$(grep -iac "eva;01 07........ ....... !" "$consulta")
    f_pers_l2=$((f_pers_l2 + count))

    count=$(grep -iac "eva;01 07........ ....... &" "$consulta")
    f_int_l2=$((f_int_l2 + count))
  fi
done


if [ "$f_pers_l1" -gt "$f_pers_l2" ]; then
  p1_ofensor_pers="PISTA $ld_1 OFENSORA: $f_pers_l1 FALHA(S)"
  p1_ofensor_pers=""
elif [ "$f_pers_l2" -gt "$f_pers_l1" ]; then
  p2_ofensor_pers="PISTA $ld_2 OFENSORA: $f_pers_l2 FALHA(S)"
  p2_ofensor_pers=""
else
  echo "AMBAS PISTAS POSSUI $f_pers_l2 FALHA(S)"
fi

# Transações (últimos 30 dias)
GAUGE 85
ab0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab8=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab9=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab32=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab33=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab34=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab35=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab36=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab37=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab38=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab39=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab40=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab41=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab42=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab43=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab44=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab45=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab46=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab47=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab48=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab49=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab50=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab51=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab52=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab53=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab54=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab55=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab56=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab57=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab58=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab59=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab60=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
ab61=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}') > /dev/null
GAUGE 90
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "A ANTENA $ant1     A ANTENA $ant2     $servico_slt1$servico_slt2$servico_slt3" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "\033[1;31m$ld_1 ANTENA INTERMITENTE (&) 30 DIAS =\033[0m $f_int_l1   \t\t\t   \033[1;31m$ld_1 ANTENA PERSISTENTE (!) 30 DIAS =\033[0m $f_pers_l1" >> /home/pi/Analista.log
echo -e "\033[1;31m$ld_2 ANTENA INTERMITENTE (&) 30 DIAS =\033[0m $f_int_l2   \t\t\t   \033[1;31m$ld_2 ANTENA PERSISTENTE (!) 30 DIAS =\033[0m $f_pers_l2" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "    \t\t\t\033[1;31m +1 HORA SEM TELA \t ATÉ 30 MIN SEM TELA\033[0m \t \033[1;32mVEÍCULOS LIDO(S) \t ABASTECIMENTO(S)\033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33mLADO \t\t\t $ld1 \t $ld2 \t\t $ld1 \t $ld2 \t\t $ld1 \t $ld2 \t\t $ld1 \t $ld2\033[0m" >> /home/pi/Analista.log
echo -e "$data1 \t $antvv_l1_00 \t $antvv_l2_00 \t\t $antv_l1_00 \t $antv_l2_00 \t\t $ant_l1_00 \t $ant_l2_00 \t\t $ab0 \t $ab1" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2 \t $antvv_l1_01 \t $antvv_l2_01 \t\t $antv_l1_01 \t $antv_l2_01 \t\t $ant_l1_01 \t $ant_l2_01 \t\t $ab2 \t $ab3" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3 \t $antvv_l1_02 \t $antvv_l2_02 \t\t $antv_l1_02 \t $antv_l2_02 \t\t $ant_l1_02 \t $ant_l2_02 \t\t $ab4 \t $ab5" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4 \t $antvv_l1_03 \t $antvv_l2_03 \t\t $antv_l1_03 \t $antv_l2_03 \t\t $ant_l1_03 \t $ant_l2_03 \t\t $ab6 \t $ab7" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5 \t $antvv_l1_04 \t $antvv_l2_04 \t\t $antv_l1_04 \t $antv_l2_04 \t\t $ant_l1_04 \t $ant_l2_04 \t\t $ab8 \t $ab9" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6 \t $antvv_l1_05 \t $antvv_l2_05 \t\t $antv_l1_05 \t $antv_l2_05 \t\t $ant_l1_05 \t $ant_l2_05 \t\t $ab10 \t $ab11" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data7 \t $antvv_l1_06 \t $antvv_l2_06 \t\t $antv_l1_06 \t $antv_l2_06 \t\t $ant_l1_06 \t $ant_l2_06 \t\t $ab12 \t $ab13" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data8 \t $antvv_l1_07 \t $antvv_l2_07 \t\t $antv_l1_07 \t $antv_l2_07 \t\t $ant_l1_07 \t $ant_l2_07 \t\t $ab14 \t $ab15" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data9 \t $antvv_l1_08 \t $antvv_l2_08 \t\t $antv_l1_08 \t $antv_l2_08 \t\t $ant_l1_08 \t $ant_l2_08 \t\t $ab16 \t $ab17" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data10 \t $antvv_l1_09 \t $antvv_l2_09 \t\t $antv_l1_09 \t $antv_l2_09 \t\t $ant_l1_09 \t $ant_l2_09 \t\t $ab18 \t $ab19" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data11 \t $antvv_l1_10 \t $antvv_l2_10 \t\t $antv_l1_10 \t $antv_l2_10 \t\t $ant_l1_10 \t $ant_l2_10 \t\t $ab20 \t $ab21" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data12 \t $antvv_l1_11 \t $antvv_l2_11 \t\t $antv_l1_11 \t $antv_l2_11 \t\t $ant_l1_11 \t $ant_l2_11 \t\t $ab22 \t $ab23" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data13 \t $antvv_l1_12 \t $antvv_l2_12 \t\t $antv_l1_12 \t $antv_l2_12 \t\t $ant_l1_12 \t $ant_l2_12 \t\t $ab24 \t $ab25" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data14 \t $antvv_l1_13 \t $antvv_l2_13 \t\t $antv_l1_13 \t $antv_l2_13 \t\t $ant_l1_13 \t $ant_l2_13 \t\t $ab26 \t $ab27" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data15 \t $antvv_l1_14 \t $antvv_l2_14 \t\t $antv_l1_14 \t $antv_l2_14 \t\t $ant_l1_14 \t $ant_l2_14 \t\t $ab28 \t $ab29" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data16 \t $antvv_l1_15 \t $antvv_l2_15 \t\t $antv_l1_15 \t $antv_l2_15 \t\t $ant_l1_15 \t $ant_l2_15 \t\t $ab30 \t $ab31" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data17 \t $antvv_l1_16 \t $antvv_l2_16 \t\t $antv_l1_16 \t $antv_l2_16 \t\t $ant_l1_16 \t $ant_l2_16 \t\t $ab32 \t $ab33" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data18 \t $antvv_l1_17 \t $antvv_l2_17 \t\t $antv_l1_17 \t $antv_l2_17 \t\t $ant_l1_17 \t $ant_l2_17 \t\t $ab34 \t $ab35" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data19 \t $antvv_l1_18 \t $antvv_l2_18 \t\t $antv_l1_18 \t $antv_l2_18 \t\t $ant_l1_18 \t $ant_l2_18 \t\t $ab36 \t $ab37" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data20 \t $antvv_l1_19 \t $antvv_l2_19 \t\t $antv_l1_19 \t $antv_l2_19 \t\t $ant_l1_19 \t $ant_l2_19 \t\t $ab38 \t $ab39" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data21 \t $antvv_l1_20 \t $antvv_l2_20 \t\t $antv_l1_20 \t $antv_l2_20 \t\t $ant_l1_20 \t $ant_l2_20 \t\t $ab40 \t $ab41" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data22 \t $antvv_l1_21 \t $antvv_l2_21 \t\t $antv_l1_21 \t $antv_l2_21 \t\t $ant_l1_21 \t $ant_l2_21 \t\t $ab42 \t $ab43" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data23 \t $antvv_l1_22 \t $antvv_l2_22 \t\t $antv_l1_22 \t $antv_l2_22 \t\t $ant_l1_22 \t $ant_l2_22 \t\t $ab44 \t $ab45" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data24 \t $antvv_l1_23 \t $antvv_l2_23 \t\t $antv_l1_23 \t $antv_l2_23 \t\t $ant_l1_23 \t $ant_l2_23 \t\t $ab46 \t $ab47" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data25 \t $antvv_l1_24 \t $antvv_l2_24 \t\t $antv_l1_24 \t $antv_l2_24 \t\t $ant_l1_24 \t $ant_l2_24 \t\t $ab48 \t $ab49" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data26 \t $antvv_l1_25 \t $antvv_l2_25 \t\t $antv_l1_25 \t $antv_l2_25 \t\t $ant_l1_25 \t $ant_l2_25 \t\t $ab50 \t $ab51" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data27 \t $antvv_l1_26 \t $antvv_l2_26 \t\t $antv_l1_26 \t $antv_l2_26 \t\t $ant_l1_26 \t $ant_l2_26 \t\t $ab52 \t $ab53" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data28 \t $antvv_l1_27 \t $antvv_l2_27 \t\t $antv_l1_27 \t $antv_l2_27 \t\t $ant_l1_27 \t $ant_l2_27 \t\t $ab54 \t $ab55" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data29 \t $antvv_l1_28 \t $antvv_l2_28 \t\t $antv_l1_28 \t $antv_l2_28 \t\t $ant_l1_28 \t $ant_l2_28 \t\t $ab56 \t $ab57" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data30 \t $antvv_l1_29 \t $antvv_l2_29 \t\t $antv_l1_29 \t $antv_l2_29 \t\t $ant_l1_29 \t $ant_l2_29 \t\t $ab58 \t $ab59" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data31 \t $antvv_l1_30 \t $antvv_l2_30 \t\t $antv_l1_20 \t $antv_l2_30 \t\t $ant_l1_30 \t $ant_l2_30 \t\t $ab60 \t $ab61" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------- $datav---------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d'  /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}


consulta_leitura_cruzada() {
GAUGE(){
echo $1 | dialog --title "CONSULTA LEITURA CRUZADA - ÚLTIMOS 7 DIAS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
clear
GAUGE 10
# Consultas do S.O
so0=$(arch | grep -ia "64" | wc -l | awk '{if ($1 == 0) {print "\033[1;31m32 BITS\033[0m"} else {print"\033[1;32m64 BITS\033[0m"}}')
hd0=$(df -h | tail -n6 | head -n1 | awk '{print"HD UTILIZADO: "$3}')
temp0=$(cat /sys/class/thermal/thermal_zone0/temp | cut -c1-2 | awk '{print "TEMP. EQUIP.: "$1,"ºC"}')

# Identifica qual é o tipo de serviço utilizado
tipo_servico=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)")
if echo "$tipo_servico" | grep -q "saturno3"; then
    serv_antena="O SERVIÇO UTILIZADO É SATURNO 3"
    echo "O SERVIÇO UTILIZADO É O SATURNO 3" >> /home/pi/Analista.log
# Verifica se o serviço é SLT
elif echo "$tipo_servico" | grep -q "slt"; then
    servico1=$(ls /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) 2>/dev/null | wc -l | awk '{if ($1 == 0) {print "O SERVIÇO UTILIZADO O SLT"} else {print "O SERVIÇO UTILIZADO A SLT"}}')
    echo "$servico1" >> /home/pi/Analista.log 2>/dev/null
# Serviço não reconhecido
else
    echo "FAVOR, Atualizar o arquivo /usr/bin/autoStart.sh com o serviço correspondente!" >> /home/pi/Analista.log 2>/dev/null
fi
clear
GAUGE 30
if grep -ia "O SERVIÇO UTILIZADO É O SATURNO 3" /home/pi/Analista.log; then
   	serv_antenas0=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas1=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "yesterday" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas2=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "2 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas3=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "3 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas4=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "4 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas5=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "5 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas6=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "6 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d)
    serv_antenas10=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas11=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "yesterday" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas13=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "3 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas12=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "2 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas14=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "4 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas15=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "5 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas16=$(grep -ia "290 07*" /var/abastece/SLT/log/SLT_$(date -d "6 days ago" +%Y%m%d.txt) | awk 'BEGIN {FS = " "} {print $9,$3,$4,$5}' | sort | uniq | sort -r | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    db1=$(grep -oP 'fs="\K\d+' /var/abastece/SLT/sltStatus.xml | head -n1)
    db2=$(grep -oP 'fs="\K\d+' /var/abastece/SLT/sltStatus.xml | tail -n1)
    rssi1=$(grep -oP 'rssie="-?\K\d+' /var/abastece/SLT/sltStatus.xml | head -n1)
    rssi2=$(grep -oP 'rssie="-?\K\d+' /var/abastece/SLT/sltStatus.xml | tail -n1)
GAUGE 40
elif [[ "$servico1" == "O SERVIÇO UTILIZADO A SLT" ]]; then
    serv_antenas0=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas1=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "yesterday" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas2=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "2 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas3=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "3 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas4=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "4 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas5=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "5 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas6=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "6 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d)
    serv_antenas10=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas11=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "yesterday" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas12=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "2 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas13=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "3 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas14=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "4 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas15=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "5 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas16=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date -d "6 days ago" +%Y%m%d_*.txt) | cut -c98-103,123-133 | uniq | awk '{print $4,$1,$2,$3}' | sort | uniq | awk '{print $1}' | uniq -d | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    db1=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | head -n1)
    db2=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | tail -n1)
    rssi1=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | head -n1 | cut -c7-)
    rssi2=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | tail -n1 | cut -c7-)
GAUGE 50
elif [[ "$servico1" == "O SERVIÇO UTILIZADO O SLT" ]]; then
    serv_antenas0=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date +%Y%m%d*.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas1=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "yesterday" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas2=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "2 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas3=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "3 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas4=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "4 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas5=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "5 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas6=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "6 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l)
    serv_antenas10=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date +%Y%m%d*.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas11=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "yesterday" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas12=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "2 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas13=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "3 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas14=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "4 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas15=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "5 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    serv_antenas16=$(grep -ia "290 07*" /var/abastece/SLT/Log/SLT7_$(date -d "6 days ago" +%Y%m%d.log) | cut -c2-23,30-37,57-67 | awk '{print $6,$3,$4,$5}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "          \033[1;32mNÃO IDENTIFICADO MESMO TAG LIDO NAS DUAS PISTA\033[0m"} else {print "\033[1;31m          "$1,"DISPOSITIVO(S) LIDO NAS DUAS PISTAS\033[0m"}}')
    db1=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | head -n1)
    db2=$(grep -o "..db" /var/abastece/SLT/configpista/ifpistas.ini | tail -n1)
    rssi1=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | head -n1 | cut -c7-)
    rssi2=$(grep -o "rssiE=.." /var/abastece/SLT/configpista/ifpistas.ini | tail -n1 | cut -c7-)
fi
GAUGE 70
sed -i 's/^O SERVIÇO UTILIZADO *//g' /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$serv_antena    SO $so0   $hd0   $temp0" >>/home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$ant1 \t POTÊNCIA DA ANTENA - $ld_1: $db1 \t FILTRO RSSI - $ld_1: $rssi1" >>/home/pi/Analista.log
echo -e "$ant2 \t POTÊNCIA DA ANTENA - $ld_2: $db1 \t FILTRO RSSI - $ld_2: $rssi2" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data1\t  $serv_antenas10" >>/home/pi/Analista.log
echo -e "$serv_antenas0" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2\t  $serv_antenas11" >>/home/pi/Analista.log
echo -e "$serv_antenas1" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3\t  $serv_antenas12" >>/home/pi/Analista.log
echo -e "$serv_antenas2" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4\t  $serv_antenas13" >>/home/pi/Analista.log
echo -e "$serv_antenas3" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5\t  $serv_antenas14" >>/home/pi/Analista.log
echo -e "$serv_antenas4" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6\t  $serv_antenas15" >>/home/pi/Analista.log
echo -e "$serv_antenas5" >>/home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data7\t  $serv_antenas16" >>/home/pi/Analista.log
echo -e "$serv_antenas6" >>/home/pi/Analista.log
echo -e "\033[0;33m------------------ $datav-------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}


consulta_camera() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "CÂMERA OCR" \
            --menu "Selecione uma opção e pressione enter:" 15 80 4 \
            1 "CONSULTA - HOJE" \
            2 "CONSULTA - OUTRA DATA" \
            3 "CONSULTA - ÚLTIMOS 30 DIAS" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_camera_hoje
                ;;
            2)
                consulta_camera_outra_data
                ;;
            3)
                consulta_camera_ultimos_30_dias
                ;;
            0)
                break
                ;;
        esac
    done
}

consulta_camera_hoje() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CÂMERA OCR - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}
GAUGE 10
so_01=$(arch | grep -ia "64" | wc -l | awk '{if ($1 == 0) {print "\033[1;31m32 BITS\033[0m"} else {print"\033[1;32m64 BITS\033[0m"}}')
hd_01=$(df -h | tail -n6 | head -n1 | awk '{print"\033[1;31mHD UTILIZADO: "$3"\033[0m"}')
mem_11=$(free -m -t | head -n2 | tail -n1 | awk '{print "\033[1;31mMEMÓRIA UTILIZADA :"$3"\033[0m"}')
cpu_11=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' | awk '{print "A CPU UTILIZA",$1,"%"}')
temp_11=$(cat /sys/class/thermal/thermal_zone0/temp | cut -c1-2 | awk '{print "TEMPERATURA: "$1"ºC"}')
bios_year1=$(echo 'SemParar' | sudo -S sudo dmidecode | grep -ia "release" | awk '{print $3}' | cut -d'/' -f3 | awk '{print "\033[0;35mFABRICAÇÃO DA PILHA: "$1"\033[0m"}') 

#Consulta VPAR
vpar1=$(find /home/pi/vpar/ -type f \( -iname "*.v2c" -o -iname "*.c2v" \) | wc -l | awk '{if ($1 == 0) {print "NÃO ENCONTRADO LICENÇA VPAR "} else {print"\033[1;32mIDENTIFICADO LICENÇA DO VPAR\033[0m"}}')
vpar2=$(grep -ia "Patente.ReaderPlate"  /home/pi/patente/log/patente.log | grep -c $(date +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR LOG DO VPAR\033[0m"} else {print "                   "}}')
vpar3=$(grep -ia 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mLICENÇA CLONADA\033[0m"}}')
vpar4=$(grep -ia "$(date '+%Y-%m-%d %H:%M')" /home/pi/patente/log/patente.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVPAR TRAVADO\033[0m"} else {print "            "}}')
vpar_service=$(serv_vp=$(systemctl status vpar.service | grep -ia "active" | awk '{print "INICIADO DESDE: "$6,$7}'); [[ "$serv_vp" == *"INICIADO DESDE:"* ]] && echo -e "\033[1;32m SERVIÇO VPAR ESTÁ $serv_vp \033[0m" || echo -e "\033[1;31mSERVIÇO VPAR ESTÁ PARADO/TRAVADO\033[0m")

# Total Whitelist Câmera
tabast_sca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -iac "AAA1111")
tabast_sca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -iac "AAA1111")
GAUGE 30
abast_ca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -v "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;32mLIBERAÇÃO(ÕES) COM PLACA\033[0m"}}')
abast_ca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -v "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;32mLIBERAÇÃO(ÕES) COM PLACA\033[0m"}}')
abast_sca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -ia "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print "                         "} else {print $1,"\033[1;31mLIBERAÇÃO(ÕES) SEM PLACA\033[0m"}}')
abast_sca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -ia "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print "                         "} else {print $1,"\033[1;31mLIBERAÇÃO(ÕES) SEM PLACA\033[0m"}}')

# Total Abastecimento(s) quantidade
tabast0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -iac $ld1)
tabast1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -iac $ld2)


typ_cam11=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Dahua      "}}')
typ_cam12=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"HikVision  "}}')
typ_cam13=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Pumatronix "}}')

typ_cam21=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Dahua"}}')
typ_cam22=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"HikVision"}}')
typ_cam23=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Pumatronix"}}')

GAUGE 50
# Verifica se ambas as variáveis estão zeradas
if [ $tabast_sca1 -eq 0 ] && [ $tabast_sca2 -eq 0 ]; then
  Whitelist="SEM TRANSAÇÕES NO $ld1 e $ld2"
else
  # Calcula as porcentagens se houver ocorrências
  if [ $tabast0 -gt 0 ]; then
    wtl1=$(( (tabast_sca1 * 100) / tabast0 ))
  else
    wtl1=0
  fi

  if [ $tabast1 -gt 0 ]; then
    wtl2=$(( (tabast_sca2 * 100) / tabast1 ))
  else
    wtl2=0
  fi
fi
GAUGE 60
# Consulta captura pista 1
cam_op100=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "00:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 00 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 00 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op101=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "01:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 01 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 01 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op102=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "02:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 02 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 02 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op103=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "03:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 03 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 03 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op104=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "04:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 04 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 04 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op105=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "05:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 05 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 05 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op106=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "06:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 06 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 06 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op107=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "07:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 07 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 07 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op108=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "08:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 08 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 08 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op109=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "09:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 09 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 09 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op110=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "10:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 10 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 10 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op111=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "11:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 11 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 11 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op112=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "12:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 12 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 12 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op113=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "13:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 13 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 13 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op114=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "14:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 14 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 14 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op115=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "15:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 15 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 15 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op116=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "16:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 16 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 16 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op117=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "17:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 17 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 17 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op118=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "18:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 18 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 18 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op119=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "19:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 19 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 19 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op120=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "20:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 20 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 20 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op121=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "21:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 21 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 21 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op122=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "22:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 22 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 22 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op123=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | grep -c "23:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 23 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 23 "$1" Placa(s) capturada(s)\033[0m"}}')
GAUGE 70

# Consulta captura pista 2
cam_op200=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "00:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 00 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 00 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op201=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "01:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 01 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 01 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op202=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "02:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 02 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 02 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op203=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "03:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 03 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 03 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op204=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "04:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 04 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 04 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op205=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "05:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 05 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 05 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op206=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "06:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 06 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 06 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op207=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "07:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 07 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 07 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op208=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "08:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 08 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 08 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op209=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "09:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 09 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 09 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op210=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "10:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 10 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 10 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op211=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "11:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 11 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 11 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op212=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "12:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 12 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 12 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op213=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "13:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 13 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 13 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op214=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "14:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 14 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 14 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op215=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "15:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 15 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 15 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op216=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "16:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 16 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 16 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op217=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "17:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 17 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 17 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op218=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "18:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 18 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 18 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op219=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "19:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 19 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 19 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op220=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "20:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 20 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 20 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op221=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "21:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 21 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 21 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op222=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "22:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 22 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 22 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op223=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | grep -c "23:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 23 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 23 "$1" Placa(s) capturada(s)\033[0m"}}')

GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi

echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 90
echo -e "\033[0;33m----------------------------------------------------------- CONFIGURAÇÕES ---------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_01           $hd_01           $mem_11          $temp_11          $bios_year1" >> /home/pi/Analista.log
echo -e "$vpar_service    $vpar1    $vpar2    $vpar3    $vpar4" >> /home/pi/Analista.log
echo -e "$ld_1 \t $typ_cam11$typ_cam12$typ_cam13   \033[1;32mABASTECIMENTO(S): $tabast0 \t\t\t \033[0m $abast_sca1 \t\t \033[1;31m WHITELIST: $wtl1%      $Whitelist \033[0m" >> /home/pi/Analista.log
echo -e "$ld_2 \t $typ_cam21$typ_cam22$typ_cam23    \033[1;32mABASTECIMENTO(S): $tabast1 \t\t\t \033[0m $abast_sca2 \t\t \033[1;31m WHITELIST: $wtl2% \033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$rein0 $rein1    $rein2" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------RESULTADO HOJE----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\t$ld_1 \t\t\t\t  $ld_2 \t\t\t\t $ld_1 \t\t\t $ld_2" >> /home/pi/Analista.log
echo -e "$cam_op100 \t $cam_op200       \t$cam_op112   $cam_op212" >> /home/pi/Analista.log
echo -e "$cam_op101 \t $cam_op201       \t$cam_op113   $cam_op213" >> /home/pi/Analista.log
echo -e "$cam_op102 \t $cam_op202       \t$cam_op114   $cam_op214" >> /home/pi/Analista.log
echo -e "$cam_op103 \t $cam_op203       \t$cam_op115   $cam_op215" >> /home/pi/Analista.log
echo -e "$cam_op104 \t $cam_op204       \t$cam_op116   $cam_op216" >> /home/pi/Analista.log
echo -e "$cam_op105 \t $cam_op205       \t$cam_op117   $cam_op217" >> /home/pi/Analista.log
echo -e "$cam_op106 \t $cam_op206       \t$cam_op118   $cam_op218" >> /home/pi/Analista.log
echo -e "$cam_op107 \t $cam_op207       \t$cam_op119   $cam_op219" >> /home/pi/Analista.log
echo -e "$cam_op108 \t $cam_op208       \t$cam_op120   $cam_op220" >> /home/pi/Analista.log
echo -e "$cam_op109 \t $cam_op209       \t$cam_op121   $cam_op221" >> /home/pi/Analista.log
echo -e "$cam_op110 \t $cam_op210       \t$cam_op122   $cam_op222" >> /home/pi/Analista.log
echo -e "$cam_op111 \t $cam_op211       \t$cam_op123   $cam_op223" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datav--------------------------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_camera_outra_data() {

echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CÂMERA OCR - OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}

datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)

# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 10
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')

#Consulta VPAR
vpar1=$(find /home/pi/vpar/ -type f \( -iname "*.v2c" -o -iname "*.c2v" \) | wc -l | awk '{if ($1 == 0) {print "NÃO ENCONTRADO LICENÇA VPAR "} else {print"\033[1;32mIDENTIFICADO LICENÇA DO VPAR\033[0m"}}')
vpar2=$(grep -ia "Patente.ReaderPlate"  /home/pi/patente/log/patente.log | grep -c $(date +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR LOG DO VPAR\033[0m"} else {print "                   "}}')
vpar3=$(grep -iac 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mLICENÇA CLONADA\033[0m"}}')
vpar4=$(grep -iac "$(date '+%Y-%m-%d %H:%M')" /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print "\033[1;31mVPAR TRAVADO\033[0m"} else {print "            "}}')
vpar_service=$(serv_vp=$(systemctl status vpar.service | grep -ia "active" | awk '{print "INICIADO DESDE: "$6,$7}'); [[ "$serv_vp" == *"INICIADO DESDE:"* ]] && echo -e "\033[1;32m SERVIÇO $serv_vp \033[0m" || echo -e "\033[1;31mSERVIÇO PARADO/TRAVADO\033[0m")
GAUGE 10
# Abastecimento - Sem Placa
abast_ca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -v "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;32mLIBERAÇÃO(ÕES) COM PLACA\033[0m"}}')
abast_ca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -v "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;32mLIBERAÇÃO(ÕES) COM PLACA\033[0m"}}')
abast_sca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print "                         "} else {print $1,"\033[1;31mLIBERAÇÃO(ÕES) SEM PLACA\033[0m"}}')
abast_sca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "AAA1111" | grep -iac "09 07*" | awk '{if ($1 == 0) {print "                         "} else {print $1,"\033[1;31mLIBERAÇÃO(ÕES) SEM PLACA\033[0m"}}')

# Total Abastecimento(s) quantidade
tabast0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -iac $ld1)
tabast1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -iac $ld2)

# Total Whitelist Câmera
grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log | grep -vc "AAA1111"
tabast_sca1=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "AAA1111")
tabast_sca2=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iac "AAA1111")

typ_cam11=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Dahua     "}}')
typ_cam12=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"HikVision "}}')
typ_cam13=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Pumatronix"}}')

typ_cam21=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Dahua     "}}')
typ_cam22=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"HikVision "}}')
typ_cam23=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Pumatronix"}}')

GAUGE 20
# Verifica se ambas as variáveis estão zeradas
if [ $tabast0 -eq 0 ] && [ $tabast1 -eq 0 ]; then
  Whitelist="SEM TRANSAÇÕES NO $ld_1 e $ld_2"
else
  # Calcula as porcentagens se houver ocorrências
  if [ $tabast0 -gt 0 ]; then
    wtl1=$(( (tabast_sca1 * 100) / tabast0 ))
  else
    wtl1=0
  fi

  if [ $tabast1 -gt 0 ]; then
    wtl2=$(( (tabast_sca2 * 100) / tabast1 ))
  else
    wtl2=0
  fi
fi
GAUGE 40
cam_op100=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "00:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 00 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 00 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op101=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "01:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 01 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 01 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op102=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "02:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 02 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 02 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op103=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "03:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 03 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 03 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op104=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "04:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 04 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 04 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op105=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "05:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 05 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 05 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op106=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "06:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 06 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 06 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op107=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "07:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 07 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 07 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op108=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "08:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 08 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 08 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op109=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "09:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 09 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 09 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op110=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "10:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 10 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 10 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op111=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "11:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 11 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 11 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op112=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "12:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 12 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 12 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op113=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "13:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 13 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 13 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op114=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "14:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 14 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 14 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op115=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "15:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 15 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 15 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op116=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "16:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 16 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 16 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op117=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "17:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 17 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 17 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op118=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "18:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 18 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 18 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op119=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "19:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 19 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 19 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op120=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "20:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 20 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 20 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op121=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "21:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 21 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 21 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op122=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "22:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 22 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 22 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op123=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "23:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 23 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 23 "$1" Placa(s) capturada(s)\033[0m"}}')
GAUGE 60
# Consulta captura pista 2
cam_op200=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac "00:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 00 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 00 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op201=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 01:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 01 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 01 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op202=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 02:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 02 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 02 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op203=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 03:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 03 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 03 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op204=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 04:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 04 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 04 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op205=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 05:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 05 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 05 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op206=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 06:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 06 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 06 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op207=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 07:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 07 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 07 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op208=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 08:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 08 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 08 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op209=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 09:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 09 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 09 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op210=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 10:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 10 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 10 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op211=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 11:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 11 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 11 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op212=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 12:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 12 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 12 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op213=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 13:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 13 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 13 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op214=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 14:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 14 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 14 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op215=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 15:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 15 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 15 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op216=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 16:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 16 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 16 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op217=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 17:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 17 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 17 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op218=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 18:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 18 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 18 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op219=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 19:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 19 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 19 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op220=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 20:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 20 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 20 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op221=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 21:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 21 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 21 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op222=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 22:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 22 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 22 "$1" Placa(s) capturada(s)\033[0m"}}')
cam_op223=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iac " 23:..:.." | awk '{if ($1 == 0) {print"\033[1;31mÀs 23 Nenhuma placa capturada \033[0m"} else {print"\033[1;32mÀs 23 "$1" Placa(s) capturada(s)\033[0m"}}')

GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
echo -e "\033[0;33m----------------------------------------------------------- CONFIGURAÇÕES ---------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_01           $hd_01           $mem_11          $temp_11          $bios_year1" >> /home/pi/Analista.log
echo -e "$vpar_service    $vpar1    $vpar2    $vpar3    $vpar4" >> /home/pi/Analista.log
echo -e "$ld_1 \t $typ_cam11$typ_cam12$typ_cam13   \033[1;32mABASTECIMENTO(S): $tabast0 \t\t\t \033[0m $abast_sca1 \t\t \033[1;31m WHITELIST: $wtl1%      $Whitelist \033[0m" >> /home/pi/Analista.log
echo -e "$ld_2 \t $typ_cam21$typ_cam22$typ_cam23   \033[1;32mABASTECIMENTO(S): $tabast1 \t\t\t \033[0m $abast_sca2 \t\t \033[1;31m WHITELIST: $wtl2% \033[0m" >> /home/pi/Analista.log

echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------RESULTADO HOJE----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\t$ld_1 \t\t\t\t  $ld_2 \t\t\t\t $ld_1 \t\t\t $ld_2" >> /home/pi/Analista.log
echo -e "$cam_op100 \t $cam_op200       \t$cam_op112   $cam_op212" >> /home/pi/Analista.log
echo -e "$cam_op101 \t $cam_op201       \t$cam_op113   $cam_op213" >> /home/pi/Analista.log
echo -e "$cam_op102 \t $cam_op202       \t$cam_op114   $cam_op214" >> /home/pi/Analista.log
echo -e "$cam_op103 \t $cam_op203       \t$cam_op115   $cam_op215" >> /home/pi/Analista.log
echo -e "$cam_op104 \t $cam_op204       \t$cam_op116   $cam_op216" >> /home/pi/Analista.log
echo -e "$cam_op105 \t $cam_op205       \t$cam_op117   $cam_op217" >> /home/pi/Analista.log
echo -e "$cam_op106 \t $cam_op206       \t$cam_op118   $cam_op218" >> /home/pi/Analista.log
echo -e "$cam_op107 \t $cam_op207       \t$cam_op119   $cam_op219" >> /home/pi/Analista.log
echo -e "$cam_op108 \t $cam_op208       \t$cam_op120   $cam_op220" >> /home/pi/Analista.log
echo -e "$cam_op109 \t $cam_op209       \t$cam_op121   $cam_op221" >> /home/pi/Analista.log
echo -e "$cam_op110 \t $cam_op210       \t$cam_op122   $cam_op222" >> /home/pi/Analista.log
echo -e "$cam_op111 \t $cam_op211       \t$cam_op123   $cam_op223" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datap---------------------------------------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_camera_ultimos_30_dias() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CÂMERA OCR - ÚLTIMOS 30 DIAS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}
GAUGE 0
#Consulta VPAR
vpar11=$(find /home/pi/vpar/ -type f \( -iname "*.v2c" -o -iname "*.c2v" \) | wc -l | awk '{if ($1 == 0) {print "SEM LICENÇA DO VPAR "} else {print"\033[1;32mLICENÇA DO VPAR - OK\033[0m"}}')
vpar12=$(grep -ia "Patente.ReaderPlate"  /home/pi/patente/log/patente.log | grep -c $(date +%Y-%m-%d) | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR LOG DO VPAR\033[0m"} else {print ""}}')
vpar13=$(grep -iac 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mLICENÇA CLONADA\033[0m"}}')
vpar14=$(grep -iac "$(date '+%Y-%m-%d %H:%M')" /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print "\033[1;31mVPAR TRAVADO\033[0m"} else {print ""}}')

# Inicializa contadores
total_lado1=0
total_lado2=0

# Itera pelos últimos 31 dias
for i in {0..30}; do
  data=$(date -d "$i days ago" +%Y-%m-%d)
  
  # Arquivos de log para lado1 e lado2
  log_lado1="/var/abastece/logs/lado1/abastece.log.$data"
  log_lado2="/var/abastece/logs/lado2/abastece.log.$data"

  # Verifica e conta ocorrências em lado1
  if [[ -f "$log_lado1" ]]; then
    lado1_count=$(grep -A 40 "eva;53 07........ AAA1111 *" "$log_lado1" | grep -iac "Alterado estado do monitor: 8.0")
    total_lado1=$((total_lado1 + lado1_count))
  fi

  # Verifica e conta ocorrências em lado2
  if [[ -f "$log_lado2" ]]; then
    lado2_count=$(grep -A 40 "eva;53 07........ AAA1111 *" "$log_lado2" | grep -iac "Alterado estado do monitor: 8.0")
    total_lado2=$((total_lado2 + lado2_count))
  fi
done
GAUGE 10
#Captura de placa LADO 1
ca_op_100=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_op_101=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_102=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_103=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_104=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_105=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_106=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_107=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_108=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_109=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_110=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_111=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_112=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_113=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_114=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_115=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_116=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_117=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_118=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_119=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_120=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_121=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_122=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_123=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_124=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_125=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_126=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_127=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_128=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_129=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_130=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
GAUGE 20
#Captura de placa LADO 2
ca_op_200=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_op_201=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_202=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_203=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_204=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_205=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_206=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_207=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_208=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_209=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_210=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_211=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_212=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_213=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_214=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_215=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_216=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_217=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_218=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_219=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_220=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_221=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_222=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_223=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_224=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_225=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_226=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_227=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_228=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_229=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_op_230=$(grep -ia "INFO;eva;03  ......." /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | awk '{print$2}' | uniq -c | sort | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
GAUGE 30
# Autorizações lado 1
ca_aw_100=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_aw_101=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_102=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_103=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_104=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_105=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_106=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_107=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_108=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_109=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_110=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_111=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_112=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_113=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_114=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_115=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_116=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_117=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_118=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_119=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_120=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_120=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_121=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_122=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_123=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_124=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_125=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_126=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_127=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_128=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_129=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_130=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
GAUGE 40
# Autorizações lado 2
ca_aw_200=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_aw_201=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_202=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_203=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_204=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_205=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_206=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_207=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_208=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_209=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_210=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_211=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_212=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_213=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_214=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_215=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_216=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_217=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_218=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_219=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_220=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_221=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_222=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_223=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_224=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_225=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_226=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_227=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_228=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_229=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
ca_aw_230=$(grep -A 40 "eva;53 07........ AAA1111 *" /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -iac "Alterado estado do monitor: 8.0" | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}') > /dev/null
GAUGE 50
# Autorizações whitelist lado 1
ca_au_100=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_au_101=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_102=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_103=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_104=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_105=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_106=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_107=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_108=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_109=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_110=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_111=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_112=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_113=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_114=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_115=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_116=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_117=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_118=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_119=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_120=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_121=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_122=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_123=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_124=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_125=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_126=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_127=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_128=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_129=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_130=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
GAUGE 60
# Autorizações whitelist lado 2
ca_au_200=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null > /dev/null
ca_au_201=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_202=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_203=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_204=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_205=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_206=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_207=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_208=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_209=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_210=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_211=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_212=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_213=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_214=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_215=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_216=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_217=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_218=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_219=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_220=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_221=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_222=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_223=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_224=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_225=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_226=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_227=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_228=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_229=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ca_au_230=$(grep -ia "INFO;eva;09 07........ ....... ......." /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -vc "AAA1111" | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
GAUGE 70 
typ_cam11=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Dahua     "}}')
typ_cam12=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"HikVision "}}')
typ_cam13=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_1" | awk '{if ($1 == 0) {print""} else {print"Pumatronix"}}')

typ_cam21=$(grep -ia "realmonitor" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Dahua     "}}')
typ_cam22=$(grep -ia "Streamings" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"HikVision "}}')
typ_cam23=$(grep -ia "mjpegvideo" /home/pi/patente/config.ini | grep -vE "(url2|url3)" | grep -ia "$cam_2" | awk '{if ($1 == 0) {print""} else {print"Pumatronix"}}')

# Transações (últimos 30 dias)
ab0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab8=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab9=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab32=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab33=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab34=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab35=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab36=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab37=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab38=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab39=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab40=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab41=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab42=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab43=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab44=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab45=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab46=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab47=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab48=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab49=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab50=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab51=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab52=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab53=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab54=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab55=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab56=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab57=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab58=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab59=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab60=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
ab61=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia $ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}') > /dev/null
GAUGE 90 
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$cam1  $typ_cam11$typ_cam12$typ_cam13          $cam2  $typ_cam21$typ_cam22$typ_cam23         $vpar11   $vpar12   $vpar13   $vpar14" >> /home/pi/Analista.log
echo -e "\033[1;31mFALHA(S) $ld_1 : $total_lado1 \t\t\t FALHA(S) $ld_2 : $total_lado2 \033[0;33m" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\t\t\t\t \033[1;32mPLACA LIDA\033[0m         \033[1;31mAUTORIZADO(S) SEM PLACA\033[0;33m  \033[1;32mAUTORIZADO(S) COM PLACA     ABASTECIMENTO(S)\033[0m" >> /home/pi/Analista.log
echo -e "    \t\t\t\t $ld_1  $ld_2 \t $ld_1  $ld_2 \t $ld_1  $ld_2 \t $ld_1  $ld_2" >> /home/pi/Analista.log
echo -e "$data1 \t\t   $ca_op_100 \t   $ca_op_200 \t\t   $ca_aw_100 \t   $ca_aw_200 \t\t   $ca_au_100 \t   $ca_au_200 \t\t   $ab0 \t   $ab1" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2 \t\t   $ca_op_101 \t   $ca_op_201 \t\t   $ca_aw_101 \t   $ca_aw_201 \t\t   $ca_au_101 \t   $ca_au_201 \t\t   $ab2 \t   $ab3" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3 \t\t   $ca_op_102 \t   $ca_op_202 \t\t   $ca_aw_102 \t   $ca_aw_202 \t\t   $ca_au_102 \t   $ca_au_202 \t\t   $ab4 \t   $ab5" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4 \t\t   $ca_op_103 \t   $ca_op_203 \t\t   $ca_aw_103 \t   $ca_aw_203 \t\t   $ca_au_103 \t   $ca_au_203 \t\t   $ab6 \t   $ab7" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5 \t\t   $ca_op_104 \t   $ca_op_204 \t\t   $ca_aw_104 \t   $ca_aw_204 \t\t   $ca_au_104 \t   $ca_au_204 \t\t   $ab8 \t   $ab9" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6 \t\t   $ca_op_105 \t   $ca_op_205 \t\t   $ca_aw_105 \t   $ca_aw_205 \t\t   $ca_au_105 \t   $ca_au_205 \t\t   $ab10 \t   $ab11" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data7 \t\t   $ca_op_106 \t   $ca_op_206 \t\t   $ca_aw_106 \t   $ca_aw_206 \t\t   $ca_au_106 \t   $ca_au_206 \t\t   $ab12 \t   $ab13" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data8 \t\t   $ca_op_107 \t   $ca_op_207 \t\t   $ca_aw_107 \t   $ca_aw_207 \t\t   $ca_au_107 \t   $ca_au_207 \t\t   $ab14 \t   $ab15" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data9 \t\t   $ca_op_108 \t   $ca_op_208 \t\t   $ca_aw_108 \t   $ca_aw_208 \t\t   $ca_au_108 \t   $ca_au_208 \t\t   $ab16 \t   $ab17" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data10 \t\t   $ca_op_109 \t   $ca_op_209 \t\t   $ca_aw_109 \t   $ca_aw_209 \t\t   $ca_au_109 \t   $ca_au_209 \t\t   $ab18 \t   $ab19" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data11 \t\t   $ca_op_110 \t   $ca_op_210 \t\t   $ca_aw_110 \t   $ca_aw_210 \t\t   $ca_au_110 \t   $ca_au_210 \t\t   $ab20 \t   $ab21" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data12 \t\t   $ca_op_111 \t   $ca_op_211 \t\t   $ca_aw_101 \t   $ca_aw_211 \t\t   $ca_au_111 \t   $ca_au_211 \t\t   $ab22 \t   $ab23" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data13 \t\t   $ca_op_112 \t   $ca_op_212 \t\t   $ca_aw_112 \t   $ca_aw_212 \t\t   $ca_au_112 \t   $ca_au_212 \t\t   $ab24 \t   $ab25" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data14 \t\t   $ca_op_113 \t   $ca_op_213 \t\t   $ca_aw_113 \t   $ca_aw_213 \t\t   $ca_au_113 \t   $ca_au_213 \t\t   $ab26 \t   $ab27" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data15 \t\t   $ca_op_114 \t   $ca_op_214 \t\t   $ca_aw_114 \t   $ca_aw_214 \t\t   $ca_au_114 \t   $ca_au_214 \t\t   $ab28 \t   $ab29" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data16 \t\t   $ca_op_115 \t   $ca_op_215 \t\t   $ca_aw_115 \t   $ca_aw_215 \t\t   $ca_au_115 \t   $ca_au_215 \t\t   $ab30 \t   $ab31" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data17 \t\t   $ca_op_116 \t   $ca_op_216 \t\t   $ca_aw_116 \t   $ca_aw_216 \t\t   $ca_au_116 \t   $ca_au_216 \t\t   $ab32 \t   $ab33" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data18 \t\t   $ca_op_117 \t   $ca_op_217 \t\t   $ca_aw_117 \t   $ca_aw_217 \t\t   $ca_au_117 \t   $ca_au_217 \t\t   $ab34 \t   $ab35" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data19 \t\t   $ca_op_118 \t   $ca_op_218 \t\t   $ca_aw_118 \t   $ca_aw_218 \t\t   $ca_au_118 \t   $ca_au_218 \t\t   $ab36 \t   $ab37" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data20 \t\t   $ca_op_119 \t   $ca_op_219 \t\t   $ca_aw_119 \t   $ca_aw_219 \t\t   $ca_au_119 \t   $ca_au_219 \t\t   $ab38 \t   $ab39" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data21 \t\t   $ca_op_120 \t   $ca_op_220 \t\t   $ca_aw_120 \t   $ca_aw_220 \t\t   $ca_au_120 \t   $ca_au_220 \t\t   $ab40 \t   $ab41" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data22 \t\t   $ca_op_121 \t   $ca_op_221 \t\t   $ca_aw_121 \t   $ca_aw_221 \t\t   $ca_au_121 \t   $ca_au_211 \t\t   $ab42 \t   $ab43" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data23 \t\t   $ca_op_122 \t   $ca_op_222 \t\t   $ca_aw_122 \t   $ca_aw_222 \t\t   $ca_au_122 \t   $ca_au_222 \t\t   $ab44 \t   $ab45" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data24 \t\t   $ca_op_123 \t   $ca_op_223 \t\t   $ca_aw_123 \t   $ca_aw_223 \t\t   $ca_au_123 \t   $ca_au_223 \t\t   $ab46 \t   $ab47" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data25 \t\t   $ca_op_124 \t   $ca_op_224 \t\t   $ca_aw_124 \t   $ca_aw_224 \t\t   $ca_au_124 \t   $ca_au_224 \t\t   $ab48 \t   $ab49" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data26 \t\t   $ca_op_125 \t   $ca_op_225 \t\t   $ca_aw_125 \t   $ca_aw_225 \t\t   $ca_au_125 \t   $ca_au_225 \t\t   $ab50 \t   $ab51" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data27 \t\t   $ca_op_126 \t   $ca_op_226 \t\t   $ca_aw_126 \t   $ca_aw_226 \t\t   $ca_au_126 \t   $ca_au_226 \t\t   $ab52 \t   $ab53" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data28 \t\t   $ca_op_127 \t   $ca_op_227 \t\t   $ca_aw_127 \t   $ca_aw_227 \t\t   $ca_au_127 \t   $ca_au_227 \t\t   $ab54 \t   $ab55" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data29 \t\t   $ca_op_128 \t   $ca_op_228 \t\t   $ca_aw_128 \t   $ca_aw_228 \t\t   $ca_au_128 \t   $ca_au_228 \t\t   $ab56 \t   $ab57" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data30 \t\t   $ca_op_129 \t   $ca_op_229 \t\t   $ca_aw_129 \t   $ca_aw_229 \t\t   $ca_au_129 \t   $ca_au_229 \t\t   $ab58 \t   $ab59" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data31 \t\t   $ca_op_130 \t   $ca_op_230 \t\t   $ca_aw_130 \t   $ca_aw_230 \t\t   $ca_au_130 \t   $ca_au_230 \t\t   $ab60 \t   $ab61" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------- $datav -----------------------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_concentrador() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "CÂMERA OCR" \
            --menu "Selecione uma opção e pressione enter:" 15 80 6 \
            1 "CONSULTA - HOJE" \
            2 "CONSULTA - OUTRA DATA" \
            3 "CONSULTA - ÚLTIMOS 30 DIAS" \
            4 "CONSULTA - PORTA" \
            5 "CONSULTA - RANGE - IP" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_concentrador_hoje
                ;;
            2)
                consulta_concentrador_outra_data
                ;;
            3)
                consulta_concentrador_ultimos_30_dias
                ;;
            4)
                consulta_porta_concentrador
                ;;
            5)
                consulta_ip_concentrador
                ;;
            0)
                break
                ;;
        esac
    done
}

consulta_concentrador_hoje() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CONCENTRADOR - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
clear
GAUGE 0
conc_00=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32m  MODELO :\033[0m"$3,"     \033[1;32mIP:\033[0m"$5"     \033[1;32mTIMEOUT:\033[0m"$6 }')
conc_01=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32mTIMEOUT: \033[0m"$6}')
# Consulta bombas lado 1
conc1_01=$(grep -A 6 '"bombas":' /etc/abastece/lado1/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 1) {print "\033[1;32mDisplay simples \033[0m"} else {print ""}}')
conc1_02=$(grep -A 6 '"bombas":' /etc/abastece/lado1/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 2) {print "\033[1;32mDisplay duplo \033[0m"} else {print ""}}')
conc1_03=$(grep -A 6 '"bombas":' /etc/abastece/lado1/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 3) {print "\033[1;32mDisplay triplo \033[0m"} else {print ""}}')
conc1_04=$(grep -A 6 '"bombas":' /etc/abastece/lado1/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 0) {print "\033[1;31mConcentrador.json não configurado\033[0m"} else {print ""}}')
conc1_05=$(grep -A7 "bombas" /etc/abastece/lado1/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')

# Consulta bombas lado 2
conc2_01=$(grep -A 6 '"bombas":' /etc/abastece/lado2/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 1) {print "\033[1;32mDisplay simples \033[0m"} else {print ""}}')
conc2_02=$(grep -A 6 '"bombas":' /etc/abastece/lado2/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 2) {print "\033[1;32mDisplay duplo \033[0m"} else {print ""}}')
conc2_03=$(grep -A 6 '"bombas":' /etc/abastece/lado2/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 3) {print "\033[1;32mDisplay triplo \033[0m"} else {print ""}}')
conc2_04=$(grep -A 6 '"bombas":' /etc/abastece/lado2/concentrador.json | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if ($1 == 0) {print "\033[1;31mConcentrador.json não configurado\033[0m"} else {print ""}}')
conc2_05=$(grep -A7 "bombas" /etc/abastece/lado2/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')

# Porta no concentrador.json L1
porta1_js1=$(grep -ia "5353." /etc/abastece/lado1/concentrador.json | head -n1 | awk '{print$2}')
porta1_js2=$(grep -ia "5353." /etc/abastece/lado1/concentrador.json | head -n2 | tail -n1 | awk '{print$2}')
porta1_js3=$(grep -iac "5353." /etc/abastece/lado1/concentrador.json | awk '{if ($1 == 2) {print ""} else {print "\033[1;31mARQUIVO DESCONFIGURADO\033[0m"}}')
GAUGE 10
# Porta no concentrador.json L2
porta2_js1=$(grep -ia "5353." /etc/abastece/lado2/concentrador.json | head -n1 | awk '{print$2}')
porta2_js2=$(grep -ia "5353." /etc/abastece/lado2/concentrador.json | head -n2 | tail -n1 | awk '{print$2}')
porta2_js3=$(grep -iac "5353." /etc/abastece/lado2/concentrador.json | awk '{if ($1 == 2) {print ""} else {print "\033[1;31mARQUIVO DESCONFIGURADO\033[0m"}}')

# Edição dos arquivos concentrador.json
js_edit_0=$(find /etc/abastece/lado1/ -type f -printf '%TY-%Tm-%Td %TT %p\n | sort -r' | cut -c11-29,41-90 | grep -ia concentrador.json | grep -vE '(BKP|old|ackup)')
js_edit_1=$(find /etc/abastece/lado2/ -type f -printf '%TY-%Tm-%Td %TT %p\n | sort -r' | cut -c11-29,41-90 | grep -ia concentrador.json | grep -vE '(BKP|old|ackup)')

# Telnet no concentrador
teln_1=$(echo 'SemParar' | sudo -S netstat -tunap | grep ":$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)\b" | awk '{print $5}' | cut -d':' -f1 | uniq | wc -l | awk '{if ($1 == 0) {print "TELNET NÃO CONECTA NA PORTA"} else {print "\033[1;32mTELNET CONECTADO NA PORTA \033[0m"}}')
teln_2=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)
teln_3=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f3 | awk '{if (NF == 0) print ""; else print "\033[1;32m E \033[0m" $1}')

vers_ss=$(grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print "\033[0;35m"$10,$11,"\033[0m"}')
map_bicos0=$(grep -ia "bomba" /var/SuperService/SystemGrade.ini | wc -l | awk '{if ($1 == 2) {print "\033[1;31mO ARQUIVO SUPERSERVICE.INI NÃO POSSUI NENHUM BICO MAPEADO NESTA NUC\033[0m"} else {print "\033[0;32mO SUPERSERVICE.INI POSSUI "$1,"BICOS MAPEADOS NO SUPERSERVICE.INI\033[0m"}}')
map_bicos1=$(grep -oP 'Bomba\d+' /var/SuperService/SystemGrade.ini | sort | uniq -c | awk '{print"A BOMBA",$2" POSSUI "$1" BICOS MAPEADOS NO SUPERSERVICE.INI"}')

err_ss=$(grep -oE "ERRO [0-9]+ \([^)]+\)" /var/SuperService/SuperService.log | grep -oP "ERRO.{0,100}" | uniq)
GAUGE 20
hconc1_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DE COMUNICAÇÃO NA BOMBA HOJE\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S) DE COMUNICAÇÃO COM A BOMBA HOJE\033[0m"}}')
hconc2_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DO LADO \033[0m"} else {print "\033[1;31m"$1"\033[0m DO LADO "}}')
hconc3_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DO LADO \033[0m"} else {print "\033[1;31m"$1"\033[0m DO LADO "}}')

# Consulta falhas por hora - LADO 1
conc1_f00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 30
# Consulta falhas por hora - LADO 2
conc2_f00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

GAUGE 40
# Transação por hora Lado 1
ab1_00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld1" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
GAUGE 50
# Transação por hora Lado 2
ab2_00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep $(date +%Y-%m-%d) | grep "^$ld2" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')

GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 90
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 95
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_0     $hd_0     $mem_1     $temp_1" >> /home/pi/Analista.log
echo -e "$vers_1          $vers_2          $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------CONFIGURAÇÃO DO SERVIÇO--------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$js_edit_0 \t         $js_edit_1" >> /home/pi/Analista.log
echo -e "$conc_00 \t $teln_1  $teln_2$teln_3  $conc_01   $vers_ss" >> /home/pi/Analista.log
echo -e "$ld_1 $conc1_01$conc1_02$conc1_03 PORTA NO CONCENTRADOR.JSON: $porta1_js1 $porta1_js2$porta1_js3  \t $ld_2 $conc2_01$conc2_02$conc2_03  PORTA NO CONCENTRADOR.JSON: $porta2_js1$porta2_js2$porta2_js3" >> /home/pi/Analista.log
echo -e "$map_bicos0" >> /home/pi/Analista.log
echo -e "$map_bicos1" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------CONSULTA FALHA(S)-------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$rein0 $rein1    $rein2" >> /home/pi/Analista.log
echo -e "$hconc1_f   $hconc2_f $ld1    $hconc3_f $ld2" >> /home/pi/Analista.log
echo -e "\t \033[1;31mFALHA(S)\033[0m \t\t \033[1;32mABASTECIMENTO(S)\033[0m \t\t\t \033[1;31mFALHA(S)\033[0m \t\t \033[1;32mABASTECIMENTO(S)\033[0m" >> /home/pi/Analista.log
echo -e "\t\033[0;33m$ld_1 \t $ld_2 \t $ld_1   $ld_2 \t\t\t $ld_1   $ld_2 \t $ld_1     $ld_2\033[0m" >> /home/pi/Analista.log
echo -e "Às 00: \t  $conc1_f00 \t  $conc2_f00 \t\t  $ab1_00 \t    $ab2_00 \t\t\tÀS 12:    $conc1_f12 \t    $conc2_f12 \t\t $ab1_12 \t    $ab2_12" >> /home/pi/Analista.log
echo -e "Às 01: \t  $conc1_f01 \t  $conc2_f01 \t\t  $ab1_01 \t    $ab2_01 \t\t\tÀS 13:    $conc1_f13 \t    $conc2_f13 \t\t $ab1_13 \t    $ab2_13" >> /home/pi/Analista.log
echo -e "Às 02: \t  $conc1_f02 \t  $conc2_f02 \t\t  $ab1_02 \t    $ab2_02 \t\t\tÀS 14:    $conc1_f14 \t    $conc2_f14 \t\t $ab1_14 \t    $ab2_14" >> /home/pi/Analista.log
echo -e "Às 03: \t  $conc1_f03 \t  $conc2_f03 \t\t  $ab1_03 \t    $ab2_02 \t\t\tÀS 15:    $conc1_f15 \t    $conc2_f15 \t\t $ab1_15 \t    $ab2_15" >> /home/pi/Analista.log
echo -e "Às 04: \t  $conc1_f04 \t  $conc2_f04 \t\t  $ab1_04 \t    $ab2_04 \t\t\tÀS 16:    $conc1_f16 \t    $conc2_f16 \t\t $ab1_16 \t    $ab2_16" >> /home/pi/Analista.log
echo -e "Às 05: \t  $conc1_f05 \t  $conc2_f05 \t\t  $ab1_05 \t    $ab2_05 \t\t\tÀS 17:    $conc1_f17 \t    $conc2_f17 \t\t $ab1_17 \t    $ab2_17" >> /home/pi/Analista.log
echo -e "Às 06: \t  $conc1_f06 \t  $conc2_f06 \t\t  $ab1_06 \t    $ab2_06 \t\t\tÀS 18:    $conc1_f18 \t    $conc2_f18 \t\t $ab1_18 \t    $ab2_18" >> /home/pi/Analista.log
echo -e "Às 07: \t  $conc1_f07 \t  $conc2_f07 \t\t  $ab1_07 \t    $ab2_07 \t\t\tÀS 19:    $conc1_f19 \t    $conc2_f19 \t\t $ab1_19 \t    $ab2_19" >> /home/pi/Analista.log
echo -e "Às 08: \t  $conc1_f08 \t  $conc2_f08 \t\t  $ab1_08 \t    $ab2_08 \t\t\tÀS 20:    $conc1_f20 \t    $conc2_f20 \t\t $ab1_20 \t    $ab2_20" >> /home/pi/Analista.log
echo -e "Às 09: \t  $conc1_f09 \t  $conc2_f09 \t\t  $ab1_09 \t    $ab2_09 \t\t\tÀS 21:    $conc1_f21 \t    $conc2_f21 \t\t $ab1_21 \t    $ab2_21" >> /home/pi/Analista.log
echo -e "Às 10: \t  $conc1_f10 \t  $conc2_f11 \t\t  $ab1_10 \t    $ab2_10 \t\t\tÀS 22:    $conc1_f22 \t    $conc2_f22 \t\t $ab1_22 \t    $ab2_22" >> /home/pi/Analista.log
echo -e "Às 11: \t  $conc1_f11 \t  $conc2_f11 \t\t  $ab1_11 \t    $ab2_11 \t\t\tÀS 23:    $conc1_f23 \t    $conc2_f23 \t\t $ab1_23 \t    $ab2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datav--------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_concentrador_outra_data() {

echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CONCENTRADOR - OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
clear
GAUGE 0
datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)

# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 5
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')

conc_00=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32m  MODELO :\033[0m"$3,"     \033[1;32mIP:\033[0m"$5"     \033[1;32mTIMEOUT:\033[0m"$6 }')
conc_01=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32mTIMEOUT: \033[0m"$6}')
# Consulta bombas lado 1
conc1_01=$(grep -A 6 '"bombas":' "/etc/abastece/lado1/concentrador.json" | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if($1==1) print "Display Simples"; else if($1==2) print "Display Duplo"; else if($1==3) print "Display Triplo"; else print "Não configurado"}')
conc1_05=$(grep -A7 "bombas" /etc/abastece/lado1/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')

# Consulta bombas lado 2
conc2_01=$(grep -A 6 '"bombas":' "/etc/abastece/lado1/concentrador.json" | grep -Eo '"[0-9]+": {' | grep -Eo '[0-9]+' | wc -l | awk '{if($1==1) print "Display Simples"; else if($1==2) print "Display Duplo"; else if($1==3) print "Display Triplo"; else print "Não configurado"}')
conc2_05=$(grep -A7 "bombas" /etc/abastece/lado2/concentrador.json | grep -o '"[0-9]\+": [0-9]\+' | sed 's/"\([0-9]\+\)": \([0-9]\+\)/\1 - \2/' | sed 's/ - 0/ - Gasolina Comum    /;s/ - 1/ - Gasolina Aditivada/;s/ - 2/ - Etanol Comum      /;s/ - 3/ - Etanol Aditivado  /;s/ - 4/ - GNV               /;s/ - 5/ - Diesel Comum      /;s/ - 6/ - Diesel Aditivado  /;s/ - 7/ - Diesel S-10       /;s/ - 8/ - Diesel S-50       /;s/ - 9/ - ARLA 32           /')

# Porta no concentrador.json L1
porta1_js1=$(grep -ia "5353." /etc/abastece/lado1/concentrador.json | head -n1 | awk '{print$2}')
porta1_js2=$(grep -ia "5353." /etc/abastece/lado1/concentrador.json | head -n2 | tail -n1 | awk '{print$2}')
porta1_js3=$(grep -iac "5353." /etc/abastece/lado1/concentrador.json | awk '{if ($1 == 2) {print ""} else {print "\033[1;31mL1 - ARQUIVO CONCENTRADOR.JSON DESCONFIGURADO\033[0m"}}')
GAUGE 10
# Porta no concentrador.json L2
porta2_js1=$(grep -ia "5353." /etc/abastece/lado2/concentrador.json | head -n1 | awk '{print$2}')
porta2_js2=$(grep -ia "5353." /etc/abastece/lado2/concentrador.json | head -n2 | tail -n1 | awk '{print$2}')
porta2_js3=$(grep -iac "5353." /etc/abastece/lado2/concentrador.json | awk '{if ($1 == 2) {print ""} else {print "\033[1;31mL2 - ARQUIVO CONCENTRADOR.JSON DESCONFIGURADO\033[0m"}}')

# Edição dos arquivos concentrador.json
js_edit_0=$(find /etc/abastece/lado1/ -type f -printf '%TY-%Tm-%Td %TT %p\n | sort -r' | cut -c11-29,41-90 | grep -ia concentrador.json | grep -vE '(BKP|old|backup)')
js_edit_1=$(find /etc/abastece/lado2/ -type f -printf '%TY-%Tm-%Td %TT %p\n | sort -r' | cut -c11-29,41-90 | grep -ia concentrador.json | grep -vE '(BKP|old|backup)')

# Telnet no concentrador
teln_1=$(echo 'SemParar' | sudo -S netstat -tunap | grep ":$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)\b" | awk '{print $5}' | cut -d':' -f1 | uniq | wc -l | awk '{if ($1 == 0) {print "TELNET NÃO CONECTA NA PORTA"} else {print "\033[1;32mTELNET CONECTADO NA PORTA \033[0m"}}')
teln_2=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)
teln_3=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f3 | awk '{if (NF == 0) print ""; else print "\033[1;32m E \033[0m" $1}')

vers_ss1=$(grep -iaE 'EZServer version:|EZClient version' /var/SuperService/oldlogs/SuperService_*.log | awk '{print$10,$11,$12,$13,$14,$15,$16}' | head -n2)
vers_ss=$(grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print "\033[0;35m"$10,$11,"\033[0m"}')
map_bicos0=$(grep -ia "bomba" /var/SuperService/SystemGrade.ini | wc -l | awk '{if ($1 == 2) {print "\033[1;31mO ARQUIVO SUPERSERVICE.INI NÃO POSSUI NENHUM BICO MAPEADO NESTA NUC\033[0m"} else {print "\033[0;32mO SUPERSERVICE.INI POSSUI "$1,"BICOS MAPEADOS NO SUPERSERVICE.INI\033[0m"}}')
map_bicos1=$(grep -oP 'Bomba\d+' /var/SuperService/SystemGrade.ini | sort | uniq -c | awk '{print"A BOMBA",$2" POSSUI "$1" BICOS MAPEADOS NO SUPERSERVICE.INI"}')

err_ss=$(grep -oE "ERRO [0-9]+ \([^)]+\)" /var/SuperService/SuperService.log | grep -oP "ERRO.{0,100}" | uniq)
GAUGE 20
hconc1_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DE COMUNICAÇÃO NA BOMBA HOJE\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S) DE COMUNICAÇÃO COM A BOMBA HOJE\033[0m"}}')
hconc2_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DO LADO \033[0m"} else {print "\033[1;31m"$1"\033[0m DO LADO "}}')
hconc3_f=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS FALHAS DO LADO \033[0m"} else {print "\033[1;31m"$1"\033[0m DO LADO "}}')

# Consulta falhas por hora - LADO 1
conc1_f00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc1_f23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 30
# Consulta falhas por hora - LADO 2
conc2_f00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
conc2_f23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -iaE "Status da bomba [0-9]+ é: 0" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

GAUGE 40
# Transação por hora Lado 1
ab1_00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab1_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld1" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
GAUGE 50
# Transação por hora Lado 2
ab2_00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "00:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "01:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "02:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "03:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "04:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "05:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "06:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "07:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "08:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "09:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "10:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "11:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "12:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "13:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "14:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "15:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "16:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "17:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "18:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "19:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "20:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "21:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "22:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')
ab2_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3}' | cut -c6,13-32 | grep ${ano}-${mes}-${dia} | grep "^$ld2" | grep -c "23:..:.." | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[1;32m"$1"\033[0m"}}')

GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
GAUGE 95
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$so_0     $hd_0     $mem_1     $temp_1" >> /home/pi/Analista.log
echo -e "$vers_1          $vers_2          $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------CONFIGURAÇÃO DO SERVIÇO--------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$js_edit_0 \t         $js_edit_1" >> /home/pi/Analista.log
echo -e "   $conc_00 \t $teln_1  $teln_2$teln_3  $conc_01   $vers_ss" >> /home/pi/Analista.log
echo -e "$vers_ss1" >> /home/pi/Analista.log
echo -e "$ld_1 $conc1_01 PORTA NO CONCENTRADOR.JSON: $porta1_js1 $porta1_js2$porta1_js3  \t $ld_2 $conc2_01  PORTA NO CONCENTRADOR.JSON: $porta2_js1$porta2_js2$porta2_js3" >> /home/pi/Analista.log
echo -e "$map_bicos0" >> /home/pi/Analista.log
echo -e "$map_bicos1" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------CONSULTA FALHA(S)-------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
echo -e "$hconc1_f   $hconc2_f $ld1    $hconc3_f $ld2" >> /home/pi/Analista.log
echo -e "\t \033[1;31mFALHA(S)\033[0m \t\t \033[1;32mABASTECIMENTO(S)\033[0m \t\t\t \033[1;31mFALHA(S)\033[0m \t\t \033[1;32mABASTECIMENTO(S)\033[0m" >> /home/pi/Analista.log
echo -e "\t\033[0;33m$ld_1 \t $ld_2 \t $ld_1   $ld_2 \t\t\t $ld_1   $ld_2 \t $ld_1     $ld_2\033[0m" >> /home/pi/Analista.log
echo -e "Às 00: \t  $conc1_f00 \t  $conc2_f00 \t\t  $ab1_00 \t    $ab2_00 \t\t\tÀS 12:    $conc1_f12 \t    $conc2_f12 \t\t $ab1_12 \t    $ab2_12" >> /home/pi/Analista.log
echo -e "Às 01: \t  $conc1_f01 \t  $conc2_f01 \t\t  $ab1_01 \t    $ab2_01 \t\t\tÀS 13:    $conc1_f13 \t    $conc2_f13 \t\t $ab1_13 \t    $ab2_13" >> /home/pi/Analista.log
echo -e "Às 02: \t  $conc1_f02 \t  $conc2_f02 \t\t  $ab1_02 \t    $ab2_02 \t\t\tÀS 14:    $conc1_f14 \t    $conc2_f14 \t\t $ab1_14 \t    $ab2_14" >> /home/pi/Analista.log
echo -e "Às 03: \t  $conc1_f03 \t  $conc2_f03 \t\t  $ab1_03 \t    $ab2_02 \t\t\tÀS 15:    $conc1_f15 \t    $conc2_f15 \t\t $ab1_15 \t    $ab2_15" >> /home/pi/Analista.log
echo -e "Às 04: \t  $conc1_f04 \t  $conc2_f04 \t\t  $ab1_04 \t    $ab2_04 \t\t\tÀS 16:    $conc1_f16 \t    $conc2_f16 \t\t $ab1_16 \t    $ab2_16" >> /home/pi/Analista.log
echo -e "Às 05: \t  $conc1_f05 \t  $conc2_f05 \t\t  $ab1_05 \t    $ab2_05 \t\t\tÀS 17:    $conc1_f17 \t    $conc2_f17 \t\t $ab1_17 \t    $ab2_17" >> /home/pi/Analista.log
echo -e "Às 06: \t  $conc1_f06 \t  $conc2_f06 \t\t  $ab1_06 \t    $ab2_06 \t\t\tÀS 18:    $conc1_f18 \t    $conc2_f18 \t\t $ab1_18 \t    $ab2_18" >> /home/pi/Analista.log
echo -e "Às 07: \t  $conc1_f07 \t  $conc2_f07 \t\t  $ab1_07 \t    $ab2_07 \t\t\tÀS 19:    $conc1_f19 \t    $conc2_f19 \t\t $ab1_19 \t    $ab2_19" >> /home/pi/Analista.log
echo -e "Às 08: \t  $conc1_f08 \t  $conc2_f08 \t\t  $ab1_08 \t    $ab2_08 \t\t\tÀS 20:    $conc1_f20 \t    $conc2_f20 \t\t $ab1_20 \t    $ab2_20" >> /home/pi/Analista.log
echo -e "Às 09: \t  $conc1_f09 \t  $conc2_f09 \t\t  $ab1_09 \t    $ab2_09 \t\t\tÀS 21:    $conc1_f21 \t    $conc2_f21 \t\t $ab1_21 \t    $ab2_21" >> /home/pi/Analista.log
echo -e "Às 10: \t  $conc1_f10 \t  $conc2_f11 \t\t  $ab1_10 \t    $ab2_10 \t\t\tÀS 22:    $conc1_f22 \t    $conc2_f22 \t\t $ab1_22 \t    $ab2_22" >> /home/pi/Analista.log
echo -e "Às 11: \t  $conc1_f11 \t  $conc2_f11 \t\t  $ab1_11 \t    $ab2_11 \t\t\tÀS 23:    $conc1_f23 \t    $conc2_f23 \t\t $ab1_23 \t    $ab2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datap---------------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_concentrador_ultimos_30_dias() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CONCENTRADOR - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}
clear
GAUGE 10
# Consulta (Geral)
vers_ss=$(grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print "\033[0;35m"$10,$11,"\033[0m"}')
conc_00=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32m  MODELO :\033[0m"$3}')
conc_01=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print"\033[1;32mTIMEOUT: \033[0m"$6}')
teln_1=$(echo 'SemParar' | sudo -S netstat -tunap | grep ":$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)\b" | awk '{print $5}' | cut -d':' -f1 | uniq | wc -l | awk '{if ($1 == 0) {print "TELNET NÃO CONECTA NA PORTA"} else {print "\033[1;32mTELNET CONECTADO NA PORTA \033[0m"}}')  > /dev/null
teln_2=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)
teln_3=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f3 | awk '{if (NF == 0) print ""; else print "\033[1;32m E \033[0m" $1}')
GAUGE 20
# Consulta falha(s) - Lado 1 e 2
c_f1_00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_24=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_25=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_26=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_27=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_28=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_29=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
c_f1_30=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO IDENTIFICAMOS FALHA(S)      \033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 40
# Inicio falha (Concentrador) - Lado 1
c_pf1_00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_24=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_25=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_26=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_27=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_28=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_29=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_pf1_30=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  head -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
GAUGE 50
# Ultima falha (Concentrador) - Lado 1
c_uf1_00=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_01=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_02=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_03=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_04=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_05=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_06=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_07=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_08=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_09=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_10=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_11=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_12=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_13=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_14=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_15=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_16=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_17=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_18=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_19=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_20=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_21=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_22=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_23=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_24=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_25=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_26=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_27=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_28=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_29=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
c_uf1_30=$(grep -iaA5 "eva;01 07........  *" /var/abastece/logs/lado*/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | grep -iaE "Status da bomba [0-9]+ é: 0" |  tail -n1 | tr ';' ' ' | awk '{print$2,$7,$8}')
GAUGE 60
# Abastecimento(s) - Lado 1
ab1_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
GAUGE 70
# Abastecimento(s) - Lado 2
ab2_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null    

GAUGE 80
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------CONSULTA EQUIPAMENTO-------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$conc_00 \t $conc  $teln_1  $teln_2$teln_3  $conc_01   $vers_ss" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------STATUS DOS EQUIPAMENTOS----------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "DATA\t\t\t\033[1;31mTIVEMOS FALHA(S) \t INICIO \t\t ÚLTIMA \t\033[0;32mABASTECIMENTO(S) $ld_1  $ld_2\033[0m" >> /home/pi/Analista.log
echo -e "$data1\t\t$c_f1_00 \t\t $c_pf1_00  $c_pf2_00 \t $c_uf1_00  $c_uf2_00 \t\t $ab1_01 \t $ab2_01" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2\t\t$c_f1_01 \t\t $c_pf1_01  $c_pf2_01 \t $c_uf1_01  $c_uf2_01 \t\t $ab1_02 \t $ab2_02" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3\t\t$c_f1_02 \t\t $c_pf1_02  $c_pf2_02 \t $c_uf1_02  $c_uf2_02 \t\t $ab1_03 \t $ab2_03" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4\t\t$c_f1_03 \t\t $c_pf1_03  $c_pf2_03 \t $c_uf1_03  $c_uf2_03 \t\t $ab1_04 \t $ab2_04" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5\t\t$c_f1_04 \t\t $c_pf1_04  $c_pf2_04 \t $c_uf1_04  $c_uf2_04 \t\t $ab1_05 \t $ab2_05" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6\t\t$c_f1_05 \t\t $c_pf1_05  $c_pf2_05 \t $c_uf1_05  $c_uf2_05 \t\t $ab1_06 \t $ab2_06" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data7\t\t$c_f1_06 \t\t $c_pf1_06  $c_pf2_06 \t $c_uf1_06  $c_uf2_06 \t\t $ab1_07 \t $ab2_07" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data8\t\t$c_f1_07 \t\t $c_pf1_07  $c_pf2_07 \t $c_uf1_07  $c_uf2_07 \t\t $ab1_08 \t $ab2_08" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data9\t\t$c_f1_08 \t\t $c_pf1_08  $c_pf2_08 \t $c_uf1_08  $c_uf2_08 \t\t $ab1_09 \t $ab2_09" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data10\t\t$c_f1_09 \t\t $c_pf1_09  $c_pf2_09 \t $c_uf1_09  $c_uf2_09 \t\t $ab1_10 \t $ab2_10" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data11\t\t$c_f1_10 \t\t $c_pf1_10  $c_pf2_10 \t $c_uf1_10  $c_uf2_10 \t\t $ab1_11 \t $ab2_11" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data12\t\t$c_f1_11 \t\t $c_pf1_11  $c_pf2_01 \t $c_uf1_11  $c_uf2_11 \t\t $ab1_12 \t $ab2_12" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data13\t\t$c_f1_12 \t\t $c_pf1_12  $c_pf2_12 \t $c_uf1_12  $c_uf2_12 \t\t $ab1_13 \t $ab2_13" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data14\t\t$c_f1_13 \t\t $c_pf1_13  $c_pf2_13 \t $c_uf1_13  $c_uf2_13 \t\t $ab1_14 \t $ab2_14" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data15\t\t$c_f1_14 \t\t $c_pf1_14  $c_pf2_14 \t $c_uf1_14  $c_uf2_14 \t\t $ab1_15 \t $ab2_15" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data16\t\t$c_f1_15 \t\t $c_pf1_15  $c_pf2_15 \t $c_uf1_15  $c_uf2_15 \t\t $ab1_16 \t $ab2_16" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data17\t\t$c_f1_16 \t\t $c_pf1_16  $c_pf2_16 \t $c_uf1_16  $c_uf2_16 \t\t $ab1_17 \t $ab2_17" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data18\t\t$c_f1_17 \t\t $c_pf1_17  $c_pf2_17 \t $c_uf1_17  $c_uf2_17 \t\t $ab1_18 \t $ab2_18" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data19\t\t$c_f1_18 \t\t $c_pf1_18  $c_pf2_18 \t $c_uf1_18  $c_uf2_18 \t\t $ab1_19 \t $ab2_19" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data20\t\t$c_f1_19 \t\t $c_pf1_19  $c_pf2_19 \t $c_uf1_19  $c_uf2_19 \t\t $ab1_20 \t $ab2_20" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data21\t\t$c_f1_20 \t\t $c_pf1_20  $c_pf2_20 \t $c_uf1_20  $c_uf2_20 \t\t $ab1_21 \t $ab2_21" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data22\t\t$c_f1_21 \t\t $c_pf1_21  $c_pf2_21 \t $c_uf1_21  $c_uf2_21 \t\t $ab1_22 \t $ab2_22" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data23\t\t$c_f1_22 \t\t $c_pf1_22  $c_pf2_22 \t $c_uf1_22  $c_uf2_22 \t\t $ab1_23 \t $ab2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data24\t\t$c_f1_23 \t\t $c_pf1_23  $c_pf2_23 \t $c_uf1_23  $c_uf2_23 \t\t $ab1_24 \t $ab2_24" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data25\t\t$c_f1_24 \t\t $c_pf1_24  $c_pf2_24 \t $c_uf1_24  $c_uf2_24 \t\t $ab1_25 \t $ab2_25" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data26\t\t$c_f1_25 \t\t $c_pf1_25  $c_pf2_25 \t $c_uf1_25  $c_uf2_25 \t\t $ab1_26 \t $ab2_26" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data27\t\t$c_f1_26 \t\t $c_pf1_26  $c_pf2_26 \t $c_uf1_26  $c_uf2_26 \t\t $ab1_27 \t $ab2_27" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data28\t\t$c_f1_27 \t\t $c_pf1_27  $c_pf2_27 \t $c_uf1_27  $c_uf2_27 \t\t $ab1_28 \t $ab2_28" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data29\t\t$c_f1_28 \t\t $c_pf1_28  $c_pf2_28 \t $c_uf1_28  $c_uf2_28 \t\t $ab1_29 \t $ab2_29" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data30\t\t$c_f1_29 \t\t $c_pf1_29  $c_pf2_29 \t $c_uf1_29  $c_uf2_29 \t\t $ab1_30 \t $ab2_30" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data31\t\t$c_f1_30 \t\t $c_pf1_30  $c_pf2_30 \t $c_uf1_30  $c_uf2_30 \t\t $ab1_31 \t $ab2_31" >> /home/pi/Analista.log
echo -e "\033[0;33m----------------------------- $datav-------------------------------------\033[0m" >> /home/pi/Analista.log

sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_porta_concentrador() {
    # Função GAUGE para feedback visual
    GAUGE(){
        echo $1 | dialog --title "CONSULTA PORTA DO CONCENTRADOR" \
            --gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
            8 50 0
    }
    
    clear
    sleep 2
    
    # Cores para output
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    NC='\033[0m' # No Color
    
    nuc_equip=$(hostname -I | awk '{print "Você está acessando a NUC: "$1}')
    concenrtador1=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep "DEV01" | awk 'BEGIN {FS = ","} {print $3, $4}' | awk 'BEGIN {FS= ",|:"} {print $1}')
    porta_conf1=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f2)
    porta_conf2=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print $5}' | cut -d':' -f3)
    placa_de_rede=$(echo "$concenrtador1" | cut -d '.' -f 1-3)
    
    GAUGE 20
    clear
    
    # Verifica se alguma interface tem IP no mesmo range
    consulta_range=$(ip -o -4 addr show | awk '{print $4}' | cut -d'/' -f1 | grep -E "^$placa_de_rede\." > /dev/null && echo "PLACA DE REDE COM RANGE CONFIGURADO" || echo "VALIDAR O RANGE NA PLACA DE REDE")
    
    # Array com todas as portas a serem testadas
    PORTAS=(771 857 1000 1771 2000 2001 3000 3001 3011 4000 4001 4002 5057 5058 5059 5060 5123 5124 8000 9000 10001 11001 11011 11021 20000)
    
    # Função para mostrar banner
    mostrar_banner() {
        echo -e "${GREEN}============================================================================================================${NC}"
    }
    
    # Função para testar uma porta específica
    testar_porta() {
        local ip=$1
        local porta=$2
        local timeout=3
        
        if timeout $timeout bash -c "echo >/dev/tcp/$ip/$porta" 2>/dev/null; then
            return 0
        else
            return 1
        fi
    }
    
    # Função para validar IP
    validar_ip() {
        local ip=$1
        local regex='^([0-9]{1,3}\.){3}[0-9]{1,3}$'
        
        if [[ $ip =~ $regex ]]; then
            IFS='.' read -ra ADDR <<< "$ip"
            for i in "${ADDR[@]}"; do
                if [ "$i" -gt 255 ]; then
                    return 1
                fi
            done
            return 0
        else
            return 1
        fi
    }
    
    # Função principal
    main() {
        # Inicia o arquivo de log
        > /home/pi/Analista.log
        
        # Pergunta pelo IP (isso aparece no terminal, não no log)
        while true; do
            echo -e "${GREEN}============================================================================================================${NC}"
            echo -e "${YELLOW}Qual é o IP que deseja consultar?${NC}                                  $nuc_equip"
            echo -e "${GREEN}CONCENTRADOR CONFIGURADO: $concenrtador1    $consulta_range   PORTA UTILIZADA: $porta_conf1  $porta_conf2"
            read -p "Digite o endereço IP: " TARGET_IP
            
            if validar_ip "$TARGET_IP"; then
                break
            else
                echo -e "${RED}IP inválido! Por favor, digite um IP válido (ex: 192.168.1.111)${NC}"
                echo ""
            fi
        done
        
        # Arrays para armazenar resultados
        PORTAS_ABERTAS=()
        PORTAS_FECHADAS=()
        
        # Testa cada porta
        for porta in "${PORTAS[@]}"; do
            if testar_porta "$TARGET_IP" "$porta"; then
                PORTAS_ABERTAS+=($porta)
            else
                PORTAS_FECHADAS+=($porta)
            fi
        done
        
        echo "" >> /home/pi/Analista.log
        
        # Mostra portas abertas
        if [ ${#PORTAS_ABERTAS[@]} -gt 0 ]; then
            echo -e "${GREEN}PORTAS DISPONÍVEIS:" >> /home/pi/Analista.log
            for porta in "${PORTAS_ABERTAS[@]}"; do
                echo -e "        Porta $porta${NC}" >> /home/pi/Analista.log
                echo -e "\033[0;33m============================ $datav =============================\033[0m"
            done
        else
            echo -e "${RED}Nenhuma porta encontrada disponível.${NC}" >> /home/pi/Analista.log
            echo -e "\033[0;33m============================ $datav =============================\033[0m"
        fi
    }
    
    # Executa a função principal
    main
    
    # Remove linhas vazias
    sed -i '/^$/d' /home/pi/Analista.log
    sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
    
    # Exibe o conteúdo do arquivo
    cat /home/pi/Analista.log
    
    # Remove o arquivo temporário
    rm -rf /home/pi/Analista.log
    read -p "Pressione enter para prosseguir..."
}

consulta_ip_concentrador() {
GAUGE(){
echo $1 | dialog --title "CONSULTA RANGE DE IP QUE PINGA NA NUC" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}
clear
con_1=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep "DEV01" | awk 'BEGIN {FS = ","} {print $3, $4}' | awk 'BEGIN {FS= ",|:"} {print $1}')

# Loop para validar o endereço IP
while true; do
    echo -e "\033[0;33mO CONCENTRADOR ESTÁ CONFIGURADO COMO $con_1\033[0m"
    read -p "DIGITE O ENDEREÇO DE IP PARA CONSULTA (EX: 192.168.1): " network
    
    # Verificar se o usuário inseriu algo válido
    if [[ "$network" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        break  # Sai do loop se o endereço for válido
    else
        echo -e "\033[0;31mEndereço de rede inválido, por favor, digite conforme o molde "sem o ponto no final" (exemplo: X.X.X).\033[0m"
        echo ""
    fi
done

# Função para executar ping
ping_ip() {
    ip="$1"
    if ping -c 1 -W 1 $ip > /dev/null; then
        echo "$ip está respondendo"
        echo "$ip" >> /home/pi/Analista.log
    fi
}

# Remove o arquivo anterior de resultados
> /home/pi/Analista.log

# Executar pings em paralelo
for i in {1..254}; do
    ip="$network.$i"
    ping_ip "$ip" &
done
wait

# Exibir os IPs que responderam
if [ -s /home/pi/Analista.log ]; then
    clear
    echo -e "\033[0;32mFOI ENCONTRADO OS IP NO RANGE $network.X QUE ESTÃO RESPONDENDO:\033[0m"
    cat /home/pi/Analista.log
else
    echo -e "\033[0;33mNENHUM IP ESTÁ RETORNANDO A PING!\033[0m"
fi

echo ""
echo -e "\033[0;33m--------- $datav---------\033[0m"
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_sensor() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "SENSOR" \
            --menu "Selecione uma opção e pressione enter:" 15 80 5 \
            1 "CONSULTA - HOJE" \
            2 "CONSULTA - OUTRA DATA" \
            3 "CONSULTA - ÚLTIMOS 30 DIAS" \
            4 "CONSULTA - CANCELAMENTO PELO BOTÃO" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_sensor_hoje
                ;;
            2)
                consulta_sensor_outra_data
                ;;
            3)
                consulta_sensor_ultimos_30_dias
                ;;
            4)
                botao_cancelamento
                ;;
            0)
                break
                ;;
        esac
    done
}

consulta_sensor_hoje() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS DO SENSOR - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}

# Consulta os status do sensor
sensor_tipo0=$(grep -iaE "presveic" /usr/bin/autoStartAbastece.sh | grep -vE "#presveic" | wc -l | awk '{if ($1 == 0) {print "TIPO DE SENSOR FÍSICO --"} else {print "TIPO DE SENSOR PRESVEIC"}}')
sensor_tipo1=$(grep -A2 'sensorBanner": {' /etc/abastece/lado1/sensor.json | grep -iac '192.168.212.1' | awk '{if ($1 == 1) {print "SENSOR FÍSICO"} else {print "SENSOR PRESVEIC"}}')
sensor_tipo2=$(grep -A2 'sensorBanner": {' /etc/abastece/lado2/sensor.json | grep -iac '192.168.212.1' | awk '{if ($1 == 1) {print "SENSOR FÍSICO"} else {print "SENSOR PRESVEIC"}}')
sensor_tipo3=$(ls -la /etc/abastece/lado1/sensor.json | awk '{print "\033[1;31mSENSOR.JSON MODIFICADO EM: "$7,$6,$8"\033[0m"}')
sensor_tipo4=$(ls -la /etc/abastece/lado2/sensor.json | awk '{print "\033[1;31mSENSOR.JSON MODIFICADO EM: "$7,$6,$8"\033[0m"}')
sensor_tipo5=$(grep -A 10 -Ei "button|sensorBanner" /etc/abastece/lado1/sensor.json | grep -i "readTime" | tail -n1 | awk '{print "TEMPO DE CANCELAMENTO: " $2 " SEGUNDOS"}')
sensor_tipo6=$(grep -A 10 -Ei "button|sensorBanner" /etc/abastece/lado2/sensor.json | grep -i "readTime" | tail -n1 | awk '{print "TEMPO DE CANCELAMENTO: " $2 " SEGUNDOS"}')

# TOTAL DE LEITURAS 
sen_ts1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"TROCA DE STATUS\033[0m "}}')
sen_ts2=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"TROCA DE STATUS\033[0m "}}')

# TOTAL DE FALHAS
sen_tf1=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHAS\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S)\033[0m"}}')
sen_tf2=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHAS\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S)\033[0m"}}')

GAUGE 10
sen_s1_00=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_01=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_02=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_03=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_04=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_05=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_06=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_07=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_08=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_09=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_10=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_11=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_12=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_13=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_14=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_15=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_16=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_17=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_18=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_19=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_20=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_21=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_22=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_23=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')

GAUGE 20
# Status do sensor - LADO 2
sen_s2_00=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_01=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_02=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_03=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_04=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_05=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_06=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_07=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_08=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_09=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_10=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_11=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_12=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_13=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_14=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_15=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_16=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_17=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_18=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_19=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_20=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_21=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_22=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_23=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')

#Numero de falha(s) - LADO 1
sen_f1_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

#Numero de falha(s) - LADO 2
sen_f2_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | tr ';' ' ' | awk '{print $2}' | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')

GAUGE 40
sen_f1=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0${ld1}_$(date +%Y%m).log | grep -ia $(date +%Y%m%d) | awk '{print $4}' | sort | uniq -c | awk '$1 > 1 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM REENTRADA DE VEÍCULO  \033[0m"} else {print "\033[1;31m"$1,"REENTRADAS DE VEÍCULO(S)\033[0m"}}')
sen_f2=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0${ld2}_$(date +%Y%m).log | grep -ia $(date +%Y%m%d) | awk '{print $4}' | sort | uniq -c | awk '$1 > 1 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[1;32mSEM REENTRADA DE VEÍCULO  \033[0m"} else {print "\033[1;31m"$1,"REENTRADAS DE VEÍCULO(S)\033[0m"}}')

version=$(grep -ia "COMPSIS PresVeic v" /var/abastece/compsis/presveic1/log/$(date +%Y*)_PresVeic.log | awk '{print $7}' | tail -n1)
license=$(grep -ia "licenca ate:" /var/abastece/compsis/presveic*/log/$(date +%Y*)_PresVeic.log | tail -n1 | awk '{print$5,$6}')
GAUGE 60
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 75
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 80
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$rein0 $rein1         $rein2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- $sensor_tipo0------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$ld_1 $sensor_tipo1  $sen_f1     $sensor_tipo5     $sensor_tipo3" >> /home/pi/Analista.log
echo -e "$ld_2 $sensor_tipo2  $sen_f2     $sensor_tipo6     $sensor_tipo4" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DO SENSOR NO DIA -----------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$ld_1 $sen_ts1   $sen_tf1 \t\t\t $ld_2 $sen_ts2   $sen_tf2" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[1;31m \t  TIVEMOS FALHA(S)\033[0m \t \033[0;32mSTATUS DO SENSOR\033[0m \t\t \033[1;31mTIVEMOS FALHA(S)\033[0m \t\t   \033[0;32mSTATUS DO SENSOR\033[0m" >> /home/pi/Analista.log
echo -e "\t $ld_1 $ld_2 \t\t $ld_1 \t $ld_2 \t\t $ld_1 $ld_2 \t\t $ld_1 \t $ld_2" >> /home/pi/Analista.log
echo -e "ÀS 00:\t  $sen_f1_00 \t $sen_f2_00 \t\t $sen_s1_00 \t $sen_s2_00 \t ÀS 12:\t  $sen_f1_12 \t $sen_f2_12 \t\t $sen_s1_12 \t $sen_s2_12" >> /home/pi/Analista.log
echo -e "ÀS 01:\t  $sen_f1_01 \t $sen_f2_01 \t\t $sen_s1_01 \t $sen_s2_01 \t ÀS 13:\t  $sen_f1_13 \t $sen_f2_13 \t\t $sen_s1_13 \t $sen_s2_13" >> /home/pi/Analista.log
echo -e "ÀS 02:\t  $sen_f1_02 \t $sen_f2_02 \t\t $sen_s1_02 \t $sen_s2_02 \t ÀS 14:\t  $sen_f1_14 \t $sen_f2_14 \t\t $sen_s1_14 \t $sen_s2_14" >> /home/pi/Analista.log
echo -e "ÀS 03:\t  $sen_f1_03 \t $sen_f2_03 \t\t $sen_s1_03 \t $sen_s2_03 \t ÀS 15:\t  $sen_f1_15 \t $sen_f2_15 \t\t $sen_s1_15 \t $sen_s2_15" >> /home/pi/Analista.log
echo -e "ÀS 04:\t  $sen_f1_04 \t $sen_f2_04 \t\t $sen_s1_04 \t $sen_s2_04 \t ÀS 16:\t  $sen_f1_16 \t $sen_f2_16 \t\t $sen_s1_16 \t $sen_s2_16" >> /home/pi/Analista.log
echo -e "ÀS 05:\t  $sen_f1_05 \t $sen_f2_05 \t\t $sen_s1_05 \t $sen_s2_05 \t ÀS 17:\t  $sen_f1_17 \t $sen_f2_17 \t\t $sen_s1_17 \t $sen_s2_17" >> /home/pi/Analista.log
echo -e "ÀS 06:\t  $sen_f1_06 \t $sen_f2_06 \t\t $sen_s1_06 \t $sen_s2_06 \t ÀS 18:\t  $sen_f1_18 \t $sen_f2_18 \t\t $sen_s1_18 \t $sen_s2_18" >> /home/pi/Analista.log
echo -e "ÀS 07:\t  $sen_f1_07 \t $sen_f2_07 \t\t $sen_s1_07 \t $sen_s2_07 \t ÀS 19:\t  $sen_f1_19 \t $sen_f2_19 \t\t $sen_s1_19 \t $sen_s2_19" >> /home/pi/Analista.log
echo -e "ÀS 08:\t  $sen_f1_08 \t $sen_f2_08 \t\t $sen_s1_08 \t $sen_s2_08 \t ÀS 20:\t  $sen_f1_20 \t $sen_f2_20 \t\t $sen_s1_20 \t $sen_s2_20" >> /home/pi/Analista.log
echo -e "ÀS 09:\t  $sen_f1_09 \t $sen_f2_09 \t\t $sen_s1_09 \t $sen_s2_09 \t ÀS 21:\t  $sen_f1_21 \t $sen_f2_21 \t\t $sen_s1_21 \t $sen_s2_21" >> /home/pi/Analista.log
echo -e "ÀS 10:\t  $sen_f1_10 \t $sen_f2_10 \t\t $sen_s1_10 \t $sen_s2_10 \t ÀS 22:\t  $sen_f1_22 \t $sen_f2_22 \t\t $sen_s1_22 \t $sen_s2_22" >> /home/pi/Analista.log
echo -e "ÀS 11:\t  $sen_f1_11 \t $sen_f2_11 \t\t $sen_s1_11 \t $sen_s2_11 \t ÀS 23:\t  $sen_f1_23 \t $sen_f2_23 \t\t $sen_s1_23 \t $sen_s2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------- $datav-------------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_sensor_outra_data() {

echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS DO SENSOR - EM OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
# Data da pesquisa
datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)

# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 10
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')
GAUGE 20
# Consulta Configuração do sensor
sensor_tipo0=$(grep -iaE "presveic" /usr/bin/autoStartAbastece.sh | grep -vE "#presveic" | wc -l | awk '{if ($1 == 0) {print "TIPO DE SENSOR FÍSICO --"} else {print "TIPO DE SENSOR PRESVEIC"}}')
sensor_tipo1=$(grep -A2 'sensorBanner": {' /etc/abastece/lado1/sensor.json | grep -iac '192.168.212.1' | awk '{if ($1 == 1) {print "SENSOR FÍSICO"} else {print "SENSOR PRESVEIC"}}')
sensor_tipo2=$(grep -A2 'sensorBanner": {' /etc/abastece/lado2/sensor.json | grep -iac '192.168.212.1' | awk '{if ($1 == 1) {print "SENSOR FÍSICO"} else {print "SENSOR PRESVEIC"}}')
sensor_tipo3=$(ls -la /etc/abastece/lado1/sensor.json | awk '{print "\033[1;31mSENSOR.JSON MODIFICADO EM: "$7,$6,$8"\033[0m"}')
sensor_tipo4=$(ls -la /etc/abastece/lado2/sensor.json | awk '{print "\033[1;31mSENSOR.JSON MODIFICADO EM: "$7,$6,$8"\033[0m"}')
sensor_tipo5=$(grep -A 10 -Ei "button|sensorBanner" /etc/abastece/lado1/sensor.json | grep -i "readTime" | tail -n1 | awk '{print "TEMPO DE CANCELAMENTO: " $2 " SEGUNDOS"}')
sensor_tipo6=$(grep -A 10 -Ei "button|sensorBanner" /etc/abastece/lado2/sensor.json | grep -i "readTime" | tail -n1 | awk '{print "TEMPO DE CANCELAMENTO: " $2 " SEGUNDOS"}')
GAUGE 30
# Consulta status de sensor - LADO 1
sen_s1_00=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_01=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_02=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_03=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_04=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_05=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_06=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_07=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_08=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_09=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_10=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_11=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_12=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_13=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_14=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_15=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_16=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_17=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_18=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_19=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_20=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_21=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_22=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s1_23=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
GAUGE 40
# Status do sensor - LADO 2
sen_s2_00=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_01=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_02=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_03=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_04=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_05=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_06=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_07=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_08=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_09=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_10=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_11=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_12=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_13=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_14=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_15=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_16=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_17=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_18=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_19=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_20=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_21=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_22=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
sen_s2_23=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"STATUS\033[0m "}}')
GAUGE 50
# TOTAL DE LEITURAS 
sen_ts1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"TROCA DE STATUS\033[0m "}}')
sen_ts2=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM STATUS\033[0m"} else {print "\033[0;32m"$1,"TROCA DE STATUS\033[0m "}}')

# TOTAL DE FALHAS
sen_tf1=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHAS\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S)\033[0m"}}')
sen_tf2=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHAS\033[0m"} else {print "\033[1;31mTIVEMOS "$1" FALHA(S)\033[0m"}}')
GAUGE 60
#Numero de falha(s) - LADO 1
sen_f1_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f1_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 70
#Numero de falha(s) - LADO 2
sen_f2_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "00:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "01:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "02:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "03:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "04:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "05:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "06:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "07:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "08:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "09:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "10:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "11:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "12:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "13:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "14:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "15:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "16:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "17:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "18:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "19:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "20:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "21:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "22:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
sen_f2_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print $2}' | grep -ia "23:..:.." | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
GAUGE 90
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- $sensor_tipo0------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$ld_1 $sensor_tipo1  $sen_f1     $sensor_tipo5     $sensor_tipo3" >> /home/pi/Analista.log
echo -e "$ld_2 $sensor_tipo2  $sen_f2     $sensor_tipo6     $sensor_tipo4" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DO SENSOR NO DIA -------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$ld_1 $sen_ts1   $sen_tf1 \t\t\t $ld_2 $sen_ts2   $sen_tf2" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\033[1;31m \t  TIVEMOS FALHA(S)\033[0m \t \033[0;32mSTATUS DO SENSOR\033[0m \t\t \033[1;31mTIVEMOS FALHA(S)\033[0m \t\t   \033[0;32mSTATUS DO SENSOR\033[0m" >> /home/pi/Analista.log
echo -e "\t $ld_1 $ld_2 \t\t $ld_1 \t $ld_2 \t\t $ld_1 $ld_2 \t\t $ld_1 \t $ld_2" >> /home/pi/Analista.log
echo -e "ÀS 00:\t  $sen_f1_00 \t $sen_f2_00 \t\t $sen_s1_00 \t $sen_s2_00 \t ÀS 12:\t  $sen_f1_12 \t $sen_f2_12 \t\t $sen_s1_12 \t $sen_s2_12" >> /home/pi/Analista.log
echo -e "ÀS 01:\t  $sen_f1_01 \t $sen_f2_01 \t\t $sen_s1_01 \t $sen_s2_01 \t ÀS 13:\t  $sen_f1_13 \t $sen_f2_13 \t\t $sen_s1_13 \t $sen_s2_13" >> /home/pi/Analista.log
echo -e "ÀS 02:\t  $sen_f1_02 \t $sen_f2_02 \t\t $sen_s1_02 \t $sen_s2_02 \t ÀS 14:\t  $sen_f1_14 \t $sen_f2_14 \t\t $sen_s1_14 \t $sen_s2_14" >> /home/pi/Analista.log
echo -e "ÀS 03:\t  $sen_f1_03 \t $sen_f2_03 \t\t $sen_s1_03 \t $sen_s2_03 \t ÀS 15:\t  $sen_f1_15 \t $sen_f2_15 \t\t $sen_s1_15 \t $sen_s2_15" >> /home/pi/Analista.log
echo -e "ÀS 04:\t  $sen_f1_04 \t $sen_f2_04 \t\t $sen_s1_04 \t $sen_s2_04 \t ÀS 16:\t  $sen_f1_16 \t $sen_f2_16 \t\t $sen_s1_16 \t $sen_s2_16" >> /home/pi/Analista.log
echo -e "ÀS 05:\t  $sen_f1_05 \t $sen_f2_05 \t\t $sen_s1_05 \t $sen_s2_05 \t ÀS 17:\t  $sen_f1_17 \t $sen_f2_17 \t\t $sen_s1_17 \t $sen_s2_17" >> /home/pi/Analista.log
echo -e "ÀS 06:\t  $sen_f1_06 \t $sen_f2_06 \t\t $sen_s1_06 \t $sen_s2_06 \t ÀS 18:\t  $sen_f1_18 \t $sen_f2_18 \t\t $sen_s1_18 \t $sen_s2_18" >> /home/pi/Analista.log
echo -e "ÀS 07:\t  $sen_f1_07 \t $sen_f2_07 \t\t $sen_s1_07 \t $sen_s2_07 \t ÀS 19:\t  $sen_f1_19 \t $sen_f2_19 \t\t $sen_s1_19 \t $sen_s2_19" >> /home/pi/Analista.log
echo -e "ÀS 08:\t  $sen_f1_08 \t $sen_f2_08 \t\t $sen_s1_08 \t $sen_s2_08 \t ÀS 20:\t  $sen_f1_20 \t $sen_f2_20 \t\t $sen_s1_20 \t $sen_s2_20" >> /home/pi/Analista.log
echo -e "ÀS 09:\t  $sen_f1_09 \t $sen_f2_09 \t\t $sen_s1_09 \t $sen_s2_09 \t ÀS 21:\t  $sen_f1_21 \t $sen_f2_21 \t\t $sen_s1_21 \t $sen_s2_21" >> /home/pi/Analista.log
echo -e "ÀS 10:\t  $sen_f1_10 \t $sen_f2_10 \t\t $sen_s1_10 \t $sen_s2_10 \t ÀS 22:\t  $sen_f1_22 \t $sen_f2_22 \t\t $sen_s1_22 \t $sen_s2_22" >> /home/pi/Analista.log
echo -e "ÀS 11:\t  $sen_f1_11 \t $sen_f2_11 \t\t $sen_s1_11 \t $sen_s2_11 \t ÀS 23:\t  $sen_f1_23 \t $sen_f2_23 \t\t $sen_s1_23 \t $sen_s2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------- $datap----------------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_sensor_ultimos_30_dias() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS DO SENSOR - ÚLTIMOS 30 DIAS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
# Inicializa contadores
total_lado1=0
total_lado2=0

# Itera pelos últimos 31 dias
for i in {0..30}; do
  data=$(date -d "$i days ago" +%Y-%m-%d)
  
  # Arquivos de log para lado1 e lado2
  log_lado1="/var/abastece/logs/lado1/abastece.log.$data"
  log_lado2="/var/abastece/logs/lado2/abastece.log.$data"

  # Verifica e conta ocorrências em lado1
  if [[ -f "$log_lado1" ]]; then
    lado1_count=$(grep -ia "eva;99 07........ ....... 8" "$log_lado1" | wc -l)
    total_lado1=$((total_lado1 + lado1_count))
  fi

  # Verifica e conta ocorrências em lado2
  if [[ -f "$log_lado2" ]]; then
    lado2_count=$(grep -ia "eva;99 07........ ....... 8"  "$log_lado2" | wc -l)
    total_lado2=$((total_lado2 + lado2_count))
  fi
done
GAUGE 10
sensor_tipo0=$(grep -iaE "presveic" /usr/bin/autoStartAbastece.sh | grep -vE "#presveic" | wc -l | awk '{if ($1 == 0) {print "TIPO DE SENSOR FÍSICO --"} else {print "TIPO DE SENSOR PRESVEIC"}}')

# CONSULTA LEITURAS DO SENSOR - LADO 1
senc_1_00=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_01=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_02=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_03=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_04=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_05=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_06=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_07=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_08=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_09=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_10=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_11=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_12=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_13=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_14=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_15=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_16=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_17=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_18=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_19=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_20=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_21=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_22=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_23=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_24=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_25=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_26=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_27=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_28=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_29=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_30=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_1_31=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "31 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
GAUGE 30
# CONSULTA LEITURAS DO SENSOR - LADO 2
senc_2_00=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_01=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_02=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_03=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_04=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_05=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_06=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_07=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_08=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_09=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_10=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_11=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_12=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_13=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_14=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_15=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_16=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_17=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_18=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_19=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_20=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_21=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_22=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_23=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_24=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_25=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_26=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_27=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_28=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_29=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_30=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
senc_2_31=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "31 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
GAUGE 40
#Consulta falhas - LADO 1
senf_1_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_24=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_25=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_26=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_27=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_28=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_29=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_30=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_1_31=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado1/abastece.log.$(date -d "31 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 50
# Consulta falhas - LADO 2
senf_2_00=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_01=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_02=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_03=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_04=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_05=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_06=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_07=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_08=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_09=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_10=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "10 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_11=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "11 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_12=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "12 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_13=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "13 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_14=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "14 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_15=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "15 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_16=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "16 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_17=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "17 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_18=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "18 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_19=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "19 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_20=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "20 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_21=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "21 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_22=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "22 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_23=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "23 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_24=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "24 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_25=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "25 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_26=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "26 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_27=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "27 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_28=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "28 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_29=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "29 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_30=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "30 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
senf_2_31=$(grep -ia "eva;99 07........ ....... 8" /var/abastece/logs/lado2/abastece.log.$(date -d "31 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[0;32mN\033[0m"} else {print "\033[1;31m"$1"\033[0m"}}')
GAUGE 70
ab1_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab1_31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
GAUGE 80
# Abastecimento(s) - Lado 2
ab2_01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "yesterday" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "2 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "3 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "4 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "5 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "6 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_08=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "7 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_09=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "8 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "9 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "10 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "11 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "12 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "13 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "14 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "15 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "16 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "17 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "18 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "19 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "20 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "21 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "22 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "23 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "24 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "25 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "26 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "27 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "28 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "29 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null
ab2_31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|' | grep $(date -d "30 days ago" +%Y-%m-%d) | grep -vE "(CCC1111|AAA0000)" | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}') > /dev/null    
GAUGE 90
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------CONSULTA EQUIPAMENTO--------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$sensor_tipo0     \033[1;31mFALHA(S) $ld_1 : $total_lado1 \t\t\t FALHA(S) $ld_2 : $total_lado2 \033[0;33m" >> /home/pi/Analista.log
echo -e "DATA\t\t\t\033[0;32mSTATUS DO SENSOR\033[0m \t\t \033[1;31mTIVEMOS FALHA(S)\033[0m \t\t \033[0;32mABASTECIMENTO(S)\033[0m" >> /home/pi/Analista.log
echo -e "\t\t\t$ld_1    $ld_2 \t\t $ld_1    $ld_2  \t\t $ld_1    $ld_2" >> /home/pi/Analista.log
echo -e "$data1\t$senc_1_00 \t  $senc_2_00 \t\t\t $senf_1_00 \t   $senf_2_00  \t\t\t $ab1_01 \t   $ab2_01" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2\t$senc_1_01 \t  $senc_2_01 \t\t\t $senf_1_01 \t   $senf_2_01  \t\t\t $ab1_02 \t   $ab2_02" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3\t$senc_1_02 \t  $senc_2_02 \t\t\t $senf_1_02 \t   $senf_2_02  \t\t\t $ab1_03 \t   $ab2_03" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4\t$senc_1_03 \t  $senc_2_03 \t\t\t $senf_1_03 \t   $senf_2_03  \t\t\t $ab1_04 \t   $ab2_04" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5\t$senc_1_04 \t  $senc_2_04 \t\t\t $senf_1_04 \t   $senf_2_04  \t\t\t $ab1_05 \t   $ab2_05" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6\t$senc_1_05 \t  $senc_2_05 \t\t\t $senf_1_05 \t   $senf_2_05  \t\t\t $ab1_06 \t   $ab2_06" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data7\t$senc_1_06 \t  $senc_2_06 \t\t\t $senf_1_06 \t   $senf_2_06  \t\t\t $ab1_07 \t   $ab2_07" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data8\t$senc_1_07 \t  $senc_2_07 \t\t\t $senf_1_07 \t   $senf_2_07  \t\t\t $ab1_08 \t   $ab2_08" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data9\t$senc_1_08 \t  $senc_2_08 \t\t\t $senf_1_08 \t   $senf_2_08  \t\t\t $ab1_09 \t   $ab2_09" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data10\t$senc_1_09 \t  $senc_2_09 \t\t\t $senf_1_09 \t   $senf_2_09  \t\t\t $ab1_10 \t   $ab2_10" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data11\t$senc_1_10 \t  $senc_2_10 \t\t\t $senf_1_10 \t   $senf_2_10  \t\t\t $ab1_11 \t   $ab2_11" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data12\t$senc_1_11 \t  $senc_2_11 \t\t\t $senf_1_11 \t   $senf_2_11  \t\t\t $ab1_12 \t   $ab2_12" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data13\t$senc_1_12 \t  $senc_2_12 \t\t\t $senf_1_12 \t   $senf_2_12  \t\t\t $ab1_13 \t   $ab2_13" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data14\t$senc_1_13 \t  $senc_2_13 \t\t\t $senf_1_13 \t   $senf_2_13  \t\t\t $ab1_14 \t   $ab2_14" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data15\t$senc_1_14 \t  $senc_2_14 \t\t\t $senf_1_14 \t   $senf_2_14  \t\t\t $ab1_15 \t   $ab2_15" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data16\t$senc_1_15 \t  $senc_2_15 \t\t\t $senf_1_15 \t   $senf_2_15  \t\t\t $ab1_16 \t   $ab2_16" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data17\t$senc_1_16 \t  $senc_2_16 \t\t\t $senf_1_16 \t   $senf_2_16  \t\t\t $ab1_17 \t   $ab2_17" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data18\t$senc_1_17 \t  $senc_2_17 \t\t\t $senf_1_17 \t   $senf_2_17  \t\t\t $ab1_18 \t   $ab2_18" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data19\t$senc_1_18 \t  $senc_2_18 \t\t\t $senf_1_18 \t   $senf_2_18  \t\t\t $ab1_19 \t   $ab2_19" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data20\t$senc_1_19 \t  $senc_2_19 \t\t\t $senf_1_19 \t   $senf_2_19  \t\t\t $ab1_20 \t   $ab2_20" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data21\t$senc_1_20 \t  $senc_2_20 \t\t\t $senf_1_20 \t   $senf_2_20  \t\t\t $ab1_21 \t   $ab2_21" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data22\t$senc_1_21 \t  $senc_2_21 \t\t\t $senf_1_21 \t   $senf_2_21  \t\t\t $ab1_22 \t   $ab2_22" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data23\t$senc_1_22 \t  $senc_2_22 \t\t\t $senf_1_22 \t   $senf_2_22  \t\t\t $ab1_23 \t   $ab2_23" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data24\t$senc_1_23 \t  $senc_2_23 \t\t\t $senf_1_23 \t   $senf_2_23  \t\t\t $ab1_24 \t   $ab2_24" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data25\t$senc_1_24 \t  $senc_2_24 \t\t\t $senf_1_24 \t   $senf_2_24  \t\t\t $ab1_25 \t   $ab2_25" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data26\t$senc_1_25 \t  $senc_2_25 \t\t\t $senf_1_25 \t   $senf_2_25  \t\t\t $ab1_26 \t   $ab2_26" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data27\t$senc_1_26 \t  $senc_2_26 \t\t\t $senf_1_26 \t   $senf_2_26  \t\t\t $ab1_27 \t   $ab2_27" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data28\t$senc_1_27 \t  $senc_2_27 \t\t\t $senf_1_27 \t   $senf_2_27  \t\t\t $ab1_28 \t   $ab2_28" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data29\t$senc_1_28 \t  $senc_2_28 \t\t\t $senf_1_28 \t   $senf_2_28  \t\t\t $ab1_29 \t   $ab2_29" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data30\t$senc_1_29 \t  $senc_2_29 \t\t\t $senf_1_29 \t   $senf_2_29  \t\t\t $ab1_30 \t   $ab2_30" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data31\t$senc_1_30 \t  $senc_2_30 \t\t\t $senf_1_30 \t   $senf_2_30  \t\t\t $ab1_31 \t   $ab2_31" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------- $datav----------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

botao_cancelamento() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS DE CANCELAMENTO PELO BOTÃO" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
clear
# Consulta os lados e inicializa variáveis
ini1=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)
ini2=$(cat /var/abastece/SLT/configpista/ifadapter.ini | grep -E 'plaza_name=' | cut -c12-)
ld1=$(grep -ia "pista" /etc/abastece/lado1/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r')
ld2=$(grep -ia "pista" /etc/abastece/lado2/posto.json | awk '{print $2}' | tr -d ',[:space:]' | tr -d '\r')
datav=$(date '+%d/%m/%Y às %H:%M:%S' | awk '{print "EFETUADO CONSULTA NO DIA: "$1,$2,$3,$4}')

#DATAs
data0=$(date +"%A, %d %b %Y")
data1=$(date -d "yesterday" +"%A, %d %b %Y")
data2=$(date -d "2 day ago" +"%A, %d %b %Y")
data3=$(date -d "3 day ago" +"%A, %d %b %Y")
data4=$(date -d "4 day ago" +"%A, %d %b %Y")
data5=$(date -d "5 day ago" +"%A, %d %b %Y")
data6=$(date -d "6 day ago" +"%A, %d %b %Y")

bot_lt_0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_2=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_3=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_4=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_5=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_lt_6=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado*/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')

bot_l1_0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_2=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_3=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_4=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_5=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l1_6=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')

bot_l2_0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_2=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_3=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_4=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_5=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')
bot_l2_6=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print "\033[0;32m"$1"\033[0m"}}')

#Abastecimentos - LADO 1
a00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')

#Abastecimento - Lado 2
b00=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b01=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b02=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b03=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b04=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b05=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b06=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b07=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 50
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m----------------------------------------CONSULTA CANCELAMENTO PELO BOTÃO ------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "\t\t\t\t TOTAL \t\t  LADO $ld1\tLADO $ld2 \t ABAST L$ld1 - ABAST L$ld2  " >> /home/pi/Analista.log
echo -e "$data0 \t\t   $bot_lt_0 \t\t  $bot_l1_0 \t\t $bot_l2_0  \t   $a00   -\t $b00" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data1 \t\t   $bot_lt_1 \t\t  $bot_l1_1 \t\t $bot_l2_1  \t   $a01   -\t $b01" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data2 \t\t   $bot_lt_2 \t\t  $bot_l1_2 \t\t $bot_l2_2  \t   $a02   -\t $b02" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data3 \t\t   $bot_lt_3 \t\t  $bot_l1_3 \t\t $bot_l2_3  \t   $a03   -\t $b03" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data4 \t\t   $bot_lt_4 \t\t  $bot_l1_4 \t\t $bot_l2_4  \t   $a04   -\t $b04" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data5 \t\t   $bot_lt_5 \t\t  $bot_l1_5 \t\t $bot_l2_5  \t   $a05   -\t $b05" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data6 \t\t   $bot_lt_6 \t\t  $bot_l1_6 \t\t $bot_l2_6  \t   $a06   -\t $b06" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------ $datav-----------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_monitor() {
clear
read -p "Por quantos segundos deseja consultar os monitores? " tempo

# Inicializa contadores
conectado_hdmi1=0
conectado_hdmi2=0
conectado_dp=0

echo "Iniciando teste em $tempo segundos..."
echo

for ((i=1; i<=tempo; i++)); do
    status_hdmi1=$(cat /sys/class/drm/card0/card0-HDMI-A-1/status 2>/dev/null)
    status_hdmi2=$(grep -ia "connected" /sys/class/drm/card0/card0-HDMI-A-[2-5]/status | grep -v "dis" 2>/dev/null)
    status_dp=$(cat /sys/class/drm/card0/card0-DP-1/status 2>/dev/null)

    [[ "$status_hdmi1" == "connected" ]] && ((conectado_hdmi1++))
    [[ "$status_hdmi2" == "connected" ]] && ((conectado_hdmi2++))
    [[ "$status_dp" == "connected" ]] && ((conectado_dp++))

    contador=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$contador] HDMI 1: $status_hdmi1 | HDMI 2: $status_hdmi2 | Display Port: $status_dp"
    sleep 1
done

echo
echo "Teste finalizado após $tempo segundos."
echo -e "\033[0;32mO HDMI 1 $conectado_hdmi1 retorno(s)  O HDMI 2 $conectado_hdmi2 retorno(s) e o displayport $conectado_dp retorno(s)\033[0m"
read -p "Pressione enter para prosseguir..."
}

consulta_posto() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "STATUS DO POSTO" \
            --menu "Selecione uma opção e pressione enter:" 15 100 11 \
            1 "CONSULTA GERAL - HOJE" \
            2 "CONSULTA GERAL - OUTRA DATA" \
            3 "CONSULTA GERAL - CARREFOUR" \
            4 "CONSULTA GERAL - CARREFOUR - OUTRA DATA" \
            5 "CONSULTA TRANSAÇÕES - ÚLTIMAS 4 SEMANAS" \
            6 "CONSULTA RECURSOS COMPUTACIONAIS" \
            7 "CONSULTA BAIXO FLUXO" \
            8 "CONSULTA ZABBIX" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                consulta_posto_hoje
                ;;
            2)
                consulta_posto_outra_data
                ;;
            3)
                consulta_carrefour
                ;;
            4)
                consulta_carrefour_outra_data
                ;;
            5)
                consulta_posto_ultimas_4_semanas
                ;;
            6)
                consulta_posto_recursos
                ;;
            7)
                consulta_baixo_fluxo
                ;;
            8)
                consulta_szabbix
                ;;
            0)
                break
                ;;
        esac
    done
}
consulta_posto_hoje() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS POSTO - HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 70 0

}
GAUGE 0
# Servços que estão comentados
coment=$(grep -vE "logSync|coleta|eva|Start|bin" /usr/bin/autoStartAbastece.sh | grep "#")

serv_1=$(status_1=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_1" == *"active (running)"* ]] && dt=$(echo "$status_1" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L1:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 1 PARADO          \033[0m")
serv_2=$(status_2=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_2" == *"active (running)"* ]] && dt=$(echo "$status_2" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L2:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 2 PARADO          \033[0m")
sensor_status=$(grep -iac "presveic" /usr/bin/autoStartAbastece.sh)
if [ "$sensor_status" -gt 0 ]; then
    serv_3=$(status_3=$(systemctl status presveic1.service | grep "Active:"); [[ "$status_3" == *"active (running)"* ]] && dt=$(echo "$status_3" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO PRESVEIC   :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO PRESVEIC PARADO                 \033[0m")
else
    serv_3="SENSOR FÍSICO SEM SERVIÇO               " >> /home/pi/Analista.log
fi
serv_4=$(status_4=$(systemctl status superService.service | grep "Active:"); [[ "$status_4" == *"active (running)"* ]] && dt=$(echo "$status_4" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. SUPER SERVICE:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SUPER SERVICE PARADO            \033[0m")
[ "$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)" -gt 8 ] && \
serv_5=$(status_5=$(systemctl status saturno3.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SATURNO 3  :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SATURNO 3 PARADO                \033[0m") || \
serv_5=$(status_5=$(systemctl status sltSlave.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SLT        :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SLT PARADO                      \033[0m")
serv_6=$(status_6=$(systemctl status forseti.service | grep "Active:"); [[ "$status_6" == *"active (running)"* ]] && dt=$(echo "$status_6" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO FORSETI    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO FORSETI PARADO                  \033[0m")
serv_7=$(status_7=$(systemctl status vpar.service | grep "Active:"); [[ "$status_7" == *"active (running)"* ]] && dt=$(echo "$status_7" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VPAR       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VPAR PARADO                     \033[0m")
serv_8=$(status_8=$(systemctl status Ds_sftp.service | grep "Active:"); [[ "$status_8" == *"active (running)"* ]] && dt=$(echo "$status_8" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO DS_SFTP    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO DS_SFTP PARADO                  \033[0m")
serv_9=$(status_9=$(systemctl status validaAbastece.service | grep "Active:"); [[ "$status_9" == *"active (running)"* ]] && dt=$(echo "$status_9" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VALIDA     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VALIDA PARADO                   \033[0m")
serv_10=$(status_10=$(systemctl status zabbix-agent2.service | grep "Active:"); [[ "$status_10" == *"active (running)"* ]] && dt=$(echo "$status_10" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ZABBIX     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ZABBIX PARADO                   \033[0m")
serv_11=$(status_11=$(systemctl status integrador.service | grep "Active:"); [[ "$status_11" == *"active (running)"* ]] && dt=$(echo "$status_11" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO INTEGRADOR :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO INTEGRADOR PARADO               \033[0m")
serv_12=$(status_12=$(systemctl status autorizador.service | grep "Active:"); [[ "$status_12" == *"active (running)"* ]] && dt=$(echo "$status_12" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO AUTORIZADOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO AUTORIZADOR PARADO              \033[0m")
serv_13=$(status_13=$(systemctl status abasteceCancela.service | grep "Active:"); [[ "$status_13" == *"active (running)"* ]] && dt=$(echo "$status_13" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. ABAST CANCELA:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABAST CANCELA PARADO            \033[0m")
serv_14=$(status_14=$(systemctl status operationalIndicator.service | grep "Active:"); [[ "$status_14" == *"active (running)"* ]] && dt=$(echo "$status_14" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO O INDICATOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO O INDICATOR PARADO            \033[0m")
serv_15=$(status_15=$(systemctl status scanAbastece.service | grep "Active:"); [[ "$status_15" == *"active (running)"* ]] && dt=$(echo "$status_15" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SCAN       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SCAN                       \033[0m")
GAUGE 10 
valor_na_tela1=$(grep -ia '"autorizado": true,' /etc/abastece/lado1/workflow.json | wc -l | awk '{if ($1 == 0) {print "\033[1;33mNÃO MOSTRA O FLUXO CORRENTE\033[0m"} else {print "\033[1;32mMOSTRA O FLUXO CORRENTE    \033[0m"}}')
valor_na_tela2=$(grep -ia '"autorizado": true,' /etc/abastece/lado2/workflow.json | wc -l | awk '{if ($1 == 0) {print "\033[1;33mNÃO MOSTRA O FLUXO CORRENTE\033[0m"} else {print "\033[1;32mMOSTRA O FLUXO CORRENTE    \033[0m"}}')

hora_rtc1=$(timedatectl | grep -ia "RTC time" | grep $(date +%Y-*) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR A HORA RTC\033[0m"} else {print "\033[0;32mHORA RTC OK       \033[0m"}}')
data_antiga=$(grep -ia "2019-..-.." /var/abastece/logs/lado*/abastece.log.* | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTROCA DA BATERIA DA BIOS CMOS\033[0m"}}')
# A Nuc foi trocada?
dias=$(ls /var/abastece/logs/lado1/abastece.log* 2>/dev/null | wc -l)
if [ "$dias" -le 30 ]; then
	nuc_trocada="O EQUIPAMENTO FOI TROCADO/INSTALADO HÁ $dias DIAS!!"
else
	nuc_trocada=""
fi
GAUGE 20
# Possui integração ou é Carrefour?
ints_n=$(grep -ia "url" /etc/abastece/integracao/retrofit-integracao.json | head -n1 | cut -d'"' -f4)
int_posto=1217
int_carref=1212

# Função para testar porta
testa_porta() {
    nc -z -w 2 "$ints_n" "$1" >/dev/null 2>&1
}

# Lógica de decisão
if testa_porta "$int_carref"; then
    telnet_ativo="Conexão ativa para Carrefour (porta $int_carref)"
elif testa_porta "$int_posto"; then
    telnet_ativo="Conexão ativa para Posto integrado (porta $int_posto)"
else
    telnet_ativo=""
fi

# Transação represada
trn_repres=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO, DS_NSU, DS_TAG, DS_PLACA, NR_STATUS from transacao WHERE NR_STATUS = '0'' | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTRANSAÇÃO REPRESADA : "$1 " FAVOR VALIDAR\033[0m"}}')

# Status Posto
se0=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL1 - SENSOR TRAVADO                              \033[0m"} else {print ""}}')
se1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"DESOBSTRUÇÕES"}}')
se2=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | head -n1 | cut -c12-19 | awk '{print "INICIO: "$1}')
se3=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMO: "$1}')
se4=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL2 - SENSOR TRAVADO\033[0m"} else {print ""}}')
se5=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"DESOBSTRUÇÕES"}}')
se6=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | head -n1 | cut -c12-19 | awk '{print "INICIO: "$1}')
se7=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMO: "$1}')
GAUGE 30
# Verifica se o serviço é SLT
count=$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)
if [ "$count" -le 8 ]; then
	ant_00=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM LOG DE ANTENA NOS DOIS LADOS DA SLT\033[0m"} else {print""}}')
	#Consulta lado 1
	if [ $(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | wc -l) -eq 0 ]; then
		ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [13579] | head -n1 | awk '{print "INICIO : "$2}')
		ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [13579] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	else
		ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | head -n1 | awk '{print "INICIO : "$2}')
	ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	fi
GAUGE 40
	#Consulta lado 2
	if [ $(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | wc -l) -eq 0 ]; then
		ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [2468] | head -n1 | awk '{print "INICIO : "$2}')
		ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [2468] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	else
		ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | head -n1 | awk '{print "INICIO : "$2}')
		ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
fi
else
	# Verifica se há logs de antena no SATURNO3
	ant_00=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM LOG DE ANTENA NOS DOIS LADOS SATURNO3\033[0m"} else {print""}}')    
	ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [13579]" | head -n1 | cut -c12-20 | awk '{print "INICIO : "$1}')
	ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [13579]" | tail -n1 | cut -c12-20 | awk '{print "ÚLTIMA : "$1,"        "}')
	ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [2468]" | head -n1 | cut -c12-20 | awk '{print "INICIO : "$1}')
	ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [2468]" | tail -n1 | cut -c12-20 | awk '{print "ÚLTIMA : "$1}')
fi
GAUGE 50
eva0=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM ALTERAÇÃO NO EVA NA ÚLTIMA HORA                \033[0m"} else {print ""}}')
eva1=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM ALTERAÇÃO NO EVA NA ÚLTIMA HORA\033[0m"} else {print ""}}')
eva2=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | tail -n1 | grep -oP "$(date +%Y%m%d\ %H....)" | awk '{print $1,$2,"                                  "}')
eva3=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | tail -n1 | grep -oP "$(date +%Y%m%d\ %H....)" | awk '{print $1,$2}')

sinc_00=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM SINCRONISMO                            \033[0m"} else {print "\033[0;32m"$1" TAG LIDO\033[0m"}}')
sinc_01=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
sinc_02=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | cut -c12-19 | tail -n1 | awk '{print "ÚLTIMO: "$1}')
sinc_03=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM SINCRONISMO\033[0m"} else {print "\033[0;32m"$1" TAG LIDO\033[0m"}}')
sinc_04=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
sinc_05=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | cut -c12-19 | tail -n1 | awk '{print "ÚLTIMO: "$1}')

cam_00=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -v "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR CÂMERA            \033[0m"} else {print $1,"PLACA(S) CAPTURADA(S)  "}}')
cam_0a=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -ia "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "                              "} else {print "\033[1;31m"$1,"PLACA(S) NÃO CAPTURADA(S)  \033[0m"}}')
cam_01=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -v "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR CÂMERA\033[0m"} else {print $1,"PLACA(S) CAPTURADA(S)"}}')
cam_0b=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -ia "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "                              "} else {print "\033[1;31m"$1,"PLACA(S) NÃO CAPTURADA(S)   \033[0m"}}')
cam_02=$(grep -ia '_placa*' /var/abastece/forseti/config.json | wc -l | awk '{if ($1 == 2) {print "LIBERA SEM CAPTURA DE PLACA"} else {print "LIBERA SOMENTE COM PLACA"}}')
cam_03=$(grep -iac 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mLICENÇA CLONADA\033[0m"}}')
cam_04=$(grep -iac "$(date '+%Y-%m-%d %H:%M')" /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print "\033[1;31mVPAR TRAVADO\033[0m"} else {print "            "}}')
GAUGE 60
aut0=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log| wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA                     \033[0m"} else {print "\033[0;32m"$1,"AUTORIZAÇÕES NESTA DATA\033[0m                              "}}')
aut1=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print "\033[0;32m"$1,"AUTORIZAÇÕES NESTA DATA\033[0m"}}')

bot0=$()
bot1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "BOTÃO DE CANCELAMENTO NÃO UTILIZADO"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)\033[0m"}}')

con0=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mIDENTIFICADO",$1,"FALHA(S)\033[0m"}}')
con1=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log | wc -l | awk '{if ($1 == 0) {print "NÃO IDENTIFICADO FALHA(S) NO CONCENTRADOR"} else {print ""}}')
con2=$(grep -iaE "(está Falha|é: 0)" /var/abastece/logs/lado*/abastece.log | head -n1 | cut -c 39-57 | awk '{print "\033[1;31m --> PRIMEIRA FALHA: "$1,$2"\033[0m"}')
con3=$(grep -iaE "(está Falha|é: 0)" /var/abastece/logs/lado*/abastece.log | tail -n1 | cut -c 39-57 | awk '{print "\033[1;31mÚLTIMA FALHA: "$1,$2"\033[0m"}'omn_1)
con4=$(grep -iao "ERRO ..." /var/SuperService/SuperService.log | head -n1)

# Consulta Monitor
mon_1=$(cat /sys/class/drm/card0/card0-HDMI-A-1/status)
mon_2=$(grep -ia "connected" /sys/class/drm/card0/card0-HDMI-A-[2-5]/status | grep -v "dis" | wc -l | awk '{if ($1 == 0) {print "disconnected"} else {print "connected"}}')

# Consulta impressão
impr_01=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE   \033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')
impr_02=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')

GAUGE 70
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 75
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 80
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$rein0 $rein1         $rein2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "$nuc_trocada" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS SERVIÇOS ----------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$telnet_ativo" >> /home/pi/Analista.log
echo -e "$data_antiga" >> /home/pi/Analista.log
echo -e "$hora_rtc1" >> /home/pi/Analista.log
echo -e "$serv_1        $serv_6        $serv_11" >> /home/pi/Analista.log
echo -e "$serv_2        $serv_7        $serv_12" >> /home/pi/Analista.log
echo -e "$serv_3        $serv_8        $serv_13" >> /home/pi/Analista.log
echo -e "$serv_4        $serv_9        $serv_14" >> /home/pi/Analista.log
echo -e "$serv_5        $serv_10        $serv_15" >> /home/pi/Analista.log
echo -e "\033[1;31mOS SERVIÇOS QUE ESTÃO COMENTADOS NO AUTOSTART SÃO:\033[0m" >> /home/pi/Analista.log
echo -e "$coment" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS POSTO -----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "                       \033[0;35mLADO 1                                                      LADO 2\033[0m" >> /home/pi/Analista.log
echo -e "SENSOR              : $se0$se1  $se2  $se3    $se4$se5  $se6  $se7" >> /home/pi/Analista.log
echo -e "EVA                 : $eva0$eva2      $eva1$eva3" >> /home/pi/Analista.log
echo -e "ANTENA EQUIP.       : $ant_00$ant_01  $ant_02           $ant_03  $ant_04" >> /home/pi/Analista.log
echo -e "SINCRONISMO         : $sinc_00   $sinc_01   $sinc_02        $sinc_03   $sinc_04   $sinc_05" >> /home/pi/Analista.log
echo -e "CÂMERA SERVIÇO      : $cam_02    $cam_03    $cam_04" >> /home/pi/Analista.log
echo -e "CÂMERA EQUIP.       : $cam_00 $cam_0a $cam_01 $cam_0b" >> /home/pi/Analista.log
echo -e "AUTORIZAÇÃO         : $aut0 $aut1" >> /home/pi/Analista.log
echo -e "CANCELAMENTO BOTAO  : $bot0         $bot1" >> /home/pi/Analista.log
echo -e "CONCENTRADOR        : $con0$con1   $con2   $con3   $con4" >> /home/pi/Analista.log
echo -e "FLUXO NA TELA       : $valor_na_tela1 \t\t               $valor_na_tela2" >> /home/pi/Analista.log
echo -e "IMPRESSÕES          : $impr_01 \t\t\t       $impr_02" >> /home/pi/Analista.log
echo -e "MONITOR             : $mon_1 \t\t\t\t\t       $mon_2" >> /home/pi/Analista.log
echo -e "$trn_repres" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------- $datav-------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_posto_outra_data() {
echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS NUC - OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0
}
GAUGE 0
datah="$ano$mes$dia"
datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

hora_rtc1=$(timedatectl | grep -ia "RTC time" | grep $(date +%Y-*) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR A HORA RTC\033[0m"} else {print "\033[0;32mHORA RTC OK       \033[0m"}}')
data_antiga=$(grep -ia "2019-..-.." /var/abastece/logs/lado*/abastece.log.* | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTROCA DA BATERIA DA BIOS CMOS\033[0m"}}')
# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)
GAUGE 5
# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 10
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')
# Transação represada
trn_repres=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO, DS_NSU, DS_TAG, DS_PLACA, NR_STATUS from transacao WHERE NR_STATUS = '0'' | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTRANSAÇÃO REPRESADA : "$1 " FAVOR VALIDAR\033[0m"}}')

ints_n=$(grep -ia "url" /etc/abastece/integracao/retrofit-integracao.json | head -n1 | cut -d'"' -f4)
int_posto=1217
int_carref=1212

# Função para testar porta
testa_porta() {
    nc -z -w 2 "$ints_n" "$1" >/dev/null 2>&1
}

# Lógica de decisão
if testa_porta "$int_carref"; then
    telnet_ativo="Conexão ativa para Carrefour (porta $int_carref)"
elif testa_porta "$int_posto"; then
    telnet_ativo="Conexão ativa para Posto integrado (porta $int_posto)"
else
    telnet_ativo=""
fi
# Equipamentos - Antenas
ant_00=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNENHUM TAG LIDO                                        \033[0m"} else {print $1,"VEÍCULO(S)   "}}')
ant_01=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | head -n1 | cut -c61-68 | awk '{print "INICIO :"$1}')
ant_02=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | tail -n1 | cut -c61-68 | awk '{print "ÚLTIMO :"$1}')
ant_03=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNENHUM TAG LIDO\033[0m"} else {print $1,"VEÍCULO(S)   "}}')
ant_04=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | head -n1 | cut -c61-68 | awk '{print "INICIO :"$1}')
ant_05=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | tail -n1 | cut -c61-68 | awk '{print "ÚLTIMO :"$1}')
GAUGE 20
s_ant0=$(grep -ia "BBB222" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "SEM FALHA(S)  "} else {print "\033[0;33m"$1,"SEM A ANTENA\033[0m"}}')
s_ant1=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant2=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant3=$(grep -ia "BBB222" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "SEM FALHA(S)  "} else {print "\033[0;33m"$1,"SEM A ANTENA\033[0m"}}')
s_ant4=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant5=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
#CONSULTA SERVIÇO DAS ANTENAS
result=$(grep -iaE "(slt|saturno3)" /usr/bin/autoStartAbastece.sh | grep -vE "(#slt|#saturno3)")
	found_slt=false
	found_saturno3=false
	# Consulta serviço SLT ou Saturno3 - Se SLT...
	if echo "$result" | grep -q "slt"; then
		found_slt=true
	fi
    # Se SATURNO3...
	if echo "$result" | grep -q "saturno3"; then
		found_saturno3=true
	fi
    # Se encontrar os 2 serviços...
	if $found_slt && $found_saturno3; then
		serv_ant="SERVIÇOS NO /usr/bin/autoStart.sh ESTÁ DESCONFIGURADO"
    #Gerar variáveis para SLT...
	elif $found_slt; then
		serv_ant="SLT"
	# Gerar variáveis para Saturno3...
	elif $found_saturno3; then
		serv_ant="SATURNO3"
    fi
GAUGE 40
# Equipamentos - Camera
cam_l1="/var/abastece/eva/*_P0[13579]_${ano}${mes}.log"
cam_l2="/var/abastece/eva/*_P0[2468]_${ano}${mes}.log"

cam_00=$(grep -ia "09 07........ AAA1111" $cam_l1 | grep -ia "${datah}" | wc -l | awk '{if ($1 == 0) {print "OCR - OK        "} else {print "\033[1;31m"$1,"NÃO CAPTURADAS\033[0m"}}')
cam_01=$(grep -ia "09 07........ AAA1111" $cam_l2 | grep -ia "${datah}" | wc -l | awk '{if ($1 == 0) {print "OCR - OK        "} else {print "\033[1;31m"$1,"NÃO CAPTURADAS\033[0m"}}')
cam_02=$(grep -ia "09 07........ ......." $cam_l1 | grep -ia "${datah}" | grep -v "AAA1111" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO CAPTURADAS\033[0m"} else {print "\033[0;32m"$1,"CAPTURADAS \033[0m"}}')
cam_03=$(grep -ia "09 07........ ......." $cam_l2 | grep -ia "${datah}" | grep -v "AAA1111" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO CAPTURADAS\033[0m"} else {print "\033[0;32m"$1,"CAPTURADAS \033[0m"}}')
cam_04=$(grep -ia "09 07*" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;31mPLACA INDEVIDA(S)\033[0m"}}')
cam_05=$(grep -ia "09 07*" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print "                 "} else {print ""}}')
cam_06=$(grep -ia "09 07*" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;31mPLACA INDEVIDA(S)\033[0m"}}')

# Equipamentos - Concentrador
con_0=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "O CONCENTRADOR SEGUE OPERACIONAL"} else {print "\033[0;33mFOI IDENTIFICADO",$1,"FALHA(S)\033[0m"}}')
con_1=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | cut -c50-68 | head -n1 | tr ';' ' '  | awk '{print "INICIO DA FALHA: "$2}')
con_2=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | cut -c50-68 | tail -n1 | tr ';' ' '  | awk '{print "ÚLTIMA FALHA: "$2}')
bot0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[0;33mBOTÃO DE CANCELAMENTO NÃO UTILIZADO\033[0m"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)      \033[0m"}}')
bot1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[0;33mBOTÃO DE CANCELAMENTO NÃO UTILIZADO\033[0m"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)\033[0m"}}')

# Servços - Sensor
sen_00=$(grep -iaE "presveic" /usr/bin/autoStartAbastece.sh | grep -vE "#presveic" | wc -l | awk '{if ($1 == 0) {print "SENSOR BANNER"} else {print "SENSOR PRESVEIC"}}')

sen_0=$(grep -ia "eva;54" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[0;33mSENSOR             :\033[0m"} else {print "SENSOR             :"}}')
sen_1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL1 - FALHA                                \033[0m"} else {print "\033[0;32mL1 - OK   \033[0m"}}')
sen_2=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | head -n1 | awk 'BEGIN {FS = ";"} {print "INICIO: "$2}')
sen_3=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tail -n1 | awk 'BEGIN {FS = ";"} {print "ÚLTIMO: "$2}')
sen_4=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep ${ano}${mes}${dia} | awk '{print $4}' | sort | uniq -c | awk '$1 > 3 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHA(S)\033[0m"} else {print "\033[1;31m"$1,"FALHA(S)         \033[0m"}}')
GAUGE 50
sen_5=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL2 - FALHA\033[0m"} else {print "\033[0;32mL2 - OK   \033[0m"}}')
sen_6=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | head -n1 | awk 'BEGIN {FS = ";"} {print "INICIO: "$2}')
sen_7=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tail -n1 | awk 'BEGIN {FS = ";"} {print "ÚLTIMO: "$2}')
sen_8=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep ${ano}${mes}${dia} | awk '{print $4}' | sort | uniq -c | awk '$1 > 3 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHA(S)\033[0m"} else {print "\033[1;31m"$1,"FALHA(S)         \033[0m"}}')

# Serviços - Autorizações 
aut0=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print $1,"AUTORIZAÇÕES NESTA DATA          "}}')
aut1=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print $1,"AUTORIZAÇÕES NESTA DATA          "}}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')

# Servços que estão comentados
coment=$(grep -vE "logSync|coleta|eva|Start|bin" /usr/bin/autoStartAbastece.sh | grep "#")

# Consulta impressão
impr_01=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE     \033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')
impr_02=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')

# Servços - Consulta
serv_1=$(status_1=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_1" == *"active (running)"* ]] && dt=$(echo "$status_1" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L1:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 1 PARADO          \033[0m")
serv_2=$(status_2=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_2" == *"active (running)"* ]] && dt=$(echo "$status_2" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L2:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 2 PARADO          \033[0m")
sensor_status=$(grep -iac "presveic" /usr/bin/autoStartAbastece.sh)
if [ "$sensor_status" -gt 0 ]; then
    serv_3=$(status_3=$(systemctl status presveic1.service | grep "Active:"); [[ "$status_3" == *"active (running)"* ]] && dt=$(echo "$status_3" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO PRESVEIC   :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO PRESVEIC PARADO                 \033[0m")
else
    serv_3="SENSOR FÍSICO SEM SERVIÇO               " >> /home/pi/Analista.log
fi
serv_4=$(status_4=$(systemctl status superService.service | grep "Active:"); [[ "$status_4" == *"active (running)"* ]] && dt=$(echo "$status_4" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. SUPER SERVICE:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SUPER SERVICE PARADO            \033[0m")
[ "$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)" -gt 8 ] && \
serv_5=$(status_5=$(systemctl status saturno3.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SATURNO 3  :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SATURNO 3 PARADO                \033[0m") || \
serv_5=$(status_5=$(systemctl status sltSlave.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SLT        :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SLT PARADO                      \033[0m")
serv_6=$(status_6=$(systemctl status forseti.service | grep "Active:"); [[ "$status_6" == *"active (running)"* ]] && dt=$(echo "$status_6" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO FORSETI    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO FORSETI PARADO                  \033[0m")
serv_7=$(status_7=$(systemctl status vpar.service | grep "Active:"); [[ "$status_7" == *"active (running)"* ]] && dt=$(echo "$status_7" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VPAR       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VPAR PARADO                     \033[0m")
serv_8=$(status_8=$(systemctl status Ds_sftp.service | grep "Active:"); [[ "$status_8" == *"active (running)"* ]] && dt=$(echo "$status_8" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO DS_SFTP    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO DS_SFTP PARADO                  \033[0m")
serv_9=$(status_9=$(systemctl status validaAbastece.service | grep "Active:"); [[ "$status_9" == *"active (running)"* ]] && dt=$(echo "$status_9" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VALIDA     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VALIDA PARADO                   \033[0m")
serv_10=$(status_10=$(systemctl status zabbix-agent2.service | grep "Active:"); [[ "$status_10" == *"active (running)"* ]] && dt=$(echo "$status_10" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ZABBIX     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ZABBIX PARADO                   \033[0m")
serv_11=$(status_11=$(systemctl status integrador.service | grep "Active:"); [[ "$status_11" == *"active (running)"* ]] && dt=$(echo "$status_11" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO INTEGRADOR :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO INTEGRADOR PARADO               \033[0m")
serv_12=$(status_12=$(systemctl status autorizador.service | grep "Active:"); [[ "$status_12" == *"active (running)"* ]] && dt=$(echo "$status_12" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO AUTORIZADOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO AUTORIZADOR PARADO              \033[0m")
serv_13=$(status_13=$(systemctl status abasteceCancela.service | grep "Active:"); [[ "$status_13" == *"active (running)"* ]] && dt=$(echo "$status_13" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. ABAST CANCELA:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABAST CANCELA PARADO            \033[0m")
serv_14=$(status_14=$(systemctl status operationalIndicator.service | grep "Active:"); [[ "$status_14" == *"active (running)"* ]] && dt=$(echo "$status_14" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO O INDICATOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO O INDICATOR PARADO            \033[0m")
serv_15=$(status_15=$(systemctl status scanAbastece.service | grep "Active:"); [[ "$status_15" == *"active (running)"* ]] && dt=$(echo "$status_15" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SCAN       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SCAN                       \033[0m")

GAUGE 70
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "$nuc_trocada" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS SERVIÇOS ----------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$telnet_ativo" >> /home/pi/Analista.log
echo -e "$data_antiga" >> /home/pi/Analista.log
echo -e "$hora_rtc1" >> /home/pi/Analista.log
echo -e "$serv_1        $serv_6        $serv_11" >> /home/pi/Analista.log
echo -e "$serv_2        $serv_7        $serv_12" >> /home/pi/Analista.log
echo -e "$serv_3        $serv_8        $serv_13" >> /home/pi/Analista.log
echo -e "$serv_4        $serv_9        $serv_14" >> /home/pi/Analista.log
echo -e "$serv_5        $serv_10        $serv_15" >> /home/pi/Analista.log
echo -e "\033[1;31mOS SERVIÇOS QUE ESTÃO COMENTADOS NO AUTOSTART SÃO:\033[0m" >> /home/pi/Analista.log
echo -e "$coment" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS POSTO -----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "                       \033[0;35mLADO 1                                                      LADO 2\033[0m" >> /home/pi/Analista.log
echo -e "SENSOR TIPO        : $sen_00  $sen_4 \t\t         $sen_8" >> /home/pi/Analista.log
echo -e "$sen_0 $sen_1 $sen_2 $sen_3 \t\t $sen_5 $sen_6 $sen_7" >> /home/pi/Analista.log
echo -e "ANTENA SERVIÇO     : $serv_ant" >> /home/pi/Analista.log
echo -e "ANTENA LIBERAÇÕES  : $s_ant0    & = $s_ant1    ! = $s_ant2 \t\t\t\t $s_ant3    & = $s_ant4    ! = $s_ant5" >> /home/pi/Analista.log
echo -e "ANTENA LEITURA     : $ant_00 $ant_01 $ant_02 \t $ant_03 $ant_04 $ant_05" >> /home/pi/Analista.log
echo -e "CÂMERA OCR         : $cam_00  $cam_02  $cam_04                           $cam_01  $cam_03 $cam_05" >> /home/pi/Analista.log
echo -e "AUTORIZAÇÕES       : $aut0                         $aut1" >> /home/pi/Analista.log
echo -e "CONCENTRADOR       : $con_0    $con_1   $con_2" >> /home/pi/Analista.log
echo -e "BOTÃO CANCELAMENTO : $bot0 \t\t\t $bot1"  >> /home/pi/Analista.log
echo -e "IMPRESSÕES          : $impr_01 \t\t\t     $impr_02" >> /home/pi/Analista.log
echo -e "$trn_repres" >> /home/pi/Analista.log
echo -e "\033[0;33m--------------------------------------------------- $datap ------------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_carrefour() {
GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS POSTO - CARREFOUR HOJE" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 70 0

}
GAUGE 0
# Servços que estão comentados
coment=$(grep -vE "logSync|coleta|eva|Start|bin" /usr/bin/autoStartAbastece.sh | grep "#")

# Servços
serv_1=$(status_1=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_1" == *"active (running)"* ]] && dt=$(echo "$status_1" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L1:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 1 PARADO          \033[0m")
serv_2=$(status_2=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_2" == *"active (running)"* ]] && dt=$(echo "$status_2" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L2:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 2 PARADO          \033[0m")
sensor_status=$(grep -iac "presveic" /usr/bin/autoStartAbastece.sh)
if [ "$sensor_status" -gt 0 ]; then
    serv_3=$(status_3=$(systemctl status presveic1.service | grep "Active:"); [[ "$status_3" == *"active (running)"* ]] && dt=$(echo "$status_3" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO PRESVEIC   :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO PRESVEIC PARADO                 \033[0m")
else
    serv_3="SENSOR FÍSICO SEM SERVIÇO               " >> /home/pi/Analista.log
fi
serv_4=$(status_4=$(systemctl status superService.service | grep "Active:"); [[ "$status_4" == *"active (running)"* ]] && dt=$(echo "$status_4" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. SUPER SERVICE:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SUPER SERVICE PARADO            \033[0m")
[ "$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)" -gt 8 ] && \
serv_5=$(status_5=$(systemctl status saturno3.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SATURNO 3  :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SATURNO 3 PARADO                \033[0m") || \
serv_5=$(status_5=$(systemctl status sltSlave.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SLT        :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SLT PARADO                      \033[0m")
serv_6=$(status_6=$(systemctl status forseti.service | grep "Active:"); [[ "$status_6" == *"active (running)"* ]] && dt=$(echo "$status_6" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO FORSETI    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO FORSETI PARADO                  \033[0m")
serv_7=$(status_7=$(systemctl status vpar.service | grep "Active:"); [[ "$status_7" == *"active (running)"* ]] && dt=$(echo "$status_7" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VPAR       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VPAR PARADO                     \033[0m")
serv_8=$(status_8=$(systemctl status Ds_sftp.service | grep "Active:"); [[ "$status_8" == *"active (running)"* ]] && dt=$(echo "$status_8" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO DS_SFTP    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO DS_SFTP PARADO                  \033[0m")
serv_9=$(status_9=$(systemctl status validaAbastece.service | grep "Active:"); [[ "$status_9" == *"active (running)"* ]] && dt=$(echo "$status_9" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VALIDA     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VALIDA PARADO                   \033[0m")
serv_10=$(status_10=$(systemctl status zabbix-agent2.service | grep "Active:"); [[ "$status_10" == *"active (running)"* ]] && dt=$(echo "$status_10" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ZABBIX     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ZABBIX PARADO                   \033[0m")
serv_11=$(status_11=$(systemctl status integrador.service | grep "Active:"); [[ "$status_11" == *"active (running)"* ]] && dt=$(echo "$status_11" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO INTEGRADOR :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO INTEGRADOR PARADO               \033[0m")
serv_12=$(status_12=$(systemctl status autorizador.service | grep "Active:"); [[ "$status_12" == *"active (running)"* ]] && dt=$(echo "$status_12" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO AUTORIZADOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO AUTORIZADOR PARADO              \033[0m")
serv_13=$(status_13=$(systemctl status abasteceCancela.service | grep "Active:"); [[ "$status_13" == *"active (running)"* ]] && dt=$(echo "$status_13" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. ABAST CANCELA:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABAST CANCELA PARADO            \033[0m")
serv_14=$(status_14=$(systemctl status operationalIndicator.service | grep "Active:"); [[ "$status_14" == *"active (running)"* ]] && dt=$(echo "$status_14" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO O INDICATOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO O INDICATOR PARADO            \033[0m")
serv_15=$(status_15=$(systemctl status scanAbastece.service | grep "Active:"); [[ "$status_15" == *"active (running)"* ]] && dt=$(echo "$status_15" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SCAN       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SCAN                       \033[0m")
GAUGE 10
# Transação represada
trn_repres=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO, DS_NSU, DS_TAG, DS_PLACA, NR_STATUS from transacao WHERE NR_STATUS = '0'' | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTRANSAÇÃO REPRESADA : "$1 " FAVOR VALIDAR\033[0m"}}')

hora_rtc1=$(timedatectl | grep -ia "RTC time" | grep $(date +%Y-*) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR A HORA RTC\033[0m"} else {print "\033[0;32mHORA RTC OK       \033[0m"}}')
data_antiga=$(grep -ia "2019-..-.." /var/abastece/logs/lado*/abastece.log.* | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTROCA DA BATERIA DA BIOS CMOS\033[0m"}}')
# A Nuc foi trocada?
dias=$(ls /var/abastece/logs/lado1/abastece.log* 2>/dev/null | wc -l)
if [ "$dias" -le 30 ]; then
	nuc_trocada="O EQUIPAMENTO FOI TROCADO/INSTALADO HÁ $dias DIAS!!"
else
	nuc_trocada=""
fi
GAUGE 20
#VALIDAR INTEGRAÇÃO
integra_0=$(grep -A 9 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+": [0-9]+' | wc -l | awk '{print "\033[0;32mESTÃO CONFIGURADAS "$1" PISTAS NO CHECKOUT\033[0m"}')
integra_1=$(grep -A 6 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+":' | grep -Eo '[0-9]+' | paste -sd ' ' | awk '{print "\033[0;32mA ANTENA CONFIGURADA É(SÃO) A(S): "$1"\033[0m"}')
integra_2=$(grep -A 6 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+": [0-9]' | awk '{print $2}' | grep -Eo '[0-9]+' | paste -sd ' ' | awk '{print "TERMINAIS UTILIZADOS: "$1,$2,$3,$4,$5,$6}')
integra_3=$(ls -lha --time-style=+%d/%m/%Y /var/abastece/evp/* | grep $(date +%Y%m) | awk '{print $6,$7}')
integra_4=$(grep -ia "I 7 *" /var/integrador/logs/pdvFull.log | awk '{print $5}'| sort | uniq | paste -sd ' ' | awk '{print "\033[0;32mEFETUADO LEITURA NAS ANTENAS\033[0m "$1,$2,$3,$4,$5,$6,$7,$8}')
integra_5=$(grep -ia "Retorno positivo " /var/integrador/logs/*.log | grep ".....9[2-9]....." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÃO PELO PDV FULL \033[0m"} else {print "\033[0;32m"$1,"TRANSAÇÃO(ÕES) NO PDV FULL\033[0m"}}')
integra_6=$(grep -ia 'nsuSemParar' /var/integrador/logs/*.log | wc -l | awk '{if ($1 == 0) {print"\033[1;31mNÃO TIVEMOS TRANSAÇÕES NO PDV HOJE\033[0m"} else {print "\033[0;32mHOJE TIVEMOS "$1,"ABASTECIMENTOS NO PDV \033[0m"}}')
integra_10=$(grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | wc -l | awk '{if ($1 == 0) {print"\033[1;31mCREDENCIADO SEM CANCELA DE SAÍDA\033[0m"} else {print""}}')
integra_11=$(grep -ia "REQUEST" /var/integrador/logs/*.log | wc -l | awk '{if ($1 == 0) {print"\033[1;31mNÃO TIVEMOS ENTREGA DE REQUISIÇÃO HOJE\033[0m"} else {print"\033[0;32mTIVEMOS ENTREGA DE REQUISIÇÃO HOJE\033[0m"}}')
integra_12=$(grep -ia "REQUEST" /var/integrador/logs/*.log | head -n1 | cut -c12-19 | awk '{print "INICIO : "$1}')
integra_13=$(grep -ia "REQUEST" /var/integrador/logs/*.log | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMA : "$1}')

int_0=$(grep -ia "url" /etc/abastece/integracao/retrofit-integracao.json | head -n1 | cut -d'"' -f4)
ip_gateway=$(echo 'SemParar' | sudo -S grep 'route' /etc/NetworkManager/system-connections/* | grep -v "save" | head -n1 | awk -F ',' '{print $2}')

GAUGE 25
integra_pdv=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log | wc -l)
if [ "$integra_pdv" -gt 0 ]; then
    integra_7=$(grep -ia 'nsuSemParar' /var/integrador/logs/*.log | cut -c1-19 | tr ';' ' ' | tail -n1 | awk '{print "\033[0;32mA ÚLTIMA TRANSAÇÃO OCORREU ÀS "$2,"DE HOJE \033[0m"}')
    integra_8=$(grep -ia 'nsuSemParar' /var/integrador/logs/*.log | tail -n1 | grep -oP '(?<=<a:identificacaoTerminal>)[0-9]+(?=</a:identificacaoTerminal>)' | awk '{print "\033[0;32mNO TERMINAL : "$1 "\033[0m"}')
else
    integra_7=$(grep -ia 'nsuSemParar' /var/integrador/logs/*.log.$(date +%Y-*) | tail -n1 | cut -c 34-43,55-63 | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA TRANSAÇÃO OCORREU: "$1,$2 "\033[0m"}')
    integra_8=$(grep -ia 'nsuSemParar' /var/integrador/logs/*.$(date +%Y-*) | tail -n1 | grep -oP '(?<=<a:identificacaoTerminal>)[0-9]+(?=</a:identificacaoTerminal>)' | awk '{print "\033[1;31mNO TERMINAL : "$1 "\033[0m"}')
fi

pdv_cancela=$(grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | wc -l)
if [ "$pdv_cancela" -gt 0 ]; then
    cancela_1=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mA CANCELA NÃO FOI ACIONADA\033[0m"} else {print "\033[0;32mA CANCELA FOI ACIONADA    \033[0m"}}')
    cancela_2=$(grep -ia "I 7 *" /var/integrador/logs/pdvFull.log | grep -v "I 7 [1-2]" | awk '{print $5}'| sort | uniq | paste -sd ' ' | awk '{print "REALIZADO LEITURA NA(S) ANTENA(S): "$1,$2,$3,$4,$5,$6}')
    cancela_3=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
    cancela_4=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log | cut -c12-19 | head -n1 | awk '{print "ÚLTIMA: "$1}')
else
    cancela_1=""
    cancela_2=""
    cancela_3=""
    cancela_4=""
fi

GAUGE 30
#INTEGRAÇÃO
  ping -c 1 -q $int_0  > /dev/null
      if [[ $? -eq 0 ]]; then
          int="A INTEGRAÇÃO $int_0 \033[0;32m ESTÁ PINGANDO\033[0m"
  else
          int="A INTEGRAÇÃO $int_0 \033[1;31m NÃO ESTÁ PINGANDO\033[0m"
  fi

#Gateway
  ping -c 1 -q $ip_gateway  > /dev/null
      if [[ $? -eq 0 ]]; then
          ip_gat="O GATEWAY $ip_gateway \033[0;32m ESTÁ PINGANDO\033[0m"
  else
          ip_gat="O GATEWAY $ip_gateway \033[1;31m NÃO ESTÁ PINGANDO\033[0m"
  fi

GAUGE 35
# CONEXÃO TELNET COM A INTEGRAÇÃO
if nc -zv $int_0 1212 2>&1 | grep -q "open"; then
    int_teln="\033[0;32mESTÁ CONECTADO NO TELNET 1212    \033[0m"
else
    int_teln="\033[1;31mNÃO ESTÁ CONECTADO NO TELNET 1212\033[0m"
fi

# Versão do serviço integrador
int_serv=$(echo 'SemParar' | sudo -S sudo dpkg -l | grep "integrador" | awk '{print "VERSÃO INTEGRADOR : "$3}')

# Status Posto
se0=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL1 - SENSOR TRAVADO                              \033[0m"} else {print ""}}')
se1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"DESOBSTRUÇÕES"}}')
se2=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | head -n1 | cut -c12-19 | awk '{print "INICIO: "$1}')
se3=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMO: "$1}')
se4=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL2 - SENSOR TRAVADO\033[0m"} else {print ""}}')
se5=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"DESOBSTRUÇÕES"}}')
se6=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | head -n1 | cut -c12-19 | awk '{print "INICIO: "$1}')
se7=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMO: "$1}')
GAUGE 40
# Verifica se o serviço é SLT
count=$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)
if [ "$count" -le 8 ]; then
	ant_00=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM LOG DE ANTENA NOS DOIS LADOS DA SLT\033[0m"} else {print""}}')
	#Consulta lado 1
	if [ $(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | wc -l) -eq 0 ]; then
		ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [13579] | head -n1 | awk '{print "INICIO : "$2}')
		ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [13579] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	else
		ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | head -n1 | awk '{print "INICIO : "$2}')
	ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [13579] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	fi
GAUGE 50
	#Consulta lado 2
	if [ $(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | wc -l) -eq 0 ]; then
		ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [2468] | head -n1 | awk '{print "INICIO : "$2}')
		ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/LOG_$(date +%Y%m%d_*.txt) | grep -ia [2468] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
	else
		ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | head -n1 | awk '{print "INICIO : "$2}')
		ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia [2468] | tail -n1 | awk '{print "ÚLTIMA : "$2}')
fi
else
	# Verifica se há logs de antena no SATURNO3
	ant_00=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM LOG DE ANTENA NOS DOIS LADOS SATURNO3\033[0m"} else {print""}}')    
	ant_01=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [13579]" | head -n1 | cut -c12-20 | awk '{print "INICIO : "$1}')
	ant_02=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [13579]" | tail -n1 | cut -c12-20 | awk '{print "ÚLTIMA : "$1,"        "}')
	ant_03=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [2468]" | head -n1 | cut -c12-20 | awk '{print "INICIO : "$1}')
	ant_04=$(grep -ia "290 07*" /var/abastece/SLT/log/current.txt | grep -ia "I 7 [2468]" | tail -n1 | cut -c12-20 | awk '{print "ÚLTIMA : "$1}')
fi
GAUGE 60
eva0=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM ALTERAÇÃO NO EVA NA ÚLTIMA HORA                \033[0m"} else {print ""}}')
eva1=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM ALTERAÇÃO NO EVA NA ÚLTIMA HORA\033[0m"} else {print ""}}')
eva2=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | tail -n1 | grep -oP "$(date +%Y%m%d\ %H....)" | awk '{print $1,$2,"                                  "}')
eva3=$(grep -ia "$(date +%Y%m%d\ %H)" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep -vE "(0xxxx|CANCELA)" | tail -n1 | grep -oP "$(date +%Y%m%d\ %H....)" | awk '{print $1,$2}')

sinc_00=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM SINCRONISMO                            \033[0m"} else {print "\033[0;32m"$1" TAG LIDO\033[0m"}}')
sinc_01=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
sinc_02=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado1/abastece.log | cut -c12-19 | tail -n1 | awk '{print "ÚLTIMO: "$1}')
sinc_03=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM SINCRONISMO\033[0m"} else {print "\033[0;32m"$1" TAG LIDO\033[0m"}}')
sinc_04=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
sinc_05=$(grep -ia "Tag do cliente lida" /var/abastece/logs/lado2/abastece.log | cut -c12-19 | tail -n1 | awk '{print "ÚLTIMO: "$1}')

cam_00=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -v "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR CÂMERA            \033[0m"} else {print $1,"PLACA(S) CAPTURADA(S)  "}}')
cam_0a=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | grep -ia "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "                              "} else {print "\033[1;31m"$1,"PLACA(S) NÃO CAPTURADA(S)  \033[0m"}}')
cam_01=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -v "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR CÂMERA\033[0m"} else {print $1,"PLACA(S) CAPTURADA(S)"}}')
cam_0b=$(grep -B 3 "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | grep -ia "AAA1111" | grep -ia "09 07*" | wc -l | awk '{if ($1 == 0) {print "                              "} else {print "\033[1;31m"$1,"PLACA(S) NÃO CAPTURADA(S)   \033[0m"}}')
cam_02=$(grep -ia '_placa*' /var/abastece/forseti/config.json | wc -l | awk '{if ($1 == 2) {print "LIBERA SEM CAPTURA DE PLACA"} else {print "LIBERA SOMENTE COM PLACA"}}')
cam_03=$(grep -iac 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mLICENÇA CLONADA\033[0m"}}')
cam_04=$(grep -iac "$(date '+%Y-%m-%d %H:%M')" /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print "\033[1;31mVPAR TRAVADO\033[0m"} else {print "            "}}')
GAUGE 70
aut0=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log| wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA                     \033[0m"} else {print "\033[0;32m"$1,"AUTORIZAÇÕES NESTA DATA\033[0m                              "}}')
aut1=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print "\033[0;32m"$1,"AUTORIZAÇÕES NESTA DATA\033[0m"}}')

bot0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "BOTÃO DE CANCELAMENTO NÃO UTILIZADO              "} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)                \033[0m"}}')
bot1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "BOTÃO DE CANCELAMENTO NÃO UTILIZADO"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)\033[0m"}}')

con0=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mIDENTIFICADO",$1,"FALHA(S)\033[0m"}}')
con1=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log | wc -l | awk '{if ($1 == 0) {print "NÃO IDENTIFICADO FALHA(S) NO CONCENTRADOR"} else {print ""}}')
con2=$(grep -iaE "(está Falha|é: 0)" /var/abastece/logs/lado*/abastece.log | head -n1 | cut -c 39-57 | awk '{print "\033[1;31m --> PRIMEIRA FALHA: "$1,$2"\033[0m"}')
con3=$(grep -iaE "(está Falha|é: 0)" /var/abastece/logs/lado*/abastece.log | tail -n1 | cut -c 39-57 | awk '{print "\033[1;31mÚLTIMA FALHA: "$1,$2"\033[0m"}')
con4=$(grep -iao "ERRO ..." /var/SuperService/SuperService.log | head -n1)

# Consulta Monitor
mon_1=$(cat /sys/class/drm/card0/card0-HDMI-A-1/status)
mon_2=$(grep -ia "connected" /sys/class/drm/card0/card0-HDMI-A-[2-5]/status | grep -v "dis" | wc -l | awk '{if ($1 == 0) {print "disconnected"} else {print "connected"}}')

# Consulta impressão
impr_01=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')
impr_02=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')
valor_na_tela1=$(grep -ia '"autorizado": true,' /etc/abastece/lado1/workflow.json | wc -l | awk '{if ($1 == 0) {print "\033[1;33mNÃO MOSTRA O FLUXO CORRENTE\033[0m"} else {print "\033[1;32mMOSTRA O FLUXO CORRENTE    \033[0m"}}')
valor_na_tela2=$(grep -ia '"autorizado": true,' /etc/abastece/lado2/workflow.json | wc -l | awk '{if ($1 == 0) {print "\033[1;33mNÃO MOSTRA O FLUXO CORRENTE\033[0m"} else {print "\033[1;32mMOSTRA O FLUXO CORRENTE    \033[0m"}}')

GAUGE 80
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 85
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
GAUGE 90
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$rein0 $rein1         $rein2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "$nuc_trocada" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS SERVIÇOS ----------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data_antiga" >> /home/pi/Analista.log
echo -e "$hora_rtc1" >> /home/pi/Analista.log
echo -e "$serv_1        $serv_6        $serv_11" >> /home/pi/Analista.log
echo -e "$serv_2        $serv_7        $serv_12" >> /home/pi/Analista.log
echo -e "$serv_3        $serv_8        $serv_13" >> /home/pi/Analista.log
echo -e "$serv_4        $serv_9        $serv_14" >> /home/pi/Analista.log
echo -e "$serv_5        $serv_10        $serv_15" >> /home/pi/Analista.log
echo -e "\033[1;31mOS SERVIÇOS QUE ESTÃO COMENTADOS NO AUTOSTART SÃO:\033[0m" >> /home/pi/Analista.log
echo -e "$coment" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS POSTO -----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "                       \033[0;35mLADO 1                                                      LADO 2\033[0m" >> /home/pi/Analista.log
echo -e "SENSOR              : $se0$se1  $se2  $se3    $se4$se5  $se6  $se7" >> /home/pi/Analista.log
echo -e "EVA                 : $eva0$eva2      $eva1$eva3" >> /home/pi/Analista.log
echo -e "ANTENA EQUIP.       : $ant_00$ant_01  $ant_02           $ant_03  $ant_04" >> /home/pi/Analista.log
echo -e "SINCRONISMO         : $sinc_00   $sinc_01   $sinc_02        $sinc_03   $sinc_04   $sinc_05" >> /home/pi/Analista.log
echo -e "CÂMERA SERVIÇO      : $cam_02    $cam_03    $cam_04" >> /home/pi/Analista.log
echo -e "CÂMERA EQUIP.       : $cam_00 $cam_0a $cam_01 $cam_0b" >> /home/pi/Analista.log
echo -e "AUTORIZAÇÃO         : $aut0 $aut1" >> /home/pi/Analista.log
echo -e "CANCELAMENTO BOTAO  : $bot0         $bot1" >> /home/pi/Analista.log
echo -e "CONCENTRADOR        : $con0$con1   $con2   $con3   $con4" >> /home/pi/Analista.log
echo -e "FLUXO NA TELA       : $valor_na_tela1 \t\t               $valor_na_tela2" >> /home/pi/Analista.log
echo -e "IMPRESSÕES          : $impr_01 \t\t\t       $impr_02" >> /home/pi/Analista.log
echo -e "MONITOR             : $mon_1 \t\t\t\t\t       $mon_2" >> /home/pi/Analista.log
echo -e "$trn_repres" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS INTEGRAÇÃO ------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$int \t $int_teln   $ip_gat" >> /home/pi/Analista.log
echo -e "$int_serv \t\t\t $integra_11 \t\t $integra_12 \t $integra_13" >> /home/pi/Analista.log
echo -e "$integra_0 \t $integra_2 \t $integra_1" >> /home/pi/Analista.log
echo -e "$integra_6 \t         $integra_5" >> /home/pi/Analista.log
echo -e "$cancela_1 \t\t\t $cancela_2 \t $cancela_3 \t $cancela_4 \t $integra_10" >> /home/pi/Analista.log
grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | while read ip; do
    if ping -c 1 $ip > /dev/null 2>&1; then
        echo -e "\"$ip\"" >> /home/pi/Analista.log
    else
        echo -e "\033[1;31m\"$ip\"\033[0m" >> /home/pi/Analista.log
    fi
done
echo -e "\033[0;33m--------------------------------------------------- $datav -----------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_carrefour_outra_data() {
echo "Digite o ano no formato (AAAA):"
read ano
echo "Digite o mês no formato (MM):"
read mes
echo "Digite o dia no formato (DD):"
read dia

GAUGE(){
echo $1 | dialog --title "CONSULTA STATUS CARREFOUR - OUTRA DATA" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 70 0

}
GAUGE 0
datah="$ano$mes$dia"
datap="EFETUADO CONSULTA NO DIA: ${dia}/${mes}/${ano}"

hora_rtc1=$(timedatectl | grep -ia "RTC time" | grep $(date +%Y-*) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVALIDAR A HORA RTC\033[0m"} else {print "\033[0;32mHORA RTC OK       \033[0m"}}')
data_antiga=$(grep -ia "2019-..-.." /var/abastece/logs/lado*/abastece.log.* | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTROCA DA BATERIA DA BIOS CMOS\033[0m"}}')
# Abastecimentos por lado
aald1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l)
aald2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l)
GAUGE 5
# Abastecimentos hoje
abast10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:$ld1" | tail -n1)
abast11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld1 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
abast13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep 202[4-9] | grep -E '[0-9]{10}' | awk 'BEGIN {FS= "|"} {print $6,$1,$2,$3,$4,$5,$6}' | cut -c6,13-32,40- | awk '{print "\033[1;32mABASTECEU NO\033[0m LADO:"$1,$2,$3,"PLACA:"$4,"BOMBA:"$5,"BICO:"$6,"VALOR:"$7,"NSU:"$8}'| grep ${ano}-${mes}-${dia} | sort | grep -ia "LADO:"$ld2 | tail -n1)
abast14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep ${ano}-${mes}-${dia} | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | sort | grep -ia ^$ld2 | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;32m"$1,"VEZ(ES)\033[0m"}}')
abast15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$1,$6}'| grep ${ano}-${mes}-${dia} | sort | grep -ia $ld1 | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÔES NO DIA PESQUISADO\033[0m"} else {print ""}')
GAUGE 10
# Abastecimentos bico
abast16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld1" | awk '{print $2}')
abast17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | awk 'BEGIN {FS= "|"} {print$6,$4,$1}' | cut -c6,13- | grep ${ano}-${mes}-${dia} | sort | grep -iaE "^$ld2" | awk '{print $2}')

ant_00=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNENHUM TAG LIDO                                        \033[0m"} else {print $1,"VEÍCULO(S)   "}}')
ant_01=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | head -n1 | cut -c61-68 | awk '{print "INICIO :"$1}')
ant_02=$(grep -ia "I 7 [13579]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | tail -n1 | cut -c61-68 | awk '{print "ÚLTIMO :"$1}')
ant_03=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | awk '{print $8}' | sort | uniq | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNENHUM TAG LIDO\033[0m"} else {print $1,"VEÍCULO(S)   "}}')
ant_04=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | head -n1 | cut -c61-68 | awk '{print "INICIO :"$1}')
ant_05=$(grep -ia "I 7 [2468]" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | tail -n1 | cut -c61-68 | awk '{print "ÚLTIMO :"$1}')
GAUGE 20
s_ant0=$(grep -ia "BBB222" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "SEM FALHA(S)  "} else {print "\033[0;33m"$1,"SEM A ANTENA\033[0m"}}')
s_ant1=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant2=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant3=$(grep -ia "BBB222" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "SEM FALHA(S)  "} else {print "\033[0;33m"$1,"SEM A ANTENA\033[0m"}}')
s_ant4=$(grep -ia "eva;01 07........ ....... &" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')
s_ant5=$(grep -ia "eva;01 07........ ....... !" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "N"} else {print "\033[1;31m"$1,"\033[0m"}}')

# Transação represada
trn_repres=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO, DS_NSU, DS_TAG, DS_PLACA, NR_STATUS from transacao WHERE NR_STATUS = '0'' | wc -l | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mTRANSAÇÃO REPRESADA : "$1 " FAVOR VALIDAR\033[0m"}}')

# Servços que estão comentados
coment=$(grep -vE "logSync|coleta|eva|Start|bin" /usr/bin/autoStartAbastece.sh | grep "#")
GAUGE 25
#VALIDAR INTEGRAÇÃO
integra_0=$(grep -A 9 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+": [0-9]+' | wc -l | awk '{print "\033[0;32mESTÃO CONFIGURADAS "$1" PISTAS NO CHECKOUT\033[0m"}')
integra_1=$(grep -A 6 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+":' | grep -Eo '[0-9]+' | paste -sd ' ' | awk '{print "\033[0;32mA ANTENA CONFIGURADA É(SÃO) A(S): "$1"\033[0m"}')
integra_2=$(grep -A 6 '"lane": ' /etc/abastece/integracao/retrofit-integracao.json | grep -Eo '"[0-9]+": [0-9]' | awk '{print $2}' | grep -Eo '[0-9]+' | paste -sd ' ' | awk '{print "TERMINAIS UTILIZADOS: "$1,$2,$3,$4,$5,$6}')
integra_3=$(ls -lha --time-style=+%d/%m/%Y /var/abastece/evp/* | grep $(date +%Y%m) | awk '{print $6,$7}')
integra_4=$(grep -ia "I 7 *" /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | awk '{print $5}'| sort | uniq | paste -sd ' ' | awk '{print "\033[0;32mEFETUADO LEITURA NAS ANTENAS\033[0m "$1,$2,$3,$4,$5,$6,$7,$8}')
integra_5=$(grep -ia "Retorno positivo " /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | grep ".....9[2-9]....." | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSEM TRANSAÇÃO PELO PDV FULL \033[0m"} else {print "\033[0;32m"$1,"TRANSAÇÃO(ÕES) NO PDV FULL\033[0m"}}')
integra_6=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print"\033[1;31mNÃO TIVEMOS TRANSAÇÕES NO PDV HOJE\033[0m"} else {print "\033[0;32mHOJE TIVEMOS "$1,"ABASTECIMENTOS NO PDV \033[0m"}}')
integra_10=$(grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | wc -l | awk '{if ($1 == 0) {print"\033[1;31mCREDENCIADO SEM CANCELA DE SAÍDA\033[0m"} else {print""}}')
integra_11=$(grep -ia "REQUEST" /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print"\033[1;31mNÃO TIVEMOS ENTREGA DE REQUISIÇÃO HOJE\033[0m"} else {print"\033[0;32mTIVEMOS ENTREGA DE REQUISIÇÃO HOJE\033[0m"}}')
integra_12=$(grep -ia "REQUEST" /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | head -n1 | cut -c12-19 | awk '{print "INICIO : "$1}')
integra_13=$(grep -ia "REQUEST" /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | tail -n1 | cut -c12-19 | awk '{print "ÚLTIMA : "$1}')

int_0=$(grep -ia "url" /etc/abastece/integracao/retrofit-integracao.json | head -n1 | cut -d'"' -f4)
ip_gateway=$(echo 'SemParar' | sudo -S grep 'route' /etc/NetworkManager/system-connections/* | awk -F ',' '{print $2}')

GAUGE 30
integra_pdv=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | wc -l)
if [ "$integra_pdv" -gt 0 ]; then
    integra_7=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | cut -c1-19 | tr ';' ' ' | tail -n1 | awk '{print "\033[0;32mA ÚLTIMA TRANSAÇÃO OCORREU ÀS "$2,"DE HOJE \033[0m"}')
    integra_8=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | tail -n1 | grep -oP '(?<=<a:identificacaoTerminal>)[0-9]+(?=</a:identificacaoTerminal>)' | awk '{print "\033[0;32mNO TERMINAL : "$1 "\033[0m"}')
else
    integra_7=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.$(date +%Y-*) | tail -n1 | cut -c 34-43,55-63 | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA TRANSAÇÃO OCORREU: "$1,$2 "\033[0m"}')
    integra_8=$(grep -ia 'nsuSemParar' /var/integrador/logs/pdvFull.log.$(date +%Y-*) | tail -n1 | grep -oP '(?<=<a:identificacaoTerminal>)[0-9]+(?=</a:identificacaoTerminal>)' | awk '{print "\033[1;31mNO TERMINAL : "$1 "\033[0m"}')
fi

pdv_cancela=$(grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | wc -l)
if [ "$pdv_cancela" -gt 0 ]; then
    cancela_1=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mA CANCELA NÃO FOI ACIONADA\033[0m"} else {print "\033[0;32mA CANCELA FOI ACIONADA    \033[0m"}}')
    cancela_2=$(grep -ia "I 7 *" /var/integrador/logs/pdvFull.log.${ano}-${mes}-${dia} | grep -v "I 7 [1-2]" | awk '{print $5}'| sort | uniq | paste -sd ' ' | awk '{print "REALIZADO LEITURA NA(S) ANTENA(S): "$1,$2,$3,$4,$5,$6}')
    cancela_3=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log.${ano}-${mes}-${dia} | cut -c12-19 | head -n1 | awk '{print "INICIO: "$1}')
    cancela_4=$(grep -ia "abriu" /var/abastece/logs/cancela1/abastece.log.${ano}-${mes}-${dia} | cut -c12-19 | head -n1 | awk '{print "ÚLTIMA: "$1}')
else
    cancela_1=""
    cancela_2=""
    cancela_3=""
    cancela_4=""
fi

GAUGE 35
#INTEGRAÇÃO
  ping -c 1 -q $int_0  > /dev/null
      if [[ $? -eq 0 ]]; then
          int="A INTEGRAÇÃO $int_0 \033[0;32m ESTÁ PINGANDO\033[0m"
  else
          int="A INTEGRAÇÃO $int_0 \033[1;31m NÃO ESTÁ PINGANDO\033[0m"
  fi

#Gateway
  ping -c 1 -q $ip_gateway  > /dev/null
      if [[ $? -eq 0 ]]; then
          ip_gat="O GATEWAY $ip_gateway \033[0;32m ESTÁ PINGANDO\033[0m"
  else
          ip_gat="O GATEWAY $ip_gateway \033[1;31m NÃO ESTÁ PINGANDO\033[0m"
  fi

# VERSÃO DO SERVIÇO INTEGRADOR
int_serv=$(echo 'SemParar' | sudo -S sudo dpkg -l | grep "integrador" | awk '{print "VERSÃO INTEGRADOR : "$3}')

GAUGE 40
# CONEXÃO TELNET COM A INTEGRAÇÃO
if nc -zv $int_0 1212 2>&1 | grep -q "open"; then
    int_teln="\033[0;32mESTÁ CONECTADO NO TELNET 1212    \033[0m"
else
    int_teln="\033[1;31mNÃO ESTÁ CONECTADO NO TELNET 1212\033[0m"
fi
cam_l1="/var/abastece/eva/*_P0[13579]_${ano}${mes}.log"
cam_l2="/var/abastece/eva/*_P0[2468]_${ano}${mes}.log"

cam_00=$(grep -ia "09 07........ AAA1111" $cam_l1 | grep -ia "${datah}" | wc -l | awk '{if ($1 == 0) {print "OCR - OK        "} else {print "\033[1;31m"$1,"NÃO CAPTURADAS\033[0m"}}')
cam_01=$(grep -ia "09 07........ AAA1111" $cam_l2 | grep -ia "${datah}" | wc -l | awk '{if ($1 == 0) {print "OCR - OK        "} else {print "\033[1;31m"$1,"NÃO CAPTURADAS\033[0m"}}')
cam_02=$(grep -ia "09 07........ ......." $cam_l1 | grep -ia "${datah}" | grep -v "AAA1111" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO CAPTURADAS\033[0m"} else {print "\033[0;32m"$1,"CAPTURADAS \033[0m"}}')
cam_03=$(grep -ia "09 07........ ......." $cam_l2 | grep -ia "${datah}" | grep -v "AAA1111" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO CAPTURADAS\033[0m"} else {print "\033[0;32m"$1,"CAPTURADAS \033[0m"}}')
cam_04=$(grep -ia "09 07*" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;31mPLACA INDEVIDA(S)\033[0m"}}')
cam_05=$(grep -ia "09 07*" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print "                 "} else {print ""}}')
cam_06=$(grep -ia "09 07*" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -v AAA1111 | awk '{if ($3 != $4) print}' | grep -v " ....... 0" | wc -l | awk '{if ($1 == 0) {print ""} else {print $1,"\033[1;31mPLACA INDEVIDA(S)\033[0m"}}')

# Equipamentos - Concentrador
con_0=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "O CONCENTRADOR SEGUE OPERACIONAL"} else {print "\033[0;33mFOI IDENTIFICADO",$1,"FALHA(S)\033[0m"}}')
con_1=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | cut -c50-68 | head -n1 | tr ';' ' '  | awk '{print "INICIO DA FALHA: "$2}')
con_2=$(grep -iaE "(é 0|está Falha)" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | cut -c50-68 | tail -n1 | tr ';' ' '  | awk '{print "ÚLTIMA FALHA: "$2}')
bot0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[0;33mBOTÃO DE CANCELAMENTO NÃO UTILIZADO\033[0m"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)      \033[0m"}}')
bot1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | grep -o "99 07................" | cut -c15-22 | wc -l | awk '{if ($1 == 0) {print "\033[0;33mBOTÃO DE CANCELAMENTO NÃO UTILIZADO\033[0m"} else {print "\033[0;33mCANCELADO PELO BOTÃO: "$1,"VEZ(ES)\033[0m"}}')

# Servços - Sensor
sen_00=$(grep -iaE "presveic" /usr/bin/autoStartAbastece.sh | grep -vE "#presveic" | wc -l | awk '{if ($1 == 0) {print "SENSOR BANNER"} else {print "SENSOR PRESVEIC"}}')

sen_0=$(grep -ia "eva;54" /var/abastece/logs/lado*/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[0;33mSENSOR             :\033[0m"} else {print "SENSOR             :"}}')
sen_1=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL1 - FALHA                                \033[0m"} else {print "\033[0;32mL1 - OK   \033[0m"}}')
sen_2=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | head -n1 | awk 'BEGIN {FS = ";"} {print "INICIO: "$2}')
sen_3=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tail -n1 | awk 'BEGIN {FS = ";"} {print "ÚLTIMO: "$2}')
sen_4=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0[13579]_$(date +%Y%m).log | grep ${ano}${mes}${dia} | awk '{print $4}' | sort | uniq -c | awk '$1 > 3 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHA(S)\033[0m"} else {print "\033[1;31m"$1,"FALHA(S)         \033[0m"}}')
GAUGE 45
sen_5=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mL2 - FALHA\033[0m"} else {print "\033[0;32mL2 - OK   \033[0m"}}')
sen_6=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | head -n1 | awk 'BEGIN {FS = ";"} {print "INICIO: "$2}')
sen_7=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | tail -n1 | awk 'BEGIN {FS = ";"} {print "ÚLTIMO: "$2}')
sen_8=$(grep -ia "99  ....... 8" /var/abastece/eva/*_P0[2468]_$(date +%Y%m).log | grep ${ano}${mes}${dia} | awk '{print $4}' | sort | uniq -c | awk '$1 > 3 {print $2}' | wc -l | awk '{if ($1 == 0) {print "\033[0;32mNÃO TIVEMOS FALHA(S)\033[0m"} else {print "\033[1;31m"$1,"FALHA(S)         \033[0m"}}')

# Serviços - Autorizações 
aut0=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print $1,"AUTORIZAÇÕES NESTA DATA          "}}')
aut1=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS AUTORIZAÇÕES NESTA DATA\033[0m"} else {print $1,"AUTORIZAÇÕES NESTA DATA          "}}')

r_equip1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | tr ';' ' ' | awk '{print "\033[1;31mA ÚLTIMA REINICIALIZAÇÃO NO DIA "$1,"OCORREU ÀS "$2"\033[0m"}' | tail -n1)
r_equip2=$(grep -iac "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | awk '{if ($1 == 0) {print "\033[1;32mNÃO TIVEMOS REINICIALIZAÇÃO NO DIA \033[0m"} else {print "\033[1;31mE HOUVERAM",$1,"REINICIALIZAÇ(ÃO)ÕES\033[0m"}}')

# Servços que estão comentados
coment=$(grep -vE "logSync|coleta|eva|Start|bin" /usr/bin/autoStartAbastece.sh | grep "#")
GAUGE 50
# Servços - Consulta
serv_1=$(status_1=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_1" == *"active (running)"* ]] && dt=$(echo "$status_1" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L1:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 1 PARADO          \033[0m")
serv_2=$(status_2=$(systemctl status abasteceL1.service | grep "Active:"); [[ "$status_2" == *"active (running)"* ]] && dt=$(echo "$status_2" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ABASTECE L2:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABASTECE LADO 2 PARADO          \033[0m")
sensor_status=$(grep -iac "presveic" /usr/bin/autoStartAbastece.sh)
if [ "$sensor_status" -gt 0 ]; then
    serv_3=$(status_3=$(systemctl status presveic1.service | grep "Active:"); [[ "$status_3" == *"active (running)"* ]] && dt=$(echo "$status_3" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO PRESVEIC   :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO PRESVEIC PARADO                 \033[0m")
else
    serv_3="SENSOR FÍSICO SEM SERVIÇO               " >> /home/pi/Analista.log
fi
serv_4=$(status_4=$(systemctl status superService.service | grep "Active:"); [[ "$status_4" == *"active (running)"* ]] && dt=$(echo "$status_4" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. SUPER SERVICE:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SUPER SERVICE PARADO            \033[0m")
[ "$(find /var/abastece/SLT/ -mindepth 1 -maxdepth 1 -type d | wc -l)" -gt 8 ] && \
serv_5=$(status_5=$(systemctl status saturno3.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SATURNO 3  :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SATURNO 3 PARADO                \033[0m") || \
serv_5=$(status_5=$(systemctl status sltSlave.service | grep "Active:"); [[ "$status_5" == *"active (running)"* ]] && dt=$(echo "$status_5" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SLT        :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SLT PARADO                      \033[0m")
serv_6=$(status_6=$(systemctl status forseti.service | grep "Active:"); [[ "$status_6" == *"active (running)"* ]] && dt=$(echo "$status_6" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO FORSETI    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO FORSETI PARADO                  \033[0m")
serv_7=$(status_7=$(systemctl status vpar.service | grep "Active:"); [[ "$status_7" == *"active (running)"* ]] && dt=$(echo "$status_7" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VPAR       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VPAR PARADO                     \033[0m")
serv_8=$(status_8=$(systemctl status Ds_sftp.service | grep "Active:"); [[ "$status_8" == *"active (running)"* ]] && dt=$(echo "$status_8" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO DS_SFTP    :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO DS_SFTP PARADO                  \033[0m")
serv_9=$(status_9=$(systemctl status validaAbastece.service | grep "Active:"); [[ "$status_9" == *"active (running)"* ]] && dt=$(echo "$status_9" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO VALIDA     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO VALIDA PARADO                   \033[0m")
serv_10=$(status_10=$(systemctl status zabbix-agent2.service | grep "Active:"); [[ "$status_10" == *"active (running)"* ]] && dt=$(echo "$status_10" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO ZABBIX     :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ZABBIX PARADO                   \033[0m")
serv_11=$(status_11=$(systemctl status integrador.service | grep "Active:"); [[ "$status_11" == *"active (running)"* ]] && dt=$(echo "$status_11" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO INTEGRADOR :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO INTEGRADOR PARADO               \033[0m")
serv_12=$(status_12=$(systemctl status autorizador.service | grep "Active:"); [[ "$status_12" == *"active (running)"* ]] && dt=$(echo "$status_12" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO AUTORIZADOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO AUTORIZADOR PARADO              \033[0m")
serv_13=$(status_13=$(systemctl status abasteceCancela.service | grep "Active:"); [[ "$status_13" == *"active (running)"* ]] && dt=$(echo "$status_13" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERV. ABAST CANCELA:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO ABAST CANCELA PARADO            \033[0m")
serv_14=$(status_14=$(systemctl status operationalIndicator.service | grep "Active:"); [[ "$status_14" == *"active (running)"* ]] && dt=$(echo "$status_14" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO O INDICATOR:\033[0m $dt" || echo -e "\033[1;31mSERVIÇO O INDICATOR PARADO            \033[0m")
serv_15=$(status_15=$(systemctl status scanAbastece.service | grep "Active:"); [[ "$status_15" == *"active (running)"* ]] && dt=$(echo "$status_15" | sed -n 's/.*since \(.*\) -.*;/\1/p' | awk '{print $2,$3}') && echo -e "\033[1;32mSERVIÇO SCAN       :\033[0m $dt" || echo -e "\033[1;31mSERVIÇO SCAN                       \033[0m")
GAUGE 60 

# A Nuc foi trocada?
dias=$(ls /var/abastece/logs/lado1/abastece.log* 2>/dev/null | wc -l)
if [ "$dias" -le 30 ]; then
	nuc_trocada="O EQUIPAMENTO FOI TROCADO/INSTALADO HÁ $dias DIAS!!"
else
	nuc_trocada=""
fi

# Consulta impressão
impr_01=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado1/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')
impr_02=$(grep -ia "Conexão com a impressora estabelecida" /var/abastece/logs/lado2/abastece.log.${ano}-${mes}-${dia} | wc -l | awk '{if ($1 == 0) {print "\033[1;31mNÃO TIVEMOS IMPRESSÕES HOJE\033[0m"} else {print "\033[0;32m" $1 " IMPRESSÃO(ÕES) HOJE    \033[0m"}}')

GAUGE 70
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_1-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald1" -gt 0 ]; then
    echo -e "$abast10                     $abast11" >> /home/pi/Analista.log
    echo -e "$abast16" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast12" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTOS - $ld_2-------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$aald2" -gt 0 ]; then
    echo -e "$abast13                     $abast14" >> /home/pi/Analista.log
    echo -e "$abast17" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast15" >> /home/pi/Analista.log
fi
GAUGE 80
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS EQUIPAMENTOS ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
# Exibe os IPs válidos se houver algum
if [ -n "$validar_ips_VPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_VPN" >> /home/pi/Analista.log
elif [ -n "$validar_ips_NoVPN" ]; then
  echo "FAVOR VALIDAR OS HOST(S): $validar_ips_NoVPN" >> /home/pi/Analista.log
fi
echo -e "$r_equip1        $r_equip2" >> /home/pi/Analista.log
echo -e "$so_0   $hd_0   $mem_1   $temp_1     $bios_year" >> /home/pi/Analista.log
echo -e "ANTENA $ant1 \t CÂMERA $cam1 \t IMPRESSORA $imp \t $conv0$conv1" >> /home/pi/Analista.log
echo -e "ANTENA $ant2 \t CÂMERA $cam2 \t CONCENTRADOR $conc \t $conv2" >> /home/pi/Analista.log
echo -e "$nuc_trocada" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS DOS SERVIÇOS ----------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$data_antiga" >> /home/pi/Analista.log
echo -e "$hora_rtc1" >> /home/pi/Analista.log
echo -e "$serv_1        $serv_6        $serv_11" >> /home/pi/Analista.log
echo -e "$serv_2        $serv_7        $serv_12" >> /home/pi/Analista.log
echo -e "$serv_3        $serv_8        $serv_13" >> /home/pi/Analista.log
echo -e "$serv_4        $serv_9        $serv_14" >> /home/pi/Analista.log
echo -e "$serv_5        $serv_10        $serv_15" >> /home/pi/Analista.log
echo -e "\033[1;31mOS SERVIÇOS QUE ESTÃO COMENTADOS NO AUTOSTART SÃO:\033[0m" >> /home/pi/Analista.log
echo -e "$coment" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS POSTO -----------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "                       \033[0;35mLADO 1                                                      LADO 2\033[0m" >> /home/pi/Analista.log
echo -e "SENSOR TIPO        : $sen_00  $sen_4 \t\t         $sen_8" >> /home/pi/Analista.log
echo -e "$sen_0 $sen_1 $sen_2 $sen_3 \t\t $sen_5 $sen_6 $sen_7" >> /home/pi/Analista.log
echo -e "ANTENA SERVIÇO     : $serv_ant" >> /home/pi/Analista.log
echo -e "ANTENA LIBERAÇÕES  : $s_ant0    & = $s_ant1    ! = $s_ant2 \t\t\t\t $s_ant3    & = $s_ant4    ! = $s_ant5" >> /home/pi/Analista.log
echo -e "ANTENA LEITURA     : $ant_00 $ant_01 $ant_02 \t $ant_03 $ant_04 $ant_05" >> /home/pi/Analista.log
echo -e "CÂMERA OCR         : $cam_00  $cam_02  $cam_04                           $cam_01  $cam_03 $cam_05" >> /home/pi/Analista.log
echo -e "AUTORIZAÇÕES       : $aut0                         $aut1" >> /home/pi/Analista.log
echo -e "CONCENTRADOR       : $con_0    $con_1   $con_2" >> /home/pi/Analista.log
echo -e "BOTÃO CANCELAMENTO : $bot0 \t\t\t $bot1"  >> /home/pi/Analista.log
echo -e "IMPRESSÕES          : $impr_01 \t\t\t    $impr_02" >> /home/pi/Analista.log
echo -e "$trn_repres" >> /home/pi/Analista.log
echo -e "\033[0;33m---------------------------------------------------------- STATUS INTEGRAÇÃO ------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$int \t $int_teln   $ip_gat" >> /home/pi/Analista.log
echo -e "$int_serv \t\t\t $integra_11 \t\t $integra_12 \t $integra_13" >> /home/pi/Analista.log
echo -e "$integra_0 \t $integra_2 \t $integra_1" >> /home/pi/Analista.log
echo -e "$integra_6 \t         $integra_5" >> /home/pi/Analista.log
echo -e "$cancela_1 \t\t\t $cancela_2 \t $cancela_3 \t $cancela_4 \t $integra_10" >> /home/pi/Analista.log
grep -oP 'ip="\K[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' /var/abastece/SLT/sltStatus.xml | sort | grep -vE '192\.168\.212\.81|192\.168\.212\.82' | while read ip; do
    if ping -c 1 $ip > /dev/null 2>&1; then
        echo -e "\"$ip\"" >> /home/pi/Analista.log
    else
        echo -e "\033[1;31m\"$ip\"\033[0m" >> /home/pi/Analista.log
    fi
done
echo -e "\033[0;33m--------------------------------------------------- $datap -----------------------------------------------------\033[0m" >> /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_posto_ultimas_4_semanas() {
GAUGE(){
echo $1 | dialog --title "CONSULTA TRANSAÇÕES - ÚLTIMAS 4 SEMANAS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 60 0

}
GAUGE 0
#CONSULTA NOME DO CREDENCIADO
ini1=$(cat /etc/abastece/lado1/posto.json | grep "codigoConveniado" | cut -c26-30)
ini2=$(cat /var/abastece/SLT/configpista/ifadapter.ini | grep -E 'plaza_name=' | cut -c12-)

#LADO 1 E 2 
ld1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,DS_NSU from transacao' | grep -v "|-1|" | grep -v "|-10|" | grep 202[4-9] | grep -vE "(CCC1111|AAA0000)" | cut -c41 | grep -iaE "(1|3|5|7|9)" | tail -n1 | awk '{print "LADO "$1}')
ld2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,DS_NSU from transacao' | grep -v "|-1|" | grep -v "|-10|" | grep 202[4-9] | grep -vE "(CCC1111|AAA0000)" | cut -c41 | grep -iaE "(2|4|6|8)" | tail -n1 | awk '{print "LADO "$1}')
GAUGE 10
#TRANSAÇÕES
ab0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')

ab4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab8=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab9=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab10=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab11=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 20
ab12=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab13=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab14=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab15=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab16=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "8 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab17=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "8 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 30
ab18=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "9 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab19=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "9 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab20=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "10 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab21=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "10 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab22=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "11 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab23=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "11 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab24=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "12 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab25=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "12 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 40
ab26=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "13 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab27=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "13 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab28=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "14 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab29=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "14 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab30=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "15 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab31=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "15 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 50
ab32=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "16 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab33=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "16 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab34=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "17 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab35=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "17 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab36=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "18 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab37=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "18 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab38=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "19 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab39=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "19 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab40=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "20 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab41=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "20 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab42=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "21 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab43=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "21 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 60
ab44=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "22 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab45=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "22 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab46=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "23 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab47=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "23 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab48=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "24 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab49=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "24 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab50=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "25 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab51=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "25 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 70
ab52=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "26 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab53=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "26 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab54=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "27 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab55=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "27 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab56=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "28 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab57=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "28 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab58=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "29 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab59=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "29 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab60=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "29 days ago" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l  | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
ab61=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "29 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')

GAUGE 80
dia1=$(date +"%A")
dia2=$(date -d "yesterday" +"%A")
dia3=$(date -d "2 day ago" +"%A")
dia4=$(date -d "3 day ago" +"%A")
dia5=$(date -d "4 day ago" +"%A")
dia6=$(date -d "5 day ago" +"%A")
dia7=$(date -d "6 day ago" +"%A")
dia8=$(date -d "7 day ago" +"%A")
dia9=$(date -d "8 day ago" +"%A")
dia10=$(date -d "9 day ago" +"%A")
dia11=$(date -d "10 day ago" +"%A")
dia12=$(date -d "11 day ago" +"%A")
dia13=$(date -d "12 day ago" +"%A")
dia14=$(date -d "13 day ago" +"%A")
dia15=$(date -d "14 day ago" +"%A")
dia16=$(date -d "15 day ago" +"%A")
dia17=$(date -d "16 day ago" +"%A")
dia18=$(date -d "17 day ago" +"%A")
dia19=$(date -d "18 day ago" +"%A")
dia20=$(date -d "19 day ago" +"%A")
dia21=$(date -d "20 day ago" +"%A")
dia22=$(date -d "21 day ago" +"%A")
dia23=$(date -d "22 day ago" +"%A")
dia24=$(date -d "23 day ago" +"%A")
dia25=$(date -d "24 day ago" +"%A")
dia26=$(date -d "25 day ago" +"%A")
dia27=$(date -d "26 day ago" +"%A")
dia28=$(date -d "27 day ago" +"%A")
dia29=$(date -d "28 day ago" +"%A")
dia30=$(date -d "29 day ago" +"%A")
dia31=$(date -d "30 day ago" +"%A")
dia32=$(date -d "31 day ago" +"%A")

datav=$(date '+%d/%m/%Y às %H:%M:%S' | awk '{print "\033[0;32mEFETUADO CONSULTA NO DIA "$1,$2,$3,$4"\033[0m"}')
data1=$(date +"%d/%m")
data2=$(date -d "yesterday" +"%d/%m")
data3=$(date -d "2 day ago" +"%d/%m")
data4=$(date -d "3 day ago" +"%d/%m")
data5=$(date -d "4 day ago" +"%d/%m")
data6=$(date -d "5 day ago" +"%d/%m")
data7=$(date -d "6 day ago" +"%d/%m")
data8=$(date -d "7 day ago" +"%d/%m")
data9=$(date -d "8 day ago" +"%d/%m")
data10=$(date -d "9 day ago" +"%d/%m")
data11=$(date -d "10 day ago" +"%d/%m")
data12=$(date -d "11 day ago" +"%d/%m")
data13=$(date -d "12 day ago" +"%d/%m")
data14=$(date -d "13 day ago" +"%d/%m")
data15=$(date -d "14 day ago" +"%d/%m")
data16=$(date -d "15 day ago" +"%d/%m")
data17=$(date -d "16 day ago" +"%d/%m")
data18=$(date -d "17 day ago" +"%d/%m")
data19=$(date -d "18 day ago" +"%d/%m")
data20=$(date -d "19 day ago" +"%d/%m")
data21=$(date -d "20 day ago" +"%d/%m")
data22=$(date -d "21 day ago" +"%d/%m")
data23=$(date -d "22 day ago" +"%d/%m")
data24=$(date -d "23 day ago" +"%d/%m")
data25=$(date -d "24 day ago" +"%d/%m")
data26=$(date -d "25 day ago" +"%d/%m")
data27=$(date -d "26 day ago" +"%d/%m")
data28=$(date -d "27 day ago" +"%d/%m")
data29=$(date -d "28 day ago" +"%d/%m")
data30=$(date -d "29 day ago" +"%d/%m")
data31=$(date -d "30 day ago" +"%d/%m")
data32=$(date -d "31 day ago" +"%d/%m")

GAUGE 90
echo -e "---------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo "                          EFETUADO ANÁLISE DO" $ini1 "-" $ini2 >> /home/pi/Analista.log
echo -e "------------------------------------ \033[0;36mCONSULTA TRANSAÇÕES - ÚLTIMAS 4 SEMANAS\033[0m ----------------------------------------" >> /home/pi/Analista.log
echo -e "        $dia1 \t $dia2 \t $dia3 \t $dia4 \t $dia5 \t $dia6 \t $dia7" >> /home/pi/Analista.log
echo -e "        $data1 \t\t $data2 \t\t $data3 \t\t $data4 \t\t $data5 \t\t $data6 \t\t $data7" >> /home/pi/Analista.log
echo -e "$ld1 \t $ab0 \t\t $ab2 \t\t $ab4 \t\t $ab6 \t\t $ab8 \t\t $ab10 \t\t $ab12" >> /home/pi/Analista.log
echo -e "$ld2 \t $ab1 \t\t $ab3 \t\t $ab5 \t\t $ab7 \t\t $ab9 \t\t $ab11 \t\t $ab13" >> /home/pi/Analista.log
echo -e "---------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "        $dia8 \t $dia9 \t $dia10 \t $dia11 \t $dia12 \t $dia13 \t $dia14" >> /home/pi/Analista.log
echo -e "        $data8 \t\t $data9 \t\t $data10 \t\t $data11 \t\t $data12 \t\t $data13 \t\t $data14" >> /home/pi/Analista.log
echo -e "$ld1 \t $ab14 \t\t $ab16 \t\t $ab18 \t\t $ab20 \t\t $ab22 \t\t $ab24 \t\t $ab26" >> /home/pi/Analista.log
echo -e "$ld2 \t $ab15 \t\t $ab17 \t\t $ab19 \t\t $ab21 \t\t $ab23 \t\t $ab25 \t\t $ab27" >> /home/pi/Analista.log
echo -e "---------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "        $dia15 \t $dia16 \t $dia17 \t $dia18 \t $dia19 \t $dia20 \t $dia21" >> /home/pi/Analista.log
echo -e "        $data15 \t\t $data16 \t\t $data17 \t\t $data18 \t\t $data19 \t\t $data20 \t\t $data21" >> /home/pi/Analista.log
echo -e "$ld1 \t $ab28 \t\t $ab30 \t\t $ab32 \t\t $ab34 \t\t $ab36 \t\t $ab38 \t\t $ab40" >> /home/pi/Analista.log
echo -e "$ld2 \t $ab29 \t\t $ab31 \t\t $ab33 \t\t $ab35 \t\t $ab37 \t\t $ab39 \t\t $ab41" >> /home/pi/Analista.log
echo -e "---------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "        $dia22 \t $dia23 \t $dia24 \t $dia25 \t $dia26 \t $dia27 \t $dia28" >> /home/pi/Analista.log
echo -e "        $data22 \t\t $data23 \t\t $data24 \t\t $data25 \t\t $data26 \t\t $data27 \t\t $data28" >> /home/pi/Analista.log
echo -e "$ld1 \t $ab42 \t\t $ab44 \t\t $ab46 \t\t $ab48 \t\t $ab50 \t\t $ab52 \t\t $ab54" >> /home/pi/Analista.log
echo -e "$ld2 \t $ab43 \t\t $ab45 \t\t $ab47 \t\t $ab49 \t\t $ab51 \t\t $ab53 \t\t $ab55" >> /home/pi/Analista.log
echo -e "------------------------------------ $datav--------------------------------" >> /home/pi/Analista.log

sed -i 's/segunda/segunda/g; s/terça/terça  /g; s/quarta/quarta /g; s/quinta/quinta /g; s/sexta/sexta  /g; s/sábado/sabado /g; s/domingo/domingo/g' /home/pi/Analista.log
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_posto_recursos() {
GAUGE(){
echo $1 | dialog --title "CONSULTA RECURSOS COMPUTACIONAIS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
datav=$(date '+%d/%m/%Y às %H:%M:%S' | awk '{print "\033[0;32mEFETUADO CONSULTA NO DIA " $1,$2,$3,$4,"\033[0m"}')
#CONSULTA OS RECURSOS COMPUTACIONAIS
hd_0=$(df -h | tail -n6 | head -n1 | awk '{print"\033[0;32mHD TOTAL:",$2"\033[0m                         \033[1;31mUTILIZADO:",$3"\033[0m                         DISPONÍVEL:",$4}')
hd_1=$(echo 'SemParar' | sudo -S du -h /var/ | sort -rh | head -n6 | awk '{print NR "° - " $2 " " $1}')
hd_2=$(echo 'SemParar' | sudo -S du -h /home/ | sort -rh | head -n6 | awk '{print NR "° - " $2 " " $1}')
mem_1=$(free -m -t | head -n2 | tail -n1 | awk '{print "\033[0;32mMEMÓRIA TOTAL: "$2,"\033[0m                  \033[1;31mMEMÓRIA UTILIZADA :"$3, "\033[0m                MEMÓRIA DISPONÍVEL :"$4}')
cpu_1=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' | awk '{print "A CPU ESTÁ UTILIZANDO\033[0;32m",$1,"% \033[0mDA SUA CAPACIDADE"}')
temp_1=$(cat /sys/class/thermal/thermal_zone0/temp | cut -c1-2 | awk '{print "NUC COM "$1,"ºC - ABAIXO DE 65ºC ESTÁ OK"}')
vers_1=$(arch | grep "x86" | wc -l | awk '{if ($1 == 1) {print "LINUX COM 64 BITS"} else {print "LINUX COM 32 BITS"}}')
manufacturer=$(echo 'SemParar' | sudo -S sudo dmidecode -t system | grep "Manufacturer" | awk -F: '{print $2}' | sed 's/^[ \t]*//')
product=$(echo 'SemParar' | sudo -S sudo dmidecode -t system | grep "Product" | awk -F: '{print $2}' | sed 's/^[ \t]*//')
GAUGE 50
print_side_by_side() {
  paste -d '\t' <(echo "$hd_1") <(echo "$hd_2") | column -t
}

clear
echo -e "\033[0;33m-----------------------------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "EFETUADO ANÁLISE NO $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_1 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald1" -gt 0 ]; then
    echo -e "$abast0                     $abast1" >> /home/pi/Analista.log
    echo -e "$abast6" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_0" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast2" >> /home/pi/Analista.log
   fi
GAUGE 75
echo -e "\033[0;33m-----------------------------------------------------------ABASTECIMENTO(S) $ld_2 ------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
if [ "$ald2" -gt 0 ]; then
    echo -e "$abast3                     $abast4" >> /home/pi/Analista.log
    echo -e "$abast7" | sort | uniq -c | while read count bico; do
    echo "$count ABASTECIMENTO(S) NO BICO $bico - $(echo "$comb_1" | grep -o "$bico - .*" | sed 's/^[0-9]\+ - //')" >> /home/pi/Analista.log
    done
else
    echo -e "$abast5" >> /home/pi/Analista.log
   fi
echo -e "\033[0;33m-----------------------------------------------------------\033[0;33mMODELO DA NUC\033[0m ---------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$vers_1      $temp_1      Manufacturer: $manufacturer | Product: $product" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------\033[0;33mHD\033[0m --------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$hd_0" >> /home/pi/Analista.log
print_side_by_side >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------\033[0;33mMEMÓRIA\033[0m ---------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$mem_1" >> /home/pi/Analista.log
echo -e "\033[0;33m-----------------------------------------------------------\033[0;33mCPU\033[0m -------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$cpu_1" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------- $datav -----------------------------\033[0m" >> /home/pi/Analista.log
GAUGE 100
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_baixo_fluxo() {
  GAUGE(){
  echo $1 | dialog --title "CONSULTA BAIXO FLUXO" \
	  	--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		  8 60 0

  }
GAUGE 0
clear
#NOME DO POSTO
GAUGE 10
#Abastecimentos - LADO 1
a0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a8=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "8 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
a9=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "9 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [13579] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 30
#Abastecimento - Lado 2
b0=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 | grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b1=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "yesterday" +%Y-%m-%d) |awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b2=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "2 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b3=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "3 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b4=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "4 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b5=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "5 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b6=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "6 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b7=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "7 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b8=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "8 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
b9=$(sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,DS_PLACA,NR_BOMBA,NR_BICO,NR_VALOR,DS_NSU from transacao' | grep -vE '\|-1\||\|-10\|CCC1111|AAA0000' | grep $(date -d "9 days ago" +%Y-%m-%d) | awk 'BEGIN {FS= "|"} {print$6}'| cut -c6 |grep -ia [2468] | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
GAUGE 40
# Autorizações Sem Optin - Lado 1 e 2
opt_0=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)	
opt_1=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)	
opt_2=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_3=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_4=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_5=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_6=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_7=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_8=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_9=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_10=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_11=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_12=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_13=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_14=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_15=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_16=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_17=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_18=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
opt_19=$(grep -ia "Veículo sem Opt-in" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | awk '{print$2,$3,$4,$5,$6,$7}' | sort | uniq | wc -l)
GAUGE 50
# Autorizações Lado 1 e 2
aut_0=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log | wc -l)
aut_1=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log | wc -l)
aut_2=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l)
aut_3=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l)
aut_4=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l)
aut_5=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l)
aut_6=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l)
aut_7=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l)
aut_8=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l)
aut_9=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l)
aut_10=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l)
aut_11=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l)
aut_12=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l)
aut_13=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l)
aut_14=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l)
aut_15=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l)
aut_16=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l)
aut_17=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l)
aut_18=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l)
aut_19=$(grep -ia "Cliente autorizado como todo" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l)
GAUGE 60
# Cancelamentos - Lado 1 e 2
bot_0=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_1=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_2=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_3=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_4=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_5=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_6=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_7=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_8=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_9=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_10=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_11=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_12=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_13=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_14=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_15=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_16=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_17=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_18=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
bot_19=$(grep -C 3 "Criando evento de cancelamento." /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d)| grep -o "99 07................" | cut -c15-22 | wc -l)
GAUGE 70
#Status do sensor - Lado 1 e 2
sen_0=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log | wc -l)
sen_1=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log | wc -l)
sen_2=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l)
sen_3=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l)
sen_4=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l)
sen_5=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l)
sen_6=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l)
sen_7=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l)
sen_8=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l)
sen_9=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l)
sen_10=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l)
sen_11=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l)
sen_12=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l)
sen_13=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l)
sen_14=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l)
sen_15=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l)
sen_16=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l)
sen_17=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l)
sen_18=$(grep -ia "eva;54" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l)
sen_19=$(grep -ia "eva;54" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l)
clear
#Reinicialização do abastece - Lado 1 e 2
fal_0=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_1=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_2=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_3=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "yesterday" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_4=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_5=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "2 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_6=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_7=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "3 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_8=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_9=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "4 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_10=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_11=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "5 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_12=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_13=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "6 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_14=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_15=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "7 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_16=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_17=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "8 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_18=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado1/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')
fal_19=$(grep -ia "Iniciando drivers" /var/abastece/logs/lado2/abastece.log.$(date -d "9 days ago" +%Y-%m-%d) | wc -l | awk '{if ($1 == 0) {print "\033[1;31mN\033[0m"} else {print $1}}')


GAUGE 90
echo -e "                                            CONSULTA FLUXO DE PASSAGENS $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\t\t\t   SENSOR      \t     OPT-IN     \t  AUTORIZAÇÕES  \t  CANCELAMENTO  \t   REINICIADO   \t ABASTECIMENTO(S)" >> /home/pi/Analista.log
echo -e "\t\t      $ld_1  $ld_2 \t $ld_1   $ld_2 \t $ld_1   $ld_2 \t $ld_1   $ld_2 \t $ld_1   $ld_2 \t $ld_1   $ld_2" >> /home/pi/Analista.log
echo -e "$data1 \t\t $sen_0    $sen_1 \t   $opt_0       $opt_1 \t\t   $aut_0       $aut_1  \t\t   $bot_0       $bot_1 \t\t   $fal_0       $fal_1 \t\t   $a0       $b0" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data2 \t\t $sen_2    $sen_3 \t   $opt_2       $opt_3 \t\t   $aut_2       $aut_3  \t\t   $bot_2       $bot_3 \t\t   $fal_2       $fal_3 \t\t   $a1       $b1" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data3 \t\t $sen_4    $sen_5 \t   $opt_4       $opt_5 \t\t   $aut_4       $aut_5  \t\t   $bot_4       $bot_5 \t\t   $fal_4       $fal_5 \t\t   $a2       $b2" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data4 \t\t $sen_6    $sen_7 \t   $opt_6       $opt_7 \t\t   $aut_6       $aut_7  \t\t   $bot_6       $bot_7 \t\t   $fal_6       $fal_7 \t\t   $a3       $b3" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data5 \t\t $sen_8    $sen_9 \t   $opt_8       $opt_9 \t\t   $aut_8       $aut_9  \t\t   $bot_8       $bot_9 \t\t   $fal_8       $fal_9 \t\t   $a4       $b4" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data6 \t\t $sen_10    $sen_11 \t   $opt_10       $opt_11 \t\t   $aut_10       $aut_11  \t\t   $bot_10       $bot_11 \t\t   $fal_10       $fal_11 \t\t   $a5       $b5" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data7 \t\t $sen_12    $sen_13 \t   $opt_12       $opt_13 \t\t   $aut_12       $aut_13  \t\t   $bot_12       $bot_13 \t\t   $fal_12       $fal_13 \t\t   $a6       $b6" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data8 \t\t $sen_14    $sen_15 \t   $opt_14       $opt_15 \t\t   $aut_14       $aut_15  \t\t   $bot_14       $bot_15 \t\t   $fal_14       $fal_15 \t\t   $a7       $b7" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
echo -e "$data9 \t\t $sen_16    $sen_17 \t   $opt_16       $opt_17 \t\t   $aut_16       $aut_17  \t\t   $bot_16       $bot_17 \t\t   $fal_16       $fal_17 \t\t   $a8       $b8" >> /home/pi/Analista.log
echo -e "------------------------------------------------------------------------------------------------------------------------------------------------------------" >> /home/pi/Analista.log
GAUGE 100
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

consulta_szabbix() {
GAUGE(){
echo $1 | dialog --title "CONSULTA RECURSOS COMPUTACIONAIS" \
		--gauge "POR FAVOR AGUARDE ATÉ O TERMINO DA EXECUÇÃO!!!" \
		8 50 0

}
GAUGE 0
datav=$(date '+%d/%m/%Y às %H:%M:%S' | awk '{print "\033[0;35mEFETUADO CONSULTA NO DIA " $1,$2,$3,$4"\033[0m"}')
zbx0=$(hostname -I | grep -ia "172.25." | wc -l | awk '{if ($1 == 1) {print "TIPO DE SOLUÇÃO VPN  "} else {print "\033[0;33mTIPO DE SOLUÇÃO NoVPN\033[0m"}}')
zbx1=$(grep -ia "zpolling" /etc/hosts | grep -v "#" | wc -l | awk '{if ($1 == 0) {print "HOSTS VPN            "} else {print "\033[0;33mHOSTS NoVPN\033[0m          "}}')
zbx2=$(grep -i 'Server=bredt1' /etc/zabbix/zabbix_age*.conf | grep -v "#" | wc -l | awk '{if ($1 == 1) {print "Server= VPN        "} else {print "\033[0;33mServer= NoVPN\033[0m      "}}')
zbx3=$(grep -i 'ServerActive=bredt1' /etc/zabbix/zabbix_age*.conf | grep -v "#" | wc -l | awk '{if ($1 == 1) {print "ServerActive= VPN        "} else {print "\033[0;33mServerActive= NoVPN\033[0m      "}}')
GAUGE 10
zbx4=$(head -n1 /etc/zabbix/zabbix_agen*/scripts/VERSION)
zbx_4=$(head -n1 /etc/zabbix/zabbix_agen*/scripts/VERSION | grep -ia "11.11.25" | wc -l |  awk '{if ($1 == 0) {print "\033[1;31m- DESATUALIZADO\033[0m"} else {print "\033[0;32m- ATUALIZADO   \033[0m"}}')
zbx5=$(arch | grep -ia "64" | wc -l | awk '{if ($1 == 0) {print "SISTEMA OPERACIONAL 32 BITS"} else {print"SISTEMA OPERACIONAL 64 BITS"}}')
zbx6=$(grep -i 'UserParameter=' /etc/zabbix/zabbix_age*.conf | grep -v '#' | wc -l | awk '{print "CONFIGURADO "$1,"PARAMETROS"}')
zbx7=$(echo 'SemParar' | sudo -S grep -ia "not found" /var/log/zabbix/zabbix_age*.log | grep -iaoE "svmonp..|zpolling.." | sort | uniq | head -n3 | wc -l | awk '{if ($1 == 2) {print "\033[0;35mVAR/LOG/ZABBIX - CONECTADO\033[0m    "} else {print "\033[1;31mVAR/LOG/ZABBIX - NÃO CONECTADO\033[1;31m"}}' )
GAUGE 20
szbx0=$(echo 'SemParar' | sudo -S chown zabbix:zabbix /etc/zabbix/zabbix_age*/scripts/*)
szbx1=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/bomba.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mBOMBA FALHA               \033[0m"} else {print "\033[0;32mBOMBA OK                  \033[0m"}}')
szbx2=$(sudo -u zabbix /etc/zabbix/zabbix_agent2.d/scripts/cameras.sh camera1 | grep -ia "ativa" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mCÂMERA 41 FALHA           \033[0m"} else {print "\033[0;32mCÂMERA 41 OK              \033[0m"}}')
szbx3=$(sudo -u zabbix /etc/zabbix/zabbix_agent2.d/scripts/cameras.sh camera2 | grep -ia "ativa" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mCÂMERA 42 FALHA           \033[0m"} else {print "\033[0;32mCÂMERA 42 OK              \033[0m"}}')
szbx4=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/conexao_abastece_forseti.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mABASTECE x FORSETI - FALHA\033[0m"} else {print "\033[0;32mABASTECE x FORSETI - OK   \033[0m"}}')
szbx5=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/conexao_slt_forseti.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSLT x FORSETI - FALHA     \033[0m"} else {print "\033[0;32mSLT x FORSETI - OK        \033[0m"}}')
GAUGE 40
szbx6=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/conversor_pop.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mCONVERSOR POP - FALHA     \033[0m"} else {print "\033[0;32mCONVERSOR POP - OK        \033[0m"}}')
szbx7=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/datamaster.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mDATAMASTER - FALHA        \033[0m"} else {print "\033[0;32mDATAMASTER - OK           \033[0m"}}')
szbx8=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/ds_sftp.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mDS_SFTP - FALHA           \033[0m"} else {print "\033[0;32mDS_SFTP - OK              \033[0m"}}')
szbx9=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/eva_00.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mEVA - FALHA               \033[0m"} else {print "\033[0;32mEVA - OK                  \033[0m"}}')
szbx10=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/identificador_repetido.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mIDENTIF. REPETIDO - FALHA \033[0m"} else {print "\033[0;32mIDENTIF. REPETIDO - OK    \033[0m"}}')
szbx11=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/impressora.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mIMPRESSORA - FALHA        \033[0m"} else {print "\033[0;32mIMPRESSORA - OK           \033[0m"}}')
GAUGE 60
szbx12=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/monitora_imagem.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mMONITOR IMAGEM - FALHA    \033[0m"} else {print "\033[0;32mMONITOR IMAGEM - OK       \033[0m"}}')
szbx13=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/pastafotos.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mPASTA FOTOS - FALHA       \033[0m"} else {print "\033[0;32mPASTA FOTOS - OK          \033[0m"}}')
szbx14=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/presveic.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mPRESVEIC - FALHA          \033[0m"} else {print "\033[0;32mPRESVEIC - OK             \033[0m"}}')
szbx15=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/saturno3.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSATURNO - FALHA           \033[0m"} else {print "\033[0;32mSATURNO - OK              \033[0m"}}')
szbx16=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/scanabastece.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSCAN ABASTECE - FALHA     \033[0m"} else {print "\033[0;32mSCAN ABASTECE - OK        \033[0m"}}')
szbx17=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/sltslave.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSLT SLAVE - FALHA         \033[0m"} else {print "\033[0;32mSLT SLAVE - OK            \033[0m"}}')
szbx18=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/Standin.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSTANDIN - FALHA           \033[0m"} else {print "\033[0;32mSTANDIN - OK              \033[0m"}}')
GAUGE 80
szbx19=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/status_monitor.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSTATUS MONITOR - FALHA    \033[0m"} else {print "\033[0;32mSTATUS MONITOR - OK       \033[0m"}}')
szbx20=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/superservice_abastece.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSS X ABASTECE - FALHA     \033[0m"} else {print "\033[0;32mSS X ABASTECE - OK        \033[0m"}}')
szbx21=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/superservice_concentrador.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSS X CONCENTRADOR - FALHA \033[0m"} else {print "\033[0;32mSS X CONCENTRADOR - OK    \033[0m"}}')
szbx22=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/trn_represada.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mTRN REPRESADA - FALHA     \033[0m"} else {print "\033[0;32mTRN REPRESADA - OK        \033[0m"}}')
szbx23=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/usocontigencia.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mCONTINGENCIA - FALHA      \033[0m"} else {print "\033[0;32mCONTINGENCIA - OK         \033[0m"}}')
szbx24=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/valida_lista_lai.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mLISTA LAI - FALHA         \033[0m"} else {print "\033[0;32mLISTA LAI - OK            \033[0m"}}')
szbx25=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/valida_lista_lat.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mLISTA LAT - FALHA         \033[0m"} else {print "\033[0;32mLISTA LAT - OK            \033[0m"}}')
GAUGE 90
szbx26=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/vpar.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mVPAR - FALHA              \033[0m"} else {print "\033[0;32mVPAR - OK                 \033[0m"}}')
szbx27=$(sudo -u zabbix /etc/zabbix/zabbix_age*/scripts/xml_saturno.sh | wc -l | awk '{if ($1 == 0) {print "\033[1;31mXML SATURNO - FALHA       \033[0m"} else {print "\033[0;32mXML SATURNO - OK          \033[0m"}}')

echo -e "                         CONSULTA ZABBIX $ini1 - $ini2" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------------------------------------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo -e "$zbx0  \t\t   $zbx1\t$zbx2 \t $zbx3" >> /home/pi/Analista.log
echo -e "$zbx4 $zbx_4        $zbx5        $zbx6" >> /home/pi/Analista.log
echo -e " \t\t\t\t\t $zbx7" >> /home/pi/Analista.log
echo -e "\033[0;33m-------------------------------------------------- SCRIPTS --------------------------------------------------------------\033[0m" >> /home/pi/Analista.log
echo "$szbx1     $szbx2     $szbx3     $szbx4" >> /home/pi/Analista.log
echo "$szbx5     $szbx6     $szbx7     $szbx8" >> /home/pi/Analista.log
echo "$szbx9     $szbx10     $szbx11     $szbx12" >> /home/pi/Analista.log
echo "$szbx13     $szbx14     $szbx15     $szbx16" >> /home/pi/Analista.log
echo "$szbx17     $szbx18     $szbx19     $szbx20" >> /home/pi/Analista.log
echo "$szbx21     $szbx22     $szbx23     $szbx24" >> /home/pi/Analista.log
echo "$szbx25     $szbx26     $szbx27" >> /home/pi/Analista.log
echo -e "\033[0;33m------------------------------------ $datav-----------------------------------\033[0m" >> /home/pi/Analista.log

sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
GAUGE 100
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

efetua_correcoes() {
#!/bin/bash
clear

# Remove arquivos e pastas antigas
find /etc/abastece/lado*/ \( -type f -iname '*old*' -o -type d -iname '*old*' \) -exec rm -rf {} + 2>/dev/null

# Inicializa o log

echo -e "========================================= $ini1 =========================================" > /home/pi/Analista.log


# Função para verificar se mostra valores correntes
Mostra_valores() {
    # Verifica LADO 1
    lado1_monitor=$(grep -ia '"monitorOCR": 1,' /etc/abastece/lado1/workflow.json 2>/dev/null | wc -l)
    if [ "$lado1_monitor" -eq 0 ]; then
        echo -e "\033[1;31mX\033[0m - Não mostra os valores corrente - LADO 1" >> /home/pi/Analista.log
    fi
    
    # Verifica LADO 2
    lado2_monitor=$(grep -ia '"monitorOCR": 1,' /etc/abastece/lado2/workflow.json 2>/dev/null | wc -l)
    if [ "$lado2_monitor" -eq 0 ]; then
        echo -e "\033[1;31mX\033[0m - Não mostra os valores corrente - LADO 2" >> /home/pi/Analista.log
    fi
}

# Função para ajustar readTime
Read_Time() {
    sensor_count=$(grep -ia '"readTime": [1-9]' /etc/abastece/lado*/sensor.json 2>/dev/null | wc -l)
    
    if [ "$sensor_count" -gt 0 ]; then
        # Executa a modificação
        sed -i 's/"readTime": 2/"readTime": 0.5/g' /etc/abastece/lado1/sensor.json 2>/dev/null
        sed -i 's/"readTime": 2/"readTime": 0.5/g' /etc/abastece/lado2/sensor.json 2>/dev/null
        sed -i 's/"readTime": 1/"readTime": 0.5/g' /etc/abastece/lado1/sensor.json 2>/dev/null
        sed -i 's/"readTime": 1/"readTime": 0.5/g' /etc/abastece/lado2/sensor.json 2>/dev/null
        echo -e "\033[1;32m✓\033[0m - Realizado ajuste no arquivo sensor.json no campo readTime" >> /home/pi/Analista.log
    fi
}

# Função principal VPN/NoVPN
VPN_NoVPN() {
    # Remove entradas antigas do /etc/hosts
    echo 'SemParar' | sudo -S sed -i '/10\.0\.*/d' /etc/hosts 2>/dev/null
    echo 'SemParar' | sudo -S sed -i '/186\.226\.27\./d' /etc/hosts 2>/dev/null
    echo 'SemParar' | sudo -S sed -i '/#.*VPN/d' /etc/hosts 2>/dev/null

    # Função interna para atualizar hosts
    atualizar_hosts() {
        # Verifica se está conectado à VPN (procura por IP 172.25.x.x)
        vpn_status=$(hostname -I | grep -c "172.25\." | awk '{if ($1 == 0) {print "NoVPN"} else {print "VPN"}}')
        
        if [ "$vpn_status" = "VPN" ]; then
            # Adiciona hosts para VPN
            echo "# Config VPN" | sudo tee -a /etc/hosts > /dev/null
            echo "10.0.173.42     bus-abastece.cgmp-osa.com.br" | sudo tee -a /etc/hosts > /dev/null
            echo "10.0.134.200    bredt1-svmonp61" | sudo tee -a /etc/hosts > /dev/null
            echo "10.0.134.201    bredt1-svmonp62" | sudo tee -a /etc/hosts > /dev/null
            echo "10.0.134.206    bredt1-svmonp63" | sudo tee -a /etc/hosts > /dev/null
            
            # Verifica configurações VPN nos arquivos JSON
            for lado in lado1 lado2; do
                if grep -qa '"_url": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/autorizador.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/autorizador.json configurado como \033[1;31mNOVPN\033[0m" >> /home/pi/Analista.log
                fi
                
                if grep -qa '"_urlTransacao": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/reservaTransacao.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/reservaTransacao.json como \033[1;31mNOVPN\033[0m" >> /home/pi/Analista.log
                fi
                
                if grep -qa '"_urlTransacao": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/transacao.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/transacao.json como \033[1;31mNOVPN\033[0m" >> /home/pi/Analista.log
                fi
            done
            
            if grep -qa '_url_veiculoPS": "http://bus-abastece.cgmp-osa.com.br/VeiculoPS' /var/abastece/forseti/config.json 2>/dev/null; then
                echo -e "\033[1;31mX\033[0m - O arquivo /var/abastece/forseti/config.json está configurado como \033[1;31mNOVPN\033[0m" >> /home/pi/Analista.log
            fi
            
            hosts_vpn_count=$(grep -ia "bredt\|abastece" /etc/hosts 2>/dev/null | wc -l)
            if [ "$hosts_vpn_count" -ne 4 ]; then
                echo -e "\033[1;32m✓\033[0m - Foi configurado o arquivo /etc/hosts para VPN" >> /home/pi/Analista.log
            fi

        else 
            # Adiciona hosts para NoVPN
            echo "# CONFIG NoVPN" | sudo tee -a /etc/hosts > /dev/null
            echo "186.226.27.89   BREDT1-SVMONP43" | sudo tee -a /etc/hosts > /dev/null
            echo "186.226.27.106  zpolling06.corpay.com.br" | sudo tee -a /etc/hosts > /dev/null
            echo "186.226.27.107  zpolling07.corpay.com.br" | sudo tee -a /etc/hosts > /dev/null
            echo "186.226.27.108  zpolling08.corpay.com.br" | sudo tee -a /etc/hosts > /dev/null
            
            # Mostra certificado em uso
            certificado=$(ls -l /var/abastece/certificate/ 2>/dev/null | grep "POSTO" | awk '{print $9}')
            if [ -n "$certificado" ]; then
                ls -l /var/abastece/certificate/ 2>/dev/null | grep "POSTO" | wc -l | awk '{if ($1 == 0) {print"\033[1;31mX\033[0m - Credenciado sem certificado NoVPN"} else {print""}}' >> /home/pi/Analista.log
                echo -e "\033[1;32m✓\033[0m - Certificado em uso: $certificado" >> /home/pi/Analista.log
            fi
            
            # Verifica arquivos xxx.cer e xxx.key
            for lado in lado1 lado2; do
                xxx_count=$(grep -iE "xxx.cer|xxx.key" /etc/abastece/$lado/workflow.json 2>/dev/null | wc -l)
                if [ "$xxx_count" -eq 2 ]; then
                    echo -e "\033[1;31mX\033[0m - Validar os arquivos /etc/abastece/$lado/workflow.json" >> /home/pi/Analista.log
                fi
                
                # Verifica se arquivos estão configurados como VPN (quando deveriam estar como NoVPN)
                if ! grep -qa '"_url": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/autorizador.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/autorizador.json configurado como \033[1;31mVPN\033[0m" >> /home/pi/Analista.log
                fi
                
                if ! grep -qa '"_urlTransacao": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/reservaTransacao.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/reservaTransacao.json como \033[1;31mVPN\033[0m" >> /home/pi/Analista.log
                fi
                
                if ! grep -qa '"_urlTransacao": "http://bus-abastece.cgmp-osa.com.br' /etc/abastece/$lado/transacao.json 2>/dev/null; then
                    echo -e "\033[1;31mX\033[0m - O arquivo /etc/abastece/$lado/transacao.json como \033[1;31mVPN\033[0m" >> /home/pi/Analista.log
                fi
            done
            
            if ! grep -qa '_url_veiculoPS": "http://bus-abastece.cgmp-osa.com.br/VeiculoPS' /var/abastece/forseti/config.json 2>/dev/null; then
                echo -e "\033[1;31mX\033[0m - O arquivo /var/abastece/forseti/config.json está configurado como \033[1;31mVPN\033[0m" >> /home/pi/Analista.log
            fi
            
            hosts_novpn_count=$(grep -ia "186.226.27.*" /etc/hosts 2>/dev/null | wc -l)
            if [ "$hosts_novpn_count" -ne 4 ]; then
                echo -e "\033[1;32m✓\033[0m - Foi configurado o arquivo /etc/hosts para NoVPN" >> /home/pi/Analista.log
            fi
        fi
        
        echo -e "\033[1;32m✓\033[0m - Atualizado HOSTS: $vpn_status" >> /home/pi/Analista.log
    }
    
    # Chama a função interna
    atualizar_hosts
}

# Função para verificar configuração de tancada
Consulta_tancada() {
    # Verifica se já existem 2 ocorrências de "supplyLimit": 600
    tancada=$(grep -ia "supplyLimit" /etc/abastece/lado*/workflow.json 2>/dev/null | grep -ia "600" | wc -l)

    if [ "$tancada" -ne 2 ]; then
        # Atualiza a configuração de 500 para 600
        echo 'SemParar' | sudo -S sed -i 's/"supplyLimit": 500/"supplyLimit": 600/g' /etc/abastece/lado*/workflow.json 2>/dev/null
        echo -e "\033[1;32m✓\033[0m - Atualizado a TANCADA de 500 para 600!" >> /home/pi/Analista.log
    fi
}
verificar_certificado() {
    # Verifica se o host está em VPN ou NoVPN
    local rede_status=$(hostname -I | grep -c "172.25\." | awk '{if ($1 == 0) {print "NoVPN"} else {print "VPN"}}')
    
    # Se estiver em VPN, retorna mensagem específica
    if [ "$rede_status" = "VPN" ]; then
        echo ""
        return 0
    fi
    
    # Obtém o caminho do certificado
    local cert_test=$(grep -ia 'certificate_file' /var/abastece/forseti/config.json | awk '{print $2}' | tr -d '\",')

    if [ -z "$cert_test" ]; then
        echo "ERRO: Não foi possível encontrar o arquivo de certificado no config.json" 2>/dev/null
        return 1
    fi

    # Verifica se o arquivo existe
    if [ ! -f "$cert_test" ]; then
        echo "ERRO: Arquivo de certificado não encontrado: $cert_test" 2>/dev/null
        return 1
    fi

    # Obtém o código da plaza
    local cod=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)

    if [ -z "$cod" ]; then
        echo "ERRO: Não foi encontrado o código do posto" 2>/dev/null
        return 1
    fi

    # Define a senha
    grep -ia '!' /var/abastece/forseti/config.json | wc -l | awk '{if ($1 == 0) {print "\033[1;31mFORSETI - sem CERTIFICADO ou sem EXCLAMAÇÃO no final do código\033[0m"} else {print""}}'  >> /home/pi/Analista.log
    grep -ia '!' /etc/abastece/lado*/workflow.json | wc -l | awk '{if ($1 == 2) {print ""} else {print"\033[1;31mWORKFLOW.JSON - sem CERTIFICADO ou sem EXCLAMAÇÃO no final do código\033[0m"}}'  >> /home/pi/Analista.log
    local senha="posto${cod}!"
    # Executa o comando com a senha automaticamente
    local resultado=$(echo "$senha" | openssl pkcs12 -in "$cert_test" -nodes -nokeys -passin stdin | openssl x509 -noout -dates 2>/dev/null)

    # Verifica se o comando foi executado com sucesso
    if [ $? -eq 0 ] && [ ! -z "$resultado" ]; then
        echo -e "\033[1;32m✓\033[0m - Certificado NoVPN - Ok"
        echo ls /var/abastece/certificate/ | grep -ia "POSTO" | cut -c 7- | xargs basename -s .p12 | awk '{if ($1 == 0) {print "\033[1;31mPOSTO SEM CERTIFICADO\033[0m"} else {print"\033[1;32mCERIFICADO DO POSTO \033[0m"$1 }}'
        return 0
    else
        echo -e "\033[1;31mX \033[0m- Necessário revalidar o certificado"
        echo ls /var/abastece/certificate/ | grep -ia "POSTO" | cut -c 7- | xargs basename -s .p12 | awk '{if ($1 == 0) {print "\033[1;31mPOSTO SEM CERTIFICADO\033[0m"} else {print"\033[1;32mCERIFICADO DO POSTO \033[0m"$1 }}'
        return 1
    fi
}

tipo_sensor() {
    #Consulta sensor
    sen1_00=$(grep -ia "presveic" /usr/bin/autoStartAbastece.sh | grep -v "#presveic" | wc -l | awk '{if ($1 == 1) {print "- \033[0;32mautoStartAbastece - PRESVEIC    \033[0m"} else {print "- \033[0;33mautoStartAbastece - SEM PRESVEIC\033[0m"}}')
    sen1_01=$(grep -ia "192.168.212.1" /etc/abastece/lado1/sensor.json | wc -l | awk '{if ($1 == 0) {print "\033[0;32mPRESVEIC     \033[0m"} else {print "\033[0;33mSENSOR FÍSICO\033[0m"}}')
    sen1_02=$(grep -ia "192.168.212.1" /etc/abastece/lado2/sensor.json | wc -l | awk '{if ($1 == 0) {print "\033[0;32mPRESVEIC     \033[0m"} else {print "\033[0;33mSENSOR FÍSICO\033[0m"}}')

    echo -e "\033[1;32m✓\033[0m $sen1_00  =  NO LADO 1 - $sen1_01 NO LADO 2 - $sen1_02"  >> /home/pi/Analista.log
}

hd_cheio() {
    # Captura o uso de disco (sem o símbolo %)
    uso_hd=$(df / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')

    # Verifica se uso é maior ou igual a 50%
    if [ "$uso_hd" -ge 50 ]; then
        # Remove pastas antigas de listas (2020 a 2024)
        echo 'SemParar' | sudo -S find /home/pi/EDI/2.RECEBIMENTO/LAT/Historico/ -mindepth 1 -maxdepth 1 -type d -name '202[0-4]-*' -exec rm -rf {} + &> /dev/null
        echo 'SemParar' | sudo -S find /home/pi/EDI/2.RECEBIMENTO/LAT/Historico/ -mindepth 1 -maxdepth 1 -type d -name '2025-0[1-9]-*' -exec rm -rf {} + &> /dev/null
        echo 'SemParar' | sudo -S rm -rf /home/Systemback/S01_202*/var/abastece/logs/cancela1/*
        echo 'SemParar' | sudo -S rm -rf /home/Systemback/S01_202*/var/abastece/logs/lado*/abastece.log.*
        echo 'SemParar' | sudo -S rm -rf /home/Systemback/S01_202*/var/abastece/logs/*.log.*
        find /home/pi/EDI/1.ENVIO/DATA_MASTER/ -mindepth 1 -exec rm -rf {} + &> /dev/null
        find /home/pi/Axway/* -mindepth 1 -exec rm -rf {} + &> /dev/null
        echo 'SemParar' | sudo -S rm -rf /var/abastece/logs/cancela1/abastece.log.202[0-5]*
        echo 'SemParar' | sudo -S rm -rf /var/abastece/logs/cancela1/abastece.log.2025-*
        echo 'SemParar' | sudo -S rm -rf /var/abastece/logs/statusMonitor.log.202*
        echo 'SemParar' | sudo -S rm -rf /var/abastece/logs/logSync.log.202*
        echo 'SemParar' | sudo -S rm -rf /var/abastece/logs/supportEDI.log.202*

        # Limpa os principais logs
        echo 'SemParar' | sudo -S find /var/log/ -type f \( -name 'message*' -o -name 'syslog*' -o -name 'kern.log*' -o -name 'daemon.log*' \) ! -name '*.gz' -exec truncate -s 0 {} \;
        echo -e "\033[1;32m✓\033[0m - Realizado limpeza no hd : Utilização atual de ($uso_hd%)"
    else
        echo ""
    fi
}
# Função para verificar porta do concentrador
conc_porta() {
    porta_6000=$(grep -ia "6000" /etc/abastece/lado*/concentrador.json 2>/dev/null | wc -l)
    if [ "$porta_6000" -gt 0 ]; then
        echo -e "\033[1;31mX\033[0m - Arquivo /etc/abastece/lado1-2/concentrador.json configurado com a porta 6000" >> /home/pi/Analista.log
    fi
}

# Função para verificar se o posto está usando certificado NoVPN no workflow lado 1 e 2
certificado_workflow() {
    cert_w1=$(grep -ia 'usesCertificate": false,' /etc/abastece/lado1/workflow.json | wc -l)
    if [ "$cert_w1" -gt 0 ]; then
        echo -e "\033[1;31mX\033[0m - Posto NoVPN e sem certificado no workflow - Lado 1" >> /home/pi/Analista.log
    fi
    
    cert_w2=$(grep -ia 'usesCertificate": false,' /etc/abastece/lado2/workflow.json | wc -l)
    if [ "$cert_w2" -gt 0 ]; then
        echo -e "\033[1;31mX\033[0m - Posto NoVPN e sem certificado no workflow - Lado 2" >> /home/pi/Analista.log
    fi
}

# Função para gerenciar pasta de fotos
Pasta_fotos() {
config_fotos=$(grep -ia '"destinationPath": "",' /etc/abastece/ediSupport/ediSupport.json | wc -l)
    if [ "$config_fotos" -gt 0 ]; then
        #Altera o destino da pasta fotos
        echo 'SemParar' | sudo -S sed -i 's#"destinationPath": ""#"destinationPath": "/home/pi/EDI/1.ENVIO/IMAGEM"#' /etc/abastece/ediSupport/ediSupport.json
        echo 'SemParar' | sudo -S sed -i 's#"backupPath": ""#"backupPath": "/var/abastece/fotos/BACKUP"#' /etc/abastece/ediSupport/ediSupport.json
        echo -e "\033[1;32m✓\033[0m - Ajustado o caminho /var/abastece/fotos/BACKUP/ para armazenar as fotos excedentes!" >> /home/pi/Analista.log
    fi
    # Consulta se a pasta fotos possui mais de 1 arquivo
    fotos_ex=$(find /var/abastece/fotos/ -type f -iname "*.jpg" 2>/dev/null | wc -l)

    if [ "$fotos_ex" -gt 1 ]; then
        # Cria pasta BACKUP se não existir
        echo 'SemParar' | sudo -S mkdir -p /var/abastece/fotos/BACKUP/ 2>/dev/null
        
        # Move para o backup
        echo 'SemParar' | sudo -S find /var/abastece/fotos/ -maxdepth 1 -name "*.jpg" -exec mv {} /var/abastece/fotos/BACKUP/ \; 2>/dev/null
        echo -e "\033[1;32m✓\033[0m - Movido $fotos_ex imagens para a pasta /var/abastece/fotos/BACKUP/" >> /home/pi/Analista.log
    fi
}
# Função para corrigir valor na tela
Valor_na_tela() {
    # Consulta se o QRCode está sendo apresentado na tela
    qrcode=$(grep -ia "postoAbertoQrCode" /etc/abastece/lado*/workflow.json 2>/dev/null | wc -l)

    if [ "$qrcode" -gt 0 ]; then
        echo 'SemParar' | sudo -S sed -i 's/postoAbertoQrCode/postoAberto/g' /etc/abastece/lado*/workflow.json 2>/dev/null
        echo -e "\033[1;32m✓\033[0m - Corrigido valor 'QRcode' sobre a tela" >> /home/pi/Analista.log
    fi
}

# Função para verificar se houve alterações
verificar_alteracoes() {
    # Conta quantas linhas com "✓" existem no log (indicando alterações)
    alteracoes=$(grep -c "✓" /home/pi/Analista.log 2>/dev/null || echo "0")
    
    if [ "$alteracoes" -gt 0 ]; then
        echo -e "========================= \033[1;31mAJUSTADO AS SEGUINTES CONFIGURAÇÕES\033[0m =========================" >> /home/pi/Analista.log
    else
        echo -e "============================== \033[1;32mNENHUMA CORREÇÃO NECESSÁRIA\033[0m ==============================" >> /home/pi/Analista.log
    fi
}
sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO, DS_NSU, DS_TAG, DS_PLACA, NR_STATUS from transacao WHERE NR_STATUS = '0'' | wc -l | awk '{if ($1 == 0) {print""} else {print "\033[1;31mX\033[0m - Favor validar a(s) "$1, "Transação(ões) represada(s)!!!"}}'  >> /home/pi/Analista.log
certificado_workflow
grep -iac 'INFO - TCP logging on port:8089' /home/pi/patente/log/patente.log | awk '{if ($1 == 0) {print ""} else {print "\033[1;31mX\033[0m - Validar licença e a configuração do VPAR"}}'  >> /home/pi/Analista.log
sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,NR_STATUS,DS_TAG,NR_VALOR,DS_NSU,DS_PLACA from transacao' | grep -v "|-1|" | grep -ia "2019-.." | wc -l | awk '{if ($1 == 0) {print ""} else {print"\033[1;31mX\033[0m - Identificado "$1,"transações com a data de 2019"}}' >> /home/pi/Analista.log
grep -ia "7.5" /etc/abastece/lado1/autorizador.json | wc -l | awk '{if ($1 == 3) {print ""} else {print"\033[1;31mX\033[0m - O arquivo /etc/abastece/lado1/autorizador está desconfigurado o timeout"}}' >> /home/pi/Analista.log
grep -ia "7.5" /etc/abastece/lado2/autorizador.json | wc -l | awk '{if ($1 == 3) {print ""} else {print"\033[1;31mX\033[0m - O arquivo /etc/abastece/lado2/autorizador está desconfigurado o timeout"}}' >> /home/pi/Analista.log
grep -ia "aucloud" /etc/abastece/lado1/autorizador.json | wc -l | awk '{if ($1 == 0) {print ""} else {print"\033[1;33m✓ - Posto com aucloud - LADO 1\033[0m"}}' >> /home/pi/Analista.log
grep -ia "aucloud" /etc/abastece/lado2/autorizador.json | wc -l | awk '{if ($1 == 0) {print ""} else {print"\033[1;33m✓ - Posto com aucloud - LADO 2\033[0m"}}' >> /home/pi/Analista.log
# Executa todas as funções
VPN_NoVPN
tipo_sensor
verificar_certificado
Mostra_valores
Valor_na_tela
Consulta_tancada
Pasta_fotos
grep -ia "ediSupport" /usr/bin/autoStartAbastece.sh | grep '#' | wc -l | awk '{if ($1 == 0) {print ""} else {print "Foi removido o comentário do arquivo \033[0;33mAUTOSTARTABASTECE.SH\033[0m do serrviço \033[0;32mediSupport\033[0m"}}'
echo 'SemParar' | sudo -S sed -i 's/#ediSupport/ediSupport/g' /usr/bin/autoStartAbastece.sh 2>/dev/null
Read_Time
conc_porta
hd_cheio
sqlite3 /var/abastece/dados/abastece.db 'select DTH_CRIACAO,NR_STATUS,DS_TAG,NR_VALOR,DS_NSU,DS_PLACA from transacao' | grep -v "|-1|" | grep -ia "2019-.." | wc -l | awk '{if ($1 == 0) {print ""} else {print"\033[1;31mTROCAR BATERIA DA NUC\033[0m"}}' >> /home/pi/Analista.log
# Verifica se houve alterações
verificar_alteracoes

# Remove linhas em branco e exibe o resultado
sed -i '/^$/d' /home/pi/Analista.log
sed -i '/^[[:blank:]]*$/d' /home/pi/Analista.log
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

efetua_backup() {
    while true; do
        CHOICE=$(dialog --clear --backtitle "SELECIONE O TIPO DA CONSULTA" --title "EFETUA BACKUP" \
            --menu "Selecione uma opção e pressione enter:" 15 80 4 \
            1 "EFETUA - BACKUP POSTO" \
            2 "EFETUA - BACKUP CARREFOUR" \
            3 "EFETUA - BACKUP POSTO INTEGRADO" \
            0 "VOLTAR" \
            3>&1 1>&2 2>&3)

        case $CHOICE in
            1)
                efetua_backup_posto
                ;;
            2)
                efetua_backup_carrefour
                ;;
            3)
                efetua_backup_Posto_Integrado
                ;;
            0)
                break
                ;;
        esac
    done
}

efetua_backup_posto() {
#Apaga os backup anteriores (caso tenha)
rm -rf /home/pi/Posto_*.zip
#Copiando os arquivos para manter o backup do posto
cod=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)
post=$(cat /var/abastece/SLT/configpista/ifadapter.ini | grep -E 'plaza_name=' | cut -c12-)

#Criando a pasta principal
mkdir -p /home/pi/Posto

# Criar a estrutura de subpastas
mkdir -p /home/pi/Posto/Banco_de_Dados
mkdir -p /home/pi/Posto/Forseti
mkdir -p /home/pi/Posto/JSON/LADO1
mkdir -p /home/pi/Posto/JSON/LADO2
mkdir -p /home/pi/Posto/Placa_de_rede
mkdir -p /home/pi/Posto/Presveic/Lado1
mkdir -p /home/pi/Posto/Presveic/Lado2
mkdir -p /home/pi/Posto/SLT
mkdir -p /home/pi/Posto/SuperService
mkdir -p /home/pi/Posto/VPAR
mkdir -p /home/pi/Posto/Certificado
mkdir -p /home/pi/Posto/App_Versoes
mkdir -p /home/pi/Posto/log_EVA

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/dados/abastece.db /home/pi/Posto/Banco_de_Dados/
cp /var/abastece/sequence.json /home/pi/Posto/Banco_de_Dados/

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/certificate/ /home/pi/Posto/Certificado/

# Copiar os arquivos da pasta Forseti
cp /var/abastece/forseti/config.json /home/pi/Posto/Forseti/

# Copiar os conteudos dos arquivos JSON lado 1 e 2
cp /etc/abastece/lado1/*.json /home/pi/Posto/JSON/LADO1/
cp /etc/abastece/lado2/*.json /home/pi/Posto/JSON/LADO2/

# Copiar conteúdo da placa de rede
sudo cat /etc/NetworkManager/system-connections/* > /home/pi/Posto/Placa_de_rede/Placa_de_rede.txt
echo 'SemParar' | sudo -S sudo ip a > /home/pi/Posto/Placa_de_rede/config_rede.txt

# Copiar o arquivo de configuração do Presveic - Lado 1 e 2
cp /var/abastece/compsis/presveic1/licenca* /home/pi/Posto/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/presveic.ini /home/pi/Posto/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/lib* /home/pi/Posto/Presveic/Lado1/

cp /var/abastece/compsis/presveic2/licenca* /home/pi/Posto/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/presveic.ini /home/pi/Posto/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/lib* /home/pi/Posto/Presveic/Lado2/

# Copiar os arquivos da pasta SLT
cp /var/abastece/SLT/config* /home/pi/Posto/SLT/
cp /var/abastece/SLT/SystemFiles/Database/* /home/pi/Posto/SLT/
cp /var/abastece/SLT/Files/Database/slt.database.db /home/pi/Posto/SLT/
sudo grep -oP '(fs=".."|rssie="...")' /var/abastece/SLT/sltStatus.xml > /home/pi/Posto/SLT/Potencia_e_RSSI.txt
rm -rf /home/pi/Posto/SLT/configslt/*.erro

# Copiar o arquivo de configuração do SuperService
cp /var/SuperService/*.ini /home/pi/Posto/SuperService/

# Copia arquivos .c2v e .v2c de LICENSE KEY (com tratamento de espaços)
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.c2v /home/pi/Posto/VPAR/ 2>/dev/null
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.v2c /home/pi/Posto/VPAR/ 2>/dev/null

# Copia arquivos .c2v e .v2c do diretório VPAR
cp /home/pi/VPAR/*.c2v /home/pi/Posto/VPAR/ 2>/dev/null
cp /home/pi/VPAR/*.v2c /home/pi/Posto/VPAR/ 2>/dev/null

# Copia todos os arquivos do diretório Licença
cp /home/pi/vpar/Licença/* /home/pi/Posto/VPAR/ 2>/dev/null
cp /home/pi/vpar/LICENCA/* /home/pi/Posto/VPAR/ 2>/dev/null

# Copia config.ini
cp /home/pi/patente/config.ini /home/pi/Posto/VPAR/ 2>/dev/null

# Busca recursiva por todos os diretórios "Licença" e copia arquivos .v2c e .c2v
for dir in $(find /home/pi/vpar -type d -iname "Licença"); do
    find "$dir" -maxdepth 1 -type f \( -iname "*.v2c" -o -iname "*.c2v" \) -exec cp {} /home/pi/Posto/VPAR/ \;
done

#Copiar os logs do EVA para a pasta
cp /var/abastece/eva/* /home/pi/Posto/log_EVA/

# Copiar as versões dos serviços
cat /home/pi/Documentos/.img_version.txt > /home/pi/Posto/App_Versoes/Imagem_NUC.txt
dpkg -l abastece | tail -n1 | awk '{print $3}' > /home/pi/Posto/App_Versoes/Servico_abastece.txt
cat /var/abastece/imagens/VERSION > /home/pi/Posto/App_Versoes/Telas.txt
if [ "$(uname -m)" == "i686" ]; then 
  # Sistema 32 bits
  grep -ia 'sltvs' /var/abastece/SLT/sltStatus.xml | sed -n 's/.*sltvs="\([^"]*\)".*/\1/p' > /home/pi/Posto/App_Versoes/SLT.txt
else
  # Sistema 64 bits
  cat /var/abastece/SLT/VERSION > /home/pi/Posto/App_Versoes/SATURNO.txt
fi
grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print $10,$11}' > /home/pi/Posto/App_Versoes/SuperService.txt
grep -iaoP "Versao.:..........." /var/abastece/forseti/logs/EVF_*_$(date +%Y%m).log | tail -n1 | cut -c9- > /home/pi/Posto/App_Versoes/Forseti.txt
grep -o '"version": "[0-9]\{4\}\.[0-9]\{2\}\.[0-9]\{2\}' /home/pi/patente/version.json | cut -c13- > /home/pi/Posto/App_Versoes/Patente.txt
cat /var/scanabastece/VERSION > /home/pi/Posto/App_Versoes/ScanAbastece.txt
dpkg -l | grep zabbix-agent2 | grep -v "agent2-" | head -n1 | awk '{print $3}' | cut -d ':' -f2 | cut -d '-' -f1 > /home/pi/Posto/App_Versoes/Zabbix.txt
tr -d '\r' < /var/data_master/VERSION > /home/pi/Posto/App_Versoes/Data_Master.txt
cat /var/DS_SFTP/VERSION > /home/pi/Posto/App_Versoes/DS_SFTP.txt
grep -ia "COMPSIS PresVeic v" /var/abastece/compsis/presveic1/log/*_PresVeic.log | awk '{print $7}' | tail -n2 | head -n1 > /home/pi/Posto/App_Versoes/Presveic.txt
echo "$(anydesk-client-abastece --get-alias)" | sudo tee /home/pi/Posto/App_Versoes/Anydesk_usuario.txt
echo "$(anydesk-client-abastece --get-id)" | sudo tee /home/pi/Posto/App_Versoes/Anydesk_id.txt

data=$(date '+%d_%m_%Y' | awk '{print "_"$1,$2,$3}')
cd /home/pi
echo 'SemParar' | sudo -S zip -r Posto_$cod$data.zip Posto
rm -rf Posto
rm -rf posto_bkp.sh
clear
echo -e "                     O BACKUP NÃO EXPORTA A CLI!! FAVOR EFETUAR A EXPORTAÇÃO MANUALMENTE"
echo -e "                     \033[0;32mO arquivo foi salvo e está disponível em: /home/pi/Posto_$cod$data.zip\033[0m" 
read -p "Pressione enter para prosseguir..."
}

efetua_backup_carrefour() {
#Apaga os backup anteriores (caso tenha)
rm -rf /home/pi/carrefour_*.zip
#Copiando os arquivos para manter o backup dos postos Carrefour
cod=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)

#Criando a pasta principal
mkdir -p /home/pi/Carrefour
# Criar a estrutura de subpastas

mkdir -p /home/pi/Carrefour/Banco_de_Dados
mkdir -p /home/pi/Carrefour/Cancela
mkdir -p /home/pi/Carrefour/Certificado
mkdir -p /home/pi/Carrefour/Forseti
mkdir -p /home/pi/Carrefour/Integracao
mkdir -p /home/pi/Carrefour/JSON/LADO1
mkdir -p /home/pi/Carrefour/JSON/LADO2
mkdir -p /home/pi/Carrefour/Placa_de_rede
mkdir -p /home/pi/Carrefour/Presveic/Lado1
mkdir -p /home/pi/Carrefour/Presveic/Lado2
mkdir -p /home/pi/Carrefour/SLT
mkdir -p /home/pi/Carrefour/SuperService
mkdir -p /home/pi/Carrefour/VPAR
mkdir -p /home/pi/Carrefour/App_Versoes
# Apenas para backup sem o log EVA
# mkdir -p /home/pi/Carrefour/log_EVA

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/dados/abastece.db /home/pi/Carrefour/Banco_de_Dados
cp /var/abastece/sequence.json /home/pi/Carrefour/Banco_de_Dados

# Copiar os arquivos do Cancela
cp -r /etc/abastece/cancela1/*.json /home/pi/Carrefour/Cancela

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/certificate/ /home/pi/Carrefour/Certificado/

# Copiar os arquivos da pasta Forseti
cp /var/abastece/forseti/config.json /home/pi/Carrefour/Forseti

# Copiar conteúdo da pasta integração
cp -r /etc/abastece/integracao/* /home/pi/Carrefour/Integracao/

# Copiar arquivos JSON lado 1 e 2
cp /etc/abastece/lado1/*.json /home/pi/Carrefour/JSON/LADO1/
cp /etc/abastece/lado2/*.json /home/pi/Carrefour/JSON/LADO2/

# Copiar conteúdo da placa de rede
sudo cat /etc/NetworkManager/system-connections/* > /home/pi/Carrefour/Placa_de_rede/Placa_de_rede.txt
echo 'SemParar' | sudo -S sudo ip a > /home/pi/Carrefour/Placa_de_rede/config_rede.txt

# Copiar conteúdo da pasta Integração
cp -r /etc/abastece/integracao/* /home/pi/Carrefour/Integracao/

# Copiar os arquivos da pasta SLT
cp /var/abastece/SLT/sltStatus.xml /home/pi/Carrefour/SLT/
cp -r /var/abastece/SLT/Files/Database/slt.database.db /home/pi/Carrefour/SLT/
cp -r /var/abastece/SLT/SystemFiles/Database/* /home/pi/Carrefour/SLT/
cp -r /var/abastece/SLT/configpista/* /home/pi/Carrefour/SLT/
sudo grep -oP '(fs=".."|rssie="...")' /var/abastece/SLT/sltStatus.xml > /home/pi/Carrefour/SLT/Potencia_e_RSSI.txt

# Copiar os arquivos da pasta SuperService
cp /var/SuperService/*.ini /home/pi/Carrefour/SuperService/

# Copiar o arquivo de configuração do Presveic - Lado 1 e 2
cp /var/abastece/compsis/presveic1/licenca* /home/pi/Carrefour/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/presveic.ini /home/pi/Carrefour/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/lib* /home/pi/Carrefour/Presveic/Lado1/

cp /var/abastece/compsis/presveic2/licenca* /home/pi/Carrefour/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/presveic.ini /home/pi/Carrefour/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/lib* /home/pi/Carrefour/Presveic/Lado2/

# Copia arquivos .c2v e .v2c de LICENSE KEY (com tratamento de espaços)
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.c2v /home/pi/Carrefour/VPAR/ 2>/dev/null
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.v2c /home/pi/Carrefour/VPAR/ 2>/dev/null

# Copia arquivos .c2v e .v2c do diretório VPAR
cp /home/pi/VPAR/*.c2v /home/pi/Carrefour/VPAR/ 2>/dev/null
cp /home/pi/VPAR/*.v2c /home/pi/Carrefour/VPAR/ 2>/dev/null

# Copia todos os arquivos do diretório Licença
cp /home/pi/vpar/Licença/* /home/pi/Carrefour/VPAR/ 2>/dev/null
cp /home/pi/vpar/LICENCA/* /home/pi/Carrefour/VPAR/ 2>/dev/null

# Copia config.ini
cp /home/pi/patente/config.ini /home/pi/Carrefour/VPAR/ 2>/dev/null

# Busca recursiva por todos os diretórios "Licença" e copia arquivos .v2c e .c2v
for dir in $(find /home/pi/vpar -type d -iname "Licença"); do
    find "$dir" -maxdepth 1 -type f \( -iname "*.v2c" -o -iname "*.c2v" \) -exec cp {} /home/pi/Carrefour/VPAR/ \;
done

# Não copia o log EVA 
#Copiar os logs do EVA para a pasta
# cp /var/abastece/eva/* /home/pi/Carrefour/log_EVA/

# Copiar as versões dos serviços
cat /home/pi/Documentos/.img_version.txt > /home/pi/Carrefour/App_Versoes/Imagem_NUC.txt
sudo dpkg -l | grep "integrador" | awk '{print $3}' > /home/pi/Carrefour/App_Versoes/Integrador.txt
pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}' > /home/pi/Carrefour/App_Versoes/Abastece_lib_pi.txt
sudo pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}'  > /home/pi/Carrefour/App_Versoes/Abastece_lib_adm.txt
grep -ia "url" /etc/abastece/integracao/retrofit-integracao.json | head -n1 | cut -d'"' -f4  > /home/pi/Carrefour/App_Versoes/IP_Abastece.txt
echo 'SemParar' | sudo -S grep 'route' /etc/NetworkManager/system-connections/* | awk -F ',' '{print $2}' > /home/pi/Carrefour/App_Versoes/IP_Gateway_Carrefour.txt

dpkg -l abastece | tail -n1 | awk '{print $3}' > /home/pi/Carrefour/App_Versoes/Servico_abastece.txt
cat /var/abastece/imagens/VERSION > /home/pi/Carrefour/App_Versoes/Telas.txt
if [ "$(uname -m)" == "i686" ]; then 
  # Sistema 32 bits
  grep -ia 'sltvs' /var/abastece/SLT/sltStatus.xml | sed -n 's/.*sltvs="\([^"]*\)".*/\1/p' > /home/pi/Carrefour/App_Versoes/SLT.txt
else
  # Sistema 64 bits
  cat /var/abastece/SLT/VERSION > /home/pi/Carrefour/App_Versoes/SATURNO.txt
fi
grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print $10,$11}' > /home/pi/Carrefour/App_Versoes/SuperService.txt
grep -iaoP "Versao.:..........." /var/abastece/forseti/logs/EVF_*_$(date +%Y%m).log | tail -n1 | cut -c9- > /home/pi/Carrefour/App_Versoes/Forseti.txt
grep -o '"version": "[0-9]\{4\}\.[0-9]\{2\}\.[0-9]\{2\}' /home/pi/patente/version.json | cut -c13- > /home/pi/Carrefour/App_Versoes/Patente.txt
cat /var/scanabastece/VERSION > /home/pi/Carrefour/App_Versoes/ScanAbastece.txt
dpkg -l | grep zabbix-agent2 | grep -v "agent2-" | head -n1 | awk '{print $3}' | cut -d ':' -f2 | cut -d '-' -f1 > /home/pi/Carrefour/App_Versoes/Zabbix.txt
tr -d '\r' < /var/data_master/VERSION > /home/pi/Carrefour/App_Versoes/Data_Master.txt
cat /var/DS_SFTP/VERSION > /home/pi/Carrefour/App_Versoes/DS_SFTP.txt
grep -ia "COMPSIS PresVeic v" /var/abastece/compsis/presveic1/log/*_PresVeic.log | awk '{print $7}' | tail -n2 | head -n1 > /home/pi/Carrefour/App_Versoes/Presveic.txt
echo "$(anydesk-client-abastece --get-alias)" | sudo tee /home/pi/Carrefour/App_Versoes/Anydesk_usuario.txt
echo "$(anydesk-client-abastece --get-id)" | sudo tee /home/pi/Carrefour/App_Versoes/Anydesk_id.txt

data=$(date '+%d_%m_%Y' | awk '{print "_"$1,$2,$3}')
cd /home/pi
zip -r carrefour_$cod$data.zip Carrefour
rm -rf Carrefour
rm -rf carrefour.sh
clear
echo -e "                     O BACKUP NÃO EXPORTA A CLI!! FAVOR EFETUAR A EXPORTAÇÃO MANUALMENTE" 
echo -e "                     \033[0;32mO arquivo foi salvo e está disponível em: /home/pi/carrefour_$cod$data.zip\033[0m"
read -p "Pressione enter para prosseguir..."
}

efetua_backup_Posto_Integrado() {
#Apaga os backup anteriores (caso tenha)
rm -rf /home/pi/Posto_Integrado_*.zip
#Copiando os arquivos para manter o backup dos postos Posto_Integrado
cod=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)

#Criando a pasta principal
mkdir -p /home/pi/Posto_Integrado
# Criar a estrutura de subpastas

mkdir -p /home/pi/Posto_Integrado/Banco_de_Dados
mkdir -p /home/pi/Posto_Integrado/Cancela
mkdir -p /home/pi/Posto_Integrado/Certificado
mkdir -p /home/pi/Posto_Integrado/Forseti
mkdir -p /home/pi/Posto_Integrado/Integracao
mkdir -p /home/pi/Posto_Integrado/JSON/LADO1
mkdir -p /home/pi/Posto_Integrado/JSON/LADO2
mkdir -p /home/pi/Posto_Integrado/Placa_de_rede
mkdir -p /home/pi/Posto_Integrado/Presveic/Lado1
mkdir -p /home/pi/Posto_Integrado/Presveic/Lado2
mkdir -p /home/pi/Posto_Integrado/SLT
mkdir -p /home/pi/Posto_Integrado/SuperService
mkdir -p /home/pi/Posto_Integrado/VPAR
mkdir -p /home/pi/Posto_Integrado/App_Versoes
mkdir -p /home/pi/Posto_Integrado/log_EVA

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/dados/abastece.db /home/pi/Posto_Integrado/Banco_de_Dados
cp -r /var/abastece/sequence.json /home/pi/Posto_Integrado/Banco_de_Dados

# Copiar os arquivos do Cancela
cp -r /etc/abastece/cancela1/*.json /home/pi/Posto_Integrado/Cancela

# Copiar os arquivos do certificado NoVPN (caso tenha)
cp -r /var/abastece/certificate/ /home/pi/Posto_Integrado/Certificado/

# Copiar os arquivos da pasta Forseti
cp /var/abastece/forseti/config.json /home/pi/Posto_Integrado/Forseti

# Copiar conteúdo da pasta integração
cp -r /etc/abastece/integracao/* /home/pi/Posto_Integrado/Integracao/

# Copiar arquivos JSON lado 1 e 2
cp /etc/abastece/lado1/*.json /home/pi/Posto_Integrado/JSON/LADO1/
cp /etc/abastece/lado2/*.json /home/pi/Posto_Integrado/JSON/LADO2/

# Copiar conteúdo da placa de rede
sudo cat /etc/NetworkManager/system-connections/* > /home/pi/Posto_Integrado/Placa_de_rede/Placa_de_rede.txt
echo 'SemParar' | sudo -S sudo ip a > /home/pi/Posto_Integrado/Placa_de_rede/config_rede.txt

# Copiar conteúdo da pasta Integração
cp -r /etc/abastece/integracao/* /home/pi/Posto_Integrado/Integracao/

# Copiar os arquivos da pasta SLT
cp /var/abastece/SLT/sltStatus.xml /home/pi/Posto_Integrado/SLT/
cp -r /var/abastece/SLT/Files/Database/slt.database.db /home/pi/Posto_Integrado/SLT/
cp /var/abastece/SLT/SystemFiles/Database/* /home/pi/Posto/Posto_Integrado/SLT/
cp -r /var/abastece/SLT/configpista/* /home/pi/Posto_Integrado/SLT/
sudo grep -oP '(fs=".."|rssie="...")' /var/abastece/SLT/sltStatus.xml > /home/pi/Posto_Integrado/SLT/Potencia_e_RSSI.txt

# Copiar os arquivos da pasta SuperService
cp /var/SuperService/*.ini /home/pi/Posto_Integrado/SuperService/

# Copiar o arquivo de configuração do Presveic - Lado 1 e 2
cp /var/abastece/compsis/presveic1/licenca* /home/pi/Posto_Integrado/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/presveic.ini /home/pi/Posto_Integrado/Presveic/Lado1/
cp /var/abastece/compsis/presveic1/lib* /home/pi/Posto_Integrado/Presveic/Lado1/

cp /var/abastece/compsis/presveic2/licenca* /home/pi/Posto_Integrado/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/presveic.ini /home/pi/Posto_Integrado/Presveic/Lado2/
cp /var/abastece/compsis/presveic2/lib* /home/pi/Posto_Integrado/Presveic/Lado2/

# Copia arquivos .c2v e .v2c de LICENSE KEY (com tratamento de espaços)
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.c2v /home/pi/Posto_Integrado/VPAR/ 2>/dev/null
cp /home/pi/vpar/VPAR/DEPENDENCIES/LICENSE\ KEY/*.v2c /home/pi/Posto_Integrado/VPAR/ 2>/dev/null

# Copia arquivos .c2v e .v2c do diretório VPAR
cp /home/pi/VPAR/*.c2v /home/pi/Posto_Integrado/VPAR/ 2>/dev/null
cp /home/pi/VPAR/*.v2c /home/pi/Posto_Integrado/VPAR/ 2>/dev/null

# Copia todos os arquivos do diretório Licença
cp /home/pi/vpar/Licença/* /home/pi/Posto_Integrado/VPAR/ 2>/dev/null
cp /home/pi/vpar/LICENCA/* /home/pi/Posto_Integrado/VPAR/ 2>/dev/null

# Copia config.ini
cp /home/pi/patente/config.ini /home/pi/Posto_Integrado/VPAR/ 2>/dev/null

# Busca recursiva por todos os diretórios "Licença" e copia arquivos .v2c e .c2v
for dir in $(find /home/pi/vpar -type d -iname "Licença"); do
    find "$dir" -maxdepth 1 -type f \( -iname "*.v2c" -o -iname "*.c2v" \) -exec cp {} /home/pi/Posto_Integrado/VPAR/ \;
done

#Copiar os logs do EVA para a pasta
cp /var/abastece/eva/* /home/pi/Posto_Integrado/log_EVA/

# Copiar as versões dos serviços
cat /home/pi/Documentos/.img_version.txt > /home/pi/Posto_Integrado/App_Versoes/Imagem_NUC.txt
sudo dpkg -l | grep "integrador" | awk '{print $3}' > /home/pi/Posto_Integrado/App_Versoes/Integrador.txt
pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}' > /home/pi/Posto_Integrado/App_Versoes/Abastece_lib_pi.txt
sudo pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}'  > /home/pi/Posto_Integrado/App_Versoes/Abastece_lib_adm.txt
dpkg -l abastece | tail -n1 | awk '{print $3}' > /home/pi/Posto_Integrado/App_Versoes/Servico_abastece.txt
cat /var/abastece/imagens/VERSION > /home/pi/Posto_Integrado/App_Versoes/Telas.txt
if [ "$(uname -m)" == "i686" ]; then 
  # Sistema 32 bits
  grep -ia 'sltvs' /var/abastece/SLT/sltStatus.xml | sed -n 's/.*sltvs="\([^"]*\)".*/\1/p' > /home/pi/Posto_Integrado/App_Versoes/SLT.txt
else
  # Sistema 64 bits
  cat /var/abastece/SLT/VERSION > /home/pi/Posto_Integrado/App_Versoes/SATURNO.txt
fi
grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print $10,$11}' > /home/pi/Posto_Integrado/App_Versoes/SuperService.txt
grep -iaoP "Versao.:..........." /var/abastece/forseti/logs/EVF_*_$(date +%Y%m).log | tail -n1 | cut -c9- > /home/pi/Posto_Integrado/App_Versoes/Forseti.txt
grep -o '"version": "[0-9]\{4\}\.[0-9]\{2\}\.[0-9]\{2\}' /home/pi/patente/version.json | cut -c13- > /home/pi/Posto_Integrado/App_Versoes/Patente.txt
cat /var/scanabastece/VERSION > /home/pi/Posto_Integrado/App_Versoes/ScanAbastece.txt
dpkg -l | grep zabbix-agent2 | grep -v "agent2-" | head -n1 | awk '{print $3}' | cut -d ':' -f2 | cut -d '-' -f1 > /home/pi/Posto_Integrado/App_Versoes/Zabbix.txt
tr -d '\r' < /var/data_master/VERSION > /home/pi/Posto_Integrado/App_Versoes/Data_Master.txt
cat /var/DS_SFTP/VERSION > /home/pi/Posto_Integrado/App_Versoes/DS_SFTP.txt
grep -ia "COMPSIS PresVeic v" /var/abastece/compsis/presveic1/log/*_PresVeic.log | awk '{print $7}' | tail -n2 | head -n1 > /home/pi/Posto_Integrado/App_Versoes/Presveic.txt
echo "$(anydesk-client-abastece --get-alias)" | sudo tee /home/pi/Posto_Integrado/App_Versoes/Anydesk_usuario.txt
echo "$(anydesk-client-abastece --get-id)" | sudo tee /home/pi/Posto_Integrado/App_Versoes/Anydesk_id.txt

data=$(date '+%d_%m_%Y' | awk '{print "_"$1,$2,$3}')
cd /home/pi
zip -r Posto_Integrado_$cod$data.zip Posto_Integrado
rm -rf Posto_Integrado
rm -rf Posto_Integrado.sh
clear
echo -e "                     O BACKUP NÃO EXPORTA A CLI!! FAVOR EFETUAR A EXPORTAÇÃO MANUALMENTE" 
echo -e "                     \033[0;32mO arquivo foi salvo e está disponível em: /home/pi/Posto_Integrado_$cod$data.zip\033[0m"
read -p "Pressione enter para prosseguir..."
}

consulta_checkout() {
clear
ini1=$(grep "codigoConveniado" /etc/abastece/lado1/posto.json | cut -c26-30)
ini2=$(grep -E 'plaza_name=' /var/abastece/SLT/configpista/ifadapter.ini | cut -c12-)
end1=$(hostname -I | grep -ia "172.25." | wc -l | awk '{if ($1 == 1) {print "Endereço IP VPN:                       "} else {print "Endereço NOVPN ANYDESK:                "}}')
end2=$(hostname -I | grep -ia "172.25." | wc -l | awk '{if ($1 == 1) {print "Endereço IP LOCAL:                     "} else {print "Endereço NOVPN ANYDESK ID:             "}}')

# Verifica se existe um IP da faixa 172.25.x.x
ip_found=$(hostname -I | grep -cE "172\.25\.")

if [ "$ip_found" -eq 1 ]; then
    # Não há IP 172.25.x.x — coleta por método alternativo
    conex_1=$(echo 'SemParar' | sudo -S grep -ia "address1" /etc/NetworkManager/system-connections/* 2>/dev/null | \
        cut -d',' -f1 | cut -d'=' -f2 | cut -d'/' -f1 | head -1)
    conex_2=$(hostname -I | awk '{print $2}')
else
    # Existe IP 172.25.x.x — usa anydesk
    conex_1=$(anydesk-client-abastece --get-id 2>/dev/null)
    conex_2=$(anydesk-client-abastece --get-alias 2>/dev/null)
fi

serv_1=$(arch | grep -ia "64" | wc -l | awk '{if ($1 == 0) {print "\033[1;31mi686 - Desatualizado\033[0m"} else {print"\033[1;32mx86_64 - Atualizado\033[0m"}}')
serv_2=$(versao=$(dpkg -l abastece | tail -n1 | awk '{print $3}'); [[ "$versao" == *"24.12.19."* ]] && echo -e "\033[1;32m$versao - Atualizado\033[0m" || echo -e "\033[1;31m$versao - Desatualizado\033[0m") > /dev/null
serv_3=$(telas=$(cat /var/abastece/imagens/VERSION); [[ "$telas" == *"042026"* ]] && echo -e "\033[1;32m$telas - Atualizada\033[0m" || echo -e "\033[1;31m$telas - Desatualizada\033[0m") 
serv_4=$(s_service=$(grep -ia "SuperService v1." /var/SuperService/SuperService.log | awk '{print $10,$11}'); [[ "$s_service" == *"1.42.9.0"* ]] && echo -e "\033[1;32m$s_service - Atualizado\033[0m" || echo -e "\033[1;31m$s_service - Desatualizado\033[0m")
serv_5=$(grep -v "#DEV01" /var/SuperService/SuperService.ini | grep -ia DEV01 | tr ',' ' ' | awk '{print "\033[1;32m" $3 " - " $5 "\033[0m"}')
if [ -f /var/abastece/SLT/sltSaturno4 ]; then
    serv_6="\033[1;33m4 - EM HOMOLOGAÇÃO\033[0m"

elif [ -f /var/abastece/SLT/VERSION ]; then
    serv_6="\033[1;32m3.14 - ATUALIZADO\033[0m"

else
    serv_6="\033[1;31m3.11 - DESATUALIZADO\033[0m"
fi
clear
serv_7=$(fors_1=$(grep -iaoP "Versao.:..........." /var/abastece/forseti/logs/EVF_*_$(date +%Y%m).log | tail -n1 | cut -c9-); [[ "$fors_1" == *"25.08.26.3"* ]] && echo -e "\033[1;32m$fors_1- Atualizado\033[0m" || echo -e "\033[1;31m$fors_1 - Desatualizado\033[0m")
serv_8=$(vpar_0=$(grep -o '"version": "[0-9]\{4\}\.[0-9]\{2\}\.[0-9]\{2\}' /home/pi/patente/version.json | cut -c13-); [[ "$vpar_0" == *"2023.03.22"* ]] && echo -e "\033[1;32m$vpar_0 - Atualizado\033[0m" || echo -e "\033[1;31m$vpar_0 - Desatualizado\033[0m")
serv_9=$(stan1=$(cat /var/abastece/dados/STANDIN_VERSION); [[ "$stan1" == *"11032026"* ]] && echo -e "\033[1;32m$stan1 - Atualizado\033[0m" || echo -e "\033[1;31m$stan1 - Desatualizado\033[0m")
serv_10=$(dm=$(tr -d '\r' < /var/data_master/VERSION); [[ "$dm" == *"1.12.16"* ]] && echo -e "\033[1;32m$dm - Atualizado\033[0m" || echo -e "\033[1;31m$dm - Desatualizado\033[0m")
if [ -f /var/DS_SFTP/VERSION ]; then
    ds_version=$(cat /var/DS_SFTP/VERSION)

    if [ "$ds_version" = "25.11.26" ] || [ "$ds_version" = "26.01.13" ]; then
        serv_11="\033[1;33m${ds_version} - Em Homologação - Não utiliza o Validaabastece\033[0m"

    elif [ "$ds_version" = "24.09.02" ]; then
        serv_11="\033[1;32m${ds_version} - Atualizada\033[0m"

    else
        serv_11="\033[1;31m${ds_version} - Desatualizada\033[0m"
    fi
else
    serv_11=""
fi
serv_12=$(zbix=$(dpkg -l | grep zabbix-age* | grep -v "agent2-" | head -n1 | awk '{print $3}' | cut -d ':' -f2 | cut -d '-' -f1); [[ "$zbix" == *"6.4.8"* ]] && echo -e "\033[1;32m$zbix - Atualizado\033[0m" || echo -e "\033[1;31m$zbix - Desatualizado\033[0m")
serv_12a=$(zbix2=$(cat /etc/zabbix/zabbix_age*/scripts/VERSION); [[ "$zbix2" == *"ZABBIX_11.11.25"* ]] && echo -e "\033[1;32m$zbix2 - Atualizado\033[0m" || echo -e "\033[1;31m$zbix2 - Desatualizado\033[0m")
serv_12b=$(ls -l /home/pi/zabbix-sender/ | wc -l | awk '{if ($1 == 0) {print "\033[1;31mSERVIÇO NÃO INSTALADO\033[0m"} else {print "\033[0;32mSERVIÇO INSTALADO\033[0m"}}')
serv_13=$(tanc=$(jq -r ".supplyLimit" /etc/abastece/lado1/./workflow.json); [[ "$tanc" == *"600"* ]] && echo -e "\033[1;32m$tanc - Atualizado\033[0m" || echo -e "\033[1;31m$tanc - Desatualizado\033[0m")
serv_14=$(scan=$(cat /var/scanabastece/VERSION); [[ "$scan" == *"1.2"* ]] && echo -e "\033[1;32m$scan - Atualizado\033[0m" || echo -e "\033[1;31m$scan - Desatualizado\033[0m")
serv_15=$(list_l=$(find /home/pi/EDI/2.RECEBIMENTO/LAT/Historico -type f -name "*.LAI" -printf '%T@ %p\n' | sort -n | tail -1); ts=$(echo "$list_l" | awk '{print $1}'); p=$(echo "$list_l" | cut -d' ' -f2-); n=$(basename "$p"); [ "$(date -d @"$ts" +%F)" = "$(date +%F)" ] && echo -e "\033[0;32m$n\033[0m" || echo -e "\033[1;31m$n\033[0m")
list_t=$(find /home/pi/EDI/2.RECEBIMENTO/LAT/Historico -type f -name "*.LAT" -printf '%T@ %p\n' | sort -n | tail -1 | while read linha; do marca_tempo=$(echo "$linha" | cut -d' ' -f1); nome_arquivo=$(echo "$linha" | cut -d' ' -f2- | sed "s|/home/pi/EDI/2.RECEBIMENTO/LAT/Historico/||"); data_arquivo=$(date -d "@$marca_tempo" +%Y-%m-%d); inicio_semana=$(date -d "last sunday" +%Y-%m-%d); fim_semana=$(date -d "$inicio_semana +6 days" +%Y-%m-%d); if [[ "$data_arquivo" > "$inicio_semana" && "$data_arquivo" < "$fim_semana" || "$data_arquivo" == "$inicio_semana" || "$data_arquivo" == "$fim_semana" ]]; then echo -e "\033[1;32m$nome_arquivo\033[0m"; else echo -e "\033[1;31m$nome_arquivo\033[0m"; fi; done)
serv_16=$(grep -ia ":8081" /etc/abastece/lado*/sensor.json | wc -l | awk '{if ($1 == 0) {print "\033[0;32mSENSOR FÍSICO\033[0m"} else {print "\033[0;32mPRESVEIC     \033[0m"}}')
serv_17=$(echo 'SemParar' | sudo -S presveicStatus | grep -iac "active" | wc -l | awk '{if ($1 == 0) {print "Fisico"} else {print "Presveic"}}')
# Retorno do status do presveic
if [ "$serv_16" != "$serv_17" ]; then
  version=$(grep -ia "COMPSIS PresVeic v" /var/abastece/compsis/presveic1/log/*_PresVeic.log | awk '{print $7}' | tail -n2 | head -n1)
  license=$(grep -ia "licenca ate:" /var/abastece/compsis/presveic*/log/$(date +%Y*)_PresVeic.log | tail -n1 | awk '{print$5,$6}')
  serv_18="Versão Atual:"
  serv_19="Validade da Licença:"
else
  version=""
  license=""
  
fi
clear
lib_1=$(pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}')
lib_2=$(sudo pip3 show abasteceLib | grep -ia "Version" | awk '{print$2}')
# Comparação
if [ -n "$lib_1" ] && [ -n "$lib_2" ] && [ "$lib_1" != "$lib_2" ]; then
    serv_lib="\033[0;31m- NECESSÁRIO ATUALIZAR\033[0m"
else
    serv_lib=""
fi
lib_3=$(urrlib=$(pip list 2>/dev/null | grep -ia "urllib3" | awk '{print$2}'); [[ "$urrlib" == *"1.25.7"* ]] && echo -e "\033[1;32m$urrlib - Atualizada\033[0m" || echo -e "\033[1;31m$urrlib - Desatualizada\033[0m")
lib_4=$(crypto=$(pip list 2>/dev/null | grep -ia "cryptography" | awk '{print$2}'); [[ "$crypto" == *"42.0.7"* ]] && echo -e "\033[1;32m$crypto - Atualizada\033[0m" || echo -e "\033[1;31m$crypto - Desatualizada\033[0m")
lib_5=$(pyop=$(pip list 2>/dev/null | grep -ia "pyOpenSSL" | awk '{print$2}'); [[ "$pyop" == *"24.2.1"* ]] && echo -e "\033[1;32m$pyop - Atualizada\033[0m" || echo -e "\033[1;31m$pyop - Desatualizada\033[0m")
lib_6=$(reqs=$(pip list 2>/dev/null | grep -ia "requests" | grep -vE "pkcs" | awk '{print$2}'); [[ "$reqs" == *"2.28.1"* ]] && echo -e "\033[1;32m$reqs - Atualizada\033[0m" || echo -e "\033[1;31m$reqs - Desatualizada\033[0m")
lib_7=$(pksc=$(pip list 2>/dev/null | grep -ia "urllib3" | awk '{print$2}'); [[ "$pksc" == *"1.25"* ]] && echo -e "\033[1;32m$pksc - Atualizada\033[0m" || echo -e "\033[1;31m$pksc - Desatualizada\033[0m")

clear
echo -e "===============================================================================" >> /home/pi/Analista.log
echo -e "\t\t\t\033[1;33mCHECKOUT INICIAL - ABASTECE V4\033[0m" >> /home/pi/Analista.log
echo -e "===============================================================================" >> /home/pi/Analista.log
echo -e "\t\t\t\033[1;33m$ini1" - "$ini2\033[0m" >> /home/pi/Analista.log
echo -e "===============================================================================\n" >> /home/pi/Analista.log

if [ -e /home/pi/Documentos/.img_version.txt ]; then
    im_vers=$(cat /home/pi/Documentos/.img_version.txt)
    nuc_version="24.06.17.1"  # Versão mínima que você considera atualizada

    # Comparação para garantir que a versão seja >= nuc_version
    if [ "$(printf '%s\n' "$im_vers" "$nuc_version" | sort -V | tail -n1)" = "$im_vers" ]; then
        echo -e "\033[1;32m$im_vers - IMAGEM NUC ATUALIZADA\033[0m" >> /home/pi/Analista.log
    else
        echo -e "\033[1;31m$im_vers - IMAGEM NUC DESATUALIZADA\033[0m" >> /home/pi/Analista.log
    fi
fi
echo -e "$end1 $conex_1" >> /home/pi/Analista.log
echo -e "$end2 $conex_2" >> /home/pi/Analista.log

echo -e "Arquitetura do S.O:                     $serv_1" >> /home/pi/Analista.log
echo -e "Versão Abastece:                        $serv_2" >> /home/pi/Analista.log
echo -e "Versão Telas Abastece:                  $serv_3" >> /home/pi/Analista.log
echo -e "Versão SuperService:                    $serv_4" >> /home/pi/Analista.log
echo -e "Concentrador:                           $serv_5" >> /home/pi/Analista.log
echo -e "Versão Saturno:                         $serv_6" >> /home/pi/Analista.log
echo -e "Versão Forseti:                         $serv_7" >> /home/pi/Analista.log
echo -e "Versão Vpar:                            $serv_8" >> /home/pi/Analista.log
echo -e "Versão StandIn:                         $serv_9" >> /home/pi/Analista.log
echo -e "Data Master:                            $serv_10" >> /home/pi/Analista.log
echo -e "DS SFTP:                                $serv_11" >> /home/pi/Analista.log
echo -e "Zabbix Agent:                           $serv_12" >> /home/pi/Analista.log
echo -e "Zabbix Versão:                          $serv_12a" >> /home/pi/Analista.log
echo -e "Zabbix Sender:                          $serv_12b" >> /home/pi/Analista.log
echo -e "Valor da Tancada:                       $serv_13" >> /home/pi/Analista.log
echo -e "Scan Abastece:                          $serv_14" >> /home/pi/Analista.log
echo -e "Última lista .LAI:                      $serv_15" >> /home/pi/Analista.log
echo -e "Última lista .LAT:                      $list_t \n" >> /home/pi/Analista.log

echo -e "Tipo de Sensor:                         $serv_16\n" >> /home/pi/Analista.log
echo -e "$serv_18                           $version" >> /home/pi/Analista.log
echo -e "$serv_19                    $license \n" >> /home/pi/Analista.log

echo -e "A biblioteca Abastece (pi):             $lib_1 $serv_lib" >> /home/pi/Analista.log
echo -e "A biblioteca Abastece (root):           $lib_2 $serv_lib \n" >> /home/pi/Analista.log

echo -e "A biblioteca urrlib3:                   $lib_3" >> /home/pi/Analista.log
echo -e "A biblioteca cryptography:              $lib_4" >> /home/pi/Analista.log
echo -e "A biblioteca pyOpenSSL:                 $lib_5" >> /home/pi/Analista.log
echo -e "A biblioteca requests:                  $lib_6" >> /home/pi/Analista.log
echo -e "A biblioteca requests_pkcs12:           $lib_7 \n" >> /home/pi/Analista.log

echo -e "===============================================================================" >> /home/pi/Analista.log
clear
cat /home/pi/Analista.log
rm -rf /home/pi/Analista.log
read -p "Pressione enter para prosseguir..."
}

exit_script() {
    dialog --clear --msgbox "Obrigado por utilizar, espero ter ajudado!!" 5 50
    clear
    find /home/pi/ -maxdepth 1 -type f -name '*.txt*' -delete 2>/dev/null
    find /home/pi/ -maxdepth 1 -type f -name '*.json*' -delete 2>/dev/null
    find /home/pi/ -maxdepth 1 -type f -name '*.zip*' -delete 2>/dev/null
    find /home/pi/ -maxdepth 1 -type f -name '*.pl*' -delete 2>/dev/null
    find /home/pi/ -maxdepth 1 -type f -name '*.log*' -delete 2>/dev/null
    find /home/pi/ -maxdepth 1 -type f -name '*.sh*' -delete 2>/dev/null
    find /var/ -maxdepth 1 -type f -name '*AutorizaTransacaoPostoFachada*' -delete 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /home/pi/healt* 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /home/pi/atualizacao_* 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /AutorizaTransacaoPostoFachada* 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /var/data_master_* 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /var/DS_SFTP_* 2>/dev/null
    echo 'SemParar' | sudo -S rm -rf /var/ValidaChip_* 2>/dev/null
    exit 0
}
show_main_menu