#Include "TOTVS.ch"
#Include "PROTHEUS.CH"
#Include "TBICONN.ch"
#Include "TBICODE.ch"
#INCLUDE "APVT100.CH"


/*/{Protheus.doc} KLLE015
//Rotina para impressao etiquetas de producao
@author Celso Rene
@since 06/07/2019
@version 1.0
@type function
/*/
User Function KLLE015()

	Local lRefat := SuperGetMv("ES_ETIQ015",.F.,.T.) //Versão refatorada ou antiga //Quando validada a Versão nova pode ser excluída a versão antiga do código (vOld)

	If lRefat
		vNew()
	Else
		vOld()
	Endif


Return

Static Function vNew()
	Local   cPrdCli    := ""
	Local   cLogo      := ""
	Local _lGranel	   := .F.

	Local cLayETI      //Layout B1_XPCPETI --> Layout Etiq.
	Local cTamETI      //Tamanho B1_XPCPTE  --> Tam. Etiq.
	Local cCliETI //Etiqueta do Cliente --> B1_XPCPCLI --> Etiq. Client
	Local aPergEt      :={}

	Private cPerg      := "KLLE015"+SPACE(3)
	Private cPedLib    := ""
	Private lDataMat   := .F. //exclusivo para uso do DataMatrix MBB

	Private cEndDest   := ""

	lRefat             := .T. //Versão refatorada ou antiga



	if !Pergunte(cPerg,.T.)
		Return()
	endif

	dbSelectARea("SC2")
	dbSetOrder(1)
	if dbSeek(xFilial("SC2") + mv_par01 )

		_lGranel :=  U_xGranel(SC2->C2_PRODUTO) //Verifica se produto é granel

		//Quantidade a ser impresso
		_nQtdePrn:= iif(_lGranel == .T. , 1 * mv_par02 , SC2->C2_QUJE * 1)

		dbSelectARea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1") + SC2->C2_PRODUTO)

		//Busca Endereço de Destino
		cEndDest := IIF(SB1->B1_LOCPAD == "20", ALLTRIM(POSICIONE("SB5",1,xFilial("SB5")+SB1->B1_COD,"SB5->B5_ENDENT")) ,"")
		lDataMat := IIF(SB1->B1_XPCPCLI == "7",.T.,.F.) //Se XPCPCLI == 7 usa DataMatrix

		/* 
        B1_XPCPETI --> Layout Etiq. --> 0="Normal";1="Generico";2="Gen. Cliente";3="Outros";4="Scania/MAN" 
	    B1_XPCPTE  --> Tam. Etiq.   --> 0=70/45;1=40/30     
	    B1_XPCPCLI --> Etiq. Client --> 0=Scania;1=MAN;2=Mercedes;3=Agrale;4=Iveco;5=Librelato;6=Volkswagen;7=DMC Mercedes    

        Variáveis locais
            cLayETI      //Layout B1_XPCPETI --> Layout Etiq.
            cTamETI      //Tamanho B1_XPCPTE  --> Tam. Etiq. 
            cCliETI      //Etiqueta do Cliente --> B1_XPCPCLI --> Etiq. Client 
        */

        /*
        Fontes de Impressão:
            KLLE010A --> Impressao de etiqueta producao - Empty(B1_XPCPETI) OU  B1_XPCPETI == "0" //NORMAL
            KLLE013A --> Impressao de etiqueta producao  - B1_PCPETI == '3' //OUTROS
            KLLE013B --> Impressao de etiqueta producao  - B1_PCPETI == '3' //EXCLUSIVO MERCEDES BENZ - REIMPRESSAO
            KLLE014A --> Impressao de etiqueta producao  - 40/30
            KLLE014B --> Impressao de etiqueta producao  - 40/30 Exclusivo VW
        */

		If Empty(SB1->B1_XPCPETI)
			MsgInfo("Campo Layout Etiq.(B1_XPCPETI) não informado para o Produto '" + SB1->B1_COD + "' . Será considerado o Layout Normal para Impressão. Revise o Cadastro posteriormente.", "KLLE015 - Revise Cadastro Produto!")
			cLayETI := '0' //Layout Normal
		Else
			cLayETI := SB1->B1_XPCPETI
		Endif

		If Empty(SB1->B1_XPCPTE)
			MsgInfo("Campo Tam. Etiq.(B1_XPCPTE) não informado para o Produto '" + SB1->B1_COD + "'. Será considerado o Tamanho 70/45 para Impressão. Revise o Cadastro posteriormente.", "KLLE015 - Revise Cadastro Produto!")
			cTamETI := '0' //Tam. Etiq.
		Else
			cTamETI := SB1->B1_XPCPTE
		Endif

		If Empty(SB1->B1_XPCPCLI)
			MsgInfo("Campo Etiq. Client (B1_XPCPCLI) não informado para o Produto '" + SB1->B1_COD + "'. Processo de Impressão será abortado. Revise o Cadastro posteriormente.", "KLLE015 - Revise Cadastro Produto!")
			Return
		ElseIf Alltrim(SB1->B1_XPCPCLI) == '9'// Leef - Douglas - CH67557
			aAdd(aPergEt, {2, "Clientes",, {"1=MAN","2=Mercedes","3=Agrale","4=Iveco","5=Librelato","6=Volkswagen","7=DMC Mercebes","8=Marcopolo","X=Outros"},122, ".T.", .F.})
			Parambox(aPergEt,"Escolha o Cliente" )
			cCliEti := cValToChar(MV_PAR01)
		Else
			cCliETI := SB1->B1_XPCPCLI
		Endif

		//etiqueta 70/45 - Mercedes sempre imprime essa
		if (cTamETI == "0")
			do case

				//NORMAL - IMPRIME MV_PAR02 - pois não gera registro na CB0
			case ( EMPTY(cLayETI) .or. cLayETI == "0")
				u_KLLE010A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, "" , SC2->C2_QUJE , MV_PAR02  , _lGranel, cEndDest )

				//impressao generico
			case ( cLayETI == "1" )

				//Verificação Produto Cliente
				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				endif

				u_KLLE011A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , _nQtdePrn  , _lGranel, cEndDest)

				//impressa generico com cliente
			case ( cLayETI == "2" )
				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				endif

				u_KLLE012A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , _nQtdePrn , _lGranel, cEndDest)

				//impressao outros
			case ( cLayETI == "3" .or. cLayETI == "4" )

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,cCliETI) //OP não tem Pedido
				endif
				
				cLogo    := U_xLogoC(cCliETI) //U_xBuscalogo(1)

				if "librelato" $ cLogo .and. empty(SC2->C2_PEDIDO)
					cPedLib := BoxPLib(SC2->C2_OBS)
					if !empty(cPedLib)
						u_KLLE013A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , lDataMat , SC2->C2_QUJE, SC2->C2_LOCAL, cLogo , .T. , mv_par02 , _lGranel, cEndDest) //mv_par2
					endif
				else
					u_KLLE013A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , lDataMat , SC2->C2_QUJE, SC2->C2_LOCAL, cLogo , .T. , mv_par02 , _lGranel, cEndDest) //mv_par2
				endif

			end case

		else //etiqueta 40/30
			
			if   (cTamETI == "1")  .and. cCliETI  == "2" .and. cLayETI = '3'   //  LEEF - Assis - 04082022.
                if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					//cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI) //OP não tem Pedido
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,cCliETI) //OP não tem Pedido
				endif
				u_KLLE019L(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE , cLogo , mv_par02  )  //mv_par02

			elseIF cCliETI <> "6"

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,cCliETI) //OP não tem Pedido
				endif
				cLogo := U_xLogoC(cCliETI) //U_xBuscalogo(2)
				u_KLLE014A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE , cLogo , mv_par02  )  //mv_par02

			ELSE //VW

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,cCliETI) //OP não tem Pedido
				endif
				cLogo    := U_xLogoC(cCliETI) //U_xBuscalogo(1)
				u_KLLE014B(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,SC2->C2_PRODUTO,cPrdCli,SC2->C2_QUJE,cLogo,mv_par02) //
			ENDIF

		endif
	else
		MsgAlert("Conforme parâmetros informados não foram encontrados registros!","# Não encontrado O.P.")
	endif

Return()


Static Function VOld()
	Local   cPrdCli    := ""
	Local   cLogo      := ""
	Local _lGranel	   := .F.

	Private cPerg      := "KLLE015"+SPACE(3)
	Private cPedLib    := ""
	Private lDataMat   := .F. //exclusivo para uso do DataMatrix MBB

	Private cEndDest   := ""

	lRefat              := .T. //Versão refatorada ou antiga



	if !Pergunte(cPerg,.T.)
		Return()
	endif

	dbSelectARea("SC2")
	dbSetOrder(1)
	if dbSeek(xFilial("SC2") + mv_par01 )

		_lGranel :=  U_xGranel(SC2->C2_PRODUTO) //Verifica se produto é granel

		//Quantidade a ser impresso
		_nQtdePrn:= iif(_lGranel == .T. , 1 * mv_par02 , SC2->C2_QUJE * 1)

		dbSelectARea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1") + SC2->C2_PRODUTO)

		//Busca Endereço de Destino
		cEndDest := IIF(SB1->B1_LOCPAD == "20", ALLTRIM(POSICIONE("SB5",1,xFilial("SB5")+SB1->B1_COD,"SB5->B5_ENDENT")) ,"")
		lDataMat := IIF(SB1->B1_XPCPCLI == "7",.T.,.F.) //Se XPCPCLI == 7 usa DataMatrix

		//0="NORMAL";1=GERENICO,2=GEN.CLIENTE;3=OUTROS;=4=SCANIA/MAN
		//B1_XPCPCLI = "6" - VOLKSWAGEN - PASSA A USAR ETIQUETA PEQUENA 28/10/2021
		//B1_XPCPCLI = "7" - Etiqueta DMC MERCEDES
		//somente após homologação ISRAEL

		//etiqueta 70/45 - Mercedes sempre imprime essa
		if (Empty(SB1->B1_XPCPTE) .or. SB1->B1_XPCPTE == "0" .or. B1_XPCPCLI == "7") .AND. SB1->B1_XPCPCLI <> "6"
			do case

				//NORMAL - IMPRIME MV_PAR02 - pois não gera registro na CB0
			case ( EMPTY(SB1->B1_XPCPETI) .or. SB1->B1_XPCPETI == "0")
				u_KLLE010A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, "" , SC2->C2_QUJE , MV_PAR02  , _lGranel, cEndDest )

				//impressao generico
			case ( SB1->B1_XPCPETI == "1" )

				//Verificação Produto Cliente
				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				endif

				u_KLLE011A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , _nQtdePrn  , _lGranel, cEndDest)

				//impressa generico com cliente
			case ( SB1->B1_XPCPETI == "2" )
				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				endif

				u_KLLE012A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , _nQtdePrn , _lGranel, cEndDest)

				//impressao ouros
			case ( SB1->B1_XPCPETI == "3" .or. SB1->B1_XPCPETI == "4" )

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI) //OP não tem Pedido
				endif
				cLogo    := U_xLogoC(SB1->B1_XPCPCLI) //U_xBuscalogo(1)

				if "librelato" $ cLogo .and. empty(SC2->C2_PEDIDO)
					cPedLib := BoxPLib(SC2->C2_OBS)
					if !empty(cPedLib)
						u_KLLE013A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , lDataMat , SC2->C2_QUJE, SC2->C2_LOCAL, cLogo , .T. , mv_par02 , _lGranel, cEndDest) //mv_par2
					endif
				else
					u_KLLE013A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , lDataMat , SC2->C2_QUJE, SC2->C2_LOCAL, cLogo , .T. , mv_par02 , _lGranel, cEndDest) //mv_par2
				endif

			end case

		else //etiqueta 40/30

			IF SB1->B1_XPCPCLI <> "6"

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI) //OP não tem Pedido
				endif
				cLogo := U_xLogoC(SB1->B1_XPCPCLI) //U_xBuscalogo(2)
				u_KLLE014A(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE , cLogo , mv_par02  )  //mv_par02

			ELSE //VW

				if (! Empty(SC2->C2_PEDIDO) )
					cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
				else
					cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI) //OP não tem Pedido
				endif
				cLogo    := U_xLogoC(SB1->B1_XPCPCLI) //U_xBuscalogo(1)

				u_KLLE014B(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN,SC2->C2_PRODUTO,cPrdCli,SC2->C2_QUJE,cLogo,mv_par02) //

			ENDIF

		endif
	else
		MsgAlert("Conforme parâmetros informados não foram encontrados registros!","# Não encontrado O.P.")
	endif

Return()


//Função para Digitação do Pedido para Librelato
Static Function BoxPLib(cObserva)

	Local oError := ErrorBlock({|e|ChecErro(e)}) //Para exibir um erro mais amigável
	Local cRetorno := ""

	Local lEncontrou := .f.
	Local cRet := ""

	While !lEncontrou

		cRetorno := alltrim(FWInputBox("Informe o Pedido: ", ""))
		lEncontrou := cRetorno $ alltrim(cObserva)

		if !lEncontrou
			MsgAlert("O pedido digitado não está correto. Verifique a OP!","A T E N Ç Ã O")
		else
			cRet := alltrim(cRetorno)
		ENDIF

		IF !lEncontrou .and. MsgYesNO("Deseja sair sem imprimir?")
			cRet := ""
			Exit
		ENDIF

	EndDo

	ErrorBlock(oError)

Return cRet
