## **Passo 1 – Subir um PostgreSQL no Docker**

Roda esse comando (ele já cria o banco, usuário e senha):

```
docker run --name meu_postgres -e POSTGRES_USER=sergio -e POSTGRES_PASSWORD=123456 -e POSTGRES_DB=chamados -p 5432:5432 -d postgres
```
- `--name meu_postgres` → nome do container.
    
- `-e` → variáveis de ambiente (usuário, senha, banco inicial).
    
- `-p 5432:5432` → expõe a porta 5432 do container na sua máquina.
    
- `-d postgres` → usa imagem oficial do PostgreSQL e roda em background.

Verifica se subiu 
```
docker ps
```
Deve aparecer algo tipo:
```
CONTAINER ID   IMAGE      COMMAND                  STATUS        PORTS xxxxxx         postgres   "docker-entrypoint..."   Up ...        0.0.0.0:5432->5432/tcp
```