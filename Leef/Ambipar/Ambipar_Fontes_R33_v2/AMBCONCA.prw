#include "protheus.ch"
#include "topconn.ch"
 
/*
* Funcao			: AMBCONCA
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 21/03/2016
* Descrição		: Conecta ao banco de dados da Catraca
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/ 
User Function AMBCONCA(nHnd)
	Local cDB 	:= "MSSQL/DMPACESSOII"
	Local cSrv 	:= "172.19.1.7"
	Local lRet	:= .F.
    
	nHnd := TcLink(cDB,cSrv,7893)

	If nHnd < 0
		Conout("Erro ao conectar com "+cDb+" em "+cSrv)
		//Aviso("Atencao!!!","Erro ao conectar com "+cDb+" em "+cSrv+"...",{"Ok"})
	Else
		TCSETCONN(nHnd)
		lRet := .T.
	Endif
Return(lRet)