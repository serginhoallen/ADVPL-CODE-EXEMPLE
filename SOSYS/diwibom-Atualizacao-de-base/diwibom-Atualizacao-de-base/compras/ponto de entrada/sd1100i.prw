#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SD1100I  º Autor ³ Jose Vergani       º Data ³  Jul/2008   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada apos a gravacao do sd1 (nf de entrada)    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Divibom                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SD1100I()
	
	Local _aAmb     := U_SalvaAmb()
	
	Local _aArea    := GetArea()
	Local _Calcula  := ALLTRIM(FBUSCACPO("SF4",1,xFilial("SF4")+sd1->d1_tes,"F4_CALCLIT"))
	Local _lCondic  := iif(_Calcula == "S" , .T. , .F. )
	Local _nQtLitr  := sd1->d1_quant * FBUSCACPO("SB1",1,xFilial("SB1")+sd1->d1_cod,"B1_DCONV") //sd1->d1_qtsegum //Troca_Segunda_Unidade //20230606 - Troca_Segunda_Unidade
	Local _nQtCaix  := sd1->d1_quant
	Local _nValor   := sd1->d1_total
	Local _cNumnf   := sd1->d1_doc
	Local _cSernf   := sd1->d1_serie
	Local _cFornf   := sd1->d1_fornece
	Local _cLojnf   := sd1->d1_loja
	Local _cAno     := strzero(year(sd1->d1_dtdigit) , 4)
	Local _cMes     := strzero(month(sd1->d1_dtdigit) , 2)
	Local _cCodGru  := sd1->d1_grupo
	Local _cVended  := ""
	Local _cCodSub  := FBUSCACPO("SB1",1,xFilial("SB1")+sd1->d1_cod,"B1_SUBGPO")
	Local _cProdut  := sd1->d1_cod
	Local _xCod     := ""
	Local _cPedido	:= SD1->D1_PEDIDO //20180927
	Local _cItPed	:= SD1->D1_ITEMPC //20180927
	
	Public xNumMov  := SPACE(06)
	
	_aAreaSD1 := GetArea()
	RecLock("SD1",.F.)
	SD1->D1_DESCRI := SD1->D1_DESCRI
	MsUnlock("SD1")
	RestArea(_aAreaSD1)
	
	_lAchou := .f.
	
	If !empty(SD1->D1_NFORI)
		
		if alltrim(SD1->D1_COD) == "999935"  // provavelmente conservadora
			
			//se a descrição conter as palavar conservadora/carrino/quiosque
			If "CONSERVADORA" $ ALLTRIM(SD1->D1_DESCRI) .or. ;
			 	"CARRINHO" $ ALLTRIM(SD1->D1_DESCRI) .or. ;
			 	"QUISOQUE" $ ALLTRIM(SD1->D1_DESCRI) 
			//If ALLTRIM(SD1->D1_DESCRI) $ ("CONSERVADORA/CARRINHO/QUISOQUE")
				
				_xCod := _SelCons(_cNumnf,_cSernf,_cFornf,_cLojnf, @xNumMov)
				
				_aAreaX := GetArea()
				RecLock("SD1",.F.)
				SD1->D1_CODBEM := _xCod
				MsUnlock("SD1")
				RestArea(_aAreaX)
				
				//Grava o numero da movimentacao
				If !Empty(xNumMov)
					_aAreaSF1 := GetArea()
					DbSelectArea("SF1")
					DbSetOrder(1)
					If DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA,.T.)
						RecLock("SF1",.F.)
						SF1->F1_CODMOVI := xNumMov
						MsUnlock("SF1")
					EndIf
					RestArea(_aAreaSF1)
				EndIf
				
			EndIf
		Endif
		
		
		
		//20160331 - verificar se é um devolução de nota que teve indenização paga. Deve limpar a SZD e restaurar condição da da indenização
				
		//Deleta a indenizacao paga pela nota
		_aAreaSZD := GetArea()
		dbselectarea("SZD")
		dbsetorder(3)
		If dbseek(xFilial("SZD")+SD1->D1_SERIORI+SD1->D1_NFORI) // se encontrou registro na SZD. Teve indenização para esta venda
			_cCodigo := SZD->ZD_CODIGO
			_nValor  := SZD->ZD_VALOR
			reclock("SZD",.f.)
			dbdelete()
			msunlock("SZD")
			
			
			_aAreaSZB := GetArea()
			dbselectarea("SZB")
			dbsetorder(1)
			If dbseek(xFilial("SZB")+_cCodigo)
				reclock("SZB",.F.)
				ZB_SALDO := ZB_SALDO + _nValor
				IF ZB_SALDO==ZB_TOTAL
					// aberto
					//ZB_SITUA := "6"
					ZB_SITUA := "11"
				ELSEIF (ZB_SALDO>0 .AND. ZB_SALDO < ZB_TOTAL)
					// pagto parcial
					//ZB_SITUA := "7"
					ZB_SITUA := "11"
				ELSE
					// pagto total
					//ZB_SITUA := "8"
					ZB_SITUA := "12"
				ENDIF
				msunlock("SZB")
			endif
			RestArea(_aAreaSZB)
						
		Endif
		RestArea(_aAreaSZD)
		
	EndIf
	
	//Devolucao de venda
	if sd1 -> d1_tipo == "D"
		
		_cVended := fBuscaCpo("SF2",1,xFilial("SF2")+sd1->d1_nfori+sd1->d1_seriori,"F2_VEND1" )
		
		//Acumulado de vendas
		If _lCondic
			_aAreaSZY := GetArea()
			DbSelectArea("SZY")
			DbSetOrder(1)
			If DbSeek(xFilial("SZY")+sd1->d1_fornece+sd1->d1_loja+_cAno+_cMes+_cCodGru+_cCodSub)
				// retorna acumula totais de venda
				Reclock("SZY",.F.)
				szy->zy_litros := szy->zy_litros - _nQtLitr
				szy->zy_valor  := szy->zy_valor  - _nValor
				MsUnLock("SZY")
				// caso tenha ficado zerado o registro deleta
				If SZY->ZY_LITROS == 0
					DbSelectArea("SZY")
					RecLock("SZY",.F.)
					DbDelete()
					MsUnLock("SZY")
				Endif
				U_FB115FAT(sd1->d1_fornece, sd1->d1_loja)
			EndIf
			RestArea(_aAreaSZY)
		EndIf
		
		//Rotina que grava metas atingidas vendedor + mesano + grupo
		_aAreaSZN := GetArea()
		DbSelectArea("SZN")
		DbSetOrder(1)
		If DbSeek(xFilial("SZN")+_cMes+_cAno+_cVended+_cCodGru) .and. _lCondic
			If szn->zn_ating > 0
				RecLock("SZN",.F.)
				szn->zn_ating := szn->zn_ating - _nQtLitr
				MsUnLock("SZN")
			EndIf
		EndIf
		RestArea(_aAreaSZN)
		
		//Rotina que grava metas atingidas vendedor + anomes + produto
		_aAreaSZM := GetArea()
		DbSelectArea("SZM")
		DbSetOrder(1)
		If DbSeek(xFilial("SZM")+_cVended+_cAno+_cMes+_cProdut) .and. _lCondic
			If szm->zm_aticxs > 0
				RecLock("SZM",.F.)
				szm->zm_aticxs := szm->zm_aticxs - _nQtCaix
				msunlock("SZM")
			EndIf
		EndIf
		RestArea(_aAreaSZM)
		
	endif
	
	//20180927 - Chama função para vincular no pedido de compra os dados da NF de Entrada
	If !Empty(_cPedido)
		PedCom(_cProdut,_cPedido,_cItPed)
	EndIf

	U_SalvaAmb(_aAmb)
	
	RestArea(_aArea)
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SD1100I   ºAutor  ³Microsiga           º Data ³  02/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para a selecao de conservadora, apresenta tela para  º±±
±±º          ³o usuario com a(s) conservadora(s) que o cliente possui     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _SelCons(_cNumnf,_cSernf,_cFornf,_cLojnf, xNumMov)
	
	Local _aArea    := GetArea()
	Local _aAreaQry := {}
	Local cTmpAlias := ""
	Local _sQuery   := ""
	Local xConserv  := Space(16)
	Local nX        := 0
	Local _nCont    := 0
	
	Local oEdit1
	Local oEdit2
	Local oOk 	   := LoadBitmap( GetResources(), "LBOK" )
	Local oNo 	   := LoadBitmap( GetResources(), "LBNO" )
	
	Private _oDlg
	Private _oDlg2
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.
	
	// Privates das ListBoxes
	Private aListBox1 := {}
	Private oListBox1
	
	//SELECIONA AS CONSERVADORAS DO CLIENTE
	_aAreaQry := GetArea()
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT ST9.T9_CODBEM, "
	_sQuery += "        ST9.T9_NOME "
	_sQuery += "   FROM "+RetSqlName("ST9")+" ST9 "
	_sQuery += "  WHERE ST9.D_E_L_E_T_ = '' "
	_sQuery += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
	_sQuery += "    AND ST9.T9_CLIENTE = '"+_cFornf+"' "
	_sQuery += "    AND ST9.T9_LOJACLI = '"+_cLojnf+"' "
	_sQuery += " ORDER BY ST9.T9_CODBEM "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.F.)
	While !(cTmpAlias)->(Eof())
		
		Aadd(aListBox1,{.F.,(cTmpAlias)->T9_CODBEM,(cTmpAlias)->T9_NOME})
		
		(cTmpAlias)->(DbSkip())
	EndDo
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aAreaQry)
	
	If Len(aListBox1) > 0
		
		While Empty(xConserv) .And. _nCont == 0
			
			//APRESENTA TELA PARA USUARIO
			DEFINE MSDIALOG _oDlg TITLE "Conservadora(s)" FROM 319,350 TO 531,719 PIXEL
			@ 003,008 Say "Voce deve informar o codigo da conservadora que sera retirada" Size 156,008 COLOR CLR_BLUE PIXEL OF _oDlg
			@ 011,008 Say "do cliente nesta nota fiscal."      Size 066,008 COLOR CLR_BLUE PIXEL OF _oDlg
			@ 019,036 Say "IMPORTANTE: Somente selecione uma!" Size 098,008 COLOR CLR_RED PIXEL OF _oDlg
			@ 094,143 Button "OK" Size 037,012 ACTION(_oDlg:END()) PIXEL OF _oDlg
			@ 029,008 ListBox oListBox1 Fields ;
				HEADER "","Codigo","Descricao";
				Size 172,061 Of _oDlg Pixel;
				ColSizes 50,50;
				On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
			
			oListBox1:SetArray(aListBox1)
			
			oListBox1:bLine := {|| {If(aListBox1[oListBox1:nAT,1],oOk,oNo),;
				aListBox1[oListBox1:nAT,02],;
				aListBox1[oListBox1:nAT,03]}}
			
			ACTIVATE MSDIALOG _oDlg CENTERED
			
			//BUSCA O CODIGO DA CONSERVADORA SELECIONADA
			For nX:=1 To Len(aListBox1)
				If aListBox1[nX][1] == .T.
					xConserv := aListBox1[nX][2]
					_nCont ++
				EndIf
			Next nX
			
			//USUARIO EXECUTOU OPERACAO ILEGAL
			If _nCont == 0
				MsgAlert("Pelo Menos Uma Conservadora Deve Ser Selecionada.")
				_nCont   := 0
				xConserv := ""
			ElseIf _nCont > 1
				MsgAlert("Somente Deve Ser Selecionada Uma Conservadora Por Nota Fiscal.")
				_nCont   := 0
				xConserv := ""
			EndIf
			
		EndDo
		
		//APRESENTA TELA PARA A SELECAO DA MOVIMENTACAO DE CONSERVADORA
		Do While Empty(xNumMov)
			
			DEFINE MSDIALOG _oDlg2 TITLE "Selecao de Movimentacao" FROM 236,285 TO 335,622 PIXEL
			@ 005,045 MsGet oEdit2 Var xNumMov F3 "SZK" ;
				Valid (NaoVazio(xNumMov) .And. ExistCpo("SZK",xNumMov)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
			@ 006,004 Say "Movimentacao:" Size 038,008 COLOR CLR_BLACK PIXEL OF _oDlg
			DEFINE SBUTTON FROM 035,137 TYPE 1 ENABLE OF _oDlg2 ACTION (_oDlg2:End())
			ACTIVATE MSDIALOG _oDlg2 CENTERED
			
		EndDo
		
		//GRAVACAO PARA O CONTROLE DE DOCUMENTOS
		_aAreaZZ0 := GetArea()
		DbSelectArea("ZZ0")
		DbSetOrder(1)
		If !(DbSeek(xFilial("ZZ0")+_cNumnf+_cSernf+_cFornf+_cLojnf+xConserv))
			RecLock("ZZ0",.T.)
			ZZ0->ZZ0_FILIAL := xFilial("ZZ0") //filial
			ZZ0->ZZ0_NUMNF  := _cNumnf        //numero da nota fiscal
			ZZ0->ZZ0_SERIE  := _cSernf        //serie da nota fiscal
			ZZ0->ZZ0_CODCLI := _cFornf        //codigo do cliente
			ZZ0->ZZ0_LOJA   := _cLojnf        //loja do cliente
			ZZ0->ZZ0_CODBEM := xConserv       //numero da conservadora
			ZZ0->ZZ0_RETORN := "N" 				 //nao retornou o documento
			ZZ0->ZZ0_TPNOTA := "2" 				 //retirada
			ZZ0->ZZ0_DTENV  := ddatabase      //data de retirada
			MsUnlock("ZZ0")
		EndIf
		RestArea(_aAreaZZ0)
		
		//ATUALIZA O CADASTRO DE BENS
		_aAreaST9 := GetArea()
		DbSelectArea("ST9")
		DbSetOrder(1)
		If DbSeek(xFilial("ST9")+xConserv)
			RecLock("ST9",.F.)
			ST9->T9_CLIENTE := "001839"
			ST9->T9_LOJACLI := "01"
			ST9->T9_NOMCLI  := fBuscaCpo("SA1",1,xFilial("SA1")+"001839"+"01","A1_NOME")
			ST9->T9_NFRETIR := _cNumnf
			ST9->T9_DTRETIR := dDataBase
			ST9->T9_STSKIBN  := "07"      	//EM TRANSITO
			ST9->T9_DSTATUS := "MANUT"
			ST9->T9_DESCSTA := TABELA("Z3",ST9->T9_STSKIBN)
			MsUnLock("ST9")
		EndIf
		RestArea(_aAreaST9)
		
		//ATUALIZA O CADASTRO DE MOVIMENTACOES DE CONSERVADORAS
		_aAreaSZK := GetArea()
		DbSelectArea("SZK")
		DbSetOrder(1)
		If DbSeek(xFilial("SZK")+xNumMov)
			RecLock("SZK",.F.)
			SZK->ZK_STATUS := "3" //FINALIZADA
			MsUnlock("SZK")
		EndIf
		RestArea(_aAreaSZK)
		
	Else
		
		MsgAlert("Nao ha conservadora para o cliente selecionado. Verifique!")
		
	EndIf
	
	RestArea(_aArea)
	
Return(xConserv)

//20180927 - Função para vincular no pedido de compra os dados da NF de Entrada
Static Function PedCom(cProduto,cPedido,cItPed)

	DbSelectArea("SC7")
	DbSetOrder(4)
	If DbSeek(xFilial("SC7")+cProduto+cPedido+cItPed)
		If Reclock("SC7", .F.)
			SC7->C7_DOC   := SD1->D1_DOC
			SC7->C7_SERIE := SD1->D1_SERIE
			SC7->C7_DTDOC := SD1->D1_DTDIGIT
			MsUnlock()
		EndIf
	EndIf
Return
