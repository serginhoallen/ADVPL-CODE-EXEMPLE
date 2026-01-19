#include 'topconn.ch'
#include "totvs.ch"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"


/*/{Protheus.doc} AGWMSA10
//Rotina para faturamento dos pedidos separados pelo WMS Spark
@author Marcelo Alberto Lauschner
@since 25/07/2018
@version 1.0
@return Nil
@param lOnlyView, logical, descricao
@type function
/*/
User function AGWMSA10(lOnlyView)

	Local 	lLoopExc	:= .T.

	While lLoopExc
		lLoopExc	:= sfExec(lOnlyView)
	Enddo
Return

Static Function sfExec(lOnlyView)


	// Variável Array
	Local 	aAreaOld	:= GetArea()
	Local	aPergs		:= {}
	Local	aRet		:= {}
	// Variável Caractere
	Local 	cTitulo	 	:= OemToAnsi("Monitoramento de Pedidos - Tela de Faturamento!")
	// Variável Lógica
	Local	lContinua	:= .F.
	// Variável Numérica Loop
	Local	iX

	// Variável Array
	Private aSC9 		:= {}
	Private aSize 		:= MsAdvSize()
	Private aObjects 	:= {}
	Private aPosGet     := {}
	// Variável Caractere
	Private cVarPesq	:= Space(6)
	Private cPedIni		:= Space(6)
	Private cPedFIm		:= "ZZZZZZ"
	Private cCliIni		:= Space(6)
	Private cCliFIm		:= "ZZZZZZ"
	Private cLojIni		:= Space(2)
	Private cLojFIm		:= "ZZ"
	Private cCargIni	:= Space(6)
	Private cCargFIm	:= "ZZZZZZ"
	Private cTranspIni	:= Space(6)
	Private cTranspFIm	:= "ZZZZZZ"
	Private lExibeConc	:= .F.

	// Variável Data
	Private dDtProg		:= dDataBase
	// Variável Lógica
	Private lSortOrd	:= .F.
	Private lTransp		:= .F.
	Private lAdmin		:= RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
	// Variável Numérica
	Private nColPos 	:= 1
	Private nPxNumPed	:= 3
	Private nPxTransp	:= 7
	Private nOpcLoc		:= 0
	Private nTotPeso	:= 0
	Private nTotValor 	:= 0
	Private nTotPedidos	:= 0
	// Variável Objeto
	Private oDlg
	Private oSC9
	Private oVermelho	:= LoaDbitmap( GetResources(), "BR_VERMELHO" )
	Private oAzul 		:= LoaDbitmap( GetResources(), "BR_AZUL" )
	Private oAmarelo	:= LoaDbitmap( GetResources(), "BR_AMARELO" )
	Private oVerde		:= LoaDbitmap( GetResources(), "BR_VERDE" )
	Private oPreto		:= LoaDbitmap( GetResources(), "BR_PRETO" )
	Private oBranco     := LoaDbitmap( GetResources(), "BR_BRANCO" )
	Private oNoMarked  	:= LoadBitmap( GetResources(), "LBNO" )
	Private oMarked    	:= LoadBitmap( GetResources(), "LBOK" )
	Private oTotPeso,oTotValor,oTotPedidos,oPanel1,oPanel2,oPanel3
	Private cFilStats	:= "700"

	Default lOnlyView	:= .F.

	// Efetua validação para ter certeza de que o parametro será criado
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(cFilAnt+"MVSPARKSER")
		RecLock("SX6",.T.)
		SX6->X6_FIL     := cFilAnt
		SX6->X6_VAR     := "MVSPARKSER"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := "Série de Nota Fiscal default"
		MsUnLock()
		PutMv("MVSPARKSER","1")
		MsgAlert("Foi necessário criar o paramêtro 'MVSPARKSER' para informar a série de nota fiscal padrão para a empresa/filial Atual","Paramêtro criado!!")
	EndIf


	aRet := {}
	aPergs := {{1,"Carga De" 					,cCargIni     	,"@!",'.T.',,'.T.',40,.F.}}
	Aadd(aPergs,{1,"Carga Até"   				,cCargFim 		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Pedido De"   				,cPedIni  		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Pedido Até"  				,cPedFIm  		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{2,"Mostrar Conciliação WMS" 	,"N",{"S=Sim","N=Não"},0100,".T.",.T.})
	Aadd(aPergs,{1,"Cliente De"   				,cCliIni  		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Cliente Até"  				,cCliFIm 	 	,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Loja De"   					,cLojIni  		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Loja Até"  					,cLojFIm  		,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Transportadora De"   		,cTranspIni  	,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{1,"Transportadora Até"  		,cTranspFIm  	,"@!",'.T.',,'.T.',40,.F.})
	Aadd(aPergs,{2,"Filtrar Status" ,cFilStats,{"xxx=Todos","000=Bruto (ainda não pode ser separado)","300=Modificável (pode ser separado)","500=Iniciado (começou a separação)","550=Pendente","600=Coletado (Totalmente Separado)","700=Finalizado (foi feito o expedir)"},0100,".T.",.T.})


	If !ParamBox(aPergs ,"Parametros",aRet)
		Return .F.
	Endif


	cCargIni	:= MV_PAR01
	cCargFim	:= MV_PAR02
	cPedIni		:= MV_PAR03
	cPedFIm		:= MV_PAR04

	cCliIni		:= MV_PAR06
	cCliFim		:= MV_PAR07
	cLojIni		:= MV_PAR08
	cLojFim		:= MV_PAR09
	cTranspIni	:= MV_PAR10
	cTranspFim	:= MV_PAR11
	cFilStats	:= MV_PAR12

	lExibeConc	:= Substr(MV_PAR05,1,1) == "S"

	Processa({|| stCriaArq() },"Aguarde! Selecionando pedidos aptos a separar...")

	If Len(aSC9) < 1  // Evita que abra a tela se não houver pedidos a serem faturados.
		MsgInfo("Não há pedidos enviados ao depósito disponíveis para faturamento.","Não há pedidos!")
		Return .F.
	Endif

	// Verifica se a série padrão configurada no parâmetro MVSPARKSER existe na SX5
	DbSelectArea("SX5")
	DbSetOrder(1)
	If DbSeek(xFilial("SX5")+ "01" + GetMv("MVSPARKSER"))
		//MsgInfo("Série '" + Alltrim(SX5->X5_CHAVE) + "' Padrão de Notas Fiscais que será usada para emissão de notas dos pedidos faturados por esta rotina!",ProcName(0) + "."  + Alltrim(Str(ProcLine(0))))
	Else
		MsgAlert("Série '" + Alltrim(GetMv("MVSPARKSER")) + "' Não encontrada na configuração SX5. Verifique o parâmetro 'MVSPARKSER'! ",ProcName(0) + "."  + Alltrim(Str(ProcLine(0))))
		Return .F.
	Endif


	DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	oDlg:lMaximized := .T.

	//oPanel1 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,35,.T.,.T. )
	//oPanel1:Align := CONTROL_ALIGN_TOP

	oPanel2 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,40,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel3 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,200,60,.T.,.T. )
	oPanel3:Align := CONTROL_ALIGN_BOTTOM

	@ 005,005 LISTBOX oSC9 VAR cSc9 Fields HEADER ;
		" ",; 				//  1
	" ",;   			//  2
	"Pedido",;          //  3
	"Status Wms",;		//  4
	"Nome Cliente",;    //  5
	"Cidade",;          //  6
	"Transportadora",;  //  7
	"Valor",;           //  8
	"Ordem Separação",; //  9
	"Carga",;  			//  10
	"Mensagens",;       //  11
	"Nº NF Gerado",;    //  12
	"R$ Pedido",;		//  13
	"Peso Kg";			//  14
	SIZE 200,200;
		ON DBLCLICK (stDblClick(lOnlyView)) OF oPanel2 PIXEL
	oSC9:nFreeze := 3
	oSC9:SetArray(aSC9)
	oSC9:bLine:={ ||{stStsSepar(),;
		Iif(aSC9[oSC9:nAT,02],oMarked,oNoMarked),;
		aSC9[oSC9:nAT,03],;
		aSC9[oSC9:nAT,04],;
		aSC9[oSC9:nAT,05],;
		aSC9[oSC9:nAT,06],;
		aSC9[oSC9:nAT,07],;
		aSC9[oSC9:nAT,08],;
		aSC9[oSC9:nAT,09],;
		aSC9[oSC9:nAT,10],;
		aSC9[oSC9:nAT,11],;
		aSC9[oSC9:nAT,12],;
		aSC9[oSC9:nAT,13],;
		aSC9[oSC9:nAT,14]}}

	oSC9:Align := CONTROL_ALIGN_ALLCLIENT

	oSC9:Refresh()

	oSC9:bHeaderClick := {|| cVarPesq := aSC9[oSC9:nAt,3],nColPos :=oSC9:ColPos,lSortOrd := !lSortOrd, aSort(aSC9,,,{|x,y| Iif(lSortOrd,x[nColPos] > y[nColPos],x[nColPos] < y[nColPos]) }),stVldPesC9()}

	@ 005,010 BITMAP oBmp RESNAME "BR_VERDE" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 005,020 SAY "- Separado Completo " of oPanel3 pixel
	@ 020,010 BITMAP oBmp RESNAME "BR_AMARELO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 020,020 SAY "- Pedido em Separação" of oPanel3 pixel
	@ 005,080 BITMAP oBmp RESNAME "BR_VERMELHO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 005,090 SAY "- A separar" of oPanel3 pixel
	@ 020,080 BITMAP oBmp RESNAME "BR_AZUL" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 020,090 SAY "- Separado com Divegência" of oPanel3 pixel
	@ 035,080 BITMAP oBmp RESNAME "BR_BRANCO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 035,090 SAY "- Cancelado no WMS" of oPanel3 pixel

	@ 005,160 SAY "Pesquisar Pedido Nº" of oPanel3 pixel
	@ 005,210 MSGET cVarPesq Valid stVldPesC9() of oPanel3 pixel

	@ 005,260 MsGet oTotPeso Var nTotPeso  Picture "@E 999,999.9999" Size 50,10  READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 018,260 MsGet oTotValor Var nTotValor Picture "@E 999,999,999.99" Size 50,10 READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 031,260 MsGet oTotPedidos Var nTotPedidos Picture "@E 999,999" Size 50,10 READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 006,315 Say "Kg" of oPanel3 Pixel
	@ 019,315 Say "Reais" of oPanel3 Pixel
	@ 032,315 Say "Pedidos" of oPanel3 Pixel

	If !lOnlyView
		@ 005,350 BUTTON "&Gerar Notas" of oPanel3 pixel SIZE 60,12 ACTION (lContinua	:= .T.,oDlg:End() ) When lAdmin .And. !lTransp
	Endif
	@ 005,420 BUTTON "&Cancela" of oPanel3 pixel SIZE 60,12 ACTION (oDlg:End() )

	If lAdmin
		@ 005,490 Button "Alterar Transp." of oPanel3 Pixel Size 60,12 Action sfAltInverte()
	Endif
	@ 005,560 Button "&Visualiza Pedido"  Of oPanel3 Pixel Size 60,13 Action sfVerPedido(aSC9[oSc9:nAt,nPxNumPed])

	For iX := 1 To Len(aSC9)
		If aSC9[iX,2]
			nTotPeso	+= aSC9[iX,14]
			nTotValor	+= aSC9[iX,13]
			nTotPedidos += 1
		Endif
	Next
	oTotPeso:Refresh()
	oTotValor:Refresh()
	oTotPedidos:Refresh()


	ACTIVATE MSDIALOG oDlg CENTERED

	If lContinua
		stExpSC9()
	Endif

	// Libera bloqueio da Tela
	//sfChekLock(.F.,"AGWMSA10"+cEmpAnt+cFilAnt)


Return .T.


/*/{Protheus.doc} stCriaArq
//Cria arquivo de trabalho
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return nRet , se houve erros
@type Static Function
/*/
Static Function stCriaArq()

	Local 	cQry 		:= ""
	Local 	nReg 		:= 0
	Local 	nStatus 	:= 0
	Local 	cSigTp		:= ""
	Local 	cStsWms		:= ""
	Local 	aRetWms		:= {"",0}
	Local 	cLogEnv		:= ""
	Local 	cLogRet		:= ""
	Local 	cRetStatus	:= ""
	Local   lAjustVol	:= .F. //Iif(__cUserId $ "002511",MsgNoYes("Refazer processo Volumes? Somente usar por pedido "),.F.)
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados

	Private	cLoteWMS	:= ""

	cQry := ""
	cQry += "SELECT C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUM(C9_PRCVEN*C9_QTDLIB) AS TOT , "
	cQry += "       SUM(C9_QTDLIB*B1_PESO) PESOPEDIDO "
	cQry += "       ,SUM(CASE WHEN C9_BLEST = '  ' THEN C9_PRCVEN*C9_QTDLIB ELSE 0 END) LIBERADO "
	cQry += "  FROM " + RetSqlName("SC9") + " SC9, " + RetSqlName("SB1") + " SB1, " + RetSqlName("SC5") + " SC5," + RetSqlName("SC6") + " SC6," + RetSqlName("SF4") + " SF4"
	cQry += " WHERE SB1.D_E_L_E_T_ = ' ' "
	cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
	cQry += "   AND B1_COD = C9_PRODUTO "
	cQry += "   AND B1_FILIAL = '"+xFilial("SB1") + "' "
	cQry += "   AND SF4.D_E_L_E_T_ =' ' "
	cQry += "   AND F4_ESTOQUE = 'S' "
	cQry += "   AND F4_CODIGO = C6_TES "
	cQry += "   AND F4_FILIAL = '" + xFilial("SF4") + "' "
	cQry += "   AND SC6.D_E_L_E_T_ = ' ' "
	cQry += "   AND C6_ITEM = C9_ITEM "
	cQry += "   AND C6_PRODUTO = C9_PRODUTO "
	cQry += "   AND C6_NUM = C9_PEDIDO "
	cQry += "   AND C6_FILIAL = '" + xFilial("SC6") +  "' "
	cQry += "   AND SC5.D_E_L_E_T_ =' ' "
	//cQry += "   AND C5_EMISSAO >= '20200701' "
	cQry += "   AND C5_EMISSAO >= '"+DTOS(Date()-GetNewPar("MVSPARK08D",120)) +"' " // Filtra somente pedidos a partir de 01/07/2020
	cQry += "   AND C5_NUM = C9_PEDIDO  "
	cQry += "   AND C5_FILIAL = '"+xFilial("SC5") + "' "
	cQry += "   AND SC9.D_E_L_E_T_ = ' ' "
	cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")

	If !lAjustVol
		cQry += "   AND C9_BLCRED = '  ' "
		cQry += "   AND C9_NFISCAL = '      ' "
		cQry += "   AND C9_SERIENF = '   ' "
	Endif
	cQry += "   AND C9_ORDSEP <> '  ' "
	cQry += "   AND C9_CARGA BETWEEN '" + cCargIni + "' AND '" + cCargFim + "'"
	cQry += "   AND C9_PEDIDO BETWEEN '" + cPedIni + "' AND '" + cPedFIm + "'"
	cQry += "   AND C9_CLIENTE BETWEEN '"+ cCliIni + "' AND '" + cCliFim + "' "
	cQry += "   AND C9_LOJA BETWEEN '" + cLojIni + "' AND '" + cLojFim + "' "
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
	cQry += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA "
	cQry += " ORDER BY C9_PEDIDO "

	TCQUERY cQry NEW ALIAS "QRP"

	Count to nReg

	dbselectarea("QRP")
	dbGotop()
	ProcRegua(nReg)
	While !Eof()

		IncProc("Processando Pedido Nº-> "+QRP->C9_PEDIDO)


		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+QRP->C9_PEDIDO)

		IF SC5->C5_TRANSP < cTranspIni .Or. SC5->C5_TRANSP > cTranspFim
			dbSelectArea("QRP")
			dbSkip()
			Loop
		Endif


		// Efetua ajuste da codificação do campo C6_ITEM/C9_ITEM para evitar erros de faturamento
		sfAjustItem(QRP->C9_PEDIDO)



		If SC5->C5_TIPO $ "D#B"
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Else
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Endif

		Dbselectarea("SA4")
		Dbsetorder(1)
		Dbseek(xFilial("SA4")+SC5->C5_TRANSP)

		nStatus	:= 1	// Vermelho


		// Se todos os itens já foram exportados
		cStsWms		:= ""
		If !Empty(QRP->C9_ORDSEP)
			// Parametro lGetFull força a consulta completa pelo Webservice, caso contrário filtra na CB7 apenas o que ainda não está como separado
			U_AGWMSA09((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),@cStsWms,lExibeConc/*lExibeItens*/,/*lFinishOrder*/,/*xOutLoteQte*/,.T./*lGetFull*/)
			//cInCB7ORDSEP,cRetStatus,lExibeItens,lFinishOrder,xOutLoteQte,lGetFull	)
		Endif

		If Substr(cStsWms,1,3) == "000"
			cRetStatus	:= "000-Bruto (ainda não pode ser separado, o WMS não selecionou os estoques)"
		ElseIf Substr(cStsWms,1,3) == "300"
			cRetStatus 	:= "300-Modificável (pode ser separado)"
		ElseIf Substr(cStsWms,1,3) == "500"
			cRetStatus	:= "500-Iniciado (começou a separação)"
			nStatus		:= 3
		ElseIf Substr(cStsWms,1,3)  == "550"
			cRetStatus	:= "550-Pendente"
			nStatus		:= 3
		ElseIf Substr(cStsWms,1,3) == "600"
			cRetStatus	:= "600-Coletado (Totalmente Separado)"
			// Efetua o ajuste do
			//U_AGWMSA12((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),QRP->C9_PEDIDO,,lAjustVol)
			nStatus	:= 3

			// Verifica se todos os itens foram liberados ou não
			cQry := ""
			cQry += "SELECT SUM(C9_PRCVEN*C9_QTDLIB) AS TOT1 "
			cQry += "       ,SUM(CASE WHEN C9_BLEST = '  ' AND C9_ORDSEP <> ' ' THEN C9_PRCVEN*C9_QTDLIB ELSE 0 END) LIBERADO1 "
			cQry += "  FROM " + RetSqlName("SC9") + " SC9 "
			cQry += " WHERE SC9.D_E_L_E_T_ = ' ' "
			cQry += "   AND C9_BLCRED = '  ' "
			cQry += "   AND C9_BLEST = ' ' "
			cQry += "   AND C9_NFISCAL = '      ' "
			cQry += "   AND C9_SERIENF = '   ' "
			cQry += "   AND C9_PEDIDO = '" + QRP->C9_PEDIDO + "' "
			cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "

			TCQUERY cQry NEW ALIAS "QRF"


			If QRF->LIBERADO1 < QRF->TOT1
				nStatus := 4
			Endif
			QRF->(DbCloseArea())

		ElseIf Substr(cStsWms,1,3) == "700"
			// Verifica acesso exclusivo
			If !sfChekLock(.T.,"AGWMSA10_"+QRP->C9_PEDIDO)
				// Libera o acesso ao pedido
				sfChekLock(.F.,"AGWMSA10_"+QRP->C9_PEDIDO)

				dbSelectArea("QRP")
				dbSkip()
				Loop
			Endif


			U_AGWMSA12((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),QRP->C9_PEDIDO,,lAjustVol)

			// Libera o acesso ao pedido
			sfChekLock(.F.,"AGWMSA10_"+QRP->C9_PEDIDO)

			nStatus	:= 2
			cRetStatus	:= "700-Finalizado (foi feito o expedir)"
		ElseIF Substr(cStsWms,1,3)== "800"
			cRetStatus	:= "800-Cancelado"
			nStatus		:= 6
		Else
			dbSelectArea("QRP")
			dbSkip()
			Loop
		Endif

		// Filtra por Status
		If Substr(cFilStats,1,3) <> "xxx"
			If Substr(cStsWms,1,3)  <> Substr(cFilStats,1,3)
				dbSelectArea("QRP")
				dbSkip()
				Loop
			Endif
		Endif

		// Reposiciona no pedido
		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+QRP->C9_PEDIDO)
		// Verifica se o pedido ficou sem informação de Volumes
		If Substr(cStsWms,1,3) >= "700" .And. Empty(SC5->C5_VOLUME1)
			If !MsgNoYes("Pedido " + SC5->C5_NUM + " não tem informação de número de volumes. Deseja habilitar o pedido mesmo assim para faturamento? ******** PODERÃO HAVER PROBLEMAS NA EXPEDIÇÃO SE FOR FORÇADO O FATURAMENTO **********",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				nStatus	:= 3
			Endif
		Endif

		cLogEnv	:= ""

		//nStatus := 2
		AAdd( aSC9, { 	nStatus,;					// 1 Legenda
		.F.,;									// 2 Falso
		QRP->C9_PEDIDO,;						// 3 Pedido
		cStsWms,;                               // 4
		QRP->C9_CLIENTE+"/"+QRP->C9_LOJA +" - "+ Iif(SC5->C5_TIPO$"D#B",SA2->A2_NREDUZ,SA1->A1_NREDUZ),;	// 5 Codigo/Loja Nome Cliente
		Iif(SC5->C5_TIPO$"D#B",SA2->A2_MUN,SA1->A1_MUN),;							// 6 Cidade
		cSigTp+"-"+SC5->C5_TRANSP+" - "+SA4->A4_NREDUZ,;  	// 7 Transportadora
		Transform(QRP->TOT,"@E 99,999,999.99"),;// 8 Total Pedido
		QRP->C9_ORDSEP,;						// 9  Envio
		QRP->C9_CARGA,;							// 10 - Carga
		' ',;					 			    // 11 -
		'         ',;							// 12 Número de Nota para Controle do ListBox
		QRP->TOT,;                              // 13 Valor Pedido
		QRP->PESOPEDIDO})						// 14 Peso

		dbSelectArea("QRP")
		dbSkip()
	Enddo

	QRP->(DbCloseArea())
	ProcRegua(1)
	IncProc("Finalizando...")

Return


/*/{Protheus.doc} stStsSepar
//Legenda de pedidos
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Objeto , Cor da legenda
@type Static Function
/*/
Static Function stStsSepar()

	Local	nRet := 1

	If aSC9[oSc9:nAt,1] == 1
		nRet	:= oVermelho
	ElseIf	aSC9[oSc9:nAt,1] == 2
		nRet	:= oVerde
	ElseIf	aSC9[oSc9:nAt,1] == 3
		nRet	:= oAmarelo
	ElseIf aSC9[oSC9:nAt,1] == 4
		nRet	:= oAzul
	ElseIf aSC9[oSC9:nAt,1] == 6
		nRet	:= oBranco
	EndIf

Return nRet



/*/{Protheus.doc} stVldPesC9
//Pesquisa pedido na tela
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function stVldPesC9()

	Local nAscan := Ascan(aSC9,{|x|x[3]==cVarPesq})

	If nAscan <=0
		nAscan	:= 1
	Endif
	oSC9:nAT 	:= nAscan
	cVarPesq	:= space(06)
	oSC9:Refresh()
	oSC9:SetFocus()

Return


/*/{Protheus.doc} stDblClick
//Função do Dublo clique
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@param lOnlyView, logical, descricao
@type Static Function
/*/
Static Function stDblClick(lOnlyView)

	Local	iX

	If lOnlyView
		Return
	Endif

	If !lTransp
		If  aSC9[oSc9:nAt,1] == 1
			MsgAlert("Não é permitido faturar pedido que ainda não tenha sido enviado para separação.","Pedido não separado!!")
			Return
		ElseIf aSC9[oSc9:nAt,1] == 3
			MsgAlert("Não é permitido faturar pedido que ainda não tenha sido conferido.","Pedido não conferido!")
			Return
		ElseIf	aSC9[oSc9:nAt,1] == 6
			MsgAlert("Não é permitido faturar pedido que foi cancelado no WMS.","Pedido cancelado no WMS!")
			Return
		ElseIf	aSC9[oSc9:nAt,1] == 4
			If !MsgYesNo("Pedido com divergência de separação. Verifique se há problema de saldos por lote. Deseja continuar mesmo assim?","Pedido com divergência de quantidade!")
				Return
			Endif
		Endif
		aSC9[oSc9:nAt,2] := Iif(!aSC9[oSc9:nAt,2] .And. aSC9[oSc9:nAt,1]>=1 ,.T., .F.)

	Else
		aSC9[oSc9:nAt,2] := Iif(!aSC9[oSc9:nAt,2]  ,.T., .F.)

	Endif
	nTotPeso	:= 0
	nTotValor	:= 0
	nTotPedidos	:= 0


	For iX := 1 To Len(aSC9)
		If aSC9[iX,2]
			nTotPeso	+= aSC9[iX,14]
			nTotValor	+= aSC9[iX,13]
			nTotPedidos += 1
		Endif
	Next
	oTotPeso:Refresh()
	oTotValor:Refresh()
	oTotPedidos:Refresh()


Return


/*/{Protheus.doc} sfVerPedido
// Visualiza pedido de venda
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@param cInPedido, characters, descricao
@type Static Function
/*/
Static Function sfVerPedido(cInPedido)

	Local		aAreaOld	:= GetArea()
	Local		iSet
	Private	ALTERA		:= .F.
	Private	INCLUI		:= .F.

	DbSelectArea("SC5")
	DbSetOrder(1)

	If DbSeek(xFilial("SC5")+cInPedido)
		MATA410(/*xAutoCab*/,/*xAutoItens*/,2/*nOpcAuto*/,/*lSimulacao*/,"A410Visual"/*cRotina*/,/*cCodCli*/,/*cLoja*/)
	Endif

	RestArea(aAreaOld)

Return

/*/{Protheus.doc} stExpSC9
// Função para faturar os pedidos selecionados
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Fnction
/*/
Static Function stExpSC9()
Local cSerie:=' '
Local cNota:=' '
	Local 	lContinua	:= .F.
	Local 	cQry 		:= ""
	Local 	x			:= 1
	Local 	cNumNota  	:= Space(TamSX3("F2_DOC")[1])
	Local 	iZ
	Local iW :=0
	Local	aRetFat		:= {}
	Private cNfFats		:= ""
	Private aNFGerada	:= {}

	//verifica se existem pedidos marcados para continuar
	For x := 1 To Len(aSC9)
		If aSC9[x,2]
			lContinua  := .T.
			Exit
		Endif
	Next

	// Executa uma pergunta para garantir uma opção abortar o processo
	If !MsgYesNo("Deseja realmente gerar Nota Fiscal dos pedidos pedidos selecionados?")
		Return
	Endif

	If lContinua

		For x := 1 To Len(aSC9)
			If 	aSC9[x,2]
				// Verifica acesso exclusivo
				If !sfChekLock(.T.,"AGWMSA10_"+aSC9[x,3])
					// Libera o acesso ao pedido
					sfChekLock(.F.,"AGWMSA10_"+aSC9[x,3])

					dbSelectArea("QRP")
					dbSkip()
					Loop
				Endif


				// Envia pedido para Vertical e Coletor
				MsAguarde({|| aRetFat:= stGravaF2(aSC9[x,3],aSC9[x,9])   },  "Aguarde!","Gerando Notas...  Pedido: "+ aSC9[x,3])
				//aRetFat		:= stGravaF2(aSC9[x,3],aSC9[x,9])  // 1-Nota+serie 2-Pedido 3-T/F se gera pedido remessa
				// Libera o acesso ao pedido
				sfChekLock(.F.,"AGWMSA10_"+aSC9[x,3])

			Endif
		Next
		LenNF		:= Len(aNFGerada)

		If LenNF > 0
			For iW := 1 To Len(aNFGerada)

				cSerie	:=  aNFGerada[iW, 1]
				cNota	:= 	aNFGerada[iW, 2]

				cNfFats 	+= cNota + " / "
			Next iW

			sfM460FIM(aNFGerada[1, 2]/*cNotaIni*/,aNFGerada[LenNF, 2]/*cNotaFim*/,aNFGerada[1, 1]/*cInSerie*/)
			//sfM460FIM(cNota,cSerie,aNFGerada[iW,4],lExterna,@cOutChvNfe)
			Aviso("Geração de Notas!","As seguintes notas foram geradas: "+CRLF+CRLF+cNfFats,{"Ok"},3)
		Endif
		VarInfo("aNfGerada",aNfGerada)
	Else
		MsgAlert("Não houveram pedidos selecionados para exportação! ","Atenção.")
	Endif


Return

/*/{Protheus.doc} AGWMSFAT
Função para acionamento de faturamento externo por Webservices
@type function
@version
@author Marcelo Alberto Lauschner
@since 31/07/2020
@param lSetEnv, logical, param_description
@param cInEmp, character, param_description
@param cInFil, character, param_description
@param cInPed, character, param_description
@param cInOrdSep, character, param_description
@return return_type, return_description
/*/
User Function AGWMSFAT(lSetEnv,cInEmp,cInFil,cInPed,cInOrdSep,cInRefatur,cReturn)
	Local 	aOpenTable 		:= {"SD2","SD3","SD1","SB1","SA1","SF2","SF3","SFT","CD2","CDA"}
	Private aNFGerada		:= {}

	Default cInRefatur := .F.

	If lSetEnv
		RPCSetType(3)
		lRet := RPCSetEnv(cInEmp,cInFil, ,,"FAT",,aOpenTable) // Abre todas as tabelas.
		if !lRet
			Return aNFGerada
		endif
		//Prepare Environment Empresa "01" Filial "0101" Modulo "FAT" FUNNAME "INTSPK"
	Endif

	u_UpdSPKSC9(.F. /*lAuto*/, cInPed /*cInPedido*/, cInOrdSep/*cInOrdSep*/, cInRefatur /*cInRefatur*/)  //Libera pedido de acordo com os dados de integração.
	aNFGerada := stGravaF2(cInPed,cInOrdSep,.T./*lExterna*/)

	if len(aNFGerada) == 0
		Return aNFGerada
	Endif

	sfM460Fim(aNFGerada[1,2],aNFGerada[len(aNFGerada),2],aNFGerada[1,1],.t./*lExterna*/,@cReturn)
	//Ajusta empenhos fhelfer 08/04/2021
	sfLimpaEmpenhos(aNFGerada[1,2])

	if lSetEnv
		RpcClearEnv()
	endif
Return aNFGerada

/*/{Protheus.doc} stGravaF2
(Gerar nota Fiscal a partir do pedido informado)
@author MarceloLauschner
@since 18/09/2009
@version 1.0
@param cPedFat - Numero do Pedido de Venda
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function stGravaF2(cPedFat,cOrdSep,lExterna)

	Local 	cQry 			:= ""
	Local 	nReg 			:= 0
	Local 	cNota			:= ""
	Local	cNfBon			:= ""
	Local 	cSerie			:= Padr(GetMv("MVSPARKSER"),TamSX3("F2_SERIE")[1])
	Local 	cLogUser		:= __cUserId + '/' + cUserName
	Local 	cNumeTran		:= ""
	Local	cNewPedRem		:= ""
	Local	lContOnLine		:= .F.
	Local	lExistRem		:= .F.
	Local	aRegSC9PedRem	:= {}

	Local	nItemNf 		:= a460NumIt(cSerie)
	Local 	cOutChvNfe		:= ""
	Private aPvlNfs 		:= {}
	Private aPvlBon			:= {}
	Private aPvlSer3		:= {}

	Private lMsHelpAuto 	:= .T.
	Private lMsErroAuto 	:= .F.
	Default lFatRemessa	:= .F.

	//Felipe Helfer
	dbSelectArea("SD1")
	dbSetOrder(1)            
	dbGoBottom()

	dbSelectArea("SD2")
	dbSetOrder(1)            
	dbGoBottom()

	dbSelectArea("SD3")
	dbSetOrder(1)            
	dbGoBottom()
	//Posicionar no ultimo registro para acertar MV_DOCSEQ


	cQry := ""
	cQry += "SELECT C9_PEDIDO,C9_ITEM,C9_PRODUTO,C9_QTDLIB,C9_SEQUEN "
	cQry += "  FROM " + RetSqlName("SC9")
	cQry += " WHERE D_E_L_E_T_ = ' ' "
	cQry += "   AND C9_NFISCAL = '      ' "
	cQry += "   AND C9_BLEST = '  ' "
	cQry += "   AND C9_BLCRED = '  ' "
	
	cQry += "   AND C9_ORDSEP = '" + SubStr(cOrdSep, 5, 6) + "' "
	cQry += "   AND C9_PEDIDO =  '" +cPedFat+"' "
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") + "' "
	cQry += " ORDER BY C9_PEDIDO, C9_ITEM, C9_SEQUEN "

	TCQUERY cQry NEW ALIAS "QRYC9"

	Count to nReg

	dbSelectArea("QRYC9")
	dbGoTop()
	ProcREgua(nReg)
	While !Eof()
		if !lExterna
			IncProc("Processando pedido -> "+cPedFat+" item -> "+QRYC9->C9_ITEM+" - "+QRYC9->C9_PRODUTO)
		else
			//ConOut("Processando pedido -> "+cPedFat+" item -> "+QRYC9->C9_ITEM+" - "+QRYC9->C9_PRODUTO)
		endif

		DbSelectArea ("SC9")
		DbSetOrder(1)
		If DbSeek(xfilial("SC9")+QRYC9->C9_PEDIDO+QRYC9->C9_ITEM+QRYC9->C9_SEQUEN+QRYC9->C9_PRODUTO)
			// Tiro o Controle de WMS
			RecLock("SC9",.F.)
			SC9->C9_BLWMS	:= " "
			MsUnlock()

			// Cad. item do pedido de venda
			SC6->(DbSetOrder(1))
			SC6->(DbSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM) )     //FILIAL+NUMERO+ITEM

			cPedini := QRYC9->C9_PEDIDO
			//Cad. pedido de venda cab.
			SC5->(DbSetOrder(1))
			SC5->(DbSeek(xFilial("SC5")+SC9->C9_PEDIDO) )                  //FILIAL+NUMERO
			// Cad. item do pedido de venda
			SC6->(DbSetOrder(1))
			SC6->(DbSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM) )     //FILIAL+NUMERO+ITEM

			// Cad. Condicao de Pgto
			SE4->(DbSetOrder(1))
			SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG) )               //FILIAL+NUMERO+ITEM+PRODUTO
			// Cad. Produtos
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SC6->C6_PRODUTO) )                //FILIAL+PRODUTO
			// Cadastro Saldos Estoque
			SB2->(DbSetOrder(1))
			SB2->(DbSeek(xFilial("SB2")+SC6->C6_PRODUTO+SC6->C6_LOCAL) )  //FILIAL+PRODUTO+LOCAL
			// Cadastro TES
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )                   //FILIAL+CODIGO


			Aadd(aPvlNfs,{SC6->C6_NUM,;
				SC6->C6_ITEM,;
				SC9->C9_SEQUEN,;
				SC9->C9_QTDLIB,;
				SC6->C6_PRCVEN,;
				SC6->C6_PRODUTO,;
				.F.,;
				SC9->(RecNo()),;
				SC5->(RecNo()),;
				SC6->(RecNo()),;
				SE4->(RecNo()),;
				SB1->(RecNo()),;
				SB2->(RecNo()),;
				SF4->(RecNo()),;
				sb2->B2_LOCAL,;
				0,;
				SC9->C9_QTDLIB2})
		Else
			//MsgAlert("Item não encontrado na liberacao do pedido - "+QRYC9->C9_PEDIDO+"-"+QRYC9->C9_ITEM,ProcName(0)+"."+ Alltrim(Str(ProcLine(0)))+" Sem registros!")
			Return
		EndIF

		// Verifica se chegou no limite de itens por nota - efetua a quebra
		If ( Len(aPvlNfs) >= nItemNf )
			Pergunte("MT460A",.F.)
			cNota   := MaPvlNfs(aPvlNfs,cSerie	, .F.      , .T.     , lContOnLine, .F.     , .F.     , 0      , 0          , .T.   , .F. )
		Endif

		Dbselectarea("QRYC9")
		Dbskip()
	Enddo

	QRYC9->(DbCloseArea())

	If Len(aPvlNfs) > 0
		Pergunte("MT460A",.F.)
		cNota   := MaPvlNfs(aPvlNfs,cSerie	, .F.      , .T.     , lContOnLine, .F.     , .F.     , 0      , 0          , .T.   , .F. )
		//cNota := MaPvlNfs(aPvlNfs,cSerie  ,lMostraCtb,lAglutCtb,lCtbOnLine  ,lCtbCusto,lReajusta,nCalAcrs,nArredPrcLis,lAtuSA7,lECF,cembexp)
		Aadd(aNFGerada,{Padr(cSerie,TamSx3("F2_SERIE")[1]),Padr(cNota,TamSx3("F2_DOC")[1]),"",cPedFat})
	Endif

	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+cPedFat)


Return aNFGerada



/*/{Protheus.doc} M460FIM
//Ponto de entrada ao finalizar a emissão de nota de Saída
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type User Function
/*/
Static Function sfM460FIM(cNotaIni,cNotaFim,cInSerie,lExterna,cReturn)

	Local	aAreaOld	:= GetArea()
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
	Local 	lOkReturn	:=	.T.
	Local   iX
	//Private cStrNota	:= cNota
	//Private cStrSerie	:= cSerie
	Private dDtEmissao	:= dDataBase

	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		RestArea(aAreaOld)
		Return lOkReturn
	Endif

	// Verifica no parâmetro MVSPARKFI se a
	If !(cFilAnt $ cFilExeWms)
		//Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return lOkReturn
	Endif

	DbSelectArea("SF2")
	DbSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	DbSeek(xFilial("SF2")+cNotaIni+cInSerie)

	dDtEmissao	:= SF2->F2_EMISSAO

	if !lexterna
		//ConOut("Transmitindo NFS de:"+ cNotaIni + " Até " + cNotaFim + "as "+ time())
		if !lexterna
			MsAguarde({|| AutoNfeEnv(/*cEmpresa*/,/*cFilProc*/,/*cWait*/,/*cOpc*/,cInSerie,cNotaIni,cNotaFim) },  "Aguarde!","Transmitindo Nf "+ cNota)
		else
			AutoNfeEnv(/*cEmpresa*/,/*cFilProc*/,/*cWait*/,/*cOpc*/,cInSerie,cNotaIni,cNotaFim)
		endif
		sfTransNFe()

		SpedNFe6Mnt(cSerie				,cNotaIni				,cNotaFim				, lCTe			, lMDFe	, cModel,lTMS, 	,lAutoColab,lExibTela,lUsaColab)

		SpedNFe6Mnt( cInSerie/*cSerie*/,cNotaIni/*cNotaIni*/,cNotaFim/*cNotaFim*/,.T. /*lCTe*/	,		,		,		,	.T.	  /*lAutoColab*/ ,.F.)
		//SpedNFe6Mnt( aSC9[oSC9:nAt,13]/*cSerie*/,aSC9[oSC9:nAt,3]/*cNotaIni*/,aSC9[oSC9:nAt,3]/*cNotaFim*/,.T. /*lCTe*/)
	endif
	//For iX := 1 To 10
	//	If Empty(SF2->F2_CHVNFE)
	//		Sleep(15000)// Espera 15 segundos
	//		//SpedNFe6Mnt(cSerie				,cNotaIni				,cNotaFim				, lCTe			, lMDFe	, cModel,lTMS, 	,lAutoColab,lExibTela,lUsaColab)
	//			SpedNFe6Mnt( SF2->F2_SERIE/*cSerie*/,SF2->F2_DOC/*cNotaIni*/,SF2->F2_DOC/*cNotaFim*/,.T. /*lCTe*/	,		,		,		,		  ,.F.)
	//		Else
	//			Exit
	//		Endif
	//	Next


	// Imprime a nota
	//sfImpDanfe(cNotaIni,cNotaFim,cInSerie,lExterna,@cReturn)

	RestArea(aAreaOld)

Return lOkReturn

/*/{Protheus.doc} sfTransNFe
Função que faz a transmissão da nota para o TSS
@type function
@version
@author Marcelo Alberto Lauschner
@since 02/08/2020
@return return_type, return_description
/*/
Static Function sfTransNFe()

	Local	lRetTrans	:= .T.
	Local	iX
	//Local	cIdEnt		:= StaticCall(SPEDNFE,GetIdEnt)
	Local	cIdEnt		:= u_GetIdEnt()
	Local	cAmbiente
	Local	cModalidade
	Local	cVersao
	Local	lOk			:= .F.
	Local	lEnd		:= .F.
	Local	cError		:= ""
	Local	cModelo		:= "55"
	Local	cErrorTrans	:= ""


	cAmbiente	:= getCfgAmbiente(@cError, cIdEnt, cModelo)

	if( !empty(cAmbiente))

		cModalidade := getCfgModalidade(@cError, cIdEnt, cModelo)

		if( !empty(cModalidade) )
			cVersao		:= getCfgVersao(@cError, cIdEnt, cModelo)

			lOk := !empty(cVersao)

		endif
	endif

	//Function SpedNFeTrf(cAlias,cSerie,cNotaIni,cNotaFim,cIDEnt,cAmbiente,
	//cModalidade,cVersao,lEnd,lCte,lAuto)

	//Function SpedNFeRe2(cSerie,cNotaIni,cNotaFim,lCTe,lRetorno)
	//AutoNfeEnv(/*cEmpresa*/,/*cFilProc*/,/*cWait*/,/*cOpc*/,SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_DOC)

	cRetorno := SpedNFeTrf("SF2",;
		SF2->F2_SERIE/*cSerie*/,;
		SF2->F2_DOC/*cNotaIni*/,;
		SF2->F2_DOC/*cNotaFim*/,;
		cIdEnt,;
		cAmbiente,;
		cModalidade,;
		cVersao,;
		@lEnd,;
		.F./*lCte*/,;
		.T.)

	If !("Você concluiu com sucesso a transmissão do Protheus para o TOTVS Services SPED." $ cRetorno)
		cErrorTrans	+= cRetorno
	Endif

	If !Empty(cErrorTrans) .and. !lExterna
		MsgAlert("Transmissão com problemas." + cErrorTrans,"Transmissão Sefaz!",ProcName(0) + "."  + Alltrim(Str(ProcLine(0))))
	Endif

Return

/*/{Protheus.doc} sfImpDanfe
Rotina para impressão da Danfe
@type function
@version
@author Marcelo Alberto Lauschner
@since 27/06/2020
@param cNumNota, character, param_description
@param cSerie, character, param_description
@return return_type, return_description
/*/
USER Function sfImpDanfe(cNotaIni,cNotaFim,cInSerie,lExterna,creturn)
    //Local	cIdEnt	:=	StaticCall(SPEDNFE,GetIdEnt)
	Local	cIdEnt	:=	u_GetIdEnt()

	cPerg := "NFSIGW"
	cPerg :=  PADR(cPerg,Len(SX1->X1_GRUPO))

	U_GravaSX1(cPerg,"01",cNotaIni)
	U_GravaSX1(cPerg,"02",cNotaFim)
	U_GravaSX1(cPerg,"03",cInSerie)
	U_GravaSX1(cPerg,"04",2)
	U_GravaSX1(cPerg,"05",2)
	U_GravaSX1(cPerg,"06",2)
	U_GravaSX1(cPerg,"07",SF2->F2_EMISSAO)
	U_GravaSX1(cPerg,"08",SF2->F2_EMISSAO)

	U_GravaSX1("NFSIGW","01",cNotaIni)

	if !lExterna
		oPrintSetup	:= FWPrintSetup():New(0,"Impressão de DAnfe")
		oPrintSetup:aOptions[PD_DESTINATION]    := AMB_CLIENT
		oPrintSetup:aOptions[PD_PRINTTYPE]	 	:= IMP_SPOOL
		oPrintSetup:aOptions[PD_ORIENTATION]	:= PORTRAIT
		oPrintSetup:aOptions[PD_PAPERSIZE]		:= DMPAPER_A4
		oPrintSetup:aOptions[PD_PREVIEW]		:= .T.
		//			oPrintSetup:aOptions[PD_VALUETYPE]		:= "PDF_Printer"
		oPrintSetup:aOptions[PD_MARGIN]			:= {60,60,60,60}
		//#DEFINE PD_MARGIN				7


		oDanfe 	:= FWMSPrinter():New("DANFE_"+cIdEnt+DTOS(dDataBase)+Alltrim(Str(Randomize(1,10000))),;
			oPrintSetup:aOptions[PD_PRINTTYPE]/*nDevice*/,if(lExterna,.T.,.F.)/*lAdjustToLegacy]*/;
			,/*cPathInServer*/,if(lExterna,.T.,.F.)/*lDisabeSetup*/,.T./*lTReport*/,@oPrintSetup,;
			oPrintSetup:aOptions[PD_VALUETYPE]/*cPrinter*/,.F./*lServer*/, /*lPDFAsPNG*/,;
								 /*lRaw*/, /*lViewPDF*/, Val(oPrintSetup:cQtdCopia)/*nQtdCopy*/)
			oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
		oDanfe:SetPortrait()
		oDanfe:SetPaperSize(DMPAPER_A4)
		oDanfe:SetMargin(60,60,60,60)
		oDanfe:cPathPDF := "D:\TOTVS\TOTVS_25\Protheus_data\temp"
		oDanfe:lServer := oPrintSetup:GetProperty(PD_DESTINATION)==AMB_SERVER
		oDanfe:Setup()


		If oDanfe:nDevice == IMP_PDF
			oPrintSetup:aOptions[PD_PRINTTYPE]	:= oDanfe:nDevice
			oPrintSetup:aOptions[PD_VALUETYPE]	:= oDanfe:cPathPDF
		ElseIf oDanfe:nDevice == IMP_SPOOL
			oPrintSetup:aOptions[PD_VALUETYPE]	:= oDanfe:cPrinter
		Endif

		cArqDel	:= Alltrim(oDanfe:cFilePrint)
		FreeObj(oDanfe)
		oDanfe := Nil
		fErase(cArqDel)
		oDanfe 	:= FWMSPrinter():New("DANFE_"+cIdEnt+DTOS(dDataBase)+Alltrim(Str(Randomize(1,10000))),;
			oPrintSetup:aOptions[PD_PRINTTYPE]/*nDevice*/,if(lExterna,.T.,.F.)/*lAdjustToLegacy]*/,;
				/*cPathInServer*/,if(lExterna,.T.,.F.)/*lDisabeSetup*/,.F./*lTReport*/,@oPrintSetup,;
			oPrintSetup:aOptions[PD_VALUETYPE]/*cPrinter*/,.F./*lServer*/)
		oDanfe:setCopies(Val(oPrintSetup:cQtdCopia))

		If oPrintSetup:aOptions[PD_VALUETYPE] == Nil
			RestArea(aAreaOld)
			Return
		Endif
	Else
		oDanfe 	:= FWMSPrinter():New("DANFE_"+dtos(ddatabase)+alltrim(cInSerie)+alltrim(cNotaIni),IMP_PDF/*nDevice*/,.F./*lAdjustToLegacy]*/,/*cPathInServer*/,if(lExterna,.T.,.F.)/*lDisabeSetup*/,.F./*lTReport*/,,/*cPrinter*/,.T./*lServer*/,.T.,,.F.)
		oDanfe:setCopies(1)  //cArquivo, IMP_PDF, .F., '', .T., .F., , , .T., .T., , .F.
		oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
		oDanfe:SetPortrait()
		oDanfe:SetPaperSize(DMPAPER_A4)
		oDanfe:SetMargin(60,60,60,60)
		oDanfe:cPathPDF := "/temp/" // Caso seja utilizada impressão em IMP_PDF
	Endif


	IF !lExterna
		U_PrtNfeSef(cIdEnt,,,oDanfe,oPrintSetup)
	else
		U_PrtNfeSef(cIdEnt,,,oDanfe,nil,@cReturn)
	Endif
Return

/*/{Protheus.doc} sfChekLock
(long_description)
@type function
@author Marcelo Alberto Lauschner
@since 13/03/2017
@version 1.0
@return logico
@example
(examples)
@see (links_or_references)
/*/
Static Function sfChekLock(lLock,cKeyLock)

	Local	nTentativas	:= 0

	If lLock
		While !LockByName(cKeyLock,.F.,.F.,.T.)
			MsAguarde({|| Sleep(1000) }, "Semaforo de processamento... tentativa "+ALLTRIM(STR(nTentativas)), "Aguarde, rotina em uso por outro usuário.")
			nTentativas++

			If nTentativas > 10
				If MsgYesNo("Não foi possível acesso exclusivo para rotina de envio de pedidos. Deseja tentar novamente ?")

					// Se for o Administrador força a liberação do bloqueio
					If RetCodUsr() $ "000540#"+GetNewPar("MVSPARKIFD","000000")
						UnLockByName(cKeyLock,.F.,.F.,.T.)
						Return .T.
					Endif

					nTentativas := 0
					Loop
				Else
					Return(.F.)
				EndIf
			EndIf
		EndDo

	Else
		UnLockByName(cKeyLock,.F.,.F.,.T.)
	Endif

Return .T.


/*/{Protheus.doc} sfAltInverte
//Ajuste de Transportadoras em lote, alterando diversos pedidos de uma vez
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfAltInverte()

	Local	cTransp		:= Space(6)
	Local 	cVeicul		:= Space(6)
	Local	lContinua	:= .F.
	Local	x
	Local	oPanelc
	Local	oPerg

	If lTransp

		lTransp	:= .F.

		DEFINE MSDIALOG oPerg FROM 001,001 TO 150,350 OF oMainWnd PIXEL TITLE OemToAnsi("Defina a transportadora para os pedidos Selecionados")

		oPanelc := TPanel():New(0,0,'',oPerg, oPerg:oFont, .T., .T.,, ,200,40,.T.,.T. )
		oPanelc:Align := CONTROL_ALIGN_ALLCLIENT

		@ 010,020 SAY "Transportadora" of oPanelc pixel
		@ 009,085 MSGET cTransp F3 "SA4" of oPanelc Pixel

		@ 025,020 SAY "Veículo" of oPanelc pixel
		@ 024,085 MSGET cVeicul F3 "DA3" of oPanelc Pixel

		ACTIVATE MSDIALOG oPerg ON INIT EnchoiceBar(oPerg,{|| lContinua	:= .T. /*true*/,oPerg:End()},{|| oPerg:End()},,) CENTERED

		//verifica se existem pedidos marcados para continuar
		If !lContinua
			For x := 1 To Len(aSC9)
				aSC9[x,2]	:= .F.
			Next

			Return
		Endif

		// Executa uma pergunta para garantir uma opção abortar o processo
		If !MsgYesNo("Deseja realmente alterar a transportadora/Veículo dos pedidos pedidos selecionados?")
			Return
		Endif


		Dbselectarea("SA4")
		Dbsetorder(1)
		Dbseek(xFilial("SA4")+cTransp)

		For x := 1 To Len(aSC9)
			If 	aSC9[x,2]
				DbSelectArea("SC5")
				DbSetOrder(1)
				If DbSeek(xFilial("SC5")+aSC9[x,nPxNumPed])
					cAlte := "Transportadora de: " + SC5->C5_TRANSP + " para: " +cTransp
					RecLock("SC5",.F.)
					SC5->C5_TRANSP	:= cTransp
					SC5->C5_VEICULO	:= cVeicul
					MsUnlock()

					aSC9[x,nPxTransp]	:= SC5->C5_TRANSP+" - "+SA4->A4_NREDUZ + " / " + cVeicul
					aSC9[x,2]	:= .F.
				Endif
			Endif
		Next

		nTotPeso	:= 0
		nTotValor	:= 0
		nTotPedidos	:= 0

		oTotPeso:Refresh()
		oTotValor:Refresh()
		oTotPedidos:Refresh()

	Else
		If !MsgYesNo("Deseja usar a tela somente para alterar transportadora dos pedidos que você irá marcar?","Alterar transportadora")
			Return
		Endif
		lTransp	:= .T.
	Endif


Return


/*/{Protheus.doc} sfAjustItem
Função para ajustar o campo C6_ITEM/C9_ITEM nos casos em que o valor é 00 devido limite da função SOMA1()
@type function
@version
@author Marcelo Alberto Lauschner
@since 27/06/2020
@param cInPed, character, param_description
@return return_type, return_description
/*/
Static Function sfAjustItem(cInPed)

	Local 	cNewItem		:= "00"
	Local	aNewCrt			:= {"{","}","[","]","#","$","@","*","-","+","/","\","!","|"}
	Local   aCrtAlfa		:= {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z","1","2","3","4","5","6","7","8","9","0"}
	Local   nZ1				:= 1
	Local   nZ2				:= 1
	Local   nX
	Local   aRecSC6			:= {}

	DbSelectArea("SC6")
	DbSetOrder(1)
	DbSeek(xFilial("SC6")+cInPed+"00")
	While SC6->(!Eof()) .And. SC6->(C6_FILIAL+C6_NUM+C6_ITEM) == xFilial("SC6")+cInPed+"00"

		If SC6->C6_ITEM == "00"
			Aadd(aRecSC6,SC6->(Recno()))
		Endif

		DbSelectArea("SC6")
		DbSkip()
	Enddo

	For nX := 1 To Len(aRecSC6)

		DbSelectArea("SC6")
		DbSetOrder(1)
		DbGoto(aRecSC6[nX])

		DbSelectArea("SC9")
		DbSetOrder(1) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED
		If DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
			While SC9->(!Eof()) .And. SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM) == xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM
				aAreaSC9	:= SC9->(GetArea())
				If SC9->C9_PRODUTO == SC6->C6_PRODUTO

					//If !MsgYesNo("Pedido:" + SC6->C6_NUM +  " PRODUTO " + SC6->C6_PRODUTO + " C6ITEM:" + SC6->C6_ITEM + " C9ITEM:" + SC9->C9_ITEM + " NOVO_ITEM:" +aNewCrt[nZ1] + aCrtAlfa[nZ2],"Continua?")
					//	Return
					//Endif

					RecLock("SC9",.F.)
					SC9->C9_ITEM 		:= aNewCrt[nZ1] + aCrtAlfa[nZ2]
					SC9->(MsUnlock())

					DbSelectArea("SC6")
					RecLock("SC6",.F.)
					SC6->C6_ITEM		:= aNewCrt[nZ1] + aCrtAlfa[nZ2]
					SC6->(MsUnlock())

					nZ2++

					If nZ2 >= Len(aCrtAlfa )
						nZ1++
						nZ2		:= 1
					Endif
				Endif

				//RestArea(aAreaSC9)
				DbSelectArea("SC9")
				DbSkip()
			Enddo
		Endif

	Next


Return


/*/{Protheus.doc} MLFATC07
//TODO Tela+Rotina Analise e liberação de estoques para faturament
@author Heitor do Santos - Melhoria - Marcelo Alberto Lauschner
@since 25/06/2012
@version 1.0
@return ${return}, ${return_description}
@param lOutOk, logical, descricao
@type function
/*/
Static Function sfConPed(cFil,cNum)

	Local oGetItens
	Local _Carga

	Private cCliente	:=""
	Private cCondPag	:=""
	Private cVend1		:=""
	Private cVend2		:=""

	Private oDlg := Nil

	Default	lOutOk		:= .T.


	_Carga	:=	sfPreenc(cFil,cNum,@lOutOk)

	// Vetor com elementos do Browse
	aCols :=_Carga[1]

	If Len(aCols)==0
		MsgInfo("Pedido sem liberacao ou faturado!")
		Return
	Endif

	DEFINE DIALOG oDlg TITLE "MLFATC07 - Status do Pedido" FROM 1,1 TO 560,1200 PIXEL		//DEFINE DIALOG oDlg TITLE "Documentos em espera" FROM 180,180 TO 550,700 PIXEL


	aHeader := {}
	// 			   01-Titulo	,02-Campo		,03-Picture					,04-Tamanho   				, 05-Decimal			, 06-Valid	, 07-Usado	, 08-Tipo		, 09-F3		, 10-Contexto	, 11-ComboBox	, 12-Relacao	, 13-When		, 14-Visual	, 15-Valid Usuario
	AADD(aHeader,{ " " 			,"IMG"   		,"@BMP"						,2							,0						,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Status"   	,"STATUS"   	,""							,20							,0	,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Item"   	,"ITEM"   		,""							,TamSx3("C6_ITEM")[1]		,TamSx3("C6_ITEM")[2]	,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Produto"    ,"C6_PRODUTO"  	,""							,15,TamSx3("C6_PRODUTO")[2]	,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Descrição"  ,"DESCRI" 		,""							,35	,TamSx3("C6_DESCRI")[2]	,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Qtd.Orig"  	,"QTDVEN" 		,PesqPict("SC6","C6_QTDVEN"),TamSx3("C6_QTDVEN")[1]		,TamSx3("C6_QTDVEN")[2]	,,"","N","", "","","","","V" } )
	AADD(aHeader,{ "Um"  		,"UM"   		,""							,TamSx3("C6_UM")[1]			,TamSx3("C6_UM")[2]		,"","","C","", "","","","","V" } )
	AADD(aHeader,{ "Saldo"  	,"SALDO" 		,PesqPict("SC6","C6_QTDVEN"),TamSx3("C6_QTDVEN")[1]		,TamSx3("C6_QTDVEN")[2]	,,"","N","", "","","","","V" } )
	AADD(aHeader,{ "Qtd.Lib"  	,"QTDLIB" 		,PesqPict("SC6","C6_QTDVEN") ,TamSx3("C6_QTDVEN")[1]	,TamSx3("C6_QTDVEN")[2]	,,"","N","", "","","","","V" } )
	AADD(aHeader,{ "Dt.Lib"  	,"DTLIB" 		,PesqPict("SC6","C5_EMISSAO") ,TamSx3("C5_EMISSAO")[1]	,TamSx3("C5_EMISSAO")[2]	,,"","D","", "","","","","V" } )

	cLinOk		:=	"AllwaysTrue"
	cTudoOk		:=	"AllwaysTrue"
	cFieldOk	:=	"AllwaysTrue"
	cSuperDel	:=	"AllwaysTrue"
	cDelOk		:=	"AllwaysTrue"
	nFreeze 	:= 	000
	nMax		:=	300
	aCpoGDa		:=	{}

	oGetItens	:=	MsNewGetDados():New(01,01,200,600, GD_UPDATE,;
		cLinOk,cTudoOk,nil,aCpoGDa,nFreeze,nMax,cFieldOk, cSuperDel,;
		cDelOk, oDLG, aHeader, aCols)

	Private oFontTitulo := TFont():New("MS Sans Serif",,018,,.T.,,,,,.F.,.F.)

	@ 205,002 SAY "Pedido "+Alltrim(cNum) SIZE 100,7 OF oDlg FONT oFontTitulo COLORS 16711680, 16777215 PIXEL
	//@ 215,002 SAY Alltrim(cNum) SIZE 100,7 OF oDlg FONT oFontTitulo COLORS 16711680, 16777215 PIXEL

	@ 220,002 SAY "Cliente: "+cCliente SIZE 200,7 OF oDlg PIXEL
	@ 230,002 SAY "Cond.Pag: "+cCondPag SIZE 150,7 OF oDlg PIXEL

	@ 245,180 SAY "Vendedor 1: "+cVend1 SIZE 100,7 OF oDlg PIXEL
	@ 255,180 SAY "Vendedor 2: "+cVend2 SIZE 100,7 OF oDlg PIXEL

	// Cria Botoes com metodos básicos

	TButton():New( 260, 102, "Cancelar", oDlg,{|| oDlg:End(),;
		},40,010,,,.F.,.T.,.F.,,.F.,,,.F. )

	ACTIVATE DIALOG oDlg CENTERED //VALID Valida(aBrowse,oBrowse:nAt)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TLLIBPED  ºAutor  ³Microsiga           º Data ³  06-25-12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alimenta aCols com os registros que devem aparecer na tela º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function sfPreenc(cFil,cNum,lOutOk)

	Local _aFile	:={}
	Local _aRet		:={}
	Local cAlias	:= "TMPPED"
	Local nValLib	:=0


	dbSelectArea("SC5")
	dbSetOrder(1)
	dbSeek(xFilial("SC5")+cNum)

	cCliente	:= Alltrim(SC5->C5_CLIENTE)+"-"+SC5->C5_LOJACLI+"\ ("+Alltrim(POSICIONE("SA1",1,xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A1_NOME"))+")"
	cCondPag	:= SC5->C5_CONDPAG + "("+Alltrim(POSICIONE("SE4",1,xFilial("SE4")+SC5->C5_CONDPAG,"E4_DESCRI"))+")"
	cVend1		:= IIF(!EMPTY(SC5->C5_VEND1),POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND1,"A3_NOME"),"")
	cVend2		:= IIF(!EMPTY(SC5->C5_VEND2),POSICIONE("SA3",1,XFILIAL("SA3")+SC5->C5_VEND2,"A3_NOME"),"")

	If Select( cAlias ) > 0
		(cAlias)->( dbCloseArea() )
	Endif

	cQry := "SELECT C9_ITEM, C9_PRODUTO,C9_QTDLIB, C9_DATALIB,C6_ITEM,C6_PRODUTO,C6_BLQ, "
	cQry += "       C9_BLEST,C9_BLCRED, C9_BLWMS, C9.R_E_C_N_O_ REC, "
	cQry += "       C6_DESCRI, C6_QTDVEN, C6_UM, C6_PRCVEN, C6_QTDVEN-C6_QTDENT SALDO "
	cQry += " FROM " + RetSqlname("SC6")+" C6 INNER JOIN "+RetSqlname("SC9")+" C9 "
	cQry += "   ON (C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM and C9_PRODUTO = C6_PRODUTO AND C9.D_E_L_E_T_ <> '*') "
	cQry += " WHERE C6_FILIAL = '"+cFil+"'  "
	cQry += "   AND C6_NUM = '"+cNum+"'  "
	cQry += "   AND C6.D_E_L_E_T_ <> '*' "
	cQry += "   AND C6_QTDENT < C6_QTDVEN "
	cQry += "UNION ALL"
	cQry += "SELECT C6_ITEM C9_ITEM, C6_PRODUTO C9_PRODUTO, 0 C9_QTDLIB, ' ' C9_DATALIB,C6_ITEM,C6_PRODUTO,C6_BLQ, "
	cQry += "       '  ' C9_BLEST,'  ' C9_BLCRED, '  ' C9_BLWMS, 0 REC, "
	cQry += "       C6_DESCRI, C6_QTDVEN, C6_UM, C6_PRCVEN, C6_QTDVEN-C6_QTDENT SALDO "
	cQry += " FROM " + RetSqlname("SC6")+" C6 "
	cQry += " WHERE C6_FILIAL = '"+cFil+"'  "
	cQry += "   AND C6_NUM = '"+cNum+"'  "
	cQry += "   AND C6.D_E_L_E_T_ <> '*' "
	cQry += "   AND C6_QTDENT < C6_QTDVEN "
	cQry += "   AND NOT EXISTS(SELECT 1 "
	cQry += "                    FROM "+RetSqlname("SC9")+" C9 "
	cQry += "                   WHERE C9_FILIAL = C6_FILIAL "
	cQry += "                     AND C9_PEDIDO = C6_NUM "
	cQry += "                     AND C9_ITEM = C6_ITEM "
	cQry += "                     AND C9_PRODUTO = C6_PRODUTO "
	cQry += "                     AND C9.D_E_L_E_T_ <> '*') "
	cQry += "UNION ALL "

	cQry += "SELECT C9_ITEM, C9_PRODUTO,C9_QTDLIB, C9_DATALIB,C6_ITEM,C6_PRODUTO,C6_BLQ, "
	cQry += "       C9_BLEST,C9_BLCRED, C9_BLWMS, C9.R_E_C_N_O_ REC, "
	cQry += "       C6_DESCRI, C6_QTDVEN, C6_UM, C6_PRCVEN, C6_QTDVEN-C6_QTDENT SALDO "
	cQry += " FROM " + RetSqlname("SC6")+" C6 INNER JOIN "+RetSqlname("SC9")+" C9 "
	cQry += "   ON (C9_FILIAL = C6_FILIAL AND C9_PEDIDO = C6_NUM AND C9_ITEM = C6_ITEM and C9_PRODUTO = C6_PRODUTO AND C9.D_E_L_E_T_ <> '*') "
	cQry += " WHERE C6_FILIAL = '"+cFil+"'  "
	cQry += "   AND C6_NUM = '"+cNum+"'  "
	cQry += "   AND C6.D_E_L_E_T_ <> '*' "
	cQry += "   AND C6_QTDENT = C6_QTDVEN "

	cQry := ChangeQuery(cQry)

	TCQUERY cQry NEW ALIAS "TMPPED"

	DbSelectArea(cAlias)


	While (cAlias)->(!Eof())

		_cblq:="A LIBERAR"
		Do Case
		Case 'R' $ (cAlias)->C6_BLQ
			_cblq:='ELIMINADO RESIDUO'
			lOutOk	:= .F.
		EndCase

		Do Case
		Case !Empty((cAlias)->C9_BLCRED)

			cLeg:="BR_VERMELHO"
			_cBL:=(cAlias)->C9_BLCRED

			Do Case
			Case _cBL=='01'
				_cblq:='BLOQUEADO P/ CRÉDITO'
				lOutOk	:= .F.
			Case _cBL=='02'
				_cblq:='POR ESTOQUE/MV_BLQCRED'
				lOutOk	:= .F.
			Case _cBL=='04'
				_cblq:='LIMITE DE CRÉDITO VENCIDO'
				lOutOk	:= .F.
			Case _cBL=='05'
				_cblq:='BLOQUEIO CRÉDITO POR ESTORNO'
				lOutOk	:= .F.
			Case _cBL=='06'
				_cblq:='POR RISCO'
				lOutOk	:= .F.
			Case _cBL=='09'
				_cblq:='REJEITADO'
				lOutOk	:= .F.
			Case _cBL=='10'
				_cblq:='JÁ FATURADO'
				lOutOk	:= .F.
			EndCase

		Case !Empty((cAlias)->C9_BLEST)
			cLeg:="BR_PRETO"
			_cBL:=(cAlias)->C9_BLEST

			Do Case
			Case _cBL=='02'
				_cblq:='BLOQUEIO DE ESTOQUE'
				//lOutOk	:= .F.
			Case _cBL=='03'
				_cblq:='BLOQUEIO MANUAL'
				//lOutOk	:= .F.
			EndCase

			//_cblq:="EST-"+_cblq

		Case !Empty((cAlias)->C9_BLWMS)
			cLeg:="BR_AZUL"
			_cBL:=(cAlias)->C9_BLWMS

			Do Case
			Case _cBL=='01'
				_cblq:='Bloqueio de Endereçamento do WMS/Somente SB2'
			Case _cBL=='02'
				_cblq:='Bloqueio de Endereçamento do WMS'
			Case _cBL=='04'
				_cblq:='Bloqueio de WMS - Externo'
			Case _cBL=='05'
				_cblq:='Em Processo Separação WMS' // Alterada a descrição para não confundir comercial, pois apenas Executado não significa que já foi expedido
			Case _cBL=='06'
				_cblq:='Liberação para Bloqueio 02'
			Case _cBL=='07'
				_cblq:='Liberação para Bloqueio 03'
			EndCase
			//_cblq:="WMS-"+_cblq
		Case (cAlias)->REC > 0
			_cblq:='Ok - Liberado'
			cLeg:="BR_AMARELO"
			lOutOk	:= .T.
			nValLib	+= (cAlias)->C6_PRCVEN * (cAlias)->SALDO
		Otherwise
			cLeg:="BR_VERDE"
			lOutOk	:= .F.
		EndCase

		// Se por ventura bloqueou por algum motivo mas tem itens aptos para faturar mesmo assim - parcial
		If nValLib > 0 .And. !lOutOk
			lOutOk	:= .T.
		Endif

		/*
		AADD(aHeader,{ " " 			,"IMG"
		AADD(aHeader,{ "Status"   	,"STATUS"
		AADD(aHeader,{ "Item"   	,"ITEM"
		AADD(aHeader,{ "Produto"    ,"C6_PRODUTO"
		AADD(aHeader,{ "Descrição"  ,"DESCRI"
		AADD(aHeader,{ "Qtd.Orig"  		,"QTDVEN"
		AADD(aHeader,{ "Um"  		,"UM"
		AADD(aHeader,{ "Saldo"  		,"SALDO"
		AADD(aHeader,{ "Qtd.Lib"  	,"QTDLIB"
		AADD(aHeader,{ "Dt.Lib"  	,"DTLIB"
		*/
		//C9_ITEM, C9_PRODUTO, C6_DESCRI, C6_QTDVEN, C6_UM, C6_PRCVEN, C6_QTDVEN-C6_QTDENT SALDO,C9_QTDLIB, C9_DATALIB
		AADD(_aRet,{cLeg,;
			substr(_cblq,1,25),;
			(cAlias)->C6_ITEM,;
			substr((cAlias)->C6_PRODUTO,1,15),;
			SUBSTR(Alltrim((cAlias)->C6_DESCRI),1,35),;
			(cAlias)->C6_QTDVEN,;
			Alltrim((cAlias)->C6_UM),;
			(cAlias)->SALDO,;
			(cAlias)->C9_QTDLIB,;
			STOD((cAlias)->C9_DATALIB),;
			(cAlias)->REC,;
			.F.})

		(cAlias)->(dbSkip())
	Enddo

	(cAlias)->(dbCloseArea())

Return {_aRet,_aFile}


/*/{Protheus.doc} sfLimpaEmpenhos
	Limpa empenhos das SC6 de UMA NOTA FISCAL GERADA
	@type  Static Function
	@author Felipe Helfer
	@since 08/04/2021
	@param cNota
	/*/
Static Function sfLimpaEmpenhos(cNota)
	//Posiciona SC6
	DBSelectArea("SC6")
	DBSetOrder(4)
	DBSeek(xFilial("SC6") + cNota + Padr("1",TamSx3("C6_SERIE")[1]))

	While !Eof() .And. SC6->(C6_FILIAL+C6_NOTA+C6_SERIE) == xFilial("SC6")+cNota+Padr("1",TamSx3("C6_SERIE")[1])
		RecLock("SC6", .F.)
		SC6->C6_QTDEMP := 0
		SC6->(DBUnlock())
		DBSkip()
	EndDo
Return
