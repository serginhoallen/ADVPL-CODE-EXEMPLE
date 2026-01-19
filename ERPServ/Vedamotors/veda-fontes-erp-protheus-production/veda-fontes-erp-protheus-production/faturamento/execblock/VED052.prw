#include "rwmake.ch"
#include "topconn.ch"

User Function VED052

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VED052  Autor: Ivan                    Data:27/07/02		   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo C6_QTDENT base nos itens do SC9 para os     ³±±
±±             respectivos pedidos dos mv_par01 e mv_par02                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
PRIVATE cPerg := "VED052"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Pedido de                            ³
//³ mv_par02             // Pedido ate                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("VED052",.T.)
/*
Processa({|| Roda()}, 'Acerto QTDENT -> SC6.')
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return

Static Function Roda()

cQry := ""
cQry += "SELECT COUNT(*) AS TOT FROM " + RetSQLName("SC6") + " "
cQry += "WHERE D_E_L_E_T_ <> '*' AND "
cQry += "C6_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "

if Select("REG")<>0
   DbSelectArea("REG")
   DbCloseArea("REG")
endif
TCQUERY cQry NEW ALIAS "REG"    
nReg := REG->TOT
DbCloseArea("REG")

ProcRegua(nReg)

cQry := ""
cQry += "SELECT C6_NUM, C6_PRODUTO, C6_ITEM, C6_QTDVEN, C6_QTDENT FROM " + RetSQLName("SC6") +" "
cQry += "WHERE D_E_L_E_T_ <> '*' AND "
cQry += "C6_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
if Select("QRY")<>0
	DbSelectArea("QRY")
	DbCloseArea("QRY")
endif
TCQUERY cQry NEW ALIAS "QRY"
DbSelectArea("QRY")                 
DbGotop()
nCont:= 0
cPed := space(06)
While !EOF()          
    nCont += 1
	IncProc("Processando Registro: " + strzero(nCont,6) + "/" + strzero(nReg,6))
	cQry := ""
	//cQry += "SELECT SUM(C9_QTDLIB) AS TOT FROM " + RetSQLName("SC9") +" "
	//cQry += "WHERE D_E_L_E_T_ <> '*'               AND "
	//cQry += "C9_PEDIDO  = '" + QRY->C6_NUM     +"' AND "
	//cQry += "C9_PRODUTO = '" + QRY->C6_PRODUTO +"' AND "
	//cQry += "C9_ITEM    = '" + QRY->C6_ITEM    +"'"
	
	cQry += "SELECT SUM(D2_QUANT) AS TOT FROM " + RetSQLName("SD2") +" "
	cQry += "WHERE D_E_L_E_T_ <> '*'               AND "
	cQry += "D2_PEDIDO  = '" + QRY->C6_NUM     +"' AND "
	cQry += "D2_COD     = '" + QRY->C6_PRODUTO +"' AND "
	cQry += "D2_ITEMPV  = '" + QRY->C6_ITEM    +"'"
		
	if Select("TOT")<>0
		DbSelectArea("TOT")
		DbCloseArea("TOT")
	endif	
	TCQUERY cQry NEW ALIAS "TOT"
	nTot := TOT->TOT
	DbCloseArea("TOT")
	DbSelectArea("SC6")
	DbSetOrder(1)
	DbGotop()
	if DbSeek(xFilial("SC6")+ QRY->C6_NUM + QRY->C6_ITEM + QRY->C6_PRODUTO,.T.)
		RecLock("SC6",.F.)
		SC6->C6_QTDENT := nTot
		MsUnLock("SC6")	
	endif	                 
	
	cPed := QRY->C6_NUM //Guarda o Nr. do Pedidos antes de ir para o próximo
	DbSelectArea("QRY")
	DbSkip()          
	if QRY->C6_NUM <> cPed .OR. EOF()
		cQry := ""
		cQry += "SELECT COUNT(*) AS TOT FROM " + RetSQLName("SC6") + " "
		cQry += "WHERE D_E_L_E_T_ <> '*'  AND "
		cQry += "C6_NUM = '" + cPed + "'  AND "
		cQry += "C6_QTDENT < C6_QTDVEN AND C6_BLQ<>'R'"
		if Select("ENT")<>0
			DbSelectArea("ENT")
			DbCloseArea("ENT")
		endif		
		TCQUERY cQry NEW ALIAS "ENT"
		nEnt := ENT->TOT
		DbCloseArea("ENT")
		if nEnt == 0
			cQry := ""
			cQry += "SELECT C9_NFISCAL, C9_SERIENF FROM " + RetSQLName("SC9") + " "
			cQry += "WHERE D_E_L_E_T_<> '*' AND C9_PEDIDO = '" + cPed + "' "
			cQry += "ORDER BY C9_NFISCAL DESC"
			if Select("PED")<>0
				DbSelectArea("PED")
				DbCloseArea("PED")
			endif
			TCQUERY cQry NEW ALIAS "PED"
			DbSelectArea("PED")
			DbGotop()
			DbSelectArea("SC5")
			DbSetOrder(1)
			if DbSeek(xFilial("SC5")+cPed,.T.)
				RecLock("SC5",.F.)
				SC5->C5_NOTA    := PED->C9_NFISCAL
				SC5->C5_SERIE   := PED->C9_SERIENF
				SC5->C5_LIBEROK := "S"
				MsUnLock("SC5")
			endif              
			DbCloseArea("PED")
			
			cQry := ""
			cQry += "SELECT "
			cQry += "(SELECT COUNT(*) FROM SC6010 WHERE D_E_L_E_T_ <> '*' AND C6_NUM = '" + cPed + "') AS TOTITENS, "
			cQry += "(SELECT COUNT(*) FROM SC6010 WHERE D_E_L_E_T_ <> '*' AND C6_NUM = '" + cPed + "' AND C6_BLQ='R') AS TOTBLQ "
			cQry += "FROM SC5010 "
			cQry += "WHERE C5_NUM = '" + cPed + "' "
			if Select("RES")<>0
				DbSelectArea("RES")
				DbCloseArea("RES")
			endif			
			TCQUERY cQry NEW ALIAS "RES"
			if RES->TOTITENS == RES->TOTBLQ
				DbSelectArea("SC5")
				DbSetOrder(1)
				if DbSeek(xFilial("SC5")+cPed,.T.)
					RecLock("SC5",.F.)
					SC5->C5_NOTA    := "XXXXXX"
					SC5->C5_LIBEROK := "S"
					MsUnLock("SC5")
				endif  				
			endif
			DbCloseArea("RES")					
		endif		                 
	endif
	DbSelectArea("QRY")
End
DbCloseArea("QRY")
MsgBox("Processo Concluido.","SC6","INFO")

Return