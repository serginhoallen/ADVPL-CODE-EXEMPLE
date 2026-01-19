#include "tryexception.ch"
#INCLUDE 'TOPCONN.CH'
#include "TBICONN.CH"
#include "TbiCode.ch"
#Include 'Protheus.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH

#define MB_OK                       0
#define MB_OKCANCEL                 1
#define MB_YESNO                    4
#define MB_ICONHAND                 16
#define MB_ICONQUESTION             32
#define MB_ICONEXCLAMATION          48
#define MB_ICONASTERISK             64

// Retornos possíveis do MessageBox
#define IDOK			    1
#define IDCANCEL		    2
#define IDYES			    6
#define IDNO			    7
User Function MTALCALT()
	// INCLUSÃO DA SOLICITAÇÃO
	Local cCR_USER:=""
	Local cCR_NUM:=""
	Local nTp:=0
	Local aRet:= .F.
	Local nOpc:=4
	cCR_USER:=SCR->CR_USER
	cCR_NUM:=SCR->CR_NUM

	If (SCR->CR_NIVEL=="1") .OR.  (SCR->CR_STATUS== "02")
		RptStatus({|| aRet:= U_WF_ALCADAS(SCR->CR_TIPO,SCR->CR_NUM,SCR->CR_USER,SCR->CR_APROV,SCR->CR_GRUPO,nTp,SCR->CR_SCHED,"")}, "Aguarde...", "Executando rotina...")
		If aRet= .T.
			RecLock("SCR", .F.)
			SCR->CR_OBS := "Este pedido foi aprovado automaticamente pois esta vinculado a um contrato de compras anual."
			SCR->CR_DATALIB:=SCR->CR_EMISSAO
			SCR->CR_USERLIB:=SCR->CR_USER
			SCR->CR_LIBAPRO:=SCR->CR_APROV
			SCR->CR_VALLIB:=SCR->CR_TOTAL
			SCR->CR_STATUS:="03"
			SCR->CR_SCHED := .T.
			SCR->CR_TIPOLIM := "D"
			MsUnLock()

		EndIf
	Else
		aAreaSC7 := GETAREA()
		SC7->(DbGotop())
		SC7->(dbSetOrder(1))
		SC7->(DbSeek( SCR->CR_FILIAL+Substr( SCR->CR_NUM,1,len(SC7->C7_NUM) ) ))

		While !SC7->(EOF()) .and. SC7->C7_FILIAL+SC7->C7_NUM == SCR->CR_FILIAL+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM))

			If Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_PRODCON")=='1' .AND. !Empty(SC7->C7_CONTRA)
				RecLock("SCR", .F.)
				SCR->CR_OBS := "Este pedido foi aprovado automaticamente pois esta vinculado a um contrato de compras anual."
				SCR->CR_DATALIB:=SCR->CR_EMISSAO
				SCR->CR_USERLIB:=SCR->CR_USER
				SCR->CR_LIBAPRO:=SCR->CR_APROV
				SCR->CR_VALLIB:=SCR->CR_TOTAL
				SCR->CR_STATUS:="03"
				SCR->CR_SCHED := .T.
				SCR->CR_TIPOLIM := "D"
				MsUnLock()
				RecLock("SC7",.F.)
				SC7->C7_CONAPRO := "L"
				SC7->(MsUnLock())

			EndIf



			SC7->(DbSkip())
		Enddo
		RESTAREA(aAreaSC7)
	EndIf


Return


User Function  MTALCFIM()
	// NA APROVAÇÃO
	Local aDoc := PARAMIXB[1]
	Local dData := PARAMIXB[2]
	Local nTp := PARAMIXB[3]
	Local cTipo:=aDoc[2]
	Local cCont:=0
	Local cNumPC:=aDoc[1]
	Local cCodAprov:=aDoc[4]
	Local lRet      := .T.
    Local aAreaSCR


	If nTp==4

		cGrpIT := Posicione("SCR",3,xFilial("SCR")+aDoc[2]+aDoc[1]+aDoc[4],"CR_ITGRP")
		// CR_FILIAL+CR_TIPO+CR_NUM+CR_APROV
		cCR_USER:=Posicione("SCR",3,xFilial("SCR")+aDoc[2]+aDoc[1]+aDoc[4],"CR_USER")
		cCR_NIVEL:=Posicione("SCR",3,xFilial("SCR")+aDoc[2]+aDoc[1]+aDoc[4],"CR_NIVEL")
		cCR_GRUPO:=aDoc[6]

		DbSelectArea("SCR")
aAreaSCR :=SCR->(GetArea())
		SCR->(DbSetOrder(1))
		If !SCR->(DbSeek(Xfilial('SCR')+cTipo+cNumPC))
			Conout('não localizou SCR '+cFilialPC+cTipo+cNumPC)
		Else
			While SCR->(!Eof())	.And. SCR->CR_FILIAL ==	Xfilial('SCR')  .And. SCR->CR_TIPO == cTipo .And. Alltrim(SCR->CR_NUM) == Alltrim(cNumPC)
				If  AllTrim(SCR->CR_APROV) == AllTrim(cCodAprov) .AND. SCR->CR_STATUS=="03" .AND.SCR->CR_SCHED != .T.
					RECLOCK("SCR", .F.)
					SCR->CR_SCHED := .T.
					MSUNLOCK()
				ElseIf 	SCR->CR_STATUS=="02" .AND.SCR->CR_SCHED != .T.
					cCR_USER:=SCR->CR_USER
					cCodAprov:=SCR->CR_APROV
					cCR_GRUPO:=SCR->CR_GRUPO

				EndIf

				If nTp==4 .AND.SCR->CR_STATUS=="02" .AND. SCR->CR_SCHED != .T.
					RptStatus({ || aRet:=U_WF_ALCADAS(cTipo,cNumPC,cCR_USER,cCodAprov,cCR_GRUPO,nTp,SCR->CR_SCHED,cGrpIT)}, "Aguarde...", "Executando rotina...")
					RECLOCK("SCR", .F.)
					SCR->CR_SCHED := .T.
					MSUNLOCK()
				ENDIF

				cCont++



				SCR->(DbSkip())
			EndDo
		Endif
		RestArea(aAreaSCR)

		If cCont=1

			RptStatus({ || aRet:=U_WF_ALCADAS(cTipo,cNumPC,cCR_USER,cCodAprov,cCR_GRUPO,9,.F.,cGrpIT)}, "Aguarde...", "Executando rotina...")
			aAreaSCR :=SCR->(GetArea())

			DbSelectArea("SCR")

			SCR->(DbSetOrder(1))
			If !SCR->(DbSeek(Xfilial('SCR')+cTipo+cNumPC))
				Conout('não localizou SCR '+cFilialPC+cTipo+cNumPC)
			Else
				While SCR->(!Eof())	.And. SCR->CR_FILIAL ==	Xfilial('SCR')  .And. SCR->CR_TIPO == cTipo .And. Alltrim(SCR->CR_NUM) == Alltrim(cNumPC)
					If  SCR->CR_STATUS=="02" .AND. SCR->CR_SCHED != .T.
						cCR_USER:=SCR->CR_USER
						cCodAprov:=SCR->CR_APROV
						cCR_GRUPO:=SCR->CR_GRUPO
						RptStatus({ || aRet:=U_WF_ALCADAS(cTipo,cNumPC,cCR_USER,cCodAprov,cCR_GRUPO,4,.F.,cGrpIT)}, "Aguarde...", "Executando rotina...")
						RECLOCK("SCR", .F.)
						SCR->CR_SCHED := .T.
						MSUNLOCK()
					EndIf
					SCR->(DbSkip())
				EndDo
			Endif
				RestArea(aAreaSCR)

		EndIf
	ENDIF






Return(lRet)




User Function WF_ALCADAS(cCR_TIPO,cCR_NUM,cCR_USER,cCR_APROV,cCR_GRUPO,nTp,cCR_SCHED,cGrpIT)

	Local aArea  := GetArea()
	Local oProcess 	:= Nil
	Local oHtml		:= Nil
	Local cDestinatario	:= ""
	Local cShape		:= ""
	Local cArqHtml	:= ""
	Local cAssunto	:= ""
	Local cUsrCorrente	:= ""
	Local cCodigoStatus	:= ""
	Local cHtmlModelo	:= ""
	Local cCxEmail   := Alltrim(SuperGetMV("MV_WFMLBOX",,"WF"))//Nome da caixa de mensagem do workflow
	Local cDescricao	:= ""
	Local cMailID		:= ""
	Local aMensIncon := {}
	Local  cNomeFor :=""
	Local nTotal1     := 25
	Local nTotal     := 0
	Local nAtual := 0
	Local nRet:= .F.
	Local aProd:={}

	Local cFilDe  := Space(TamSX3('C7_FILIAL')[01])
	Local cNum   := Space(TamSX3('C7_NUM')[01])
	Local cProd  := Space(TamSX3('C7_PRODUTO')[01])
	Local cFornece  := Space(TamSX3('C7_FORNECE')[01])
	Local  cLoja  := Space(TamSX3('C7_LOJA')[01])
	Local bContW:= 0
	Local aButtons	:= {}
	Local lCentered	:= .T.
	Local nPosX		:= 0
	Local nPosY		:= 0
	Local oDlg			:= nil
	Local bOK			:= {|| .T.}
	Local cLoad		:= "EST_002.PRB"
	Local lCanSave	:= .T.
	Local lUserSave	:= .T.
	Local     aRet := {}
	Local aPergs   := {}
	Local cQuery2:=""
	lOCAL cQuery3:=""
	Local cDir:=""
	lOCAL nQuant:=0
	Local cNome:="FB101EST"
	Local cDirLoc:=""
	Local cC1_CC:=""
	Local cContAi := ""
	//Local nFilial:=""
	Private cNomeSup	:= "Aprovador"
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private cNome :=""
	Private cMail:=""
	
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()

	cNome  := UsrFullName(cCR_USER)
	cMail  := UsrRetMail(cCR_USER)
	SetRegua(nTotal1)
	//Assunto do E-mail
	cAssunto := "Aprovacao da pedido de compra.  No: " + cCR_NUM
	nAtual++
	IncRegua()
	cEMailApv   := AllTrim(UsrRetMail(cCR_USER))  // E-mail do Aprovador
	//Caminho e Arquivo HTML do Link de Formulario de Aprovacao
	cArqHtml := "\Workflow\SCCOM\WFSCEnvio.html"

	//Obtem o Usuario Logado
	cUsrCorrente := SubStr(cUsuario, 7, 15)
	nAtual++
	IncRegua()
	//Destinatario Separado por Ponto e Virgulha(;)
	cDestinatario := cEMailApv + "fabiano.watte@utcleaf.com.br"

	//Inicia o Processo de WorkFlow de Aprovacao de SC
	oProcess := TWFProcess():New( "SCCOM", cAssunto )

	nAtual++
	IncRegua()
	//Cria uma Nova Tarefa Informando o HTML do Link de Envio
	oProcess:NewTask( "Aprovacao do pedido de compra", cArqHtml )

	nAtual++
	IncRegua()


	//Informa o Codigo e Descricao do Status do Processo Correspondente ao Inicio do Start de WorkFlow
	cCodigoStatus 	:= "100100"
	cDescricao 	:= "Inicio do Processo de Aprovacao pedido de compra"
	nAtual++
	IncRegua()
	//Ratreabilidade com o Codigo do Status, Descricao e Usuario Logado
	oProcess:Track( cCodigoStatus, cDescricao, cUsrCorrente)
	nAtual++
	IncRegua()
	//Função de Retorno da Aprovacao do WorkFlow de SC
	oProcess:bReturn  := "U_WF_SCRetorno"
	oProcess:cSubject := cAssunto


	//Usuario Responsavel pelo Processo do WorkFlow de Aprovacao de SC
	//oProcess:UserSiga := WFCodUser( cCR_USER )  // leef-machado -11/01/22
	oProcess:UserSiga := cCR_USER     // leef-machado -11/01/22

	//Cria Objeto HTML do Processo de WorkFlow de Aprovacao de SC
	oHtml := oProcess:oHTML

	//Informa o Codigo e Descricao do Status do Processo Correspondente ao Inicio do Start de WorkFlow
	cCodigoStatus 	:= "100200"
	cDescricao 	:= "Gerando Processo de Aprovacao da SC"

	//Ratreabilidade com o Codigo do Status, Descricao e Usuario Logado
	oProcess:Track(cCodigoStatus, cDescricao, cUsrCorrente )
	Begin Sequence
		If Select("cAliasTmp") > 0
			cAliasTmp->(DbCloseArea())

		EndIf

		cNumPed := cCR_NUM
		cQuery := "SELECT  * FROM SC7010 WHERE  C7_CONTRA='' AND C7_FILIAL='"+ xFilial("SC7")+ "' AND C7_NUM='" + cCR_NUM + "'"
		TcQuery cQuery New Alias "cAliasTmp"
		dbSelectArea("cAliasTmp")
		cNumPed     := SC7->C7_NUM               // Numero do Pedido
		cAprovWF    := AllTrim(UsrRetName(cCR_USER))  // Nome do Aprovador
		cAprov      := AllTrim(UsrFullName(cCR_USER))  // Nome do Aprovador
		If GetMV("MV_BASEINT") == "P"
			cEMailApv   := AllTrim(UsrRetMail(cCR_USER))  // E-mail do Aprovador
		ELSE
			cEMailApv   := AllTrim('joel.pereira@utcleaf.com.br')  // E-mail do Aprovador
		ENDIF

		cCodAprov   := cCR_USER           // Codigo do usuario Aprovador
		cCondPgto   := GetAdvFval("SE4","E4_DESCRI",xFilial("SE4")+cAliasTmp->C7_COND,1)
		cContato    := cAliasTmp->C7_CONTATO
		cCotacao    := cAliasTmp->C7_NUMCOT
		coFilial   :=  cAliasTmp->C7_FILIAL
		nFilial:=coFilial  +" - " + FWFilName ('01',coFilial)
		cObjetivo   := "Aprovacão do pedido de compras "+cAliasTmp->C7_NUM+' '+"CMENSPROG"    //"Aprobacn Contrato - Numero: "

		_cLogInt +="Numero do Pedido: " + cNumPed+  _cCRLF
		_cLogInt +="Nome do Aprovador: " + cAprov +  _cCRLF
		_cLogInt +="E-mail do Aprovador: " + cEMailApv + ';'+  _cCRLF
		_cLogInt +="E-mail do Aprovador: " + cEMailApv +';'+  _cCRLF



		//Verificar se o comprador esta cadastrado em compradores e se tem e-mail para enviar
		SY1->(DbSetOrder(3))  //filial+user
		If SY1->(DbSeek(Xfilial('SY1')+cAliasTmp->C7_USER)) .and. !Empty(SY1->Y1_EMAIL)
			cEmailUsu   := AllTrim((SY1->Y1_EMAIL))
		Else
			cEmailUsu   := UsrRetMail(cAliasTmp->C7_USER)  // E-mail do usuario da Solicitacao de Compra, utilizado na funcao de retorno
		Endif

		WF7->(DbSetOrder(1)) //WF7_FILIAL + WF7_PASTA
		If !WF7->(DbSeek(xFilial("WF7")+cCxEmail ) )

			//Aadd(aMensIncon,"KSKWFE03 - Conta de e-mail" +cCxEmail+"nao cadastrado. Pedido de Compra "+SC7->C7_NUM)
			Conout("KSKWFE03 - Conta de e-mail" +cCxEmail+"nao cadastrado. Pedido de Compra "+cAliasTmp->C7_NUM)  //"WFSolic - Conta de e-mail ["###"]nao cadastrado."
			Break
		EndIf
		cNomeFor := cAliasTmp->C7_FORNECE + cAliasTmp->C7_LOJA + " - " + GetAdvFval("SA2","A2_NREDUZ",xFilial("SA2")+cAliasTmp->C7_FORNECE+cAliasTmp->C7_LOJA,1)


		oHtml:ValByName( 'C1_NUM'           , cAliasTmp->C7_NUM )
		oHtml:ValByName( "Dt_Emissao" , cAliasTmp->C7_EMISSAO)
		oHtml:ValByName( "Dt_Entrega" , cAliasTmp->C7_DATPRF)
		oHtml:ValByName( "Aprovacao" , cNome)
		oHtml:ValByName( "Solicitante" ,cAliasTmp->C7_SOLICIT)
		oHtml:ValByName( "CC" , cAliasTmp->C7_CC)
		oHtml:ValByName( "Projeto" , cNome)
		oHtml:ValByName( "Objetivo" , cObjetivo)

		cContAi := alltrim(GetMv("UTC_AICMP"))
		
		//ALERT( "Param "+cContAi )
		
		//Ja esta posicionado no pedido
		While !Eof()
			nAtual++
			IncRegua()

			If Posicione("SB1",1,xFilial("SB1")+cAliasTmp->C7_PRODUTO,"B1_PRODCON")=='1' .AND. nTp=0
				_cLogInt +="O produto " + cAliasTmp-> C7_PRODUTO + " necessita de numero de contrato para informar clique em OK" + _cCRLF
				If  MessageBox("O produto " + cAliasTmp-> C7_PRODUTO + " necessita de numero de contrato, deseja informar? ","",MB_YESNO)==6
					_cLogInt +="CLICOU EM SIM"+ _cCRLF
					//C7_FILIAL+C7_PRODUTO+C7_FORNECE+C7_LOJA+C7_NUM
					cFilDe:=cAliasTmp->C7_FILIAL
					cProd:=cAliasTmp->C7_PRODUTO
					cFornece=cAliasTmp->C7_FORNECE
					cLoja=cAliasTmp->C7_LOJA
					aAdd(aPergs, {1, "Filial:",  cFilDe,      "", ".T.", "", ".T.", 80,  .T.}) //MV_PAR01
					aAdd(aPergs, {1, "Numero:",  cNum,        "", ".T.", "", ".T.", 80,  .T.}) //MV_PAR02
					aAdd(aPergs, {1, "Produto:",  cProd,       "", ".T.", "", ".T.", 80,  .T.}) //MV_PAR03
					aAdd(aPergs, {1, "Fornecedor:" , cFornece, "", ".T.", "", ".T.", 80,  .T.}) //MV_PAR04
					aAdd(aPergs, {1, "Loja:"        ,  cLoja,  "", ".T.", "", ".T.", 80,  .T.})//MV_PAR05
					While bContW = 0
						If ParamBox(aPergs ,"Parametros ",aRet,bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
							cFilDe  :=  PADR( MV_PAR01, TAMSX3("C7_FILIAL")[1] )
							cNum   := PADR( MV_PAR02, TAMSX3("C7_NUM")[1] )
							cProd  := PADR( MV_PAR03, TAMSX3("C7_PRODUTO")[1] )
							cFornece  := PADR( MV_PAR04, TAMSX3("C7_FORNECE")[1] )
							cLoja  := PADR( MV_PAR05, TAMSX3("C7_LOJA")[1] )

							_cLogInt +="Filial"+ cFilDe +  _cCRLF
							_cLogInt +="Numero"+ cNum + _cCRLF
							_cLogInt +="Produto"+ cProd + _cCRLF
							_cLogInt +="Fornecedor"+ cFornece +  _cCRLF
							_cLogInt +="Loja"+ cLoja + _cCRLF
							areaSc7 := Getarea()
							DbSelectArea("SC7")
							DbSetOrder(2)
							_cLogInt +="Validando se o Contratro existe na tabela SC7 chave " + cFilDe+cProd+cFornece+cLoja+cNum
							nQuant:=fValida(cFilDe,cNum,cProd)
							If nQuant > 0
								_cLogInt +="Contratro encontrado"
								If nQuant<=0 .OR. (nQuant- cAliasTmp->C7_QUANT)<=0
									_cLogInt +="Contratro sem saldo,Saldo atual de "  + cValToChar(nQuant)  + _cCRLF
									Alert("Saldo disponivel do contrato. Saldo atual de "  + cValToChar(nQuant))
								EndIf
								_cLogInt +="Encontrou o contrato"+ _cCRLF"
								bContW := 1
							Else
								_cLogInt +="Contratro não encontrado"
								If  MessageBox("Este contratro não atende os requisitos verifique os dados informados.","",MB_OK)==1
									bContW := 0
								EndIf
							EndIf
							Restarea(areaSc7)

							If bContW=1

								areaSc7 := Getarea()
								DbSelectArea("SC7")
								DbSetOrder(2)

								If DbSeek(cFilDe+cProd+cFornece+cLoja+cCR_NUM) .AND. bContW = 1
									RecLock("SC7", .F.)
									SC7->C7_CONTATO := cNum
									SC7->C7_CONTRA := cNum
									SC7->C7_CONAPRO:="L"
									MsUnLock() //Confirma e finaliza a operação
									areaSc8 := Getarea()
									DbSelectArea("SC8")
									DbSetOrder(3)
									If DbSeek( SC7->C7_FILIAL +SC7->C7_NUMCOT+SC7->C7_PRODUTO+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM+SC7->C7_ITEM+SC7->C7_ITEMGRD)
										RecLock("SC8", .F.)
										SC8->C8_CONTATO := cNum
										SC8-> C8_NUMCON:= cNum
										MsUnLock() //Confirma e finaliza a operação
									EndIf
									Restarea(areaSc8)
								Else

								EndIf
								SldSC7(SC7->C7_FILIAL,cNum,SC7->C7_PRODUTO)
								Restarea(areaSc7)

								Return .T.

							Endif

						Else
							If  MessageBox("Confima que quer sair da tela sem informar o pedido de compras de contrato?" ,"",MB_YESNO)==6
								bContW := 2
								//_cLogInt +="O produto " + cAliasTmp-> C7_PRODUTO + " clicou em Sim + _cCRLF
							Else
								bContW := 0
								//_cLogInt +="O produto " + cAliasTmp-> C7_PRODUTO + " clicou em não + _cCRLF
							EndIf


						EndIf
						nAtual++
						IncRegua()
					EndDo
				Else
					_cLogInt +="O produto " + cAliasTmp-> C7_PRODUTO + " clicou em não + _cCRLF
				EndIf
			Else
				bContW := 2
				_cLogInt +="O produto " + cAliasTmp-> C7_PRODUTO + " clicou em não + _cCRLF
			EndIf
			nAtual++
			IncRegua()


			//If Posicione("SB1",1,xFilial("SB1")+cAliasTmp->C7_PRODUTO,"B1_TIPO")=='AI'.AND. (nTp==4 .OR. nTp==9)
			
			//ALERT( "CONTA " + cAliasTmp->C7_CONTA )
			//ALERT( "NTP " + cValToChar(nTp) )
			
			
			//ALERT( "CC " + cAliasTmp->C7_CC )

			If  alltrim(cAliasTmp->C7_CONTA) $ cContAi .AND. (nTp==4 .OR. nTp==9) .AND. alltrim(cAliasTmp->C7_CC) != "1810505"

				AADD( aProd, {cAliasTmp->C7_PRODUTO,cAliasTmp->C7_ITEM,'000047','000004',cCR_GRUPO,cGrpIT,cCR_TIPO,cCR_NUM,cAliasTmp->C7_TOTAL,nTp} )
				AADD( aProd, {cAliasTmp->C7_PRODUTO,cAliasTmp->C7_ITEM,'000115','000006',cCR_GRUPO,cGrpIT,cCR_TIPO,cCR_NUM,cAliasTmp->C7_TOTAL,nTp} )


				nAtual++
				IncRegua()
			EndIf

			nSubTot := cAliasTmp->C7_TOTAL - cAliasTmp->C7_VLDESC
			aAdd( (oHtml:ValByName( 'TB.Item') )  , cAliasTmp->C7_ITEM  )       //1-Item
			aAdd( (oHtml:ValByName( 'TB.Produto') )  , cAliasTmp->C7_PRODUTO )     //2-Produto
			aAdd( (oHtml:ValByName( 'TB.Descricao') )  , cAliasTmp->C7_DESCRI )      //3-Descricao do produto
			aAdd( (oHtml:ValByName( 'TB.Unid') )  , cAliasTmp->C7_UM  )         //4-Unidade
			aAdd( (oHtml:ValByName( 'TB.Qtd') )  , Transform( cAliasTmp->C7_QUANT, " 99999,999.99" ) )  //5-Quantidade
			aAdd( (oHtml:ValByName( 'TB.preco') )  , Transform( cAliasTmp->C7_PRECO, " 99999,999.99" ) )  //6-Preco
			aAdd( (oHtml:ValByName( 'TB.Total1') )  , Transform( cAliasTmp->C7_TOTAL, " 99999,999.99" ) )  //7-Total
			aAdd( (oHtml:ValByName( 'TB.Desconto') )  , Transform( cAliasTmp->C7_VLDESC, " 99999,999.99" ) )  //6-Preco
			aAdd( (oHtml:ValByName( 'TB.Total') )  , Transform( nSubTot, " 99999,999.99" ) )  //7-Total
			aAdd( (oHtml:ValByName( 'TB.dt_ent') ) , cAliasTmp->C7_DATPRF  ) //8-Data Entrega
			nTotal += nSubTot

			//Criar a Cor das Linhas em Zebrado atraves da verificacao se a Linha é Par ou Impar
			If (Val(cAliasTmp->C7_ITEM)%2) = 0
				AADD(oHTML:ValByName('TB.Fundo'),"#FFFFFF")
			Else
				AADD(oHTML:ValByName('TB.Fundo'),"#f3f3f3")

			EndIf
			cAliasTmp->(DbSkip())
		Enddo
		If !Len(aProd) == 0

			f_SCR(aProd)
		EndIf
		If Select("cAliasTmp") > 0
			cAliasTmp->(DbCloseArea())
			//Alert("415145121")
		EndIf

		oHtml:ValByName( 'NTOTAL'     , Transform( nTotal, " 99,999,999.99" )  )
		//  aDados := U_DadosCot( cCotacao,SC7->C7_FORNECE )

	End Begin
	//mostrar aprovadorespreco


	If !cCR_SCHED

		//Salva o Processo de WorkFlow na Pasta SSCOM002
		oProcess:cTo := "SSCOM002"

		//Cria o Processo de WorkFlow para Aprovacao de SC
		cMailID := oProcess:Start()

		//Associa o Arquivo HTML do Link
		cHtmlModelo := "\Workflow\SCCOM\WFSCLink.html"

		//Cria uma Nova Tarefa par ao Processo de Aprovacao de WorkFlow de SC
		oProcess:NewTask(cAssunto, cHtmlModelo)

		//E-mail do Aprovador do Processo de Aprovacao de WorkFlow de SC


		oProcess:cTo :=  cEMailApv

		//Substitui as Macros do Arquivo HTML do Link
		//Alert(cNome)
		oProcess:oHTML:ValByName("usuario"  , cCR_USER)
		oProcess:oHTML:ValByName("referente", cCR_NUM)
		oProcess:oHTML:ValByName("filial", nFilial)
		oProcess:oHTML:ValByName("usr"  , cNome)
		If GetMV("MV_BASEINT") == "P"
			oProcess:oHTML:ValByName("proc_link", "http://server3:8080/messenger/emp01/sscom002/" + cMailID + ".htm")
		Else
			oProcess:oHTML:ValByName("proc_link", "http://server3:8081/messenger/emp01/sscom002/" + cMailID + ".htm")
		EndIf
		nAtual++
		IncRegua()

		//Informa o Codigo e Descricao do Status do Processo Correspondente ao Inicio do Start de WorkFlow
		cCodigoStatus 	:= "100300"
		cDescricao 	:= "Enviando Processo de Aprovação da pedido de compra"

		//Ratreabilidade com o Codigo do Status, Descricao e Usuario Logado
		oProcess:Track( cCodigoStatus, cDescricao, cUsrCorrente )

		//Inicia o Processo de Envio de E-mail do WorkFlow de Aprovacao de SC
		// CR_FILIAL+CR_TIPO+CR_NUM+CR_USER

		oProcess:Start()

	EndIf



	RestArea(aArea)

	If _cLogInt<>""
		_cLogInt += _cLogInt + _cCRLF //+ oLastError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""
	EndIf
Return nRet
User Function zOpen()
	//Cria o MsApp
	MsApp():New('SIGACOM')
	oApp:CreateEnv()
	oApp:cStartProg    := 'MATA094'

	//Seta Atributos
	__lInternet := .T.

	//Inicia a Janela
	oApp:Activate()

Return Nil


Static  Function f_SCR(aProd)
	Local nX:=0
	Local nY:=0
	Local nZ:=0
	Local CR_TOTAL
	Local nCR_TOTAL:=0
	Local cCR_APROV:=""
	Local cCR_STATUS:=""
	LOCAL aAreaSCR := GETAREA()

	/* AADD( aProd, {
	cAliasTmp->C7_PRODUTO, 1
	cAliasTmp->C7_ITEM, 2
	'000047', 3
	'000004', 4
	cCR_GRUPO, 5
	cGrpIT, 6
	cCR_TIPO, 7
	cCR_NUM, 8
	cAliasTmp->C7_TOTAL}  9 )*/
	For nZ=1 to len(aProd)
		dbSelectArea("SCR")
		SCR->(DBSetOrder(2)) //CR_FILIAL+CR_TIPO+CR_NUM+CR_USER
		If 	!SCR->(dbSeek(XFILIAL("SCR") + aProd[nZ,7]+aProd[nZ,8]+aProd[nZ,3]))
			If aProd[nZ,10]==9
				cCR_STATUS:="02"
			Else
				cCR_STATUS:="01"
			EndIf


			RecLock("SCR", .T.)
			SCR->CR_FILIAL:=XFILIAL("SCR")
			SCR->CR_NUM:=aProd[nZ,8]
			SCR->CR_TIPO:=aProd[nZ,7]
			SCR->CR_USER:=aProd[nZ,3]
			SCR->CR_APROV:=	 aProd[nZ,4]
			SCR->CR_GRUPO:= aProd[nZ,5]
			SCR->CR_NIVEL:= Posicione("SAL",3,xFilial("SAL")+aProd[nZ,5]+aProd[nZ,4],"AL_NIVEL")  //AL_FILIAL+AL_COD+AL_APROV '3'
			SCR->CR_STATUS:=cCR_STATUS
			SCR->CR_TOTAL:=aProd[nZ,9]
			SCR->CR_EMISSAO:=DDATABASE
			SCR->CR_ITGRP:=aProd[nZ,6]
			MsUnLock() // Confirma e finaliza a operação
		EndIf
		dbSelectArea("DBM")
		DBM->(DBSetOrder(1))
		//DBM_FILIAL+DBM_TIPO+DBM_NUM+DBM_GRUPO+DBM_ITGRP+DBM_USER+DBM_USEROR
		If 	!DBM->(dbSeek(XFILIAL("DBM") + aProd[nZ,7] + aProd[nZ,8] + aProd[nZ,5] + aProd[nZ,6]+ aProd[nZ,3]+ '      '))
			RecLock("DBM", .T.)
			DBM->DBM_FILIAL:=XFILIAL("DBM")
			DBM->DBM_TIPO:=aProd[nZ,7]
			DBM->DBM_NUM:=aProd[nZ,8]
			DBM->DBM_ITEM:=aProd[nZ,2]
			DBM->DBM_GRUPO:=aProd[nZ,5]
			DBM->DBM_ITGRP:=aProd[nZ,6]
			DBM->DBM_USER:=aProd[nZ,3]
			DBM->DBM_APROV:='1'
			DBM->DBM_USAPRO:=aProd[nZ,4]
			DBM->DBM_VALOR:=aProd[nZ,9]
			MsUnLock() // Confirma e finaliza a operação
			RecLock("SCR", .F.)
			SCR->CR_TOTAL:= SCR->CR_TOTAL + aProd[nZ,9]
			MsUnLock() // Confirma e finaliza a operação
		EndIf

	Next nZ


	RESTAREA(aAreaSCR)
Return Nil



User Function MT160WF()

	Local cPedido := SC7->C7_NUM
	Local cFilialPC:= SC7->C7_FILIAL
	LOCAL cTipo:="IP"
	Local lCont:= .F.
	LOCAL aAreaSCR := GETAREA()
	dbSelectArea("SCR")
	SCR->(DBSetOrder(2))
	If !SCR->(DbSeek(cFilialPC+cTipo+cPedido))
		Conout('não localizou SCR '+cFilialPC+cTipo+cPedido)
	Else
		While !SCR->(Eof()) .and. AllTrim(SCR->CR_NUM) == AllTrim(cPedido)
			If SCR->CR_STATUS!="03"
				lCont:= .F.
				Exit
			Else
				lCont:= .T.
			EndIf
			SCR->(DbSkip())
		EndDo

		If SC7->(DbSeek(xFilial("SC7")+cPedido,.F.))
			While !SC7->(Eof()) .and. SC7->C7_NUM == cPedido

				If lCont
				    // 2021 03 01 - JOEL - Comentado 
					// Não estava liberando pedidos
					//If !Empty(SC7->C7_CONTRA)
						RecLock("SC7",.F.)
						SC7->C7_CONAPRO := "L"
						MsUnLock()
						SC7->(DbSkip())
					//EndIf

				Else
					RecLock("SC7",.F.)
					SC7->C7_CONAPRO := "B"
					MsUnLock()

				EndIf
					SC7->(DbSkip())
			Enddo

		EndIf
	Endif
	RESTAREA(aAreaSCR)
Return

Static Function SldSC7(cC7_FILIAL,cC7_NUM,cC7_PRODUTO)

	Local nSaldo:= 0
	Local cQuery:=""
	Local aArea    := GetArea()
	Default nValor   := 0
	cQuery +=  "SELECT COALESCE("                       + Chr(13) + Chr(10)
	cQuery += "("                                       + Chr(13) + Chr(10)
	cQuery += "    SELECT SUM(CONTRATO.C7_QUANT) "       + Chr(13) + Chr(10)
	cQuery += "    FROM SC7010 AS CONTRATO "             + Chr(13) + Chr(10)
	cQuery += "    WHERE CONTRATO.C7_CONTRA = SC7.C7_NUM "+ Chr(13) + Chr(10)
	cQuery += "          AND CONTRATO.C7_FILIAL = SC7.C7_FILIAL " + Chr(13) + Chr(10)
	cQuery += "          AND CONTRATO.C7_PRODUTO = SC7.C7_PRODUTO " + Chr(13) + Chr(10)
	cQuery += "), 0) - SC7.C7_QTDSOL AS SALDO "                           + Chr(13) + Chr(10)
	cQuery += "FROM SC7010 AS SC7 "                                + Chr(13) + Chr(10)
	cQuery += "WHERE SC7.C7_FILIAL = '"+ cC7_FILIAL + "'"         + Chr(13) + Chr(10)
	cQuery += "      AND SC7.C7_NUM = '"+ cC7_NUM +"'"           + Chr(13) + Chr(10)
	cQuery += "      AND SC7.C7_PRODUTO = '"+ cC7_PRODUTO +"';"           + Chr(13) + Chr(10)
	cQuery := ChangeQuery(cQuery)
	TcQuery cQuery New Alias "QRY"

	While !QRY->( EOF() )
		nSaldo:=QRY->SALDO
		QRY->( dbSkip() )
	EndDo
	QRY->(DbCloseArea())
	RestArea(aArea)
	arSC7 := GETAREA()
	SC7->(DbGotop())
	SC7->(dbSetOrder(1))
	SC7->(DbSeek( cC7_FILIAL+Substr( cC7_NUM,1,len(SC7->C7_NUM) ) ))
	While !SC7->(EOF()) .and. SC7->C7_FILIAL+SC7->C7_NUM == SCR->CR_FILIAL+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM))
		RecLock("SC7",.F.)
		SC7->C7_QUANT :=nSaldo
		SC7->C7_TOTAL := nSaldo* SC7->C7_PRECO
		SC7->(MsUnLock())
		SC7->(DbSkip())
	Enddo
	RESTAREA(arSC7)

Return

Static Function fValida(cC7_FILIAL,cC7_NUM,cC7_PRODUTO)
	Local nSaldo:= 0
	Local cQuery:=""
	cQuery +=  "SELECT COALESCE(Sum(C7_QUANT),0)AS QUANT"
	cQuery += " FROM SC7010"
	cQuery += " WHERE C7_FILIAL = '"+ cC7_FILIAL +"'"
	cQuery += "      AND C7_NUM = '"+ cC7_NUM + "'"
	cQuery += "      AND C7_PRODUTO = '"+ cC7_PRODUTO + "';"
	cQuery := ChangeQuery(cQuery)

	TcQuery cQuery New Alias "QRY"

	While !QRY->( EOF() )
		nSaldo:=QRY->QUANT
		QRY->( dbSkip() )
	EndDo
	QRY->(DbCloseArea())
Return nSaldo







