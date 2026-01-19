 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"

User Function A410BLCO()
Local nPQtdVen := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_QTDV EN' })
Local nPPrcVen := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_PRCVEN' })
Local nPPrUnit := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_PRUNIT' }) 
Local nPValor  := aScan(PARAMIXB[1],{|x| AllTrim(x[2])=='C6_VALOR' })
//alert ('PE A410BLCO - ')   
u_zArrToTxt(PARAMIXB[2], .T., "E:\PARAMIXB2_A410BLCO.txt")

//PARAMIXB[2][nPPrcVen] := 10 
//PARAMIXB[2][nPPrUnit] := 10
//PARAMIXB[2][nPValor ] := A410Arred(PARAMIXB[2][nPQtdVen]*PARAMIXB[2][nPPrcVen],'C6_VALOR')
Return PARAMIXB[2] 

