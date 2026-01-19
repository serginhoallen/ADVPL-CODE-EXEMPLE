#Include 'Protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "TOPCONN.ch"



/*/{Protheus.doc} M410LIOK
//TODO Ponto de Entrada na Validação da Linha do Pedido de Venda
@author marcio.borges
@since 08/11/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
User Function M410LIOK
	Local aArea := GetArea()
	Local aSC6  := SC6->(GetArea())
	Local aSC5  := SC5->(GetArea())
	Local _Prg  := FUNNAME()
	Local x := 0
	Local FazTeste:= .t.
	Local VemdaMed:= .F.

	Private nCorRet := ""

	If File("C:\TEMP\CHAMADA_M410LIOK.TXT")
		hdl := FOpen("C:\TEMP\CHAMADA_M410LIOK.TXT", 1)
		FSeek(hdl,0,2)
	Else
		if ! ExistDir("C:\TEMP")  
			nRet := MakeDir( "C:\TEMP")
			if nRet != 0
				MsgInfo( "Não foi possível criar o diretório c:\temp . Erro: " + cValToChar( FError() ) )
				Return
			endif
		endif     
		hdl := FCreate("C:\TEMP\CHAMADA_M410LIOK.TXT", 0)
	Endif
	FWrite(hdl,"Funname -> "+_Prg+CHR(13)+CHR(10))
	For x := 1 to Len(ProcName())
		FWrite(hdl,'PROCNAME( ' + str(x) + ') = ' + ProcName(x)+CHR(13)+CHR(10))
	Next
	FWrite(hdl,'INCLUI ->  (' + iif(INCLUI,".T.",".F.") + ') = ' + CHR(13)+CHR(10))
	FWrite(hdl,'ALTERA ->  (' + iif(ALTERA,".T.",".F.") + ') = ' + CHR(13)+CHR(10))
	FClose(hdl)


	// TESTE PARA VER SE A CHAMADA OCORREU DA IMPORTACAO - usando MSExecauto -
	// quando a inclusao pé automatica nao cria os objeto de manipulaçãio dos dados para testar
	// o que acarretará em ERRO quando forem testar os dados.


	If FWIsInCallStack("GERAPEDIDO")
		FazTeste:= .f.
	Endif

	If FWIsInCallStack("CNTA120")
		VemdaMed:= .T.
	Endif

	_lLinhaOk := .T.
	
	// #################################################
	// ## validação Pedidos com Produtos em Contratos ##
	// #################################################
	
	If !VemdaMed  //Se for inclusão de pedido que não veio do gestão de contratos
	
		If Empty(aCols[n,GdFieldPos("C6_ITEMED")])
			_cProd := aCols[n,GdFieldPos("C6_PRODUTO")]
			cSql := ""
			cSql += "SELECT '1' FROM " + RetSqlName("CNB") + " B  INNER JOIN " + RetSqlName("CNC") + " C  ON CNC_FILIAL = CNB_FILIAL AND CNC_NUMERO = CNB_CONTRA " 
			cSql += " WHERE CNB_FILIAL = '"+ xFilial("CNB") +  "' AND B.D_E_L_E_T_ <> '*'  AND CNB_PRODUT = '"+ _cProd + "' AND CNB_SLDMED > 0" 
			cSql += " AND CNC_CLIENT= '"+ M->C5_CLIENTE +"'   AND CNC_LOJACL = '"+ M->C5_LOJACLI + "' "
			cSql += " AND EXISTS ( SELECT '1' FROM  " + RetSqlName("CN9") + " N9 WHERE CN9_FILIAL = CNB_FILIAL AND N9.D_E_L_E_T_ <> '*' AND CN9_NUMERO =  CNB_CONTRA  AND CN9_SITUAC ='05' )"
			
			MyQuery(cSql,"_TMP")
			If _TMP->(!EOF())
				Aviso("VALIDAÇÃO",'O Produto ' + AllTrim(_cProd) + " possui contrato em aberto no Gestão de Contratos, não pode ser utilizado em pedidos manuais",{"Ok"},3)
				_lLinhaOk := .F.
			Endif
			
			//Avisa se possui contrato eventual com o Cliente - Te liga aí 
		
		Endif
	Endif
	
	
	
	
	
	if _lLinhaOk .And. FazTeste 
		_cProd := aCols[n,2]
		_cPrioridade := aCols[n,8]
		_cArm := aCols[n,15]
		_cC5_CLIENTE := M->C5_CLIENTE
		_cC5_LOJACLI := M->C5_LOJACLI
		if len(alltrim(_cPrioridade)) = 0 
			M->C6_PRIORI := M->C5_PRIORI
			Aviso("VALIDAÇÃO",'SEM PRIORIDADE, COD: ' + _cProd,{"Ok"},3)
			// _lLinhaOk := .F.
		endif
		if INCLUI
			// alert ('Vendo pendencias cliente: ' + _cC5_CLIENTE + ' / Produto: ' + _cProd)
			DbSelectArea("SC6")
			DbSetOrder(5)
			If DbSeek(xFilial("SC6") + _cC5_CLIENTE + _cC5_LOJACLI + _cProd)
				do while SC6->(!Eof()) .and. (SC6->C6_CLI=_cC5_CLIENTE) .and. (SC6->C6_LOJA=_cC5_LOJACLI) .and. (SC6->C6_PRODUTO=_cProd)
					_saldo_ := SC6->C6_QTDVEN - SC6->C6_QTDENT
					if (_saldo_ > 0) .and. (SC6->C6_BLQ = '  ')
						alert ('Saldo em pedido do Item: ' + _cProd + ' / Pedido :' + SC6->C6_NUM + ' Qtd: ' + TRANSFORM((SC6->C6_QTDVEN - SC6->C6_QTDENT),PesqPict("SC6","C6_QTDVEN")) + ' Entrega :' + dtoc(SC6->C6_ENTREG))
					endif
					SC6->( dbSkip() )
				end do                                                             
			Endif
			if alltrim(_cArm) = "AI"
				alert ('O Produto ' + _cProd + ' esta no armazem AI Verifique a TES para venda de Venda de Imobilizado ')   
			endif
			if !VemdaMed
				// u_SLDINSUF() //#27976, item #20.
			endif
		endif
	endif  

	RestArea( aArea )
	RestArea(aSC6)
	RestArea(aSC5)

	
return(_lLinhaOk)


User Function SLDINSUF()

	oGetDad:oBrowse:lUseDefaultColors := .F.
	oGetDad:oBrowse:SetBlkBackColor({|| GETDCLR(aCols,n)})
	oGetDad:Refresh()
return 

// ##################################################################
// ## aq a função para mudar a cor de acordo com a regra que criei ##
// ##################################################################
Static Function GETDCLR(aLinha,nLinha) // controla as cores da linha
	Local nCor1    := RGB(255,165,0)
	Local nCor2    := RGB(152,251,152)
	// 16776960 // Ciano - RGB(0,255,255)
	Local nCor3    := RGB(255,255,255) // Branco - RGB(255,255,255)
	//Local nRet     := nCor3
	
	nCorRet  := nCor3
	//99=CMZC;97=CDAJU;01=LOJA ;00=DEFINA CD;NN=SEM ESTOQUE       

	IF SETEMTK() = 2  // SALDO INSUFICIENTE  
		nCorRet := nCor1
	EndIf

	IF SETEMTK() = 3  // SALDO INSUFICIENTE   - a Classificar
		nCorRet := nCor2
	EndIf
	
	//Samuel Schneider - Solutio It - 02/06/19
	//validar se a data de validade  do lote com a data da inclusao do pedido é menor que 10 dias
	//troca cor da linha para sinalisar que lote esta com data do vencimento proximo. 
	if GetMv("ES_SELLOTE")
		nCorRet := u_ValidDtaLote(aLinha,nLinha,nCorRet)//Funcao contida no fonte SELECLOTE.PRW
	endIf
	
Return nCorRet 


Static Function SETEMTK()
	// Função chamada via Validação do Campo M-> C6_QTDVEN
	// Parametros M->C6_PRODUTO,M->C6_QTDVEN
	local oNDlg,oSay
	Local aArea := GetArea()
	Local _QTDB := 0 
	Local _QTDAC := 0
	_Produto := aCols[n,GdFieldPos("C6_PRODUTO")]
	_Qtdven  := aCols[n,GdFieldPos("C6_QTDVEN")]
	DbSelectArea("SB2")      
	DbSetOrder(1)            
	DbGoTop()
	If DbSeek(xFilial("SB2")  + _Produto)
		While !EOF() .and. (SB2->B2_COD=_Produto)
			if SB2->B2_LOCAL<>'EX'
				dbSkip()
				loop
			endif 
			_QTDB += (SB2->B2_QATU - (SB2->B2_RESERVA + SB2->B2_QEMP + SB2->B2_QACLASS))
			_QTDAC += SB2->B2_QACLASS
			dbSkip()
		enddo
		if _Qtdven > _QTDB
			if _QTDAC > 0
				if ( _QTDAC + _QTDB) >= _Qtdven
					//          MsgInfo('Existem Quantidades a Endereçar/Classificar.' + chr(13) + chr(10) + 'Com estas Quantidades pode atender o Item ', "VERIFICAÇÃO ESTOQUE")
					//DEFINE MSDIALOG oNDlg TITLE "VERIFICAÇÃO ESTOQUE" FROM 000, 000  TO 360, 600 COLORS 0, 16777215 PIXEL
					//oSay:= tSay():New(10,10,{||"Existem Quantidades a Endereçar/Classificar. Com estas Quantidades pode atender o Item "},oNDlg,,,,,,.T.,CLR_BLACK,CLR_RED,100,20)
					// Say( 010,010, "TEXTO TESTE",,,,4)
					//@ 010,010 SAY "Transp.    :" OF oNDlg PIXEL SIZE 070,009
					//@ 010,070 MSGET _nC5_TRANSP PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNDlg PIXEL SIZE 80,009 HASBUTTON 
					//@ 030,010 BUTTON '&Sai' SIZE 55 ,15 ACTION  oNDlg:End() Of oNDlg PIXEL
					//ACTIVATE MSDIALOG oNDlg CENTERED

					RestArea( aArea )
					return(3)
				else
					//          MsgInfo('Existem Quantidades a Endereçar/Classificar. ' + chr(13) + chr(10) + ' Mas mesmo assim insuficiente para atender o Item' , "VERIFICAÇÃO ESTOQUE")
					//DEFINE MSDIALOG oNDlg TITLE "VERIFICAÇÃO ESTOQUE" FROM 000, 000  TO 360, 600 COLORS 0, 16777215 PIXEL
					//oSay:= tSay():New(10,10,{||"Existem Quantidades a Endereçar/Classificar. Mas mesmo assim insuficiente para atender o Item  "},oNDlg,,,,,,.T.,CLR_BLACK,CLR_CYAN,100,20)
					//@ 010,010 SAY "Transp.    :" OF oNDlg PIXEL SIZE 070,009
					//@ 010,070 MSGET _nC5_TRANSP PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNDlg PIXEL SIZE 80,009 HASBUTTON 
					//@ 030,010 BUTTON '&Sai' SIZE 55 ,15 ACTION  oNDlg:End() Of oNDlg PIXEL
					//ACTIVATE MSDIALOG oNDlg CENTERED
					RestArea( aArea )
					return(2)
				endif   
			endif 
			//    MsgInfo('Sem estoque para anteder este Item.', "VERIFICAÇÃO ESTOQUE")
			//DEFINE MSDIALOG oNDlg TITLE "VERIFICAÇÃO ESTOQUE" FROM 000, 000  TO 360, 600 COLORS 0, 16777215 PIXEL
			//oSay:= tSay():New(10,10,{||"Sem estoque para anteder este Item"},oNDlg,,,,,,.T.,CLR_BLACK,CLR_CYAN,100,20)
			//@ 010,010 SAY "Transp.    :" OF oNDlg PIXEL SIZE 070,009
			//@ 010,070 MSGET _nC5_TRANSP PICTURE PesqPict('SC5','C5_TRANSP') F3 CpoRetF3('C5_TRANSP','SA4') OF oNDlg PIXEL SIZE 80,009 HASBUTTON 
			//@ 030,010 BUTTON '&Sai' SIZE 55 ,15 ACTION  oNDlg:End() Of oNDlg PIXEL
			//ACTIVATE MSDIALOG oNDlg CENTERED
			RestArea( aArea )
			return(2)
		endif
	elseif len(alltrim(_Produto))>0 
		///msgInfo('Estoque zerado.', "VERIFICAÇÃO ESTOQUE")
		RestArea( aArea )
		return(2)
	endif
	RestArea( aArea )
return(1)


//####################################
//## Consulta SQL ao banco de dados ##
//####################################
Static Function MyQuery( cQuery , cursor )

	IF SELECT( cursor ) <> 0
		dbSelectArea(cursor)
		DbCloseArea(cursor)
	Endif

	TCQUERY cQuery NEW ALIAS (cursor)

Return
