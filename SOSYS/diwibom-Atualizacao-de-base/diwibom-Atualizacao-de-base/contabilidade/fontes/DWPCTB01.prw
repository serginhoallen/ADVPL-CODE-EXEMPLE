#Include 'Protheus.ch'

/*
	Função utilizada no lançamento padrão 610 / 102 para buscar o Centro de custo do vendedor da nota.
	U_DWPCTB01()                                                                                                                                                                                            
*/
User Function DWPCTB01()

//SD2 está posicionado
Local _cCusto := "112999"
Local aArea   := GetArea()

_sEmpresa := FwCodEmp() //20210914 - Marcelo
If _sEmpresa == "03"
	_cCusto := "152999"
EndIf	

	_sQuery := "Select A3_CCUSTO "
	_sQuery += " from "+RetSqlName("SF2")+" SF2, "+RetSqlName("SA3")+" SA3 "
	_sQuery += " where SF2.D_E_L_E_T_ = '' and SA3.D_E_L_E_T_ = ''  "
	_sQuery += " and SF2.F2_DOC = '"+SD2->D2_DOC+"' "
	_sQuery += " and SF2.F2_SERIE = '"+SD2->D2_SERIE+"'
	_sQuery += " and SF2.F2_CLIENTE = '"+SD2->D2_CLIENTE+"' 
	_sQuery += " and SF2.F2_LOJA = '"+SD2->D2_LOJA+"'
	_sQuery += " and SF2.F2_VEND1 = SA3.A3_COD "
	 
	_sQuery := ChangeQuery(_sQuery)
	DbUseARea(.t.,"TOPCONN", TcGenQry(,,_sQuery),'TMP',.f.,.f.)
		
	if !Empty(TMP->A3_CCUSTO)
		_cCusto := TMP->A3_CCUSTO
	Endif

	TMP->(DbCloseArea())

RestArea(aArea)	
Return _cCusto

