#INCLUDE 'TOTVS.CH'
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#include "TOPCONN.ch"
#INCLUDE "FILEIO.CH"

WSSERVICE UNIWS_COBRANCA DESCRIPTION "Serviços utilizados no Portal Protheus UNIWS "

	// Retorno
	WSDATA wsStat AS String                                           
	
	// Entrada Todos OS WS utilizam essas Informacoes de Validacao
	WSDATA WSFILIAL AS String // Filial
	WSDATA WSLOGIN AS String // Login
	WSDATA WSSENHA AS String // Senha
	WSDATA WSNUMPED AS String 
	WSDATA WSUSUARIO AS String 
	WSDATA WSAUTFIN AS String //Autorização Financeiro N = Não faturar 
	
	WSMETHOD LIB_PED DESCRIPTION "Realiza a liberação financeira do pedido"
	WSMETHOD LIB_PED_REGRA DESCRIPTION "Realiza a liberação de regra do pedido"
	
ENDWSSERVICE

WSMETHOD LIB_PED WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO, WSAUTFIN WSSEND wsStat WSSERVICE UNIWS_COBRANCA
	
	Local lRetorno := .T.
	Local nQtd := 0
	Local nQtdLib := 0
	Local nTotLiberado := 0
	Local wsFilial := ::wsFilial
	Local WsNumPed := ::WsNumPed
	Local wsUsuario := ::wsUsuario
	Local wsAutFin := ::wsAutFin
	Local cMensFin := ""
	Local NREC := 0
	Local nSaldo := 0
	
	Local cQry  := ""
	Local cBlqCred  := "  "
    Local cBlqEst   := "  "
    Local aLocal    := {}
	Local lPrivado := .T.
	//conout('###################################################################################')
	//conout('Liberacao Crédito Inicio')
	//conout('###################################################################################')
	lUserPass := validUser(::wsLogin, ::wsSenha)
	
	If !lUserPass
		//conout('Usuário ou senha Invalidos')
		lRetorno := .F.
		SetSoapFault( "LIB_PED", "Usuario ou senha invalida!" )
	Else
		//conout('Usuario validado')

		cFilAtual := cFilAnt
		cFilAnt := ::wsFilial
		Dbselectarea("SC5")
		Dbsetorder(1)

		If Dbseek( wsFilial + WsNumPed, .f. )
			//conout('PEDIDO: '+SC5->C5_NUM)

			//Busca Cliente
			DbSelectArea("SA1")
			DBSetOrder(1)
			SA1->(DBSeek(xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI))
			If SA1->(Found())
				lPrivado := IIF(AllTrim(SA1->A1_SATIV1) == '000001', .F., .T.)
			Else
				lPrivado := .F.
			EndIf

			Dbselectarea("SC6")
			Dbsetorder(1)
			Dbseek( wsFilial + WsNumPed, .f.)

			While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
				//conout('ITEM : '+SC6->C6_ITEM+' - '+SC6->C6_PRODUTO)
				NREC := SC6->(Recno())
				nQtdLib := SC6->C6_QTDVEN
				nQtd := SC6->C6_QTDVEN
				nTotLiberado += SC6->C6_QTDVEN

				dbSelectArea("SC9")
				SC9->(DbSetOrder(1))
				SC9->(MsSeek(SC6->C6_FILIAL + SC6->C6_NUM + SC6->C6_ITEM)) //FILIAL+NUMERO+ITEM

				While  (!SC9->(Eof())) .AND. SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM == xFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM .AND. Empty(SC9->C9_NFISCAL)
					//conout('a460Estorna')
					SC9->(a460Estorna(.T.))
					SC9->(DbSkip())
                EndDo
				SC9->(DbCloseArea())
			    SC6->(dBSkip())
			EndDo
			Dbselectarea("SC6")
			Dbsetorder(1)
			Dbseek( wsFilial + WsNumPed, .f.)
			While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
				begin Transaction
					RecLock("SC6",.F.)
					If lPrivado
                  //conout('Item Privado').
                  // INCOMPATIVEL COM 33 - StaticCall(FATXFUN, MaGravaSC9, SC6->C6_QTDVEN, cBlqCred, cBlqEst, aLocal)
                  MyMaGrvSC9(SC6->C6_QTDVEN, cBlqCred, cBlqEst, aLocal)
               Else
                  //conout('Item Publico')
                  MaLibDoFat(SC6->(RecNo()), SC6->C6_QTDVEN,.T.     ,.T.     ,.F.    ,.T.      )
                  //MaLibDoFat(nRegSC6       , nQtdaLib      ,lCredito,lEstoque,lAvCred,lAvEst,lLibPar,lTrfLocal,aEmpenho,bBlock,aEmpPronto,lTrocaLot,lGeraDCF,nVlrCred,nQtdalib2)
               EndIf
					SC6->C6_QTDLIB := 0
					MsUnLock()
				end transaction
                SC6->(DbSkip())
            EndDo
			//Mensagem Financeiro
			If wsAutFin == "F"
				cMensFin := "FATURAR E AGUARDAR OK FINANCEIRO"
			ElseIf wsAutFin == "N"
				cMensFin := "AGUARDAR OK FINANCEIRO PARA FATURAR"
			Else
				wsAutFin := ""
			EndIf

			RecLock("SC5", .F.)
			SC5->C5_LIBEROK := "S"
			SC5->C5_BLQ := ""
			SC5->C5_MAVISO := Trim(C5_MAVISO) + Space(3) + cMensFin
			If !Empty(wsAutFin)
				SC5->C5_LIBFIN := .T.
			EndIf
			SC5->(MsUnLock())
			
			RecLock("ZA4", .T.)
			ZA4->ZA4_FILIAL := xFilial('ZA4')
			ZA4->ZA4_PEDIDO := SC5->C5_NUM
			ZA4->ZA4_ITPED  := SC6->C6_ITEM
			ZA4->ZA4_PRODUT := SC6->C6_PRODUTO
			ZA4->ZA4_CONTRA := SC5->C5_CONTRA
			ZA4->ZA4_MEDICA := SC5->C5_MDCONTRA
			ZA4->ZA4_ROMANE := ""
			ZA4->ZA4_NOTA 	:= ''
			ZA4->ZA4_SERIE  := ''
			ZA4->ZA4_QUANTI := nTotLiberado
			ZA4->ZA4_ETAPA  := "Liberacao Credito Cobranca"
			ZA4->ZA4_USUARI := wsUsuario
			ZA4->ZA4_DATA 	:= date()
			ZA4->ZA4_HORA 	:= time()
			ZA4->ZA4_AUTFIN	:= wsAutFin
			ZA4->ZA4_MENFIN := cMensFin
			ZA4->ZA4_AMBIEN:= 'WEBSERVICE'
			ZA4->(MSUNLOCK())
			
			SC6->(DbCloseArea())
		Else
			//conout('Pedido não encontrado')
			lRetorno := .F.
			SetSoapFault( "LIB_PED", "Pedido " + WsNumPed +  " não encontrado!" )
		EndIf
		
		SC5->(DbCloseArea())
	
		cFilAnt := cFilAtual
	
		::wsStat = 'true'
	
	EndIf
	//conout('###################################################################################')
	//conout('Liberacao Crédito Fim')
	//conout('###################################################################################')
Return lRetorno	

WSMETHOD LIB_PED_REGRA WSRECEIVE WSFILIAL, WSLOGIN, WSSENHA, WSNUMPED, WSUSUARIO WSSEND wsStat WSSERVICE UNIWS_COBRANCA
	
	Local lRetorno := .T.
	Local wsFilial := ::wsFilial
	Local WsNumPed := ::WsNumPed
	Local wsUsuario := ::wsUsuario
	Local cBlqCred  := "  "
    Local cBlqEst   := "  "
    Local aLocal    := {}
	Local nTotLiberado := 0
	
	lUserPass := validUser(::wsLogin, ::wsSenha)
	//conout('INICIO LIBERACAO DE REGRA1')
	
	If !lUserPass
		lRetorno := .F.
		SetSoapFault( "LIB_PED_REGRA", "Usuario ou senha invalida!" )
	Else
		//Procura Pedido
		DBSelectArea("SC5")
		DBSetOrder(1)
		If Dbseek( wsFilial + WsNumPed, .F.)
			//conout('Encontrou Pedido' + WsNumPed)
			
			//Limpa liberações anteriores
			Dbselectarea("SC6")
			Dbsetorder(1)
			Dbseek( wsFilial + WsNumPed, .f.)
			//conout('50')
			While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
				//conout('ITEM : '+SC6->C6_ITEM+' - '+SC6->C6_PRODUTO)
				NREC := SC6->(Recno())
				nQtdLib := SC6->C6_QTDVEN
				nQtd := SC6->C6_QTDVEN
				nTotLiberado += SC6->C6_QTDVEN

				dbSelectArea("SC9")
				SC9->(DbSetOrder(1))
				SC9->(MsSeek(SC6->C6_FILIAL + SC6->C6_NUM + SC6->C6_ITEM)) //FILIAL+NUMERO+ITEM
				While  (!SC9->(Eof())) .AND. SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM == xFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM
                    SC9->(a460Estorna(.T.))
                    SC9->(DbSkip())
                EndDo
				SC9->(DbCloseArea())
			    SC6->(dBSkip())
			EndDo

			//Busca Itens
			Dbselectarea("SC6")
			Dbsetorder(1)
			Dbseek( wsFilial + WsNumPed, .f.)

			//Inicia Processo
			RecLock("SC5",.F.)
			SC5->C5_BLQ := ""
			SC5->C5_LIBEROK := "S"

			While SC6->(!EOF()) .And. SC6->C6_NUM == WsNumPed
				//conout('ITEM : '+SC6->C6_ITEM+' - '+SC6->C6_PRODUTO)
				//Libera item para faturamento
				Begin Transaction
					RecLock("SC6", .F.)
					SC6->C6_BLOQUEI := ""
					//nQtdLib := MaLibDoFat(SC6->(RecNo)),nQtdLib,@lCredito,@lEstoque,lAvCred,lAvEst,lLiber,lTrans)
                    //INCOMPATIVEL COM 33 - StaticCall(FATXFUN, MaLibDoFat, SC6->(RecNo()), SC6->C6_QTDVEN,.T.,.T.,.T.,.T.,.F.,.F.)
                    MsUnLock()
			RecLock("ZA4", .T.)
			ZA4->ZA4_FILIAL := xFilial('ZA4')
			ZA4->ZA4_PEDIDO := SC5->C5_NUM
			ZA4->ZA4_ITPED  := SC6->C6_ITEM
			ZA4->ZA4_PRODUT := SC6->C6_PRODUTO
			ZA4->ZA4_CONTRA := SC5->C5_CONTRA
			ZA4->ZA4_MEDICA := SC5->C5_MDCONTRA
			ZA4->ZA4_ROMANE := ""
			ZA4->ZA4_NOTA 	:= ''
			ZA4->ZA4_SERIE  := ''
					ZA4->ZA4_QUANTI := SC6->C6_QTDVEN
			ZA4->ZA4_ETAPA  := "Liberacao Regra de Negócio"
			ZA4->ZA4_USUARI := wsUsuario
			ZA4->ZA4_DATA 	:= DATE()
			ZA4->ZA4_HORA 	:= TIME()
			ZA4->ZA4_AMBIEN:= 'WEBSERVICE'
			ZA4->(MSUNLOCK())
				End Transaction


				SC6->(dBSkip())
			EndDo
			SC5->(MsUnLock())


			SC6->(DbCloseArea())
			::wsStat = 'true'
		Else
			lRetorno := .F.
			SetSoapFault( "LIB_PED", "Pedido " + WsNumPed +  " não encontrado!" )
		EndIf
		SC5->(DbCloseArea())
		::wsStat = 'true'
	EndIf
Return lRetorno	

Static Function validUser(cLogin, cSenha)
	Local lRet := .F.
	If !Empty(cLogin) .And. Trim(cLogin) == GetNewPar("ES_USERWS","UNIWS")
		If !Empty(cSenha) .And. Trim(cSenha) == GetNewPar("ES_PASSWS","UNIWS")
			lRet := .t.
		EndIf
	EndIf		
	
Return lRet

Static Function logfile(cTexto) 
	Local lTeste := .F.
	Local nHandle := -1

	If lTeste
		nHandle := FOpen("D:\TOTVS\ERP\Protheus12\Protheus_data\web\UNIWS_LOG", FO_READWRITE + FO_SHARED)
		if nHandle == -1
			nHandle := FCreate(cFile)
			If nHandle == -1
				//conout(400, 'Nao foi possivel criar o arquivo de log')	
			EndIf
		EndIf
		If nHandle != -1
			FSeek(nHandle, 0, FS_END)
			FWrite(nHandle, cValToChar(Date()) + ' ' + Time() + ' ==> ' + cTexto)
			Fwrite(nHandle, Chr(13) + Chr(10))
			FClose(nHandle)
		endIf
	EndIf

Return


/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Verifica se um pedido pode ser totalmente liberado ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno ³ExpL1: Pedido pode ser totalmente liberado ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Parametros³ExpC1: Numero do Pedido ³±±
	±±³ ³ExpL2: Liberacao Parcial ³±±
	±±³ ³ExpL3: Transfere Locais ³±±
	±±³ ³ExpL4: lLiberOk ³±±
	±±³ ³ExpA5: Registros a serem processados ( Default Todos ) ³±±
	±±³ ³Expb6: Code Block a ser avaliado na gravacao do SC9 ³±±
	±±³ ³ExpL7: Indica se ha estorno de liberacao ³±±
	±±³ ³ExpL8: Indica se ha avaliacao de credito ³±±
	±±³ ³ExpL9: Indica se ha avaliacao de estoque ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Observacao³Deve estar numa transacao ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ DATA ³ Programador ³Manutencao Efetuada ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ ³ ³ ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MaAvLibPed(cNumPed,lLiber,lTransf,lLiberOk,aRegistros,bBlock,lEstLib,lAvCred,lAvEst,nVlrCred)

	//Local aArea := GetArea()
	//Local aAreaSA1 := SA1->(GetArea())
	//Local aAreaSF4 := SF4->(GetArea())
	//Local aAreaSC5 := SC5->(GetArea())
	//Local aAreaSC6 := SC6->(GetArea())
	//Local aAreaSC9 := SC9->(GetArea())
	Local aEmpenho := {{},{}}
	Local lRetorno := .t.
	Local lBloqueio:= .t.
	Local lLibEst := .t.
	Local lLibCred := .t.
	Local lCredito := .t.
	Local lEstoque := .t.
	Local nX := 0
	Local nQtdLib := 0
	Local nCredito := nVlrCred
	lLiberOk := .T.
	DEFAULT nVlrCred := 0
	DEFAULT aRegistros := {}
	DEFAULT lAvCred := .T.
	DEFAULT lAvEst := .T.
	DEFAULT lEstLib := .t.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MEMORIA DE CALCULO DO ARRAY aEmpenho ³
	//³ ³
	//³[1] - SA1 ³
	//³[1][1] - Registro ³
	//³[1][2] - A1_SALPEDL ³
	//³[2] - SB2 ³
	//³[2][1] - Registro ³
	//³[2][2] - B2_RESERVA ³
	//³ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona Registros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//conout('	MaAvLibPed 182')
	dbSelectArea("SC5")
	dbSetOrder(1)
	MsSeek(xFilial("SC5")+cNumPed)
	lRetorno := RecLock("SC5")
	If !( SC5->C5_TIPO$"BD" )
		dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
		lRetorno := RecLock("SA1")
	Else
		dbSelectArea("SA2")
		dbSetOrder(1)
		MsSeek(xFilial("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
		lRetorno := RecLock("SA2")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o tipo de processamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aRegistros) > 0
		lLibEst := .T.
		lLibCred := .T.
		For nX := 1 To Len(aRegistros)
			SC6->(MsGoto(aRegistros[nX]))
			lRetorno := RecLock("SC6")
			If ( lRetorno )
				If lEstLib
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica a necessidade de estorno da liberacao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nQtdLib := SC6->C6_QTDEMP
					If nQtdLib > 0
						MaAvalSC6("SC6",4,"SC5",Nil,Nil,Nil,Nil,Nil,Nil,@nCredito)
						RecLock("SC6")
						SC6->C6_QTDLIB := nQtdLib
					Else
						nQtdLib := SC6->C6_QTDLIB
					EndIf
				Else
					nQtdLib := SC6->C6_QTDLIB
				EndIf
			
				lCredito := .F. .Or. !lAvCred
				lEstoque := .F.
				MaLibDoFat(SC6->(RecNo()),nQtdLib,@lCredito,@lEstoque,lAvCred,lAvEst,lLiber,lTransf,@aEmpenho,bBlock,Nil,Nil,Nil,@nCredito)
			Else
				lCredito := .F.
				lEstoque := .F.
			EndIf
			lLibCred := lCredito .And. lLibCred
			lLibEst := lEstoque .And. lLibEst
			
			If ( !lLibEst .And. !lLibCred )
				nX := Len(aRegistros)+1
			EndIf
		Next nX
	Else
		//conout('	MaAvLibPed 239')
		lLibEst := .T.
		lLibCred := .T.
		lBloqueio:= .f.
		dbSelectArea("SC6")
		dbSetOrder(1)
		MsSeek(xFilial("SC6")+SC5->C5_NUM,.F.)
		While ( !Eof() .And. xFilial("SC6") == SC6->C6_FILIAL .And. SC5->C5_NUM == SC6->C6_NUM )
			lRetorno := RecLock("SC6")
			If ( lRetorno )
				aadd(aRegistros,SC6->(RecNo()))
				If !lBloqueio
					//conout('	MaAvLibPed 252')
					//lCredito := .F. .Or. !lAvCred
					//lEstoque := .F.
					//conout('credito')
					//conout(lCredito)
					//conout(lAvCred)
					//conout('estoque')
					//conout(lCredito)
					MaLibDoFat(SC6->(RecNo()),SC6->C6_QTDLIB,@lCredito,@lEstoque,lAvCred,lAvEst,lLiber,lTransf,@aEmpenho,bBlock,Nil,Nil,Nil,@nCredito)
				EndIf
			Else
				lCredito := .F.
				lEstoque := .F.
			EndIf
			
			lLibCred := lCredito .And. lLibCred
			lLibEst := lEstoque .And. lLibEst
			If ( !lLibEst .And. !lLibCred )
				lBloqueio := .T.
			EndIf
			dbSelectArea("SC6")
			dbSkip()
		EndDo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados com base no processamento anterior ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lEstoque := .T.
	For nX := 1 To Len(aRegistros)
		SC6->(MsGoto(aRegistros[nX]))
		RecLock("SC6")
		/*If ( !lLibEst .Or. !lLibCred )
			//conout('	MaAvLibPed 279')
			lRetorno := .F.
			If lEstLib
				//conout('	MaAvLibPed 287')
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a necessidade de estorno da liberacao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQtdLib := SC6->C6_QTDEMP
				If nQtdLib > 0
					MaAvalSC6("SC6",4,"SC5",Nil,Nil,Nil,Nil,Nil,Nil,@nVlrCred)
				Else
					nQtdLib := SC6->C6_QTDLIB
				EndIf
			Else
				nQtdLib := SC6->C6_QTDLIB
			EndIf
			lCredito := lLibCred
			lEstoque := (lLibCred .And. lLibEst) .Or. (lLibEst .And. lEstoque .And. SuperGetMv("MV_RESEST"))
			
			//conout('credito')
			//conout(lCredito)
			//conout('estoque')
			//conout(lCredito)
					
			MaLibDoFat(SC6->(RecNo()),nQtdLib,@lCredito,@lEstoque,lCredito .And. lAvCred,lEstoque,lLiber,lTransf,,bBlock,Nil,Nil,Nil,@nVlrCred)
			Do Case
				Case lLibCred <> lCredito .And. lLibCred
					lLibCred := .F.
				Case lLibEst <> lEstoque .And. lLibEst
					lLibEst := .F.
			EndCase
		Else*/
			//conout('	MaAvLibPed 304')
			MaLibDoFat(SC6->(RecNo()),SC6->C6_QTDLIB,.t.,.t.,lAvCred,.T.,lLiber,lTransf,,bBlock,Nil,Nil,Nil,@nVlrCred)
		//EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Todos os Itens foram Liberados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( SC6->C6_QTDVEN > SC6->C6_QTDEMP + SC6->C6_QTDENT .And. lLiberOk .And. AllTrim(SC6->C6_BLQ)<>"R" )
			lLiberOk := .F.
		EndIf
	Next nX
	//RestArea(aAreaSC9)
	//RestArea(aAreaSA1)
	//RestArea(aAreaSF4)
	//RestArea(aAreaSC5)
	//RestArea(aAreaSC6)
	//RestArea(aArea)
	SC6->(dbCloseArea())
	SC5->(dbCloseArea())
	SA1->(dbCloseArea())
	SA2->(dbCloseArea())
Return(lRetorno) 
//******************************************************************
Static Function MyMaGrvSC9(nQtdLib,cBlqCred,cBlqEst,aLocal,aEmpenho,cIdentB6,bBlock,aEmpPronto,nQtdLib2,nVlrCred,cBlqWMS,lGeraDCF)
   // Leef - Machado - ch 61013
   // função substituta para MaGravaSC9 de FATXFUN em função da restrição de uso da StaticCall()
   // baseada no fonte de 06/11/2018
   Static lMA440GrLt
   Static cTiposLC
   Local aArea     := GetArea(Alias())
   Local aAreaSA1  := SA1->(GetArea())
   Local aAreaSB2  := SB2->(GetArea())
   Local aAreaSF4  := SF4->(GetArea())
   Local aAreaSB1  := SB1->(GetArea())
   Local aAuxiliar := {}
   Local aLocaliz  := {}
   Local aSaldos   := {}
   Local nX        := 0
   Local nY        := 0
   Local nAuxiliar := 0
   Local nQtdRese  := 0
   Local nMCusto   := 0
   Local nSaveSX8  := GetSX8Len()
   Local nRegEmp   := 0
   Local cQuery    := ""
   Local cNameQry  := ""
   Local cSeqSC9   := "00"
   Local cReserva  := ""
   Local lAtualiza := If(aEmpenho==Nil,.T.,.F.)
   Local lEstoque  := .F.
   Local lCredito  := .F.
   Local lHasWMS   := IntWms(SC6->C6_PRODUTO) .And. !Empty(SC6->C6_SERVIC) //-- Soh considera o uso do WMS se houver Servico Preenchido para o Item do SC6
   Local lUsaVenc  := .F.
   Local lReserva  := .F.
   Local lEmpenha  := .F.
   Local lResEst   := SuperGetMv("MV_RESEST")
   Local lIntACD := SuperGetMV("MV_INTACD",.F.,"0") == "1"
   Local lACDSer   := SuperGetMV("MV_SUBNSER",.F.,'1') $ '2|3'
   Local dValidLote:= Ctod( "" )
   Local nRecSC9   := 0
   Local nPrcVen   := 0
   Local nTotSC9   := 0
   Local nTotSC9Aux := 0
   Local nDecimal   := TamSx3("C9_PRCVEN")[2]
   Local lECommerce := SuperGetMV("MV_LJECOMM",,.F.)
   Local lRetWmsPE := lHasWMS
   Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
   If ExistBlock("MA440WMS")
      lRetWmsPE := ExecBlock("MA440WMS",.F.,.F.,{lHasWMS})
      lHasWMS   := Iif(ValType(lRetWmsPE)=="L",lRetWmsPE,lHasWMS)
      cBlqWms   := Iif(lHasWMS,"01","")
   EndIf
   DEFAULT cBlqWms    := Iif(lHasWMS,Iif(IsInCallStack("MaDelNFS"),"05","01"),"")
   DEFAULT cIdentB6   := ""
   DEFAULT lMA440GrLt := ExistBlock("MA440GRLT")
   DEFAULT aEmpPronto := {}
   DEFAULT cTiposLC   := GetSESTipos({ || ES_SALDUP == "2"},"1")
   DEFAULT lGeraDCF   := .T.
   If cPaisLoc == "PAR" .And. SC5->C5_TIPLIB=="2" .And. ValType(aEmpenho) == "A" .And. Len(aEmpenho[1]) == 0
      lAtualiza := .T.
   EndIf
   If  lECommerce .AND. !( Empty(SC5->C5_ORCRES) ) .AND. (Posicione("SL1",1,xFilial("SL1")+SC5->C5_ORCRES,"L1_ECFLAG")=="1")
      lResEst := .T.
   EndIf
   If ( lAtualiza )
      For nX :=1 To Len(aLocal)
         MaTrfLocal(SC6->C6_PRODUTO,aLocal[nX][1],SC6->C6_LOCAL,aLocal[nX][2],SC6->C6_NUM,.F.)
      Next nX
   EndIf
   dbSelectArea("SF4")
   dbSetOrder(1)
   MsSeek(xFilial("SF4")+SC6->C6_TES)
   SC9->(dbCommit())
   cNameQry := "MAGRAVASC9"
   cQuery := "SELECT MAX(C9_SEQUEN) SEQUEN "
   cQuery +=   "FROM "+RetSqlName("SC9")+" SC9 "
   cQuery +=   "WHERE C9_FILIAL='"+xFilial("SC9")+"' AND "
   cQuery +=         "C9_PEDIDO='"+SC6->C6_NUM+"' AND "
   cQuery +=         "C9_ITEM='"+SC6->C6_ITEM+"' AND "
   cQuery +=         "SC9.D_E_L_E_T_<>'*'"
   cQuery := ChangeQuery(cQuery)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cNameQry,.T.,.T.)
   If !Empty(SEQUEN)
      cSeqSC9 := AllTrim(SEQUEN)
   EndIf
   dbCloseArea()
   dbSelectArea("SC9")
   cSeqSC9 := Soma1(cSeqSC9,Len(SC9->C9_SEQUEN))
   nQtdLib2  := If(nQtdLib2==Nil,SB1->(ConvUm(SC6->C6_PRODUTO,nQtdLib,0,2)),nQtdLib2)
   If nQtdLib2 == 0 .And. SC6->C6_UNSVEN <> 0
      If Empty( SC6->C6_QTDVEN-SC6->C6_QTDEMP-SC6->C6_QTDENT-nQtdLib )
         nQtdLib2 := SC6->C6_UNSVEN-SC6->C6_QTDEMP2-SC6->C6_QTDENT2
      Else
         nQtdLib2 := nQtdLib*SC6->C6_UNSVEN/SC6->C6_QTDVEN
      EndIf
      SC6->C6_QTDLIB2:= nQtdLib2
      nQtdLib2 := SC6->C6_QTDLIB2
   EndIf
   lReserva  := !Empty(SC6->C6_RESERVA)
   lEstoque  := Empty(AllTrim(cBlqEst))
   lCredito  := Empty(AllTrim(cBlqCred))
   If ( SF4->F4_ESTOQUE=="S" .And. nQtdLib > 0 .And. lEstoque .And. (lCredito .Or. lResEst) .And. lAtualiza)
      If !Rastro(SC6->C6_PRODUTO) .And. !Localiza(SC6->C6_PRODUTO,.T.)
         If Len(aEmpPronto) > 0
            aSaldos := ACLONE(aEmpPronto)
            lEmpenha := .T.
         Else
            aSaldos := {{ "","","","",nQtdLib,nQtdLib2,Ctod(""),"","","",SC6->C6_LOCAL,0}}
         EndIf
         aLocaliz := { aSaldos }
      Else
         If lMA440GrLt
            ExecBlock("MA440GRLT",.F.,.F.,{SC6->C6_PRODUTO,SC6->C6_LOCAL,nQtdLib,SC6->C6_LOTECTL,SC6->C6_NUMLOTE,SC6->C6_LOCALIZ,SC6->C6_NUMSERI})
         EndIf
         If Len(aEmpPronto) > 0
            aSaldos := ACLONE(aEmpPronto)
            lEmpenha := .T.
         Else
            lUsaVenc:= If(!Empty(SC6->C6_LOTECTL+SC6->C6_NUMLOTE),.T.,(SuperGetMv('MV_LOTVENC')=='S'))
            If ( !lHasWMS .Or. !Empty(SC6->C6_LOCALIZ+SC6->C6_NUMSERI) ) .And.;
               (!lReserva .Or. (lReserva .And. Rastro(SC6->C6_PRODUTO) .And.;
               (xFilial("SC0")+SC6->C6_RESERVA+SC6->C6_PRODUTO+SC6->C6_LOCAL==SC0->C0_FILIAL+SC0->C0_NUM+SC0->C0_PRODUTO+SC0->C0_LOCAL) .And.;
               Empty(SC0->C0_LOTECTL+SC0->C0_NUMLOTE))) .And.;
               !(lWmsNew .And. IntWms(SC6->C6_PRODUTO))
               If lIntACD .And. lACDSer .And. IsInCallStack("MaDelNFS")
                  aSaldos:= ACDCB9Ser(SC6->C6_PRODUTO,SC6->C6_LOCAL,nQtdLib,nQtdLib2,SC6->C6_LOTECTL,SC6->C6_NUMLOTE,SC6->C6_LOCALIZ,SC6->C6_NUMSERI,lUsaVenc,dDataBase,SC9->C9_ORDSEP,SC9->C9_PEDIDO)
               Else
                  aSaldos := SldPorLote(SC6->C6_PRODUTO,SC6->C6_LOCAL,nQtdLib,nQtdLib2,SC6->C6_LOTECTL,SC6->C6_NUMLOTE,SC6->C6_LOCALIZ,SC6->C6_NUMSERI,NIL,NIL,NIL,lUsaVenc,nil,nil,dDataBase)
               EndIf
               lEmpenha := .T.
            Else
               SC0->( dbSetOrder(1) )
               If !Empty(SC6->C6_RESERVA) .And.;
                  (xFilial("SC0")+SC6->C6_RESERVA+SC6->C6_PRODUTO+SC6->C6_LOCAL==SC0->C0_FILIAL+SC0->C0_NUM+SC0->C0_PRODUTO+SC0->C0_LOCAL .Or. ;
                  SC0->( dbSeek( xFilial("SC0")+SC6->C6_RESERVA+SC6->C6_PRODUTO+SC6->C6_LOCAL ) ) )
                  If Rastro(SC6->C6_PRODUTO,"L")
                     SB8->( dbSetOrder( 3 ) )
                     SB8->( MsSeek( xFilial( "SB8" ) + SC0->C0_PRODUTO + SC0->C0_LOCAL + SC0->C0_LOTECTL ) )
                     dValidLote := SB8->B8_DTVALID
                  ElseIf Rastro(SC6->C6_PRODUTO,"S")
                     SB8->( dbSetOrder( 3 ) )
                     SB8->( MsSeek( xFilial( "SB8" ) + SC0->C0_PRODUTO + SC0->C0_LOCAL + SC0->C0_LOTECTL + SC0->C0_NUMLOTE ) )
                     dValidLote := SB8->B8_DTVALID
                  Else
                     dValidLote := Ctod( "" )
                  EndIf
                  aSaldos := {{ SC0->C0_LOTECTL,SC0->C0_NUMLOTE,SC0->C0_LOCALIZ,SC0->C0_NUMSERI,nQtdLib,nQtdLib2,dValidLote,"","","",SC0->C0_LOCAL,0}}
               Else
                  If lHasWMS .And. !lReserva
                     If Rastro(SC6->C6_PRODUTO,"L")
                        SB8->( dbSetOrder( 3 ) )
                        SB8->( MsSeek( xFilial( "SB8" ) + SC6->C6_PRODUTO + SC6->C6_LOCAL + SC6->C6_LOTECTL ) )
                        dValidLote := SB8->B8_DTVALID
                     ElseIf Rastro(SC6->C6_PRODUTO,"S")
                        SB8->( dbSetOrder( 3 ) )
                        SB8->( MsSeek( xFilial( "SB8" ) + SC6->C6_PRODUTO + SC6->C6_LOCAL + SC6->C6_LOTECTL + SC6->C6_NUMLOTE ) )
                        dValidLote := SB8->B8_DTVALID
                     Else
                        dValidLote := Ctod( "" )
                     EndIf
                  EndIf
                  cReserva := ""
                  lReserva := .F.
                  aSaldos := {{ SC6->C6_LOTECTL,SC6->C6_NUMLOTE,SC6->C6_LOCALIZ,SC6->C6_NUMSERI,nQtdLib,nQtdLib2,dValidLote,"","","",SC6->C6_LOCAL,0}}
               EndIf
            EndIf
         EndIf
         If ( lCredito .Or. lResEst)
            aAuxiliar := aClone(aSaldos)
            aSaldos   := {}
            For nX := 1 To Len(aAuxiliar)
               nAuxiliar := aScan(aSaldos,{|x|x[1]==aAuxiliar[nX,1] .And.;
               x[2]==aAuxiliar[nX,2] .And.;
               x[11]==aAuxiliar[nX,11] })
               If ( nAuxiliar == 0 )
                  AAdd(aSaldos,Array(Len(aAuxiliar[nX])))
                  For nY := 1 To Len(aAuxiliar[nX])
                     aSaldos[Len(aSaldos)][nY] := aAuxiliar[nX,nY]
                  Next nY
                  AAdd(aLocaliz,{ aAuxiliar[nX] })
               Else
                  If !( aSaldos[nAuxiliar,3] == aAuxiliar[nX,3] )
                     aSaldos[nAuxiliar,3] := ""
                  EndIf
                  aSaldos[nAuxiliar][5] += aAuxiliar[nX,5]
                  aSaldos[nAuxiliar][6] += aAuxiliar[nX,6]
                  AAdd(aLocaliz[nAuxiliar],aAuxiliar[nX])
               EndIf
            Next nX
         Else
            aLocaliz:= { aSaldos }
         EndIf
      EndIf
   Else
      If Len(aEmpPronto) > 0
         aSaldos := ACLONE(aEmpPronto)
         lEmpenha := .T.
      Else
         aSaldos := {{ "","","","",nQtdLib,nQtdLib2,Ctod(""),"","","",SC6->C6_LOCAL,0}}
      EndIf
      aLocaliz:= { aSaldos }
   EndIf
   For nX := 1 To Len(aSaldos)
      If lAtualiza
         If !lCredito .And. lResEst .And. SF4->F4_ESTOQUE=="S" .And. !lReserva .And. lEstoque
            cReserva := CriaVar("C0_NUM")
            nQtdRese := aSaldos[nX,5]
            If Empty(cReserva)
               cReserva := NextNumero("SC0",1,"C0_NUM",.T.)
            Else
               While ( GetSX8Len() > nSaveSX8 )
                  ConfirmSx8()
               EndDo
            EndIf
            If !a430Reserva({1,"PD",SC5->C5_NUM,"",cFilAnt},@cReserva,;
               SC6->C6_PRODUTO,aSaldos[nX,11],nQtdRese,;
               {aSaldos[nX,2],aSaldos[nX,1],aSaldos[nX,3],aSaldos[nX,4]})
               cReserva := ""
            Else
               dbSelectArea("SB2")
               dbSetOrder(1)
               If ( !MsSeek(xFilial("SB2")+SC6->C6_PRODUTO+aSaldos[nX,11]) )
                  CriaSB2( SC6->C6_PRODUTO,aSaldos[nX,11] )
               EndIf
               RecLock("SB2")
               SB2->B2_QPEDVEN -= nQtdRese
               SB2->B2_QPEDVE2 -= ConvUM(SB2->B2_COD, nQtdRese, 0, 2)
               dbSelectArea("SC0")
               dbSetOrder(1)
               If (xFilial("SC0")+cReserva+SC6->C6_PRODUTO+aSaldos[nX,11]==SC0->C0_FILIAL+SC0->C0_NUM+SC0->C0_PRODUTO+SC0->C0_LOCAL .Or. ;
                  MsSeek(xFilial("SC0")+cReserva+SC6->C6_PRODUTO+aSaldos[nX,11]) )
                  RecLock("SC0")
                  SC0->C0_QUANT -= nQtdRese
                  SC0->C0_TIPO  := "PD"
                  SC0->C0_QTDPED += nQtdRese
               EndIf
               RecLock("SC6")
               SC6->C6_QTDRESE += nQtdRese
               SC6->C6_RESERVA := cReserva
            EndIf
         Else
            cReserva := SC6->C6_RESERVA
            nQtdRese := SC6->C6_QTDRESE
         EndIf
         nValor := A410Arred(nQtdLib*SC6->C6_PRCVEN,"C6_PRCVEN")
         If nX == Len(aSaldos) .And. Len(aSaldos) > 1 .And. Empty(SC6->C6_LOTECTL) .And. Rastro(SC6->C6_PRODUTO)
            nPrcVen := noRound(nValor - nTotSC9,nDecimal) / aSaldos[nX,5]
            nPrcVen := A410Arred(nPrcVen,"C6_PRCVEN")
            If ( SuperGetMv("MV_ARREFAT") == "N" )
               nTotSC9Aux := nTotSC9
               nTotSC9 += a410Arred(aSaldos[nX,5] * nPrcVen ,"C9_PRCVEN")
               If nValor - nTotSC9 <> 0
                  nPrcVen += a410Arred((nValor-nTotSC9)/aSaldos[nX,5] ,"C6_PRCVEN")
               EndIf
               nTotSC9 := nTotSC9Aux
            EndIf
         EndIf
         RecLock("SC9",.T.)
         SC9->C9_FILIAL := xFilial("SC9")
         SC9->C9_PEDIDO := SC6->C6_NUM
         SC9->C9_ITEM    := SC6->C6_ITEM
         SC9->C9_SEQUEN  := cSeqSC9
         SC9->C9_PRODUTO := SC6->C6_PRODUTO
         SC9->C9_CLIENTE := SC6->C6_CLI
         SC9->C9_LOJA    := SC6->C6_LOJA
         SC9->C9_PRCVEN  := IIF(nPrcVen==0,SC6->C6_PRCVEN,nPrcVen)
         SC9->C9_DATALIB := dDataBase
         SC9->C9_LOTECTL := aSaldos[nX,1]
         SC9->C9_NUMLOTE := aSaldos[nX,2]
         SC9->C9_QTDLIB  := aSaldos[nX,5]
         SC9->C9_QTDLIB2 := aSaldos[nX,6]
         SC9->C9_DTVALID := aSaldos[nX,7]
         SC9->C9_POTENCI := aSaldos[nX,12]
         SC9->C9_BLCRED  := cBlqCred
         SC9->C9_BLEST   := cBlqEst
         SC9->C9_BLWMS   := Iif(SF4->F4_ESTOQUE == "S",cBlqWMS,"")
         SC9->C9_QTDRESE := Min(nQtdRese,SC9->C9_QTDLIB)
         SC9->C9_RESERVA := cReserva
         SC9->C9_AGREG  := &(SuperGetMv("MV_AGREG"))
         SC9->C9_GRUPO  := &(SuperGetMv("MV_GRUPFAT"))
         SC9->C9_IDENTB6:= cIdentB6
         SC9->C9_LOCAL  := aSaldos[nX,11]
         SC9->C9_SERVIC := SC6->C6_SERVIC
         SC9->C9_PROJPMS:= SC6->C6_PROJPMS
         SC9->C9_TASKPMS:= SC6->C6_TASKPMS
         SC9->C9_TRT    := SC6->C6_TRT
         SC9->C9_LICITA := SC6->C6_LICITA
         SC9->C9_TPCARGA:= SC5->C5_TPCARGA
         SC9->C9_ENDPAD := SC6->C6_ENDPAD
         SC9->C9_EDTPMS := SC6->C6_EDTPMS
         SC9->C9_DATENT := SC6->C6_ENTREG
         If ( SC6->C6_TPOP == ' ' ) .Or. ( SC6->C6_TPOP == 'F' )
            SC9->C9_TPOP := '1'
         Else
            SC9->C9_TPOP := '2'
         EndIf
         nTotSC9 += a410Arred(SC9->C9_QTDLIB * SC9->C9_PRCVEN ,"C9_PRCVEN")
         SC9->C9_REGWMS := SC6->C6_REGWMS
         If ( bBlock <> Nil )
            nRecSC9 := SC9->(Recno())
            Eval(bBlock)
            SC9->(dbGoto(nRecSC9))
            If SoftLock("SC9")
               RecLock("SC9",.F.)
            EndIf
         EndIf
         If cPaisLoc == "COL" //Tratamento de Terceros em Vendas
            SC9->C9_NIT := SC6->C6_NIT
         Endif
         If cPaisLoc == "BRA"
            SC9->C9_CODISS := SC6->C6_CODISS
         EndIf
         SB1->(dbSetOrder(1))
         SB1->(dbSeek(xFilial("SB1")+SC6->C6_PRODUTO))
         If cPaisLoc == "BRA"
            If !Empty(SB1->B1_RETOPER)
               SC9->C9_RETOPER := SB1->B1_RETOPER
            Else
               SC9->C9_RETOPER := "2"
            Endif
            If ExistBlock("M440SC9I")
               ExecBlock("M440SC9I",.F.,.F.)
            EndIf
         EndIf
         MaAvalSC9("SC9",1,aLocaliz[nX],Nil,Nil,Nil,Nil,Nil,@nVlrCred,,,,lGeraDCF)
         TkAtuTlv(SC9->C9_PEDIDO,2)
         If lIntACD .And. FindFunction("CBMTA440C9")
            CBMTA440C9()
         ElseIf SuperGetMv("MV_DCLNEW",.F.,.F.)
            DCLMTA440C()
         ElseIf ( ExistTemplate("MTA440C9") )
            ExecTemplate("MTA440C9",.F.,.F.)
         EndIf
         If ( ExistBlock("MTA440C9") )
            ExecBlock("MTA440C9",.F.,.F.)
         EndIf
      Else
         If ( SF4->F4_ESTOQUE == "S" .And. aSaldos[nX,5] > 0 )
            dbSelectArea("SB2")
            dbSetOrder(1)
            MsSeek(xFilial("SB2")+SC6->C6_PRODUTO+aSaldos[nX,11])
            RecLock("SB2")
            If ( lCredito .And. lEstoque )
               nRegEmp := aScan(aEmpenho[2],{|x| x[1]==SB2->(RecNo()) .And.;
               x[3] == SC6->C6_LOCALIZ+SC6->C6_NUMSERI+SC6->C6_NUMLOTE+SC6->C6_LOTECTL })
               If ( nRegEmp == 0 )
                  AAdd(aEmpenho[2],{ SB2->(RecNo()),aSaldos[nX,5],SC6->C6_LOCALIZ+SC6->C6_NUMSERI+SC6->C6_NUMLOTE+SC6->C6_LOTECTL,aSaldos[nX,6]})
               Else
                  aEmpenho[2][nRegEmp][2] += aSaldos[nX,5]
                  aEmpenho[2][nRegEmp][4] += aSaldos[nX,6]
               EndIf
            EndIf
         EndIf
         If ( SF4->F4_DUPLIC=="S" .And. !SC5->C5_TIPO$"DB" )
            dbSelectArea("SA1")
            dbSetOrder(1)
            MsSeek(xFilial("SA1")+SC6->C6_CLI+SC6->C6_LOJA)
            RecLock("SA1")
            nMCusto :=  If(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC,Val(SuperGetMv("MV_MCUSTO")))
            If ( Empty(cBlqCred) )
               nRegEmp := aScan(aEmpenho[1],{|x| x[1]==SA1->(RecNo())})
               If ( nRegEmp == 0 )
                  AAdd(aEmpenho[1],{ SA1->(RecNo()),0,0})
                  nRegEmp := Len(aEmpenho[1])
               EndIf
               aEmpenho[1][nRegEmp][2] += xMoeda( aSaldos[nX,5] * SC6->C6_PRCVEN , SC5->C5_MOEDA , nMCusto , dDataBase )
               aEmpenho[1][nRegEmp][3] += xMoeda( aSaldos[nX,5] * SC6->C6_PRCVEN , SC5->C5_MOEDA , nMCusto , dDataBase )
            EndIf
         EndIf
      EndIf
      cSeqSC9 := Soma1(cSeqSC9,Len(SC9->C9_SEQUEN))
   Next nX
   RestArea(aAreaSA1)
   RestArea(aAreaSB2)
   RestArea(aAreaSF4)
   RestArea(aAreaSB1)
   RestArea(aArea)
Return(.T.)
//******************************************************************
