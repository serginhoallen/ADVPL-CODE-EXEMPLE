#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'

//Integração pedido de venda / Nota de saída - Devolução PF e PJ

User Function FB115INT()

	Local cQuery := ""

	Private _cRef := ""
	Private _cServInt
	Private nHdl := 0
	Private cEnter := CHR(13) + CHR(10)
	Private cMailLog


	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando Processo de geração pedido de venda / Nota de saída - Devolução PF e PJ - FB115INT - " + DTOC(Date()) +' '+ Time() )
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA1,SA1,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'


	Else

		conout("##Iniciando Processo de geração pedido de venda / Nota de saída - Devolução PF e PJ - FB115INT - " + DTOC(Date()) +' '+ Time() )
	EndIf

	_cFilAnt := cFilant

	_cAlias := GetNextAlias()
	If GetMV("MV_BASEINT") == "P"
		nHdl := U__Sem101FAT("Dev_PF_PJ")
		If nHdl == 0
			conout("Dev_PF_PJ - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif
		_cServInt := "IntegracaoServer.dbo."
	Else
		nHdl := U__Sem101FAT("Geracao_CLIE_PROT")
		If nHdl == 0
			conout("Dev_PF_PJ - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	_cQuery := " SELECT * "
	_cQuery += " FROM [SERVER4]." + _cServInt + "PEDVEN SC5 "
	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "PEDVENITENS AS SC6 ON SC5.C5_NUM = SC6.C6_NUM "
	_cQuery += " WHERE SC5.IMPORT = 'N' "
	_cQuery += "   AND SC6.IMPORT = 'N' "
	_cQuery += "   AND SC5.C5_TIPO = 'D' "
	_cQuery += "   AND SC6.C6_NFORI <> '' "
	_cQuery += " ORDER BY SC5.C5_NUM, SC6.C6_ITEM "

	conout("QUERY QUE FOI EXECUTADA: ")
	conout(_cQuery)

	Memowrite("C:\Temp\FB115INT.txt", _cQuery)


	conout("Importação Produtos:  U_FB101PCP")
	conout(_cQuery)
	// Importação Produtos
	U_FB101PCP()

	conout("//Criar Pedido de Venda:  U_FB101FAT")
	//Criar Pedido de Venda
	U_FB101FAT(_cQuery)

	conout("//Criar Pedido de Venda:  fImport")
	fImport(_cServInt)

Return


Static Function fImport(_cServInt)

	Local aNotas	:= {}
	Local lErroAuto := .F.
	Local _t		:= 0
	Local _j		:= 0
	Local nX		:= 0
	Local lContinua:= .F.
    Local _cQryMcd:=""
	_cQuery := "SELECT DISTINCT C5_NUM, SC5.*  FROM [SERVER4]." + _cServInt + 'PEDVEN'+ " SC5 "
	_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "PEDVENITENS AS SC6 ON SC5.C5_NUM = SC6.C6_NUM "
	_cQuery += " WHERE SC5.IMPORT = 'T' "
	_cQuery += " AND SC5.C5_TIPO = 'D' "
	_cQuery += " AND   SC6.C6_NFORI <> '' "
	_cQuery += " AND   SC5.D_E_L_E_T_ <> '*' "
	_cQuery += " ORDER BY SC5.C5_NUM "

	Memowrite("C:\Temp\FB115INT_2.txt", _cQuery)
	conout("QUERY QUE FOI EXECUTADA: ")
	conout('query' )

	_cFilBk := cfilAnt
	_dDtBk 	:= dDataBase
	TCQUERY _cQuery new Alias _TRC
	DbSelectArea("_TRC")

	_TRC->(dbgoTop())
	_aStru  := SC5->( dbStruct() )
	For _t := 1 to _TRC->(fCount())
		nLoop := aScan(_aStru,{|x| alltrim(x[1]) == alltrim(_TRC->(FIELDNAME(_t)))  })
		if nLoop > 0
			If _aStru[ nLoop, 2 ] <> "C"
				TcSetField( "_TRC", _aStru[nLoop,1],_aStru[nLoop,2],_aStru[nLoop,3],_aStru[nLoop,4])
			EndIf
		Endif
	Next _t


	_TRC->(dbgoTop())

	While !_TRC->(EOF())

		conout('1  - ' + _cRef )
		//Validação se já existe nota gerada para o pedido em foco / pedido existente
		//
		SC5->(DbSetOrder(1))
		If SC5->(MsSeek( _TRC->C5_FILIAL+_TRC->C5_NUM ))
			If !Empty(SC5->C5_NOTA)
				_cRef += "Pedido de venda já tem nota gerada. Pedido:" + _TRC->C5_NUM + " Nota: " + _TRC->C5_NOTA + " Serie: " + SC5->C5_SERIE
				_cQryMcd := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN "
				_cQryMcd += " SET   IMPORT   	= 'S', "
				_cQryMcd += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
				_cQryMcd += "       IMPHORA = '"	+   Time() + "'"
				_cQryMcd += " WHERE "
				_cQryMcd += " 	   C5_FILIAL = '" + _TRC->C5_FILIAL + "'"
				_cQryMcd += "   AND C5_NUM   = '"  + _TRC->C5_NUM  + "'"
				_cQryMcd += "   AND IMPORT = 'T' "
				TCSQLExec(_cQryMcd)
			EndIf
		Else
			_cRef += "Pedido de venda não existe. Pedido:" + _TRC->C5_NUM
		Endif
		//
		// Fim validação de nota existente

		conout('2  - ' + _cRef )

		//Validação se já existe nota gerada para o Pedido em foco
		//
		cQuery := "Select * FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL + F2_PDV = '" + _TRC->C5_FILIAL+_TRC->C5_NUM + "' "
		TCQUERY cQuery new Alias TMP
		DbSelectArea("TMP")
		SF2->(DbSetOrder(1))
		If !TMP->(EOF())
			_cRef += "Nota fiscal desse pedido já existe na base de dados. Nota:" + TMP->F2_DOC + " Serie: " + TMP->F2_SERIE + " Fornecedor: " + TMP->F2_CLIENTE + " Loja: " + TMP->F2_LOJA
			_cQryMcd := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN "
			_cQryMcd += " SET   IMPORT   	= 'S', "
			_cQryMcd += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_cQryMcd += "       IMPHORA = '"	+   Time() + "'"
			_cQryMcd += " WHERE "
			_cQryMcd += " 	   C5_FILIAL = '" + _TRC->C5_FILIAL + "'"
			_cQryMcd += "   AND C5_NUM   = '"  + _TRC->C5_NUM  + "'"
			_cQryMcd += "   AND IMPORT = 'T' "
			TCSQLExec(_cQryMcd)
		EndIf
		dbCloseArea("TMP")
		//
		// Fim validação de nota existente

		conout('3  - ' + _cRef )

		// Query de Itens
		//
		_cQuery2 := " SELECT * FROM [SERVER4]." + _cServInt + 'PEDVENITENS'+ " SC6 WHERE SC6.C6_FILIAL = '"+_TRC->C5_FILIAL+"' AND SC6.C6_NUM = '"+_TRC->C5_NUM+"' AND "+;
		" SC6.C6_LOJA = '"+_TRC->C5_LOJACLI+"' AND SC6.D_E_L_E_T_ <> '*'  "+;
		" ORDER BY C6_NUM,C6_ITEM "
		TcQuery _cQuery2 new Alias _TIT
		DbSelectArea("_TIT")

		Memowrite("C:\Temp\FB115INT_3.txt", _cQuery2)
		conout('3  - ' + _cRef )
		//
		// Fim query Itens
		_cGravaErr := ""
		_cLog 	   := ""
		_aNotCpo2  := {}
		Begin Transaction
			Begin Transaction
				If Empty(_cRef)
					dbSelectArea("_TRC")

					// Se ja foi importado
					If AllTrim(_TRC->IMPORT) == 'T'
						SC6->(DbSetOrder(1))
						////////////////////////////SC6->(MsSeek(xFilial("SC6")+ SC6->(C6_)  ))
						_TIT->(dbGoTop())
						If !_TIT->(EOF()) .and. Empty(_cRef)
							_aSD2 		:= {}
							_aSF2 		:= {}
							_nDespesa 	:= 0
							_nSeguro 	:= 0
							_nValFre 	:= 0
							_nDescont 	:= 0
							_lCont 		:= .T.
							_cItem 		:= ""
							aItensVld	:= {}

							Do While !_TIT->(EOF()) .and. _lCont
								If _cItem == _TIT->C6_ITEM
									_lCont 		:= .F.
									lErroAuto 	:= .T.
									_cGravaErr 	:= "| Encontrado sequencia duplicada na nota: "+_TIT->C6_ITEM
								ElseIf Empty(_TIT->C6_TES) // .AND. _cStatus == 'A'
									_lCont 		:= .F.
									lErroAuto 	:= .T.
									_cGravaErr 	:= "| Encontrado item sem TES: "+_TIT->C6_TES
								elseIf _TIT->C6_PRCVEN > 999999999 .or. _TIT->C6_VALOR > 999999999
									_lCont 		:= .F.
									lErroAuto 	:= .T.
									_cGravaErr 	:= "| Encontrado item com valor inválido: "+_TIT->C6_NUM
								else
									_aTmpSD2 := {}

									For _j := 1 to _TIT->(FCount ())
										DbSelectArea('_TIT')
										if aScan( _aNotCpo2, _TIT->(fieldname(_j))) == 0
											aadd(_aTmpSD2,{ _TIT->(fieldname(_j)), &(_TIT->(fieldname(_j)))  ,NIL})
										EndIf
									Next _j
									//aadd(_aSD2,aclone(u_ordAuto(_aTmpSD2)))
									aadd(aItensVld,aclone(u_ordAuto(_aTmpSD2)))
								Endif
								_cItem := _TIT->C6_ITEM
								_TIT->(DbSkip())
							Enddo

							// Faz as liberações
							_TIT->(dbGoTop())
							aPvlNfs := {}

							DbselectArea('_TRC')
							If _cGravaErr == ''
								If SC5->(MsSeek( _TRC->C5_FILIAL+_TRC->C5_NUM ))
									aPvlNfs   := {}
									aBloqueio := {{"","","","","","","",""}}
									// Liberacao de pedido
									cFilSav := cFilAnt
									cFilAnt := _TRC->C5_FILIAL
									Ma410LbNfs(2,@aPvlNfs,@aBloqueio)

									// Checa itens liberados
									Ma410LbNfs(1,@aPvlNfs,@aBloqueio)

									_cLog 	+= "Pedido "+ SC5->C5_NUM +" liberado. Status: "+SC5->C5_LIBEROK + CRLF

									If Empty(aBloqueio) .And. !Empty(aPvlNfs)
										_cSerie := '1'
										nItemNf  := a460NumIt(_cSerie)
										aadd(aNotas,{})
										// Efetua as quebras de acordo com o numero de itens
										For nX := 1 To Len(aPvlNfs)
											If Len(aNotas[Len(aNotas)])>=nItemNf
												aadd(aNotas,{})
											EndIf
											aadd(aNotas[Len(aNotas)],aClone(aPvlNfs[nX]))
										Next nX

										aNotaFeita := {}

										//U_ShowArray(aNotas)

										// Gera as notas de acordo com a quebra
										For nX := 1 To Len(aNotas) //X,X,.F.,.F.,.F.,.F.,.F.,3,3,.F.,.F.
											//cNotaFeita:=MaPvlNfs(aNotas[nX],cSerie,aParam460[01]==1,aParam460[02]==1,aParam460[03]==1,aParam460[04]==1,aParam460[05]==1,aParam460[07],aParam460[08],aParam460[15]==1,aParam460[16]==2)
											cNotaFeita:=MaPvlNfs(aNotas[nX],_cSerie,.F.,.F.,.F.,.F.,.F.,3,3,.F.,.F.)

											//AADD(aNotaFeita,PADR(cNotaFeita,nTamSD2))
										Next nX

										If MaFisFound()
											MaFisEnd()
										EndIf
										cFilAnt := cFilSav

										If Empty(cNotaFeita)
											_cLog += "Nota de saída "+cNotaFeita+" NÃO INCLUÍDA."
											_cRef := "Nota de saída "+cNotaFeita+" DO PEDIDO DE VENDA "+_TRC->C5_NUM+" NÃO INCLUÍDA."
											//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))
										Else
											_cLog += "Nota de saída "+cNotaFeita+" incluída com sucesso."
										EndIf
									Else
										_cRef := SC5->C5_NUM  + " - Pedido com bloqueio de estoque, credito ou quantidade."
										//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))

									EndIf
								Endif
							Else
								//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cGravaErr,Alltrim(GetMv("ML_EMSKA2")))
							Endif
						elseif _cRef == ''
							_cRef := "Não foram encontrados os itens relativos ao pedido."
							//conout(_cRef)

							//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))
						Endif
					else
						_cRef := "Não foram encontrados os itens relativos ao pedido."

						//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))

					Endif
				Endif
				_TIT->(DbCloseArea())
				If _cRef <> ''
					lContinua := .F.
					_cRef     := ""
				EndIf
				if lErroAuto .or. _cRef != ''
					If lContinua .AND. lErroAuto
						MostraErro("\LogIntg\","FB104INT.txt")
					EndIf

					DisarmTransaction()

					//_TRC->C5_NUM
					cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'E' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C5_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C5_NUM = '" + _TRC->C5_NUM  + "' "

					cQuery += " "

					cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'E' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C6_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C6_NUM = '" + _TRC->C5_NUM  + "' "
					Memowrite("C:\Temp\testes1234.txt", cQuery)

					TCSQLExec (cQuery)
				Else

					cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_TNOTAGER = '"+ cNotaFeita + "' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C5_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C5_NUM = '" + _TRC->C5_NUM  + "' "
					TCSQLExec(cQuery)

					cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_SERIE = '"+ _cSerie + "' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C5_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C5_NUM = '" + _TRC->C5_NUM  + "' "
					TCSQLExec(cQuery)


					//_TRC->C5_NUM
					cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'S' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C5_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C5_NUM = '" + _TRC->C5_NUM  + "' "

					cQuery += " "

					cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'S' "
					cQuery += " WHERE D_E_L_E_T_ <> '*' "
					cQuery += "  AND C6_FILIAL = '" + _TRC->C5_FILIAL  + "' "
					cQuery += "  AND C6_NUM = '" + _TRC->C5_NUM  + "' "
					Memowrite("C:\Temp\testestesteste.txt", cQuery)

					TCSQLExec (cQuery)

				Endif
			End Transaction

		End Transaction
		MsUnlockAll()

		_TRC->(dbSkip())

	Enddo
	_TRC->(dbCloseArea())

Return





