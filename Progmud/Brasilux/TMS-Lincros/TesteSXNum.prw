//Bibliotecas
#INCLUDE "totvs.ch"
#INCLUDE "restful.ch"
#include "protheus.ch"
#INCLUDE "TBICONN.CH"
#Include "TopConn.ch"
//Função
//Função
user Function TesteSXNum()

	local cTeste := ""
	Local cLastZZ :=  ""

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "010101" MODULO 'FIN' TABLES 'SC5,SZZ,ZZW,SC2,SC7'

    DbSelectArea("SC5")
    Dbsetorder(1)
 

	cLastZZ := GETSXENUM("SZZ","ZZ_LOTE")


	Alert(cLastZZ)



return
