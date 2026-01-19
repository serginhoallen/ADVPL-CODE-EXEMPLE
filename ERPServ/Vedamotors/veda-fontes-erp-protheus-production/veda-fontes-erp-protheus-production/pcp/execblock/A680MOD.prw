#Include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A680MOD  ºAutor  ³Fabricio Cargnin    º Data ³  31/01/20   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Complemento do PE MT681BUT para gravação das matriculas na º±±
±±º          ³ tabela auxiliar customizada                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function A680MOD()
***********************
Local nQtdeReqMOD:=PARAMIXB
Local i

If Funname()=="MATA681" .and.Type("a_VDMatriculas") == "A"

	If len(a_VDMatriculas)>0
		For i:=1 to len(a_VDMatriculas)
			RecLock("ZH6",.T.)
			ZH6->ZH6_FILIAL := xFilial("ZH6")
			ZH6->ZH6_OP:= SH6->H6_OP
			ZH6->ZH6_OPERAC:= SH6->H6_OPERAC
			ZH6->ZH6_RECURS	:= SH6->H6_RECURSO
			ZH6->ZH6_MAT := a_VDMatriculas[i]
			ZH6->ZH6_PERCEN := (1 / LEN(a_VDMatriculas))            
			ZH6->ZH6_TIPO := "A"
			ZH6->ZH6_IDENT := SH6->H6_IDENT
			ZH6->(MsUnLock())
		Next i 
	Endif

	a_VDMatriculas:=nil

Endif

If SH6->H6_QTDPROD==0 .AND. !Empty(SH6->H6_DIFREAL) 
	nQtdeReqMOD:=VAL(Subs(SH6->H6_DIFREAL,1,2))+(VAL(Subs(SH6->H6_DIFREAL,4,2))/60)
Endif

If SH6->H6_QTDPROD<>0 .AND. !Empty(SH6->H6_TEMPO) 
///	nTempo:=Round(val(subst(SH6->H6_TEMPO,1,3))+(VAL(subst(SH6->H6_TEMPO,5,2))/60))
	nQtdeReqMOD:=A680QtMod()
Endif

Return nQtdeReqMOD
