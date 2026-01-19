#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB112INT ºAutor ³Mauricio C.Dani   a	   ³Data ³  28/10/15  º±±
±±³Unidade   ³ TRS              ³ Contato ³mauricio.dani@totvs.com.br     ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geracao de Pre-nota na integraco                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB112INT(_cQuery)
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
	Local cID           := ""
	Local cSerID 		:= ""

	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
	Private lVarre      := .F.
	Public _aImpInt 	:= {}

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando Processo de geração e classificação de pré-notas - FB112INT")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SF2,SD2,SE1,SE2'
	EndIf

	conout(_cQuery +' '+ DTOC(Date())+' '+ Time())

	//CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - CABECALHO
	aadd(_aNotCpo,"F1_RECNO")
	aadd(_aNotCpo,"SEQUEN")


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
	aadd(_aNotCpo2,"D1_UTC0001")
	MemoWrite("C:\Temp\FB112ENT.txt", _cQuery)
	conout('memowrite')

	nModulo := 2
	cModulo := "COM"
	_cFilBk := cfilAnt
	_dDtBk 	:= dDataBase
	TCQUERY _cQuery new Alias _TRB
	DbSelectArea("_TRB")

	_TRB->(dbgoTop())
	_aStru  := SF1->( dbStruct() )
	For _t := 1 to _TRB->(fCount())
		nLoop := aScan(_aStru,{|x| alltrim(x[1]) == alltrim(_TRB->(FIELDNAME(_t)))  })
		if nLoop > 0
			If _aStru[ nLoop, 2 ] <> "C"
				TcSetField( "_TRB", _aStru[nLoop,1],_aStru[nLoop,2],_aStru[nLoop,3],_aStru[nLoop,4])
			EndIf
		Endif
	Next _t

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

		/*If !_TRB->F1_TIPO $ 'DB'
		SA2->(DbSetOrder(1))
		if !SA2->(MsSeek(xFilial("SA2")+_TRB->F1_FORNECE+_TRB->F1_LOJA))
		_cRef += "| Fornecedor Não Encontrado. Codigo/Loja: " +  _TRB->F1_FORNECE +"/"+_TRB->F1_LOJA
		Endif
		Else
		SA1->(DbSetOrder(1))
		if !SA1->(MsSeek(xFilial("SA1")+_TRB->F1_FORNECE+_TRB->F1_LOJA))
		_cRef += "| Cliente Não Encontrado. Codigo/Loja: " +  _TRB->F1_FORNECE +"/"+_TRB->F1_LOJA"
		Endif
		Endif*/

		_cQuery := " SELECT * FROM "+_cServInt+"NOTAITENS SD1 WHERE SD1.D1_FILIAL = '"+_TRB->F1_FILIAL+"' AND SD1.D1_DOC = '"+_TRB->F1_DOC+"' AND "+;
		" SD1.D1_SERIE = '"+_TRB->F1_SERIE+"' AND  SD1.D1_FORNECE = '"+_TRB->F1_FORNECE+"' AND SD1.D1_LOJA = '"+_TRB->F1_LOJA+"' "+;
		" ORDER BY D1_ITEM "

		conout("##Query - FB112INT - "+ Dtoc(Date()) + ' ' + Time())
		conout(_cQuery)

		TcQuery _cQuery new Alias _NIT
		DbSelectArea("_NIT")


		_NIT->(DbGoTop())

		begin Transaction
			Begin Transaction
				if Empty(_cRef) .and. !lMsErroAuto
					conout('passou validações # FB112INT')
					DbSelectArea("_TRB")
					IF AllTrim(_TRB->METODO) == 'I'
						conout('inclusão # FB112INT')
						_NIT->(dbGoTop())
						If !_NIT->(EOF()) .and. Empty(_cRef)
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
											If alltrim(_NIT->(fieldname(_j))) == "D1_ITEMPC"  .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CODNE" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CF"
												aadd(_aTmpSD1,{ _NIT->(fieldname(_j)), &(_NIT->(fieldname(_j)))  ,'.T.'})
											Elseif !Empty(&(_NIT->(fieldname(_j))))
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
									//aadd(_aSD1,aclone(u_ordAuto(_atmpSD1)))
									aadd(_aSD1,_atmpSD1)
								Endif
								_cItem := _NIT->D1_ITEM
								_NIT->(DbSkip())
							Enddo

							DbselectArea('_TRB')
							conout(_cGravaErr)
							// CRIA O ARRAY PARA O EXECAUTO CONFORME OS CAMPOS DA TABELA INTERMEDIÁRIA
							if AllTrim(_cGravaErr) == ''
								For _j := 1 to _TRB->(FCount ())
									if aScan( _aNotCpo, _TRB->(fieldname(_j))) == 0
										if ALLTRIM(_TRB->(fieldname(_j))) == "F1_STATUS"
											aadd(_aSF1,{ _TRB->(fieldname(_j)), _cStatus ,NIL})
										ElseIf ALLTRIM(_TRB->(fieldname(_j))) == "TEMISPROP"
											If (_TRB->&("TEMISPROP")) == 'S'
												lVarre := .T.
											EndIf
										Elseif !Empty(&(_TRB->(fieldname(_j)))) .or. ALLTRIM(_TRB->(fieldname(_j))) $ 'F1_FORMUL/F1_SERIE'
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

									SA1->(DbSetOrder(1))
									SA1->(MsSeek(xFilial("SA1") + _TRB->F1_FORNECE + _TRB->F1_LOJA ))
									conout(SA1->A1_COD)
									For j:= 1 to Len(_aSF1)
										If AllTrim(_aSF1[j,1]) ==  "F1_FORNECE"
											_aSF1[j,2] := SA1->A1_COD
										EndIf
									Next j
									For j:= 1 to Len(_aSF1)
										If AllTrim(_aSF1[j,1]) ==  "F1_LOJA"
											_aSF1[j,2] := SA1->A1_LOJA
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


								//U_ShowArray(_aSF1)
								//U_ShowArray(_aSD1)
								conout('execauto #FB112INT')
								MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,3)
								conout('entre execauto #FB112INT')
								MostraErro("\LogIntg\","fb112int295.txt")
								conout('saiu execauto #FB112INT')
							Else
								cCont := "F"

								//u_EnviaWF("Erro rotina FB112INT.",_cGravaErr, Alltrim(GetMv("ML_EMSKA")))
							Endif
						elseif _cRef == ''
							_cRef := "Não foram encontrados os itens relativos a nota."
							cCont := "F"

							//u_EnviaWF("Erro rotina FB112INT.",_cRef, Alltrim(GetMv("ML_EMSKA")))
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
						conout("##Iniciando Processo de geração e classificação de pré-notas - FB112INT")

						MsExecAuto({|x,y,z|MATA140(x,y,z)},_aSF1,_aSD1,5)
						MostraErro("\LogIntg\","fb112int322.txt")

					Endif
				Endif
				conout('passou total execauto')
				_NIT->(dbCloseArea())
				conout(cErro)
				If cErro <> ''
					lContinua := .F.
					cErro     := ""
				EndIf
				conout(lMsErroAuto)
				conout(_cRef)
				if lMsErroAuto .or. _cRef <> ''
					conout(lContinua)
					If lContinua
						_cFile := "fb112int295.txt"
						MostraErro("\LogIntg\",_cFile)
					EndIf

					If Vazio(AllTrim(cErro))
						If !Vazio(AllTrim(_cRef))
							//u_EnviaWF("Erro rotina FB112INT.",_cRef, Alltrim(GetMv("ML_EMSKA")) )
						EndIf
					Else
						//u_EnviaWF("Erro rotina FB112INT.",cErro, Alltrim(GetMv("ML_EMSKA")) )
					EndIf
					DisarmTransaction()
				Else

					ConfirmSX8()
				Endif

			End Transaction
			conout('Fim transaction inicio da próxima FB112INT')
			_nRet	:= 0
			Begin Transaction

				if lMsErroAuto
					cNumero := ""
					cSerie  := ""
					cCont   := "F"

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
					cNumero := ""
					cSerie  := ""
					cCont   := "F"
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
					DisarmTransaction()
				Endif
			End transaction
		End Transaction
		MsUnlockAll()

		DbSelectArea("_TRB")
		_TRB->(dbSkip())
	Enddo
	_TRB->(dbCloseArea())

	nModulo := 5
	cModulo := "FAT"

	dDataBase := _dDtBk
	cFilAnt := _cFilBk
	AADD(aRetorno,{cNumero,cSerie,cCont,cID,cSerID})
Return aRetorno
