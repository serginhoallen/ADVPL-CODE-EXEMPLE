#INCLUDE "topconn.ch"
#include "totvs.ch"

/*/{Protheus.doc} AGWMSA08
//Interface de Gerenciamento de Pedidos para enviar para WMS
@author Marcelo Alberto Lauschner
@since 23/07/2018
@version 1.0
@return Nil
@type User Function
/*/
User Function AGWMSA08(cInCarga)

	Default		cInCarga	:= ""

	While .T.
		If !sfExec(cInCarga)
			Return
		Endif
	Enddo

	// Ao finalizar a tela efetua chamada da rotina que faz a chamada da atualização dos Pedidos x WMS
	StartJob("U_AGWMSM02",GetEnvServer(),.F./*lWait*/,.T./*lSetEnv*/,cEmpAnt,cFilAnt)

Return


/*/{Protheus.doc} sfExec
//Executa a função até que seja abandonada
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Logical, Se continua ou abandona
@type Static Function
/*/
Static Function sfExec(cInCarga)

	// Variáveis Locais
	// Variável Array
	Local 	aAreaOld		:= GetArea()
	Local 	aInfo
	Local	aRet			:= {}
	Local	aPergs			:= {}
	Local 	aEstrat			:= {"Padrao"}//{"Padrao","Garantia","Devolucao"}
	Local   aPriorWMS		:= {"0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","35","40","45","50","55","60","65","70","75","80","85","90","95","100","*"}
	// Variável Caractere
	Local 	cTitulo	 		:= OemToAnsi("Envio de pedidos para separação pelo WMS Spark!")

	// Variável Numérica
	Local	iX				:= 0
	Local 	iZ 				:= 0

	Local	lRet			:= .T.
	Local	lOutForce		:= .F.
	Local 	lSendWMs		:= .F. 
	// Variáveis Private
	// Variável Array
	Private aSC9 			:= {}
	Private aSize 			:= MsAdvSize()
	Private aObjects 		:= {}
	Private aPosObj			:= {}
	Private aPosGet     	:= {}

	// Variável Caractere
	Private cVarPesq		:= Space(6)
	// Variável Numérica
	Private nTotVol			:= 0
	Private nTotPeso		:= 0
	Private nTotValor 		:= 0
	Private nTotPedidos		:= 0
	Private nColPos 		:= 1
	Private nOpcLoc			:= 0
	// Variável Lógica
	Private lSortOrd		:= .F.
	Private lTransp			:= .F.


	// Variável Objeto
	Private oDlgWMs08
	Private oSC9
	Private oVermelho		:= LoaDbitmap( GetResources(), "BR_VERMELHO" )
	Private oAzul 			:= LoaDbitmap( GetResources(), "BR_AZUL" )
	Private oAmarelo		:= LoaDbitmap( GetResources(), "BR_AMARELO" )
	Private oVerde			:= LoaDbitmap( GetResources(), "BR_VERDE" )
	Private oPreto			:= LoaDbitmap( GetResources(), "BR_PRETO" )
	Private oPink			:= LoaDbitmap( GetResources(), "BR_PINK" )
	Private oBranco     	:= LoaDbitmap( GetResources(), "BR_BRANCO" )
	Private oNoMarked  		:= LoadBitmap( GetResources(), "LBNO" )
	Private oMarked    		:= LoadBitmap( GetResources(), "LBOK" )
	Private oTotVol,oTotPeso,oTotValor,oTotPedidos
	Private oPanel2,oPanel3
	Private nPxNumPed		:= 3
	Private nPxEmissa		:= 4
	Private nPxCliente		:= 5
	Private nPxCidade		:= 6
	Private nPxObsEnt		:= 7
	Private nPxTransp		:= 8
	Private nPxMensag		:= 9
	Private nPxTipOpe		:= 10
	Private nPxVlrPed		:= 11
	Private nPxPeso			:= 12
	Private nPxQuant		:= 13
	Private nPxEnviad		:= 14
	Private nPxStsWMS		:= 15
	Private nPxDoca			:= 16
	Private cPedIni			:= Space(6)
	Private cPedFIm			:= "ZZZZZZ"
	Private cFilCarg		:= "N"
	Private cFilStats		:= "xxx"
	Private cEstrategia		:= "Padrao"
	Private  cPriorWMS		:= "*"


	If Empty(cInCarga)
		aRet := {}
		aPergs := {{1,"Número Carga" ,Space(6) ,"@!",'.T.',,'.T.',40,.F.}}
		Aadd(aPergs,{1,"Pedido De"   ,Space(6) ,"@!",'.T.',,'.T.',40,.F.})
		Aadd(aPergs,{1,"Pedido Até"  ,"ZZZZZZ" ,"@!",'.T.',,'.T.',40,.F.})
		Aadd(aPergs,{2,"Filtrar por" ,"P",{"C=Carga Não Enviada","P=Pedidos Não Enviados","T=Todos"},0100,".T.",.T.})

		Aadd(aPergs,{2,"Filtrar Status" ,cFilStats,{"xxx=Todos","000=Bruto (ainda não pode ser separado)","300=Modificável (pode ser separado)","500=Iniciado (começou a separação)","550=Pendente","600=Coletado (Totalmente Separado)","700=Finalizado (foi feito o expedir)","800=Cancelado"},0100,".T.",.T.})

		If !ParamBox(aPergs ,"Parametros",aRet)

			Return .F.
		Endif
		cInCarga	:= MV_PAR01
		cPedIni		:= MV_PAR02
		cPedFIm		:= MV_PAR03
		cFilCarg	:= MV_PAR04
		cFilStats	:= MV_PAR05
		If !Empty(lOutForce)
			lOutForce	:= .T.
		Endif
	Endif
	Processa({|| stCriaArq(cInCarga) },"Aguarde! Selecionando pedidos aptos a separar...")

	If Len(aSC9) < 1  // Evita que abra a tela se não houver pedidos a serem faturados.
		MsgInfo("Não há pedidos enviados ao depósito disponíveis para faturamento.","Não há pedidos!")
		AAdd( aSC9, { 1,;		// 1
			.F.,;		// 2
			"",;		// 3
			"",;		// 4
			"",; 		// 5
			"",; 		// 6
			"",;		// 7
			"",;		// 8
			"",;		// 9
			"",;		// 10
			0,;			// 11
			0,;			// 12
			0,;			// 13
			"",;        // 14
			'N',;		// 15
			""})
	Endif

	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 015, .t., .f. } )

	aInfo := {aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )


	DEFINE MSDIALOG oDlgWMs08 TITLE cTitulo From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	oDlgWMs08:lMaximized := .T.

	//oPanel1 := TPanel():New(0,0,'',oDlgWMs08, oDlgWMs08:oFont, .T., .T.,, ,200,35,.T.,.T. )
	//oPanel1:Align := CONTROL_ALIGN_TOP

	oPanel2 := TPanel():New(0,0,'',oDlgWMs08, oDlgWMs08:oFont, .T., .T.,, ,200,40,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel3 := TPanel():New(0,0,'',oDlgWMs08, oDlgWMs08:oFont, .T., .T.,, ,200,80,.T.,.T. )
	oPanel3:Align := CONTROL_ALIGN_BOTTOM

	@ 0, 0 LISTBOX oSC9 VAR cSc9 Fields HEADER ;
		" ",;              		// 1
		" ",;                  	// 2
		"Pedido",;             	// 3
		"Emissão",;            	// 4
		"Nome Cliente",;       	// 5
		"Cidade",;             	// 6
		"Núm.Carga/Cód.Embarque",;		   	// 7
		"Prioridade/Transportadora",;     	// 8
		"Mensagens",;          	// 9
		"Tipo de Operação",;   	// 10
		"Valor Pedido",;       	// 11
		"Peso Mercadoria",;	   	// 12
		"Quantidades",;        	// 13
		"Ordem Separação?",;   	// 14
		"Status WMS",;			// 15
		"Doca Padrão";        	// 16
		SIZE aPosObj[2,4], aPosObj[2,3]-30;
		ON DBLCLICK (stDblClick()) OF oPanel2 PIXEL
	oSC9:Align := CONTROL_ALIGN_ALLCLIENT

	oSC9:nFreeze := 3
	oSC9:SetArray(aSC9)
	oSC9:bLine:={ ||{sfLegenda(),;
		Iif(aSC9[oSC9:nAT,02],oMarked,oNoMarked),;
		aSC9[oSC9:nAT,03],;
		aSC9[oSC9:nAT,04],;
		aSC9[oSC9:nAT,05],;
		aSC9[oSC9:nAT,06],;
		aSC9[oSC9:nAT,07],;
		aSC9[oSC9:nAT,08],;
		aSC9[oSC9:nAT,09],;
		aSC9[oSC9:nAT,10],;
		Transform(aSC9[oSC9:nAT,11],"@E 999,999,999.99"),;
		Transform(aSC9[oSC9:nAT,12],"@E 999,999,999.9999"),;
		Transform(aSC9[oSC9:nAT,13],"@E 99,999,999.99"),;
		aSC9[oSC9:nAT,14],;
		aSC9[oSC9:nAT,15],;
		aSC9[oSC9:nAT,16]}}
	oSC9:Refresh()

	oSC9:bHeaderClick := {|| cVarPesq := aSC9[oSC9:nAt,nPxNumPed],nColPos :=oSC9:ColPos,lSortOrd := !lSortOrd, aSort(aSC9,,,{|x,y| Iif(lSortOrd,x[nColPos] > y[nColPos],x[nColPos] < y[nColPos]) }),stVldPesC9()}

	@ 005,010 BITMAP oBmp RESNAME "BR_VERDE" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 005,020 SAY "- A Separar " of oPanel3 pixel
	@ 018,010 BITMAP oBmp RESNAME "BR_PRETO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 018,020 SAY "- Em Separação" of oPanel3 pixel
	@ 005,080 BITMAP oBmp RESNAME "BR_VERMELHO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 005,090 SAY "- Apenas enviado" of oPanel3 pixel
	@ 018,080 BITMAP oBmp RESNAME "BR_AZUL" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 018,090 SAY "- Separado" of oPanel3 pixel
	@ 031,080 BITMAP oBmp RESNAME "BR_BRANCO" SIZE 50,10 NOBORDER of oPanel3 pixel
	@ 031,090 SAY "- Cancelado" of oPanel3 pixel

	@ 051,010 SAY "Pesquisar Pedido" of oPanel3 pixel
	@ 050,060 MSGET cVarPesq Valid stVldPesC9() of oPanel3 pixel

	@ 006,160 Say "Quant." of oPanel3 Pixel
	@ 021,160 Say "Peso" of oPanel3 Pixel
	@ 036,160 Say "Valor" of oPanel3 Pixel
	@ 051,160 Say "Pedidos" of oPanel3 Pixel

	@ 005,185 MsGet oTotVol Var nTotVol  Picture "@E 999,999.9999" Size 50,10  READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 020,185 MsGet oTotPeso Var nTotPeso  Picture "@E 999,999.9999" Size 50,10  READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 035,185 MsGet oTotValor Var nTotValor Picture "@E 999,999,999.99" Size 50,10 READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 050,185 MsGet oTotPedidos Var nTotPedidos Picture "@E 999,999" Size 50,10 READONLY COLOR CLR_BLACK NOBORDER of oPanel3 pixel
	@ 021,236 Say "Kg" of oPanel3 Pixel
	@ 036,236 Say "Reais" of oPanel3 Pixel

	@ 010,280 BUTTON "&Envia" 	 of oPanel3 pixel SIZE 60,13 ACTION (Processa({|| lSendWMs := .T., stExpSC9() },"Exportando pedidos..."),oDlgWMs08:End() ) When !lTransp
	@ 010,350 BUTTON "&Cancela" of oPanel3 pixel SIZE 60,13 ACTION (lRet	:= .F. , oDlgWMs08:End() )
	@ 010,420 Button "&Visualiza Pedido"  Of oPanel3 Pixel Size 60,13 Action sfVerPedido(aSC9[oSc9:nAt,nPxNumPed])
	@ 010,490 Button "Alterar Transp." of oPanel3 Pixel Size 60,12 Action sfAltInverte()
	@ 010,560 Button "Desbloquear Pedido" of oPanel3 Pixel Size 60,12 Action ( sfLibPedCanc() , oDlgWMs08:End())

	@ 010,630 Button "Cancelar WMS/Eliminar Resíduo" of oPanel3 Pixel Size 80,12 Action ( sfResiduo(aSC9[oSc9:nAt,nPxNumPed],aSC9[oSc9:nAt,nPxEnviad]) , oDlgWMs08:End())
	
	
	@ 025,280 Say "Estratégia WMS-Spark" of oPanel3 Pixel
	@ 036,280 Combobox cEstrategia Items aEstrat Size 50,10 of oPanel3 Pixel

	@ 025,380 Say "Prioridade" of oPanel3 Pixel
	@ 036,380 Combobox cPriorWMS Items aPriorWMS Size 50,10 of oPanel3 Pixel

	@ 036,490 Button "Cad.Prioridades" of oPanel3 Pixel Size 60,12 Action sfBrwZZ0()
	
	nTotVol		:= 0
	nTotPeso	:= 0
	nTotValor	:= 0
	nTotPedidos	:= 0

	For iX := 1 To Len(aSC9)
		If aSC9[iX,2]
			nTotPeso	+= aSC9[iX,nPxPeso]
			nTotValor	+= aSC9[iX,nPxVlrPed]
			nTotVol		+= aSC9[iX,nPxQuant]
			nTotPedidos += 1
		Endif
	Next
	oTotPeso:Refresh()
	oTotValor:Refresh()
	oTotPedidos:Refresh()
	oTotVol:Refresh()
	oSC9:Refresh()

	//sfLibPedCanc
	ACTIVATE MSDIALOG oDlgWMs08 CENTERED

	// Ajusta para sair da tela quando for informada um número de
	If lOutForce
		lRet	:= .F.
	Endif
	
	// Se não houve o envio para o WMS libera os pedidos mesmo assim 
	If !lSendWMs
		For iZ := 1 To Len(aSC9)
			// Libera o acesso ao pedido
			sfChekLock(.F.,"AGWMSA08_"+aSC9[iZ,nPxNumPed])
		Next
	Endif 

Return lRet





/*/{Protheus.doc} sfBrwSZ2
//Rotina de Cadastro de Prioridades de Transportadoras x Horário
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfBrwZZ0()


	Private cCadastro := "Tabela de Prioridades de Transportadoras X Horários"
	Private aRotina := {}
	
	aRotina := {{ OemToAnsi("Pesquisa") ,"AxPesqui", 0 , 1},;
		{ OemToAnsi("Visualiza") 		,"AxVisual", 0 , 2},;
		{ OemToAnsi("Incluir") 			,"AxInclui", 0 , 3},;
		{ OemToAnsi("Altera")			,"AxAltera", 0 , 4 } ,;
		{ OemToAnsi("Excluir")			, "AxDeleta", 0 , 5 }}
	
	
	
	dbSelectArea("ZZ0")
	dbGotop()
	mBrowse( 6,1,22,75,"ZZ0",,,,,,)
	
Return



/*/{Protheus.doc} stCriaArq
//Função para criar a lista de pedidos aptos para Expedir
@author Marcelo Alberto Lauschner
@since 23/07/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function stCriaArq(cInCarga)

	Local 	nReg 			:= 0
	Local 	nStatus 		:= 0
	Local 	cQry
	Local 	cRetStatus		:= ""
	Local 	cTextoVendBon	:= ""
	Local 	cC9Carga		:= ""
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cArmIntSpk		:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local 	cHoraPed		:= ""

	cQry := ""
	cQry += "SELECT C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3) WMS_INF ,"
	cQry += "       SUM(CASE WHEN F4_DUPLIC = 'S' THEN C9_PRCVEN*C9_QTDLIB ELSE 0 END ) TOT_FAT,"
	cQry += "       SUM(CASE WHEN F4_DUPLIC = 'N' THEN C9_PRCVEN*C9_QTDLIB ELSE 0 END ) TOT_BON,"
	cQry += "       SUM(C9_PRCVEN*C9_QTDLIB) AS TOT, "
	cQry += "       SUM(C9_QTDLIB) VOLUMES,"
	cQry += "       SUM(C9_QTDLIB*B1_PESBRU) PESOPEDIDO, "
	cQry += "       DAK_BLQCAR"
	cQry += "  FROM " + RetSqlName("SB1") + " B1, " + retSqlName("SC5") + " C5,"
	cQry +=  RetSqlName("SC6") + " C6," + RetSqlName("SF4") + " F4, " + RetSqlName("SC9") + " C9"
	cQry += "  LEFT JOIN " + RetSqlName("DAK") + " DAK ON DAK_FILIAL = '" + xFilial("DAK") + "' AND DAK_COD = C9.C9_CARGA AND DAK.D_E_L_E_T_ <> '*'"
	cQry += " WHERE B1.D_E_L_E_T_ <> '*' "
	cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
	cQry += "   AND B1_COD = C9_PRODUTO "
	cQry += "   AND B1_FILIAL = '" + xFilial("SB1") + "' "
	cQry += "   AND C5_FILIAL = '" + xFilial("SC5")+ "'"
	cQry += "   AND C5.D_E_L_E_T_ <> '*' "
	cQry += "   AND C5_NUM = C9_PEDIDO "
	cQry += "   AND F4_ESTOQUE = 'S' "
	cQry += "   AND F4.D_E_L_E_T_ <> '*' "
	cQry += "   AND F4_CODIGO = C6_TES "
	cQry += "   AND F4_FILIAL = '"+xFilial("SF4")+"' "
	cQry += "   AND C6.D_E_L_E_T_ <> '*' "
	cQry += "   AND C6_ITEM = C9_ITEM "
	cQry += "   AND C6_PRODUTO = C9_PRODUTO "
	cQry += "   AND C6_NUM = C9_PEDIDO "
	cQry += "   AND C6_FILIAL = '" + xFilial("SC6") + "' "
	cQry += "   AND C9.D_E_L_E_T_ <> '*' "
	cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
	cQry += "   AND C9_BLCRED = '  ' "
	cQry += "   AND C9_BLWMS = ' ' " // Somente envia pedidos sem bloqueio de WMS para evitar conflitos 	
	cQry += "   AND C9_PEDIDO BETWEEN '" + cPedIni+ "' AND '" + cPedFim + "'"
	cQry += "   AND C9_ORDSEP NOT IN('XXXXXX') "
	If !Empty(cInCarga)
		cQry += "   AND C9_CARGA = '" + cInCarga + "'"
	Endif
	If cFilCarg == "C"
		cQry += "  AND C9_ORDSEP = ' ' AND C9_CARGA <> ' ' " 
	ElseIf cFilCarg == "P"
		cQry += "  AND C9_ORDSEP = ' ' "
	Endif
	cQry += "   AND C5_EMISSAO >= '"+DTOS(Date()-GetNewPar("MVSPARK08D",90)) +"' " // Filtra somente pedidos a partir de 01/07/2020 
	cQry += "   AND C9_BLEST = '  ' "
	cQry += "   AND C9_NFISCAL = '      ' "
	cQry += "   AND C9_SERIENF = '   ' "
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") +"' "
	If Substr(cFilStats,1,3) <> "xxx"
		cQry += "  AND SUBSTRING(C9_BLINF,1,3) = '" + Substr(cFilStats,1,3) + "'"
	Endif
	cQry += " GROUP BY C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_ORDSEP,C9_CARGA,SUBSTRING(C9_BLINF,1,3),DAK_BLQCAR"
	cQry += " ORDER BY C9_PEDIDO "

	MemoWrite("c:\edi\agwmsa08.sql",cQry )

	TCQUERY cQry NEW ALIAS "QRP"

	Count to nReg

	dbselectarea("QRP")
	dbGotop()
	ProcRegua(nReg)
	While !Eof()

		IncProc("Processando Pedido Nº-> "+QRP->C9_PEDIDO)
		If QRP->DAK_BLQCAR == "1"
			DbSkip()
			Loop
		Endif

		cHoraPed	:= ""

		cQry := "SELECT * "
  		cQry += "  FROM "+ RetSqlName("ZA4") + " ZA4 "
		cQry += " WHERE ZA4_FILIAL = '"+xFilial("ZA4")+"' "
  		cQry += "   AND ZA4_ETAPA IN('Inclusao de Pedido            ','Liberacao Regra de Negócio    ','Liberacao Credito Cobranca    ') "
 		cQry += "   AND ZA4_PEDIDO = '"+QRP->C9_PEDIDO+"' "
		cQry += " ORDER BY ZA4_DATA DESC, ZA4_HORA DESC "

		TcQuery cQry New Alias "QZA4"

		If !Eof()
			cHoraPed	:= "( " + DTOC(STOD(QZA4->ZA4_DATA)) + "-" +QZA4->ZA4_HORA +")"
		Endif 
		QZA4->(DbCloseArea())

		cC9Carga		:= ""

		dbSelectArea("SC5")
		dbSetOrder(1)
		dbSeek(xFilial("SC5")+QRP->C9_PEDIDO)

		If !sfChekLock(.T.,"AGWMSA08_"+QRP->C9_PEDIDO)
			// Libera o acesso ao pedido
			sfChekLock(.F.,"AGWMSA08_"+QRP->C9_PEDIDO)

			dbSelectArea("QRP")
			dbSkip()
			Loop
		Endif


		dbselectarea("SA4")
		dbsetorder(1)
		dbseek(xFilial("SA4")+SC5->C5_TRANSP)

		If SC5->C5_TIPO $ "D#B" // Devolução ou Beneficiamento
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Else
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+QRP->C9_CLIENTE+QRP->C9_LOJA)
		Endif
		nStatus	:= 1

		cRetStatus	:= ""

		If !Empty(QRP->C9_ORDSEP)
			U_AGWMSA09((cFilAnt+QRP->C9_ORDSEP+"-"+QRP->C9_PEDIDO),@cRetStatus,,,,.T.)
			//AGWMSA09(cInCB7ORDSEP,cRetStatus,lExibeItens,lFinishOrder,xOutLoteQte,lGetFull)

			/*0 bruto (ainda nao pode ser separado, o wms nao selecionou os estoques)
			300 modificável (pode ser separado)
			500 iniciado (começou a separação)
			550 pendente
			600 coletado (totalmente separado)
			700 finalizado (foi feito o expedir)
			800 cancelado
			*/
			If  Substr(cRetStatus,1,3) $ "000#300"
				nStatus 	:= 2
			ElseIf  Substr(cRetStatus,1,3) $ "500#550"
				nStatus		:= 3
			ElseIf  Substr(cRetStatus,1,3) $ "600"
				nStatus		:= 3
			ElseIf  Substr(cRetStatus,1,3) $ "700"
				nStatus		:= 5
			ElseIf  Substr(cRetStatus,1,3) $ "800"
				nStatus		:= 6
			Endif

		Endif
		cTextoVendBon	:= ""
		If QRP->TOT_FAT > 0
			cTextoVendBon	+= "Venda R$ " + Alltrim(Transform(QRP->TOT_FAT,"@E 999,999,999.99"))
		Endif
		If QRP->TOT_BON > 0
			If !Empty(cTextoVendBon)
				cTextoVendBon	+= "/"
			Endif
			cTextoVendBon	+= "Outras Saídas R$ " + Alltrim(Transform(QRP->TOT_BON,"@E 999,999,999.99"))
		Endif

		AAdd( aSC9, { 	nStatus,;							// 1
			(nStatus == 1 .And. !Empty(cInCarga)),;				// 2
			QRP->C9_PEDIDO,;									// 3
			DTOC(SC5->C5_EMISSAO) + " " + cHoraPed ,;								// 4
			Iif(SC5->C5_TIPO $"D#B",Alltrim(SA2->A2_NREDUZ),Alltrim(SA1->A1_NREDUZ)),; // 5
			Alltrim(Iif(SC5->C5_TIPO $"D#B",SA2->A2_MUN,SA1->A1_MUN)),;	// 6
			cC9Carga ,;									// 7
			sfRetPriori(SC5->C5_TRANSP,SC5->C5_CONDPAG,SC5->C5_CLIENTE,SC5->C5_LOJACLI,2)+"/ "+SC5->C5_TRANSP+" - "+SA4->A4_NREDUZ,; 	 			// 8
			"Av:"+Alltrim(SC5->C5_MAVISO) + " AvF:"+Alltrim(SC5->C5_MAVISOF) + " M.Nf:"+Alltrim(SC5->C5_MENNOTA)+" " +Alltrim(SC5->C5_MENNOT1),;					    	// 9
			cTextoVendBon,; 									// 10
			QRP->TOT,;								 			// 11
			QRP->PESOPEDIDO,;									// 12
			QRP->VOLUMES,;										// 13
			QRP->C9_ORDSEP,;									// 14
			Substr(cRetStatus,1,3),;							// 15
			SA4->A4_ENDPAD})		                            // 16


		dbSelectArea("QRP")
		dbSkip()
	Enddo

	QRP->(DbCloseArea())

	ProcRegua(1)
	IncProc("Finalizando...")

Return


/*/{Protheus.doc} sfLegenda
//Legenda de Pedidos
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return nRet, Objeto com a Cor da legenda
@type Static Function
/*/
Static Function sfLegenda()

	Local	nRet := 1

	If aSC9[oSc9:nAt,1] == 1
		nRet	:= oVerde
	ElseIf	aSC9[oSc9:nAt,1] == 2
		nRet	:= oVermelho
	ElseIf	aSC9[oSc9:nAt,1] == 3
		nRet	:= oPreto
	ElseIf	aSC9[oSc9:nAt,1] == 5
		nRet	:= oAzul
	Else
		nRet	:= oBranco
	EndIf

Return nRet


/*/{Protheus.doc} sfRetPriori
//Retorna prioridade do Pedido conforme tabela de prioridades por transportadora x horário ( ZZ0 )
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return cRetPriori, Descrição da prioridade
@param cInTransp, characters, descricao
@param cInCondPg, characters, descricao
@param cInCli, characters, descricao
@param cInLoja, characters, descricao
@param nOpcOut, numeric, descricao
@type Static Function
/*/
Static Function sfRetPriori(cInTransp,cInCondPg,cInCli,cInLoja,nOpcOut)

	Local	cQry
	Local	cRetPriori	:= "100"
	Default	nOpcOut		:= 1

	cQry := ""
	cQry += "SELECT ZZ0_PRIORI "
	cQry += "  FROM " + RetSqlName("ZZ0") + " ZZ0 "
	cQry += " WHERE ZZ0.D_E_L_E_T_ = ' ' "
	cQry += "   AND ZZ0_TRANSP = '"+cInTransp+"' "
	cQry += "   AND '" + Time() + "' BETWEEN ZZ0_HORINI AND ZZ0_HORFIM "
	cQry += "   AND ZZ0_FILIAL = '"+xFilial("ZZ0")+"'"
	cQry += "   AND (ZZ0_CONDPG = '  ' OR ZZ0_CONDPG = '"+cInCondPg+"')"
	cQry += "   AND (ZZ0_CLIENT = '        ' OR ZZ0_CLIENT = '"+cInCli+"')"
	cQry += "   AND (ZZ0_LOJCLI = '    ' OR ZZ0_LOJCLI = '"+cInLoja+"')"

	TCQUERY cQry NEW ALIAS "QZZ0"

	If !Eof()
		cRetPriori	:= QZZ0->ZZ0_PRIORI
	Endif
	QZZ0->(DbCloseArea())
	

Return cRetPriori


/*/{Protheus.doc} stDblClick
// Evento Dublo clique
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function stDblClick()

	Local 	cCliLoj		:= ""
	Local	cPed    	:= aSC9[oSc9:nAt,nPxNumPed]
	Local	cMarkPed	:= ""
	Local	cNoMarkPed	:= ""
	Local   cMsgTrans	:= ""
Local iW:=0
Local iX:=0
	nTotVol		:= 0
	nTotPeso	:= 0
	nTotValor	:= 0
	nTotPedidos	:= 0

	Dbselectarea("SC5")
	Dbsetorder(1)
	Dbseek(xFilial("SC5")+cPed)
	cCliLoj	:= SC5->C5_CLIENTE+SC5->C5_LOJACLI

	If !lTransp
		For iW := 1 To Len(aSC9)
			Dbselectarea("SC5")
			Dbsetorder(1)
			If Dbseek(xFilial("SC5")+aSC9[iW,nPxNumPed]) .And. SC5->C5_CLIENTE+SC5->C5_LOJACLI == cCliLoj .And. iW <> oSc9:nAt
				If !aSC9[oSc9:nAt,2]
					If !aSC9[iW,2]
						aSC9[iW,2] := Iif(!aSC9[iW,2] .And. aSC9[iW,1] < 2 ,.T., .F.)
						If aSC9[iW,2]
							cMarkPed	+= aSC9[iW,nPxNumPed] + "/ "
						Endif
						//MsgAlert("Você deverá marcar o pedido "+aSC9[iW,nPxNumPed]+" também para envio para o faturamento, pois é do mesmo cliente!!","Junção de pedidos!")
					Endif
				Else
					If aSC9[iW,2]
						cNoMarkPed	+= aSC9[iW,nPxNumPed] + "/ "
						//MsgAlert("Favor desmarcar o pedido "+aSC9[iW,nPxNumPed]+" pois é do mesmo cliente. Não deve ser enviado pedidos separados para o faturamento !!","Junção de pedidos!")
					Endif
				Endif
			Endif
		Next
	Endif

	// Verifica se a tela está ativa para alteração de transportadora
	If !lTransp
		aSC9[oSc9:nAt,2] := Iif(!aSC9[oSc9:nAt,2] .And. aSC9[oSc9:nAt,1] < 2 ,.T., .F.)
	Else
		cMsgTrans	:= Substr(aSC9[oSc9:nAt,9],1,10) //Transf.VDA-Jesse.Goncalves T:03009031-754851
		For iW := 1 To Len(aSC9)
			Dbselectarea("SC5")
			Dbsetorder(1)
			If Dbseek(xFilial("SC5")+aSC9[iW,nPxNumPed]) .And. SC5->C5_CLIENTE+SC5->C5_LOJACLI == cCliLoj .And. iW <> oSc9:nAt
				If !aSC9[oSc9:nAt,2]
					If !aSC9[iW,2] .And. Substr(aSC9[iW,9],1,10)  == cMsgTrans
						aSC9[iW,2] := Iif(!aSC9[iW,2] ,.T., .F.)
						If aSC9[iW,2]
							cMarkPed	+= aSC9[iW,nPxNumPed] + "/ "
						Endif
						//MsgAlert("Você deverá marcar o pedido "+aSC9[iW,nPxNumPed]+" também para envio para o faturamento, pois é do mesmo cliente!!","Junção de pedidos!")
					Endif
				Else
					If aSC9[iW,2] .And. Substr(aSC9[iW,9],1,10)  == cMsgTrans
						cNoMarkPed	+= aSC9[iW,nPxNumPed] + "/ "
						//MsgAlert("Favor desmarcar o pedido "+aSC9[iW,nPxNumPed]+" pois é do mesmo cliente. Não deve ser enviado pedidos separados para o faturamento !!","Junção de pedidos!")
					Endif
				Endif
			Endif
		Next
		aSC9[oSc9:nAt,2] := Iif(!aSC9[oSc9:nAt,2] ,.T., .F.)
	Endif


	For iX := 1 To Len(aSC9)
		If aSC9[iX,2]
			nTotPeso	+= aSC9[iX,nPxPeso]
			nTotValor	+= aSC9[iX,nPxVlrPed]
			nTotVol		+= aSC9[iX,nPxQuant]
			nTotPedidos += 1
		Endif
	Next
	oTotPeso:Refresh()
	oTotValor:Refresh()
	oTotPedidos:Refresh()
	oTotVol:Refresh()
	oSC9:Refresh()

	If !Empty(cMarkPed)
		MsgAlert("Todos estes pedidos foram marcados automaticamente por que são do mesmo cliente: "+cMarkPed+" !","Junção de pedidos!")
	Endif

	If !Empty(cNoMarkPed)
		MsgAlert("Favor desmarcar o(s) pedido(s) abaixo se necessário pois são do mesmo cliente: "+ cNoMarkPed +". Não deve ser enviado pedidos separados para o faturamento !!","Junção de pedidos!")
	Endif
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

/*/{Protheus.doc} stVldPesC9
// Pesquisar pedido de venda na tela
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function stVldPesC9()

	Local nAscan := Ascan(aSC9,{|x| x[nPxNumPed]==cVarPesq})

	If nAscan <=0
		nAscan	:= 1
	Endif
	oSC9:nAT 	:= nAscan
	cVarPesq	:= space(06)
	oSC9:Refresh()
	oSC9:SetFocus()

Return


/*/{Protheus.doc} stExpSC9
//Envio de pedidos para WMS
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function stExpSC9()

	Local lContinua	:= .F.
	Local cQry 		:= ""
	Local x			:= 1

	//verifica se existem pedidos marcados para continuar
	For x := 1 To Len(aSC9)
		If aSC9[x,2]
			lContinua  := .T.
			Exit
		Endif
	Next

	// Executa uma pergunta para garantir uma opção abortar o processo
	If !MsgYesNo("Deseja realmente enviar os pedidos selecionados para a separação?")
		Return
	Endif
	IncProc(Len(aSC9))

	If lContinua

		For x := 1 To Len(aSC9)

			IncProc("Processando pedido " + aSC9[x,nPxNumPed])

			If 	aSC9[x,2]

				// Inicia proteção na Gravação dos Dados
				// Se houver algum erro durante o processo será executa um RollBack no Banco de Dados


				// Envia pedido para tabelas de EDI
				If stVS_Col(aSC9[x,nPxNumPed],x) < 0

				Else
					aSC9[x,nPxEnviad]	:= CB7->CB7_ORDSEP
				Endif


			Endif

			// Libera o acesso ao pedido
			sfChekLock(.F.,"AGWMSA08_"+aSC9[x,nPxNumPed])

		Next

		MsgInfo("Exportação de Dados finalizada!","Informação.")

	Else
		MsgAlert("Não houveram pedidos selecionados para exportação! ","Atenção.")
	Endif

Return

/*/{Protheus.doc} AGWMSA8A
Criada função de usuário para permitir chamar a Static Function que efetua o envio do pedido para o WMS
@type function
@version
@author Marcelo Alberto Lauschner
@since 18/06/2020
@param cPedFat, character, param_description
@param nInPos, numeric, param_description
@return return_type, return_description
/*/
User Function AGWMSA8A(cPedFat, nInPos, p_lTransf, p_cFil)

	Local nRet := 0

	Private cEstrategia	:= "Padrao"

	Default nInPos		:= 0
	Default p_lTransf	:= .T.
	Default p_cFil 		:= cFilAnt

	nRet := Iif(p_lTransf, stVS_Col(cPedFat, nInPos), Nil)

Return nRet


/*/{Protheus.doc} stVS_Col
//Grava o pedido nas tabelas de controle de Ordem de Separação
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return nRet, Numero de erros
@param cPedFat, characters, descricao
@param nInPos, numeric, descricao
@type Static Function
/*/
Static Function stVS_Col(cPedFat,nInPos)

	// Variável Array
	Local	aCB8ITENS		:= {}
	// Variável Caractere
	Local 	cQry 			:= ""
	Local	cNewOrdSep		:= ""
	Local	cDadosEtiq		:= ""
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cArmIntSpk		:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cC9Carga		:= ""
	Local 	cFilDest		:= Space(Len(cFilAnt))
	// Variável Lógica
	Local	lFirst			:= .T.
	Local	lRet			:= .F.
	// Variável Numérica
	Local	nRet			:= 0
	Local 	nMinDiasLote	:= 0
	Default nInPos			:= 0

	Begin Transaction
		// Posiciona apenas uma vez na Tabela para evitar excesso de select
		Dbselectarea("SC5")
		Dbsetorder(1)
		Dbseek(xFilial("SC5")+cPedFat)

		DbSelectArea("SA4")
		DbSetOrder(1)
		DbSeek(xFilial("SA4")+SC5->C5_TRANSP)

		//1=Diaria;2=Reposicao;3=Divergencia;4=Grupo Diarias;5=Rep.Diaria

		If !Empty(SC5->C5_TRANSP)
			cDadosEtiq	+= "TRANSP: " + Alltrim(sfNoAcento(SA4->A4_NREDUZ))
			cC9Carga	:= Alltrim(SA4->A4_COD)+"-"+Alltrim(sfNoAcento(A4_NREDUZ))
		Endif

		If SC5->C5_TIPO $ "D#B"
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
			If !Empty(cDadosEtiq)
				cDadosEtiq += ";"
			Endif
			cDadosEtiq	+= "CONSUMIDOR:" + Alltrim(sfNoAcento(SA2->A2_NOME))
			cDadosEtiq 	+= ";END:" + Alltrim(sfNoAcento(SA2->A2_END)) + " " + Alltrim(sfNoAcento(SA2->A2_COMPLEM)) + "-" + Alltrim(sfNoAcento(SA2->A2_BAIRRO))
			cDadosEtiq	+= ";CID:" + Alltrim(sfNoAcento(SA2->A2_MUN)) + "-" + SA2->A2_EST
			cDadosEtiq	+= ";CEP:" + SA2->A2_CEP
			cDadosEtiq	+= ";"

		Else
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
			If !Empty(cDadosEtiq)
				cDadosEtiq += ";"
			Endif
			cDadosEtiq	+= "CONSUMIDOR:" + Alltrim(sfNoAcento(SA1->A1_NREDUZ)) //+ Alltrim(sfNoAcento(SA1->A1_NOME)) +
			nMinDiasLote	:= SA1->A1_MDIAVLT

			// Concateno os dados depois de verificar o cliente, pois no campo do cliente será adicionado o número da Transferencia
			cDadosEtiq 	+= ";END:" + Alltrim(sfNoAcento(SA1->A1_END)) + " " + Alltrim(sfNoAcento(SA1->A1_COMPLEM)) + "-" + Alltrim(sfNoAcento(SA1->A1_BAIRRO))
			cDadosEtiq	+= ";CID:" + Alltrim(sfNoAcento(SA1->A1_MUN)) + "-" + SA1->A1_EST
			cDadosEtiq	+= ";CEP:" + SA1->A1_CEP
			cDadosEtiq	+= ";"

		Endif

		cQry := "SELECT C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_LOCAL,C9_ITEM,C9_PRODUTO,C9_QTDLIB,C9_SEQUEN,C9_LOTECTL,C9_CARGA,C6_LOTECTL "
		cQry += "  FROM " + RetSqlName("SC9") + " C9, " + RetSqlName("SB1") + " B1," + RetSqlName("SC6") + " C6," + RetSqlName("SF4") + " F4 "
		cQry += " WHERE C9.D_E_L_E_T_ = ' ' "
		cQry += "   AND B1.D_E_L_E_T_ = ' ' "
		cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
		cQry += "   AND B1_COD = C9_PRODUTO "
		cQry += "   AND B1_FILIAL = '" + xFilial("SB1")+ "' "
		cQry += "   AND F4.D_E_L_E_T_ =' ' "
		cQry += "   AND F4_CODIGO = C6_TES "
		cQry += "   AND F4_ESTOQUE = 'S' "
		cQry += "   AND F4_FILIAL = '"+ xFilial("SF4") + "' "
		cQry += "   AND C6.D_E_L_E_T_ = ' ' "
		cQry += "   AND C6_ITEM = C9_ITEM "
		cQry += "   AND C6_NUM = C9_PEDIDO "
		cQry += "   AND C6_FILIAL = '" + xFilial("SC6") + "' "
		cQry += "   AND C9_LOCAL IN " + FormatIn(cArmIntSpk,"#")
		cQry += "   AND C9_BLCRED = '  ' "
		cQry += "   AND C9_BLEST = '  ' "
		cQry += "   AND C9_ORDSEP = '      ' "
		cQry += "   AND C9_NFISCAL = '      ' "
		cQry += "   AND C9_SERIENF = '   ' "
		cQry += "   AND C9_PEDIDO =  '" +cPedFat+ "' "
		cQry += "   AND C9_FILIAL = '" + xFilial("SC9") + "' "
		cQry += " ORDER BY C9_ITEM,C9_SEQUEN"

		//ConOut(cQry )

		TCQUERY cQry NEW ALIAS "QC9"

		//MemoWrite("\A\FPDC_001.sql",cQry)

		While !Eof()
			If lFirst
				// Atualiza a sequencia correta  no SXE e SXF,
				DbSelectArea("CB7")
				DbSetOrder(1)
				DbGotop()
				Do While .T.
					cNewOrdSep := GetSxeNum("CB7","CB7_ORDSEP")
					If dbSeek( xFilial( "CB7" ) + cNewOrdSep )
						If __lSx8
							ConfirmSx8()
						EndIf
					Else
						Exit
					EndIf
				EndDo

				DbSelectArea("CB7")
				RecLock("CB7",.T.)
				CB7->CB7_FILIAL 	:= xFilial("CB7")
				CB7->CB7_ORDSEP 	:= cNewOrdSep    		// Numero Ordem
				CB7->CB7_PEDIDO		:= QC9->C9_PEDIDO		// Pedido Venda
				CB7->CB7_CLIENT		:= QC9->C9_CLIENTE		// Cliente
				CB7->CB7_LOJA		:= QC9->C9_LOJA			// Loja Cliente
				CB7->CB7_LOJENT		:= SC5->C5_LOJAENT		// Loja Entrega
				CB7->CB7_DTEMIS		:= dDatabase			// Data Emissão
				CB7->CB7_LOCAL		:= QC9->C9_LOCAL		// Armazém
				CB7->CB7_HREMIS		:= Time()			    // Hora Emissão
				CB7->CB7_STATUS		:= "0"				 	// Status 				0-Inicio;1-Separando;2-Sep.Final;3-Embalando;4-Emb.Final;5-Gera Nota;6-Imp.nota;7-Imp.Vol;8-Embarcado;9-Embarque Finalizado
				CB7->CB7_ORIGEM		:= "1"					// Origem separação		1=Pedido;2=Nota Fiscal;3=Producao
				CB7->CB7_TIPEXP		:= "00-Separacao"		// Tipo Expedição		00-Separcao,01-Separacao/Embalagem,02-Embalagem,03-Gera Nota 04-embarque
				CB7->CB7_TRANSP		:= SC5->C5_TRANSP		// Transportadora
				CB7->CB7_COND		:= SC5->C5_CONDPAG		// Condição Pagamento
				CB7->CB7_VOLEMI		:= "0"					// Volume Emitido		0=Nao;1=Sim
				MsUnlock()

				/* 13/02/19 - Comentado o trecho pois a Estratégia é selecionada por Carga e não mais por armazém
				// Verifica a estratégia
				DbSelectArea("NNR")
				DbSetOrder(1)
				If NNR->(FieldPos("NNR_XWMSES")) <> 0
				DbSeek(xFilial("NNR")+QC9->C9_LOCAL)
				If !Empty(NNR->XWMSES)
				cEstrategia	:=	Alltrim(NNR->NNR_XWMSES)
				Endif
				Endif
				*/
				lFirst	:= .F.
			Endif
			DbSelectArea("CB8")
			RecLock("CB8",.T.)
			CB8->CB8_FILIAL		:= xFilial("CB8")
			CB8->CB8_ORDSEP		:=	CB7->CB7_ORDSEP		// Numero Ordem
			CB8->CB8_ITEM		:= 	QC9->C9_ITEM		// Item Pedido
			CB8->CB8_PEDIDO		:= 	QC9->C9_PEDIDO		// Pedido de Venda
			CB8->CB8_PROD		:= 	QC9->C9_PRODUTO		// Código Produto
			CB8->CB8_LOCAL		:= 	QC9->C9_LOCAL		// Armazém
			CB8->CB8_QTDORI		:= 	QC9->C9_QTDLIB		// Quantidade Original
			CB8->CB8_SALDOS		:= 	QC9->C9_QTDLIB		// Saldo a Separar
			CB8->CB8_SALDOE		:= 	QC9->C9_QTDLIB		// Saldo a embalar
			CB8->CB8_SEQUEN		:= 	QC9->C9_SEQUEN		// Sequencia
			CB8->CB8_QTECAN		:= 	0					// Quantidade Cancelada
			CB8->CB8_LOTECT		:=  QC9->C9_LOTECTL		// Lote
			MsUnlock()

			// Verifica o limite de 999 itens, por causa do tamanho do campo.
			If CB7->CB7_NUMITE < 999
				RecLock("CB7",.F.)
				CB7->CB7_NUMITE   += 1
				MsUnlock()
			Endif

			DbSelectArea("SC9")
			DbSetOrder(1) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED
			If DbSeek(xFilial("SC9") + QC9->C9_PEDIDO + QC9->C9_ITEM +QC9->C9_SEQUEN  )
				RecLock("SC9",.F.)
				SC9->C9_ORDSEP 	:= cNewOrdSep
				SC9->C9_BLWMS	:= "03"
				MsUnlock()
				//C9_BLWMS:  
				// 01 - Bloqueio de Enderecamento do WMS/Somente SB2
				// 02 - Bloqueio de Enderecamento do WMS            
				// 03 - Bloqueio de WMS - Externo                   
				// 05 - Liberacao para Bloqueio 01                  
				// 06 - Liberacao para Bloqueio 02                  
				// 07 - Liberacao para Bloqueio 03      
			Endif

			Aadd(aCB8ITENS,{;
				QC9->C9_PRODUTO,;
				QC9->C9_QTDLIB,;
				QC9->C9_PEDIDO+QC9->C9_ITEM+QC9->C9_SEQUEN+QC9->C9_PRODUTO,;
				QC9->C6_LOTECTL,;
				IIf(!Empty(QC9->C6_LOTECTL),0,nMinDiasLote)})
			
			DbSelectArea("QC9")
			DbSkip()
		Enddo

		QC9->(DbCloseArea())

		// Se já existia uma ordem de separação para o pedido, efetua o estorno
		If nInPos > 0
			If !Empty(aSC9[nInPos,nPxEnviad])
				U_AGWMSA09((cFilAnt+aSC9[nInPos,nPxEnviad]+"-"+cPedFat))
			Endif
		Endif

		// Efetua chamada do Webservice que envia o Pedido para o WMS
		If Len(aCB8ITENS) > 0
			lRet := U_AGWMSA07((cFilAnt+cNewOrdSep+"-"+cPedFat),;
				aCB8ITENS,;
				cDadosEtiq	/*cInComent*/,;
				IIf(cPriorWMS == "*",sfRetPriori(SC5->C5_TRANSP,SC5->C5_CONDPAG,SC5->C5_CLIENTE,SC5->C5_LOJACLI,2),	cPriorWMS)	/*cInPrio*/,;
				cEstrategia	/*cInStrategyName*/,;
				/*cInDeliveryDate*/,;
				/*lInStartPicking*/,;
				/*lInCompleteOnly*/,;
				/*lInSepByCluster*/,;
				/*lInIsVAS*/ ,;
				Alltrim(SA4->A4_ENDPAD)/*cDestination*/,;
				cC9Carga /*cInCarga*/)
		Endif

		If !lRet
			MsgInfo("Retorno Falso na Função AGWMSA07 para o pedido " + cPedFat + " Ordem "+ cNewOrdSep+ ". Favor verificar analisar a mensagem de erro que foi apresentada!")
			nRet -= 1
			RollBackSX8()
			DisarmTransaction()
		Else
			If __lSx8
				ConfirmSx8()
			EndIf
		Endif

	End Transaction

Return nRet



/*/{Protheus.doc} sfNoAcento
//Ajusta texto removendo acentos e caracteres
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return cBuffer, Texto ajustado
@param cString, characters, descricao
@param lUpper, logical, descricao
@type Static Function sfNoAcento
/*/
Static Function sfNoAcento(cString,lUpper)

Return sfAjust(cString,.F.,lUpper)

Static Function sfOld()

	Local 		cChar  		:= ""
	Local 		nX     		:= 0
	Local 		nY     		:= 0
	Local 		cVogal 		:= "aeiouAEIOU"
	Local 		cAgudo 		:= "áéíóú"+"ÁÉÍÓÚ"
	Local 		cCircu 		:= "âêîôû"+"ÂÊÎÔÛ"
	Local 		cTrema 		:= "äëïöü"+"ÄËÏÖÜ"
	Local 		cCrase 		:= "àèìòù"+"ÀÈÌÒÙ"
	Local 		cTio   		:= "ãõÃÕ"
	Local 		cCecid 		:= "çÇ"
	Local		cOutros		:= "ºªº"+Chr(186)
	Local 		cCrlf	 	:= Chr(13)
	Local 		cRet		:= Chr(10)
	Local 		cBuffer		:= cString
	Default		lUpper		:= .T.

	For nX:= 1 To Len(cString)
		cChar := SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase+cCrlf +cRet
			nY:= At(cChar,cAgudo)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTio)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr("aoAO",nY,1))
			EndIf
			nY:= At(cChar,cCecid)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,SubStr("cC",nY,1))
			EndIf
			nY:= At(cChar,cCrlf)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,"")
			EndIf
			nY:= At(cChar,cRet)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar,"")
			EndIf
			nY:= At(cChar,cOutros)
			If nY > 0
				cBuffer := StrTran(cBuffer,cChar," ")
			EndIf
		Endif
	Next
	cString := StrTran( cString, CRLF, " " )

	For nX:=1 To Len(cBuffer)
		cChar:=SubStr(cBuffer, nX, 1)
		If (Asc(cChar) < 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|'
			cBuffer:=StrTran(cBuffer,cChar,".")
		Endif
	Next nX

	If lUpper
		cBuffer	:= Upper(cBuffer)
	Endif

Return cBuffer

Static Function sfAjust(cInChar,lOutJson,lUpper)

	Local	cOut		:= cInChar
	Local	aOut		:= {}
	Local	nO
	Default lOutJson	:= .F.
	Default	lUpper		:= .F.
	Aadd(aOut,{"á","\u00e1","a"})
	Aadd(aOut,{"à","\u00e0","a"})
	Aadd(aOut,{"â","\u00e2","a"})
	Aadd(aOut,{"ã","\u00e3","a"})
	Aadd(aOut,{"ä","\u00e4","a"})
	Aadd(aOut,{"Á","\u00c1","a"})
	Aadd(aOut,{"À","\u00c0","a"})
	Aadd(aOut,{"Â","\u00c2","a"})
	Aadd(aOut,{"Ã","\u00c3","a"})
	Aadd(aOut,{"Ä","\u00c4","a"})
	Aadd(aOut,{"é","\u00e9","e"})
	Aadd(aOut,{"è","\u00e8","e"})
	Aadd(aOut,{"ê","\u00ea","e"})
	Aadd(aOut,{"ê","\u00ea","e"})
	Aadd(aOut,{"É","\u00c9","e"})
	Aadd(aOut,{"È","\u00c8","e"})
	Aadd(aOut,{"Ê","\u00ca","e"})
	Aadd(aOut,{"Ë","\u00cb","e"})
	Aadd(aOut,{"í","\u00ed","i"})
	Aadd(aOut,{"ì","\u00ec","i"})
	Aadd(aOut,{"î","\u00ee","i"})
	Aadd(aOut,{"ï","\u00ef","i"})
	Aadd(aOut,{"Í","\u00cd","i"})
	Aadd(aOut,{"Ì","\u00cc","i"})
	Aadd(aOut,{"Î","\u00ce","i"})
	Aadd(aOut,{"Ï","\u00cf","i"})
	Aadd(aOut,{"ó","\u00f3","o"})
	Aadd(aOut,{"ò","\u00f2","o"})
	Aadd(aOut,{"ô","\u00f4","o"})
	Aadd(aOut,{"õ","\u00f5","o"})
	Aadd(aOut,{"ö","\u00f6","o"})
	Aadd(aOut,{"Ó","\u00d3","o"})
	Aadd(aOut,{"Ò","\u00d2","o"})
	Aadd(aOut,{"Ô","\u00d4","o"})
	Aadd(aOut,{"Õ","\u00d5","o"})
	Aadd(aOut,{"Ö","\u00d6","o"})
	Aadd(aOut,{"ú","\u00fa","u"})
	Aadd(aOut,{"ù","\u00f9","u"})
	Aadd(aOut,{"û","\u00fb","u"})
	Aadd(aOut,{"ü","\u00fc","u"})
	Aadd(aOut,{"Ú","\u00da","u"})
	Aadd(aOut,{"Ù","\u00d9","u"})
	Aadd(aOut,{"Û","\u00db","u"})
	Aadd(aOut,{"ç","\u00e7","c"})
	Aadd(aOut,{"Ç","\u00c7","c"})
	Aadd(aOut,{"ñ","\u00f1","n"})
	Aadd(aOut,{"Ñ","\u00d1","n"})
	Aadd(aOut,{"®","\u00d1","r"})
	Aadd(aOut,{"°","\u00d1"," "})
	Aadd(aOut,{"ª","\u00d1"," "})
	Aadd(aOut,{Chr(186),"\u00d1"," "})
	Aadd(aOut,{"´","\u00b4"," "})
	Aadd(aOut,{Chr(13),"\u0013"," "})
	Aadd(aOut,{Chr(10),"\u0010"," "})
	Aadd(aOut,{"/","\u0010","-"})

	Aadd(aOut,{"&","\u0026"," ","&amp;"})
	Aadd(aOut,{"<","\u0010"," ","&lt;"})
	Aadd(aOut,{">","\u0010"," ","&gt;"})
	Aadd(aOut,{'"',"\u0010"," ","&quot;"})
	Aadd(aOut,{"'","\u0027"," ","&#39;"})
	Aadd(aOut,{"Ø","\u00d8"," "," "})
	Aadd(aOut,{"½","\u00d8"," "," "})
	Aadd(aOut,{Chr(150),"\u00d1"," "})
	
	//ConOut("+------------------------------------+")
	//ConOut(cOut)
	If lOutJson
		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,2])
		Next nO
	Else
		//cOut	:= DecodeUTF8(cOut)
		//ConOut(cOut)

		For nO := 1 To Len(aOut)
			cOut	:= StrTran(cOut,aOut[nO,1],aOut[nO,3])
		Next nO

		cOut	:= Alltrim(Upper(cOut))
	Endif
	If lUpper
		cOut	:= Upper(cOut)
	Endif
	//ConOut(cInChar)
	//ConOut(cOut)
	//ConOut("+++------------------------------------+")

Return cOut


/*/{Protheus.doc} sfAltInverte
//Ajuste de Transportadoras em lote, alterando diversos pedidos de uma vez
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function sfAltInverte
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


/*/{Protheus.doc} sfLibPedCanc
//  Libera pedido que está cancelado no WMS para ser trabalhado no ERP novamente.
@author Marcelo Alberto Lauschnwer
@since 24/11/2018
@version 1.0
@return Nil
@type function
/*/
Static Function sfLibPedCanc()

	Local		cPedPos		:= aSC9[oSC9:nAt,nPxNumPed]
	Local		aAreaOld	:= GetArea()
	Local		cQry		:= ""

	If aSC9[oSC9:nAt,nPxStsWMS] <> "800"
		MsgInfo("Somente pedidos com status 800-Cancelado podem ser restaurados!")
		RestArea(aAreaOld)
		Return
	Endif

	cQry := "SELECT C9_PEDIDO,C9_CLIENTE,C9_LOJA,C9_LOCAL,C9_ITEM,C9_PRODUTO,C9_QTDLIB,C9_SEQUEN,C9_LOTECTL "
	cQry += "  FROM " + RetSqlName("SC9") + " C9 "
	cQry += " WHERE C9.D_E_L_E_T_ = ' ' "
	cQry += "   AND C9_BLCRED = '  ' "
	//cQry += "   AND (C9_BLEST = '02' OR (C9_LOTECTL <> ' ' AND C9_BLEST = ' ')) "
	cQry += "   AND C9_BLEST = '  ' "
	cQry += "   AND C9_ORDSEP <> '      ' "
	cQry += "   AND C9_NFISCAL = '      ' "
	cQry += "   AND C9_SERIENF = '   ' "
	cQry += "   AND C9_PEDIDO =  '" +cPedPos+ "' "
	cQry += "   AND C9_FILIAL = '" + xFilial("SC9") + "' "
	cQry += " ORDER BY C9_ITEM,C9_SEQUEN"

	TCQUERY cQry NEW ALIAS "QLC9"

	While !Eof()
		DbSelectArea("SC9")
		DbSetOrder(1) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO+C9_BLEST+C9_BLCRED
		If DbSeek(xFilial("SC9")+QLC9->C9_PEDIDO+QLC9->C9_ITEM+QLC9->C9_SEQUEN+QLC9->C9_PRODUTO)
			RecLock("SC9",.F.)
			SC9->C9_ORDSEP	:= " "
			MsUnlock()
		Endif

		QLC9->(DbSkip())
	Enddo
	QLC9->(DbCloseArea())



	RestArea(aAreaOld)
Return




/*/{Protheus.doc} sfResiduo
(Eliminar resíduo do pedido de venda posicionada)
@author MarceloLauschner
@since 21/04/2014
@version 1.0
@param cPedRes, character, (Número do pedido)
@return Nil
@example
(examples)
@see (links_or_references)
/*/
Static Function sfResiduo(cPedRes,cNumOrdSep)

	Local 		aAreaOld		:= GetArea()
	Local		aSC6Bk			:= {}
	Local		cPergMta		:= ""
	Local		aRestPerg		:= sfRestPerg(.T./*lSalvaPerg*/,/*aPerguntas*/,9/*nTamSx1*/)
	Local		iZ
	Local     	cRetStatus		:= ""

	// Verifica se houve envio do pedido para o WMS
	If !Empty(cNumOrdSep)

		U_AGWMSA09((cFilAnt+cNumOrdSep+"-"+cPedRes),@cRetStatus,.T.)

		/*0 bruto (ainda nao pode ser separado, o wms nao selecionou os estoques)
			300 modificável (pode ser separado)
			500 iniciado (começou a separação)
			550 pendente
			600 coletado (totalmente separado)
			700 finalizado (foi feito o expedir)
			800 cancelado
		*/
		If  Substr(cRetStatus,1,3) $ "000#300#   "
			If MsgYesNo("Deseja estornar o Pedido no WMS ?", ,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
				U_AGWMSA09((cFilAnt+cNumOrdSep+"-"+cPedRes),@cRetStatus,.F.,.T.)
			Else
				sfRestPerg(/*lSalvaPerg*/,aRestPerg/*aPerguntas*/,/*nTamSx1*/)
				RestArea(aAreaOld)
				Return
			Endif
		Else
			MsgAlert("Status do pedido '" + cRetStatus + "' não permite alteração ou eliminação do pedido no sistema",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			sfRestPerg(/*lSalvaPerg*/,aRestPerg/*aPerguntas*/,/*nTamSx1*/)
			RestArea(aAreaOld)
			Return
		Endif
	Endif

	// Pergunta se deseja eliminar realmente os resíduos do pedido
	If MsgYesNo("Confirma o Estorno da liberação para todos os itens liberados do pedido para eliminação de resíduo?","'AGWMSA08.PRW.sfResiduo' - Atenção!")

		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+cPedRes)
		While !Eof() .And. SC6->C6_NUM == cPedRes
			If SC6->C6_QTDENT < SC6->C6_QTDVEN
				Aadd(aSC6Bk,{SC6->(Recno()),SC6->C6_BLQ})

				DbSelectArea("SC9")
				DbSetOrder(1)
				If !DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
					RecLock("SC6",.F.)
					If SC6->C6_QTDEMP > 0
						SC6->C6_QTDEMP	:= 0
					Endif
					If SC6->C6_QTDEMP2 > 0
						SC6->C6_QTDEMP2	:= 0
					Endif
					MsUnlock()
				Endif

				RecLock("SC6",.F.)
				SC6->C6_BLQ 	:= " "
				MsUnlock()
			Endif
			DbSelectArea("SC6")
			dbSkip()
		EndDo

		// Localiza istens liberados e efetua estorno
		DbSelectArea("SC9")
		DbSetOrder(1)
		DbSeek(xFilial("SC9")+cPedRes)
		While !Eof() .And. SC9->C9_PEDIDO == cPedRes
			If SC9->C9_BLEST <> "10" .And. SC9->C9_BLCRED <> "10" //.And. !(Alltrim(SC9->C9_FLGENVI) $ "E")
				DbSelectArea("SC6")
				DbSetOrder(1)
				If DbSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM)
					SC9->(a460Estorna())
				Endif
			EndIf
			DbSelectArea("SC9")
			dbSkip()
		EndDo


		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+cPedRes)
		While !Eof() .And. SC6->C6_NUM == cPedRes
			If SC6->C6_QTDENT < SC6->C6_QTDVEN

				RecLock("SC6",.F.)
				If SC6->C6_QTDEMP > 0
					SC6->C6_QTDEMP	:= 0
				Endif
				If SC6->C6_QTDEMP2 > 0
					SC6->C6_QTDEMP2	:= 0
				Endif
				MsUnlock()
			Endif
			DbSelectArea("SC6")
			dbSkip()
		EndDo

	Else
		sfRestPerg(/*lSalvaPerg*/,aRestPerg/*aPerguntas*/,/*nTamSx1*/)
		RestArea(aAreaOld)
		Return
	Endif

	// Atualiza perguntas da rotina MATA500
	cPergMta := PADR("MTA500",Len(SX1->X1_GRUPO))
	U_GravaSX1(cPergMta,"01",100)
	U_GravaSX1(cPergMta,"02",CTOD("  /  /   "))
	U_GravaSX1(cPergMta,"03",dDataBase	+7)
	U_GravaSX1(cPergMta,"04",cPedRes)
	U_GravaSX1(cPergMta,"05",cPedRes)
	U_GravaSX1(cPergMta,"06",1)
	U_GravaSX1(cPergMta,"07"," ")
	U_GravaSX1(cPergMta,"08","ZZZ")
	U_GravaSX1(cPergMta,"09",1)
	U_GravaSX1(cPergMta,"10",CTOD("  /  /   "))
	U_GravaSX1(cPergMta,"11",dDataBase+30)

	Mata500()
	// Efetua leitura dos itens da SC6 caso não tenha sido eliminado o resíduo, restaurando o bloqueio C6_BLQ para evitar liberações
	// por causa de ter chamado a MATA500
	For iZ := 1 To Len(aSC6Bk)
		DbSelectArea("SC6")
		DbGoto(aSC6Bk[iZ,1])
		If Alltrim(SC6->C6_BLQ) <> "R" .And. SC6->C6_QTDENT < SC6->C6_QTDVEN
			RecLock("SC6",.F.)
			SC6->C6_BLQ := aSC6Bk[iZ,2]
			MsUnlock()
		Endif
	Next
	sfRestPerg(/*lSalvaPerg*/,aRestPerg/*aPerguntas*/,/*nTamSx1*/)
	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfRestPerg
(Salva e restaura perguntas para controle da Rotina)
@author MarceloLauschner
@since 22/04/2014
@version 1.0
@param lSalvaPerg, ${param_type}, (Descrição do parâmetro)
@param aPerguntas, array, (Descrição do parâmetro)
@param nTamSx1, numérico, (Descrição do parâmetro)
@return array, Perguntas num vetor
@example
(examples)
@see (links_or_references)
/*/
Static Function sfRestPerg(lSalvaPerg,aPerguntas,nTamSx1)

	Local ni
	DEFAULT lSalvaPerg	:=.F.
	Default nTamSX1		:= 40
	DEFAULT aPerguntas	:=Array(nTamSX1)

	For ni := 1 to Len(aPerguntas)
		If lSalvaPerg
			aPerguntas[ni] := &("mv_par"+StrZero(ni,2))
		Else
			&("mv_par"+StrZero(ni,2)) :=	aPerguntas[ni]
		EndIf
	Next ni

Return(aPerguntas)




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
			MsAguarde({|| Sleep(1000) }, "Semaforo de processamento... tentativa "+ALLTRIM(STR(nTentativas)), "Lock "+cKeyLock+" em uso por outro usuário.")
			nTentativas++

			If nTentativas > 2
				// Se for o Administrador força a liberação do bloqueio
				If RetCodUsr() $ GetNewPar("MVSPARK8LB","000000")
					If MsgYesNo("Não foi possível acesso exclusivo para rotina de envio de pedidos. Forçar acesso mesmo assim ?")
						UnLockByName(cKeyLock,.F.,.F.,.T.)
						Return .T.
					Endif

					If !MsgYesNo("Lock "+cKeyLock+" em uso por outro usuário. Tentar novamente?")
						Return .F.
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
