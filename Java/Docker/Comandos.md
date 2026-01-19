## Para ativar o docker

```
docker ps
```
### Roda o terminal do ubunto 

```
docker run -it ubuntu bash
```
### Roda uma interação "it" de interative 

```
docker run -it
```
## Para parar um container docker

```
docker ps

CONTAINER ID   IMAGE     COMMAND   CREATED         STATUS         PORTS     NAMES
b88daebb2baa   ubuntu    "bash"    5 minutes ago   Up 5 minutes            

docker stop b88daebb2baa  <== Parar o docker
```
## Para iniciar um container docker

```
docker start b88daebb2baa  <== iniciar o docker
```
## Para iniciar e rodar um container docker

```
docker exec -iti "container id" bash
```
## Para visualizar os container docker e seus id:

![[Pasted image 20250921210611.png]]

