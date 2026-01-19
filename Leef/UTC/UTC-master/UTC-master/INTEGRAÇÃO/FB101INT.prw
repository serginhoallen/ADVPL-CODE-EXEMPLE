#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
Geração da pré NF entrada de compras
Chamado da FB103INT
Usa os fontes abaixo:
U_ORDAUTO
//u_EnviaWF
*/

User Function FB101INT(_cQuery)
	Local _nRec			:= 0
	Local _aSF1 		:= {}
	Local _aNotCpo 		:= {}
	Local _aNotCpo2 	:= {}
	Local _cErro		:= ""
	Local _cGravaErr	:= ""
	Local _nRecno		:= 0
	Local _aStru    	:= {}
	Local _cRef			:= ""
	Local _cStatus  	:= ""
	Local _nP			:= 0
	Local _nxItens		:= 0
	Local lContinua     := .T.
	Local cErro         := ""
	Local CTAB 		    := "01"
	Local CALITP 		:= "NFF"
	Local CFILEF 		:= ""
	Local nSizeFil  	:= 2
	Local aSerNF   	    := {}
	Local cFilSx5		:= xFilial("SX5")
	Local aRetorno  	:= {}
	Local cCont    		:= "V"
	Local cNumero 		:= ""
	Local cSerie  		:= ""
	Local _t            := 0
	Local _j 			:= 0
	Local i    			:= 0
	Local j 			:= 0

	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
	Private lVarre      := .F.
	Public _aImpInt 	:= {}





	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando Processo de geração e classificação de pré-notas - FB101INT")
		// ADICIONADO PARA NÃO COSUMIR LICENÇAS
		RPCSetType(3) //Nao consome licensas
		RpcSetEnv('01','01',,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas

		//	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SF2,SD2,SE1,SE2'


	EndIf

	conout('FB101INT - ' + _cQuery +' '+ DTOC(Date())+' '+ Time())

	//CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - CABECALHO
	aadd(_aNotCpo,"F1_RECNO")
	aadd(_aNotCpo,"SEQUEN")

	//aadd(_aNotCpo,"TEMISPROP")
	aadd(_aNotCpo,"METODO")
	aadd(_aNotCpo,"UTC_CLA_INI")
	aadd(_aNotCpo,"UTC_CLA_FIM")
	aadd(_aNotCpo,"UTC_PRE_INI")
	aadd(_aNotCpo,"UTC_PRE_FIM")
	aadd(_aNotCpo,"UTC_CONT")




	//CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - ITENS
	aadd(_aNotCpo2,"D1_RECNO")
	aadd(_aNotCpo2,"D1_FILIAL")
	aadd(_aNotCpo2,"D1_DOC")
	aadd(_aNotCpo2,"D1_SERIE")
	aadd(_aNotCpo2,"D1_FORNECE")
	aadd(_aNotCpo2,"D1_LOJA")

	aadd(_aNotCpo2,"D1_BASEICM")
	aadd(_aNotCpo2,"D1_PICM")
	aadd(_aNotCpo2,"D1_VALICM")
	aadd(_aNotCpo2,"D1_BASEIPI")
	aadd(_aNotCpo2,"D1_IPI")
	aadd(_aNotCpo2,"D1_VALIPI")
	aadd(_aNotCpo2,"D1_BASIMP5")
	aadd(_aNotCpo2,"D1_ALQIMP5")
	aadd(_aNotCpo2,"D1_VALIMP5")
	aadd(_aNotCpo2,"D1_BASIMP6")
	aadd(_aNotCpo2,"D1_ALQIMP6")
	aadd(_aNotCpo2,"D1_VALIMP6")
	aadd(_aNotCpo2,"D1_BRICMS")
	aadd(_aNotCpo2,"D1_ALIQSOL")
	aadd(_aNotCpo2,"D1_ICMSRET")

	aadd(_aNotCpo2,"D1_DFABRIC")
	aadd(_aNotCpo2,"D1_DIFAL")
	aadd(_aNotCpo2,"D1_ALFCCMP")
	aadd(_aNotCpo2,"D1_UTC0001")

	aadd(_aNotCpo2,"D1_OPER")
	aadd(_aNotCpo2,"D1_IMPORT2")
	aadd(_aNotCpo2,"D1_METODO")

	nModulo := 2
	cModulo := "COM"
	_cFilBk := cfilAnt
	_dDtBk 	:= dDataBase
	TCQUERY _cQuery new Alias _TRB
	DbSelectArea("_TRB")

	_TRB->(dbgoTop())
	_aStru  := SF1->( dbStruct() )
	For _t := 1 to _TRB->(fCount())
		//Sleep(0100 )
		nLoop := aScan(_aStru,{|x| alltrim(x[1]) == alltrim(_TRB->(FIELDNAME(_t)))  })
		if nLoop > 0
			If _aStru[ nLoop, 2 ] <> "C"
				TcSetField( "_TRB", _aStru[nLoop,1],_aStru[nLoop,2],_aStru[nLoop,3],_aStru[nLoop,4])
			EndIf
		Endif
	Next _t
	MemoWrite("C:\Temp\FB103ENT.txt", _cQuery)
	//U_ShowTRB("_TRB")
	_TRB->(dbgoTop())

	do while !_TRB->(EOF())
		DbSelectArea("_TRB")
		_nRecno 	:= _TRB->R_E_C_N_O_
		_aSF1 		:= {}
		lMsHelpAuto := .T.
		lMsErroAuto := .F.
		_cGravaErr	:= ""
		_cRef 		:= ""
		_cStatus	:= _TRB->F1_STATUS
		cFilAnt 	:= _TRB->F1_FILIAL

		SF1->(DbSetOrder(1))
		if SF1->(MsSeek(_TRB->F1_FILIAL+_TRB->F1_DOC+_TRB->F1_SERIE+_TRB->F1_FORNECE+_TRB->F1_LOJA))
			_cRef += "Nota fiscal já existente na base de dados. Nota:" + _TRB->F1_DOC + " Serie: " + _TRB->F1_SERIE + " Fornecedor: " + _TRB->F1_FORNECE + " Loja: " + _TRB->F1_LOJA
		Endif

		If !_TRB->F1_TIPO $ 'DB'
			SA2->(DbSetOrder(1))
			if !SA2->(MsSeek(xFilial("SA2")+_TRB->F1_FORNECE+_TRB->F1_LOJA))
				_cRef += "| Fornecedor Não Encontrado. Codigo/Loja: " +  _TRB->F1_FORNECE +"/"+_TRB->F1_LOJA
			Endif
		Else
			SA1->(DbSetOrder(1))
			if !SA1->(MsSeek(xFilial("SA1")+_TRB->F1_FORNECE+_TRB->F1_LOJA))
				_cRef += "| Cliente Não Encontrado. Codigo/Loja: " +  _TRB->F1_FORNECE +"/"+_TRB->F1_LOJA"
			Endif
		Endif

		_cQuery := " SELECT * FROM "+_cServInt+"NOTAITENS SD1 WHERE SD1.D1_FILIAL = '"+_TRB->F1_FILIAL+"' AND SD1.D1_DOC = '"+_TRB->F1_DOC+"' AND "+;
		" SD1.D1_SERIE = '"+_TRB->F1_SERIE+"' AND  SD1.D1_FORNECE = '"+_TRB->F1_FORNECE+"' AND SD1.D1_LOJA = '"+_TRB->F1_LOJA+"' "+;
		" ORDER BY D1_ITEM "

		conout("##Query - FB101INT - "+ Dtoc(Date()) + ' ' + Time())
		conout(_cQuery)

		TcQuery _cQuery new Alias _NIT
		DbSelectArea("_NIT")


		_NIT->(DbGoTop())


		if Empty(_cRef) .and. !lMsErroAuto
			conout('sem erro - FB101INT')
			DbSelectArea("_TRB")
			IF AllTrim(_TRB->METODO) == 'I'

				conout('Metodo de inclusão - FB101INT')
				_NIT->(dbGoTop())
				If !_NIT->(EOF()) .and. Empty(_cRef)
					conout('Existem itens filtrados - FB101INT')
					_aSD1 		:= {}
					_aSF1 		:= {}
					_aImpInt 	:= {}
					_nDespesa 	:= 0
					_nSeguro 	:= 0
					_nValFre 	:= 0
					_nDescont 	:= 0
					_lCont 		:= .T.
					_cItem 		:= ""

					Do While !_NIT->(EOF()) .and. _lCont
						If _cItem == _NIT->D1_ITEM
							_lCont 		:= .F.
							lMsErroAuto := .T.
							_cGravaErr 	:= "| Encontrado sequencia duplicada na nota: "+_NIT->D1_ITEM
						elseIf _cStatus == 'A' .AND. Empty(_NIT->OPER)
							_lCont 		:= .F.
							lMsErroAuto := .T.
							_cGravaErr 	:= "| Encontrado item sem Operção: "+_NIT->D1_COD
						elseIf _NIT->D1_VUNIT > 999999999 .or. _NIT->D1_TOTAL > 999999999
							_lCont 		:= .F.
							lMsErroAuto := .T.
							_cGravaErr 	:= "| Encontrado item com valor inválido: "+_NIT->D1_COD
						else
							_aTmpSD1 := {}
							aadd(_aImpInt,{})

							For _j := 1 to _NIT->(FCount ())
								DbSelectArea('_NIT')
								if aScan( _aNotCpo2, _NIT->(fieldname(_j))) == 0
									If alltrim(_NIT->(fieldname(_j))) == "D1_ITEMPC"  .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CODNE" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CF" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_COD"
										aadd(_aTmpSD1,{ _NIT->(fieldname(_j)), &(_NIT->(fieldname(_j)))  ,'.T.'})
									Else
										aadd(_aTmpSD1,{ _NIT->(fieldname(_j)), &(_NIT->(fieldname(_j)))  ,NIL})
									EndIf

								elseif alltrim(_NIT->(fieldname(_j))) $ 'D1_BASEICM/D1_PICM/D1_VALICM/D1_BASEIPI/D1_IPI/D1_VALIPI/D1_BASIMP5/D1_ALQIMP5/D1_VALIMP5/D1_BASIMP6/D1_ALQIMP6/D1_VALIMP6/D1_BRICMS/D1_ALIQSOL/D1_ICMSRET'
									_cVar := ""
									do case
										case alltrim(_NIT->(fieldname(_j))) == 'D1_BASEICM'
										_cVar := "IT_BASEICM"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_VALICM'
										_cVar := "IT_VALICM"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_PICM'
										_cVar := "IT_ALIQICM"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_BRICMS'
										_cVar := "IT_BASESOL"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_ALIQSOL'
										_cVar := "IT_ALIQSOL"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_ICMSRET'
										_cVar := "IT_VALSOL"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_BASEIPI'
										_cVar := "IT_BASEIPI"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_IPI'
										_cVar := "IT_ALIQIPI"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_VALIPI'
										_cVar := "IT_VALIPI"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_BASIMP5'
										_cVar := "IT_BASEPIS"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_ALQIMP5'
										_cVar := "IT_ALIQPIS"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_VALIMP5'
										_cVar := "IT_VALPIS"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_BASIMP6'
										_cVar := "IT_BASECOF"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_ALQIMP6'
										_cVar := "IT_ALIQCOF"
										case alltrim(_NIT->(fieldname(_j))) == 'D1_VALIMP6'
										_cVar := "IT_VALCOF"
									endcase
									AADD(_aImpInt[len(_aImpInt)],{_cVar,&(_NIT->(fieldname(_j)))})
								Endif
							Next _j
							aadd(_aSD1,aclone(u_ordAuto(_atmpSD1)))
						Endif
						_cItem := _NIT->D1_ITEM
						_NIT->(DbSkip())
					Enddo

					DbselectArea('_TRB')
					// CRIA O ARRAY PARA O EXECAUTO CONFORME OS CAMPOS DA TABELA INTERMEDIÁRIA
					if AllTrim(_cGravaErr) == ''
						For _j := 1 to _TRB->(FCount ())
							if aScan( _aNotCpo, _TRB->(fieldname(_j))) == 0
								if ALLTRIM(_TRB->(fieldname(_j))) == "F1_STATUS"
									aadd(_aSF1,{ _TRB->(fieldname(_j)), _cStatus ,NIL})
								Else
									If ALLTRIM(_TRB->(fieldname(_j))) == "TEMISPROP"
										If (_TRB->&("TEMISPROP")) == 'S'
											lVarre := .T.
										EndIf
									EndIf
									aadd(_aSF1,{ _TRB->(fieldname(_j)), &(_TRB->(fieldname(_j)))  ,NIL})
								endif
							Endif
						Next _j

						_aSF1:= aClone(u_OrdAuto(_aSF1))


						If lVarre

							cSerNF := '1'

							cNumNF := NxtSX5Nota('1', NIL, '2')

							cSerie  := cSerNF
							cNumero := cNumNF
							For i := 1 to Len(_aSF1)
								If Alltrim(_aSF1[i,1]) ==  "F1_DOC"
									cID := _aSF1[i,2]
									_aSF1[i,2] := cNumero
								EndIf
							Next i

							For i := 1 to Len(_aSF1)
								If Alltrim(_aSF1[i,1]) ==  "F1_SERIE"
									cSerID := _aSF1[i,2]
									_aSF1[i,2] := cSerie
								EndIf
							Next i

							For j:= 1 to Len(_aSF1)
								If AllTrim(_aSF1[j,1]) ==  "F1_FORMUL"
									_aSF1[j,2] := "S"
								EndIf
							Next j
							For j:= 1 to Len(_aSF1)
								If AllTrim(_aSF1[j,1]) ==  "F1_TIDVIRT"
									_aSF1[j,2] := cID
								EndIf
							Next j
							For j:= 1 to Len(_aSD1)
								If AllTrim(_aSD1[j,1]) ==  "D1_DOC"
									_aSD1[j,2] := cNumero
								EndIf
							Next j
							For j:= 1 to Len(_aSD1)
								If AllTrim(_aSD1[j,1]) ==  "D1_SERIE"
									_aSD1[j,2] := cSerie
								EndIf
							Next j


						Else

							/***************************************************************************************************************** */
							/*****************************TRATAMENTO PARA GRAVAR F1_TIDVIRT **************************************************** */
							For i := 1 to Len(_aSF1)
								If Alltrim(_aSF1[i,1]) ==  "F1_DOC"
									_cID := _aSF1[i,2]
									EXIT
								EndIf
							Next i
							For j:= 1 to Len(_aSF1)
								If AllTrim(_aSF1[j,1]) ==  "F1_TIDVIRT"
									_aSF1[j,2] := _cID
									EXIT
								EndIf
							Next j
							/************************************************************************************* */
							conout('Execauto inclusão - UTC101INT')
						EndIf
						conout('Execauto inclusão - FB101INT')
						//U_ShowArray(_aSF1)
						//U_ShowArray(_aSD1)



						MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)

						IF lMsErroAuto
							conout('ERRO no MsExecAuto' )
							conout('MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)' )

							MostraErro("\LogIntg\","fb101int295.txt")
						ELSE
							conout('MsExecAuto executado com sucesso' )
							conout('MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)' )

						ENDIF




					Else
						cCont := "F"

						//u_EnviaWF("Erro rotina FB101INT.",_cGravaErr, Alltrim(GetMv("ML_EMSKA")))
					Endif
				elseif _cRef == ''
					_cRef := "Não foram encontrados os itens relativos a nota."
					cCont := "F"

					//u_EnviaWF("Erro rotina FB101INT.",_cRef, Alltrim(GetMv("ML_EMSKA")))
				Endif
			else

				_aSD1 := {}
				DbselectArea('_TRB')
				AADD( _aSF1, { "F1_FILIAL"  , _TRB->F1_FILIAL	, Nil } )
				AADD( _aSF1, { "F1_DOC"  	, _TRB->F1_DOC 		, Nil } )
				AADD( _aSF1, { "F1_SERIE"  	, _TRB->F1_SERIE 	, Nil } )
				AADD( _aSF1, { "F1_FORNECE" , _TRB->F1_FORNECE 	, Nil } )
				AADD( _aSF1, { "F1_LOJA"  	, _TRB->F1_LOJA 	, Nil } )

				_aSF1:= aClone(u_OrdAuto(_aSF1))
				conout("##Iniciando Processo de geração e classificação de pré-notas - FB101INT")

				MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,5)
				IF lMsErroAuto
					conout('ERRO no MsExecAuto' )
					conout('MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)' )

					MostraErro("\LogIntg\","fb101int295.txt")
				ELSE
					conout('MsExecAuto executado com sucesso' )
					conout('MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)' )

				ENDIF




			Endif
		Endif
		_NIT->(dbCloseArea())
		If cErro <> ''
			lContinua := .F.
			cErro     := ""
		EndIf

		conout(_cRef)
		conout(lMsErroAuto)
		if lMsErroAuto .or. _cRef <> ''
			conout('FB101INT - erro')
			If lContinua .AND. lMsErroAuto
				_cFile := "fb101int_"+ DtoS(Date())+'_'+ Time()+".txt"
				MostraErro("\LogIntg\",_cFile)
			EndIf

		Else
			conout('FB101INT - confirma SX8')
			ConfirmSX8()
		Endif



		_nRet	:= 0

		If lMsErroAuto
			conout('FB101INT - Ms Erro Auto')
		EndIf

		if lMsErroAuto
			cNumero := ""
			cSerie  := ""
			cCont   := "F"
			conout('FB101INT - Erro - atuliza E - 1')
			//ATUALIZAÇÃO DO FLAG DA TABELA DE INTEGRACAO
			_nRet := TCSQLEXEC("UPDATE "+_cServInt+"NOTACABEC SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"   WHERE F1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRB->F1_DOC+"' AND F1_SERIE = '"+_TRB->F1_SERIE+"' AND  F1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			if _TRB->METODO == 'I' .and. _nRet >=  0
				_nRet := TCSQLEXEC("UPDATE " + _cServInt + "NOTAITENS SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +" WHERE D1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRB->F1_DOC+"' AND D1_SERIE = '"+_TRB->F1_SERIE+"' AND  D1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			Endif
		Elseif Empty(_cRef)
			conout('FB101INT - Sem erro - atuliza P')
			cCont := "V"
			_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTACABEC SET IMPORT = 'P', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +" WHERE F1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRB->F1_DOC+"' AND F1_SERIE = '"+_TRB->F1_SERIE+"' AND  F1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			If _TRB->METODO == 'I' .and. _nRet >= 0
				_nRet := TCSQLEXEC("UPDATE "+ _cServInt + "NOTAITENS SET IMPORT = 'P', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE D1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRB->F1_DOC+"' AND D1_SERIE = '"+_TRB->F1_SERIE+"' AND  D1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			Endif
		Endif

		If _cRef <> '' .and. !lMsErroAuto //.and. _nRet >= 0
			conout('FB101INT - Erro - atuliza E - 2')
			cNumero := ""
			cSerie  := ""
			cCont   := "F"
			_CDE:="UPDATE "+_cServInt + "NOTACABEC SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE F1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRB->F1_DOC+"' AND F1_SERIE = '"+_TRB->F1_SERIE+"' AND  F1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') "
			_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTACABEC SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE F1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRB->F1_DOC+"' AND F1_SERIE = '"+_TRB->F1_SERIE+"' AND  F1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			if _TRB->METODO == 'I' .and. _nRet >=0
				_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTAITENS SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE D1_FILIAL = '"+_TRB->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRB->F1_DOC+"' AND D1_SERIE = '"+_TRB->F1_SERIE+"' AND  D1_FORNECE = '"+_TRB->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRB->F1_LOJA+"' AND IMPORT IN ('N') ")
			Endif
		Endif

		if _nRet < 0

		Endif


		MsUnlockAll()

		DbSelectArea("_TRB")
		_TRB->(dbSkip())
	Enddo
	_TRB->(dbCloseArea())

	nModulo := 5
	cModulo := "FAT"

	dDataBase := _dDtBk
	cFilAnt := _cFilBk
	AADD(aRetorno,{cNumero,cSerie,cCont})
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		RpcClearEnv()
	EndIf
Return aRetorno
