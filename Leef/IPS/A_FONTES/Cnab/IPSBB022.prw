#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ips0225 							  º Autor ³ ulisses           							          º Data ³  13/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Este programa tem o objetivo de   incrementar sequencia no º±±
±±º          ³ arquivo envio do contas a pagar banco do brasil            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IPSBB022(NN)

local nRR,NN
nRR:=0
If nn == 1
	DBSELECTAREA("SX6")
	DBSEEK("  " + "IP_REGCNAB")
	RECLOCK("SX6",.F.)
	SX6->X6_CONTEUD:="0"
	Msunlock()
    NRR:="0001"
Elseif nn == 2
	NRR:=GETMV("IP_REGCNAB",.F.)
	NRR:= VAL(nRR) + 1
	NRR:=STRZERO(nRR,5)
	DBSELECTAREA("SX6")
	DBSEEK("  " + "IP_REGCNAB")
	RECLOCK("SX6",.F.)
	SX6->X6_CONTEUD:=NRR
	Msunlock()
Elseif nn == 3
	NRR:=GETMV("IP_REGCNAB",.F.)
	NRR:= VAL(nRR) + 2
	NRR:=STRZERO(nRR,6)
	DBSELECTAREA("SX6")
	DBSEEK("  " + "IP_REGCNAB")
	RECLOCK("SX6",.F.)
	SX6->X6_CONTEUD:=NRR
	Msunlock()
Elseif nn == 4
	NRR:=GETMV("IP_REGCNAB",.F.)
	NRR:= VAL(nRR) + 2
	NRR:=STRZERO(nRR,6)
	DBSELECTAREA("SX6")
	DBSEEK("  " + "IP_REGCNAB")
	RECLOCK("SX6",.F.)
	SX6->X6_CONTEUD:=NRR
	Msunlock()

Endif

Return(nRR)

