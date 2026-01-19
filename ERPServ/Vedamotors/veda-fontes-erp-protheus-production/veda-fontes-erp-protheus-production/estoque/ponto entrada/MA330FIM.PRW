#INCLUDE "protheus.CH"      
#INCLUDE "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA330FIM   บAutor  ณFabricio Cargnin    บ Data ณ  16/12/17  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE ap๓s o cแlculo do custo m้dio para grava็ใo de campos    บฑฑ
ฑฑบ          ณespecificos do cliente                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function MA330FIM()
************************
Local cPerg:="MA330OK"

/* Substituido pelo MA280FIM()


Pergunte(cPerg,.F.)

If mv_par01==1
	msgRun(  'Realizando atualiza็ใo dos custos no cadastro de produtos...', 'Aguarde...', {||lRet:=fUpdateTM() } )
Endif

Pergunte("MTA330",.F.)

*/

Return

Static function fUpdateTM()
***************************
Local nExec
Local cQuery

Pergunte("MTA330",.F.)

//Conout("Inicio QUERY MA330FIM "+TIME())
FWLogMsg("INFO", /*cTransactionId*/, "MA330FIM", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Inicio QUERY MA330FIM "+TIME(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
	                 

cQuery:=" SELECT B1_COD, SB1.R_E_C_N_O_ REG , B2_VFIM1, B2_QFIM  "
cQuery+=" FROM "+RetSqlName("SB2")+" SB2 (nolock) , "+RetSqlName("SB1")+" SB1 (nolock) "
cQuery+=" WHERE B1_FILIAL='"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*'  AND B1_MSBLQL<>'1' "
cQuery+="  AND B2_FILIAL='"+xFilial("SB2")+"' AND B2_COD=B1_COD AND B2_LOCAL=B1_LOCPAD AND SB2.D_E_L_E_T_<>'*' AND B2_VFIM1<>0 AND B2_QFIM<>0 "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

//Conout("Inicio MA330FIM "+TIME())
FWLogMsg("INFO", /*cTransactionId*/, "MA330FIM", /*cCategory*/, /*cStep*/, /*cMsgId*/, "Inicio MA330FIM "+TIME(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

While 	TMP2->(!Eof())
	SB1->(DBGoto(TMP2->REG))
    Reclock("SB1",.F.)
///    SB1->B1_VDCM1:=TMP2->B2_CM1
    SB1->B1_VDCM1:=TMP2->B2_VFIM1/TMP2->B2_QFIM
    SB1->B1_VDDTCM:=mv_par01
    SB1->(MSUnlock())
	TMP2->(DBSkip())
End

//Conout("FIM MA330FIM "+TIME())
FWLogMsg("INFO", /*cTransactionId*/, "MA330FIM", /*cCategory*/, /*cStep*/, /*cMsgId*/, "FIM MA330FIM "+TIME(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)

Return
