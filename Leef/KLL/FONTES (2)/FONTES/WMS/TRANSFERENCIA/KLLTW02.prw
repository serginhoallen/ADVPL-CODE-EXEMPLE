#include 'protheus.ch'
#include 'parmtype.ch'
#Include "rwmake.ch"
#Include "tbiconn.ch"

/*/{Protheus.doc} KLLTW02
Rotina que fará a transferência automática do Endereço Exped (LOCAL 20)
para o Endereço Exped (LOCAL 40)
- WMS NÃO TRABALHA COM 2 ARMAZENS DISTINTOS.
@type function
@author Rafael Scheibler
@since 30/05/2019
@version P12.1.017
@return null
/*/

user function KLLTW02()

	Local lAuto := .T.

	//INICIA O AMBIENTE
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA '02' FILIAL '0101' USER 'job' PASSWORD 'job123' TABLES 'SB1,SD3,SBF,DCH,DC3,SB8,SBE,SB5' MODULO 'EST'

	U_KLLMW02(lAuto)

	RESET ENVIRONMENT

Return(Nil)


//Rotina chamada via Menu ou via Job
//Menu - lAuto = .f.
//Job  - lAuto = .t.
User Function KLLMW02(lAuto)

	Local cquery   := ""
	Local cEndORI  := ""
	Local cEndDES  := ""
	Local nOpcAuto := 3
	Local _cInc    := ""
	Local aMsgErro := {}
	Local cMsgErro := ""
	Local lRe4     := .F.
	Local lDe4     := .F.

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .T.
	Private INCLUI		:= .T.
	Private _aLog		:= {}

	Default lAuto := .F.

    // pra isolar completamente esta rotina, basta retornar daqui, sem executar o resto do codigo
	RETURN   // rotina isolada em 14/06/23 - leef - machado/douglas fraga.
	//-------------------------------------------------------------------------------------------

	DBSelectArea("SX6")
	DBSelectArea("SX2")
	DBSelectArea("SX3")
	DBSelectArea("SIX")
	DBSelectArea("SB1")
	DBSelectArea("SB2")
	DBSelectArea("NNR")

	cEndORI := GETMV("ES_ENDEXP1") //Local e Endereço de Origem
	cEndDES := GETMV("ES_ENDEXP2") //Local e Endereço de Destino

	if Select("TEMP") <> 0
		TEMP->(DbCloseArea())
	endif

	cquery := "SELECT * "
	cquery += "FROM "+RetSqlName("SBF")+" WHERE BF_LOCAL = '"+GETMV("MV_LOCPROC")+"' AND BF_LOCALIZ = '"+cEndORI+"' AND D_E_L_E_T_ <> '*' AND BF_QUANT > 0 "

	DbUseArea( .T., "TOPCONN", TcGenQry( , , cquery ), "TEMP", .F., .T. )
	TEMP->(DBGoTOP())

	nTotReg := Contar("TEMP","!Eof()")
	TEMP->(DbGoTop())

	While TEMP->(!EOF())
		U_xConout("KLLMW02: "+ dToC(date()) + Space(1) + Time() + ' - Iniciando procedimento de transferencia de armazens ... ')
		aadd(_aLog, dToC(date()) + Space(1) + Time() + ' - Iniciando procedimento de transferencia de armazens ... ')

		Begin Transaction
			_aLog := {}

			lVldZon		:= .f.
			lVldSeq		:= .f.

			aMsgErro	:= {}
			cMsgErro	:= ""

			DBSelectArea("SB1")
			DBSetOrder(1)
			DBSeek(xFilial("SB1")+TEMP->BF_PRODUTO)

			cProduto 	:= Padr( TEMP->BF_PRODUTO , TamSx3("B1_COD")[1] )

			//ORIGEM
			cAlmOri		:= TEMP->BF_LOCAL //Armaz 20
			cDescrOri   := SB1->B1_DESC
			cUmOri      := SB1->B1_UM
			cEndOri		:= Padr( TEMP->BF_LOCALIZ 	, TamSx3("D3_LOCALIZ")[1] )
			cLoteOri	:= Padr( TEMP->BF_LOTECTL  	, TamSx3("D3_LOTECTL")[1] )

			//DESTINO
			cAlmDest    := "40" //Armaz 40
			cDescrDest  := SB1->B1_DESC
			cUmDest     := SB1->B1_UM
			cEndDest	:= Padr( cEndDES 			, TamSx3("D3_LOCALIZ")[1] )
			cLoteDest	:= Padr( TEMP->BF_LOTECTL 	, TamSx3("D3_LOTECTL")[1] )

			//VALIDAÇÃO DA ZONA DE ARMAZENAGEM
			DBSelectArea("SBE")
			DBSetOrder(1)
			DBSeek(xFilial("SBE")+"40"+cEndDES)

			DBSelectArea("SB5")
			DBSetOrder(1)
			DBSeek(xFilial("SB5")+SB1->B1_COD)

			IF SB5->B5_CODZON == SBE->BE_CODZON
				lVldZon := .T.
			ELSE

				DBSelectArea("DCH")
				DBSetOrder(1)

				IF !DbSeek(xFilial("DCH")+SB1->B1_COD+SBE->BE_CODZON)
					//Cria a Zona
					cQueryDCH := "SELECT MAX(DCH_ORDEM) ORDEM FROM "+RetSqlName("DCH")+" WHERE DCH_CODPRO = '"+SB1->B1_COD+"' AND D_E_L_E_T_ <> '*'"
					DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDCH ), "TMPDCH", .F., .T. )

					TMPDCH->(DBGoTOP())
					_ProxOrdem := SOMA1(TMPDCH->ORDEM)

					TMPDCH->(DBCloseArea())

					//Grava uma nova Zona x Produto
					Reclock("DCH",.t.)
					DCH->DCH_FILIAL	:= xFilial("DCH")
					DCH->DCH_CODPRO := SB1->B1_COD
					DCH->DCH_CODZON	:= SBE->BE_CODZON
					DCH->DCH_ORDEM	:= _ProxOrdem
					MsUnlock()
				ENDIF

				//Ou já tem a Zona ou Criou uma nova
				lVldZon := .T.
			ENDIF

			//VALIDACAO DA SEQ. ABASTECIMENTO
			DBSelectArea("DC3")
			DBSetOrder(2) //DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
			IF DbSeek(xFilial("DC3")+SB1->B1_COD+cAlmDest+SBE->BE_ESTFIS)
				lVldSeq := .T.
			ELSE
				//Cria a Sequencia
				cQueryDC3 := "SELECT MAX(DC3_ORDEM) ORDEM FROM "+RetSqlName("DC3")+" WHERE DC3_CODPRO = '"+SB1->B1_COD+"' AND DC3_LOCAL = '"+cAlmDest+"' AND D_E_L_E_T_ <> '*' "
				DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDC3 ), "TMPDC3", .F., .T. )

				TMPDC3->(DBGoTOP())
				_ProxOrdem := SOMA1(TMPDC3->ORDEM)

				TMPDC3->(DBCloseArea())

				//Grava uma Seq Abastecimento para o 40
				RecLock("DC3",.t.)
				DC3->DC3_FILIAL := xFilial("DC3")
				DC3->DC3_LOCAL	:= cAlmDest
				DC3->DC3_CODPRO := SB1->B1_COD
				DC3->DC3_ORDEM	:= _ProxOrdem
				DC3->DC3_TPESTR := SBE->BE_ESTFIS
				DC3->DC3_CODNOR	:= "000001" //PICKING
				DC3->DC3_TIPEND := "4" //Tipo de Endereço - compartilha com outros produtos
				DC3->DC3_TIPSEP := "3"
				DC3->DC3_EMBDES := "1"
				DC3->DC3_PRIEND := "1"
				MsUnlock()

				lVldSeq := .t.
			ENDIF

			DBSelectArea("SB2")
			DBSetOrder(1)
			IF !DBSeek(xFilial("SB2")+SB1->B1_COD+cAlmDest)

				U_xConout("KLLMW02: "+"Criando saldo para o produto "+SB1->B1_COD)
				aadd(_aLog, "Criando saldo para o produto "+SB1->B1_COD)
				// cTipoSb2   	:= CriaVar("B2_TIPO",.T.) // <<<<<< b2_tipo esta sendo gravado duas vezes. Por logica, grava a segunda. Remover. Mauro - Solutio. 14/04/2022.
				cTipo		:= ""
				cDescricao 	:= ""

				dbSelectArea("NNR")
				dbSetOrder(1)

				If(DbSeek(FWxFilial("NNR")+"40"))
					cDescricao 	:= NNR_DESCRI
					cTipo		:= NNR_TIPO
				Endif

				RecLock("SB2",.T.)
				SB2->B2_FILIAL 	:= xFilial("SB2")
				SB2->B2_COD 	:= SB1->B1_COD
				SB2->B2_LOCAL	:= "40"
				// SB2->B2_TIPO	:= cTipoSb2 // <<<<<< b2_tipo esta sendo gravado duas vezes. Por logica, grava a segunda. Remover. Mauro - Solutio. 14/04/2022.
				SB2->B2_LOCALIZ	:= cDescricao
				SB2->B2_TIPO 	:= cTipo
				Msunlock()

			ENDIF

			//Somente se tiver zona e sequencia corretos, faz a transferência
			IF lVldZon .and. lVldSeq

				U_xConout("KLLMW02: "+dToC(date()) + Space(1) + Time() + " - Preparando a transferencia ... ")
				aadd(_aLog, dToC(date()) + Space(1) + Time() + " - Preparando a transferencia ... ")

				//Reseta array transferência
				_aTransfer 	:= {}
				lMsErroAuto := .F.

				//DADOS GERAIS TRANSFERENCIA
				cDocto := Criavar("D3_DOC")
				cDocto := IIF(Empty(cDocto),GetSX8Num("SD3", "D3_DOC",,1),cDocto)

				DBSelectArea("SD3")
				DBSetOrder(2) //D3_FILIAL+D3_DOC+D3_COD
				MsSeek(xFilial("SD3")+cDocto)

				While Found()
					If ( __lSx8 )
						ConfirmSx8()
					EndIf
					// Se já existe essa numeração, deverá pegar um novo
					cDocto := GetSX8Num("SD3", "D3_DOC",,1)
					MsSeek(xFilial("SD3")+cDocto)
				EndDo

				_aTransfer 	:= {{cDocto,dDataBase}}

				DBSelectArea("SB8")
				DBSetOrder(3) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
				DBSeek(xFilial("SB8")+SB1->B1_COD+cAlmOri+cLoteOri)

				nQtde       := TEMP->BF_QUANT
				dDataValid  := SB8->B8_DTVALID
				nQtde2      := ConvUm(cProduto,nQtde,0,2)

				aAuto  := {}
				aItem  := {}
				aLinha := {}
				nX     := 0

				aAdd(_aTransfer,{	cProduto,;
					cDescrOri,;
					cUmOri,;
					cAlmOri,;
					cEndOri,;
					cProduto,;
					cDescrDest,;
					cUmDest,;
					cAlmDest,;
					cEndDest,;
					space(20),;
					cLoteOri,;
					space(6),;
					dDataValid,;
					criavar("D3_POTENCI"),; //0
				nQtde,;
					criavar("D3_QTSEGUM"),; //nQtde2
				criavar("D3_ESTORNO"),; //space(1)
				criavar("D3_NUMSEQ"),;//cProximo
				"",;//cLoteDest
				CtoD(""),;//dDataValid
				space(3),;
					space(3),;
					space(3),;
					"TRANSF EXPEDICAO"})

				// Informa os dados do array no log.
				_cInc :=	"Dados do Produto: "+Chr(13)+Chr(10)
				_cInc += 	"Prod Orig:		"	+ cProduto 		+ Chr(13)+Chr(10)
				_cInc += 	"Desc Orig:		"	+ cDescrOri		+ Chr(13)+Chr(10)
				_cInc += 	"Um Orig: 		"	+ cUmOri		+ Chr(13)+Chr(10)
				_cInc += 	"Almox Orig:	"	+ cAlmOri		+ Chr(13)+Chr(10)
				_cInc += 	"End Orig:		"	+ cEndOri		+ Chr(13)+Chr(10)
				_cInc += 	"Prod Dest:		"	+ cProduto		+ Chr(13)+Chr(10)
				_cInc += 	"Desc Dest:		"	+ cDescrDest	+ Chr(13)+Chr(10)
				_cInc += 	"Um Dest:		"	+ cUmDest		+ Chr(13)+Chr(10)
				_cInc += 	"Almox Dest:	"	+ cAlmDest		+ Chr(13)+Chr(10)
				_cInc += 	"End Dest:		"	+ cEndDest		+ Chr(13)+Chr(10)
				_cInc += 	"Quant:			"	+ Str(nQtde)	+ Chr(13)+Chr(10)
				_cInc += 	"" + Chr(13)+Chr(10)

				U_xConout ("KLLMW02: "+ _cInc)
				aadd(_aLog, _cInc)

				//Executa o EXECAUTO
				//if Len(_aTransfer) > 1
				MsExecAuto({|x,y| mata261(x,y)},_aTransfer,nOpcAuto)

				if lmsErroAuto
					cMsgErro := ""
					aMsgErro := GetAutoGrLog()
					aEval(aMsgErro, {|x| cMsgErro + x + CRLF})

					If Empty(cMsgErro)
						cMsgErro := "KLLTW02: Erro não identificado - Protheus EXECAUTO MATA261"
					Else
						cMsgErro := "KLLTW02: Erro  Protheus EXECAUTO MATA261" + CRLF + cMsgErro
					Endif

					RollBackSX8()
					U_xConout ("KLLMW02: "+ "Produto "+alltrim(cProduto)+" nao foi transferido! " + cMsgErro)
					aadd(_aLog, "Produto "+alltrim(cProduto)+" nao foi transferido!" + cMsgErro)
					DisarmTransaction()
					//----------------------
					DBSelectArea("SD3")
					DBSetOrder() //D3_FILIAL+D3_DOC+D3_COD
					dBSeek(xFilial("SD3")+cDocto+cProduto)
					while !eof() .and. SD3->D3_DOC==cDocto .and. SD3->D3_COD==cProduto
						If SD3->D3_CF == "RE4"
							lRe4 := .T.
						ENDIF
						If SD3->D3_CF == "DE4"
							lDe4 := .T.
						ENDIF
						SD3->(dbskip())
					enddo
					If !(lRe4 .and. lDe4)
						Reclock("SD3", .F.)
						DbDelete()
						SD3->(MsUnlock)
					endif
					//-----------------------
				else
					ConfirmSX8()
					U_xConout ("KLLMW02: "+ "Produto "+alltrim(cProduto)+" transferido com sucesso!")
					aadd(_aLog, "Produto "+alltrim(cProduto)+" transferido com sucesso!")
				endif
				//endif
			ELSE
				U_xConout ("KLLMW02: Não realizado Transferência. Sem zona e sequencia corretos, para realizar a transferência")
				aadd(_aLog, "Produto "+alltrim(cProduto)+" nao foi transferido! Sem zona e sequencia corretos, para realizar a transferência")
			ENDIF
			U_xConout("KLLMW02: "+ dToC(date()) + Space(1) + Time() + ' - Finalizando procedimento de transferencia de armazens ... ')
			aadd(_aLog, dToC(date()) + Space(1) + Time() + ' - Finalizando procedimento de transferencia de armazens ... ')

		End Transaction
		GrvLog_(cProduto)

		TEMP->(DBSKIP())
	EndDo

	TEMP->(DBCloseArea())

return()



/*/{Protheus.doc} GrvLog_
Grava log da transferencia, no diretorio system.
@type function
@version 12.1.27
@author Mauro - Solutio
@since 14/04/2022
/*/
Static Function GrvLog_(cProduto)

	Local _lGerou	:= Len(_aLog) > 0
	Local _cArqLog	:= "\LOG_KLLTW02\" + "KLLTW02_"+AllTrim(cProduto)+"_"+DTOS(Date())+"_"+StrTran(time(),":","")+".txt"
	Local _cLinha	:= ""
	Local _nCont	:= 0

	For _nCont := 1 to Len(_aLog)
		_cLinha += _aLog[_nCont] + Chr(13)+Chr(10)
	Next _nCont

	If _lGerou
		MemoWrite(_cArqLog, _cLinha)
	EndIf

Return()
