#INCLUDE "protheus.ch"   
#INCLUDE "RWMAKE.CH"
#Include "TOPCONN.CH"

*-------------------------------------------------*
//AJUSTANDO VERBAS APOS CALCULO MENSAL DO PONTO //
*-------------------------------------------------*
User Function UraClPon() 

//EXECUTANDO A ROTINA PADRAO
PONM080()


If  ApMsgNoYes( "Deseja ajustar as verbas do Banco de Horas ?", "AJUSTE - BANCO DE HORAS" )
	If  ApMsgNoYes( "Foi realizado backup FULL da tabela SPB ?", "BACKUP - SPB" )
		fFazUpd__()
		MsgAlert("Ajustes realizados ... ")
	EndIf
EndIf

Return  

Static Function	fFazUpd__()

Local cUpd__	:= ""

	cUpd__ := ""
	cUpd__ := "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '318' FROM " + RETSQLNAME("SPB") + " A, " + RETSQLNAME("SRA") + " B "
	cUpd__ += "WHERE A.PB_FILIAL = B.RA_FILIAL  "
	cUpd__ += "AND A.PB_MAT = B.RA_MAT  "
	cUpd__ += "AND B.RA_SINDICA IN ('20','21','22') "
	cUpd__ += "AND A.PB_PD  = '317' "  
	
	MsgAlert(cUpd__)
	//TcSqlExec(cUpd__)   
	
	cUpd__ := ""
	cUpd__ := "UPDATE " + RETSQLNAME("SPB") + " SET PB_PD = '319' FROM " + RETSQLNAME("SPB") + " A, " + RETSQLNAME("SRA") + " B "
	cUpd__ += "WHERE A.PB_FILIAL = B.RA_FILIAL  "
	cUpd__ += "AND A.PB_MAT = B.RA_MAT  "
	cUpd__ += "AND B.RA_SINDICA IN ('10','11') "
	cUpd__ += "AND A.PB_PD  = '317' "  
	TcSqlExec(cUpd__)	

Return