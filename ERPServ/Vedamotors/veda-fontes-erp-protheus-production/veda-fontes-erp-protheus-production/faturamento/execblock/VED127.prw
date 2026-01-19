#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED127       ºAutor                 º Data ³  17/08/07       ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao para itens repetidos em orcamentos e pedidos.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED127()
*****************************
Local i
cRet := ""
cFun := FunName()

if cFun == "MATA410" .OR. cFun == "VED911"
	cRet := M->C6_PRODUTO
	nCont := 0
	nPProd	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="C6_PRODUTO"})
	nPItem	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="C6_ITEM"})
	For i:=1 to len(aCols)
		if M->C6_PRODUTO == aCols[i,nPProd] .AND. aCols[i,nPItem] == aCols[i,nPItem]
		 	cRet := ""     
		 	M->C6_PRODUTO := ""
		 	Alert("Produto já incluído...")
		 	exit
		endif                		
	Next i 
elseIf cFun == "MATA415"
	cRet := M->CK_PRODUTO 
 	DbSelectArea("TMP1")
 	regatu := Recno() 
 	nItem := TMP1->CK_ITEM
	DbGotop()
	While !EOF()
		if M->CK_PRODUTO == TMP1->CK_PRODUTO .AND. nItem != TMP1->CK_ITEM
		 	cRet := ""
		 	M->CK_PRODUTO := ""
		 	Alert("Produto já incluído...")
		 	exit
		endif		
		DbSelectArea("TMP1")
		DbSkip()
	Enddo
	DbGoto(regatu)

Elseif cFun != "RPC"
	cRet := M->UB_PRODUTO
	nCont := 0
	nPProd	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="UB_PRODUTO"})
	nPItem	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="UB_ITEM"})
	For i:=1 to len(aCols)
		if M->UB_PRODUTO == aCols[i,nPProd] .AND. aCols[N,nPItem] != aCols[i,nPItem]
		 	cRet := "" 
		 	M->UB_PRODUTO := ""
		 	Alert("Produto já incluído...")
		 	exit
		endif                		
	Next i 	   
endif

Return(cRet)