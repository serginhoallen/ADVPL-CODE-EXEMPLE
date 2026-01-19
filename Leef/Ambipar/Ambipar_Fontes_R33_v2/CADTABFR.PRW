#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao				: CADTABFR 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 25/08/2016
* Descrição			: Cadastro de tabela de Frete Agredado / Terceiro
* Observacoes		: 
*/     
USER FUNCTION CADTABFR()  
	
//	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldAlt := "U_ZT1VALALT()" // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.

//	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	Local cVldExc := "U_ZT1VALEXC()" // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZT1->(dbSetOrder(1))
	
	AxCadastro("ZT1","Tabela de Frete Agregado / Terceiro",cVldExc,cVldAlt)	
RETURN()                       


User Function ZT1VALALT()
Local aArea := GetArea()
Local lExist := .F.

if !Inclui
	Return .F.
endif

dbSelectArea("ZT1")
dbSetOrder(1)

lExist := dbSeek(xFilial("ZT1")+M->ZT1_CLIENT+M->ZT1_LOJA+M->ZT1_CDRORI+M->ZT1_CDRDES+M->ZT1_TIPVEI+M->ZT1_FROTA+M->ZT1_TIPVIA+M->ZT1_RETCAR)

if lExist
	Alert("Este frete ja foi cadastrado. Por favor, verifique as informações.")
endif

RestArea(aArea)        

Return !lExist                 


User Function ZT1VALEXC()
Local aArea := GetArea()
Local cQuery := ''
Local lRet := .T.

/*
cQuery := "SELECT * FROM "+RetSqlName("DF1")+" DF1 "
cQuery += "WHERE DF1.D_E_L_E_T_ <> '*' AND "
cQuery += "SUBSTRING(DF1.DF1_FILORI,1,2) = SUBSTRING('"+ZT1->ZT1_FILIAL+"',1,2) AND "
cQuery += "DF1.DF1_CLIDEV = '"+ZT1->ZT1_CLIENT+"' AND "
cQuery += "DF1.DF1_LOJDEV = '"+ZT1->ZT1_LOJA+"' AND "
cQuery += "DF1.DF1_CDRORI = '"+ZT1->ZT1_CDRORI+"' AND "
cQuery += "DF1.DF1_CDRDES = '"+ZT1->ZT1_CDRDES+"'"                

TCQUERY cQuery NEW ALIAS "TMP"
	
if TMP->(!EOF())
	lRet := .F.
	Alert("Este frete ja esta vinculado à um agendamento e não pode ser excluido.")
endif
	
TMP->(dbclosearea())	                   
*/

RestArea(aArea)

Return lRet



