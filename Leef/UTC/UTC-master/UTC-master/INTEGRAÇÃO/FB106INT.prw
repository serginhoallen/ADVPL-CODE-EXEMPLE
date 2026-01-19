#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#INCLUDE "RWMake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB106INT   Autor ³ Lucas A. Maffazioli         ³ Data ³ 18/11/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³ Contato ³ lucas.maffazioli@totvs.com.br        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Integração - Remessa para depósitos, utilizando pedido de venda co³±±
±±³          ³ mo parâmetro.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  Exclusivo para uso do cliente TNH                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB106INT()
	Private cDir:=""
	Private cNome:="FB106INT"
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
	ErrorBlock(oLastError)

	//-------------------------------
	Private _cServInt
	Private _cLog		:= ""
	Private _cErrof		:= ""
	Private _cGravaErr	:= ""
	Private nHdl := 0


	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE

		//_cLogInt := U_CAB_LOG()
		If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
			ConOut("##Iniciando processo de importação de pedidos de venda - FB106INT - " + Dtoc(Date()) + ' '+ Time()  )
			_cLogInt +="##Iniciando processo de importação de pedidos de venda - FB106INT - " + Dtoc(Date()) + ' '+ Time() +_cCRLF
			PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'FAT'  TABLES 'SC5,SC6'

		EndIf
		If GetMV("MV_BASEINT") == "P"
			_cServInt := "IntegracaoServer.dbo."

			nHdl := U__Sem101FAT("Transf_Nota_PROD")
			If nHdl == 0
				_cLogInt += " TRANSFERENCIA - JA ESTA EM USO."+_cCRLF
				ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif

		Else
			_cServInt := "IntegracaoServer_Prototipo.dbo."
			nHdl := U__Sem101FAT("Transf_Nota_PROT")
			If nHdl == 0
				_cLogInt +=" TRANSFERENCIA - JA ESTA EM USO." + _cCRLF
				ConOut("TRANSFERENCIA - JA ESTA EM USO.")
				RESET ENVIRONMENT
				Return
			Endif

		EndIf
		_cLogInt +="BASE DE DADOS :" + _cServInt +  _cCRLF
		_cQuery := " SELECT * "
		_cQuery += " FROM [SERVER4]." + _cServInt + "PEDVEN ISC5 "
		_cQuery += " INNER JOIN [SERVER4]." + _cServInt + "PEDVENITENS AS ISC6 ON ISC5.C5_NUM = ISC6.C6_NUM "
		_cQuery += " WHERE ISC5.IMPORT = 'N' "
		_cQuery += "   AND ISC6.IMPORT = 'N' "
		_cQuery += "   AND ISC5.C5_TIPO <> 'D' "
		_cQuery += " ORDER BY ISC5.C5_NUM, ISC6.C6_ITEM "
		_cLogInt +="CONSULTA SQL :" + _cQuery +  _cCRLF
		_cLogInt +="INICIAANDO IMPORTAÇÃO DOS PRODUTOS"	+  _cCRLF
		U_FB101PCP() 	// Importação Produtos
		_cLogInt +="FINALIZADO IMPORTAÇÃO DOS PRODUTOS" +  _cCRLF
		ConOut("INICIANDO IMPORTAÇÃO DO PEDIDO DE VENDA ")
		U_FB101FAT(_cQuery) 		// Importação PV
		ConOut("FINALIZADO IMPORTAÇÃO DO PEDIDO DE VENDA ")
		_cLogInt +="FINALIZADO IMPORTAÇÃO DO PEDIDO DE VENDA" +  _cCRLF
		_cLogInt +="CHAMANDO A FUNÇÃO fImport" +  _cCRLF
		fImport(_cServInt)

		If nHdl > 0
			CONOUT("LIBEROU")
			U__Sem101FAT(nHdl)
			nHdl := 0
		Endif


		ErrorBlock(oLastError)
		RECOVER
		_cLogInt += oLastError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return



Static Function fImport(_cServInt)
	Local _nRec			:= 0
	Local _aSF2 		:= {}
	Local _aNotCpo 		:= {}
	Local _aNotCpo2 	:= {}
	Local _nRecno		:= 0
	Local _aStru    	:= {}
	Local _cRef			:= ""
	Local _cStatus  	:= ""
	Local _nP			:= 0
	Local _nxItens		:= 0
	Local lContinua     := .T.
	Local cErro         := ""
	Local aItensVld		:= {}
	Local aPvlNfs		:= {}  // Array que alimenta a função de geração de nota MaPvlNfs()
	Local cNota			:= ""
	Local lErroAuto		:= .F.
	Local cQuery		:= ""

	Local aDadosTransf	:= {}
	Local aDadosDest	:= {}
	Local aDadosOri		:= {}
	Local aVlrProd      := {}
	Local cLoteDigi 	:= ""
	Local dDtValid2  	:= ""
	Local cNumLote 		:= ""
	Local _cQryMcd:=""
	Local _t := 0
	Local _j := 0
	Private _cQuery 	:= ""
	Private _cQuery2 	:= ""
	Private _nRecno		:= nil
	Private _nRecnoNit 	:= nil




	BEGIN SEQUENCE


		//_cLogInt += CAB_LOG()

		_cQuery := "SELECT * FROM [SERVER4]." + _cServInt + 'PEDVEN'+ " SC5 "
		_cQuery += " WHERE SC5.IMPORT = 'T' "
		_cQuery += " AND   SC5.C5_TIPO <> 'D' "
		_cQuery += " AND   SC5.D_E_L_E_T_ <> '*' "
		_cQuery += " ORDER BY SC5.C5_NUM "

		_cLogInt+="QUERY QUE SERA EXECUTADA:"+  _cCRLF
		_cLogInt+=_cQuery +  _cCRLF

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

		do while !_TRC->(EOF())
			DbSelectArea("_TRC")
			_nRecno 	:= _TRC->R_E_C_N_O_

			_aSF2 		:= {}
			_cGravaErr	:= ""
			_cRef 		:= ""
			_cStatus	:= _TRC->C5_STATUS
			//dDataBase 	:= _TRC->F2_DTDIGIT
			cFilAnt 	:= _TRC->C5_FILIAL
			cPedIni     := _TRC->C5_NUM
			_cLogInt+="Processando registro " + _TRC->C5_NUM + CRLF
			_cLog += "Processando registro " + _TRC->C5_NUM + CRLF


			SC5->(DbSetOrder(1))
			If SC5->(MsSeek( xFilial("SC5")+_TRC->C5_NUM ))
				If !Empty(SC5->C5_NOTA)
					_cRef += "Pedido de venda já tem nota gerada. Pedido:" + _TRC->C5_NUM + " Nota: " + _TRC->C5_NOTA + " Serie: " + SC5->C5_SERIE //+ " Fornecedor: " + _TRC->F2_CLIENTE + " Loja: " + _TRC->F2_LOJA
					_cQryMcd := " UPDATE  [SERVER4]." + _cServInt + "PEDVEN "
					_cQryMcd += " SET   IMPORT   	= 'S', "
					_cQryMcd += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
					_cQryMcd += "       IMPHORA = '"	+   Time() + "'"
					_cQryMcd += " WHERE "
					_cQryMcd += " 	   C5_FILIAL = '" + _TRC->C5_FILIAL + "'"
					_cQryMcd += "   AND C5_NUM   = '"  + _TRC->C5_NUM  + "'"
					_cQryMcd += "   AND IMPORT = 'T' "
					TCSQLExec(_cQryMcd)
					_cLogInt+= _cRef+  _cCRLF
					_cLogInt+= _cQryMcd +  _cCRLF
				EndIf
				ConOut("Processando registro " + _TRC->C5_NUM)
				ConOut(_cQryMcd)
			Else
				_cRef += "Pedido de venda não existe. Pedido:" + _TRC->C5_NUM  //+ " Serie: " + _TRC->F2_SERIE + " Fornecedor: " + _TRC->F2_CLIENTE + " Loja: " + _TRC->F2_LOJA

				_cLogInt+=_cRef +  _cCRLF
				ConOut(_cRef)

			Endif

			cQuery := "Select * FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL + F2_PDV = '" + xFilial("SC5")+_TRC->C5_NUM + "' "
			TCQUERY cQuery new Alias TMP
			DbSelectArea("TMP")
			_cLogInt+= cQuery +  _cCRLF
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
				_cLogInt+=_cQryMcd +  _cCRLF
				ConOut(_cLogInt)
				TCSQLExec(_cQryMcd)
			EndIf
			dbCloseArea("TMP")

			SA1->(DbSetOrder(1))
			If !SA1->(MsSeek(xFilial("SA1")+_TRC->C5_CLIENTE+_TRC->C5_LOJACLI))
				_cRef += "| Cliente Não Encontrado. Codigo/Loja: " +  _TRC->C5_CLIENTE +"/"+_TRC->C5_LOJACLI
			Endif
			_cLogInt+=_cRef+  _cCRLF
			// Query de Itensj
			_cQuery2 := " SELECT * FROM [SERVER4]." + _cServInt + 'PEDVENITENS'+ " SC6 WHERE SC6.C6_FILIAL = '"+_TRC->C5_FILIAL+"' AND SC6.C6_NUM = '"+_TRC->C5_NUM+"' AND "+;
			" SC6.C6_LOJA = '"+_TRC->C5_LOJACLI+"' AND SC6.D_E_L_E_T_ <> '*'  "+;
			" ORDER BY C6_NUM,C6_ITEM "
			_cLogInt+=_cQuery2 +  _cCRLF
			TcQuery _cQuery2 new Alias _TIT
			DbSelectArea("_TIT")


			_TIT->(DbGoTop())
			Begin Transaction

				Begin Transaction
					If _cRef == '' .and. !lErroAuto
						_TIT->(dbGoTop())

						If !_TIT->(EoF()) .and. Empty(_cRef) // == ''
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
								_nRecnoNit 	:= _TRC->R_E_C_N_O_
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
										dbSelectArea('_TIT')
										If aScan( _aNotCpo2, _TIT->(fieldname(_j))) == 0
											aadd(_aTmpSD2,{ _TIT->(fieldname(_j)), &(_TIT->(fieldname(_j)))  ,NIL})
										EndIf
									Next _j
									aadd(aItensVld,aclone(u_ordAuto(_aTmpSD2)))
								Endif
								_cItem := _TIT->C6_ITEM
								_TIT->(DbSkip())
								_cLogInt+=_cGravaErr +  _cCRLF
							Enddo

							// Faz as liberações
							_TIT->(dbGoTop())
							aPvlNfs := {}
							aDadosTransf	:= {}
							aDadosDest		:= {}
							aDadosOri		:= {}
							aVlrProd        := {}
							cOper2 := ""
							aTeses := {}

							While !_TIT->(EOF()) .and. _lCont
								cOper2 := _TIT->C6_OPER2

								_cLog 	+= _TIT->C6_FILIAL+_TIT->(C6_NUM+C6_ITEM+C6_PRODUTO)+ CRLF
								If SC6->( MsSeek(_TIT->C6_FILIAL+_TIT->(C6_NUM+C6_ITEM+C6_PRODUTO)) )
									_cLog 	+= "Item"+_TIT->C6_ITEM+" liberado. Status "+_TIT->C6_BLQ + CRLF
									//U_ShowArray(aDadosTransf)
									SC9->(DbSetOrder(1))
									SC9->(DbSeek(xFilial("SC9")+_TIT->(C6_NUM+C6_ITEM) ))			//FILIAL+NUMERO+ITEM
									SC5->(DbSetOrder(1))
									SC5->(DbSeek(xFilial("SC5")+_TIT->(C6_NUM) ) )	 				//FILIAL+NUMERO
									SC6->(DbSetOrder(1))
									SC6->(DbSeek(xFilial("SC6")+_TIT->(C6_NUM+C6_ITEM) ))			//FILIAL+NUMERO+ITEM
									SE4->(DbSetOrder(1))
									SE4->(DbSeek(xFilial("SE4")+_TRC->C5_CONDPAG) )					//FILIAL+CONDPAG
									SB1->(DbSetOrder(1))
									SB1->(DbSeek(xFilial("SB1")+_TIT->C6_PRODUTO ) )				//FILIAL+PRODUTO
									SB2->(DbSetOrder(1))
									SB2->(DbSeek(xFilial("SB2")+_TIT->(C6_PRODUTO+C6_LOCAL) ))		//FILIAL+PRODUTO+LOCAL
									SB8->(DbSetOrder(3))
									SB8->(DbSeek(xFilial("SB8")+_TIT->(C6_PRODUTO+C6_LOCAL) ))		//FILIAL+PRODUTO+LOCAL
									SF4->(DbSetOrder(1))
									SF4->(DbSeek(xFilial("SF4")+_TIT->C6_TES ))						//FILIAL+CODIGO
									If IsTranCQ() .And. AllTrim(SB2->B2_LOCAL)==AllTrim(GetMv("MV_CQ"))
										nSaldoMov := SaldoRJCQ(SB2->B2_COD,'','','','','','',dDataBase,SB2->B2_LOCAL,.T.)[8]
									Else
										// Saldo do Produto
										nSaldoMov := SaldoMov(.F.,.T.,nil,.F.,0,0,.T.)
									EndIf

									cLoteDigi 	:= SB8->B8_LOTECTL
									dDtValid2  	:= SB8->B8_DTVALID
									cNumLote 	:= SB8->B8_NUMLOTE
									AADD(aDadosTransf,{_TRC->C5_FILIAL,_TIT->C6_PRODUTO,_TIT->C6_LOCAL,_TIT->C6_QTDVEN,_TIT->C6_UNSVEN,_TRC->FILDES,;
									_TIT->C6_LOCAL,_TRC->C5_CLIENTE,_TRC->C5_LOJACLI,_TRC->C5_CLIENTE,_TRC->C5_LOJACLI,"","","","","", cLoteDigi ,;
									cNumLote ,dDtValid2,_TIT->C6_LOCALIZ, "1"/*cNumSerie*/})
									AADD(aDadosDest  ,{_TIT->R_E_C_N_O_,SB2->B2_QATU,_TIT->C6_QTDLIB /*nSaldoMov*/,SB2->B2_QTSEGUM,ConvUm(SB2->B2_COD,_TIT->C6_QTDLIB /*nSaldoMov*/,0,2),SB2->B2_COD,SB2->B2_LOCAL})
									AADD(aDadosOri   ,{_TIT->R_E_C_N_O_,SB2->B2_QATU,_TIT->C6_QTDLIB /*nSaldoMov*/,SB2->B2_QTSEGUM,ConvUm(SB2->B2_COD,_TIT->C6_QTDLIB /*nSaldoMov*/,0,2),SB2->B2_COD,SB2->B2_LOCAL})
									AADD(aVlrProd, {_TIT->C6_PRCVEN,_TIT->C6_PRUNIT,_TIT->C6_VALOR,_TIT->C6_PRODUTO,_TIT->C6_QTDVEN})
									SF4->(dbSetOrder(1))
									SF4->(MsSeek(xFilial("SF4")+_TIT->C6_TES))
									If _TIT->C6_TES >= '500'
										AADD(aTeses      ,{_TIT->C6_PRODUTO,SF4->F4_TESDV,_TIT->C6_TES} )
									Else
										AADD(aTeses      ,{_TIT->C6_PRODUTO,_TIT->C6_TES,SF4->F4_TESDV} )
									EndIf


								Else
									_cGravaErr 	+= "| Item do pedido não encontrado: "+_TIT->C6_ITEM
								EndIf
								_cLogInt+=_cGravaErr +  _cCRLF
								_TIT->(DbSkip())
							Enddo
							_cLogInt+="FB106INT - Antes da rotina U_FB101COM ou U_FB104INT - " + DTOC(Date()) + ' ' + Time() +  _cCRLF
							CoNout("FB106INT - Antes da rotina U_FB101COM ou U_FB104INT - " + DTOC(Date()) + ' ' + Time() )

							DbselectArea('_TRC')
							// Marca o pedido como liberado
							//Alert(_cGravaErr)
							If _cGravaErr == ''
								_cLog += "Nenhum erro na rotina, iniciando execução de filhos."

								If cOper2 == '59' .OR. 	cOper2 == '58' .OR. cOper2 == '57' .OR. cOper2 == '56'	.OR. cOper2 == '60'	.OR. cOper2 == '77'
									If (Len(aDadosTransf) > 0) .and. (Len(aDadosDest) > 0)
										CoNout("FB106INT - Chamando rotina FB101COM - " + DTOC(Date()) + ' ' + Time() )
										_cLogInt+="FB106INT - Chamando rotina FB101COM - " + DTOC(Date()) + ' ' + Time()
										U_FB101COM(aDadosTransf,aDadosOri,aDadosDest,aTeses,cPedIni,cOper2,_TRC->C5_NUM,_TRC->C5_FILIAL,aVlrProd)

									Else
										_cLog += "Nota de saída "+cNota+" NÃO INCLUÍDA."
										_cRef := "Nota de saída "+cNota+" DO PEDIDO DE VENDA "+_TRC->C5_NUM+" NÃO INCLUÍDA."
										//u_EnviaWF("Erro na tranferência pela rotina FB106INT.",_cRef,Alltrim(GetMv("ML_EMSKA2")))
										_cLogInt+=_cLog+  _cCRLF
										_cLogInt+=_cRef+  _cCRLF
									EndIf
								Else
									cQuery := "SELECT * FROM "+ _cServInt +"PEDVEN" + " SC5 " + CRLF
									cQuery += " WHERE SC5.D_E_L_E_T_ <> '*' "
									cQuery += " AND SC5.C5_NUM = '"+ _TRC->C5_NUM +"' "

									_cLog += "Processando rotina de geração de nota de saída para o pedido " + _TRC->C5_NUM + CRLF
									_cLogInt+=_cLog+  _cCRLF
									_cLogInt+=_cRef+  _cCRLF

									U_FB104INT(cQuery, _cServInt, "1", "FB106INT") // - Gera a nota de saída do pedido
								Endif
								_TIT->(DbSkip())
							Else
								//u_EnviaWF("Erro rotina FB106INT.",_cGravaErr,Alltrim(GetMv("ML_EMSKA2")))
							Endif
						elseif _cRef == ''
							_cRef := "Não foram encontrados os itens relativos ao pedido."


						Endif
					Endif


					If cErro <> ''
						lContinua := .F.
						cErro     := ""
					EndIf
					if lErroAuto .or. _cRef != ''

						DisarmTransaction()
					Endif
				End Transaction
			End Transaction
			MsUnlockAll()
			DbSelectArea("_TRC")
			_TIT->(dbCloseArea())
			_TRC->(dbSkip())
		Enddo
		_TRC->(dbCloseArea())

		nModulo := 5
		cModulo := "FAT"

		dDataBase := _dDtBk
		cFilAnt := _cFilBk


		ErrorBlock((oLastError))
		RECOVER
		U_LOGNOVO (cDir,"FB103INT",_cLogInt)
		_cLogInt:=""
		ErrorBlock((oLastError))
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,"FB103INT",_cLogInt)
	EndIf


Return()

