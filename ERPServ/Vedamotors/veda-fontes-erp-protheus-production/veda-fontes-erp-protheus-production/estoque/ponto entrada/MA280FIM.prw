#Include "Protheus.ch"
#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMA280FIM  บAutor  ณFabricio Cargnin    บ Data ณ  07/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPE para atualizar campo especifico custo plasson no SB9     บฑฑ
ฑฑบ          ณno momento do fechamento mesal do estoque                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MA280FIM()
************************


If cFilant=="01"
	msgRun(  'Realizando atualiza็ใo dos custos no cadastro de produtos...', 'Aguarde...', {||lRet:=f280fim() } )
Endif

Return

Static Function f280fim()
*************************
Local cQuery
Local aDemandas:={}
/// Variแvel dDatafech publicada no PE A280OK()

cQuery:=" SELECT B1_COD, SB1.R_E_C_N_O_ REG , B9_CM1, SB9.R_E_C_N_O_ REGB9  "
cQuery+=" FROM "+RetSqlName("SB9")+" SB9 (nolock) , "+RetSqlName("SB1")+" SB1 (nolock) "
cQuery+=" WHERE B1_FILIAL='"+xFilial("SB1")+"' AND SB1.D_E_L_E_T_<>'*'  AND B1_MSBLQL<>'1' "
cQuery+="  AND B9_FILIAL='"+xFilial("SB9")+"' AND B9_COD=B1_COD AND B9_LOCAL=B1_LOCPAD AND B9_CM1<>0 AND B9_DATA='"+DTOS(dDatafech)+"' AND SB9.D_E_L_E_T_<>'*'  "

If Select("TMP2") <> 0
	TMP2->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.T.,.F.)

Conout("Inicio MA280FIM "+TIME())

While 	TMP2->(!Eof())
	SB1->(DBGoto(TMP2->REG))
    
    If TMP2->B9_CM1>-999999 .and. TMP2->B9_CM1<9999999 
	    Reclock("SB1",.F.)
	    SB1->B1_VDCM1:=TMP2->B9_CM1
	    SB1->B1_VDDTCM:=dDatafech
	    SB1->(MSUnlock())
    Endif

	aDemandas:=U_VDCalcEx(SB1->B1_COD, dDataFech)

	SB9->(DBGoto(TMP2->REGB9))
    Reclock("SB9",.F.)
    SB9->B9_DEMAN06:=aDemandas[1]
    SB9->B9_DEMAN09:=aDemandas[2]
    SB9->B9_DEMAN12:=aDemandas[3]
    SB9->(MSUnlock())

	TMP2->(DBSkip())

End

Conout("FIM MA280FIM "+TIME())

Return      

User Function FTESTEDEM()

aDemandas:=U_VDCalcEx("M730902002010Z", ctod("31/12/2018"))

Return             

User function fTesteFech()
Private dDatafech:=CTOD("31/05/2021")

u_MA280FIM()

Return



