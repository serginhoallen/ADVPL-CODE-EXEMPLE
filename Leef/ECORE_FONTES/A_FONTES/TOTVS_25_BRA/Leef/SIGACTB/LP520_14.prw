#Include 'totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LP520_14  ºAutor  ³Microsiga           º Data ³  02/04/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                    .        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function LP520_14(cNum)

Local aArea := GetArea()
Local aAreaSE1 := SE1->(GetArea())
Local nVarCambial := 0    
Local cQuery := ''       
Local dDataDig 

/*dbSelectArea('SE5')
dbSetOrder(7)
If dbSeek(SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)    
	nValMoeda := SE5->E5_VLMOED2
	nVarLiquida := nValMoeda * SE1->E1_TXMOEDA
	dDataDig := SE5->E5_DTDIGIT
EndIf*/
nValMoeda := SE5->E5_VLMOED2
nVarLiquida := nValMoeda * SE1->E1_TXMOEDA
dDataDig := SE5->E5_DTDIGIT   

alert(str(  nValMoeda,11,2)) 
alert(str(  nVarLiquida,11,2))
alert(dDataDig)
alert(se5->e5_prefixo+' ' +se5->e5_num)
ALERT(STR(SE1->E1_VALOR,11,2))           
ALERT(SE1->E1_NUM)

nPercent:=SE5->E5_VLMOED2 / SE1->E1_VALOR
           
cQuery := " Select E5_DATA, E5_VALOR, E5_VLMOED2, E5_TIPODOC, E5_VLCORRE "
cQuery += " FROM "+RetSqlName("SE5")+" SE5 "
cQuery += " Where "
cQuery += " E5_FILIAL  = '"  + SE1->E1_FILIAL  + "' AND "
cQuery += " E5_PREFIXO = '"  + SE1->E1_PREFIXO + "' AND "
cQuery += " E5_NUMERO  = '"  + SE1->E1_NUM  + "' AND "
cQuery += " E5_PARCELA = '"  + SE1->E1_PARCELA + "' AND "
cQuery += " E5_CLIFOR = '"  + SE1->E1_CLIENTE + "' AND "
cQuery += " E5_LOJA    = '"  + SE1->E1_LOJA    + "' AND "
cQuery += " E5_DTDIGIT    <= '"  + dtos(dDataDig)   + "' AND "
cQuery += " E5_TIPODOC IN ('VM') AND "
//cQuery += " E5_VALOR < 0 AND "
cQuery += " E5_SITUACA <> 'C' AND "
cQuery += " D_E_L_E_T_ = '' "
	
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TEMP",.F.,.T.)            

dbSelectarea("TEMP")
dbGoTop()

While !Eof()
	    
	IF TEMP->E5_VLMOED2 < 0 
		nVarCambial += TEMP->E5_VALOR
	End
	
	dbSelectarea("TEMP")	
	dbSkip()
	
EndDo
		
//dbCloseArea('TEMP')
TEMP->(dbCloseArea())

nVarCambial:=nVarCambial*nPercent

RestArea(aAreaSE1)
RestArea(aArea) 

Return(nVarCambial)