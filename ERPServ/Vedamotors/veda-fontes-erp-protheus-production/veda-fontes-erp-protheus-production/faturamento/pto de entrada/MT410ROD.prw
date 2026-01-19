
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT410ROD  ºAutor  ³Fabricio Cargnin    º Data ³  06/06/2019 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MT410ROD()
************************

Local bCargo := ParamIxb[1]

Local nTotQtd := U_VD410PCM()

Eval(ParamIxb[1],"Pcs : "+cValToChar(nTotQtd)+" | "+SubStr(AllTrim(ParamIxb[2]),1,29), ParamIxb[3], ParamIxb[4], ParamIxb[5])

Return


User Function VD410PCM()   /// Calcula peças com pedido em memória
************************

Local i := 1
Local nPosQtd 	:= aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "C6_QTDVEN"})
Local nPosIt  	:= aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "C6_ITEM"})
Local nPosBlq 	:= aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "C6_BLQ"})
Local aAreaSC6	:=SC6->(GetArea())              
Local nQtdEnt	:=0
Local nTotQtd	:=0

SC6->(DBSetOrder(1))

For i := 1 to Len(aCols)
	if !aCols[i][Len(aHeader)+1].and.Empty(aCols[i][nPosBlq])
		If SC6->(DbSeek(xFilial("SC6")+M->C5_NUM+aCols[i][nPosIt]))
        	nQtdEnt:=SC6->C6_QTDENT
		Else
        	nQtdEnt:=0
		Endif
		nTotQtd += ( aCols[i][nPosQtd] - nQtdEnt )
	Endif
Next i

RestArea(aAreaSC6)

Return nTotQtd


User Function VD410PCB(cNumPed)/// Calcula peças com pedido já gravado no banco
*******************************
Local nTotQtd	:=0
Local cQuery:=""

cQuery:=" SELECT SUM(C6_QTDVEN-C6_QTDENT) C6_QTDVEN FROM "+RetSqlTab("SC6")
cQuery+=" WHERE "+RetSqlCond("SC6")+" AND C6_BLQ=' ' AND C6_QTDENT<C6_QTDVEN "

If Select("QRYSC6") <> 0
	QRYSC6->(dbCloseArea())
End

DbUseArea(.T.,'TOPCONN',TCGenQry(,,cQuery),"QRYSC6",.T.,.F.)

nTotQtd:=QRYSC6->C6_QTDVEN

QRYSC6->(dbCloseArea())

Return nTotQtd
