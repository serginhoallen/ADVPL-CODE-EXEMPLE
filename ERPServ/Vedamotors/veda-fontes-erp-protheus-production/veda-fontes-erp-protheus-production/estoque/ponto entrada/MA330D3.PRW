#include "protheus.ch"


User Function MA330D3()
Local aPropff:={0,0,0,0,0}
If SD3->D3_CUSTO1=0 .and. SD3->D3_LOCAL='99' .and. SD3->D3_TIPO='XE' .AND. SD3->D3_QUANT<1 .and. SD3->D3_CF $ ('/RE0/RE1/RE2/DE0/DE1/DE2/')
	Reclock("SD3",.F.)
	SD3->D3_CUSTO1:=0.01
	SD3->(MSUnlock())
	SB2->(DBSetOrder(1))
	If SB2->(DBSeek(xFilial('SB2')+SD3->(D3_COD+D3_LOCAL)))
		Reclock("SB2",.F.)
		SB2->B2_VFIM1+=If(Subs(SD3->D3_CF,1,2)=="RE",SD3->D3_CUSTO1*(-1),SD3->D3_CUSTO1)
		SB2->(MSUnlock())
	Endif
	/// B2FimComD3(NIL,NIL,aPropff,.T.)
Endif

Return

User function TSTB2FIM()
Local aPropff:={0,0,0,0,0}
SD3->(DBGoto(4215615))
B2FimComD3(NIL,NIL,aPropff,.T.)

Return