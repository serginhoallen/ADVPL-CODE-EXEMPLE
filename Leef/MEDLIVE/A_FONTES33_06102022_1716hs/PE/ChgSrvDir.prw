#include "protheus.ch"

/*
Altera o diretorio padrao da impressao do usuarios para acrescentar o nome do usuario na pasta
Pelo padrao o sistema esta prorizando o grupo onde esta informado só SPOOL.
*/

User Function ChgSrvDir()
Local cRet := "\SPOOL\"

cRet += Alltrim(cUserName) + "\"

Return cRet
