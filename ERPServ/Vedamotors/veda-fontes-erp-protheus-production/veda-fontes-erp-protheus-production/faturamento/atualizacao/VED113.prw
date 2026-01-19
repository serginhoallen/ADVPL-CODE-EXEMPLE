#include "rwmake.ch"
#include "TOPCONN.CH"

User Function VED113()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED113.PRW ºAutor ³                   º Data ³  21/12/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³GATILHO PARA IMPEDIR A DIGITACAO DO CAMPO C6_QTDLIB PARA USUÁRIOS NAO AUTORIZADOS. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Local i 
aLista := {}
AADD(aLista, "SIGA")
AADD(aLista, "ADRIANA")
AADD(aLista, "Adilmar")
AADD(aLista, "Cota") 
AADD(aLista, "Vanessa")       
AADD(aLista, "PAULO")
AADD(aLista, "LIZE")
AADD(aLista, "JEAN")
AADD(aLista, "MICHELE")


lAchou := .F.

for i:=1 to len(aLista)
	if alltrim(substr(cUsuario,7,14)) == aLista[i]
	   lAchou   := .T.	           
	   break
	endif                     
next i

if !lAchou.and.!isBlind()
	nQtdLib := 0 
	MsgBox("Usuario nao tem permissao para alterar campo --> Quantidade Liberada <-- ","Vedamotors","INFO")
  else
	nQtdLib  := M->C6_QTDLIB	           
endif                     


Return(nQtdLib)