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
     		      MaLibDoFat(SC6->(RecNo()), SC6->C6_QTDVEN,.T.     ,.T.     ,.F.    ,.T.      )
     		      U_PE_mta440c9() // integração SPARK
                  RecLock("SC6",.F.)
                  SC6->C6_QTDLIB := 0
                  MsUnLock()
               end transaction
                SC6->(DbSkip())
            EndDo

			//BLOCO INCLUIDO POR: Carlos Galimberti - 02/01/2023
			if SuperGetMV("MV_SPARK",.F.)
 				U_REFAZsc9(SC5->C5_NUM)

			endif
    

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
			SC5->C5_MAVISO := FwNoAccent(Trim(C5_MAVISO)) + Space(3) + cMensFin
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
                    MaLibDoFat(SC6->(RecNo()), SC6->C6_QTDVEN,.T.,.T.,.T.,.T.,.F.,.F.)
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



