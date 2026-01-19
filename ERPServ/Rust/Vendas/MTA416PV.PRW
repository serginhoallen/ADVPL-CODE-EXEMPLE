#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MTA416PV º Autor ³Cesar Chena         º Data ³ 24/03/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de Entrada para gravacao de campos customizados      º±±
±±º          ³ da proposta para o pedido de venda na efetivacao da venda  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 Rust / Resinar                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTA416PV

Local _lReturn    := .T.
Local _aArea      := GetArea()
Local _aAreaSCJ   := SCJ->(GetArea())
Local _aAreaSCK   := SCK->(GetArea())
Local _aAreaSC5   := SC5->(GetArea())
Local _aAreaSC6   := SC6->(GetArea())
Local nPosEmbl    := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_EMBL'})
Local nPosQtdcli  := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_QTDCLI'})
Local nPosPremb1  := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_PREMB1'})
Local nPosXemblib := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_XEMBLIB'})
Local nPosQtdlib  := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_QTDLIB'})
Local nPosComis1  := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_COMIS1'})
Local nPosUnsven  := aScan(_aHeader, {|x| AllTrim(Upper(x[2]))=='C6_UNSVEN'})
Local nReg := 0
Local aUM := {}
Local aQTDVEN := {}
Local aPRCVEN := {}
Local aCOMIS1 := {}
Local aUNSVEN := {}
Local cNumProp := ""
Local nAcols := Len(_aCols) 

// grava vendedor e comissao da proposta no PV

M->C5_VEND1  := SCJ->CJ_VEND
M->C5_COMIS1 := POSICIONE("SA3",1,XFILIAL("SA3")+SCJ->CJ_VEND,"A3_COMIS")                                             

//--------------------------------------------
               
//MSGBOX(SCK->CK_NUM)
//MSGBOX(M->C5_NUM)
                   
cNumProp := SCK->CK_NUM
DbSelectArea("SCK")
DbSetOrder(1)
DbSeek(xfilial("SCK")+cNumProp)
totreg := 0
While SCK->CK_NUM=cNumProp
	aadd(aUM,CK_UM)
	aadd(aQTDVEN,CK_QTDVEN)
	aadd(aPRCVEN,CK_PRCVEN)
	aadd(aCOMIS1,CK_COMIS1)
	aadd(aUNSVEN,CK_UNSVEN)
	totreg++
	DbSkip()
End             
//msgstop(totreg)
For nReg := 1 to nAcols
	_aCols[nReg,nPosEmbl]    := aUM[nReg]
	_aCols[nReg,nPosQtdcli]  := aQTDVEN[nReg]
	_aCols[nReg,nPosPremb1]  := aPRCVEN[nReg]
	_aCols[nReg,nPosXemblib] := aQTDVEN[nReg]
	_aCols[nReg,nPosQtdlib]  := aQTDVEN[nReg]
	_aCols[nReg,nPosComis1]  := aCOMIS1[nReg]
	_aCols[nReg,nPosUnsven]  := aUNSVEN[nReg]
Next nReg

SCJ->(RestArea(_aAreaSCJ))
SCK->(RestArea(_aAreaSCK))
SC5->(RestArea(_aAreaSC5))
SC6->(RestArea(_aAreaSC6))
RestArea(_aArea)

Return(_lReturn)
