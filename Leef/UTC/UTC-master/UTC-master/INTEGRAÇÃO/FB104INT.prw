#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪哪哪哪目北
北砅rograma  ?FB104INT   Autor ?Lucas A. Maffazioli         ?Data ?18/11/15  潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪拍哪哪哪穆哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪哪哪哪拇北
北砋nidade   ?TRS              ?Contato ?lucas.maffazioli@totvs.com.br        潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪聊哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北矰escricao ?Integra玢o - Importa玢o das notas de sa韉a, geradas a partir dos  潮?
北?         ?Pedidos de Venda.                                                 潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北砋so       ? Exclusivo para uso do cliente TNH                                潮?
北媚哪哪哪哪牧哪穆哪哪哪哪履哪哪穆哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北矨nalista  ? Data  ?Manutencao Efetuada                                      潮?
北媚哪哪哪哪哪哪呐哪哪哪哪拍哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪拇北
北?         ? /  /  ?                                                         潮?
北滥哪哪哪哪哪哪牧哪哪哪哪聊哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁北
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌*/

User Function FB104INT(_cQuery, _cDatabase, cSerie, cChamada)

	Private _cErro		:= ""
	Private _cGravaErr	:= ""
	Private _cSerie		:= cSerie
	Private _cChamada	:= Iif(Empty(cChamada), "", "Chamada: "+cChamada+"|||")
	Private _cServInt
	Private _cLogInt:=""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf



	If Empty(_cSerie)
		_cSerie := "1"
	EndIf
	If !Empty(_cChamada)
		_cLogInt += _cChamada + CRLF
	EndIf

	_cLogInt += "Iniciando Log..." + CRLF
	Processa({|| fImport(_cQuery, _cDatabase) },"Gerando Notas de Sa韉a...")



Return

Static Function fImport(_cQuery, _cDatabase)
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
	Local aPvlNfs		:= {}  // Array que alimenta a fun玢o de gera玢o de nota MaPvlNfs()
	Local cNota			:= ""
	Local lErroAuto		:= .F.
	Local ANOTAS        := {}
	Local aNotaFeita	:= {}
	Local nTamSD2		:= TamSX3("D2_DOC")[1]
	Local _t := 0
	Local _j := 0
	Local nX := 0
	Local cDirLoc       :=""
	Local bBlock := ErrorBlock()
	Local FB104INT
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})

	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE

		If SELECT("_TRB") > 0
			_TRB->(DbCloseArea())

		Endif
		_cLogInt+= "EXECUTANDO QUERY:" + _cCRLF
		_cLogInt+=_cLogInt + _cCRLF

		_cFilBk := cfilAnt
		_dDtBk 	:= dDataBase

		TCQUERY _cQuery new Alias _TRB
		DbSelectArea("_TRB")

		_TRB->(dbgoTop())
		_aStru  := SC5->( dbStruct() )
		For _t := 1 to _TRB->(fCount())
			nLoop := aScan(_aStru,{|x| alltrim(x[1]) == alltrim(_TRB->(FIELDNAME(_t)))  })
			if nLoop > 0
				If _aStru[ nLoop, 2 ] <> "C"
					TcSetField( "_TRB", _aStru[nLoop,1],_aStru[nLoop,2],_aStru[nLoop,3],_aStru[nLoop,4])
				EndIf
			Endif
		Next _t


		_TRB->(dbgoTop())
		If _TRB->(EOF())

			_cRef += "| Query n鉶 retornou nada!"
		EndIf
		_cLogInt+=_cRef + _cCRLF

		do while !_TRB->(EOF())
			//DbSelectArea("_TRB")
			_nRecno 	:= _TRB->R_E_C_N_O_
			_aSF2 		:= {}
			_cGravaErr	:= ""
			_cRef 		:= ""
			_cStatus	:= _TRB->C5_STATUS
			//dDataBase := _TRB->F2_DTDIGIT
			cFilAnt 	:= _TRB->C5_FILIAL

			_cLogInt += "Processando registro " + _TRB->C5_NUM + CRLF


			SC5->(DbSetOrder(1))
			If SC5->(MsSeek( _TRB->C5_FILIAL+_TRB->C5_NUM ))
				If !Empty(SC5->C5_NOTA)
					_cRef += "Pedido de venda j?tem nota gerada. Pedido:" + _TRB->C5_NUM + " Nota: " + _TRB->C5_NOTA + " Serie: " + SC5->C5_SERIE //+ " Fornecedor: " + _TRB->F2_CLIENTE + " Loja: " + _TRB->F2_LOJA
					_cLogInt+= _cRef
				EndIf
			Else
				_cRef += "Pedido de venda n鉶 existe. Pedido:" + _TRB->C5_NUM  //+ " Serie: " + _TRB->F2_SERIE + " Fornecedor: " + _TRB->F2_CLIENTE + " Loja: " + _TRB->F2_LOJA
				_cLogInt+= _cRef
			Endif

			cQuery := "Select * FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL + F2_PDV = '" + _TRB->C5_FILIAL+_TRB->C5_NUM + "' "
			TCQUERY cQuery new Alias TMP
			DbSelectArea("TMP")

			SF2->(DbSetOrder(1))
			//If SF2->(MsSeek( _TRB->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) ))
			If !TMP->(EOF())
				_cRef += "Nota fiscal desse pedido j?existe na base de dados. Nota:" + TMP->F2_DOC + " Serie: " + TMP->F2_SERIE + " Fornecedor: " + TMP->F2_CLIENTE + " Loja: " + TMP->F2_LOJA
				_cLogInt+= _cRef
			EndIf
			dbCloseArea("TMP")


			// Query de Itens
			_cQuery := " SELECT * FROM "+_cDatabase+"PEDVENITENS SC6 WHERE SC6.C6_FILIAL = '"+_TRB->C5_FILIAL+"' AND SC6.C6_NUM = '"+_TRB->C5_NUM+"' AND "+;
			" SC6.C6_LOJA = '"+_TRB->C5_LOJACLI+"' "+;
			" ORDER BY C6_NUM,C6_ITEM "
			TcQuery _cQuery new Alias _NIT
			DbSelectArea("_NIT")

			_NIT->(DbGoTop())

			Begin Transaction
				Begin Transaction
					If Empty(_cRef) .and. !lErroAuto
						//dbSelectArea("_TRB")

						// Se ja foi importado
						If AllTrim(_TRB->IMPORT) == 'T'
							SC6->(DbSetOrder(1))
							////////////////////////////SC6->(MsSeek(xFilial("SC6")+ SC6->(C6_)  ))
							_NIT->(dbGoTop())
							If !_NIT->(EOF()) .and. Empty(_cRef)
								_aSD2 		:= {}
								_aSF2 		:= {}
								_nDespesa 	:= 0
								_nSeguro 	:= 0
								_nValFre 	:= 0
								_nDescont 	:= 0
								_lCont 		:= .T.
								_cItem 		:= ""
								aItensVld	:= {}

								Do While !_NIT->(EOF()) .and. _lCont
									If _cItem == _NIT->C6_ITEM
										_lCont 		:= .F.
										lErroAuto 	:= .T.
										_cGravaErr 	:= "| Encontrado sequencia duplicada na nota: "+_NIT->C6_ITEM
									ElseIf Empty(_NIT->C6_TES) // .AND. _cStatus == 'A'
										_lCont 		:= .F.
										lErroAuto 	:= .T.
										_cGravaErr 	:= "| Encontrado item sem TES: "+_NIT->C6_TES
									elseIf _NIT->C6_PRCVEN > 999999999 .or. _NIT->C6_VALOR > 999999999
										_lCont 		:= .F.
										lErroAuto 	:= .T.
										_cGravaErr 	:= "| Encontrado item com valor inv醠ido: "+_NIT->C6_NUM
									else
										_aTmpSD2 := {}

										For _j := 1 to _NIT->(FCount ())
											DbSelectArea('_NIT')
											if aScan( _aNotCpo2, _NIT->(fieldname(_j))) == 0
												aadd(_aTmpSD2,{ _NIT->(fieldname(_j)), &(_NIT->(fieldname(_j)))  ,NIL})
											EndIf
										Next _j
										//aadd(_aSD2,aclone(u_ordAuto(_aTmpSD2)))
										aadd(aItensVld,aclone(u_ordAuto(_aTmpSD2)))
									Endif
									_cItem := _NIT->C6_ITEM
									_NIT->(DbSkip())
								Enddo

								// Faz as libera珲es
								_NIT->(dbGoTop())
								aPvlNfs := {}

								DbselectArea('_TRB')
								If _cGravaErr == ''
									If SC5->(MsSeek( _TRB->C5_FILIAL+_TRB->C5_NUM ))
										aPvlNfs   := {}
										aBloqueio := {{"","","","","","","",""}}
										// Liberacao de pedido
										cFilSav := cFilAnt
										cFilAnt := _TRB->C5_FILIAL
										Ma410LbNfs(2,@aPvlNfs,@aBloqueio)

										// Checa itens liberados
										Ma410LbNfs(1,@aPvlNfs,@aBloqueio)

										_cLogInt 	+= "Pedido "+ SC5->C5_NUM +" liberado. Status: "+SC5->C5_LIBEROK + CRLF

										If Empty(aBloqueio) .And. !Empty(aPvlNfs)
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
												_cLogInt += "Nota de sa韉a "+cNota+" N肙 INCLU虳A."
												_cRef := "Nota de sa韉a "+cNota+" DO PEDIDO DE VENDA "+_TRB->C5_NUM+" N肙 INCLU虳A."

												_cLogInt+= _cRef
												//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))
											Else
												_cLogInt += "Nota de sa韉a "+cNota+" inclu韉a com sucesso."
											EndIf
										Else
											_cRef := SC5->C5_NUM  + " - Pedido com bloqueio de estoque, credito ou quantidade."
											//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))
											_cLogInt+= _cRef
										EndIf
									Endif
								Else
									//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cGravaErr,Alltrim(GetMv("ML_EMSKA2")))
								Endif
							elseif _cRef == ''
								_cRef := "N鉶 foram encontrados os itens relativos ao pedido."
								_cLogInt+= _cRef

								//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))
							Endif
						else
							_cRef := "N鉶 foram encontrados os itens relativos ao pedido."
							_cLogInt+= _cRef
							//u_EnviaWF("Erro rotina FB104INT.",Iif(Empty(_cChamada), "", _cChamada)+_cRef,Alltrim(GetMv("ML_EMSKA2")))

						Endif
					Endif
					_NIT->(DbCloseArea())
					If cErro <> ''
						lContinua := .F.
						cErro     := ""
					EndIf
					if lErroAuto .or. _cRef != ''
						If lContinua .AND. lErroAuto
							MostraErro("\LogIntg\","FB104INT.txt")
						EndIf

						DisarmTransaction()

						//_TRB->C5_NUM
						cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'E' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C5_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C5_NUM = '" + _TRB->C5_NUM  + "' "

						cQuery += " "

						cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'E' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C6_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C6_NUM = '" + _TRB->C5_NUM  + "' "
						Memowrite("C:\Temp\testes1234.txt", cQuery)

						TCSQLExec (cQuery)
					Else

						cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_TNOTAGER = '"+ cNotaFeita + "' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C5_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C5_NUM = '" + _TRB->C5_NUM  + "' "
						TCSQLExec(cQuery)

						cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_SERIE = '"+ _cSerie + "' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C5_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C5_NUM = '" + _TRB->C5_NUM  + "' "
						TCSQLExec(cQuery)


						//_TRB->C5_NUM
						cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'S' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C5_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C5_NUM = '" + _TRB->C5_NUM  + "' "

						cQuery += " "

						cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'S' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C6_FILIAL = '" + _TRB->C5_FILIAL  + "' "
						cQuery += "  AND C6_NUM = '" + _TRB->C5_NUM  + "' "

						TCSQLExec (cQuery)

					Endif
				End Transaction

			End Transaction
			MsUnlockAll()

			//DbSelectArea("_TRB")
			_TRB->(dbSkip())
		Enddo
		_TRB->(dbCloseArea())

		nModulo := 5
		cModulo := "FAT"

		dDataBase := _dDtBk
		cFilAnt := _cFilBk


		ErrorBlock(oLastError)
		RECOVER


		_cLogInt+=_cGravaErr
		_cLogInt+=cErro
		U_LOGNOVO (cDir,"FB104INT",_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,"FB104INT",_cLogInt)
	EndIf


	Memowrite("C:\Temp\FB104_cRef.txt", _cRef)
	Memowrite("C:\Temp\FB104_cGravaErr.txt", _cGravaErr)
	Memowrite("C:\Temp\FB104_cErro.txt", cErro)

Return()









/*/
苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘苘?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北谀哪哪哪哪穆哪哪哪哪哪履哪哪哪履哪哪哪哪哪哪哪哪哪哪哪履哪哪穆哪哪哪哪哪勘?
北矲uncao    矼aLiberOk ?Autor 矱duardo Riera          ?Data ?0.03.99  潮?
北媚哪哪哪哪呐哪哪哪哪哪聊哪哪哪聊哪哪哪哪哪哪哪哪哪哪哪聊哪哪牧哪哪哪哪哪幢?
北矰escri噮o 矨tualizacao do Campo C5_LiberOk                             潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砇etorno   砃enhum                                                      潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北砅arametros矱xpA1: Array com os Pedidos de Venda                        潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪穆哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?  DATA   ?Programador   矼anutencao Efetuada                         潮?
北媚哪哪哪哪呐哪哪哪哪哪哪哪呐哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪幢?
北?07/05/99 ?Aline C. Vale ?Controle de Eliminacao de Residuos Mata500 潮?
北滥哪哪哪哪牧哪哪哪哪哪哪哪牧哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪俦?
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌哌?
Fun玢o padr鉶 alterada para atender as necessidades da rotina
/*/
Static Function _MaLiberOk(aPedidos,lResiduo)

	Local aArea    := GetArea()
	Local nCntFor  := 0
	Local lLiberOk := .T.
	Local lTotal   := .T.

	#IFDEF TOP
	Local cQuery   := ""
	Local cQry     := ""
	#ENDIF

	lResiduo    := If(ValType(lResiduo)=='U',.F.,lResiduo)

	For nCntFor := 1 To Len(aPedidos)
		dbSelectArea("SC5")
		dbSetOrder(1)
		If MsSeek(xFilial("SC5")+aPedidos[nCntFor])

			#IFDEF TOP
			If ( TcSrvType()<>"AS/400" )
				SC6->(dbCommit())
				cQry   := "MALIBEROK1"

				cQuery := "SELECT COUNT(*) QTDVEN FROM "+RetSqlName("SC6")
				cQuery += " WHERE C6_FILIAL = '"+xFilial("SC6")+"' AND"
				cQuery += " C6_NUM = '"+aPedidos[nCntFor]+"' AND"
				cQuery += " C6_QTDVEN>(C6_QTDEMP+C6_QTDENT) AND"
				cQuery += " C6_BLQ <> 'R ' AND "
				cQuery += " D_E_L_E_T_<>'*' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.T.)
				If ( QTDVEN > 0 )
					lLiberOk := .F.
				EndIf
				dbCloseArea()
				dbSelectArea("SC6")
				If ( lResiduo )
					SC6->(dbCommit())

					cQuery := "SELECT COUNT(*) RESIDUO FROM "+RetSqlName("SC6")
					cQuery += " WHERE C6_FILIAL = '"+xFilial("SC6")+"' AND"
					cQuery += " C6_NUM = '"+aPedidos[nCntFor]+"' AND"
					cQuery += " C6_QTDVEN>C6_QTDENT AND"
					cQuery += " C6_BLQ<>'R ' AND "
					cQuery += " D_E_L_E_T_<>'*' "
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.T.)
					If ( RESIDUO > 0 )
						lTotal := .F.
					EndIf
					dbCloseArea()
				EndIf
			Else
				#ENDIF
				dbSelectArea("SC6")
				dbSetOrder(1)
				MsSeek(xFilial("SC6")+aPedidos[nCntFor])
				While ( !Eof() .And. xFilial("SC6")       == SC6->C6_FILIAL .And.;
				aPedidos[nCntFor] == SC6->C6_NUM )
					//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
					//砎erifica se Todos os Itens foram Liberados                              ?
					//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
					If ( Alltrim(SC6->C6_BLQ) <> "R" )
						If ( SC6->C6_QTDVEN > SC6->C6_QTDEMP + SC6->C6_QTDENT .And. lLiberOk )
							lLiberOk := .F.
						EndIf
						If ( lResiduo .And. SC6->C6_QTDVEN > SC6->C6_QTDENT )
							lTotal := .F.
						EndIf
						If !lLiberOk
							Exit
						EndIf
					EndIf
					dbSelectArea("SC6")
					dbSkip()
				EndDo
				#IFDEF TOP
			EndIf
			#ENDIF
			dbSelectArea("SC5")
			//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
			//矨tualiza do C5_LIBEROK                                                  ?
			//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
			If lLiberOk
				RecLock("SC5")
				SC5->C5_LIBEROK := "S"
				If lResiduo .And. lTotal .And. Empty(SC5->C5_NOTA)
					SC5->C5_NOTA := Repl("X",Len(SC5->C5_NOTA))
				EndIf
				MsUnLock()

				//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
				//矱limina o saldo do relacionamento de pedidos finalizados.?
				//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪?
				If 	lResiduo 						.AND.;
				lTotal 							.AND.;
				FindFunction("A410UsaAdi") 		.AND.;
				A410UsaAdi( SC5->C5_CONDPAG ) 	.AND.;
				FindFunction("FPedAdtRsd")

					FPedAdtRsd( "R", { SC5->C5_NUM } )
				EndIf
			EndIf
		Endif
	Next nCntFor
	//谀哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪目
	//砇estaura o Area  de Entrada                                             ?
	//滥哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪哪馁
	RestArea(aArea)
Return(.T.)
