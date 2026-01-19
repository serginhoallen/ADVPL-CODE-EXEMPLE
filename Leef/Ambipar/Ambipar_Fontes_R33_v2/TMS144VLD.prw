#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "TBICONN.CH  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMS144VLD บAutor  ณ Ricardo Rey        บ Data ณ  18/01/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE para valida็ใo das altera็๕es da viagem                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function TMS144VLD()
Local lRet  := .T.
Local nOpcx := PARAMIXB[1]
Local cQuery
                       
if Alltrim(FunName()) <> "TMSA144A"
	Return lRet
endif


If nOpcx == 4

	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("DUD")+ " DUD "
	cQuery += "WHERE DUD.D_E_L_E_T_ <> '*' AND "
	cQuery += "DUD.DUD_FILIAL = '"+xFilial("DUD")+"' AND "
	cQuery += "DUD.DUD_FILORI = '" + M->DTQ_FILORI + "' AND "
	cQuery += "DUD.DUD_SERIE  <> 'COL' AND ("
	cQuery += "DUD.DUD_VIAGEM = '" + M->DTQ_VIAGEM + "' OR "
	cQuery += "DUD.DUD_NUMVGE = '" + M->DTQ_VIAGEM + "') "
	
	TCQUERY cQuery NEW ALIAS "TMP"
	
	if TMP->(!EOF())
		lRet := .F.
		Alert("Esta viagem jแ possui CT-e vinculado. Nใo ้ possivel realizar altera็ใo.")
	endif
	
	TMP->(dbclosearea())	

endif

Return lRet




