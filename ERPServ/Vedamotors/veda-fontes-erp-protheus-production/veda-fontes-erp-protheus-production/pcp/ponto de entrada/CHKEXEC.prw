#include 'protheus.ch'
#include 'topconn.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCHKEXEC   บAutor  ณFabricio Cargnin    บ Data ณ  20/11/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPonto de entrada na execucao de uma rotina chamada do menu  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CHKEXEC
*********************
Local cFuncao 	:= ParamIXB
Local cGrpAlert :=SuperGetMV("VD_GRPALER",.F.,"000018")
Local lAlert	:= U_hasGroup(cGrpAlert,.f.) //Alterado parametro do Adm para .F. pois o Contador possui permissใo Adm.
Local lRet		:=.T.

Private cPVUrgen:=""

If lAlert
	If fVerPVUrg()
		Alert("Foram localizados pedidos que necessitam de analise imediata do PCP, verifique o(s) pedido(s): "+cPVUrgen)
	Endif
Endif

Return lRet


Static Function fVerPVUrg()
***************************
Local lRet:=.F.


cQuery:= " SELECT C5_NUM  "
cQuery+= " FROM "
cQuery+= " 		"+RetSqlTab("SC5") 
cQuery+= " WHERE"
cQuery+= " 	C5_FILIAL='"+xFilial("SC5")+"' AND " 
cQuery+= " 	C5_ZNIVURG='U' AND " 
cQuery+= " 	SC5.D_E_L_E_T_<>'*' "

If Select("QRYURG") > 0
	dbSelectARea("QRYURG")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRYURG"

While QRYURG->(!Eof())
	cPVUrgen+=QRYURG->C5_NUM+","
	QRYURG->(DBSkip())
	lRet:=.T.
End


Return lRet

