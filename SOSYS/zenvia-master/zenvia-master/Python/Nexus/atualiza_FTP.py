import os
import shutil
import os
import paramiko

# Dados de conexão sftp
endereco = 'transmisiones.gbm.gruposantander.com'
login = "sftpzenvia"
senha = "sftpzenvia01"
porta = 6741

# Diretórios das pastas
pasta_nacional = "C:\\Nexus\\PS4\\BR\\inbox\\"
pasta_outros = "C:\\Nexus\\PS4\\Intl\\inbox\\"
pasta_recebidos = 'C:\\Nexus\\PS4\\Recebidos\\'
pasta_enviar = 'C:\\Nexus\\PS4\\Santander\\Outbox\\'
pasta_enviados = 'C:\\Nexus\PS4\\Santander\\Sentbox\\'
pasta_inicial = 'C:\\Nexus\\PS4\\'
arquivo_extrato = "SICSAN"
arquivo_pagamento = "IPHSAN"

# Leio um arquivo para validar se é do banco brasileiro (BRL) ou de outros países
def valida_BRL(diretorio_nome_do_arquivo):
    with open(diretorio_nome_do_arquivo, 'r', encoding="utf-8") as arquivo_texto:
        texto = arquivo_texto.readlines()
        linha = texto[5]
        if 'BRL' in linha[12:15]:
            return 'BRL'
        else:
            return 'OUTROS'

# Move o arquivo para a nova pasta
def move_arquivo(arquivo, pasta_destino):
    if shutil.move(arquivo, pasta_destino):
        return "Arquivo movido com sucesso."
    else:
        return "Erro ao mover o arquivo."

# Faz o upload do arquivo passado para o ftp do Nexus
def upload_arquivos(arquivos, nome_arquivo, endereco, porta,  login, senha):
    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    client.connect(hostname=endereco,port=porta,username=login,password=senha,allow_agent=False,look_for_keys=False)
    sftp = client.open_sftp()
    for arquivo in arquivos:
        sftp.put(arquivo,"./Inbox/" + nome_arquivo)
        move_arquivo(arquivo, pasta_enviados + nome_arquivo)
    sftp.close()

# Lista os arquivos do diretório do FTP para buscar arquivos a serem baixados
def baixar_FTP(endereco, porta, login, senha):
    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    client.connect(hostname=endereco,port=porta,username=login,password=senha,allow_agent=False,look_for_keys=False)
    sftp = client.open_sftp()
    arquivos = sftp.listdir('./Outbox')
    for arquivo in arquivos:
        sftp.get("./Outbox/" + arquivo, pasta_recebidos + arquivo)
    sftp.close()
# Implementando o recebimento de arquivos
baixar_FTP(endereco, porta, login, senha)

# Passando por todos os arquivos da pasta e validando o seu destino
resultados_da_busca = []
tipo_arquivo = ''
for diretorio, dirs, files in os.walk(pasta_recebidos):
    for arquivos in files:
        if arquivo_extrato in arquivos:
            resultados_da_busca.append(os.path.join(diretorio, arquivos))
        else:
            move_arquivo(diretorio + arquivos, pasta_inicial + arquivos)
for arquivo in resultados_da_busca:
    tipo_arquivo = valida_BRL(arquivo)
    if tipo_arquivo == 'BRL':
        move_arquivo(arquivo, pasta_nacional + arquivos)
    else:
        move_arquivo(arquivo, pasta_outros + arquivos)

# Implemento o envio de arquivos
resultados_da_busca = []
for diretorio, dirs, files in os.walk(pasta_enviar):
    for arquivos in files:
        resultados_da_busca.append(os.path.join(diretorio, arquivos))
    if len(resultados_da_busca) > 0:
        upload_arquivos(resultados_da_busca, arquivos, endereco, porta, login, senha)

