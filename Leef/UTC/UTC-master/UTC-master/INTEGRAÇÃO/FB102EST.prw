#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#include 'parmtype.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB102EST    ³        Autor ³MAURICIO DANI      ³ Data ³ 27/10/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ mauricio.dani@totvs.com.br            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±Descrição: Fonte que faz a tranferêcia de estoque.                             ³±±
±±                                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


user function FB102EST()
	Local aErros := {}
	Local   cTitle    := "Erro tranferência de estoque."
	Local cProduto    := ""
	Local cUM	      := ""
	Local cLocPad     := ""
	Local cLocaliz    := ""
	Local _cLocalDs   := ""
	Local _cEnderDs   := ""
	Local nQuant      := 0
	Local cNumSer     := ""
	Local cDoc        := ""
	Local _dData      := CtoD('01/01/2015')
	Local cLote       := ""
	Local cD3_TIDVIRT:= ""
	Local xInfo       := {}
	Local aMata261 	  := {}
	Local aItem		  := {}
	Local lauto		  := .F.
	Local _CQUERY      :=   ""
	Local nStatus := 0
	Local cNome:="TRANSEST_"
	Local _cLogInt := ""
	Local aSaldos:={}
	Local _cServInt
	Local bSaldo:= .F.
	Private _cMsgErro := ""
	PRIVATE cCusMed  := ""
	PRIVATE AREGSD3  := {}
	PRIVATE aCtbDia  := {}
	Private _cServInt
	Private cDir:=""
	Private cDirLoc:=""

	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
	//-------------------------------
	Private _cErrof		:= ""
	Private _cGravaErr	:= ""
	Private nHdl := 0
	Private lAutoErrNoFile := .T.
	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	ConOut("######################################################################################")
	ConOut("######################################################################################")
	U_FB101EST()
	ConOut("######################################################################################")
	ConOut("######################################################################################")
	ConOut("######################################################################################")



	BEGIN SEQUENCE
		If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
			lAuto := .T.
			ConOut("##Iniciando processo de importação de pedidos de venda - FB102EST")

			PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'EST'  TABLES 'SC5,SC6'
			cCusMed := GetMv("MV_CUSMED")
			If GetMV("MV_BASEINT") == "P"
				_cServInt := "IntegracaoServer.dbo."
				nHdl := U__Sem101FAT("TRS_EST_PROD")
				If nHdl == 0
					ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
					RESET ENVIRONMENT
					Return
				Endif
			Else
				nHdl := U__Sem101FAT("TRS_EST_PROT")
				If nHdl == 0
					ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
					RESET ENVIRONMENT
					Return
				Endif

				_cServInt := "IntegracaoServer_Prototipo.dbo."
			EndIf

			_cLogInt +=" EXECUTANDO EM :" + _cServInt + _cCRLF
			_cQuery := " SELECT TOP 100 SD4.FILIAL,SD4.PRODORI,SD4.AMRZORI,SD4.UNIDADE,SD4.LOCALIZ,SD4.PRODEST,SD4.ARMZDEST,SD4.ENDERDEST,SD4.QUANTIDADE,SD4.SERIE,SD4.DOCUMENTO,SD4.DATA,SD4.LOTE,SD4.IMPORT ,SD4.id_virtuallis"
			_cQuery += " FROM [SERVER4]." + _cServInt + "TRANSEST SD4 "
			_cQuery += " WHERE SD4.IMPORT = 'N' "
			_cQuery += " ORDER BY SD4.DATA, SD4.FILIAL, SD4.PRODORI "
			_cLogInt +=" QUERY QUE SERA EXECUTADA :" +  _cCRLF
			_cLogInt +=_cQuery+  _cCRLF
			TCQUERY _cQuery new Alias _TRC
			DbSelectArea("_TRC")
		Else
			cCusMed := GetMv("MV_CUSMED")

			If GetMV("MV_BASEINT") == "P"
				_cServInt := "IntegracaoServer.dbo."
				nHdl := U__Sem101FAT("TRS_EST_PROD")
				If nHdl == 0
					ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
					RESET ENVIRONMENT
					Return
				Endif

			Else
				nHdl := U__Sem101FAT("TRS_EST_PROT")
				If nHdl == 0
					ConOut(" TRANSFERENCIA - JA ESTA EM USO.")
					RESET ENVIRONMENT
					Return
				Endif

				_cServInt := "IntegracaoServer_Prototipo.dbo."
			EndIf
			_cLogInt +=" QUERY QUE SERA EXECUTADA :" +  _cCRLF

			_cQuery := " SELECT TOP 100 SD4.FILIAL,SD4.PRODORI,SD4.AMRZORI,SD4.UNIDADE,SD4.LOCALIZ,SD4.PRODEST,SD4.ARMZDEST,SD4.ENDERDEST,SD4.QUANTIDADE,SD4.SERIE,SD4.DOCUMENTO,SD4.DATA,SD4.LOTE,SD4.IMPORT,SD4.id_virtuallis "
			_cQuery += " FROM [SERVER4]." + _cServInt + "TRANSEST SD4 "
			_cQuery += " WHERE SD4.IMPORT = 'N' "
			_cQuery += " ORDER BY SD4.DATA ,SD4.FILIAL, SD4.PRODORI "

			TCQUERY _cQuery new Alias _TRC
			DbSelectArea("_TRC")
			_cLogInt += _cQuery +  _cCRLF
		EndIf

		_TRC->(dbgoTop())

		While !_TRC->(EoF())
			_cLogInt += 	U_CAB_LOG()
			_cLogInt +="##Iniciando processo de importação de pedidos de venda - FB102EST" + _cCRLF
			Begin Transaction
				cProduto  := _TRC->PRODORI
				cLocPad   := _TRC->AMRZORI
				cUM	      := _TRC->UNIDADE
				cLocaliz  := _TRC->LOCALIZ
				cProdDst  := _TRC->PRODEST
				_cLocalDs := _TRC->ARMZDEST
				_cEnderDs := _TRC->ENDERDEST
				nQuant    := _TRC->QUANTIDADE
				cNumSer   := _TRC->SERIE
				cDoc      := _TRC->DOCUMENTO


				/*CalcEst
				Tipo: Processamento e Planilha

				Devolve a quantidade e saldos do estoque de um produto/almoxarifado em uma
				determinada data. Esta função é utilizada para a obtenção dos saldos iniciais em
				estoque na data em referência.

				Sintaxe

				CalcEst(cProduto, cAlmox, dData)
				Parâmetros
				cProduto - Produto a ser pesquisado
				cAlmox - Almoxarifado a pesquisar
				dData - Data desejada
				Retorna
				aArray - Array contendo:
				Elemento 1 - Quantidade inicial em estoque na data
				Elemento 2 - Custo inicial na data na moeda 1
				Elemento 3 - Custo inicial na data na moeda 2
				Elemento 4 - Custo inicial na data na moeda 3
				Elemento 5 - Custo inicial na data na moeda 4
				Elemento 6 - Custo inicial na data na moeda 5
				Elemento 7 - Quantidade inicial na segunda unidade de medida

				Exemplo

				aSaldos:=CalcEst(SB1->B1_COD,SB1->B1_LOCPAD, dDataBase)
				nQuant:=aSaldos[1]*/
				_dData    := _TRC->DATA
				_cLogInt +="****************************************************************************************"+  _cCRLF
				_cLogInt +="                              BUSCADO SALDO DO PRODUTO                                  "+  _cCRLF
				_cLogInt +="****************************************************************************************"+  _cCRLF
				_cLogInt +="PRODUTO: " + cProduto +  _cCRLF
				_cLogInt +="QUANTIDADE: " + STR(nQuant) +  _cCRLF
				bSaldo:= .F.
				While !bSaldo

					aSaldos:=CalcEst(cProduto,cLocPad,_dData,_TRC->FILIAL )
					_cLogInt +="****************************************************************************************"+  _cCRLF
					_cLogInt +="DATA: " + DToC(_dData) +  _cCRLF
					_cLogInt +="SALDO: "+ STR(aSaldos[1]) +  _cCRLF

					If aSaldos[1]>=nQuant
						bSaldo:= .T.

					Else
						If 	_dData>=dDataBase
							bSaldo:= .T.

							_cLogInt +="PRODUTO SEM SALDO DISPONIVEL "+  _cCRLF

						Else
							_dData:=DaySum(_dData,1)
						EndIf
					EndIf
					_cLogInt +="****************************************************************************************"+  _cCRLF
				EndDo
				cLote     := _TRC->LOTE
				cDescOri	  := SB1->(FBuscaCpo("SB1",1,xFilial("SB1")+alltrim(cProduto),"B1_DESC"))
				cDescDes	  := SB1->(FBuscaCpo("SB1",1,xFilial("SB1")+alltrim(cProdDst),"B1_DESC"))
				//If u_FBTRS01VLD(cProduto,cUM,cLocPad,cLocaliz,cProdDst,cUM,_cLocalDs,_cEnderDs,nQuant,nQuant,cNumSer,cLote,_TRC->FILIAL) //trata validações para transferencia
				cFilBkpg := cFilAnt
				cFilAnt  := _TRC->FILIAL
				cD3_TIDVIRT:=cValToChar(_TRC->id_virtuallis)


				aMata261 := {}
				aItem:= {}
				aadd(aMata261,{cDoc,_dData})

				_cLogInt +="****************************ORIGEM**************************************************************"+  _cCRLF
				//aadd(aItem,{"D3_ITEM",'001',Nil})
				aadd(aItem,{"D3_COD", cProduto, Nil}) //Cod Produto origem
				_cLogInt +="D3_COD:"+ cProduto+  _cCRLF
				aadd(aItem,{"D3_DESCRI",cDescOri, Nil}) //descr produto origem
				_cLogInt +="D3_DESCRI:"+ cDescOri+  _cCRLF
				aadd(aItem,{"D3_UM", cUM, Nil}) //unidade medida origem
				_cLogInt +="D3_UM:"+ cUM+  _cCRLF
				aadd(aItem,{"D3_LOCAL", cLocPad, Nil}) //armazem origem
				_cLogInt +="D3_LOCAL:"+ cLocPad+  _cCRLF
				aadd(aItem,{"D3_LOCALIZ", cLocaliz, Nil}) //Informar endereço origem
				_cLogInt +="D3_LOCALIZ:"+ cLocaliz+  _cCRLF

				_cLogInt +="*****************************DESTINO*********************************************************"+  _cCRLF

				aadd(aItem,{"D3_COD", cProdDst, Nil}) //cod produto destino
				_cLogInt +="D3_COD:"+ cProdDst+  _cCRLF
				aadd(aItem,{"D3_DESCRI", cDescDes, Nil}) //descr produto destino
				_cLogInt +="D3_DESCRI:"+ cDescDes+  _cCRLF
				aadd(aItem,{"D3_UM", cUM, Nil}) //unidade medida destino
				_cLogInt +="D3_UM:"+ cUM+  _cCRLF
				aadd(aItem,{"D3_LOCAL", _cLocalDs, Nil}) //armazem destino
				_cLogInt +="D3_LOCAL:"+ _cLocalDs+  _cCRLF
				aadd(aItem,{"D3_LOCALIZ", _cEnderDs,Nil}) //Informar endereço destino
				_cLogInt +="D3_LOCALIZ:"+ _cEnderDs+  _cCRLF
				aadd(aItem,{"D3_NUMSERI", "", Nil}) //Numero serie
				aadd(aItem,{"D3_LOTECTL", "", Nil}) //Lote Origem
				aadd(aItem,{"D3_NUMLOTE", "", Nil}) //sublote origem
				aadd(aItem,{"D3_DTVALID", '', Nil}) //data validade
				aadd(aItem,{"D3_POTENCI", 0, Nil}) // Potencia
				aadd(aItem,{"D3_QUANT", nQuant, Nil}) //Quantidade
				aadd(aItem,{"D3_QTSEGUM", 0, Nil}) //Seg unidade medida
				aadd(aItem,{"D3_ESTORNO", "", Nil}) //Estorno
				aadd(aItem,{"D3_NUMSEQ", "", Nil}) // Numero sequencia D3_NUMSEQ

				aadd(aItem,{"D3_LOTECTL", "", Nil}) //Lote destino
				aadd(aItem,{"D3_NUMLOTE", "", Nil}) //sublote destino
				aadd(aItem,{"D3_DTVALID", '', Nil}) //validade lote destino
				aadd(aItem,{"D3_ITEMGRD", "", Nil}) //Item Grade
				aAdd(aMata261,aItem)
				lMSErroAuto := .F.
				lMsHelpAuto := .F.

				//D3_FILIAL+D3_DOC+D3_COD
				dbSelectArea('SD3')
				SD3->( dbSetOrder( 2 ) )
				If SD3->( dbSeek( xFilial('SD3') + cDoc+ cProdDst  ) )
					_cLogInt +="REGISTRO JA EXISTE"+  _cCRLF
					_cLogInt +="Documneto :"+ cDoc+  _cCRLF
					_cLogInt +="Produto Origem  :"+ cProduto+  _cCRLF
					_cLogInt +="Produto destino  :"+ cProdDst+  _cCRLF

				Else
					MSExecAuto({|x,y|,MATA261(x,y)},aMata261,3)
				Endif
				DBCloseArea('SD3')

				If lMsErroAuto

					aErro := GetAutoGRLog()
					For nW := 1 To Len(aErro)
						_cLogInt += aErro[nW] +_cCRLF
					Next nW


					_cLogInt +="ERRO AO EXECUTAR O EXECAUTO"+  _cCRLF

					cQuery := " UPDATE " + _cServInt + "TRANSEST SET IMPORT = 'E' , IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "' "+  _cCRLF
					cQuery += "  ,MSGERRO   = '" +    SUBSTR(StrTran(_cLogInt, "'", ""),1,1999)  + "' "
					cQuery += "  WHERE FILIAL     = '" + _TRC->FILIAL     + "' "+  _cCRLF
					cQuery += "  AND PRODORI      = '" + _TRC->PRODORI    + "' "+  _cCRLF
					cQuery += "  AND AMRZORI      = '" + _TRC->AMRZORI    + "' "+  _cCRLF
					cQuery += "  AND UNIDADE      = '" + _TRC->UNIDADE    + "' "+  _cCRLF
					cQuery += "  AND PRODEST      = '" + _TRC->PRODEST    + "' "+  _cCRLF
					cQuery += "  AND ARMZDEST     = '" + _TRC->ARMZDEST   + "' "+  _cCRLF
					cQuery += "  AND QUANTIDADE   = " + cValToChar(_TRC->QUANTIDADE) + " "
					cQuery += "  AND IMPORT       = 'N' "
					_cLogInt += cQuery +  _cCRLF
					if !lAuto
						MostraErro()
					Endif
					DISARMTRANSACTION()
					RollBackSX8()
					nStatus :=  TCSQLExec(cQuery)

					If (nStatus < 0)
						_cLogInt += TCSQLError() +  _cCRLF
					Endif


				Else

					/*    GRAVA D3_TIDVIRT*/
					dbSelectArea("SD3")
					dbSetOrder(2) // A1_FILIAL + A1_COD + A1_LOJA
					dbSeek(xFilial("SD3") + cDoc+ cProduto)

					IF FOUND() // Avalia o retorno da pesquisa realizada
						RECLOCK("SD3", .F.)
						_cLogInt += "Gravando o valor D3_TIDVIRT " + cD3_TIDVIRT +  _cCRLF
						SD3->D3_TIDVIRT := cD3_TIDVIRT
						SD3->D3_UTC0001 := DTOS(DATE())+ SUBSTR(TIME(), 1, 2) +SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2)
						MSUNLOCK()

					ELSE
						_cLogInt += "D3_TIDVIRT Não gravado " + cD3_TIDVIRT +  _cCRLF

						// Destrava o registro
					ENDIF
					DBCloseArea('SD3')


					dbSelectArea("SD3")
					dbSetOrder(2) // A1_FILIAL + A1_COD + A1_LOJA
					dbSeek(xFilial("SD3") + cDoc+cProdDst )

					IF FOUND() // Avalia o retorno da pesquisa realizada
						RECLOCK("SD3", .F.)
						_cLogInt += "Gravando o valor D3_TIDVIRT " + cD3_TIDVIRT +  _cCRLF
						SD3->D3_TIDVIRT := cD3_TIDVIRT
						SD3->D3_UTC0001 := DTOS(DATE())+ SUBSTR(TIME(), 1, 2) +SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2)
						MSUNLOCK()

					ELSE
						_cLogInt += "D3_TIDVIRT Não gravado " + cD3_TIDVIRT +  _cCRLF

						// Destrava o registro
					ENDIF
					DBCloseArea('SD3')

					/*    GRAVA D3_TIDVIRT*/
					cQuery := " UPDATE " + _cServInt + "TRANSEST SET IMPORT = 'S' , IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "' "+  _cCRLF
					cQuery += "  ,MSGERRO   = '" +    SUBSTR(StrTran(_cLogInt, "'", ""),1,1999)  + "' "
					cQuery += "  WHERE FILIAL     = '" + _TRC->FILIAL     + "' "+  _cCRLF
					cQuery += "  AND PRODORI      = '" + _TRC->PRODORI    + "' "+  _cCRLF
					cQuery += "  AND AMRZORI      = '" + _TRC->AMRZORI    + "' "+  _cCRLF
					cQuery += "  AND UNIDADE      = '" + _TRC->UNIDADE    + "' "+  _cCRLF
					cQuery += "  AND PRODEST      = '" + _TRC->PRODEST    + "' "+  _cCRLF
					cQuery += "  AND ARMZDEST     = '" + _TRC->ARMZDEST   + "' "+  _cCRLF
					cQuery += "  AND QUANTIDADE   = " + cValToChar(_TRC->QUANTIDADE) + " "+  _cCRLF
					cQuery += "  AND IMPORT       = 'N' "+  _cCRLF

					_cLogInt +=cQuery+  _cCRLF

					nStatus :=  TCSQLExec(cQuery)
					If (nStatus < 0)
						_cLogInt += TCSQLError() +  _cCRLF
					Endif
					ConfirmSX8()
				EndIf
				cFilAnt := cFilBkpg

				_cMsgErro := ""

			End Transaction
			IF _cLogInt <>""

				U_LOGNOVO (cDir,IIF(lMsErroAuto== .T.,"ERRO_","") + cNome+_TRC->DOCUMENTO ,_cLogInt)
				_cLogInt:=""
			EndIf

			_TRC->(dbSkip())

		EndDo
		ErrorBlock(oLastError)
		RECOVER
		IF _cLogInt <>""

			_cLogInt += oLastError
			U_LOGNOVO (cDir,"ERRO_"+ cNome,_cLogInt)
			_cLogInt:=""
		EndIf
		If nHdl > 0
			CONOUT("LIBEROU - FB102EST")
			U__Sem101FAT(nHdl)
			nHdl := 0
		Endif

	END SEQUENCE

Return





