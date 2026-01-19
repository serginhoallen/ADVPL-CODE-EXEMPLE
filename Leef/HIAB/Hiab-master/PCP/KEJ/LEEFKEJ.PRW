/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³trocakej    ºAutor ³Leef Tecnologia     º Data ³  07/04/22  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Para alteracao do empenho da OP de KIT EMBARQUE             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 12                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//SX3 VALIDUSER
//SH6->H6_OPERAC
//u_trocakej(M->H6_OP)

user function trocakej(cpOP)
	local areakej:=getarea()
	local lseg:= .T.
	dbselectarea("SD4")
	dbsetorder(2)
	dbseek(xfilial("SD4")+cpOp+"KEJ",.T.)
	While !EOF() .and. SD4->(D4_FILIAL+D4_OP+LEFT(D4_COD,3)) == xfilial("SD4")+cpOp+"KEJ"
		if SD4->D4_LOCAL <> "J1"
			RecLock('SD4',.f.)
			SD4->D4_LOCAL := "J1"
			MsUnlock()
		endif
		SD4->(dbSkip())
	End
	restarea(areakej)
return lseg





