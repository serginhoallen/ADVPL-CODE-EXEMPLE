#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED199    บAutor  ณFabricio Cargnin    บ Data ณ  14/08/19   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para importacao de estruturas SERVITEC            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VEDIMPG1()
************************
Local cQuery:=""

cQuery:=" SELECT COD, COMP, QTD, OBS FROM ESTRUTURAIMPORT WHERE D_E_L_E_T_<>'*' " 
cQuery+=" AND NOT EXISTS (SELECT G1_COD FROM SG1010 WHERE G1_FILIAL=' ' AND G1_COD=COD AND SG1010.D_E_L_E_T_<>'*') "
cQuery+=" ORDER BY COD, COMP "

If !Empty(Select("QRY"))
	dbSelectArea("QRY")
	dbCloseArea()
Endif

TCQuery cQuery NEW ALIAS "QRY"

While QRY->(!Eof())

	MsgRun(  "Importando Estrutura do produto  "+QRY->COD ,"Aguarde", {||  fInclui(QRY->COD) } ) 

End


Return


Static Function fInclui(cCod,cComp,cTRT,nQuantAtu)
**************************************************
Local aCab  :={}
Local aItem := {}
Local aGets	:= {}
Local lOK	:= .T.
Local cString
Local nOpc := 4
Local lRet:=.T.
Local cRevAtu:=""
Private lMsErroAuto := .F.

SB1->(DBSetOrder(1))

If SB1->(DBSeek(xFilial("SB1")+cCod))

	nOpc:=3
	
	SB1->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+cCod))
	
	aItem:={}
	
	aCab := {	{"G1_COD"		,SB1->B1_COD		,NIL},;
	{"G1_QUANT"		,1   		,NIL},;
	{"ATUREVSB1"	,"S"   		,NIL},;
	{"NIVALT"		,"N"				,NIL}} //A variavel NIVALT eh utilizada pra recalcular ou nao a estrutura
	
	cIni:="01"
	cFim:="99"
	While QRY->(!Eof()).and. padr(QRY->COD,15)==SB1->B1_COD
			
		aGets := {}
		aadd(aGets,	{"G1_COD"		,SB1->B1_COD	,NIL})
		aadd(aGets,	{"G1_COMP"		,QRY->COMP		,NIL})
		aadd(aGets,	{"G1_OBS"		,"IMPSG1:"+QRY->OBS		,NIL})
		aadd(aGets,	{"G1_QUANT"		,QRY->QTD		,NIL})
		
		aadd(aItem,aGets)
		
		QRY->(DBSkip())
		
	End
	
	MSExecAuto({|x,y,z| mata200(x,y,z)},aCab,aItem,nOpc) //Inclusao
	
	If lMsErroAuto
		MostraErro()
		lRet:=.F.
	Endif
Else
	QRY->(DBSkip())
Endif
	
Return	