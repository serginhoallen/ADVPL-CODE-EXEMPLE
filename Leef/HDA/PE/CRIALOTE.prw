#Include 'Protheus.ch'

User Function CRIALOTE()
	Local _cLote := ""
	
	IF ISINCALLSTACK("MATA103")
		_cLote := "NF"+SD1->D1_DOC+SD1->D1_EMISSAO
	EndIf
	
	
	IF ISINCALLSTACK("MATA681")
		//_cLote := "OP" + SH6->H6_OP + SH6->H6_DTAPONT
		_cLote := "OP" + SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN
	Endif
	
	
	IF ISINCALLSTACK("MATA241")
		_cLote := "D3"+SD3->D3_COD+ SD3->D3_EMISSAO
	EndIf	

Return _clote

