#Include 'Protheus.ch'


User function OMSA090
	
	Local aParam     := PARAMIXB
	Local xRet       := .T.
	Local oObj       := ''
	Local cIdPonto   := ''
	Local cIdModel   := ''
	Local lIsGrid    := .F.
	
	Local nLinha     := 0
	Local nQtdLinhas := 0
	Local cMsg       := ''
	Local nx         := 0 
	
	If aParam <> NIL
		
		oObj       := aParam[1]
		cIdPonto   := aParam[2]
		cIdModel   := aParam[3]
		lIsGrid    := ( Len( aParam ) > 3 )
		if lIsGrid
			nLinha     := aParam[4]
		Endif
		
		If cIdPonto == 'FORMLINEPRE'
			
			/*_nPos  := aScan(aHeader, {|x| AllTrim(x[2])=="DA7_SEQUEN"})
			
			If aParam[5] == 'DELETE'
			
			EndIf*/
			
		ElseIf cIdPonto == 'FORMLINEPOS'
			
			
			
			
		ElseIf cIdPonto == 'FORMCOMMITTTSPOS'
			
			/*lAltExc := aParam[4] == .F.
			lInc    := aParam[4] == .T.
			*/
			
		ElseIf cIdPonto == 'MODELCOMMITTTS'
			
			U_AJSEQROTA(M->DA7_ROTA, M->DA7_PERCUR)
			
			//Ajusta todas os clientes da rota
			U_AJUFRQ(M->DA7_ROTA, "     ")//não mostrar pergunta
			
		ElseIf cIdPonto == 'BUTTONBAR'
			//msgalert('BUTTONBAR')
		EndIf
		
	EndIf
	
Return xRet


User Function AJSEQROTA(_cRota, _cPercurso)
	
	Local _aAreaDA7 := DA7->(GetArea())
	
	//Grava 9 na frente da sequencia e salva a posição, para não ocorrer chave duplicada
	_aAreaDA7 := DA7->(GetArea())
	DbSelectArea("DA7")
	DbSetOrder(1)
	If DbSeek(xFilial("DA7")+_cPercurso+_cRota)
	
		While !Eof() .and. _cPercurso+_cRota == DA7->DA7_PERCUR+DA7->DA7_ROTA
			
			Reclock("DA7",.F.)
			DA7->DA7_SEQTMP := DA7->DA7_SEQUEN //salva a sequencia que estava para ordenar apos
			MsUnlock()
			DA7->(DbSkip())
		Enddo
		
	Endif
	
	//Ajusta numeração
	_cQuery := " select R_E_C_N_O_ RECNO,  DA7_SEQUEN, DA7_SEQTMP "
	_cQuery += " From "+RetSqlName("DA7")+" DA7 "
	_cQuery += " where DA7.D_E_L_E_T_ = ' ' "
	_cQuery += " and DA7.DA7_ROTA = '"+_cRota+"' "
	_cQuery += " and DA7.DA7_PERCUR = '"+_cPercurso+"' "
	_cQuery += " order by  DA7_SEQUEN "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "_DA7",.F.,.F.)
	
	//Ajuste numero de sequenci das
		
	While !_DA7->(eof ())
		
		DbSelectArea("DA7")
		DbGoto(_DA7->RECNO)
		
		Reclock("DA7",.F.)
			DA7->DA7_SEQUEN := "9"+Right(DA7->DA7_SEQUEN,5)
		MsUnlock()
		
		_DA7->(DbSkip())
	Enddo
	
	_DA7->(DbCloseArea())
	
	
	
	
	//Ajusta numeração
	_cQuery := " select R_E_C_N_O_ RECNO, DA7_SEQUEN, DA7_SEQTMP  "
	_cQuery += " From "+RetSqlName("DA7")+" DA7 "
	_cQuery += " where DA7.D_E_L_E_T_ = ' ' "
	_cQuery += " and DA7.DA7_ROTA = '"+_cRota+"' "
	_cQuery += " and DA7.DA7_PERCUR = '"+_cPercurso+"' "
	_cQuery += " order by  DA7_SEQTMP "
	
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), "_DA7",.F.,.F.)
	
	//Ajuste numero de sequenci das
	_cSequen := "000001"
	
	While !_DA7->(eof ())
		
		DbSelectArea("DA7")
		DbGoto(_DA7->RECNO)
		
		Reclock("DA7",.F.)
		DA7->DA7_SEQUEN := _cSequen
		_cSequen := Soma1(_cSequen)
		MsUnlock()
		
		_DA7->(DbSkip())
	Enddo
	
	_DA7->(DbCloseArea())
	
	RestArea(_aAreaDA7)
Return