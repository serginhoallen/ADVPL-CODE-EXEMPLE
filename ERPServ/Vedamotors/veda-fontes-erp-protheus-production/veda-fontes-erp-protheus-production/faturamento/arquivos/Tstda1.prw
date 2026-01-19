#INCLUDE "rwmake.ch"
#include "topconn.ch" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTSTDA1      บ Autor ณ Adriano          บ Data ณ  21/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP5 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function TSTDA1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Processa({|| RunCont() },"PROCESSANDO REGISTRO...")
Return

Static Function RunCont
***********************
cQry  := ""
cQry  += "SELECT COUNT(*) AS TOT FROM DA1010 WHERE D_E_L_E_T_ <> '*' "
cQry  += "AND DA1_CODTAB = '6' "
If Select("TAB") <> 0
	dbSelectArea("QTD")
	dbCloseArea("QTD")
Endif
TCQUERY cQry NEW ALIAS "QTD"
DbSelectArea("QTD")
nReg := QTD->TOT
DbCloseArea("QTD")

cQry  := ""
cQry  += "SELECT DA1_CODPRO, DA1_PRCVEN FROM DA1010 WHERE D_E_L_E_T_ <> '*' "
cQry  += "AND DA1_CODTAB = '6' "
If Select("TAB") <> 0
	dbSelectArea("TAB")
	dbCloseArea("TAB")
Endif
TCQUERY cQry NEW ALIAS "TAB"
DbSelectArea("TAB")
DbGotop()
ProcRegua(nReg)
WHILE !EOF()
	Incproc("Processando Produto --> " + TAB->DA1_CODPRO)
	dbSelectArea("SB1")
	dbSetOrder(1)
	if DBSeek(xFilial("SB1")+TAB->DA1_CODPRO,.F.)
	   //VALIDAวรO	
	   if ALLTRIM(SB1->B1_ORIGEM) <> "1"
	      RecLock("SB1",.F.)
	      SB1->B1_CUSTD := TAB->DA1_PRCVEN
	       MSUNLOCK("SB1")
	    endif
	    //FIM VALIDAวรO
        end if  
	dbSelectArea("TAB")
	dbskip()
EndDo

Return