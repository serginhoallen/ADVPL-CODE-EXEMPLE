#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
Classificação da pré NF entrada de compras
Chamado da FB103INT
Usa os fontes abaixo:
U_ORDAUTO
//u_EnviaWF
*/

User Function FB102INT(_cQuery,aRetorno)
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
	Local lVarre        := .F.
	Local aRetorno      := aRetorno
	Local nStatus:=0
	Local _t := 0
	Local _j := 0
	Local i  := 0
	Local j  := 0
	Local cNome:= "PRE-NOTA_"
	Local cDir:=""
	Local cDirLoc:=""
	Local _cLogInt:=""
	Local cSQL:=""
	Local cEnt := Chr(13) + Chr(10)
	Private _cServInt
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.
	Public _aImpInt 	:= {}

	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		_cLogInt += DTOC(Date()) + ' '+ Time() + '---'+  "##Iniciando Processo de geração e classificação de pré-notas - FB102INT - " + DTOC(Date()) + ' '+ Time() +cEnt
		conout("##Iniciando Processo de geração e classificação de pré-notas - FB102INT - " + DTOC(Date()) + ' '+ Time())
		RPCSetType(3) //Nao consome licensas
		RpcSetEnv('01','01',,,,GetEnvServer(),{ })
		//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA2,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SF2,SD2,SE1,SE2'
	EndIf


	If GetMV("MV_BASEINT") == "P"

		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' ENCONTADO BASE DE DADOS '+_cServInt+cEnt
	// GetTimeStamp(dData)
	//CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - CABECALHO
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - CABECALHO '+cEnt
	aadd(_aNotCpo,"F1_RECNO")
	aadd(_aNotCpo,"SEQUEN")
	aadd(_aNotCpo,"IMPDATA")
	aadd(_aNotCpo,"IMPHORA")
	aadd(_aNotCpo,"F1_TIDVIRT")
	aadd(_aNotCpo,"R_E_C_N_O_")
	aadd(_aNotCpo,"R_E_C_D_E_L_")
	aadd(_aNotCpo,"IMPORT")
	//aadd(_aNotCpo,"TEMISPROP")
	aadd(_aNotCpo,"METODO")
	aadd(_aNotCpo,"UTC_CLA_INI")
	aadd(_aNotCpo,"UTC_CLA_FIM")
	aadd(_aNotCpo,"UTC_PRE_INI")
	aadd(_aNotCpo,"UTC_PRE_FIM")
	aadd(_aNotCpo,"UTC_CONT")


	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' CAMPOS QUE NAO SAO UTILIZADOS NO EXECAUTO - ITENS '+cEnt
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

	aadd(_aNotCpo2,"D1_EMISSAO")
	aadd(_aNotCpo2,"D1_DTDIGIT")
	aadd(_aNotCpo2,"D1_DATACUS")
	aadd(_aNotCpo2,"D1_DATORI")
	aadd(_aNotCpo2,"D1_DTVALID")
	aadd(_aNotCpo2,"D1_DTFIMNT")
	aadd(_aNotCpo2,"D1_EXPSOP")
	aadd(_aNotCpo2,"D1_MSEX")

	aadd(_aNotCpo2,"D_E_L_E_T_")
	aadd(_aNotCpo2,"R_E_C_N_O_")
	aadd(_aNotCpo2,"R_E_C_D_E_L_")
	aadd(_aNotCpo2,"IMPORT")
	aadd(_aNotCpo2,"METODO")
	aadd(_aNotCpo2,"TEMISPROP")
	aadd(_aNotCpo2,"IMPDATA")
	aadd(_aNotCpo2,"IMPHORA")
	aadd(_aNotCpo2,"D1_TIDVIRT")

	aadd(_aNotCpo2,"D1_DFABRIC")
	aadd(_aNotCpo2,"D1_DIFAL")
	aadd(_aNotCpo2,"D1_ALFCCMP")
	aadd(_aNotCpo2,"D1_VFCPDIF")
	aadd(_aNotCpo2,"D1_UTC0001")

	//**********************
	aadd(_aNotCpo2,"D1_OPER")
	aadd(_aNotCpo2,"D1_IMPORT2")
	aadd(_aNotCpo2,"D1_METODO")



	//***********************

	nModulo := 2
	cModulo := "COM"
	_cFilBk := cfilAnt
	_dDtBk 	:= dDataBase
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' EXECUTANDO SQL INICIO  '+cEnt
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' +_cQuery +cEnt
	TCQUERY _cQuery new Alias _TRBA
	DbSelectArea("_TRBA")
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' EXECUTANDO SQL FIM   '+cEnt
	//U_ShowTRB("_TRBA")

	_TRBA->(dbgoTop())


	/*	cSQL:="UPDATE "+_cServInt+ "NOTACABEC SET  UTC_PRE_INI='" + DTOC(Date()) + ' '+ Time() + "' WHERE F1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "
	cSQL+=" F1_DOC = '"+_TRBA->F1_DOC+"' AND F1_SERIE = '"+_TRBA->F1_SERIE+"' AND  F1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "
	cSQL+=" F1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P')"

	nStatus := TCSqlExec(cSQL)

	if (nStatus < 0)
	conout("TCSQLError() " + TCSQLError())
	endif*/




	/*If U_fUTC_UPD(cSQL,.F.)
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' INICIO DA PRE-NOTA   '+cEnt
	EndIf*/


	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' AJUSTADO ESTRUTURA INICIO  '+cEnt
	_aStru  := SF1->( dbStruct() )
	For _t := 1 to _TRBA->(fCount())
		nLoop := aScan(_aStru,{|x| alltrim(x[1]) == alltrim(_TRBA->(FIELDNAME(_t)))  })
		if nLoop > 0
			If _aStru[ nLoop, 2 ] <> "C"
				TcSetField( "_TRBA", _aStru[nLoop,1],_aStru[nLoop,2],_aStru[nLoop,3],_aStru[nLoop,4])
			EndIf
		Endif
	Next _t
	_cLogInt += DTOC(Date()) + ' '+ Time() + '---' + ' AJUSTADO ESTRUTURA FIM   '+cEnt
	conout("##Antes Tabela")
	//U_ShowTrb("_TRBA")
	_TRBA->(dbgoTop())
	do while !_TRBA->(EOF())


		conout("##Durante tabela")
		DbSelectArea("_TRBA")
		_nRecno 	:= _TRBA->R_E_C_N_O_
		_aSF1 		:= {}
		lMsHelpAuto := .T.
		lMsErroAuto := .F.
		_cGravaErr	:= ""
		_cRef 		:= ""
		_cStatus	:= _TRBA->F1_STATUS
		//dDataBase 	:= _TRBA->F1_DTDIGIT
		cFilAnt 	:= _TRBA->F1_FILIAL

		_cQuery := " SELECT * FROM "+_cServInt+"NOTAITENS SD1 WHERE SD1.D1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND SD1.D1_DOC = '"+_TRBA->F1_DOC+"' AND "+;
		" SD1.D1_SERIE = '"+_TRBA->F1_SERIE+"' AND  SD1.D1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND SD1.D1_LOJA = '"+_TRBA->F1_LOJA+"' "+;
		" ORDER BY D1_ITEM "
		TcQuery _cQuery new Alias _NIT
		DbSelectArea("_NIT")
		//U_ShowTRB("_NIT")

		conout("FB102INT - Query Itens NOTAITENS - "+ DTOC(Date()) +' '+ Time())
		conout(_cQuery)
		_NIT->(DbGoTop())




		conout("##Inicia Transacao")
		if _cRef == '' .and. !lMsErroAuto
			conout("##Passou validação de erro")
			conout("## FB102INT - "+DTOC(Date()) +' '+ Time())
			DbSelectArea("_TRBA")
			IF AllTrim(_TRBA->METODO) == 'I'
				conout("##Passou Inclusao")
				conout("## FB102INT - "+DTOC(Date()) +' '+ Time())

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
						conout("##Entrou While")
						conout("## FB102INT - "+DTOC(Date()) +' '+ Time())
						If _cItem == _NIT->D1_ITEM
							_lCont 		:= .F.
							lMsErroAuto := .T.
							_cGravaErr 	:= "| Encontrado sequencia duplicada na nota: "+_NIT->D1_ITEM
						elseIf _cStatus == 'A' .AND. Empty(_NIT->D1_TES)
							_lCont 		:= .F.
							lMsErroAuto := .T.
							_cGravaErr 	:= "| Encontrado item sem TES: "+_NIT->D1_COD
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
									If alltrim(_NIT->(fieldname(_j))) == "OPER"
										aHeader := {}
										nUsado := 0
										DbSelectArea('SX3')
										dbSetOrder(1)
										DbSeek('SD1')
										While !EOF() .And. X3_ARQUIVO == 'SD1'
											If X3Uso(SX3->X3_USADO) .And. cNivel >= X3_NIVEL
												nUsado++
												AADD(aHeader,{ TRIM(X3_TITULO), X3_CAMPO, X3_PICTURE,;
												X3_TAMANHO, X3_DECIMAL, AllTrim(X3_VALID),;
												X3_USADO, X3_TIPO, X3_ARQUIVO } )
											EndIf
											DbSkip()
										EndDo
										//conout()



										IF Vazio(_NIT->OPER)

											cTEsInt := _NIT->D1_TES
										ELSE
											cTEsInt := MaTesInt(1,_NIT->OPER,_TRBA->F1_FORNECE,_TRBA->F1_LOJA,"F", _NIT->D1_COD,"D1_TES")
											//cd1Cf   := MaFisRef("IT_CF","MT100",M->D1_CF)
										EndIf
										SF4->(dbSetOrder(1))
										SF4->(MsSeek(xFilial("SF4")+cTEsInt))
										cd1Cf := SF4->F4_CF
										conout('tes aqui')
										conout(cTEsInt)
										conout(cd1Cf)
										//aadd(_aTmpSD1,{"D1_OPER",_NIT->OPER,NIL})
										aadd(_aTmpSD1,{ "OPER", _NIT->OPER  ,NIL})
										aadd(_aTmpSD1,{ _NIT->("D1_TES"), cTEsInt  ,NIL})
										aadd(_aTmpSD1,{ _NIT->("D1_CF") , cd1Cf ,NIL})
										//	aadd(_aTmpSD1,{ _NIT->("D1_CF") , cd1Cf ,NIL})
									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_TES" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CF" .OR. alltrim(_NIT->(fieldname(_j))) == "OPER"
										//nada
									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_ITEMPC"  .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CODNE" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_ORDEM" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_STSERV" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_REGWMS";
									.OR. alltrim(_NIT->(fieldname(_j))) == "D1_GRADE" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_CODNOR" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_STSERV"  .OR. alltrim(_NIT->(fieldname(_j))) == "D1_ALSENAR" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_BSSENAR";
									.OR. alltrim(_NIT->(fieldname(_j))) == "D1_DFABRIC" .OR. alltrim(_NIT->(fieldname(_j))) == "D1_GARANTI"
										aadd(_aTmpSD1,{ _NIT->(fieldname(_j)), &(_NIT->(fieldname(_j)))  ,'.T.'})
									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_CC"
										SB1->(dbSetOrder(1))
										If SB1->(MsSeek(xFilial("SB1")+_NIT->D1_COD))

											aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),SB1->B1_CC  ,NIL})
										EndIf
										//ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_DTFIMNT" .AND. !Empty(&(_NIT->(fieldname(_j))))
										//	aadd(_aTmpSD1,{ _NIT->(fieldname(_j)), stod(&(_NIT->(fieldname(_j))))  ,'.T.'})
									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_ITEMCTA"
										SB1->(dbSetOrder(1))
										If SB1->(MsSeek(xFilial("SB1")+_NIT->D1_COD))

											aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),SB1->B1_ITEMCC  ,NIL})
										EndIf

									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_CONTA"
										SB1->(dbSetOrder(1))
										If SB1->(MsSeek(xFilial("SB1")+_NIT->D1_COD))
											// Bruno - Correcao do campo D1_CONTA
											If _NIT->OPER >= '01' .And. _NIT->OPER <= '15'
												aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),"  "  ,NIL})
												conout("## FB102INT - Alterou D1_COONTA "+ DTOC(Date()) +' '+ Time())
											Else
												aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),SB1->B1_CONTA  ,NIL})
											EndIf
											conout("## FB102INT - D1_OPER: "+ _NIT->OPER + ' ' + DTOC(Date()) +' '+ Time())

											//aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),SB1->B1_CONTA  ,NIL})
										EndIf
									ElseIf alltrim(_NIT->(fieldname(_j))) == "D1_TDESCPR"
										SB1->(dbSetOrder(1))
										If SB1->(MsSeek(xFilial("SB1")+_NIT->D1_COD))

											aadd(_aTmpSD1,{ _NIT->(fieldname(_j)),SB1->B1_DESC  ,NIL})
										EndIf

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

					DbselectArea('_TRBA')
					// CRIA O ARRAY PARA O EXECAUTO CONFORME OS CAMPOS DA TABELA INTERMEDIÁRIA
					if _cGravaErr == ''
						For _j := 1 to _TRBA->(FCount ())
							if aScan( _aNotCpo, _TRBA->(fieldname(_j))) == 0
								if ALLTRIM(_TRBA->(fieldname(_j))) == "F1_STATUS"
									aadd(_aSF1,{ _TRBA->(fieldname(_j)), _cStatus ,NIL})
								Else
									If ALLTRIM(_TRBA->(fieldname(_j))) == "TEMISPROP"
										If (_TRBA->&("TEMISPROP")) == 'S'
											lVarre := .T.
										EndIf
									EndIf
									aadd(_aSF1,{ _TRBA->(fieldname(_j)), &(_TRBA->(fieldname(_j)))  ,NIL})
								endif
							Endif
						Next _j

						_aSF1:= aClone(u_OrdAuto(_aSF1))

						If lVarre
							For i := 1 to Len(_aSF1)
								If Alltrim(_aSF1[i,1]) ==  "F1_DOC"
									cID   := _aSF1[i,2]
									// Alterado para que o numero da NF fique com 6 digitos - Bruno TRS
									_aSF1[i,2] := PADR(aRetorno[1,1],9," ")
									//_aSF1[i,2] := PADR(aRetorno[1,1],6," ")
									conout("FB102INT - F1_DOC: " + _aSF1[i,2] + " - " + DTOC(Date()) + ' ' + Time())
								EndIf
							Next i
							For i := 1 to Len(_aSF1)
								If Alltrim(_aSF1[i,1]) ==  "F1_SERIE"
									cSerID := _aSF1[i,2]
									_aSF1[i,2] := PADR(aRetorno[1,2],3," ")
									conout( "FB102INT - F1_SERIE: " + _aSF1[i,2] + " - " + DTOC(Date()) + ' ' + Time())
								EndIf
							Next i

							For j:= 1 to Len(_aSD1)
								If AllTrim(_aSD1[j,1]) ==  "D1_DOC"
									// Alterado para que o numero da NF fique com 6 digitos - Bruno TRS
									_aSD1[j,2] := PADR(aRetorno[1,1],9," ")
									//_aSD1[j,2] := PADR(aRetorno[1,1],6," ")
									conout( "FB102INT - D1_DOC: " + _aSD1[j,2] + " - " + DTOC(Date()) + ' ' + Time())
								EndIf
							Next j
							For j:= 1 to Len(_aSD1)
								If AllTrim(_aSD1[j,1]) ==  "D1_SERIE"
									_aSD1[j,2] := PADR(aRetorno[1,2],3," ")
									conout( "FB102INT - D1_SERIE: " + _aSD1[j,2] + " - " + DTOC(Date()) + ' ' + Time())
								EndIf
							Next j

						EndIf

						conout("##Iniciando Processo de geração e classificação de pré-notas - MATA103 " + DTOC(Date()) + ' ' + Time())

						//U_ShowArray(_aSF1)
						//U_ShowArray(_aSD1)

						//Begin Transaction
						MsExecAuto({|x,y,z|MATA103(x,y,z)},_aSF1,_aSD1,4)
						If lMsErroAuto

						EndIf
						//End Transaction
						conout("##Iniciando Processo de geração e classificação de pré-notas - MATA103 FIM " + DTOC(Date()) + ' ' + Time())
					Else
						If ! EMpty(_cGravaErr)
							//u_EnviaWF("Erro rotina FB102INT.",_cGravaErr, Alltrim(GetMv("ML_EMSKA")))
						Endif
					Endif
				elseif _cRef == ''
					_cRef := "Não foram encontrados os itens relativos a nota."
				Endif

			Endif
		Endif
		_NIT->(DbCloseArea())
		If cErro <> ''
			lContinua := .F.
			cErro     := ""
		EndIf
		//cErro := "Erro na importação. "
		if lMsErroAuto .or. _cRef <> ''
			If lContinua .AND. lMsErroAuto
				_cFile := "fb102int"+ DTOS(Date())+".txt"
				MostraErro("\LogIntg\",_cFile)				
			EndIf


		Endif


		_nRet	:= 0


		if lMsErroAuto
			//ATUALIZAÇÃO DO FLAG DA TABELA DE INTEGRACAO
			_nRet := TCSQLEXEC("UPDATE "+_cServInt+ "NOTACABEC SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE F1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRBA->F1_DOC+"' AND F1_SERIE = '"+_TRBA->F1_SERIE+"' AND  F1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			if _TRBA->METODO == 'I' .and. _nRet >=  0
				_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTAITENS SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE D1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRBA->F1_DOC+"' AND D1_SERIE = '"+_TRBA->F1_SERIE+"' AND  D1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			Endif

			If lVarre
				cQuery := " "
				cQuery += "UPDATE "+_cServInt+"NOTACABEC SET F1_TIDVIRT = '"+ cID +"', F1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', F1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE F1_DOC = '" + cID + "' "
				cQuery += "AND F1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
				cQuery := ""
				cQuery += "UPDATE "+_cServInt+"NOTAITENS SET D1_TIDVIRT = '"+ cID +"', D1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', D1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE D1_DOC = '" + cID + "' "
				cQuery += "AND D1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
			EndIf

		Elseif _cRef == ''
			_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTACABEC SET IMPORT = 'S', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE F1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRBA->F1_DOC+"' AND F1_SERIE = '"+_TRBA->F1_SERIE+"' AND  F1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			If _TRBA->METODO == 'I' .and. _nRet >= 0
				_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTAITENS SET IMPORT = 'S', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE D1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRBA->F1_DOC+"' AND D1_SERIE = '"+_TRBA->F1_SERIE+"' AND  D1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			Endif
			If lVarre
				cQuery := " "
				cQuery += "UPDATE "+_cServInt+"NOTACABEC SET F1_TIDVIRT = '"+ cID +"', F1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', F1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE F1_DOC = '" + cID + "' "
				cQuery += "AND F1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
				cQuery := ""
				cQuery += "UPDATE "+_cServInt+"NOTAITENS SET D1_TIDVIRT = '"+ cID +"', D1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', D1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE D1_DOC = '" + cID + "' "
				cQuery += "AND D1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
			EndIf


		Endif

		If _cRef <> '' .and. !lMsErroAuto //.and. _nRet >= 0
			_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTACABEC SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE  F1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
			"F1_DOC = '"+_TRBA->F1_DOC+"' AND F1_SERIE = '"+_TRBA->F1_SERIE+"' AND  F1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
			"F1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			if _TRBA->METODO == 'I' .and. _nRet >=0
				_nRet := TCSQLEXEC("UPDATE "+_cServInt + "NOTAITENS SET IMPORT = 'E', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" +"  WHERE D1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "+;
				"D1_DOC = '"+_TRBA->F1_DOC+"' AND D1_SERIE = '"+_TRBA->F1_SERIE+"' AND  D1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "+;
				"D1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P') ")
			Endif
			If lVarre
				cQuery := " "
				cQuery += "UPDATE "+_cServInt+"NOTACABEC SET F1_TIDVIRT = '"+ cID +"', F1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', F1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE F1_DOC = '" + cID + "' "
				cQuery += "AND F1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
				cQuery := ""
				cQuery += "UPDATE "+_cServInt+"NOTAITENS SET D1_TIDVIRT = '"+ cID +"', D1_DOC = '"+ PADR(aRetorno[1,1],9," ") +"', D1_SERIE = '" + PADR(aRetorno[1,2],3," ") + "' "
				cQuery += "WHERE D1_DOC = '" + cID + "' "
				cQuery += "AND D1_SERIE = '" + cSerID + "' "
				TCSQLExec(cQuery)
			EndIf

		Endif

		if _nRet < 0

		Endif


		MsUnlockAll()

		DbSelectArea("_TRBA")
		_TRBA->(dbSkip())
	Enddo
	/*	cSQL:=" UPDATE "+_cServInt+ ".NOTACABEC SET  UTC_PRE_FIM='" + DTOC(Date()) + ' '+ Time() + "' WHERE F1_FILIAL = '"+_TRBA->F1_FILIAL+"' AND "
	cSQL+=" F1_DOC = '"+_TRBA->F1_DOC+"' AND F1_SERIE = '"+_TRBA->F1_SERIE+"' AND  F1_FORNECE = '"+_TRBA->F1_FORNECE+"' AND "
	cSQL+=" F1_LOJA = '"+_TRBA->F1_LOJA+"' AND IMPORT IN ('P')

	If U_fUTC_UPD(cSQL)


	EndIf*/

	_TRBA->(dbCloseArea())

	nModulo := 5
	cModulo := "FAT"

	dDataBase := _dDtBk
	cFilAnt := _cFilBk
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		RpcClearEnv()
	EndIf
Return()
