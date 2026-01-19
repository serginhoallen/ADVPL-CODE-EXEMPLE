#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "SHELL.CH"
#INCLUDE "TOTVS.CH"

#DEFINE CRLF CHR(13)+CHR(10)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ ML_EPV  ≥ Autor ≥  Jose Vergani         ≥ Data ≥ 10/12/2007  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Rotina de exportacao dos dados para o palm vendedores        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Exclusivo para Divibom                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
USER FUNCTION ML_EPV()

	Local _lContinua    := .F.
	Local cAliasV       := ""
	Local _nContV       := 0
	Local _aVend        := {}
	Local oEdit1
	Local oEdit2

	Private _aArqTrb    := {}
	Private _aHistCli   := {}
	Private cArqTRB     := ""
	Private cArqTRB2    := ""
	Private sLin        := ""
	Private _sLocDef    := ""
	Private _cVendedor  := ""
	Private _oDlg2

	//Variaveis com o que deve ser gerado
	Private aComboBx1   := {"","Por Quantidade?"            ,"Por Valor?","Mix Gold ?"}
	Private aComboBx2	  := {"","Geral - Todos os Vendedores","Rota Especifica", "Varias Rotas"}
	Private cComboBx1   := ""
	Private cComboBx2   := ""
	Private cEdit1	     := alltrim(str(Year(DDataBase) -3)) //Space(04)
	Private cEdit11	  := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0") //Space(07)
	Private cEdit12	  := Space(06)
	Private cEdit15	  := Space(30)
	Private cEdit2	     := alltrim(str(Year(DDataBase))) //Space(04)
	Private cEdit3	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0") //Space(07)
	Private cEdit4	     := alltrim(str(IIF(Month(DDatabase)=1, Year(DDataBase) -1 , Year(DDataBase)))) + "/" + PADL(alltrim(str(IIF(Month(DDataBase)=1,12,Month(DDataBase)-1))),2,"0") // Space(07)
	Private cEdit5	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0") //Space(07)
	Private dEdit13     := DDataBase - 366 //CTOD("")
	Private dEdit14     := DDataBase     //CTOD("")
	Private nEdit6	     := 1.00
	Private nEdit7	     := 2.00
	Private _d1         := CTOD("")
	Private _d2         := CTOD("")
	Private lCheckBx1  := .T.
	Private lCheckBx10 := .T.
	Private lCheckBx11 := .T.
	Private lCheckBx12 := .T.
	Private lCheckBx13 := .T.
	Private lCheckBx14 := .T.
	Private lCheckBx15 := .T.
	Private lCheckBx16 := .T.
	Private lCheckBx17 := .T.
	Private lCheckBx18 := .T.
	Private lCheckBx19 := .T.
	Private lCheckBx2  := .T.
	Private lCheckBx20 := .T.
	Private lCheckBx21 := .F.
	Private lCheckBx22 := .T.
	Private lCheckBx23 := .T.
	Private lCheckBx24 := .T.
	Private lCheckBx25 := .T.
	Private lCheckBx26 := .F.
	Private lCheckBx27 := .T. // FTP
	Private lCheckBx28 := .F.
	Private lCheckBx29 := .T.
	Private lCheckBx30 := .F.
	Private lCheckBx3  := .F.
	Private lCheckBx4  := .T.
	Private lCheckBx5  := .T.
	Private lCheckBx6  := .T.
	Private lCheckBx7  := .T.
	Private lCheckBx8  := .T.
	Private lCheckBx9  := .T.
	Private lCheck

	//array com bonificaÁıes pagas no periodo
	Private aBonPagas  := {}

	Private cVdNvBoni := "008/005/012/003"

	//20170921 - gravar definiÁ„o do estoque adicional
	Private aEstAdic  := {}

	Private aComboP1   := {"Faturamento Di·rio","Financeiro Di·rio" ,"Completo"}
	Private cComboP1   := ""



	Bx9  := .T.

	//cPerg   := "ML_EXPV"
	//_ValidPerg()
	//Pergunte(cPerg,.T.)

	//20131219
	_dDatabase := ddatabase
	_dataini := ddatabase
	//_dDataAte := sTod ('20140114')
	//_dDataAte := MV_PAR01

	//_dLimite := _dDataAte - _dDatabase + 1 //deve dar a diferenca de dias. ex. dia 19/12 a 20/12 - diferenÁa 1, somando mais 1, ser„o 2 dias para gerar, o atual mais o seguinte

	//for _data := 1 to _dLimite



	//20141204 - defini parametro de bonificaÁaı
	_lTemBonGru := tembongru()
	_lTemBonVal := tembonval()

	If _lTemBonGru .and. _lTemBonVal
		msgAlert("Verifique parametro de bonificaÁ„o, existe bonificaÁ„o por valor e quantidade ativa.", "BonificaÁ„o")
		cComboBx1 := " "
	ElseIf _lTemBonGru
		cComboBx1 := "Por Quantidade?"
	ElseIf _lTemBonVal
		cComboBx1 := "Por Valor?"
	Else
		cComboBx1 := " "
	Endif




	//20170427 - Solicita um padr„o de preenchimento da tela.
	DEFINE MSDIALOG _oDlgPer TITLE "Padr„o de Preenchimento" FROM 236,285 TO 335,622 PIXEL

	@ 020,045 ComboBox cComboP1 Items aComboP1 Size 070,010 PIXEL OF _oDlgPer

	//define se sera todos ou uma rota definida

	DEFINE SBUTTON FROM 035,137 TYPE 1 ENABLE OF _oDlgPer ACTION (_oDlgPer:End()) //Ok

	ACTIVATE MSDIALOG _oDlgPer CENTERED

	If cComboP1 == 'Faturamento Di·rio'

		cComboBx2	  := "Geral - Todos os Vendedores"

		//Variaveis com o que deve ser gerado
		//Litragem De Ate
		cEdit1	     := alltrim(str(Year(DDataBase)))
		cEdit2	     := alltrim(str(Year(DDataBase)))

		cEdit3	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		cEdit4	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		cEdit5	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		dEdit13     := DDataBase - 7 //apenas uma semana, pois pode ter o final de semana e feriados
		dEdit14     := DDataBase



		lCheckBx1  := .T.
		lCheckBx10 := .T.
		lCheckBx11 := .T.
		lCheckBx12 := .T.
		lCheckBx13 := .T.
		lCheckBx14 := .T.
		lCheckBx15 := .T.
		lCheckBx16 := .T.
		lCheckBx17 := .T.
		lCheckBx18 := .T.
		lCheckBx19 := .T.
		lCheckBx2  := .T.
		lCheckBx20 := .T.
		lCheckBx21 := .F.
		lCheckBx22 := .T.
		lCheckBx23 := .T.
		lCheckBx24 := .T.
		lCheckBx25 := .T.
		lCheckBx26 := .F.
		lCheckBx27 := .T. // FTP
		lCheckBx28 := .F.
		lCheckBx29 := .T.
		lCheckBx30 := .F.
		lCheckBx3  := .F.
		lCheckBx4  := .T.
		lCheckBx5  := .T.
		lCheckBx6  := .T.
		lCheckBx7  := .T.
		lCheckBx8  := .T.
		lCheckBx9  := .T.


	ElseIf cComboP1 == 'Financeiro Di·rio'

		//n„o manda bonificaÁıes
		cComboBx1 := " "
		cComboBx2 := "Geral - Todos os Vendedores"

		//Variaveis com o que deve ser gerado
		//Litragem De Ate
		cEdit1	     := alltrim(str(Year(DDataBase)))
		cEdit2	     := alltrim(str(Year(DDataBase)))

		cEdit3	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		cEdit4	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		cEdit5	     := alltrim(str(Year(DDataBase))) + "/" + PADL(alltrim(str(Month(DDataBase))),2,"0")
		dEdit13     := DDataBase - 7 //apenas alguns dias, pois pode ter o final de semana e feriados
		dEdit14     := DDataBase

		lCheckBx1  := .F.
		lCheckBx10 := .F. //condiÁ„o de pagamento
		lCheckBx11 := .F.
		lCheckBx12 := .F.
		lCheckBx13 := .F.
		lCheckBx14 := .F.
		lCheckBx15 := .F.
		lCheckBx16 := .F.
		lCheckBx17 := .F.
		lCheckBx18 := .F.
		lCheckBx19 := .F.
		lCheckBx2  := .F. //clientes
		lCheckBx20 := .F.
		lCheckBx21 := .F.
		lCheckBx22 := .F.
		lCheckBx23 := .F.
		lCheckBx24 := .F.
		lCheckBx25 := .F.
		lCheckBx26 := .F.
		lCheckBx27 := .T. // FTP
		lCheckBx28 := .F.
		lCheckBx29 := .F.
		lCheckBx30 := .F.
		lCheckBx3  := .F.
		lCheckBx4  := .F. //conservadoras
		lCheckBx5  := .F. //indenizacoes
		lCheckBx6  := .T. //titulos
		lCheckBx7  := .F.
		lCheckBx8  := .F.
		lCheckBx9  := .F. //litragem


	Endif




	_lContinua := GeraParam(aComboBx1,    @cComboBx1,   aComboBx2,    @cComboBx2,   @cEdit1,      @cEdit11,;
		@cEdit12,     @cEdit2,      @cEdit3,      @cEdit4,      @cEdit5,      @nEdit6,;
		@nEdit7,      @lCheckBx1,   @lCheckBx10,  @lCheckBx11,  @lCheckBx12,  @lCheckBx13,;
		@lCheckBx14,  @lCheckBx15,  @lCheckBx16,  @lCheckBx17,  @lCheckBx18,  @lCheckBx19,;
		@lCheckBx2,   @lCheckBx20,  @lCheckBx21,  @lCheckBx22,  @lCheckBx23,  @lCheckBx24,;
		@lCheckBx25,  @lCheckBx26,  @lCheckBx27,  @lCheckBx28,  @lCheckBx29,  @lCheckBx30,  @lCheckBx4,   @lCheckBx5,;
		@lCheckBx6,   @lCheckBx7,   @lCheckBx8,   @lCheckBx9,   @dEdit13,     @dEdit14, @cEdit15)

	//INICIO DO PROCESSAMENTO
	If _lContinua

		//CASO A GERACAO DE PRODUTOS TENHA SIDO SELECIONADA, CHAMA A JANELA DAS DATAS
		If (lCheckBx3)
			////20140506 fixado no sql pois sempre eram digitadas as mesmas datas, e na verdade n„o eram utilizadas para dividir o estoque
			//_GeraProd(@_d1,@_d2)
		EndIf

		//SELECIONA OS VENDEDORES
		If Empty(cEdit12) .and. Empty(cEdit15)
			_aAreaV := GetArea()
			cAliasV := GetNextAlias()
			_sQuery := ""
			_sQuery += "SELECT SA3.A3_COD"
			_sQuery += "  FROM "+RetSQLName("SA3")+" SA3 "
			_sQuery += " WHERE SA3.D_E_L_E_T_ = '' "
			_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
			_sQuery += "   AND SA3.A3_SUPER   <> '' "
			_sQuery += "   AND RTRIM(SA3.A3_NOME)   <> 'NAO HA' "
			//_sQuery += "   AND SA3.A3_COD NOT IN ('000   ','100   ','101   ','102   ','203   ','999   ','999001' ) "
			//_sQuery += "   AND SA3.A3_COD NOT IN ('002','003','004','005','006','008','009','010','011','012','013','014','018','019','020','021')
			_sQuery += "   AND A3_COD IN (SELECT A1_VEND FROM SA1010 WHERE D_E_L_E_T_ ='' AND A1_VEND=A3_COD AND A1_MSBLQL <>1) "
			_sQuery += "   AND A3_COD NOT IN ('000','001','B2B','999')"
			_sQuery += "ORDER BY SA3.A3_COD "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasV,.T.,.F.)
			Do While !(cAliasV)->(Eof())
				AADD(_aVend, (cAliasV)->A3_COD)
				(cAliasV)->(DbSkip())
			EndDo
			(cAliasV)->(DbCloseArea())
			RestArea(_aAreaV)
		Elseif Empty(cEdit12) .and. !Empty(cEdit15)
			_aAreaV := GetArea()
			cAliasV := GetNextAlias()
			_sQuery := ""
			_sQuery += "SELECT SA3.A3_COD"
			_sQuery += "  FROM "+RetSQLName("SA3")+" SA3 "
			_sQuery += " WHERE SA3.D_E_L_E_T_ = '' "
			_sQuery += "   AND SA3.A3_FILIAL  = '"+xFilial("SA3")+"'"
			_sQuery += "   AND RTRIM(SA3.A3_NOME)   <> 'NAO HA' "
			_sQuery += "   AND SA3.A3_COD IN " + FormatIn(Alltrim(cEdit15),";")
			_sQuery += "ORDER BY SA3.A3_COD "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasV,.T.,.F.)
			Do While !(cAliasV)->(Eof())
				AADD(_aVend, (cAliasV)->A3_COD)
				(cAliasV)->(DbSkip())
			EndDo
			(cAliasV)->(DbCloseArea())
			RestArea(_aAreaV)

		ElseIf !Empty(cEdit12)
			AADD(_aVend, cEdit12)
		EndIf

		cArqTRB2 := GetNextAlias()

		//CRIA E POPULA O ARQUIVO TEMPORARIO
		u_ArqTrb ("Cria", cArqTRB2, {{"COD_VEND"   ,"C", 006, 0},;  // Codigo do vendedor
		{"TRB_CODPRO" ,"C", 015, 0},;  // Codigo do produto
		{"TRB_DESCRI" ,"C", 030, 0},;  // Descricao do produto
		{"TRB_QTDISP" ,"N", 014, 0},;  // Qtd. Disponivel
		{"TRB_DTBASE" ,"D", 008, 0},;  // Data de Geracao do Arquivo
		{"TRB_QEST"   ,"N", 014, 0},;  // Qtd. Estoque
		{"TRB_QPEDC"  ,"N", 014, 0},;  // Qtd. Pedido de Compra
		{"TRB_QVEND"  ,"N", 014, 0},;  // Qtd. Vendida
		{"TRB_QNOTA"  ,"N", 014, 0}},; // Qtd. Notas
		{"COD_VEND+TRB_CODPRO"}, ;  //INDICE -> VENDEDOR + PRODUTO
		_aArqTrb)


		//20170921 - produtos do estoque adicional tem que ser definido 1 vez
		If (lCheckBx28)
			aEstAdic := GeraEstAdic()                 //estoque adicional
		EndIf

		//INICIA A GERACAO DOS ARQUIVOS CONFORME O SELECIONADO PELO USUARIO
		For _nContV := 1 To Len(_aVend)

			_sLocDef := "\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"  //LOCAL PADRAO DOS ARQUIVOS

			//Cria diretorios, caso nao exista
			MAKEDIR("\EXPORTA\")
			MAKEDIR("\EXPORTA\"+AllTrim(_aVend[_nContV]))

			//LIMPA O DIRETORIO LOCAL CASO TENHA ALGUM LIXO
			AEVAL(DIRECTORY("\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.*"), { |aFile| FERASE(_sLocDef+aFile[1])})

			//LIMPA O DIRETORIO REMOTO CASO TENHA ALGUM LIXO
			/*AEVAL(DIRECTORY("X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.*"),;
			{ |aFile| FERASE("X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"+aFile[1])})*/

			AEVAL(DIRECTORY("\\10.250.11.12\REMESSA\"+AllTrim(_aVend[_nContV])+"\*.*"),;
			{ |aFile| FERASE("\\10.250.11.12\REMESSA\"+AllTrim(_aVend[_nContV])+"\"+aFile[1])}) //20211018 Klaus (estava faltando uma contrabarra)

			_sLocDef += AllTrim(_aVend[_nContV])

			// Informacoes do vendedor
			expvendedo(_aVend[_nContV], nEdit6, nEdit7, dEdit13, dEdit14)

			// Considera saldo a entregar do pedido de compra
			If (lCheckBx1)
				explacre(_aVend[_nContV])                   // Lacre
				expoper(_aVend[_nContV])                    // nao utilizada
			EndIf

			If (lCheckBx2)
				_aHistCli   := {}
				expcliente(_aVend[_nContV], _aHistCli) // Clientes
				expprospct(_aVend[_nContV])                             // Prospects
				expstspct()                                             // Status dos prospects
				expvisprp(_aVend[_nContV])                              // Visitas aos prospects
				expgrpcli()                                             // Grupo de clientes
			EndIf

			If (lCheckBx3)
				expproduto(_aVend[_nContV], lCheckBx21, cArqTRB2, _d1, _d2) // produtos
				expestcmp(_aVend[_nContV])                                  // produtos comprados
			EndIf

			If (lCheckBx4)                                 // conservadoras
				expconserv(_aVend[_nContV])
			Else
				//expconserv(NIL)
			EndIf

			expLocal() //LOCAL DAS CONSERVADORAS // por Gustavo Cornelli - 29/12/11		

			/*If (lCheckBx5)                                 // indenizacoes pagas e a pagar
				expindepag(_aVend[_nContV])
				expinpagar(_aVend[_nContV]) 
				expprodinp(_aVend[_nContV])
			EndIf*/


			//20170818 - nova vers„o de arquivos de indenizaÁ„o - aplicado no COMP2
			if (lCheckBx5)
				exinden(_aVend[_nContV]) //indenizaÁıes
				exindpr(_aVend[_nContV]) //IndenizaÁıes Itens
				exindpa(_aVend[_nContV]) //IndenizaÁıes Pagas
				exindsi(_aVend[_nContV]) //SituaÁıes
				exindmo(_aVend[_nContV]) //Motivos
				exindms(_aVend[_nContV]) //SubMotivos
				exindos(_aVend[_nContV]) //Ordem de ServiÁo
			Endif

			If (lCheckBx6)                                 // titulos
				exptitulos(_aVend[_nContV])
			EndIf

			If (lCheckBx7)                                 // grupos
				expgrupos(_aVend[_nContV])
			EndIf

			If (lCheckBx8)                                 // roteiros
				exproteiro(_aVend[_nContV])
			EndIf

			If (lCheckBx9)                                 // litragem
				explitrage(_aVend[_nContV], cEdit1, cEdit2)
			EndIf

			If (lCheckBx10)                                // cond pagamento
				expcondpag(_aVend[_nContV])
			EndIf

			If (lCheckBx11)                                // contatos
				//expcontato(_aVend[_nContV])
			EndIf

			If (lCheckBx12)                                // mensagens
				//expmensage(_aVend[_nContV])
			EndIf

			If (lCheckBx13)                                // estados
				//
			EndIf

			If (lCheckBx14)                                // motivo nao atendimento
				expmotnao(_aVend[_nContV])
			EndIf

			If (lCheckBx16)                                // descricao da lista de preco
				expdescric(_aVend[_nContV])
			EndIf

			If (lCheckBx17)                                // lista de preco
				explista(_aVend[_nContV], lCheckBx21)
			EndIf

			If (lCheckBx18)
				expdescgru(_aVend[_nContV])                 // descontos por cliente e grupo
				expdescsub(_aVend[_nContV])                 // descontos por cliente e subgrupo
				expdescpro(_aVend[_nContV])                 // descontos por cliente e produto
				expdescgrp(_aVend[_nContV])                 // descontos por grupo de clientes
			EndIf

			If (lCheckBx18)
				expcontrat(_aVend[_nContV])                 // contratos de clientes
			EndIf

			If (lCheckBx19)
				expmetasv(_aVend[_nContV], cEdit4, cEdit5)  // metas do vendedor
			EndIf

			If (lCheckBx20)
				expconcor(_aVend[_nContV])                  // concorrentes
			EndIf

			If (lCheckBx22)
				expdias(_aVend[_nContV], cEdit3)            // dias nao uteis
			EndIf

			If (lCheckBx23)
				expcliex(_aVend[_nContV])                   // clientes exclusivos da concorrencia
			EndIf

			If (lCheckBx24)
				expclico(_aVend[_nContV])                   // clientes x concorrencia
			EndIf

			If (lCheckBx25)
				expmetxre(_aVend[_nContV], cEdit11)         // meta de venda x produto
			EndIf

			expmotind(_aVend[_nContV])						// motivos das indenizacoes
			
			//20180320 
			exgeolocal(_aVend[_nContV])						// geolocalizacao

			//20180327
			exQtdprocli()									// Restricoes Produto X Cliente p/ Quantidade
			
			//20180418
			exProdxCli()									// Restricoes Venda Produto x Cliente
			
			//20160225
			aBonPagas := expbopagas(_aVend[_nContV])


			//20151210	  	
			If cComboBx1 == "Por Quantidade?"
				exNvbongru()                                 // //20160225 - Nova bonificacoes por grupo
				//e2xNvbongru() //antiga
				//expbongru()                                 // bonificacoes por grupo


			ElseIf cComboBx1 == "Por Valor?"
				exNvbonval()                                 //20160225 - Nova  bonificacoes por valor
				//expbonval()                                 // bonificacoes por valor


			Else
				expbonmix()                                 // bonificacoes para a promocao MixGold
			EndIf





			If (lCheckBx28)
				expestadic(_aVend[_nContV])                 //estoque adicional
			EndIf  

			// 20140509 - GeraÁ„o de arquivos de pesquisa
			If (lCheckBx29)	
				ExpZZD ()					                 // XXXPQCAD.TXTZZD - ZZD - Pesquisa			
				ExpZZE ()					                 // XXXPQCLI.TXT:   - ZZE - PESQUISAS X CLIENTES 		    		    		    
				ExpZZF ()					                 // ZZF ñ Perguntas
				ExpZZG ()					                 // ZZG - PESQUISAS x PERGUNTAS
				ExpZZH ()					                 // ZZH ñ Respostas
				ExpZZI ()					                 // ZZI ñ PERGUNTAS X RESPOSTAS
			EndIf


			//20150827 - resposta das pesquisas tem que enviar sempre. 
			ExpPQRCL()					                 // PESQUISAS X CLIENTES RESPONDIDOS	XXXPQRCL.TXT

			expmercha(_aVend[_nContV], lCheckBx21)         // itens de merchandising
			expmerchc(_aVend[_nContV])                     // itens de merchandising por cliente
			expmarcac(_aVend[_nContV])                     // marca das conservadoras
			expmodelc(_aVend[_nContV])                     // modelo das conservadoras
			expsituac(_aVend[_nContV])                     // situacao das conservadoras
			expfreque(_aVend[_nContV])                     // frequencia de entrega
			expprazoe(_aVend[_nContV])                     // prazo de entrega
			expconbon(_aVend[_nContV])                     // contratos de bonificacao
			expcanalc(_aVend[_nContV])                     // canal do cliente

			expmotate(_aVend[_nContv])                     // motivos de atendimento fora do roteiro

			//EXPORTACAO DA CONTAGEM DE ESTOQUE
			expctest(_aVend[_nContV],dEdit13,dEdit14)      // contagem de produtos do cliente

			//HISTORICO DE VENDAS (VENDA E DEVOLUCAO)
			expnfdev(_aHistCli,dEdit13,dEdit14)            // relacao de notas fiscais devolvidas
			exphistv(_aHistCli,dEdit13,dEdit14)            // historico de vendas do vendedor

			//20131205 - Arquivo produtos mixgoldXPotencial
			expmixgo()            // historico de vendas do vendedor


			_Zipa(_aVend[_nContV])                         // compacta os arquivos e envia para o FTP

		Next _nContV

		//IMPRESSAO DO RELATORIO DE PRODUTOS DOS VENDEDORES
		If (lCheckBx3)  //Produtos/Estoques Adicionais
			DbSelectArea(cArqTRB2)
			(cArqTRB2)->(DbGoTop())
			If !(cArqTRB2)->(Eof())
				EnviaProd(cArqTrb2)
				Rel_FPROD(cArqTRB2, _d1, _d2)
			EndIf


		EndIf

		u_ArqTrb ("FechaTodos",,,,_aArqTrb)

		MsgInfo("ExportaÁ„o ConcluÌda!","Aviso")

	EndIf


	//20131219
	//dDatabase := dDatabase + 1

	//next _data

	//ddatabase := _dataini

	/* 20131219 - colocar no final
	For _nContV := 1 To Len(_aVend)

	_sLocDef := "C:\EXPORTA\"+AllTrim(_aVend[_nContV])+"\"  //LOCAL PADRAO DOS ARQUIVOS

	//Cria diretorios, caso nao exista
	MAKEDIR("C:\EXPORTA\")
	MAKEDIR("C:\EXPORTA\"+AllTrim(_aVend[_nContV]))

	//LIMPA O DIRETORIO LOCAL CASO TENHA ALGUM LIXO
	AEVAL(DIRECTORY("C:\EXPORTA\"+AllTrim(_aVend[_nContV])+"\*.TXT"), { |aFile| FERASE(_sLocDef+aFile[1])})

	next _nContV
	*/
			Return


//Identificacao dos vendedores
Static Function expvendedo(_cVendedor,nEdit6,nEdit7, dEdit13, dEdit14)

	Local _aArea     := GetArea()
	Local nHdl       := _fCreate(_sLocDef+"VEND.TXT",0)

	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+_cVendedor)
	Do While !Eof() .and. SA3->A3_FILIAL == xFilial("SA3") .And. SA3->A3_COD == _cVendedor

		INCPROC("Exportando dados vendedor " + _cVendedor)

		sLin := StrZero(Val(SA3->A3_COD),3)      //Codigo do Vendedor
		sLin += LEFT(SA3->A3_NOME,20)            //Nome do Vendedor
		sLin += StrZero((nEdit6*100),4)          //Percentual de Juros ao Mes
		sLin += StrZero((nEdit7*100),4)          //Percentual de Multa
		sLin += DTOS(dDataBase)                  //Data da GeraÁ„o do Arquivo
		sLin += "N"                              //Limite de Credito (L=Libera, B=Bloqueia, N=Nao Consiste)
		sLin += "B"                              //Estoque (L=Libera, B=Bloqueia, N=Nao Consiste)
		sLin += "L"                              //Titulos Atrasados (L=Avisa e Libera, B=Bloqueia)
		sLin += "S"                              //Bonificacao (S=Permite Digitar, N=Nao Permite Digitar)
		sLin += StrZero(SA3->A3_QTDVOL,4)        //Quantidade MÌnima de Volumes
		sLin += "0000"                           //Percentual de ICMS
		sLin += StrZero(SA3->A3_VLRMIN * 100, 7) //Valor Minimo do Pedido
		sLin += DTOS(SA3->A3_DTINIC)             //Data Inicial para Atualizacao do Cadastro
		sLin += DTOS(SA3->A3_DTFINC)             //Data Final para Atualizacao do Cadastro
		sLin += DTOS(SA3->A3_DTINII)             //Data Inicial para Atualizacao Inventario de Cons.
		sLin += DTOS(SA3->A3_DTFINI)             //Data Final para Atualizacao Inventario de Cons
		sLin += SA3->A3_LIBINDE                  //Obrigatorio pedido antes da Indenizacao
		sLin += SA3->A3_CONTAG                   //Contagem (S=Obrigatorio, N=Nao Obrigatorio)
		sLin += SA3->A3_SUGEST                   //Sugestao (S=Obrigatorio, N=Nao Obrigatorio)
		sLin += DTOS(dEdit13)                    //Data Inicial p/ Importacao das NF (historico de vendas)
		sLin += DTOS(dEdit14)                    //Data Final p/ Importacao das NF (historico de vendas)
		sLin += SA3->A3_KBCONTD                  //Habilita / Desabilita campos de contagem de estoque (S=Habilita,N=Desabilita)
		If (lCheckBx30)
			sLin += "N"
		Else
			sLin += SA3->A3_KBSENES                  //Habilita / Desabilita a senha para alteracao do estoque (S=Habilita,N=Desabilita)
		Endif

		sLin += SA3->A3_KBSENRT                  //Habilita / Desabilita a senha para alteracao de clientes em roteiro (S=Habilita,N=Desabilita)
		sLin += SA3->A3_KBDELPE                  //Habilita / Desabilita a tela para a delecao dos pedidos quando o vendedor realizar a transmissao (S=Habilita,N=Desabilita)

		//Numero da semana em que o vendedor esta 0 ou 1
		//nSem := VAL(LEFT(RetSem(DDATABASE),2))
		//nSem:= Val(Left(retSem(dDataBase),2))-IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 0, 1)
		//nSem:= Val(Left(retSem(dDataBase),2)) + 1 - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0)

		//20161103 - apÛs vers„o 12, voltou a calcular diferente.
		//nSem:= Val(Left(retSem(dDataBase),2)) - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 0, 1)

		//20170103 - em 2017 semana comeÁou errada
		//nSem:= Val(Left(retSem(dDataBase),2)) // - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0)


		//MSGALERT(nSem)
		//nValSem := IIF((nSem%2 == 0),1,0) // 0
		//msgalert(nSem%2)
		//desativado em 20140506 - quando o arquivo for gerado no s·bado com db de sabado, deve manter a semana . Para a semana seguinte deve entrar com database de segunda.
		/*If DOW(DATE()) == 7 .And. nValSem == 0  //DOW(DDATABASE) == 7 -> SABADO 
		//If DOW(DDATABASE) == 7 .And. nValSem == 0 
		//msgalert(nValSem)
		//sLin += "1"
		nValSem := 1
		ElseIf DOW(DATE()) == 7 .And. nValSem == 1
		//ElseIf DOW(DDATABASE) == 7 .And. nValSem == 1
		//sLin += "0"   
		nValSem := 0
		Else
		//sLin += cValToChar(nValSem)
		EndIf*/ 
		
		//20171127 - apÛs atualizaÁaı de build , semana est· retornando diferente
		//funÁ„o comeÁou a trazer a expres„o Semana:48 Ano: 2017 ao invÈs de um numero
		cSem := retSem(dDataBase)
		
		// DWT Luciano Souza 20230110
		//nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0)
		nSem := Val( cSem )
		
		//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invÈs de 1.
		nValSem := IIF((nSem%2 == 0),1,0) 
		//nValSem := nSem%2
		sLin += cValToChar(nValSem) 
		sLin += CRLF //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))   // Grava a linha no arquivo

		DbSelectArea("SA3")
		DbSkip()

	End Do

	RestArea(_aArea)

	fclose(nHdl)

Return

//Identificacao dos clientes
Static Function expcliente(_cVendedor, _aHistCli)

	Local _aArea     := {}
	Local _aArea2    := {}
	Local _aArea3    := {}
	Local _lRotOk    := .F.
	Local cTmpAlias  := ""
	Local cTmpAlias2 := ""
	Local cTmpAlias3 := ""
	Local _sQuery    := ""
	Local _xCodAnt   := "######"
	Local nHdl       := _fCreate(_sLocDef+'CLIV.TXT',0)
	Local _nSemMes	 := SemMes(dDataBase) //20190725
	Local cTpContato := "" //20190725
	
	_aArea    := GetArea()
	cTmpALias := GetNextAlias()
	_sQuery   := ""
	_sQuery   += " SELECT SA1.A1_COD, "
	_sQuery   += "        SA1.A1_LOJA, "
	_sQuery   += "        SA1.A1_NOME, "
	_sQuery   += "        SA1.A1_NREDUZ, "
	_sQuery   += "        SA1.A1_END, "
	_sQuery   += "        SA1.A1_CONTATO, "
	_sQuery   += "        SA1.A1_BAIRRO, "
	_sQuery   += "        SA1.A1_MUN, "
	_sQuery   += "        SA1.A1_EST, "
	_sQuery   += "        SA1.A1_TEL, "
	_sQuery   += "        SA1.A1_TEL1, "
	//_sQuery   += "        SA1.A1_TEL2, "
	_sQuery   += "        SA1.A1_CELULAR, "
	_sQuery   += "        SA1.A1_INSCR, "
	_sQuery   += "        SA1.A1_CGC, "
	_sQuery   += "        SA1.A1_COND, "
	_sQuery   += "        SA1.A1_LC, "
	_sQuery   += "        SA1.A1_RISCO, "
	_sQuery   += "        SA1.A1_TABELA, "
	_sQuery   += "        SA1.A1_ULTCOM, "
	_sQuery   += "        SA1.A1_DTCAD, "
	_sQuery   += "        SA1.A1_DTCANC, "
	//_sQuery   += "        SA1.A1_POTENCI, "
	_sQuery   += "        SA1.A1_KPOTEN1, "
	_sQuery   += "        SA1.A1_KPOTEN2, "
	_sQuery   += "        SA1.A1_KNVPOTE, "
	_sQuery   += "        SA1.A1_EMAIL, "
	_sQuery   += "        SA1.A1_EXCLUSI, "
	_sQuery   += "        SA1.A1_POSFREG, "
	_sQuery   += "        SA1.A1_METR, "
	_sQuery   += "        SA1.A1_CEP, "
	_sQuery   += "        SA1.A1_CODCAN, "
	_sQuery   += "        SA1.A1_INSCRM, "
	_sQuery   += "        SA1.A1_SOCIO1, "
	_sQuery   += "        SA1.A1_CPFSOC1, "
	_sQuery   += "        SA1.A1_SOCIO2, "
	_sQuery   += "        SA1.A1_CPFSOC2, "
	_sQuery   += "        SA1.A1_NOMBCO, "
	_sQuery   += "        SA1.A1_NUMAGE, "
	_sQuery   += "        SA1.A1_NUMCTA, "
	_sQuery   += "        SA1.A1_FREQUEN, "
	_sQuery   += "        SA1.A1_PRAZO, "
	_sQuery   += "        SA1.A1_LIBMIN, "
	_sQuery   += "        SA1.A1_OBRINVE, "
	_sQuery   += "        SA1.A1_DTANCNT, "
	_sQuery   += "        SA1.A1_GRPVEN, "  
	//ALTERADO PARA CONTRATO DE EXCLUSIVIDADE 05/03/12   
	_sQuery   += "        SA1.A1_CTREXC, "    
	_sQuery   += "        SA1.A1_DURACAO, " 
	_sQuery   += "        SA1.A1_VALDE, "          
	_sQuery   += "        SA1.A1_VALATE, "
	_sQuery   += "        SA1.A1_BONIFIC, " 
	_sQuery   += "        SA1.A1_METALT "
	_sQuery   += "   FROM "+RetSqlName("SA1")+" SA1 "
	_sQuery   += "  WHERE SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery   += "    AND SA1.A1_VEND    = '"+_cVendedor+"' "
	//_sQuery   += "    AND SA1.A1_MSBLQL  <> '1' "
	_sQuery   += "    AND SA1.A1_POSFREG <> 'N' "
	_sQuery   += "    AND SA1.D_E_L_E_T_ = '' "
	_sQuery   += " ORDER BY SA1.A1_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())
			
		cTpContato := ""

		IncProc("Processando cliente... " + (cTmpAlias)->a1_cod )

		//EXPORTA SOMENTE OS CLIENTES DO ROTEIRO SELECIONADO

		If !Empty((cTmpAlias)->A1_ULTCOM)

			_aArea2 := GetArea()
			cTmpAlias2 := GetNextAlias()
			_sQuery := ""
			_sQuery := " SELECT DA7.DA7_CLIENT "
			_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
			_sQuery += "        "+RetSqlName("DA7")+" DA7 "
			_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
			_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
			_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
			_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
			_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
			_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+Alltrim(_cVendedor)+"0"+"' AND '"+Alltrim(_cVendedor)+"9"+"' "
			_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
			_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
			_sQuery += "    AND DA7.DA7_CLIENT = '"+(cTmpAlias)->A1_COD+"' "
			_sQuery += "    AND DA7.DA7_LOJA   = '"+(cTmpAlias)->A1_LOJA+"' "
			DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias2, .F., .T.)
			If !(cTmpAlias2)->(Eof())
				_lRotOK := .T.
				//20190725
				//20191113 - Desativado esse processo para buscar pela tabela ZZY
/*				If (cTmpAlias)->A1_KNVPOTE $ '1/2' .AND. (cTmpAlias)->A1_FREQUEN $ '3/4'
				
					nSem := _nSemMes //(Val(Left(retSem(dDataBase),2)))%4
					 
					If nSem == 1 .and. (cTmpAlias)->A1_FREQUEN = '3' //0A
						cTpContato := "P" //"PRESENCIAL"
					Elseif nSem == 3 .and. (cTmpAlias)->A1_FREQUEN = '3' //0A
						cTpContato := "T" //"TELEFONE  "
					Elseif nSem == 2 .and. (cTmpAlias)->A1_FREQUEN = '4' //0A
						cTpContato := "P" //"PRESENCIAL"
					Elseif nSem == 4 .and. (cTmpAlias)->A1_FREQUEN = '4' //0A
						cTpContato := "T" //"TELEFONE  "					
					Endif		
					
				EndIf*/
				
				nSem := _nSemMes //(Val(Left(retSem(dDataBase),2)))%4
				
				//20191030 - Busca InformaÁ„o na ZZY
				_aArea5 := {}
				_aArea5 := GetArea()
				cTmpAlias5 := GetNextAlias()
				_sQuery := ""
				_sQuery := " SELECT ZZY.ZZY_1SEM, ZZY.ZZY_2SEM, ZZY.ZZY_3SEM, ZZY.ZZY_4SEM "
				_sQuery += "   FROM "+RetSqlName("ZZY")+" ZZY"
				_sQuery += "  WHERE ZZY.ZZY_FILIAL     = '"+xfilial("ZZY")+"' "
				_sQuery += "    AND ZZY.D_E_L_E_T_ = '' "
				_sQuery += "    AND ZZY.ZZY_CODCLI = '" + (cTmpAlias)->A1_COD + "' "
				_sQuery += "    AND ZZY.ZZY_LOJA = '" + (cTmpAlias)->A1_LOJA + "' "
				_sQuery += "    AND ZZY.ZZY_MSBLQL = '2' "
				_sQuery += "   AND ZZY.ZZY_DTINI <= '"+DTOS(DDATABASE)+"' "
				_sQuery += "   AND (ZZY.ZZY_DTFIN = '' OR ZZY.ZZY_DTFIN >= '"+DTOS(DDATABASE)+"') "
				
				DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias5, .F., .T.)
				
		        dbgotop()
			
				If !(cTmpAlias5)->(Eof())
				
					If nSem == 1 .and. (cTmpAlias5)->ZZY_1SEM <> '''
						cTpContato := (cTmpAlias5)->ZZY_1SEM'
					Elseif nSem == 2 .and. (cTmpAlias5)->ZZY_2SEM <> ''
						cTpContato := (cTmpAlias5)->ZZY_2SEM
					Elseif nSem == 3 .and. (cTmpAlias5)->ZZY_3SEM <> ''
						cTpContato := (cTmpAlias5)->ZZY_3SEM
					Elseif nSem == 4 .and. (cTmpAlias5)->ZZY_4SEM <> ''
						cTpContato := (cTmpAlias5)->ZZY_4SEM					
					EndIf
				
				Else				
				
					dbSelectArea("SA1")
					dbSetOrder(1)
					
					If MsSeek(xFilial("SA1")+ (cTmpAlias)->A1_COD + (cTmpAlias)->A1_LOJA)
				
						cTmpAlias6 := GetNextAlias()
						
						_sQuery := ""
						_sQuery := " SELECT ZZY.ZZY_1SEM, ZZY.ZZY_2SEM, ZZY.ZZY_3SEM, ZZY.ZZY_4SEM "
						_sQuery += "   FROM "+RetSqlName("ZZY")+" ZZY "
						_sQuery += "  WHERE ZZY.ZZY_FILIAL     = '"+xfilial("ZZY")+"' "
						_sQuery += "   AND ZZY.D_E_L_E_T_ = '' "
						_sQuery += "   AND ZZY.ZZY_MSBLQL = '2' "
						_sQuery += "   AND ZZY.ZZY_CODCLI <> '' " 
						_sQuery += "   AND ZZY.ZZY_DTINI <= '"+DTOS(DDATABASE)+"' "
						_sQuery += "   AND (ZZY.ZZY_DTFIN = '' OR ZZY.ZZY_DTFIN >= '"+DTOS(DDATABASE)+"') "
						_sQuery += "   AND (ZZY.ZZY_GRPVEN = '"+iif(alltrim(SA1->A1_GRPVEN)='','***',SA1->A1_GRPVEN)+"' "
						_sQuery += "   OR ZZY.ZZY_SEGUIM = '"+SA1->A1_WTIPNEG+"' "
						_sQuery += "   OR ZZY.ZZY_TPNEGO = '"+SA1->A1_CANAL+"' "
						_sQuery += "   OR '" + SA1->A1_KNVPOTE + "' IN (ZZY.ZZY_POTENC) 
						_sQuery += "   OR ZZY.ZZY_GRPECO = '"+iif(alltrim(SA1->A1_CODECO)='','***',SA1->A1_CODECO)+"' "
						_sQuery += "   OR ZZY.ZZY_CANAL = '"+SA1->A1_CODCAN+"') "
						_sQuery += " ORDER BY ZZY.ZZY_DTINI "
						
						DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias6, .F., .T.)
						dbgotop()
						
						If !(cTmpAlias6)->(Eof())
							If nSem == 1 .and. (cTmpAlias6)->ZZY_1SEM <> ''
								cTpContato := (cTmpAlias6)->ZZY_1SEM
							Elseif nSem == 2 .and. (cTmpAlias6)->ZZY_2SEM <> ''
								cTpContato := (cTmpAlias6)->ZZY_2SEM
							Elseif nSem == 3 .and. (cTmpAlias6)->ZZY_3SEM <> ''
								cTpContato := (cTmpAlias6)->ZZY_3SEM
							Elseif nSem == 4 .and. (cTmpAlias6)->ZZY_4SEM <> ''
								cTpContato := (cTmpAlias6)->ZZY_4SEM					
							EndIf
						EndIf
						
						(cTmpAlias6)->(DbCloseArea())
					
					EndIf
			
				EndIf
				(cTmpAlias5)->(DbCloseArea())
			
				RestArea(_aArea5)
				
			EndIf
			
			(cTmpAlias2)->(DbCloseArea())
			RestArea(_aArea2)

			//O CLIENTE NAO ESTA NO ROTEIRO DEFINIDO
			//IGNORA E PEGA O PROXIMO
			If !(_lRotOk)
				(cTmpAlias)->(DbSkip())
				Loop
			EndIf

		EndIf

		If _xCodAnt != (cTmpAlias)->A1_COD

			//ADICIONA O CLIENTE E O VENDEDOR AO ARRAY PARA GERAR O HISTORICO NA SEQUENCIA
			AADD(_aHistCli, {_cVendedor,(cTmpAlias)->A1_COD})

			sLin := StrZero(VAL((cTmpAlias)->A1_COD),8)                                         //Codigo do cliente
			sLin += LEFT((cTmpAlias)->A1_NOME,40)                                               //Nome do Cliente
			sLin += LEFT((cTmpAlias)->A1_NREDUZ+Replicate(Space(01),40),40)                     //Nome Fantasia
			sLin += LEFT((cTmpAlias)->A1_END,40)                                                //Endereco
			sLin += LEFT((cTmpAlias)->A1_CONTATO,15)                                            //Nome do Contato
			sLin += LEFT((cTmpAlias)->A1_BAIRRO,20)                                             //Bairro
			sLin += LEFT((cTmpAlias)->A1_MUN+Replicate(Space(01),20),20)                        //Cidade
			sLin += LEFT((cTmpAlias)->A1_EST,2)                                                 //Estado
			sLin += LEFT((cTmpAlias)->A1_TEL,15) 																//Telefone
			sLin += LEFT((cTmpAlias)->A1_INSCR,14) 															//Inscricao Estadual
			sLin += StrZero(Val((cTmpAlias)->A1_CGC),14) 													//CNPJ
			sLin += StrZero(Val((cTmpAlias)->A1_COND),3) 													//Codigo da condicao de pagamento
			sLin += IIf((cTmpAlias)->A1_LC > 99999999,"99999999",StrZero(A1_LC * 100,8)) 			//Valor limite de credito
			sLin += IIf((cTmpAlias)->A1_RISCO=="A","0",IIf((cTmpAlias)->A1_RISCO=="E","2","1")) //Bloqueio (0=Nulo,1=Parcial(aviso),2=Total)
			sLin += LEFT((cTmpAlias)->A1_TABELA,3) 															//Codigo da lista de precos
			sLin += "000" 																								//Codigo da Operacao
			sLin += (cTmpAlias)->A1_ULTCOM 																		//Data da Ultima Compra
			sLin += Left((cTmpAlias)->A1_EMAIL,60)    														//Endereco de e-mail - trocar para 60
			sLin += IIf(empty((cTmpAlias)->A1_DTCANC),"01","02") 											//Status do cliente (01=Ativo,02=Inativo)
			sLin += (cTmpAlias)->A1_DTCAD 																		//Data de cadastro

			//20150924 - alteraÁ„o para novo Potencial
			sLin += Alltrim((cTmpAlias)->A1_KNVPOTE) 
			/*
			//20131114 - condicao para buscar da classificacao correta de potencial, conforme o canal
			if Alltrim((cTmpAlias)->A1_CODCAN) $ "B2/B6"
			_xPotencial := iif(Substr(Alltrim((cTmpAlias)->A1_KPOTEN2),1,2) == "CN","N",Substr(Alltrim((cTmpAlias)->A1_KPOTEN2),1,1)      ) 
			if !Empty(Alltrim(_xPotencial) )
			sLin += _xPotencial    //20131030 - Potencial foi reativado//" " 											//(cTmpAlias)->A1_POTENCI //Potencial do cliente		
			else
			sLin += " "
			endif
			else                                       //B3-B4
			_xPotencial := iif(Substr(Alltrim((cTmpAlias)->A1_KPOTEN1),1,2) == "CN","N",Substr(Alltrim((cTmpAlias)->A1_KPOTEN1),1,1)      )
			if !Empty(Alltrim(_xPotencial) )
			sLin += _xPotencial //20131030 - Potencial foi reativado//" " 											//(cTmpAlias)->A1_POTENCI //Potencial do cliente		
			else
			sLin += " "
			endif
			endif                                                                                                                                  
			*/


		//		sLin += " " //20131030 - Potencial foi reativado//" " 											//(cTmpAlias)->A1_POTENCI //Potencial do cliente
		sLin += StrZero(ROUND((cTmpAlias)->A1_METR,0)*100, 6) 										//Media de atraso
		sLin += (cTmpAlias)->A1_CEP 																			//CEP
		sLin += LEFT((cTmpAlias)->A1_CODCAN + space(4),4) 												//Codigo do canal
		sLin += LEFT((cTmpAlias)->A1_TEL1,15) 																//Telefone 2
		sLin += LEFT((cTmpAlias)->A1_CELULAR,15) 															//Telefone 3
		sLin += IIF(Empty((cTmpAlias)->A1_DTANCNT),"00000000",(cTmpAlias)->A1_DTANCNT) 		//Data de aniversario do contato
		sLin += LEFT((cTmpAlias)->a1_inscrm,18) 															//Inscricao Municipal
		sLin += LEFT((cTmpAlias)->a1_socio1,30) 															//Nome do Socio 1
		sLin += LEFT((cTmpAlias)->a1_cpfsoc1,14) 															//CPF do Socio 1
		sLin += LEFT((cTmpAlias)->a1_socio2,30) 															//Nome do Socio 2
		sLin += LEFT((cTmpAlias)->a1_cpfsoc2,14) 															//CPF do Socio 2
		sLin += LEFT((cTmpAlias)->a1_nombco,30) 															//Nome do banco
		sLin += LEFT((cTmpAlias)->a1_numage,07) 															//Numero da agencia
		sLin += LEFT((cTmpAlias)->a1_numcta,15) 															//Numero da conta
		sLin += strzero(val((cTmpAlias)->a1_frequen),3) 												//Codigo da Frequencia de Visita
		sLin += strzero(val((cTmpAlias)->a1_prazo),3) 													//Codigo do Prazo de Entrega
		sLin += _bonifica ((cTmpAlias)->a1_cod, (cTmpAlias)->a1_loja) 								//Libera Bonificacao Valor (L=Libera, B=Bloqueia)
		sLin += (cTmpAlias)->a1_libmin 																		//Libera Valor minimo do pedido (S=Sim, N=Nao)
		sLin += (cTmpAlias)->a1_obrinve 																		//Obriga Inventario (S=Sim, N=Nao)
		sLin += (cTmpAlias)->a1_grpven                                                      //Grupo do cliente
		//Alterado para teste inf contrato 05/03/12
		sLin += LEFT((cTmpAlias)->a1_ctrexc,3)                                                     //Contrato exclusivo (S=Sim, N=Nao
		sLin += LEFT((cTmpAlias)->a1_duracao,10)                                                //DuraÁ„o do contrato
		sLin += LEFT((cTmpAlias)->a1_valde,8)                                                   //Data inicial
		sLin += LEFT((cTmpAlias)->a1_valate,8)                                                  //data Final
		sLin += PADL(StrTran(StrTran(StrTran(TRANSFORM((cTmpAlias)->a1_bonific, "@e 999,999.99"), ",", ""), ".", ""), " ", ""), 10, "0")    //valor do Contrato
		sLin += PADL(StrTran(StrTran(StrTran(TRANSFORM((cTmpAlias)->a1_metalt, "@e 999,999.99"), ",", ""), ".", ""), " ", ""), 10, "0")   //Meta Litros
		sLin += cTpContato    															// 20190725 - Criado FrequÍncia entre visita presencial e ligaÁ„o
		// ate aqui
		sLin += CRLF																	//Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

	EndIf

	_xCodAnt := (cTmpAlias)->A1_COD
	_lRotOk  := .F.

	(cTmpAlias)->(DbSkip())

End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

_xCodAnt := "XXXXXX"
	/*
	//Identificacao das Assistencias Tecnicas - SubQuery
	_aArea3 := GetArea()
	cTmpALias3 := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT SA1.A1_COD, "
	_sQuery += "        SA1.A1_NOME, "
	_sQuery += "        SA1.A1_NREDUZ, "
	_sQuery += "        SA1.A1_END, "
	_sQuery += "        SA1.A1_CONTATO, "
	_sQuery += "        SA1.A1_BAIRRO, "
	_sQuery += "        SA1.A1_EST, "
	_sQuery += "        SA1.A1_TEL, "
	_sQuery += "        SA1.A1_INSCR, "
	_sQuery += "        SA1.A1_CGC, "
	_sQuery += "        SA1.A1_COND, "
	_sQuery += "        SA1.A1_LC, "
	_sQuery += "        SA1.A1_RISCO, "
	_sQuery += "        SA1.A1_TABELA, "
	_sQuery += "        SA1.A1_ULTCOM, "
	_sQuery += "        SA1.A1_DTCAD, "
	_sQuery += "        SA1.A1_DTCANC, "
	//_sQuery += "        SA1.A1_POTENCI, "
	_sQuery += "        SA1.A1_EMAIL, "
	_sQuery += "        SA1.A1_EXCLUSI, "
	_sQuery += "        SA1.A1_POSFREG "
	_sQuery += "   FROM "+RetSqlName("SA1") + " SA1, ( SELECT XA1.A1_MUN "
	_sQuery += " 									             FROM " + RetSqlName("SA1") + " XA1 "
	_sQuery += " 												   WHERE XA1.A1_FILIAL   = '"+xFilial("SA1")+"' "
	_sQuery += " 													  AND XA1.A1_VEND     = '"+_cVendedor+"' "
	_sQuery += " 													  AND XA1.A1_MSBLQL   <> '1' "
	_sQuery += "                                         AND XA1.A1_CODCANC  IN ('','01') "
	_sQuery += "                                         AND XA1.A1_POSFREG  <> 'N' "
	_sQuery += " 													  AND XA1.D_E_L_E_T_  = '' "
	_sQuery += " 												GROUP BY XA1.A1_MUN) QUERY1 "
	_sQuery += "  WHERE SA1.A1_VEND    = '101' "
	_sQuery += "   AND SA1.A1_MUN     = QUERY1.A1_MUN "
	_sQuery += "   AND SA1.A1_MSBLQL  <> '1' "
	_sQuery += "   AND SA1.A1_CODCANC IN ('','01') "
	_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY SA1.A1_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
	Do While !(cTmpAlias3)->(EOF())

	incproc("Processando assistencia tecnica... " +(cTmpAlias3)->A1_COD )

	If _xCodAnt != (cTmpAlias3)->A1_COD

	sLin := StrZero(VAL((cTmpAlias3)->A1_COD),8)                     									//Codigo do cliente
	sLin += LEFT((cTmpAlias3)->A1_NOME,40) 																	//Nome do cliente
	sLin += LEFT((cTmpAlias3)->A1_NREDUZ+Replicate(Space(01),40),40)  								//Nome fantasia
	sLin += LEFT((cTmpAlias3)->A1_END,40) 																		//Endereco
	sLin += LEFT((cTmpAlias3)->A1_CONTATO,15) 																//Nome do Contato
	sLin += LEFT((cTmpAlias3)->A1_BAIRRO,20)	 																//Bairro

	_aArea4 := GetArea()
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+(cTmpAlias3)->A1_COD)
	sLin += LEFT(SA1->A1_MUN+Replicate(Space(01),20),20) 												//Municipio
	EndIf
	RestArea(_aArea4)

	sLin += LEFT((cTmpAlias3)->A1_EST,2) 																		//Estado
	sLin += LEFT((cTmpAlias3)->A1_TEL,15) 																		//Telefone
	sLin += LEFT((cTmpAlias3)->A1_INSCR,14) 																	//Incricao Estadual
	sLin += StrZero(Val((cTmpAlias3)->A1_CGC),14) 															//CGC
	sLin += StrZero(Val((cTmpAlias3)->A1_COND),3) 															//Codigo da condicao de pagamento
	sLin += IIf((cTmpAlias3)->A1_LC>99999999,"99999999",StrZero((cTmpAlias3)->A1_LC * 100,8)) //Limite de Credito
	sLin += IIf((cTmpAlias3)->A1_RISCO=="A","0",IIf((cTmpAlias3)->A1_RISCO=="E","2","1")) 		//Risco do cliente
	sLin += LEFT((cTmpAlias3)->A1_TABELA,3) 																	//Tabela de precos
	sLin += "000" 																										//Codigo de operacoes
	sLin += (cTmpAlias3)->A1_ULTCOM 																				//Data da ultima compra
	sLin += (cTmpAlias3)->A1_EMAIL         																	//e-mail - trocar para 60
	sLin += IIf(Empty((cTmpAlias3)->A1_DTCANC),"01","02") 												//Data de cancelamento
	sLin += (cTmpAlias3)->A1_DTCAD 																				//Data de cadastro
	sLin += " "																											//(cTmpAlias3)->A1_POTENCI //Potencial
	sLin += CRLF 																										//Quebra de linha e retorno do carro

	fwrite(nHdl,sLin,Len(sLin))   // Grava a linha no arquivo

	EndIf

	_xCodAnt := (cTmpAlias3)->A1_COD

	(cTmpAlias3)->(DbSkip())

	End Do
	(cTmpAlias3)->(DbCloseArea())
	*/

RestArea(_aArea)

fclose(nHdl)

Return

//Exportacao das informacoes dos prospects
Static Function expprospct(_cVendedor)

	Local _sQuery    := ""
	Local sLin       := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CLIPR.TXT',0)

	_sQuery := ""
	_sQuery += " SELECT SUS.US_COD,"
	_sQuery += "        SUS.US_NOME,"
	_sQuery += "        SUS.US_NREDUZ,"
	_sQuery += "        SUS.US_END,"
	_sQuery += "        SUS.US_CONTATO,"
	_sQuery += "        SUS.US_BAIRRO,"
	_sQuery += "        SUS.US_MUN,"
	_sQuery += "        SUS.US_EST,"
	_sQuery += "        SUS.US_TEL,"
	_sQuery += "        SUS.US_INSCR,"
	_sQuery += "        SUS.US_CGC,"
	_sQuery += "        SUS.US_COND,"
	_sQuery += "        SUS.US_LC,"
	_sQuery += "        SUS.US_EMAIL,"
	_sQuery += "        SUS.US_DATA,"
	_sQuery += "        SUS.US_CEP,"
	_sQuery += "        SUS.US_CANAL,"
	_sQuery += "        SUS.US_TEL1,"
	_sQuery += "        SUS.US_TEL2,"
	_sQuery += "        SUS.US_INSCRM,"
	_sQuery += "        SUS.US_SOCIO1,"
	_sQuery += "        SUS.US_CPF1,"
	_sQuery += "        SUS.US_SOCIO2,"
	_sQuery += "        SUS.US_CPF2,"
	_sQuery += "        SUS.US_BANCO,"
	_sQuery += "        SUS.US_AGENCIA,"
	_sQuery += "        SUS.US_CONTA,"
	_sQuery += "        SUS.US_FREQUEN,"
	_sQuery += "        SUS.US_PRAZO,"
	_sQuery += "        SUS.US_DTLIMPR"
	_sQuery += "   FROM "+RetSQLName("SUS")+" SUS "
	_sQuery += "  WHERE SUS.D_E_L_E_T_ = '' "
	_sQuery += "    AND SUS.US_FILIAL  = '"+xFilial("SUS")+"' "
	_sQuery += "    AND SUS.US_VEND    = '"+_cVendedor+"' "
	_sQuery += "    AND SUS.US_STATUS  IN ('1','2','3','4') "
	_sQuery += " ORDER BY SUS.US_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Exportando relacao de prospects... "+(cTmpAlias)->US_COD)

		sLin := StrZero(VAL((cTmpAlias)->US_COD),08)               //Codigo do cliente
		sLin += LEFT((cTmpAlias)->US_NOME,40)                      //Nome do cliente
		sLin += LEFT((cTmpAlias)->US_NREDUZ,40)                    //Nome fantasia
		sLin += LEFT((cTmpAlias)->US_END,40)                       //Endereco
		sLin += LEFT((cTmpAlias)->US_CONTATO,15)                   //Nome do contato
		sLin += LEFT((cTmpAlias)->US_BAIRRO,20)                    //Bairro
		sLin += LEFT((cTmpAlias)->US_MUN,20)                       //Cidade
		sLin += (cTmpAlias)->US_EST                                //Estado ou UF
		sLin += (cTmpAlias)->US_TEL                                //Telefone
		sLin += LEFT((cTmpAlias)->US_INSCR,14)                     //InscriÁ„o Estadual
		sLin += (cTmpAlias)->US_CGC                                //CGC
		sLin += (cTmpAlias)->US_COND                               //Codigo da condicao de pagamento
		sLin += STRZERO(((cTmpAlias)->US_LC*100),08)               //Limite de credito
		sLin += "2"                                                //Bloqueio
		sLin += "000"                                              //Codigo da lista de precos
		sLin += "000"                                              //Codigo da operacao
		sLin += "00000000"                                         //Data da ultima compra
		sLin += (cTmpAlias)->US_EMAIL                              //E-mail - versao nova alterar para 60
		sLin += "01"                                               //Ativo - Inativo
		sLin += (cTmpAlias)->US_DATA                               //Data do cadastro
		sLin += "D"                                                //Potencial do cliente
		sLin += "000000"                                           //Maior atraso
		sLin += (cTmpAlias)->US_CEP                                //Cep
		sLin += STRZERO(VAL(ALLTRIM((cTmpAlias)->US_CANAL)),04)    //Canal
		sLin += (cTmpAlias)->US_TEL1                               //Telefone 1
		sLin += (cTmpAlias)->US_TEL2                               //Telefone 2
		sLin += "00000000"                                         //Maior atraso
		sLin += (cTmpAlias)->US_INSCRM                             //Inscricao municipal
		sLin += LEFT((cTmpAlias)->US_SOCIO1,30)                    //Nome do primeiro socio
		sLin += (cTmpAlias)->US_CPF1                               //CPF do primeiro socio
		sLin += LEFT((cTmpAlias)->US_SOCIO2,30)                    //Nome do segundo socio
		sLin += (cTmpAlias)->US_CPF2                               //CPF do segundo socio
		sLin += SPACE(30)                                          //Nome do banco
		sLin += STRZERO(VAL((cTmpAlias)->US_AGENCIA),07)           //Numero da agencia
		sLin += STRZERO(VAL((cTmpAlias)->US_CONTA),15)             //Numero da conta
		sLin += STRZERO(VAL((cTmpAlias)->US_FREQUEN),03)           //Frequencia de visitas
		sLin += LEFT((cTmpAlias)->US_PRAZO,3)                      //Prazo de Entrega
		sLin += "B"                                                //Libera bonificacao valor (L/B)
		sLin += "N"                                                //Libera valor minimo pedido (S/N)
		sLin += "N"                                                //Obriga Inventario (S/N)
		sLin += (cTmpAlias)->US_DTLIMPR                            //Data limite para nova visita
		sLin += CRLF                                              //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao dos Status dos Prospects
Static Function expstspct()

	Local _sQuery    := ""
	Local sLin       := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'STCO.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
	_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "  AND SX5.X5_TABELA  = 'ZH' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Exportando status dos prospects..."+(cTmpAlias)->X5_DESCRI)

		sLin := ALLTRIM((cTmpAlias)->X5_CHAVE)  //CODIGO DO STATUS
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //DESCRICAO DO STATUS
		sLin += CRLF

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao das visitas aos prospects
Static Function expvisprp(_cVendedor)

	Local _sQuery    := ""
	Local sLin       := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'VIPR.TXT',0)

	_sQuery := ""
	_sQuery += "SELECT ZZ2.ZZ2_DTVISP, "
	_sQuery += "       ZZ2.ZZ2_CODPRP, "
	_sQuery += "       ZZ2.ZZ2_CODSTS, "
	_sQuery += "       ZZ2.ZZ2_OBSPSP "
	_sQuery += "  FROM "+RetSQLName("ZZ2")+" ZZ2 "
	_sQuery += " WHERE ZZ2.D_E_L_E_T_ = '' "
	_sQuery += "   AND ZZ2.ZZ2_FILIAL = '"+xFilial("ZZ2")+"' "
	_sQuery += "   AND ZZ2.ZZ2_CODVEN = '"+_cVendedor+"' "
	_sQuery += "   AND ZZ2.ZZ2_CODCLI = '' "
	_sQuery += "   AND ZZ2.ZZ2_LOJCLI = '' "
	_sQuery += "ORDER BY ZZ2_DTVISP "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Exportando visitas aos prospects..."+(cTmpAlias)->ZZ2_CODPRP)

		sLin := (cTmpAlias)->ZZ2_DTVISP                 //DATA DA VISITA
		sLin += STRZERO(VAL((cTmpAlias)->ZZ2_CODPRP),8) //CODIGO DO PROSPECT
		sLin += STRZERO(VAL((cTmpAlias)->ZZ2_CODSTS),3) //CODIGO DO STATUS
		sLin += LEFT((cTmpAlias)->ZZ2_OBSPSP,120)       //OBSERVACAO
		sLin += CRLF                                   //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Grupos de clientes
Static Function expgrpcli()

	Local _sQuery    := ""
	Local sLin       := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'GRPCLI.TXT',0)

	_sQuery := ""
	_sQuery += " SELECT ACY.ACY_GRPVEN, "
	_sQuery += "        ACY.ACY_DESCRI "
	_sQuery += "   FROM "+RetSQLName("ACY")+" ACY "
	_sQuery += "  WHERE ACY.D_E_L_E_T_ = '' "
	_sQuery += "    AND ACY.ACY_FILIAL = '"+xFilial("ACY")+"' "
	_sQuery += " ORDER BY ACY.ACY_GRPVEN "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Exportando grupos de clientes..."+(cTmpAlias)->ACY_GRPVEN)

		sLin := (cTmpAlias)->ACY_GRPVEN           //CODIGO DO GRUPO DE CLIENTE
		sLin += (cTmpAlias)->ACY_DESCRI           //DESCRICAO DO GRUPO DE CLIENTE
		sLin += SPACE(20)                         //ESPACO RESTANTE
		sLin += CRLF                             //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Produtos e estoques adicionais
Static Function expproduto(_cVendedor, lCheckBx21, cArqTRB2, _d1, _d2)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local _aArea2    := {}
	Local _aArea3    := {}
	Local _aArea4    := {}
	Local cTmpAlias  := GetNextAlias()
	Local cTmpAlias2 := ""
	Local cTmpAlias3 := GetNextAlias()
	Local _nSld      := 0
	Local _nSldped   := 0
	Local _nSldest   := 0
	Local _npercent  := 0
	Local _nVenvend  := 0
	Local _nVentota  := 0
	Local _cQtdDisp  := ""
	Local nHdl       := _fCreate(_sLocDef+'PROD.TXT',0)

	Local _nPEnvEstq := 0

	//CRIA ARQUIVO TEMPORARIO COM OS SALDOS

	//LE DE ARQUIVO TEXTO OS INDICES

	//CALCULA A QUANTIDADE DE ESTOQUE DE CADA VENDEDOR BASEADO NO INDICE

	//RETIRA DO ARQUIVO TEMPORARIO OS SALDOS CALCULADOS

	//Identificacao dos Produtos
	_sQuery := ""
	_sQuery := "SELECT SB1.B1_COD, "
	_sQuery += "       SB1.B1_DESC, "
	_sQuery += "       SB1.B1_UM, "
	_sQuery += "       SB1.B1_ATIVO, "
	_sQuery += "       SB1.B1_GRUPO, "
	_sQuery += "       SB1.B1_QE, "
	_sQuery += "       SB1.B1_SUBGPO, "
	_sQuery += "       SB1.B1_DCONV, "
	_sQuery += "       B5.B5_2CODBAR, "	//SB1.B1_CODBAR, "
	_sQuery += "       SB1.B1_KTPPALM, "
	_sQuery += "       SB1.B1_CONSVOL, " //20210201 - Marchi - Adicionado flag se considera volume na carga
	//_sQuery += "       SB1.B1_INOVA, "
	//_sQuery += "       SB1.B1_MIXGOLD, "
	_sQuery += "       SB1.B1_MSBLQL "
	_sQuery += "  FROM "+RetSqlName("SB1")+" SB1, "
	_sQuery +=  RetSqlName("SB5")+" B5 "
	_sQuery += " WHERE SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND B5.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.B1_COD = B5.B5_COD "

	If !(lCheckBx21)
		// Exporta produtos inativos = "N"
		_sQuery += "   AND   SB1.B1_ATIVO   <> 'N' "
	EndIf
	_sQuery += "   AND SB1.B1_GRUPO  IN ('0001','0002','0003','0004','0005','0006','0007') "
	_sQuery += "   AND SB1.B1_MSBLQL <> '1' "
	_sQuery += " ORDER BY SB1.B1_COD, SB1.B1_GRUPO "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Processando produto... "+(cTmpAlias)->b1_cod)

		_nSld    := 0
		_nSldped := 0
		_nSldest := 0

		//TOTAL DE VENDAS DO PRODUTO PELO VENDEDOR
		/*_aArea2 := GetArea()
		cTmpAlias2 := GetNextAlias()
		_sQuery := ""
		_sQuery := "SELECT SUM(D2.D2_QUANT) AS QUANT "
		_sQuery += " FROM "+RetSqlName("SD2")+" D2 (nolock),"
		_sQuery += "      "+RetSqlName("SB1")+" B1 (nolock),"
		_sQuery += "      "+RetSqlName("SA1")+" A1 (nolock),"
		_sQuery += "      "+RetSqlName("SF2")+" F2 (nolock)"
		_sQuery += " WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "   AND B1.D_E_L_E_T_ = '' "
		_sQuery += "   AND A1.D_E_L_E_T_ = '' "
		_sQuery += "   AND F2.D_E_L_E_T_ = '' "
		_sQuery += "   AND D2.D2_FILIAL  = '"+xFILIAL("SD2")+"'"
		_sQuery += "   AND B1.B1_FILIAL  = '"+xFILIAL("SB1")+"'"
		_sQuery += "   AND A1.A1_FILIAL  = '"+xFILIAL("SA1")+"'"
		_sQuery += "   AND F2.F2_FILIAL  = '"+xFILIAL("SF2")+"'"
		_sQuery += "   AND D2.D2_COD     = B1.B1_COD"
		_sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD"
		_sQuery += "   AND D2.D2_CLIENTE = F2.F2_CLIENTE"
		_sQuery += "   AND D2.D2_LOJA    = F2.F2_LOJA"
		_sQuery += "   AND D2.D2_DOC     = F2.F2_DOC"
		_sQuery += "   AND D2.D2_SERIE   = F2.F2_SERIE"      
		//fixado para n„o ter que digitar todo dia
		//	_sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"' "
		_sQuery += "   AND D2.D2_EMISSAO BETWEEN '20091001' AND '20100121' "
		_sQuery += "   AND D2.D2_COD     = '"+(cTmpAlias)->B1_COD+"' "
		_sQuery += "   AND F2.F2_VEND1   = '"+_cVendedor+"' "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
		If !(cTmpAlias2)->(EOF())
		_nVenvend := (cTmpAlias2)->QUANT
		EndIf
		(cTmpAlias2)->(DbCloseArea())
		RestArea(_aArea2)

		//TOTAL DE VENDAS DO PRODUTO
		_aArea3 := GetArea()
		cTmpAlias3 := GetNextAlias()
		_sQuery := ""
		_sQuery := " SELECT SUM(D2.D2_QUANT) AS QUANT "
		_sQuery += "  FROM "+RetSqlName("SD2") + " D2 (nolock), "
		_sQuery += "       "+RetSqlName("SB1") + " B1 (nolock), "
		_sQuery += "       "+RetSqlName("SA1") + " A1 (nolock), "
		_sQuery += "       "+RetSqlName("SF2") + " F2 (nolock) "
		_sQuery += " WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "   AND B1.D_E_L_E_T_ = '' "
		_sQuery += "   AND A1.D_E_L_E_T_ = '' "
		_sQuery += "   AND F2.D_E_L_E_T_ = '' "
		_sQuery += "   AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
		_sQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		_sQuery += "   AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
		_sQuery += "   AND D2.D2_COD     = B1.B1_COD "
		_sQuery += "   AND D2.D2_CLIENTE = A1.A1_COD "
		_sQuery += "   AND D2.D2_CLIENTE = F2.F2_CLIENTE "
		_sQuery += "   AND D2.D2_LOJA    = F2.F2_LOJA "
		_sQuery += "   AND D2.D2_DOC     = F2.F2_DOC "
		_sQuery += "   AND D2.D2_SERIE   = F2.F2_SERIE "
		//	_sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(_d1)+"' AND '"+DTOS(_d2)+"' "
		_sQuery += "   AND D2.D2_EMISSAO BETWEEN  '20091001' AND '20100121' "
		_sQuery += "   AND D2.D2_COD     = '"+(cTmpAlias)->B1_COD+"' "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
		If !(cTmpAlias3)->(EOF())
		_nVentota := (cTmpAlias3)->QUANT
		End If
		(cTmpAlias3)->(DbCloseArea())
		RestArea(_aArea3)





		//Calcula o percentual para o estoque
		_nPercent := Round( (_nVenvend * 100 ) / _nVentota , 2 )

		//Caso nao encontre vendas para o produto
		//Determina-se 1% no momento da geracao
		If _nVenvend == 0 .or. _nVentota == 0
		_nPercent := 1
		EndIf



		// Gera a quantidade disponivel conforme o percentual encontrado
		// Caso o grupo seja o 0004 disponibiliza todo o estoque para
		// todos os vendedores - Resolucao dia 10/11/2008

		//retirado
		//If ALLTRIM((cTmpAlias)->B1_GRUPO) == "0004"
		//	_cQtdDisp := strzero (_nSld*100, 14) 
		//Else
		//_cQtdDisp := strzero ((_nSld*_nPercent)/100, 12) + "00"
		//_cQtdDisp := strzero (round(_nSld/15,2), 12) + "00"
		//20130916 - Redefinido com o Elano, pois 15 era a quantidade de rotas, e hoje existem 23.
		_cQtdDisp := strzero (round(_nSld/23,2), 12) + "00"	
		//EndIf
		*/




		//Para analisar o valor
		/*Select * , Round(META_VEND/TOTAL,4) As PARTI, ROUND(B2_QATU*Round(META_VEND/TOTAL,4),2) AS ESTOQUE
		From(		
		SELECT SA3.A3_COD, SB1.B1_COD, 
		SB1.B1_DESC, 
		SB1.B1_UM, 
		SB1.B1_GRUPO, 
		SB2.B2_QATU,
		isNull((select SUM(ZN_TOTAL) 
		from SZN010 TOT 
		where TOT.D_E_L_E_T_ =' ' 
		and TOT.ZN_MESANO = '072017' 
		and TOT.ZN_GRUPO = SB1.B1_GRUPO),0) AS TOTAL ,
		isnull((select SUM(ZN_TOTAL)
		from SZN010 SZN_2
		where SZN_2.D_E_L_E_T_ =' ' 
		and SZN_2.ZN_VENDE = SA3.A3_COD
		and SZN_2.ZN_GRUPO = SB1.B1_GRUPO
		and SZN_2.ZN_MESANO = '072017'),0) As META_VEND

		FROM SA3010 SA3, SB1010 SB1 , SB2010 SB2

		WHERE SB1.B1_FILIAL  = '  ' 
		AND SB1.D_E_L_E_T_ = '' 
		and SB2.D_E_L_E_T_ = ' '
		and SA3.D_E_L_E_T_ = ' ' 
		and SA3.A3_MSBLQL <> '1' 
		AND   SB1.B1_ATIVO   <> ' N' 
		AND SB1.B1_GRUPO  IN ('0001','0002','0003','0004','0005','0006','0007') 
		AND SB1.B1_MSBLQL <> '1' 
		and SB2.B2_COD = SB1.B1_COD
		and SB2.B2_LOCAL = '01' ) TAB
		where META_VEND > 0
		Order by A3_COD,B1_GRUPO,  B1_COD
		*/
		_nParti   := 0
		_cPerMeta :=  ""

		_sQuery := ""
		_sQuery += " select TOP 1 * FROM "
		_sQuery += " (Select DISTINCT SUBSTRING(ZN_MESANO,3,4)+SUBSTRING(ZN_MESANO,1,2) AS ANOMES, ZN_MESANO "
		_sQuery += " from "+RetSqlName("SZN010")+" DAT "
		_sQuery += " where DAT.D_E_L_E_T_ =' ') TOP1 "
		_sQuery += " Order by 1 DESC "
		_aRetQry = U_Qry2Array (_sQuery)

		If Len(_aRetQry) > 0
			_cPerMeta := _aRetQry[1][2] //ZN_MESANO


			_aArea3 := GetArea()
			cTmpAlias3 := GetNextAlias()
			_sQuery := ""
			_sQuery := " select * , Round(META/TOTAL,4) As PARTI "
			_sQuery += " from (select ZN_VENDE, ZN_GRUPO, ZN_TOTAL AS META, "
			_sQuery += " (select SUM(ZN_TOTAL) "
			_sQuery += " from "+RetSqlName("SZN010")+" TOT "
			_sQuery += " where TOT.D_E_L_E_T_ =' ' "
			_sQuery += " and TOT.ZN_MESANO = '"+_cPerMeta+"' "
			_sQuery += " and TOT.ZN_GRUPO = SZN.ZN_GRUPO) AS TOTAL "
			_sQuery += " from "+RetSqlName("SZN010")+" SZN "
			_sQuery += " where SZN.D_E_L_E_T_ =' ' "
			_sQuery += " and SZN.ZN_VENDE = '"+_cVendedor+"' "
			_sQuery += " and SZN.ZN_GRUPO = '"+(cTmpAlias)->B1_GRUPO+"' "
			_sQuery += " and SZN.ZN_MESANO = '"+_cPerMeta+"') PERC "

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
			If !(cTmpAlias3)->(EOF())
				_nParti := (cTmpAlias3)->PARTI
			End If
			(cTmpAlias3)->(DbCloseArea())
			RestArea(_aArea3)

		Else

			_nParti := 0

		Endif

		// Monta o estoque disponivel
		_aArea4 := GetArea()
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial("SB2")+(cTmpAlias)->B1_COD+"01")
			//20170921 - definico com o Diogo que seria considerada quantidade reservada para poder lanÁar no Controle de Reservas (SC0)

			If (lCheckBx15) // considera saldo do pedido de compra
				_nSld    := (sb2->b2_qatu - sb2->b2_reserva) + sb2->b2_salpedi
				_nSldped := sb2->b2_salpedi
				_nSldest := (sb2->b2_qatu - sb2->b2_reserva)
			else
				_nSld    := (sb2->b2_qatu - sb2->b2_reserva)
				_nSldped := 0
				_nSldest := (sb2->b2_qatu - sb2->b2_reserva)
			EndIf
		EndIf
		RestArea(_aArea4)


		//20171005 - zera o valor de participaÁ„o para mandar no formato antigo... SolicitaÁ„o do Rudi
		_nParti := 0

		if _nParti > 0
			_cQtdDisp := strzero (round(_nSld * _nParti,2), 12) + "00"

		Else
			//_cQtdDisp := strzero (round(_nSld/22,2), 12) + "00" - 20190214 - Ajuste nova regra
			_cQtdDisp := PercPart(AllTrim((cTmpAlias)->B1_GRUPO),AllTrim(_cVendedor),_nSld)

			if _cQtdDisp < 0 //20200824 klaus
				_cQtdDisp := "00000000000000"
			else
				_cQtdDisp := StrZero(_cQtdDisp, 12) + "00"

			endIf
		Endif



		sLin := ""
		//20140311
		//sLin := LEFT((cTmpAlias)->B1_COD,6)              //Codigo do Produto
		//sLin := LEFT(ProdToPalm((cTmpAlias)->B1_COD),6)              //Codigo do Produto
		sLin := LEFT(ProdToPalm((cTmpAlias)->B1_COD),8)              //Codigo do Produto
		sLin += LEFT((cTmpAlias)->B1_DESC+Space(40),40)  //Descricao do Produto
		sLin += LEFT((cTmpAlias)->B1_UM+Space(02),2)     //Unidade de Medida para venda
		sLin += StrZero(Val((cTmpAlias)->B1_GRUPO),4)    //Codigo do Grupo
		sLin += StrZero(Val((cTmpAlias)->B1_SUBGPO),2)   //Codigo do Subgrupo
		sLin += StrZero((cTmpAlias)->B1_QE,3)            //Quantidade na Embalagem
		sLin += _cQtdDisp                                //Quantidade Disponivel no Estoque
		sLin += StrZero((cTmpAlias)->B1_DCONV*100 , 14)   //Litragem do produto
		sLin += IIF((cTmpAlias)->B1_MSBLQL=="1","I","A") //Produto Ativo (A=Ativo,I=Inativo)
		sLin += LEFT((cTmpAlias)->B5_2CODBAR,13)          //Codigo de barras do produto                                               B1_CODBAR
		sLin += B1_KTPPALM                               //Tipo do produto para bonificacao mixgold (L=Lancamento,M=MixGold,O=Outros)
		//20130909- incluidos campos inovaÁ„o e mix gold
		//	sLin += IIF(Empty(B1_MIXGOLD),"N",B1_MIXGOLD)
		//	sLin += IIF(Empty(B1_INOVA),"N",B1_INOVA)
		sLin += IIF(B1_CONSVOL == "0",B1_CONSVOL, "1")   //Total volume pedido (Desconsidera=0, Considera=1) //20210201 - Marchi - Adicionado flag se considera volume na carga
		sLin += CRLF                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		_nPEnvEstq  := 100 - SuperGetMV("DW_B2BPSLD", .F., 0)

		// cria registros no arquivo temporario
		_aAreaTmp := GetArea()
		DbSelectArea(cArqTRB2)
		(cArqTRB2)->(DbSetOrder(1))
		If !((cArqTRB2)->(DbSeek(_cVendedor+(cTmpAlias)->B1_COD)))
			RecLock(cArqTRB2,.T.)
			(cArqTRB2)->cod_vend   := _cVendedor
			(cArqTRB2)->trb_codpro := (cTmpAlias)->B1_COD
			(cArqTRB2)->trb_descri := (cTmpAlias)->B1_DESC               //20131212
			(cArqTRB2)->trb_qtdisp := (VAL(_cQtdDisp)/100)
			(cArqTRB2)->trb_dtbase := dDatabase
			(cArqTRB2)->trb_qest   := NoRound(_nSldest * (_nPEnvEstq / 100),0) //_nSldest
			(cArqTRB2)->trb_qpedc  := _nSldped
			(cArqTRB2)->trb_qvend  := _nvenvend
			(cArqTRB2)->trb_qnota  := _nventota
			MsUnlock(cArqTRB2)
		EndIf
		RestArea(_aAreaTmp)

		//grava no arquivo para posterior consulta
		//_aAreaTmp := GetArea()
		//DbSelectArea("ZZ7")
		//ZZ7->(DbSetOrder(1))
		//If !(ZZ7->(DbSeek(_cVendedor+(cTmpAlias)->B1_COD+DTOS(DDATABASE))))
		//	RecLock("ZZ7",.T.)
		//	ZZ7->ZZ7_ := _cVendedor           //CODIGO DO VENDEDOR
		//	ZZ7->ZZ7_ := (cTmpAlias)->B1_COD  //CODIGO DO PRODUTO
		//	ZZ7->ZZ7_ := (VAL(_cQtdDisp)/100) //QTDE GERADA PARA O VENDEDOR
		//	ZZ7->ZZ7_ := dDataBase            //DATA DA GERACAO
		//	ZZ7->ZZ7_ := _nSldest             //SALDO EM ESTOQUE
		//	ZZ7->ZZ7_ := _nSldped             //SALDO DO PEDIDO DE COMPRA
		//	ZZ7->ZZ7_ := _nvenvend            //TOTAL VENDIDO PELO VENDEDOR NO PERIODO
		//	ZZ7->ZZ7_ := _nventota            //TOTAL VENDIDO DO PRODUTO NO PERIODO
		//	ZZ7->ZZ7_ := _d1                  //DATA INICIAL DO PERIODO GERADO
		//	ZZ7->ZZ7_ := _d2                  //DATA FINAL DO PERIODO GERADO
		//	MsUnlock("ZZ7")
		//EndIf
		//RestArea(_aAreaTmp)

		//u__Log((cTmpAlias)->B1_COD+" | "+_cQtdDisp)

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Estoque de produtos comprados
Static Function expestcmp(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'ESCOM.TXT',0)

	_sQuery := ""
	_sQuery += " SELECT SC7.C7_PRODUTO, "
	_sQuery += "        SB1.B1_DESC, "
	_sQuery += "        SUM(SC7.C7_QUANT) QUANT, "
	_sQuery += "        SC7.C7_DATPRF "
	_sQuery += "   FROM "+RetSqlName("SC7")+" SC7, "
	_sQuery += "        "+RetSqlName("SB1")+" SB1 "
	_sQuery += "  WHERE SC7.D_E_L_E_T_ = '' "
	_sQuery += "    AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "    AND SC7.C7_FILIAL  = '"+xFilial("SC7")+"' "
	_sQuery += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	_sQuery += "    AND SB1.B1_COD     = SC7.C7_PRODUTO "
	_sQuery += "    AND SB1.B1_GRUPO   < '0010' "
	_sQuery += "    AND SC7.C7_ENCER   = '' "
	_sQuery += " GROUP BY SC7.C7_PRODUTO, "
	_sQuery += "          SB1.B1_DESC, "
	_sQuery += "          SC7.C7_DATPRF "
	_sQuery += " ORDER BY SC7.C7_PRODUTO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		//sLin := LEFT(ALLTRIM((cTmpAlias)->C7_PRODUTO),6) //CODIGO DO PRODUTO
		//sLin := LEFT(ProdToPalm(ALLTRIM((cTmpAlias)->C7_PRODUTO)),6) //CODIGO DO PRODUTO
		sLin := LEFT(ProdToPalm(ALLTRIM((cTmpAlias)->C7_PRODUTO)),8) //CODIGO DO PRODUTO
		sLin += STRZERO((cTmpAlias)->QUANT, 14)          //QUANTIDADE COMPRADA
		sLin += (cTmpAlias)->C7_DATPRF                   //DATA DE ENTREGA
		sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Produtos adicionais - Gerado somente em caso de haver carreta
//                    - comprada fora de hora e o produto chegar
//                    - apÛs a geracao dos arquivos para os vendedores
Static Function expestadic(_cVendedor)

	Local sLin   := ""
	Local nHdl 	 := 0// _fCreate(_sLocDef+'ATUES.TXT',0)
	Local x      := 0

	If Len(aEstAdic) > 0
		nHdl 	 :=  _fCreate(_sLocDef+'ATUES.TXT',0)
		For x:=1 To Len(aEstAdic)


			sLin := ""
			sLin += aEstAdic[x][1] //j· est· nos formatos corretos
			sLin += aEstAdic[x][2]
			sLin += aEstAdic[x][3]

			sLin += CRLF

			//GRAVA O REGISTRO NO ARQUIVO TEXTO
			fwrite(nHdl,sLin,Len(sLin))

		Next x

		//FECHA O ARQUIVO TEXTO
		fClose(nHdl)
	Endif

Return

//Conservadoras
Static Function expconserv(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local _aArea2    := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local cTmpAlias2 := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONS.TXT',0)

	//QUANDO HOUVER INVENTARIO DE CONSERVADORAS CRIAR O ARQUIVO
	//MAS NAO ENVIAR DADOS. ZERANDO AS INFORMACOES DO PALM DO VENDEDOR
	If _cVendedor != NIL

		_sQuery := ""
		_sQuery := "SELECT ST9.T9_CLIENTE, "
		_sQuery += "       ST9.T9_FABRICA, "
		_sQuery += "       ST9.T9_CODMOD, "
		_sQuery += "       ST9.T9_STSKIBN, "
		_sQuery += "       ST9.T9_CODIMOB, "
		_sQuery += "       ST9.T9_CODBEM, "
		_sQuery += "       ST9.T9_SERIE, "
		_sQuery += "       ST7.T7_NOME, "
		_sQuery += "       ST9.T9_NOME, "
		_sQuery += "       SA1.A1_VEND, "
		_sQuery += "       ST9.T9_HASTE, "
		_sQuery += "       ST9.T9_WLOCALI "
		_sQuery += "FROM "+RetSqlName("ST7")+" ST7, "
		_sQuery += "     "+RetSqlName("ST9")+" ST9, "
		_sQuery += "     "+RetSqlName("SA1")+" SA1 "
		_sQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
		_sQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
		_sQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
		//If (lCheckBx26)
		// conservadoras independentes do vendedor Sim ou Nao
		_sQuery += "  AND SA1.A1_VEND      = '"+_cVendedor+"' "
		//EndIf
		_sQuery += "  AND SA1.A1_FILIAL   = '"+xfilial("SA1")+"' "
		_sQuery += "  AND ST9.T9_FILIAL   = '"+xfilial("ST9")+"' "
		_sQuery += "  AND ST7.T7_FILIAL   = '"+xfilial("ST7")+"' "
		_sQuery += "  AND ST9.D_E_L_E_T_  = '' "
		_sQuery += "  AND ST7.D_E_L_E_T_  = '' "
		_sQuery += "  AND SA1.D_E_L_E_T_  = '' "
		_sQuery += " ORDER BY ST9.T9_CODBEM "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
		Do While !(cTmpAlias)->(EOF())

			incproc("Processando Conservadoras cliente ..." +(cTmpAlias)->t9_cliente )

			sLin := StrZero(VAL((cTmpAlias)->T9_CLIENTE),8) //Codigo do cliente
			sLin += LEFT((cTmpAlias)->T9_CODBEM,7) //,9//,6)          //Numero do ativo fixo    // -- DWT Luciano 20221222
			sLin += LEFT((cTmpAlias)->T9_SERIE,8)           //Numero do gabinete
			sLin += LEFT((cTmpAlias)->T9_FABRICA,6)         //Marca
			sLin += LEFT((cTmpAlias)->T9_CODMOD,6)          //Modelo
			sLin += LEFT((cTmpAlias)->T9_STSKIBN,2)         //Codigo da situacao
			sLin += LEFT((cTmpAlias)->T9_HASTE,1)           //Haste (S=Sim,N=Nao)
			sLin += LEFT((cTmpAlias)->T9_WLOCALI,3)           //LocalizaÁ„o
			sLin += CRLF                                   //Quebra de linha e retorno do carro

			fwrite(nHdl,sLin,Len(sLin))

			(cTmpAlias)->(DbSkip())
		End Do
		(cTmpAlias)->(DbCloseArea())
		RestArea(_aArea)

		//Conservadoras assistencia tecnica
		_aArea2    := GetArea()
		cTmpAlias2 := GetNextAlias()
		_sQuery := ""
		_sQuery := "SELECT ST9.T9_CLIENTE, "
		_sQuery += "       ST9.T9_FABRICA, "
		_sQuery += "       ST9.T9_CODMOD, "
		_sQuery += "       ST9.T9_STSKIBN, "
		_sQuery += "       ST9.T9_CODIMOB, "
		_sQuery += "       ST9.T9_CODBEM, "
		_sQuery += "       ST9.T9_SERIE, "
		_sQuery += "       ST7.T7_NOME, "
		_sQuery += "       ST9.T9_NOME, "
		_sQuery += "       SA1.A1_VEND "
		_sQuery += "FROM "+RetSqlName("ST7")+" ST7, "
		_sQuery += "     "+RetSqlName("ST9")+" ST9, "
		_sQuery += "     "+RetSqlName("SA1")+" SA1 "
		_sQuery += "WHERE ST7.T7_FABRICA = ST9.T9_FABRICA "
		_sQuery += "  AND ST9.T9_CLIENTE = SA1.A1_COD "
		_sQuery += "  AND ST9.T9_LOJACLI = SA1.A1_LOJA "
		_sQuery += "  AND SA1.A1_VEND    = '101' "
		_sQuery += "  AND SA1.A1_FILIAL  = '" + xfilial("SA1") + "' "
		_sQuery += "  AND ST9.T9_FILIAL  = '" + xfilial("ST9") + "' "
		_sQuery += "  AND ST7.T7_FILIAL  = '" + xfilial("ST7") + "' "
		_sQuery += "  AND ST9.D_E_L_E_T_ = '' "
		_sQuery += "  AND ST7.D_E_L_E_T_ = '' "
		_sQuery += "  AND SA1.D_E_L_E_T_ = '' "
		_sQUery += " ORDER BY ST9.T9_CODBEM "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
		Do While !(cTmpAlias2)->(EOF())

			incproc("Conservadoras das assitencias tecnicas..."+(cTmpAlias2)->t9_cliente)

			sLin := StrZero(VAL((cTmpAlias2)->T9_CLIENTE),8) //Codigo do cliente
			sLin += LEFT((cTmpAlias2)->T9_CODBEM,7) //9 //,6) //Numero do ativo  // -- DWT Luciano 20221222
			sLin += LEFT((cTmpAlias2)->T9_SERIE,8) //Numero do gabinete
			sLin += LEFT((cTmpAlias2)->T9_FABRICA,6) //Marca
			sLin += LEFT((cTmpAlias2)->T9_CODMOD,6) //Modelo
			sLin += LEFT((cTmpAlias2)->T9_STSKIBN,2) //Codigo da situacao
			sLin += CRLF //Quebra de linha e retorno do carro

			fwrite(nHdl,sLin,Len(sLin))

			(cTmpAlias2)->(DbSkip())
		End Do
		(cTmpAlias2)->(DbCloseArea())
		RestArea(_aArea2)
	EndIf

	fclose(nHdl)

Return


//Indenizacoes pagas
Static Function expindepag(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDP.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZD.ZD_CLIENTE, "
	_sQuery += "       SZD.ZD_LOJA, "
	_sQuery += "       SZD.ZD_NUMNF, "
	_sQuery += "       SZD.ZD_EMINF, "
	_sQuery += "       SZD.ZD_DTPGIND, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SZD.ZD_CODIGO, "
	_sQuery += "       SZD.ZD_TIPOPES, "
	_sQuery += "       SZD.ZD_CPF, "
	_sQuery += "       SZD.ZD_AGENCIA, "
	_sQuery += "       SZD.ZD_CONTA, "
	_sQuery += "       SZD.ZD_BCO, "  // 20140912 - adicionado o campo de banco
	_sQuery += "       SZD.ZD_VALOR AS VALOR "
	_sQuery += "  FROM "+RetSqlName("SZD")+" SZD, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZD.ZD_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZD.ZD_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZD.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZD.ZD_DATA >= '20130101' "
	_sQuery += " ORDER BY SZD.ZD_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Indenizacoes Pagas Selecionadas..."+(cTmpAlias)->zd_codigo)

		sLin := StrZero(Val((cTmpAlias)->ZD_CLIENTE),8) //Codigo do Cliente
		sLin += StrZero(Val((cTmpAlias)->ZD_CODIGO),6)  //Codigo de Indenizacao
		sLin += (cTmpAlias)->ZD_DTPGIND                 //Data da Indenizacao
		sLin += StrZero((cTmpAlias)->VALOR * 100,9)     //Valor da Indenizacao
		sLin += RIGHT((cTmpAlias)->ZD_NUMNF,6)          //Numero da Nota Fiscal
		sLin += (cTmpAlias)->ZD_EMINF                   //Data da nota fiscal
		//20141009
		/*
		IndP_DataPgto	NUM	8	46	Data de Pagamento
		IndP_TpPes	NUM	1	54	Tipo Pessoa (F/J)
		IndP_CPF	NUM	11	55	CPF
		IndP_Agencia	NUM	4	66	Agencia
		IndP_Conta	NUM	9	70	Conta
		IndP_Banco	ASC	79	20	Nome do Banco*/

		sLin += (cTmpAlias)->ZD_DTPGIND                 //Data de Pagamento
		sLin += (cTmpAlias)->ZD_TIPOPES                 //Tipo Pessoa (F/J)
		//sLin += StrZero(Val((cTmpAlias)->ZD_CPF) ,11)                  	//CPF
		sLin += StrZero(0 ,11)                  	//CPF
		sLin += StrZero(Val((cTmpAlias)->ZD_AGENCIA) ,4)                 //Agencia
		sLin += StrZero(Val((cTmpAlias)->ZD_CONTA), 9)                //Conta

		sLin += PADR((cTmpAlias)->ZD_BCO,20,' ')               //Banco 20141209

		sLin += CRLF 	                                 //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Indenizacoes a pagar
Static Function expinpagar(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDA.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SZB.ZB_TOTAL, "
	_sQuery += "       SZB.ZB_SALDO AS SALDO "
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "   AND SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	//_sQuery += "   AND SZB.ZB_SALDO   > 0.00 "
	//_sQuery += "   AND SZB.ZB_STATUS  = '2' "
	//_sQuery += "   AND SZB.ZB_SITUA  IN ('6','7') "
	//20141016  -- incluida a 2 (Recolhe/confere) para que eles vejam indenizaÁıs j· cadastradas
	//_sQuery += "   AND SZB.ZB_SITUA  IN ('2','6','7') "
	_sQuery += "   AND SZB.ZB_SITUA  IN ('02','11') "// - nova situa 
	//_sQuery += "   AND SZB.ZB_TIPO    <> '003' "
	_sQuery += "   AND SZB.ZB_DATA >= '20130101' "
	_sQuery += " ORDER BY SZB.ZB_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Indenizacoes a Pagar..." +(cTmpAlias)->zb_codigo )

		sLin := StrZero(Val((cTmpAlias)->ZB_CLIENTE),8) //Codigo do Cliente
		sLin += StrZero(Val((cTmpAlias)->ZB_CODIGO),6)  //Codigo de Indenizacao
		sLin += (cTmpAlias)->ZB_DATA                    //Data da Indenizacao
		//sLin += StrZero((cTmpAlias)->SALDO * 100,9)     //Valor da Indenizacao
		sLin += StrZero((cTmpAlias)->ZB_TOTAL * 100,9)     //Valor da Indenizacao
		sLin += "V"                                     //Tipo da Indenizacao (V=Valor,P=Produto)

		//20141009
		//	Ind_CodMotivoInd	NUM	3	33	CÛdigo do Motivo da IndenizaÁ„o
		//estou mandando em branco, pois o motivo n„o est· mais no cabeÁalho da indenizaÁ„o, apenas no item
		sLin += "  " 
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return



//Indenizacoes a pagar
Static Function expprodinp(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDI.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SA1.A1_VEND, "            
	_sQuery += "       SZC.ZC_PRODUTO, "            
	_sQuery += "       SZC.ZC_QUANT, "            
	_sQuery += "       SZC.ZC_TOTAL, "            
	_sQuery += "       SZB.ZB_SALDO AS SALDO" 
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SZC")+" SZC, "
	_sQuery += "       "+RetSqlName("SZ4")+" SZ4, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SZC.ZC_CODIGO    = SZB.ZB_CODIGO "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "   AND SZC.ZC_FILIAL  = '"+xfilial("SZC")+"' "
	_sQuery += "   AND SZ4.Z4_FILIAL  = '"+xfilial("SZ4")+"' "
	_sQuery += "   AND SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZC.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ4.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZB.ZB_SALDO   > 0.00 "
	//_sQuery += "   AND SZB.ZB_STATUS  = '2' "
	//_sQuery += "   AND SZB.ZB_SITUA  IN ('6','7') "
	//20141016  -- incluida a 2 (Recolhe/confere) para que eles vejam indenizaÁıs j· cadastradas
	//_sQuery += "   AND SZB.ZB_SITUA  IN ('2','6','7') "
	_sQuery += "   AND SZB.ZB_SITUA  IN ('02','11') " //nova situa
	//_sQuery += "   AND SZB.ZB_TIPO    <> '003' "
	_sQuery += "   AND SZB.ZB_DATA >= '20130101' "

	//20170126 -- se envia para o vendedor
	_sQuery += "   AND SZ4.Z4_COD = SZC.ZC_MOTIND 


	_sQuery += " ORDER BY SZB.ZB_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Indenizacoes a Pagar..." +(cTmpAlias)->zb_codigo )

		sLin := StrZero(Val((cTmpAlias)->ZB_CODIGO),6)  //Codigo de Indenizacao
		sLin += StrZero(Val((cTmpAlias)->ZC_PRODUTO),6) //Codigo Produto
		sLin += StrZero((cTmpAlias)->ZC_QUANT * 100,9)  //Quantidade
		sLin += StrZero((cTmpAlias)->ZC_TOTAL * 100,9)  //Total
		sLin += CRLF                                   //Quebra de linha e retorno do carro
		/*
		Produtos IndenizaÁ„o		XXXINDI.TXT
		IndI_CodInde	NUM	6	6	CÛdigo da IndenizaÁ„o
		IndI_ CodProd	NUM	6	6	CÛdigo item
		IndI_Qta_Item	NUM	12	12	Quantidade 9(02)v99
		IndI_PreÁo	NUM	5	5	PreÁo liquido9(02)v99
		*/	
		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Titulos financeiro
Static Function exptitulos(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'TITU.TXT',0)
	Local _CliAnt    := ""
	Local _NumAnt    := ""
	Local _PreAnt    := ""
	Local _ParAnt    := ""


	_sQuery  := ""
	_sQuery  := " SELECT SE1.E1_CLIENTE,"
	_sQuery  += "        SE1.E1_NUM,"
	_sQuery  += "        SE1.E1_TIPO,"
	_sQuery  += "        SE1.E1_PREFIXO,"
	_sQuery  += "	      SE1.E1_PARCELA,"
	_sQuery  += " 		   SE1.E1_EMISSAO,"
	_sQuery  += "	 	   SE1.E1_VENCREA,"
	_sQuery  += "	  	   SE1.E1_VALOR "
	_sQuery  += "   FROM "+RetSqlName("SE1")+" SE1 "
	_sQuery  += " WHERE SE1.E1_SALDO   <> 0 "
	_sQuery  += "   AND SE1.E1_TIPO    <> 'NCC' "
	_sQuery  += "   AND SE1.E1_FILIAL  = '"+xfilial("SE1")+"' "
	_sQuery  += "   AND SE1.D_E_L_E_T_ = '' "
	_sQuery  += "   AND SE1.E1_VEND1  = '"+AllTrim(_cVendedor)+"' "
	_sQuery  += "ORDER BY SE1.E1_CLIENTE, "
	_sQuery  += "         SE1.E1_NUM, "
	_sQuery  += "         SE1.E1_PREFIXO, "
	_sQuery  += "         SE1.E1_PARCELA "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Duplicatas Selecionadas..."+(cTmpAlias)->e1_cliente )

		If _CliAnt <> (cTmpAlias)->E1_CLIENTE .Or.;
				_NumAnt <> (cTmpAlias)->E1_NUM     .Or.;
				_PreAnt <> (cTmpAlias)->E1_PREFIXO .Or.;
				_ParAnt <> (cTmpAlias)->E1_PARCELA

			_cValor := StrZero((cTmpAlias)->E1_VALOR,12,2)
			_cValor := Substr(_cValor,5,5)+RIGHT(_cValor,2)

			sLin := StrZero(Val((cTmpAlias)->E1_CLIENTE),8)                                  //CODIGO DO CLIENTE
			sLin += IIf(alltrim((cTmpAlias)->E1_TIPO)=="CH","1","2")                         //TIPO DO DOCUMENTO(1=CHEQUE,2=DUPLICATA)
			sLin += "0"+(cTmpAlias)->E1_NUM                                                  //NUMERO DO DOCUMENTO
			sLin += (cTmpAlias)->E1_EMISSAO                                                  //DATA DE EMISSAO
			sLin += (cTmpAlias)->E1_VENCREA                                                  //DATA DE VENCIMENTO
			sLin += _cValor                                                                  //VALOR DO DOCUMENTO
			sLin += CRLF                                                                    //QUEBRA DE LINHA E RETORNO DO CARRO

			fwrite(nHdl,sLin,Len(sLin))

		EndIf

		_CliAnt := (cTmpAlias)->E1_CLIENTE
		_NumAnt := CVALTOCHAR(VAL((cTmpAlias)->E1_NUM))
		_PreAnt := (cTmpAlias)->E1_PREFIXO
		_ParAnt := (cTmpAlias)->E1_PARCELA

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao grupos
Static Function expgrupos(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'GRUP.TXT',0)

	_sQuery  := ""
	_sQuery  := "SELECT SBM.BM_GRUPO, "
	_sQuery  += "       SBM.BM_DESC "
	_sQuery  += "  FROM "+RetSqlName("SBM")+" SBM "
	_sQuery  += " WHERE SBM.BM_GRUPO  IN ('0001','0002','0003','0004','0005','0007') "
	_sQuery  += "   AND SBM.BM_FILIAL  = '"+xfilial("SBM")+"' "
	_sQuery  += "   AND SBM.D_E_L_E_T_ = '' "
	_sQuery  += "ORDER BY SBM.BM_GRUPO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Processando grupos..." +(cTmpAlias)->bm_grupo )

		sLin := StrZero(Val((cTmpAlias)->BM_GRUPO),4) //Identificao do grupo de produtos
		sLin += LEFT((cTmpAlias)->BM_DESC,30)         //Descricao do grupo de produtos
		sLin += CRLF                                 //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao roteiros
Static Function exproteiro(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'ROTE.TXT',0)
	Local _lGera := .T.

	Local _nSemMes := SemMes(dDataBase)


	_sQuery := ""
	_sQuery := " SELECT DA7.DA7_PERCUR, "
	_sQuery += "        DA7.DA7_ROTA, "
	_sQuery += "        DA7.DA7_SEQUEN, "
	_sQuery += "        DA7.DA7_CLIENT, "
	_sQuery += "        DA7.DA7_SEMANA "
	_sQuery += "   FROM "+RetSqlName("DA6")+" DA6, "
	_sQuery += "        "+RetSqlName("DA7")+" DA7 "
	_sQuery += "  WHERE DA6_FILIAL     = '"+xfilial("DA6")+"' "
	_sQuery += "    AND DA7_FILIAL     = '"+xfilial("DA7")+"' "
	_sQuery += "    AND DA6.D_E_L_E_T_ = '' "
	_sQuery += "    AND DA7.D_E_L_E_T_ = '' "
	_sQuery += "    AND DA6.DA6_ROTA   = DA7.DA7_ROTA "
	_sQuery += "    AND DA6.DA6_ROTA BETWEEN '"+AllTrim(_cVendedor)+"0"+"' AND '"+AllTrim(_cVendedor)+"9"+"' "
	_sQuery += "    AND SUBSTRING(DA7_PERCUR,1,3) = '"+AllTrim(_cVendedor)+"' "
	_sQuery += "    AND SUBSTRING(DA7_ROTA,1,3)   = '"+AllTrim(_cVendedor)+"' "
	_sQuery += " ORDER BY DA7_PERCUR, "
	_sQuery += "          DA7_SEQUEN, "
	_sQuery += "          DA7_CLIENT "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Clientes P/ Rota Selecionados... "+(cTmpAlias)->da7_client)

		//VERIFICA SE O CLIENTE ESTA ROTEIRO, CASO NAO ESTEJA, NAO ENTRA NA EXPORTACAO
		_Visita := substr((cTmpAlias)->DA7_PERCUR,4,1)

		If _Visita $ "01234"
			_Semana := "0"
		elseIf _Visita $ "56789"
			_Semana := "1"
		elseIf _Visita $ "ABCDE"
			_Semana := "2"
		elseIf _Visita $ "FGHIJ"
			_Semana := "3"
		EndIf

		_DiaSemana := substr((cTmpAlias)->DA7_PERCUR,4,1)

		do case
		case _DiaSemana $ "05AF"
			_Dia := "2"    // Seg
		case _DiaSemana $ "16BG"
			_Dia := "3"    // Ter
		case _DiaSemana $ "27CH"
			_Dia := "4"    // Qua
		case _DiaSemana $ "38DI"
			_Dia := "5"    // Qui
		case _DiaSemana $ "49EJ"
			_Dia := "6"    // Sex
		endcase

		_lGera := .F.
		//20170330 - Verifica campo DA7_SEMANA - Que determina em qual semana especifica ser· enviado o cliente no roteiro.
		If !Empty((cTmpAlias)->DA7_SEMANA) .and. (cTmpAlias)->DA7_SEMANA <> '5' //todas



			nSem := _nSemMes //(Val(Left(retSem(dDataBase),2)))%4

			If (cTmpAlias)->DA7_SEMANA = '1' .and. nSem == 1 //0A
				_lGera := .T.
			Elseif (cTmpAlias)->DA7_SEMANA = '2'  .and. nSem == 2 //0B
				_lGera := .T.
			Elseif (cTmpAlias)->DA7_SEMANA = '3' .and. nSem == 3 //1A
				_lGera := .T.
			Elseif (cTmpAlias)->DA7_SEMANA = '4' .and. nSem == 4 //1B
				_lGera := .T.
			Endif

		Else
			_lGera := .T.
		Endif

		If _lGera
			sLin := StrZero(Val( _Semana ),1)               //Codigo do Roteiro
			sLin += _Dia                                    //Dia da semana(1=Segunda,2=Terca,3=Quarta,4=Quinta,5=Sexta)
			sLin += StrZero(Val((cTmpAlias)->DA7_CLIENT),8) //Codigo do cliente
			sLin += StrZero(Val((cTmpAlias)->DA7_SEQUEN),3) //Sequencia de visita no dia
			sLin += CRLF                                   //Quebra da linha e retorno do carro

			fwrite(nHdl,sLin,Len(sLin))
		Endif

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao litragem
Static Function explitrage(_cVendedor, cEdit1, cEdit2)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local cArqTrb    := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'LITR.TXT',0)
	Local _aArqTrb   := {}

	u_ArqTrb ("Cria", cArqTrb, {{"XCLI" ,"C",006,0},;  // Codigo do cliente
	{"XANO" ,"C",004,0},;  // Ano
	{"XGRU" ,"C",004,0},;  // Grupo de Produto
	{"XM01" ,"N",014,0},;  // Valor de Janeiro
	{"XM02" ,"N",014,0},;  // Valor de Fevereiro
	{"XM03" ,"N",014,0},;  // Valor de Marco
	{"XM04" ,"N",014,0},;  // Valor de Abril
	{"XM05" ,"N",014,0},;  // Valor de Maio
	{"XM06" ,"N",014,0},;  // Valor de Junho
	{"XM07" ,"N",014,0},;  // Valor de Julho
	{"XM08" ,"N",014,0},;  // Valor de Agosto
	{"XM09" ,"N",014,0},;  // Valor de Setembro
	{"XM10" ,"N",014,0},;  // Valor de Outubro
	{"XM11" ,"N",014,0},;  // Valor de Novembro
	{"XM12" ,"N",014,0}},; // Valor de Dezembro
	{"XCLI+XANO+XGRU"}, ;  //INDICE -> CLIENTE + ANO + GRUPO
	_aArqTrb)

	_sQuery := ""
	_sQuery := " SELECT SZY.ZY_CLI, "
	_sQuery += "        SZY.ZY_ANO, "
	_sQuery += "        SZY.ZY_MES, "
	_sQuery += "        SUM(SZY.ZY_LITROS) AS LITROS, "
	_sQuery += "        SZY.ZY_GRUPO "
	_sQuery += "   FROM "+RetSqlName("SZY")+" SZY, "
	_sQuery += "        "+RetSqlName("SA1")+" SA1  "
	_sQuery += "  WHERE SZY.ZY_CLI     = SA1.A1_COD "
	_sQuery += "    AND SZY.ZY_LOJA    = SA1.A1_LOJA "
	_sQuery += "    AND SZY.ZY_ANO BETWEEN '"+cEdit1+"' AND '"+cEdit2+"'"
	_sQuery += "    AND SA1.A1_VEND    = '"+Alltrim(_cVendedor)+"' "
	_sQuery += "    AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "    AND SZY.ZY_FILIAL  = '"+xfilial("SZY")+"' "
	_sQuery += "    AND SZY.D_E_L_E_T_ = '' "
	_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " GROUP BY SZY.ZY_CLI, "
	_sQuery += "          SZY.ZY_GRUPO, "
	_sQuery += "          SZY.ZY_ANO, "
	_sQuery += "          SZY.ZY_MES "
	_sQuery += " ORDER BY SZY.ZY_CLI,
	_sQuery += "          SZY.ZY_GRUPO, "
	_sQuery += "          SZY.ZY_ANO, "
	_sQuery += "          SZY.ZY_MES "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Processando Litragens..." +(cTmpAlias)->zy_grupo)

		DbSelectArea(cArqTrb)
		If !dbseek((cTmpAlias)->ZY_CLI+(cTmpAlias)->ZY_ANO+(cTmpAlias)->ZY_GRUPO)
			RecLock(cArqTrb,.T.)
			Replace XCLI WITH (cTmpAlias)->ZY_CLI
			Replace XANO WITH (cTmpAlias)->ZY_ANO
			Replace XGRU WITH (cTmpAlias)->ZY_GRUPO
			Replace XM01 WITH IIF((cTmpAlias)->ZY_MES =="01", (cTmpAlias)->LITROS,0)
			Replace XM02 WITH IIF((cTmpAlias)->ZY_MES =="02", (cTmpAlias)->LITROS,0)
			Replace XM03 WITH IIF((cTmpAlias)->ZY_MES =="03", (cTmpAlias)->LITROS,0)
			Replace XM04 WITH IIF((cTmpAlias)->ZY_MES =="04", (cTmpAlias)->LITROS,0)
			Replace XM05 WITH IIF((cTmpAlias)->ZY_MES =="05", (cTmpAlias)->LITROS,0)
			Replace XM06 WITH IIF((cTmpAlias)->ZY_MES =="06", (cTmpAlias)->LITROS,0)
			Replace XM07 WITH IIF((cTmpAlias)->ZY_MES =="07", (cTmpAlias)->LITROS,0)
			Replace XM08 WITH IIF((cTmpAlias)->ZY_MES =="08", (cTmpAlias)->LITROS,0)
			Replace XM09 WITH IIF((cTmpAlias)->ZY_MES =="09", (cTmpAlias)->LITROS,0)
			Replace XM10 WITH IIF((cTmpAlias)->ZY_MES =="10", (cTmpAlias)->LITROS,0)
			Replace XM11 WITH IIF((cTmpAlias)->ZY_MES =="11", (cTmpAlias)->LITROS,0)
			Replace XM12 WITH IIF((cTmpAlias)->ZY_MES =="12", (cTmpAlias)->LITROS,0)
		Else
			RecLock(cArqTrb,.F.)
			Replace XM01 WITH XM01 + IIF((cTmpAlias)->ZY_MES =="01", (cTmpAlias)->LITROS,0)
			Replace XM02 WITH XM02 + IIF((cTmpAlias)->ZY_MES =="02", (cTmpAlias)->LITROS,0)
			Replace XM03 WITH XM03 + IIF((cTmpAlias)->ZY_MES =="03", (cTmpAlias)->LITROS,0)
			Replace XM04 WITH XM04 + IIF((cTmpAlias)->ZY_MES =="04", (cTmpAlias)->LITROS,0)
			Replace XM05 WITH XM05 + IIF((cTmpAlias)->ZY_MES =="05", (cTmpAlias)->LITROS,0)
			Replace XM06 WITH XM06 + IIF((cTmpAlias)->ZY_MES =="06", (cTmpAlias)->LITROS,0)
			Replace XM07 WITH XM07 + IIF((cTmpAlias)->ZY_MES =="07", (cTmpAlias)->LITROS,0)
			Replace XM08 WITH XM08 + IIF((cTmpAlias)->ZY_MES =="08", (cTmpAlias)->LITROS,0)
			Replace XM09 WITH XM09 + IIF((cTmpAlias)->ZY_MES =="09", (cTmpAlias)->LITROS,0)
			Replace XM10 WITH XM10 + IIF((cTmpAlias)->ZY_MES =="10", (cTmpAlias)->LITROS,0)
			Replace XM11 WITH XM11 + IIF((cTmpAlias)->ZY_MES =="11", (cTmpAlias)->LITROS,0)
			Replace XM12 WITH XM12 + IIF((cTmpAlias)->ZY_MES =="12", (cTmpAlias)->LITROS,0)
		EndIf
		Msunlock(cArqTrb)

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	DbSelectArea(cArqTrb)
	DbGoTop()
	Do While !EOF()

		incproc("Salvando Litragens..." +(cArqTrb)->xcli)

		sLin := StrZero(Val((cArqTrb)->XCLI),8)                                        //Codigo do Cliente
		sLin += (cArqTrb)->XANO                                                        //Ano
		sLin += StrZero(Val((cArqTrb)->XGRU),4)                                        //Codigo do Grupo
		sLin += StrZero(IIf((cArqTrb)->XM01 > 999999,999999,(cArqTrb)->XM01 * 100),14) //Litragem de Janeiro
		sLin += StrZero(IIf((cArqTrb)->XM02 > 999999,999999,(cArqTrb)->XM02 * 100),14) //Litragem de Fevereiro
		sLin += StrZero(IIf((cArqTrb)->XM03 > 999999,999999,(cArqTrb)->XM03 * 100),14) //Litragem de Marco
		sLin += StrZero(IIf((cArqTrb)->XM04 > 999999,999999,(cArqTrb)->XM04 * 100),14) //Litragem de Abril
		sLin += StrZero(IIf((cArqTrb)->XM05 > 999999,999999,(cArqTrb)->XM05 * 100),14) //Litragem de Maio
		sLin += StrZero(IIf((cArqTrb)->XM06 > 999999,999999,(cArqTrb)->XM06 * 100),14) //Litragem de Junho
		sLin += StrZero(IIf((cArqTrb)->XM07 > 999999,999999,(cArqTrb)->XM07 * 100),14) //Litragem de Julho
		sLin += StrZero(IIf((cArqTrb)->XM08 > 999999,999999,(cArqTrb)->XM08 * 100),14) //Litragem de Agosto
		sLin += StrZero(IIf((cArqTrb)->XM09 > 999999,999999,(cArqTrb)->XM09 * 100),14) //Litragem de Setembro
		sLin += StrZero(IIf((cArqTrb)->XM10 > 999999,999999,(cArqTrb)->XM10 * 100),14) //Litragem de Outubro
		sLin += StrZero(IIf((cArqTrb)->XM11 > 999999,999999,(cArqTrb)->XM11 * 100),14) //Litragem de Novembro
		sLin += StrZero(IIf((cArqTrb)->XM12 > 999999,999999,(cArqTrb)->XM12 * 100),14) //Litragem de Dezembro
		sLin += CRLF                                                                  //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		DbSelectArea(cArqTrb)
		(cArqTrb)->(DbSkip())

	End Do

	fclose(nHdl)

	u_ArqTrb ("Fecha",cArqTrb,,,_aArqTrb)

Return

//Exportacao condicao de pagamento
Static Function expcondpag(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'PRAZ.TXT',0)

	_sQuery := ""
	_sQuery := " SELECT SE4.E4_CODIGO, "
	_sQuery += "        SE4.E4_DESCRI, "
	_sQuery += "        SE4.E4_COND, "
	_sQuery += "        SE4.E4_ACRSFIN "
	_sQuery += "   FROM "+RetSqlName("SE4")+" SE4 "
	_sQuery += "  WHERE SE4.E4_FILIAL  = '"+xfilial("SE4")+"' "
	_sQuery += "    AND SE4.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY SE4.E4_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Condicoes de Pagamento..." +(cTmpAlias)->e4_codigo )

		sLin := StrZero(Val((cTmpAlias)->E4_CODIGO),3)    //Codigo da condicao
		sLin += LEFT((cTmpAlias)->E4_DESCRI+SPACE(30),30) //Descricao da condicao de pagamento
		sLin += StrZero(Val((cTmpAlias)->E4_COND),3)      //Quantidade de dias
		sLin += StrZero((cTmpAlias)->E4_ACRSFIN * 100,4)  //%Acrescimo financeiro
		sLin += "B"                                       //Identificador da forma de pagamento (B=Banco,C=Cheque,D=Dinheiro)
		sLin += CRLF                                     //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao contatos
Static Function expcontato(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONT.TXT',0)

	_sQuery := ""
	_sQuery := " SELECT SZQ.ZQ_COD, "
	_sQuery += "        SZQ.ZQ_NOME "
	_sQuery += "   FROM "+RetSqlName("SZQ")+" SZQ "
	_sQuery += " WHERE SZQ.ZQ_FILIAL  = '"+xfilial("SZQ")+"' "
	_sQuery += "   AND SZQ.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY SZQ.ZQ_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Remetentes e destinatarios..." +(cTmpAlias)->zq_cod )

		sLin := StrZero(Val((cTmpAlias)->ZQ_COD),3)     //Codigo do contato
		sLin += LEFT((cTmpAlias)->ZQ_NOME+SPACE(20),20) //Descricao do contato
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao mensagens
Static Function expmensage(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MENS.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZ0.Z0_CODIGO, "
	_sQuery += "       SZ0.Z0_DATA, "
	_sQuery += "       SZ0.Z0_HORA, "
	_sQuery += "       SZ0.Z0_MENS "
	_sQuery += " FROM "+RetSqlName("SZ0")+" SZ0 "
	_sQuery += "WHERE SZ0.Z0_FILIAL  = '"+xfilial("SZ0")+"' "
	_sQuery += "  AND SZ0.D_E_L_E_T_ = '' "
	_sQuery += "  AND SZ0.Z0_VEND    = '"+_cVendedor+"' "
	_sQuery += "  AND SZ0.Z0_DATA    >= '"+Dtos(dDataBase-7)+"' "
	_sQuery += "ORDER BY SZ0.Z0_VEND, "
	_sQuery += "         SZ0.Z0_DATA, "
	_sQuery += "         SZ0.Z0_HORA "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	TCSetField(cTmpAlias,"Z0_DATA","D")
	Do While !(cTmpAlias)->(EOF())

		incproc("Mensagens... " +(cTmpAlias)->z0_codigo)

		sLin := StrZero(Val((cTmpAlias)->Z0_CODIGO),3)    //Codigo do Remetente
		sLin += DTOS((cTmpAlias)->Z0_DATA)                //Data
		sLin += LEFT((cTmpAlias)->Z0_HORA,2)              //Hora
		sLin += Substr((cTmpAlias)->Z0_HORA,4,2)          //Minutos
		sLin += LEFT((cTmpAlias)->Z0_MENS+Space(120),120) //Descricao
		sLin += CRLF                                     //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao motivo de nao atendimento
Static Function expmotnao(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MOTI.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
	_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "  AND SX5.X5_TABELA  = 'A5' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Motivos de nao Atendimento..." +(cTmpAlias)->x5_chave )

		sLin := StrZero(Val((cTmpAlias)->X5_CHAVE),2)                    //Codigo do motivo
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40)
		If  Alltrim((cTmpAlias)->x5_chave) $ "01/08/11/12"                        //Descricao do motivo
			//sLin += IIf(strzero(val((cTmpAlias)->x5_chave),2)=="01","N","S") //Obriga inventario (S=Sim,N=Nao)
			sLin += "N" //Obriga inventario (S=Sim,N=Nao)
		Else
			sLin += "S" //Obriga inventario (S=Sim,N=Nao)
		Endif
		sLin += CRLF                                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao descricao da lista de preco
Static Function expdescric(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'LPRE.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT DA0.DA0_CODTAB, "
	_sQuery += "       DA0.DA0_DESCRI "
	_sQuery += "  FROM "+RetSqlName("DA0")+" DA0 "
	_sQuery += " WHERE DA0.DA0_FILIAL = '"+xfilial("DA0")+"' "
	_sQuery += "   AND DA0.DA0_ATIVO  = '1' "
	_sQuery += "   AND DA0.D_E_L_E_T_ = '' "
	_sQuery += "ORDER BY DA0.DA0_CODTAB "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Descricao das listas de preco... "+(cTmpAlias)->da0_codtab)

		sLin := LEFT((cTmpAlias)->DA0_CODTAB,3)            //codigo da lista de preco
		sLin += LEFT((cTmpAlias)->DA0_DESCRI+Space(30),30) //Descricao da lista de preco
		sLin += CRLF                                      //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao lista de precos
Static Function explista(_cVendedor, lCheckBx21)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'PREC.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT DA1.DA1_CODTAB,
	_sQuery += "       DA1.DA1_CODPRO,
	_sQuery += "       DA1.DA1_PRCVEN,
	_sQuery += "       SB1.B1_DESC,
	_sQuery += "       SB1.B1_UM,
	_sQuery += "       SB1.B1_ATIVO, "
	_sQuery += "       SB1.B1_GRUPO,
	_sQuery += "       SB1.B1_QE "
	_sQuery += "  FROM "+RetSqlName("DA1")+" DA1,"
	_sQuery += "       "+RetSqlName("DA0")+" DA0,"
	_sQuery += "       "+RetSqlName("SB1")+" SB1 "
	_sQuery += " WHERE DA1.DA1_FILIAL = '"+xfilial("DA1")+"' "
	_sQuery += "   AND DA0.DA0_FILIAL = '"+xfilial("DA0")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
	_sQuery += "   AND DA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND DA0.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND DA1.DA1_CODPRO = SB1.B1_COD "
	_sQuery += "   AND DA0.DA0_CODTAB = DA1.DA1_CODTAB "
	_sQuery += "   AND DA0.DA0_ATIVO  = '1' "
	//If !(lCheckBx21)
	// produtos inativos = Nao (Envia somente ativos)
	//_sQuery += "   AND B1.B1_ATIVO    <> 'N' "
	//EndIf
	_sQuery += "   AND SB1.B1_GRUPO    < 10 "
	_sQuery += "ORDER BY DA1.DA1_CODTAB, "
	_sQuery += "         DA1.DA1_CODPRO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Listas de preco... "+(cTmpAlias)->da1_codtab)

		sLin := LEFT((cTmpAlias)->DA1_CODTAB,3)          //Codigo da Lista de Preco
		//sLin += LEFT((cTmpAlias)->DA1_CODPRO,6)          //Codigo do Produto
		sLin += LEFT(ProdToPalm((cTmpAlias)->DA1_CODPRO),8)          //Codigo do Produto
		sLin += STRZERO((cTmpAlias)->DA1_PRCVEN*100 , 7) //Preco de Venda
		sLin += "0000000"                                //Valor da Subs. Tributaria ou Valor da Base
		sLin += CRLF                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao descontos por cliente e grupo de produtos
Static Function expdescgru(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'DESCG.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZ3.Z3_CLIENTE,
	_sQuery += "       SZ3.Z3_GRUPO, "
	_sQuery += "       SZ3.Z3_PARTDT, "
	_sQuery += "       SZ3.Z3_INICIO, "
	_sQuery += "       SZ3.Z3_FIM "
	_sQuery += "  FROM "+RetSqlName("SZ3")+" SZ3 "
	_sQuery += " WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
	_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ3.Z3_GRUPO   <> '' "
	_sQuery += "   AND SZ3.Z3_SUBGPO  = '' "
	_sQuery += "   AND SZ3.Z3_GRPCLI  = '' "
	_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
	_sQuery += "   AND SZ3.Z3_PRODUTO = '' "
	_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"'"
	_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Descontos cliente e grupo de produtos... "+(cTmpAlias)->z3_cliente)

		sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8) //Codigo do Cliente
		sLin += STRZERO(VAL((cTmpAlias)->Z3_GRUPO),4)   //Codigo do Grupo
		sLin += STRZERO((cTmpAlias)->Z3_PARTDT,4)       //Percentual de Descontos
		sLin += (cTmpAlias)->Z3_INICIO                  //Data de Validade Inicial
		sLin += (cTmpAlias)->Z3_FIM                     //Data de Validade Final
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao descontos por cliente e sub-grupo
Static Function expdescsub(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'DESCSG.TXT',0)

	_sQuery := "SELECT SZ3.Z3_CLIENTE, "
	_sQuery += "		 SZ3.Z3_GRUPO, "
	_sQuery += "		 SZ3.Z3_PARTDT, "
	_sQuery += "		 SZ3.Z3_INICIO, "
	_sQuery += "		 SZ3.Z3_FIM, "
	_sQuery += "		 SZ3.Z3_SUBGPO "
	_sQuery += "  FROM " + RetSqlName("SZ3")+" SZ3 "
	_sQuery += " WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
	_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ3.Z3_GRUPO   <> '' "
	_sQuery += "   AND SZ3.Z3_SUBGPO  <> '' "
	_sQuery += "   AND SZ3.Z3_GRPCLI  = '' "
	_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
	_sQuery += "   AND SZ3.Z3_PRODUTO = '' "
	_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
	_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Desc p/cliente X sub-grupo... " +(cTmpAlias)->z3_cliente )

		sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8) //Codigo do Cliente
		sLin += STRZERO(VAL((cTmpAlias)->Z3_GRUPO),4)   //Codigo do Grupo
		sLin += STRZERO(VAL((cTmpAlias)->Z3_SUBGPO),2)  //Codigo do Subgrupo
		sLin += STRZERO((cTmpAlias)->Z3_PARTDT,4)       //Percentual de Descontos
		sLin += (cTmpAlias)->Z3_INICIO                  //Data de Validade Inicial
		sLin += (cTmpAlias)->Z3_FIM                     //Data de Validade Final
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao descontos por cliente e produto
Static Function expdescpro(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'DESCP.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZ3.Z3_CLIENTE,
	_sQuery += "		 SZ3.Z3_GRUPO, "
	_sQuery += "		 SZ3.Z3_PARTDT, "
	_sQuery += "		 SZ3.Z3_INICIO, "
	_sQuery += "       SZ3.Z3_FIM, "
	_sQuery += "		 SZ3.Z3_SUBGPO, "
	_sQuery += "		 SZ3.Z3_PRODUTO "
	_sQuery += "  FROM " + RetSqlName("SZ3")+" SZ3 "
	_sQuery += " WHERE SZ3.Z3_FILIAL  = '" + xfilial("SZ3") + "' "
	_sQuery += "   AND SZ3.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ3.Z3_GRUPO   = '' "
	_sQuery += "   AND SZ3.Z3_SUBGPO  = '' "
	_sQuery += "   AND SZ3.Z3_GRPCLI  = ''  "
	_sQuery += "   AND SZ3.Z3_CLIENTE <> '' "
	_sQuery += "   AND SZ3.Z3_PRODUTO <> '' "
	_sQuery += "   AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
	_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Desconto cliente X produto... " +(cTmpAlias)->z3_cliente )

		sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8)  //Codigo do cliente
		//	sLin += STRZERO(VAL((cTmpAlias)->Z3_PRODUTO), 6) //Codigo do produto
		//sLin += STRZERO(VAL(ProdToPalm((cTmpAlias)->Z3_PRODUTO)), 6) //Codigo do produto
		sLin += STRZERO(VAL(ProdToPalm((cTmpAlias)->Z3_PRODUTO)), 8) //Codigo do produto
		sLin += STRZERO((cTmpAlias)->Z3_PARTDT, 4)       //Percentual de descontos
		sLin += (cTmpAlias)->Z3_INICIO                   //Data de Validade Inicial
		sLin += (cTmpAlias)->Z3_FIM                      //Data de Validade Final
		sLin += CRLF                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Desconto por grupo de clientes
Static Function expdescgrp(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'DESCC.TXT',0)

	_sQuery := ""
	_sQuery := " SELECT SZ3.Z3_CLIENTE, "
	_sQuery += " 	     SZ3.Z3_GRPCLI, "
	_sQuery += "  	     SZ3.Z3_PARTDT, "
	_sQuery += "   	  SZ3.Z3_INICIO, "
	_sQuery += "        SZ3.Z3_FIM, "
	_sQuery += "		  SZ3.Z3_SUBGPO, "
	_sQuery += "		  SZ3.Z3_PRODUTO "
	_sQuery += "   FROM " + RetSqlName("SZ3")+" SZ3 "
	_sQuery += "  WHERE SZ3.Z3_FILIAL  = '"+xfilial("SZ3")+"' "
	_sQuery += "    AND SZ3.D_E_L_E_T_ = '' "
	_sQuery += "    AND SZ3.Z3_GRUPO   = '' "
	_sQuery += "    AND SZ3.Z3_SUBGPO  = '' "
	_sQuery += "    AND SZ3.Z3_GRPCLI  <> '' "
	_sQuery += "    AND SZ3.Z3_CLIENTE = '' "
	_sQuery += "    AND SZ3.Z3_PRODUTO = '' "
	_sQuery += "    AND SZ3.Z3_FIM     >= '"+DTOS(dDataBase)+"' "
	_sQuery += "ORDER BY SZ3.Z3_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Desconto Cliente X produto... " +(cTmpAlias)->z3_cliente)

		sLin := STRZERO(VAL((cTmpAlias)->Z3_CLIENTE),8)  //Codigo do Cliente
		sLin += STRZERO(VAL((cTmpAlias)->Z3_GRPCLI),6)   //Codigo do Grupo do Cliente
		sLin += IIF((cTmpAlias)->Z3_PARTDT>999, STRZERO(((cTmpAlias)->Z3_PARTDTd),4),STRZERO(((cTmpAlias)->Z3_PARTDT*100),4)) //Percentual de descontos
		sLin += (cTmpAlias)->Z3_INICIO                   //Data de Validade Inicial
		sLin += (cTmpAlias)->Z3_FIM                      //Data de Validade Final
		sLin += CRLF                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao contratos de clientes
Static Function expcontrat(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local _aArea2    := GetArea()
	Local _aArea3    := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local cTmpAlias2 := GetNextAlias()
	Local cTmpAlias3 := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONTC.TXT',0)
	Local nHdl2      := _fCreate(_sLocDef+'BOCON.TXT',0)
	Local nHdl3      := _fCreate(_sLocDef+'CONTE.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZR.ZR_CLIENTE, "
	_sQuery += "       SZR.ZR_CODIGO, "
	_sQuery += "       SZR.ZR_DTINI, "
	_sQuery += "       SZR.ZR_DTFIN, "
	_sQuery += "       SZR.ZR_TOTAL, "
	_sQuery += "       SZR.ZR_SALDO, "
	_sQuery += "       SZR.ZR_META, "
	_sQuery += "       SZR.ZR_EXCLUS, "
	_sQuery += "       SZR.ZR_COMPR, "
	_sQuery += "       SZR.ZR_ADESAO, "
	_sQuery += "       SZR.ZR_OUTROS, "
	_sQuery += "       SZR.ZR_MOTIVO "
	_sQuery += "  FROM "+RetSqlName("SZR")+" SZR ,"
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZR.ZR_FILIAL  = '"+xFilial("SZR")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZR.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.A1_COD     = SZR.ZR_CLIENTE "
	_sQuery += "   AND SZR.ZR_SALDO   > 0 "
	//20140403 - Verifica data da bonificacao
	_sQuery += "   AND SZR.ZR_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZR.ZR_DTFIN >= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += " ORDER BY SZR.ZR_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		INCPROC("Contratos por cliente..." +(cTmpAlias)->zr_cliente)

		sLin := StrZero(VAL((cTmpAlias)->ZR_CLIENTE),8)  //CODIGO DO CLIENTE
		sLin += (cTmpAlias)->ZR_CODIGO                   //CODIGO DO CONTRATO
		sLin += (cTmpAlias)->ZR_DTINI                    //DATA INICIAL DO CONTRATO
		sLin += (cTmpAlias)->ZR_DTFIN                    //DATA FINAL DO CONTRATO
		sLin += STRZERO((cTmpAlias)->ZR_TOTAL*100,09)    //VALOR DA BONIFICACAO
		sLin += STRZERO((cTmpAlias)->ZR_SALDO*100,09)    //SALDO DE BONIFICACAO
		sLin += STRZERO((cTmpAlias)->ZR_META*100,14)     //METAS DE LITROS DO CONTRATO
		sLin += (cTmpAlias)->ZR_EXCLUS                   //CONTRATO EXCLUSIVO (S=SIM/N=NAO)
		sLin += (cTmpAlias)->ZR_COMPR                    //TERMO DE COMPROMISSO (S=SIM,N=NAO)
		sLin += (cTmpAlias)->ZR_ADESAO                   //TERMO DE ADESAO (S=SIM, N=NAO)
		//20140508
		sLin += (cTmpAlias)->ZR_MOTIVO                   //MOTIVO
		sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

	// Bonificacoes pagas por contratos com cliente
	_aArea2    := GetArea()
	cTmpAlias2 := GetNextAlias()
	_sQuery := ""
	_sQuery := "SELECT SZS.ZS_CLIENTE, "
	_sQuery += "       SZS.ZS_CODIGO, "
	_sQuery += "       SZS.ZS_VALOR, "
	_sQuery += "       SZS.ZS_NUMNF, "
	_sQuery += "       SZS.ZS_LITROS, "
	_sQuery += "       SZS.ZS_DTPGTO "
	_sQuery += "  FROM "+RetSqlName("SZS")+" SZS ,"
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZS.ZS_FILIAL  = '"+xFilial("SZS")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZS.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.A1_COD     = SZS.ZS_CLIENTE "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += " ORDER BY SZS.ZS_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias2,.F.,.T.)
	Do While !(cTmpAlias2)->(EOF())

		incproc("Contratos pagos por cliente..." +(cTmpAlias2)->zs_cliente )

		sLin := StrZero(VAL((cTmpAlias2)->ZS_CLIENTE),8) //CODIGO DO CLIENTE
		sLin += (cTmpAlias2)->ZS_CODIGO                  //CODIGO DO CONTRATO
		sLin += STRZERO((cTmpAlias2)->ZS_VALOR*100, 9)   //VALOR BONIFICADO
		sLin += STRZERO((cTmpAlias2)->ZS_LITROS*100, 14) //LITROS BONIFICADOS
		sLin += (cTmpAlias2)->ZS_DTPGTO                  //DATA DO PAGAMENTO
		sLin += RIGHT(ALLTRIM((cTmpAlias2)->ZS_NUMNF),6) //NUMERO DA NOTA FISCAL
		sLin += CRLF                                    //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl2,sLin,Len(sLin))

		(cTmpAlias2)->(DbSkip())
	End Do
	(cTmpAlias2)->(DbCloseArea())
	RestArea(_aArea2)

	fclose(nHdl2)

	//Exportacao dos contratos de clientes exclusivos da concorrencia
	_aArea3    := GetArea()
	cTmpAlias3 := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT ZZ3.ZZ3_CODCLI, "
	_sQuery += "        ZZ3.ZZ3_TPCONT, "
	_sQuery += "        ZZ3.ZZ3_TMPCON, "
	_sQuery += "        ZZ3.ZZ3_DTINIC, "
	_sQuery += "        ZZ3.ZZ3_DATFIM, "
	_sQuery += "        ZZ3.ZZ3_VLRBON, "
	_sQuery += "        ZZ3.ZZ3_METALT, "
	_sQuery += "        ZZ3.ZZ3_CODCON "
	_sQuery += "   FROM "+RETSQLNAME("ZZ3")+" ZZ3 "
	_sQuery += "  WHERE ZZ3.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZZ3.ZZ3_FILIAL = '"+xFilial("ZZ3")+"'"
	_sQuery += "    AND ZZ3.ZZ3_CODVEN = '"+_cVendedor+"'"
	_sQuery += " ORDER BY ZZ3.ZZ3_CODCLI "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias3,.F.,.T.)
	Do While !(cTmpAlias3)->(EOF())

		incproc("Contratos exclusivos da concorrencia..." +(cTmpAlias3)->ZZ3_CODCLI )

		sLin := STRZERO(VAL((cTmpAlias3)->ZZ3_CODCLI),8)   //CODIGO DO CLIENTE
		sLin += LEFT(ALLTRIM((cTmpAlias3)->ZZ3_TPCONT),30) //DESCRICAO DO TIPO DE CONTRATO
		sLin += LEFT((cTmpAlias3)->ZZ3_TMPCON,10)          //TEMPO DE CONTRATO
		sLin += (cTmpAlias3)->ZZ3_DTINIC                   //DATA INICIAL DO CONTRATO
		sLin += (cTmpAlias3)->ZZ3_DATFIM                   //DATA FINAL DO CONTRATO
		sLin += STRZERO((cTmpAlias3)->ZZ3_VLRBON*100,9)    //VALOR BONIFICADO
		sLin += STRZERO((cTmpAlias3)->ZZ3_METALT*100,14)   //META EM LITROS/CONTRATO
		sLin += STRZERO(VAL((cTmpAlias3)->ZZ3_CODCON),8)   //CODIGO DO CONCORRENTE
		sLin += CRLF                                      //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl3,sLin,Len(sLin))

		(cTmpAlias3)->(DbSkip())
	End Do
	(cTmpAlias3)->(DbCloseArea())
	RestArea(_aArea3)

	fclose(nHdl3)

Return

//Exportacao metas do vendedor
Static Function expmetasv(_cVendedor, cEdit4,   cEdit5)
	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'META.TXT',0)

	MsgRun("Aguarde... Ajustando Metas",,{||aju_meta(_cVendedor, cEdit5)})

	_sQuery := ""
	_sQuery := " SELECT SZN.ZN_MESANO, "
	_sQuery += "        SZN.ZN_VENDE, "
	_sQuery += "        SZN.ZN_GRUPO, "
	_sQuery += "        SZN.ZN_TOTAL, "
	_sQuery += "        SZN.ZN_ATING "
	_sQuery += "   FROM "+RetSqlName("SZN")+" SZN "
	_sQuery += "  WHERE SZN.D_E_L_E_T_ = '' "
	_sQuery += "    AND SZN.ZN_VENDE = '" + _cVendedor + "' "
	_sQuery += "    AND RIGHT(SZN.ZN_MESANO,4) + LEFT(SZN.ZN_MESANO,2) BETWEEN '"+STRTRAN(cEdit4,"/","")+"' AND '"+STRTRAN(cEdit5,"/","")+"' "
	_sQuery += " ORDER BY SZN.ZN_MESANO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Metas atingidas... " +(cTmpAlias)->zn_grupo )

		sLin := RIGHT((cTmpAlias)->ZN_MESANO,4) + LEFT((cTmpAlias)->ZN_MESANO,2) //Ano e Mes
		sLin += (cTmpAlias)->ZN_GRUPO                                            //Codigo do Grupo
		sLin += STRZERO((cTmpAlias)->ZN_TOTAL * 1000, 13)                        //Meta Litragem
		sLin += STRZERO((cTmpAlias)->ZN_ATING * 1000, 13)                        //Meta Atingida
		sLin += CRLF                                                            //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao concorrentes
Static Function expconcor(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONCO.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT AC3.AC3_CODCON, "
	_sQuery += "       AC3.AC3_NOME "
	_sQuery += "  FROM "+RetSqlName("AC3")+" AC3 "
	_sQuery += " WHERE AC3.AC3_FILIAL = '" + xfilial("AC3") + "' "
	_sQuery += "   AND AC3.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY AC3.AC3_CODCON "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Concorrentes..." +(cTmpAlias)->ac3_codcon )

		sLin := StrZero(Val((cTmpAlias)->AC3_CODCON),8)  //Codigo do concorrente
		sLin += LEFT((cTmpAlias)->AC3_NOME+SPACE(20),20) //Descricao do concorrente
		sLin += CRLF                                    //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao Dias nao uteis
Static Function expdias(_cVendedor, cEdit3)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'DIAN.TXT',0)

	_sQuery := ""
	_sQuery := " SELECT SZG.ZG_DATA "
	_sQuery += "   FROM "+RetSqlName("SZG")+" SZG "
	_sQuery += "  WHERE SZG.ZG_FILIAL  = '"+xFilial("SZG")+"' "
	_sQuery += "    AND SZG.D_E_L_E_T_ = '' "
	_sQuery += "    AND LEFT(SZG.ZG_DATA, "+str(len(alltrim(STRTRAN(cEdit3,"/",""))),1)+") = '"+ALLTRIM(STRTRAN(cEdit3,"/",""))+"' "
	_sQuery += " ORDER BY SZG.ZG_DATA "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando dias uteis... " +(cTmpAlias)->zg_data )

		sLin := (cTmpAlias)->ZG_DATA //Dia util
		sLin += CRLF                //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao clientes exclusivos da concorrencia
Static Function expcliex(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CLCON.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZH.ZH_CODIGO, "
	_sQuery += "       SZH.ZH_NOME, "
	_sQuery += "       SZH.ZH_NREDUZ, "
	_sQuery += "       SZH.ZH_END, "
	_sQuery += "       SZH.ZH_CONTATO, "
	_sQuery += "       SZH.ZH_BAIRRO, "
	_sQuery += "       SZH.ZH_MUN, "
	_sQuery += "       SZH.ZH_VEND, "
	_sQuery += "       SZH.ZH_UF, "
	_sQuery += "       SZH.ZH_TEL, "
	_sQuery += "       SZH.ZH_TEL1, "
	_sQuery += "       SZH.ZH_TEL2, "
	_sQuery += "       SZH.ZH_CGC, "
	_sQuery += "       SZH.ZH_COND, "
	_sQuery += "       SZH.ZH_LC, "
	_sQuery += "       SZH.ZH_TABELA, "
	_sQuery += "       SZH.ZH_EMAIL, "
	_sQuery += "       SZH.ZH_DTCAD, "
	_sQuery += "       SZH.ZH_CEP, "
	_sQuery += "       SZH.ZH_POTENCI, "
	_sQuery += "       SZH.ZH_CANAL, "
	_sQuery += "       SZH.ZH_ANIVER, "
	_sQuery += "       SZH.ZH_INSCR, "
	_sQuery += "       SZH.ZH_INSCRM, "
	_sQuery += "       SZH.ZH_SOCIO1, "
	_sQuery += "       SZH.ZH_CPFSOC1, "
	_sQuery += "       SZH.ZH_SOCIO2, "
	_sQuery += "       SZH.ZH_CPFSOC2, "
	_sQuery += "       SZH.ZH_NOMBCO, "
	_sQuery += "       SZH.ZH_NUMAGE, "
	_sQuery += "       SZH.ZH_NUMCTA, "
	_sQuery += "       SZH.ZH_FREQUEN, "
	_sQuery += "       SZH.ZH_PRAZO, "
	_sQuery += "       SZH.ZH_ACTVEND,"
	_sQuery += "       SZH.ZH_VLCTRCQ,"
	_sQuery += "       SZH.ZH_FAIXAVL,"
	_sQuery += "       SZH.ZH_POSSCNQ"
	_sQuery += "  FROM "+RetSqlName("SZH")+" SZH "
	_sQuery += " WHERE SZH.ZH_FILIAL  = '"+xFilial("SZH")+"' "
	_sQuery += "   AND SZH.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZH.ZH_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZH.ZH_CODIGO  > '000999' "
	_sQuery += " ORDER BY SZH.ZH_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Clientes exclusivos da concorrencia... "+(cTmpAlias)->zh_codigo)

		sLin := StrZero(VAL((cTmpAlias)->ZH_CODIGO),8)                                          //Codigo do cliente
		sLin += LEFT((cTmpAlias)->ZH_NOME,40)                                                   //Nome do cliente
		sLin += LEFT((cTmpAlias)->ZH_NREDUZ,40)                                                 //Nome fantasia
		sLin += LEFT((cTmpAlias)->ZH_END,40)                                                    //Endereco
		sLin += LEFT((cTmpAlias)->ZH_CONTATO,15)                                                //Nome do contato
		sLin += LEFT((cTmpAlias)->ZH_BAIRRO,20)                                                 //Bairro
		sLin += LEFT((cTmpAlias)->ZH_MUN,20)                                                    //Cidade
		sLin += (cTmpAlias)->ZH_UF                                                              //Estado ou UF
		sLin += (cTmpAlias)->ZH_TEL                                                             //Telefone
		sLin += (cTmpAlias)->ZH_INSCR                                                           //Inscricao Estadual
		sLin += (cTmpAlias)->ZH_CGC                                                             //CGC
		sLin += (cTmpAlias)->ZH_COND                                                            //Condicao de pagamento
		sLin += IIf((cTmpAlias)->ZH_LC>99999999,"99999999",StrZero((cTmpAlias)->ZH_LC * 100,8)) //Limite de credito
		sLin += "1"                                                                             //Bloqueio
		sLin += (cTmpAlias)->ZH_TABELA                                                          //Codigo da lista de precos
		sLin += "000"                                                                           //Codigo da operacao
		sLin += "00000000"                                                                      //Data da ultima compra
		sLin += (cTmpAlias)->ZH_EMAIL                                                           //E-mail - versao nova alterar para 60
		sLin += "01"                                                                            //Cliente 1=Ativo/2=Inativo
		sLin += (cTmpAlias)->ZH_DTCAD                                                           //Data de cadastro
		sLin += (cTmpAlias)->ZH_POTENCI                                                         //Potencial do cliente - 20131114 - ver para atualizar com Elano
		sLin += "000000"                                                                        //Media de atraso
		sLin += (cTmpAlias)->ZH_CEP                                                             //CEP
		sLin += LEFT((cTmpAlias)->ZH_CANAL + space(4),4)                                        //Codigo do canal
		sLin += LEFT((cTmpAlias)->ZH_TEL1,15)                                                   //Telefone 1
		sLin += LEFT((cTmpAlias)->ZH_TEL2,15)                                                   //Telefone 2
		sLin += (cTmpAlias)->ZH_ANIVER                                                          //Data de aniversario do contato
		sLin += LEFT((cTmpAlias)->zh_inscrm, 18)                                                //Inscricao municipal
		sLin += LEFT((cTmpAlias)->zh_socio1, 30)                                                //Nome do socio 1
		sLin += LEFT((cTmpAlias)->zh_cpfsoc1, 14)                                               //CPF do socio 1
		sLin += LEFT((cTmpAlias)->zh_socio2, 30)                                                //Nome do socio 2
		sLin += LEFT((cTmpAlias)->zh_cpfsoc2, 14)                                               //CPF do socio 2
		sLin += LEFT((cTmpAlias)->zh_nombco, 30)                                                //Nome do banco
		sLin += LEFT((cTmpAlias)->zh_numage, 07)                                                //Numero da agencia
		sLin += LEFT((cTmpAlias)->zh_numcta, 15)                                                //Numero da conta
		sLin += strzero(val((cTmpAlias)->zh_frequen),3)                                         //Frequencia de visita
		sLin += strzero(val((cTmpAlias)->zh_prazo),3)                                           //Prazo de entrega
		sLin += (cTmpAlias)->ZH_POSSCNQ                                                         //Possibilidade de conquista
		sLin += LEFT((cTmpAlias)->ZH_ACTVEND, 20)                                               //Acao de vendas
		sLin += IIf((cTmpAlias)->ZH_VLCTRCQ > 999, STRZERO(((cTmpAlias)->ZH_VLCTRCQ),08), STRZERO(((cTmpAlias)->ZH_VLCTRCQ*100),08) ) //Valor do contrato para conquista
		sLin += IIf((cTmpAlias)->ZH_FAIXAVL > 999, STRZERO(((cTmpAlias)->ZH_FAIXAVL),05) , STRZERO(((cTmpAlias)->ZH_FAIXAVL*100),05) ) //Faixa de volume
		sLin += CRLF                                                                           //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao clientes x concorrencia
Static Function expclico(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONCL.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SA1.A1_COD, "
	_sQuery += "       SA1.A1_CODCONC "
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.A1_CODCONC IS NOT NULL "
	_sQuery += " ORDER BY SA1.A1_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando Concorrente X cliente... " +(cTmpAlias)->a1_cod)

		sLin := StrZero(VAL((cTmpAlias)->A1_COD),8)     //Codigo do cliente
		sLin += StrZero(VAL((cTmpAlias)->A1_CODCONC),8) //Codigo do concorrente
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao motivo da indenizacao
Static Function expmotind(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MOTIN.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZ4.Z4_COD, "
	_sQuery += "       SZ4.Z4_DESCRI, "
	_sQuery += "       SZ4.Z4_OBRATIV "
	_sQuery += "  FROM "+RetSqlName("SZ4")+" SZ4 "
	_sQuery += " WHERE SZ4.Z4_FILIAL  = '"+xFilial("SZ4")+"' "
	_sQuery += "   AND SZ4.D_E_L_E_T_ = '' "
	//_sQuery += "   AND SZ4.Z4_COD <> '009' "
	_sQuery += "   AND SZ4.Z4_BLOQ <>  'S' "
	_sQuery += "   AND SZ4.Z4_ENVVEND <>  'N' " //20170131 - n„o envia para vendedor
	_sQuery += " ORDER BY SZ4.Z4_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		Incproc("Salvando Motivos de indenizacao... " +(cTmpAlias)->z4_cod )

		sLin := StrZero(VAL((cTmpAlias)->Z4_COD),3) //Codigo do Motivo de Indenizacao
		sLin += LEFT((cTmpAlias)->Z4_DESCRI,40)     //Descricao do Motivo de Indenizacao
		sLin += (cTmpAlias)->Z4_OBRATIV             //Obriga Ativo (S=Sim,N=Nao)
		sLin += CRLF                               //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return



//Exportacao bonificacao por grupo e quantidade
/*Static Function expbongru()

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := _fCreate(_sLocDef+'BOGRP.TXT',0)

_sQuery := ""
_sQuery := "SELECT SZI.ZI_GRUPO, "
_sQuery += "       SZI.ZI_QTVEN, "
_sQuery += "       SZI.ZI_QTBON, "
_sQuery += "       SZI.ZI_CODPRO, "
_sQuery += "       SZI.ZI_DTINI, "
_sQuery += "       SZI.ZI_DTFIM, "
_sQuery += "       SZI.ZI_SUBGRP "
_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
_sQuery += "   AND SZI.ZI_DTINI <= '"+DTOS(DDATABASE)+"' "
_sQuery += "   AND SZI.ZI_DTFIM >= '"+DTOS(DDATABASE)+"' "
_sQuery += " ORDER BY SZI.ZI_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())

Incproc("Bonificacao por grupo QTDE... " +(cTmpAlias)->zi_grupo )

sLin := StrZero(VAL((cTmpAlias)->ZI_GRUPO),4)           //Codigo do grupo
sLin += StrZero((cTmpAlias)->ZI_QTVEN * 100 , 14)       //Qtd de venda para cada bonificacao
sLin += StrZero((cTmpAlias)->ZI_QTBON * 100 , 14)       //Qtd bonificacao para cada venda
sLin += LEFT(ProdToPalm((cTmpAlias)->ZI_CODPRO), 08)                //Codigo do Item para bonificacao
sLin += StrZero(Val(ALLTRIM((cTmpAlias)->ZI_SUBGRP)),2) //Codigo do Subgrupo
sLin += (cTmpAlias)->ZI_DTINI //Data Inicial
sLin += (cTmpAlias)->ZI_DTFIM //Data Final

sLin += CRLF                                           //Quebra de linha e retorno do carro

fwrite(nHdl,sLin,Len(sLin))

(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)
fclose(nHdl2)

Return

//Exportacao bonificacao por grupo e valor
Static Function expbonval()

Local sLin       := ""
Local _sQuery    := ""
Local _aArea     := GetArea()
Local cTmpAlias  := GetNextAlias()
Local nHdl       := _fCreate(_sLocDef+'VOGRP.TXT',0)


_sQuery := ""
_sQuery := "SELECT SZP.ZP_GRUPO, "
_sQuery += "       SZP.ZP_VALOR, "
_sQuery += "       SZP.ZP_QTDBONI, "
_sQuery += "       SZP.ZP_CODPRO, "
_sQuery += "       SZP.ZP_SUBGRP, "
_sQuery += "       SZP.ZP_DTINI , "
_sQuery += "       SZP.ZP_DTFIN "
_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
_sQuery += "   AND SZP.ZP_DTINI <= '"+DTOS(DDATABASE)+"' "
_sQuery += "   AND SZP.ZP_DTFIN >= '"+DTOS(DDATABASE)+"' "
_sQuery += "ORDER BY SZP.ZP_GRUPO "
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
Do While !(cTmpAlias)->(EOF())

incproc("Salvando Bonificacao por grupo VALOR... " +(cTmpAlias)->zp_grupo )

sLin := StrZero(VAL((cTmpAlias)->ZP_GRUPO),4)           //Codigo do grupo
sLin += StrZero((cTmpAlias)->ZP_VALOR*100,07)           //Valor de venda
sLin += StrZero((cTmpAlias)->ZP_QTDBONI*100,14)         //Quantidade bonificada
//sLin += LEFT((cTmpAlias)->ZP_CODPRO,06)                 //Codigo do item para bonificacao
sLin += LEFT(ProdToPalm((cTmpAlias)->ZP_CODPRO),08)                 //Codigo do item para bonificacao
sLin += StrZero(VAL(ALLTRIM((cTmpAlias)->ZP_SUBGRP)),2) //Subgrupo do produto
sLin += (cTmpAlias)->ZP_DTINI //Data Inicial
sLin += (cTmpAlias)->ZP_DTFIN //Data Final
sLin += CRLF                                           //Quebra de linha e retorno do carro

fwrite(nHdl,sLin,Len(sLin))

(cTmpAlias)->(DbSkip())
End Do
(cTmpAlias)->(DbCloseArea())
RestArea(_aArea)

fclose(nHdl)

Return
*/





//Nova Exportacao bonificacao por grupo e quantidade com a aquivo de itens para vendidos
Static Function exNvbongru()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+ 'BOGRP.TXT' ,0)
	Local nHdlIT     := _fCreate(_sLocDef+ 'TIGRP.TXT' ,0)
	Local _cClientes := ''
	Local aTIGRP     := {}
	Local nx         := 0

	//Busca bonificaÁıes validas
	_sQuery := ""
	_sQuery += " SELECT *, "
	_sQuery += " SZI.R_E_C_N_O_ "
	_sQuery += " FROM " +RETSQLNAME("SZI")+ " SZI  WHERE SZI.D_E_L_E_T_ = '' "
	_sQuery += " AND SZI.ZI_DTINI <= '" +DTOS(DDATABASE)+ "'"
	_sQuery += " AND SZI.ZI_DTFIM >= '" +DTOS(DDATABASE)+ "'"
	_sQuery += " ORDER BY SZI.ZI_CODIGO "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"ACAO",.F.,.T.)
	Do While !ACAO->(EOF())


		//Verifica os produtos a serem vendidos
		_sQuery := " "
		_sQuery += " select ZI_CODIGO, ZI_GRPVEN, A1_GRPVEN, A1_COD, A1_NOME, ZI_GRUPO, ZI_SUBGRP, ZI_PRODVEN, ZI_OBRIGA,  "
		_sQuery += " ZI_QTVEN, ZI_GRPBON, ZI_SGRPBON,ZI_CODPRO , ZI_QTBON , SZI.ZI_MULTIPL, ZI_DTINI, ZI_DTFIM, "
		_sQuery += " SB1_2.B1_COD as IT_BONIF , SB1_2.B1_GRUPO as GRUPOBONIF,  SB1_2.B1_SUBGPO as SUBGRBONIF, ZI_VLMIN,  "
		_sQuery += " SZI.ZI_CLIESP ,"
		_sQuery += " SZI.ZI_PVENESP ,"
		_sQuery += " SZI.ZI_PBONESP, "
		_sQuery += " SZI.ZI_PEDATU, "
		_sQuery += " SZI.ZI_QTDMIX, SZI.ZI_QTDLAN, SZI.ZI_QTDFLEX, ZI_DULTCOM  "
		_sQuery += " from " +RetSqlName("SZI")+ " SZI , " +RetSqlName("SA1")+ " SA1, "+RetSqlName("SB1")+ " SB1_2"
		_sQuery += " where SZI.D_E_L_E_T_ = ' '"
		_sQuery += " and SA1.D_E_L_E_T_ = ' '"
		_sQuery += " and SB1_2.D_E_L_E_T_ = ' '"// SB1_2 - produto bonificad

		if Alltrim(ACAO->ZI_GRPVEN ) != ""
			_sQuery += " and SA1.A1_GRPVEN = '"+ACAO->ZI_GRPVEN +"'"
		Endif
		if Alltrim( ACAO->ZI_CODCLI ) != ""
			_sQuery += " and SA1.A1_COD = '"+ACAO->ZI_CODCLI+"'"
			_sQuery += " and SA1.A1_LOJA = '"+ACAO->ZI_LJCLI+"'"
		Endif
		if Alltrim( ACAO->ZI_SEGUIM ) != ""
			_sQuery += " and SA1.A1_WTIPNEG = '"+ACAO->ZI_SEGUIM+"'"
		Endif
		if Alltrim( ACAO->ZI_TPNEGOC ) != ""
			_sQuery += " and SA1.A1_CANAL = '"+ACAO->ZI_TPNEGOC+"'"
		Endif
		if Alltrim( ACAO->ZI_POTENCI ) != ""
			_sQuery += " and SA1.A1_KNVPOTE IN "+FormatIN(alltrim(ACAO->ZI_POTENCI),";")+" "
		Endif
		if Alltrim( ACAO->ZI_GRPECO ) != ""
			_sQuery += " and SA1.A1_CODECO = '"+ACAO->ZI_GRPECO +"'"
		Endif
		if Alltrim( ACAO->ZI_CANAL ) != ""
			//20221222 - _sQuery += " and SA1.A1_CODCAN = '"+ACAO->ZI_CANAL +"'"

			// DWT Luciano Souza 20230112
			_sQuery += " and SA1.A1_CODCAN IN " + FormatIN( alltrim(ACAO->ZI_CANAL), ";" ) + " "
		Endif
		if Alltrim( ACAO->ZI_WCLASVI ) != ""
			_sQuery += " and SA1.A1_WCLASVI = '"+ACAO->ZI_WCLASVI +"'"
		Endif
		if Alltrim( ACAO->ZI_CLIESP ) != ""
			_sQuery += " and SA1.A1_COD IN "+FormatIN(alltrim(ACAO->ZI_CLIESP),";")+" "
		Endif

		//20171005 - filtra clientes por quantidade de dias sem compra
		if  ACAO->ZI_DULTCOM   > 0
			_sQuery += " and SA1.A1_ULTCOM <= '"+ DTOS((STOD(ACAO->ZI_DTINI) - ACAO->ZI_DULTCOM ))  + "'"
		Endif

		//20160721 -- verificar se o cliente j· possue uma bonificaÁao paga neste periodo. N„o manda mais neste caso
		If Len(aBonPagas) > 0
			cBonPagas := ""
			For nx:=1 to len(aBonPagas)
				IF aBonPagas[nx][2] == StrZero(VAL(ACAO->ZI_CODIGO),08) //se for o mesmo cÛdigo, desconsidera
					cBonPagas += aBonPagas[nx][1] + IIF(nx == Len(aBonPagas),"",";")
				Endif
			Next

			_sQuery += " AND SA1.A1_COD NOT IN "+formatIN(cBonPagas,";")+" "
		Endif


		//filtro nos produtos bonificados
		If Alltrim( ACAO->ZI_CODPRO ) != ""
			_sQuery += " AND SB1_2.B1_COD = '"+ACAO->ZI_CODPRO +"'"
		Endif

		If Alltrim( ACAO->ZI_SGRPBON ) != ""
			_sQuery += " AND SB1_2.B1_SUBGPO = '"+ACAO->ZI_SGRPBON+"'"
		Endif

		If Alltrim( ACAO->ZI_GRPBON ) != ""
			_sQuery += " AND SB1_2.B1_GRUPO = '"+ACAO->ZI_GRPBON+"'"
		Endif

		If Alltrim( ACAO->ZI_PBONESP ) != ""
			_sQuery += " AND SB1_2.B1_COD IN "+formatIN(alltrim(ACAO->ZI_PBONESP),";")+" "
		Endif

		_sQuery += " and SB1_2.B1_MSBLQL <> '1'
		_sQuery += " and SZI.R_E_C_N_O_ = "+CVALTOCHAR(ACAO->R_E_C_N_O_)
		_sQuery += " order by ZI_CODIGO, A1_COD, IT_BONIF"

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"BON",.F.,.T.)
		DbSelectArea("BON")

		_lPrimeiro := .T.
		aTIGRP := {}
		While !BON->(EOF()) // produtos a serem bonificadosadmin


			Incproc("Bonificacao por grupo QTDE... " + ACAO->ZI_GRUPO)

			//sLin := space(4)           //Codigo do grupo-  sempre ser· especifico
			sLin := BON->GRUPOBONIF
			sLin += StrZero( BON->ZI_QTVEN * 100 , 14)       //Qtd de venda para cada bonificacao
			sLin += StrZero(BON->ZI_QTBON * 100 , 14)       //Qtd bonificacao para cada venda
			sLin += LEFT(ProdToPalm(BON->IT_BONIF), 08)
			//sLin += space(2)  //sempre ser· especifico
			sLin += SUBSTR(ACAO->ZI_SUBGRP,1,2) // 20180215 BON->SUBGRBONIF
			sLin += BON->ZI_OBRIGA
			sLin += StrZero(BON->ZI_MULTIPL * 100,4) //MULTIPLO
			sLin += StrZero(VAL(BON->A1_COD),8)  //CODIO CLIENTE
			sLin += BON->ZI_DTINI //Data Inicial
			sLin += BON->ZI_DTFIM //Data Final
			sLin += Space(8) // Estar· no arquivo ITGRP.TXT
			sLin += StrZero(VAL(BON->ZI_CODIGO),8)
			sLin += StrZero(BON->ZI_VLMIN * 100,14) //Valor Minimo
			sLin += IIF(Empty(BON->ZI_PEDATU),"N",BON->ZI_PEDATU) //Pedido atual
			sLin += CRLF
			fwrite(nHdl,sLin,Len(sLin))


			If _lPrimeiro // gera o arquivo de vendidos apenas na primeira linha da aÁ„o

				_lPrimeiro := .F.


				//Pesquisa na ZZP se tem informaÁıes de itens da bonificaÁ„o
				_sQuery := " "
				_sQuery += " select *
				_sQuery += " from " +RetSqlName("ZZP")+ " ZZP "
				_sQuery += " where ZZP.D_E_L_E_T_ = ' '"
				_sQuery += " AND ZZP.ZZP_CODIGO = '"+BON->ZI_CODIGO+"' "

				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"VEN",.F.,.T.)
				DbSelectArea("VEN")

				//nHdlIT     := _fCreate(_sLocDef+'TIGRP.TXT',0)
				While !VEN->(EOF()) // produtos a serem bonificados


					//20160926
					sLinIt := ''

					sLinIt := VEN->ZZP_TIPO
					sLinIt += StrZero(VEN->ZZP_QTDVEN  * 100,14) //informaÁ„o est· fixa, mas ser· buscada da tabela
					sLinIt += StrZero(VEN->ZZP_VLRVEN  * 100,14)
					sLinIt += StrZero(VAL(VEN->ZZP_CODIGO),8)
					sLinIt += VEN->ZZP_OBRIGA
					sLinIt += LEFT(ProdToPalm(VEN->ZZP_CODPRO), 08)
					sLinIt += CRLF

					fwrite(nHdlIT,sLinIt,Len(sLinIt))


					VEN->(DbSkip())
				Enddo
				//fclose(nHdlIT)
				VEN->(DbCloseArea())


				//Verifica os produtos a serem vendidos e monta o arquivo de Itens
		/*		_sQuery := " "
				_sQuery += " select B1_COD 
				_sQuery += " from " +RetSqlName("SB1")+ " SB1 "
				_sQuery += " where SB1.D_E_L_E_T_ = ' '"
		
				if !Empty(BON->ZI_SUBGRP)
					_sQuery += " AND SB1.B1_SUBGPO = '"+BON->ZI_SUBGRP +"'"
				Endif
				
				if !Empty(BON->ZI_GRUPO)
					_sQuery += " AND SB1.B1_GRUPO = '"+BON->ZI_GRUPO +"'"
				Endif
				
				if !Empty(BON->ZI_PRODVEN)
					_sQuery += " AND SB1.B1_COD = '"+BON->ZI_PRODVEN +"'"
				Endif
				
				If !Empty(BON->ZI_PVENESP) 
					_sQuery += "AND SB1.B1_COD IN "+formatIN(alltrim(BON->ZI_PVENESP),";")+" "
				Endif
				
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"VEN",.F.,.T.)
				DbSelectArea("VEN")
		
				//nHdlIT     := _fCreate(_sLocDef+'TIGRP.TXT',0)
				While !VEN->(EOF()) // produtos a serem bonificados
				
				
					//20160926
					sLinIt := ''
					
					
					sLinIt := space(1)
					sLinIt += StrZero(1  * 100,14) //informaÁ„o est· fixa, mas ser· buscada da tabela
					sLinIt += StrZero(0* 100,14)
					sLinIt += StrZero(VAL(BON->ZI_CODIGO),8)
					sLinIt += "S" // ObrigatÛrio
					sLinIt += LEFT(ProdToPalm(VEN->B1_COD), 08)
					sLinIt += CRLF 
					
					fwrite(nHdlIT,sLinIt,Len(sLinIt))
					
										
					VEN->(DbSkip())
				Enddo
				//fclose(nHdlIT)
				VEN->(DbCloseArea())*/
				
				
				
			Endif

			BON->(DbSkip())
		Enddo
		BON->(DbCloseArea())
		
		ACAO->(DbSkip())
	EndDo
	
	ACAO->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdlIT)
	fclose(nHdl)

Return



//Nova Exportacao bonificacao por grupo e quantidade
Static Function e2xNvbongru()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'BOGRP.TXT',0)
	Local nHdlIT     := _fCreate(_sLocDef+'TIGRP.TXT',0)

	Local aTIGRP := {}
	/*_sQuery := "SELECT SZI.ZI_GRUPO, "
	_sQuery += "       SZI.ZI_QTVEN, "
	_sQuery += "       SZI.ZI_QTBON, "
	_sQuery += "       SZI.ZI_CODPRO, "
	_sQuery += "       SZI.ZI_DTINI, "
	_sQuery += "       SZI.ZI_DTFIM, "
	_sQuery += "       SZI.ZI_SUBGRP "
	_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
	_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
	_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
	_sQuery += "   AND SZI.ZI_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZI.ZI_DTFIM >= '"+DTOS(DDATABASE)+"' "
	_sQuery += " ORDER BY SZI.ZI_GRUPO "*/

	_sQuery := ""
	_sQuery += " SELECT "
	_sQuery += " SZI.ZI_GRUPO," 
	_sQuery += " SZI.ZI_SUBGRP,"
	_sQuery += " SZI.ZI_PRODVEN,"
	_sQuery += " SZI.ZI_QTVEN,"
	_sQuery += " SZI.ZI_QTBON,"
	_sQuery += " SZI.ZI_CODPRO,"
	_sQuery += " SZI.ZI_DTINI,"
	_sQuery += " SZI.ZI_DTFIM,"
	_sQuery += " SZI.ZI_SEGUIM,"
	_sQuery += " SZI.ZI_TPNEGOC,"
	_sQuery += " SZI.ZI_GRPVEN,"
	_sQuery += " SZI.ZI_POTENCI,"
	_sQuery += " SZI.ZI_GRPECO,"
	_sQuery += " SZI.ZI_CANAL,"
	_sQuery += " SZI.ZI_CODCLI,"
	_sQuery += " SZI.ZI_LJCLI,"
	_sQuery += " SZI.ZI_MULTIPL,"
	_sQuery += " SZI.ZI_GRPBON ,"
	_sQuery += " SZI.ZI_SGRPBON ,"
	_sQuery += " SZI.ZI_WCLASVI ,"
	_sQuery += " SZI.ZI_CLIESP ,"
	_sQuery += " SZI.ZI_PVENESP ,"
	_sQuery += " SZI.ZI_PBONESP ,"
	_sQuery += " SZI.R_E_C_N_O_, SZI.ZI_OBRIGA, SZI.ZI_CODIGO "
	_sQuery += " FROM " +RETSQLNAME("SZI")+ " SZI  WHERE SZI.D_E_L_E_T_ = '' "
	_sQuery += " AND SZI.ZI_DTINI <= '"+DTOS(DDATABASE)+"'"
	_sQuery += " AND SZI.ZI_DTFIM >= '"+DTOS(DDATABASE)+"' "
	_sQuery += " ORDER BY SZI.ZI_CODIGO "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())
		_lCLiente := .T.
		If Empty((cTmpAlias)->ZI_GRPVEN) .and. Empty((cTmpAlias)->ZI_CODCLI ) .and. Empty((cTmpAlias)->ZI_SEGUIM ) .and. Empty((cTmpAlias)->ZI_TPNEGOC) ;
		.and. Empty((cTmpAlias)->ZI_POTENCI) .and. Empty((cTmpAlias)->ZI_GRPECO) ;
		.and. Empty((cTmpAlias)->ZI_CANAL)   .and. Empty((cTmpAlias)->ZI_WCLASVI)  .and. Empty((cTmpAlias)->ZI_CLIESP)


			//menhuma informaÁ„o de cliente... manda campo de cliente em branco		
			_lCLiente := .f.	
			_sQuery := " "
			_sQuery += " select ZI_CODIGO, ZI_GRPVEN, ZI_GRUPO, ZI_SUBGRP, ZI_PRODVEN, ZI_OBRIGA,  "
			_sQuery += " ZI_QTVEN, ZI_GRPBON, ZI_SGRPBON,ZI_CODPRO , ZI_QTBON , SZI.ZI_MULTIPL, ZI_DTINI, ZI_DTFIM, "
			_sQuery += " SZI.ZI_CLIESP ,"
			_sQuery += " SZI.ZI_PVENESP ,"
			_sQuery += " SZI.ZI_PBONESP ,"
			_sQuery += " SZI.ZI_PEDATU, "
			_sQuery += " SZI.ZI_QTDMIX, SZI.ZI_QTDLAN, SZI.ZI_QTDFLEX,  "
			_sQuery += " SB1_2.B1_COD as IT_BONIF , SB1_2.B1_GRUPO as GRUPOBONIF,  SB1_2.B1_SUBGPO as SUBGRBONIF , ZI_VLMIN "
			_sQuery += " from " +RETSQLNAME("SZI")+ " SZI , "+RETSQLNAME("SB1")+ " SB1_2"
			_sQuery += " where SZI.D_E_L_E_T_ = ' '"

			_sQuery += " and SB1_2.D_E_L_E_T_ = ' '"// SB1_2 - produto bonificado

			//filtro nos produtos bonificados
			If ALLTRIM( (cTmpAlias)->ZI_GRPBON ) != ""
				_sQuery += " AND SB1_2.B1_GRUPO = '"+(cTmpAlias)->ZI_GRPBON+"'"
			ENDIF	
			If ALLTRIM( (cTmpAlias)->ZI_SGRPBON ) != ""
				_sQuery += " AND SB1_2.B1_SUBGPO = '"+(cTmpAlias)->ZI_SGRPBON+"'"
			ENDIF		
			IF ALLTRIM( (cTmpAlias)->ZI_CODPRO ) != ""
				_sQuery += " AND SB1_2.B1_COD = '"+(cTmpAlias)->ZI_CODPRO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_PBONESP ) != ""
				_sQuery += " AND SB1_2.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZI_PBONESP),";")+" "
			ENDIF

			_sQuery += " and SB1_2.B1_MSBLQL <> '1'
			_sQuery += " and SZI.R_E_C_N_O_ = '"+CVALTOCHAR((cTmpAlias)->R_E_C_N_O_) +"'"
			_sQuery += " order by ZI_CODIGO"


		Else

			_sQuery := " "
			_sQuery += " select ZI_CODIGO, ZI_GRPVEN, A1_GRPVEN, A1_COD, A1_NOME, ZI_GRUPO, ZI_SUBGRP, ZI_PRODVEN, ZI_OBRIGA,  "
			_sQuery += " ZI_QTVEN, ZI_GRPBON, ZI_SGRPBON,ZI_CODPRO , ZI_QTBON , SZI.ZI_MULTIPL, ZI_DTINI, ZI_DTFIM, "
			_sQuery += " SB1_2.B1_COD as IT_BONIF , SB1_2.B1_GRUPO as GRUPOBONIF,  SB1_2.B1_SUBGPO as SUBGRBONIF, ZI_VLMIN,  "
			_sQuery += " SZI.ZI_CLIESP ,"
			_sQuery += " SZI.ZI_PVENESP ,"
			_sQuery += " SZI.ZI_PBONESP,
			_sQuery += " SZI.ZI_PEDATU, "
			_sQuery += " SZI.ZI_QTDMIX, SZI.ZI_QTDLAN, SZI.ZI_QTDFLEX   "
			_sQuery += " from " +RETSQLNAME("SZI")+ " SZI , " +RETSQLNAME("SA1")+ " SA1, "+RETSQLNAME("SB1")+ " SB1_2"
			_sQuery += " where SZI.D_E_L_E_T_ = ' '"
			_sQuery += " and SA1.D_E_L_E_T_ = ' '"
			_sQuery += " AND SA1.A1_MSBLQL != '1'"
			_sQuery += " and SB1_2.D_E_L_E_T_ = ' '"// SB1_2 - produto bonificad
			IF ALLTRIM( (cTmpAlias)->ZI_GRPVEN ) != ""
				_sQuery += " and SA1.A1_GRPVEN = '"+(cTmpAlias)->ZI_GRPVEN +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_CODCLI ) != ""
				_sQuery += " and SA1.A1_COD = '"+(cTmpAlias)->ZI_CODCLI+"'"
				_sQuery += " and SA1.A1_LOJA = '"+(cTmpAlias)->ZI_LJCLI+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_SEGUIM ) != ""
				_sQuery += " and SA1.A1_WTIPNEG = '"+(cTmpAlias)->ZI_SEGUIM+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_TPNEGOC ) != ""
				_sQuery += " and SA1.A1_CANAL = '"+(cTmpAlias)->ZI_TPNEGOC+"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_POTENCI ) != ""
				//_sQuery += " and = '"+(cTmpAlias)->ZI_POTENCI+"'"
				_sQuery += " and SA1.A1_KNVPOTE IN "+FormatIN(alltrim((cTmpAlias)->ZI_POTENCI),";")+" "
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_GRPECO ) != ""
				_sQuery += " and SA1.A1_CODECO = '"+(cTmpAlias)->ZI_GRPECO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_CANAL ) != ""
				//20221222 - _sQuery += " and SA1.A1_CODCAN = '"+(cTmpAlias)->ZI_CANAL +"'"
				_sQuery += " and SA1.A1_CODCAN IN '"+FormatIN(alltrim(ACAO->ZI_CANAL),";")+" "
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_WCLASVI ) != ""
				_sQuery += " and SA1.A1_WCLASVI = '"+(cTmpAlias)->ZI_WCLASVI +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_CLIESP ) != ""
				_sQuery += " and SA1.A1_COD IN "+FormatIN(alltrim((cTmpAlias)->ZI_CLIESP),";")+" "
			ENDIF

			//20160721 -- verificar se o cliente j· possue uma bonificaÁao paga neste periodo. N„o manda mais neste caso
			If Len(aBonPagas) > 0
				cBonPagas := ""
				For nx:=1 to len(aBonPagas)
					IF aBonPagas[nx][2] == (cTmpAlias)->ZI_CODIGO  //se for o mesmo cÛdigo, desconsidera 
						cBonPagas += aBonPagas[nx][1] + IIF(nx == Len(aBonPagas),"",";")
					Endif
				Next

				_sQuery += " AND SA1.A1_COD NOT IN "+formatIN(cBonPagas,";")+" "
			Endif



			//filtro nos produtos bonificados
			IF ALLTRIM( (cTmpAlias)->ZI_CODPRO ) != ""
				_sQuery += " AND SB1_2.B1_COD = '"+(cTmpAlias)->ZI_CODPRO +"'"
			ENDIF
			IF ALLTRIM( (cTmpAlias)->ZI_SGRPBON ) != ""
				_sQuery += " AND SB1_2.B1_SUBGPO = '"+(cTmpAlias)->ZI_SGRPBON+"'"
			ENDIF	
			IF ALLTRIM( (cTmpAlias)->ZI_GRPBON ) != ""
				_sQuery += " AND SB1_2.B1_GRUPO = '"+(cTmpAlias)->ZI_GRPBON+"'"
			ENDIF		
			IF ALLTRIM( (cTmpAlias)->ZI_PBONESP ) != ""
				_sQuery += " AND SB1_2.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZI_PBONESP),";")+" "
			ENDIF



			_sQuery += " and SB1_2.B1_MSBLQL <> '1'
			_sQuery += " and SZI.R_E_C_N_O_ = "+CVALTOCHAR((cTmpAlias)->R_E_C_N_O_) 
			_sQuery += " order by A1_COD"

		Endif

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"_TMP",.F.,.T.)
		DBSELECTAREA("_TMP")

		Incproc("Bonificacao por grupo QTDE... " + (cTmpAlias)->ZI_GRUPO)

		WHILE !_TMP->(EOF()) 



			//se o produto vendido especifico estiver selecionado, tenho que repetir a linha para cada um
			If !Empty(_TMP->ZI_PVENESP) .and. (Empty(_TMP->ZI_GRUPO) .or. Empty(_TMP->ZI_SUBGRP) ) // apenas se tiver produto especifico
				aProdVen := StrTokArr2( (cTmpAlias)->ZI_PVENESP, ";" )
			Else
				aProdVen := {(cTmpAlias)->ZI_PVENESP}
			Endif

			For nx:=1 to Len(aProdVen)


				If Empty(aProdVen[nx]) .and. !Empty(_TMP->ZI_GRUPO)
					sLin := StrZero(VAL(_TMP->ZI_GRUPO),4)           //Codigo do grupo
				Else
					sLin := space(4)           //Codigo do grupo
				Endif

				sLin += StrZero( _TMP->ZI_QTVEN * 100 , 14)       //Qtd de venda para cada bonificacao		

				sLin += StrZero(_TMP->ZI_QTBON * 100 , 14)       //Qtd bonificacao para cada venda		


				if _TMP->ZI_QTDMIX > 0 
					if aScan( aTIGRP, { |x| x[1]+x[4] == "M"+StrZero(VAL(_TMP->ZI_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"M" , StrZero(_TMP->ZI_QTDMIX * 100,14) , StrZero(0* 100,14),StrZero(VAL(_TMP->ZI_CODIGO),8) })
					Endif
				Endif

				if _TMP->ZI_QTDLAN > 0 
					if aScan( aTIGRP, { |x| x[1]+x[4] == "L"+StrZero(VAL(_TMP->ZI_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"L" , StrZero(_TMP->ZI_QTDLAN * 100,14) , StrZero(0* 100,14),StrZero(VAL(_TMP->ZI_CODIGO),8) })
					Endif
				Endif

				if _TMP->ZI_QTDFLEX > 0 
					if aScan( aTIGRP, { |x| x[1]+x[4] == "O"+StrZero(VAL(_TMP->ZI_CODIGO),8)}) == 0
						AADD(aTIGRP ,{"O" , StrZero(_TMP->ZI_QTDFLEX * 100,14) , StrZero(0* 100,14),StrZero(VAL(_TMP->ZI_CODIGO),8) })
					Endif
				Endif


				sLin += LEFT(ProdToPalm(_TMP->IT_BONIF), 08) //LEFT(ProdToPalm(_TMP->ZI_CODPRO), 08)    //Codigo do Item para bonificacao	

				If Empty(aProdVen[nx]) .and. !Empty(_TMP->ZI_SUBGRP)
					sLin += StrZero(Val(ALLTRIM(_TMP->ZI_SUBGRP)),2) //Codigo do Subgrupo	
				Else
					sLin += space(2)
				Endif

				sLin += (cTmpAlias)->ZI_OBRIGA	
				sLin += StrZero(_TMP->ZI_MULTIPL * 100,4) //MULTIPLO

				If _lCLiente
					sLin += StrZero(VAL(_TMP->A1_COD),8)  //CODIO CLIENTE
				Else
					sLin += space(8)
				Endif

				sLin += _TMP->ZI_DTINI //Data Inicial	
				sLin += _TMP->ZI_DTFIM //Data Final

				//definido que este campo n„o deve ser informado se a regra for por grupo
				If !Empty(aProdVen[nx])
					sLin += LEFT(ProdToPalm(aProdVen[nx]), 08) // campo novo , produto vendido 
				Else
					sLin += Space(8)
				Endif

				sLin += StrZero(VAL(_TMP->ZI_CODIGO),8)
				sLin += StrZero(_TMP->ZI_VLMIN * 100,14) //Valor Minimo

				//20160804 - incluido novo campo para considerar sÛ pedido atual para bonificaÁ„o
				sLin += IIF(Empty(_TMP->ZI_PEDATU),"N",_TMP->ZI_PEDATU) //Pedido atual

				sLin += CRLF                                           //Quebra de linha e retorno do carro	
				fwrite(nHdl,sLin,Len(sLin))
			Next
			_TMP->(DBSKIP())
		END
		DBSELECTAREA("_TMP")
		DBCLOSEAREA("_TMP")
		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

	//20160926
	sLin := ''
	If Len(aTIGRP) > 0
		For ni := 1 to len(aTIGRP)
			sLin := ''
			sLin += aTIGRP[ni][1]
			sLin += aTIGRP[ni][2]
			sLin += aTIGRP[ni][3]
			sLin += aTIGRP[ni][4]
			sLin += CRLF  
			fwrite(nHdlIT,sLin,Len(sLin))
		Next		
	Endif
	fclose(nHdlIT)

	//fclof se(nHdl2)

Return

//Nova Exportacao bonificacao por grupo e valor
Static Function exNvbonval()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'VOGRP.TXT',0)
	Local nHdlIT     := _fCreate(_sLocDef+'TIGRP.TXT',0)

	Local aTIGRP     := {}

	/*
	_sQuery := ""
	_sQuery := "SELECT SZP.ZP_GRUPO, "
	_sQuery += "       SZP.ZP_VALOR, "
	_sQuery += "       SZP.ZP_QTDBONI, "
	_sQuery += "       SZP.ZP_CODPRO, "
	_sQuery += "       SZP.ZP_SUBGRP, "
	_sQuery += "       SZP.ZP_DTINI , "
	_sQuery += "       SZP.ZP_DTFIN "
	_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
	_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
	_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
	_sQuery += "   AND SZP.ZP_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZP.ZP_DTFIN >= '"+DTOS(DDATABASE)+"' "
	_sQuery += "ORDER BY SZP.ZP_GRUPO "

	*/
				_sQuery := " "
				_sQuery += "	SELECT "
				_sQuery += "	SZP.ZP_GRUPO,"
				_sQuery += "	SZP.ZP_VALOR,"
				_sQuery += "	SZP.ZP_QTDBONI,"
				_sQuery += "	SZP.ZP_CODPRO,"
				_sQuery += "	SZP.ZP_SUBGRP,"
				_sQuery += "	SZP.ZP_DTINI ,"
				_sQuery += "	SZP.ZP_DTFIN,"
				_sQuery += "	SZP.ZP_SEGUIM,"
				_sQuery += "	SZP.ZP_TPNEGOC,"
				_sQuery += "	SZP.ZP_GRPVEN,"
				_sQuery += "	SZP.ZP_POTENCI,"
				_sQuery += "	SZP.ZP_GRPECO,"
				_sQuery += "	SZP.ZP_CANAL,"
				_sQuery += "	SZP.ZP_CODCLI,"
				_sQuery += "	SZP.ZP_LJCLI,"
				_sQuery += "	SZP.ZP_PROVEN,"
				_sQuery += "	SZP.ZP_QTDBONI,"
				_sQuery += "	SZP.ZP_GRPBON,"
				_sQuery += "	SZP.ZP_PVENESP,"
				_sQuery += "	SZP.ZP_PBONESP, "
				_sQuery += "	SZP.ZP_SGRPBON,ZP_OBRIGA, SZP.ZP_WCLASVI, ZP_CLIESP, "
				_sQuery += "	SZP.R_E_C_N_O_ , SZP.ZP_MULTIPL, SZP.ZP_CODIGO "
				_sQuery += "	FROM "+RetSqlName("SZP")+" SZP "
				_sQuery += "	WHERE SZP.ZP_FILIAL  = '" +xFilial("SZP")+ "'"
				_sQuery += "	AND SZP.D_E_L_E_T_ = ''"
				_sQuery += "	AND SZP.ZP_DTINI <= '"+DTOS(DDATABASE)+"' "
				_sQuery += "	AND SZP.ZP_DTFIN >= '"+DTOS(DDATABASE)+"' "
				_sQuery += "	ORDER BY SZP.ZP_GRUPO "
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

				Do While !(cTmpAlias)->(EOF())

					incproc("Salvando Bonificacao por grupo VALOR... " +(cTmpAlias)->ZP_GRUPO )

					_lCliente:= .T.
					If Empty((cTmpAlias)->ZP_GRPVEN) .and. Empty((cTmpAlias)->ZP_CODCLI) .and. Empty((cTmpAlias)->ZP_SEGUIM) .and.  ;
							Empty((cTmpAlias)->ZP_TPNEGOC) .and. Empty((cTmpAlias)->ZP_POTENCI) .and. Empty((cTmpAlias)->ZP_GRPECO) .and. ;
							Empty( (cTmpAlias)->ZP_CANAL) .and.  Empty((cTmpAlias)->ZP_WCLASVI) .and. Empty((cTmpAlias)->ZP_CLIESP)

						_lCliente:= .F.
						_sQuery := ""
						_sQuery += "	SELECT  ZP_CODIGO , "
						_sQuery += "	SZP.ZP_GRUPO,"
						_sQuery += "	SZP.ZP_SUBGRP,"
						_sQuery += "	SZP.ZP_VALOR,"
						_sQuery += "	SZP.ZP_QTDBONI,"
						_sQuery += "	SZP.ZP_CODPRO,"
						_sQuery += "	SZP.ZP_GRPBON,"
						_sQuery += "	SZP.ZP_SGRPBON,"
						_sQuery += "	SZP.ZP_DTINI ,"
						_sQuery += "	SZP.ZP_DTFIN,"
						_sQuery += "	SZP.ZP_SEGUIM,"
						_sQuery += "	SZP.ZP_TPNEGOC,"
						_sQuery += "	SZP.ZP_GRPVEN,"
						_sQuery += "	SZP.ZP_POTENCI,"
						_sQuery += "	SZP.ZP_GRPECO,"
						_sQuery += "	SZP.ZP_CANAL,"
						_sQuery += "	SZP.ZP_CODCLI,"
						_sQuery += "	SZP.ZP_LJCLI,"
						_sQuery += "	SZP.ZP_PROVEN,"
						_sQuery += "	SZP.ZP_QTDBONI,"
						_sQuery += "	SZP.ZP_PVENESP,"
						_sQuery += "	SZP.ZP_PBONESP, ZP_CLIESP ,"
						_sQuery += "	SZP.ZP_OBRIGA, ZP_MULTIPL,  "
						_sQuery += " 	SZP.ZP_PEDATU,  "
						_sQuery += " 	SZP.ZP_VLRMIX,SZP.ZP_VLRLAN,SZP.ZP_VLRFLEX,  "
						_sQuery += "	SZP.R_E_C_N_O_, B1_COD, B1_DESC "
						_sQuery += "	FROM "+ RETSQLNAME("SZP") + " SZP, " +RETSQLNAME("SB1")+ " SB1 "
						_sQuery += "	WHERE SZP.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' "
						_sQuery += "	AND SB1.B1_MSBLQL != '1'"

						IF ALLTRIM( (cTmpAlias)->ZP_SGRPBON ) != ""
							_sQuery += " AND SB1.B1_SUBGPO = '"+(cTmpAlias)->ZP_SGRPBON+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_CODPRO ) != ""
							_sQuery += " AND SB1.B1_COD = '"+(cTmpAlias)->ZP_CODPRO +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_GRPBON ) != ""
							_sQuery += " AND SB1.B1_GRUPO = '"+(cTmpAlias)->ZP_GRPBON+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_PBONESP ) != ""
							_sQuery += " AND SB1.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_PBONESP),";")+" "
						ENDIF


						_sQuery += "	AND SZP.R_E_C_N_O_ =  '"+CVALTOCHAR( (cTmpAlias)->R_E_C_N_O_  )+"' "
						_sQuery += "	ORDER BY ZP_CODIGO


					Else

						_sQuery := ""
						_sQuery += "	SELECT ZP_CODIGO, "
						_sQuery += "	SZP.ZP_GRUPO,"
						_sQuery += "	SZP.ZP_SUBGRP ,"
						_sQuery += "	SZP.ZP_VALOR,"
						_sQuery += "	SZP.ZP_QTDBONI,"
						_sQuery += "	SZP.ZP_CODPRO,"
						_sQuery += "	SZP.ZP_GRPBON,"
						_sQuery += "	SZP.ZP_SGRPBON,"
						_sQuery += "	SZP.ZP_DTINI ,"
						_sQuery += "	SZP.ZP_DTFIN,"
						_sQuery += "	SZP.ZP_SEGUIM,"
						_sQuery += "	SZP.ZP_TPNEGOC,"
						_sQuery += "	SZP.ZP_GRPVEN,"
						_sQuery += "	SZP.ZP_POTENCI,"
						_sQuery += "	SZP.ZP_GRPECO,"
						_sQuery += "	SZP.ZP_CANAL,"
						_sQuery += "	SZP.ZP_CODCLI,"
						_sQuery += "	SZP.ZP_LJCLI,"
						_sQuery += "	SZP.ZP_PROVEN,"
						_sQuery += "	SZP.ZP_QTDBONI,"
						_sQuery += "	SZP.ZP_PVENESP,"
						_sQuery += "	SZP.ZP_PBONESP, ZP_CLIESP ,"
						_sQuery += "	SZP.ZP_OBRIGA, ZP_MULTIPL, "
						_sQuery += " 	SZP.ZP_PEDATU, "
						_sQuery += " 	SZP.ZP_VLRMIX,SZP.ZP_VLRLAN,SZP.ZP_VLRFLEX,  "
						_sQuery += "	SZP.R_E_C_N_O_, B1_COD, B1_DESC, A1_COD, A1_LOJA, A1_NOME "
						_sQuery += "	FROM "+ RETSQLNAME("SZP") + " SZP, " +RETSQLNAME("SA1")+" SA1, " +RETSQLNAME("SB1")+ " SB1 "
						_sQuery += "	WHERE SZP.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = ''	"
						_sQuery += "	AND SB1.B1_MSBLQL != '1'"
						_sQuery += "	AND SA1.A1_MSBLQL != '1'"

						IF ALLTRIM( (cTmpAlias)->ZP_GRPVEN ) != ""
							_sQuery += " and SA1.A1_GRPVEN = '"+(cTmpAlias)->ZP_GRPVEN +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_CODCLI ) != ""
							_sQuery += " and SA1.A1_COD = '"+(cTmpAlias)->ZP_CODCLI+"'"
							_sQuery += " and SA1.A1_LOJA = '"+(cTmpAlias)->ZP_LJCLI+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_SEGUIM ) != ""
							_sQuery += " AND SA1.A1_WTIPNEG = '"+(cTmpAlias)->ZP_SEGUIM+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_TPNEGOC ) != ""
							_sQuery += " and SA1.A1_CANAL = '"+(cTmpAlias)->ZP_TPNEGOC+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_POTENCI ) != ""
							//_sQuery += " and SA1.A1_KNVPOTE = '"+(cTmpAlias)->ZP_POTENCI+"'"
							_sQuery += " and SA1.A1_KNVPOTE IN "+formatIN(alltrim((cTmpAlias)->ZP_POTENCI),";")+" "
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_GRPECO ) != ""
							_sQuery += " and SA1.A1_CODECO = '"+(cTmpAlias)->ZP_GRPECO +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_CANAL ) != ""
							_sQuery += " and SA1.A1_CODCAN = '"+(cTmpAlias)->ZP_CANAL +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_WCLASVI ) != ""
							_sQuery += " and SA1.A1_WCLASVI = '"+(cTmpAlias)->ZP_WCLASVI +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_CLIESP ) != ""
							_sQuery += " and SA1.A1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_CLIESP),";")+" "
						ENDIF

						//20160721 -- verificar se o cliente j· possue uma bonificaÁao paga neste periodo. N„o manda mais neste caso
						If Len(aBonPagas) > 0
							cBonPagas := ""
							For nx:=1 to len(aBonPagas)
								IF aBonPagas[nx][2] == (cTmpAlias)->ZP_CODIGO  //se for o mesmo cÛdigo, desconsidera
									cBonPagas += aBonPagas[nx][1] + IIF(nx == Len(aBonPagas),"",";")

								Endif
							Next

							_sQuery += " and SA1.A1_COD  NOT IN "+formatIN(cBonPagas,";")+" "
						Endif

						IF ALLTRIM( (cTmpAlias)->ZP_SGRPBON ) != ""
							_sQuery += " AND SB1.B1_SUBGPO = '"+(cTmpAlias)->ZP_SGRPBON+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_CODPRO ) != ""
							_sQuery += " AND SB1.B1_COD = '"+(cTmpAlias)->ZP_CODPRO +"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_GRPBON ) != ""
							_sQuery += " AND SB1.B1_GRUPO = '"+(cTmpAlias)->ZP_GRPBON+"'"
						ENDIF
						IF ALLTRIM( (cTmpAlias)->ZP_PBONESP ) != ""
							_sQuery += " AND SB1.B1_COD IN "+formatIN(alltrim((cTmpAlias)->ZP_PBONESP),";")+" "
						ENDIF



						_sQuery += "	AND SZP.R_E_C_N_O_ =  "+CVALTOCHAR( (cTmpAlias)->R_E_C_N_O_  )
						_sQuery += "	ORDER BY A1_COD


					Endif
					DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),"ARQ",.F.,.T.)
					DBSELECTAREA("ARQ")
					Do While ! ARQ->(EOF())



						//se o produto vendido especifico estiver selecionado, tenho que repetir a linha para cada um
						If !Empty((cTmpAlias)->ZP_PVENESP) .and. (Empty(ARQ->ZP_GRUPO) .or. Empty(ARQ->ZP_SUBGRP) ) // apenas se tiver produto especifico
							aProdVen := StrTokArr2( (cTmpAlias)->ZP_PVENESP, ";" )
						Else

							aProdVen := {(cTmpAlias)->ZP_PROVEN}

						Endif

						For nx:=1 to Len(aProdVen)
							If Empty(aProdVen[nx]) .and. !Empty(ARQ->ZP_GRUPO)
								sLin := StrZero(VAL(ARQ->ZP_GRUPO),4)             //Codigo do grupo VENDA
							Else
								sLin := space(4)           //Codigo do grupo
							Endif
							sLin += StrZero(ARQ->ZP_VALOR * 100,014)           //Valor de venda
							sLin += StrZero(ARQ->ZP_QTDBONI * 100,14)         //Quantidade bonificada
							//TODO criar arquivo XXXTIGRP.TXT

							if ARQ->ZP_VLRMIX > 0
								if aScan( aTIGRP, { |x| x[1]+x[4] == "M"+StrZero(VAL(ARQ->ZP_CODIGO),8)}) == 0
									AADD(aTIGRP ,{"M" , StrZero(0* 100,14) , StrZero(ARQ->ZP_VLRMIX * 100,014),StrZero(VAL(ARQ->ZP_CODIGO),8) })
								Endif
							Endif

							if ARQ->ZP_VLRLAN > 0
								if aScan( aTIGRP, { |x| x[1]+x[4] == "L"+StrZero(VAL(ARQ->ZP_CODIGO),8)}) == 0
									AADD(aTIGRP ,{"L" , StrZero(0* 100,14) , StrZero(ARQ->ZP_VLRLAN * 100,014),StrZero(VAL(ARQ->ZP_CODIGO),8)	})
								Endif
							Endif

							if ARQ->ZP_VLRFLEX > 0
								if aScan( aTIGRP, { |x| x[1]+x[4] == "O"+StrZero(VAL(ARQ->ZP_CODIGO),8)}) == 0
									AADD(aTIGRP ,{"O" , StrZero(0* 100,14) , StrZero(ARQ->ZP_VLRFLEX * 100,014),StrZero(VAL(ARQ->ZP_CODIGO),8)	})
								Endif
							Endif

							sLin += LEFT(ProdToPalm(ARQ->B1_COD),08)         //Codigo do item para bonificacao

							If Empty(aProdVen[nx]) .and. !Empty(ARQ->ZP_SUBGRP)
								sLin += StrZero(VAL(ALLTRIM(ARQ->ZP_SUBGRP )),2)  //Subgrupo do produto
							Else
								sLin += space(2)           //Codigo do grupo
							Endif

							sLin += (cTmpAlias)->ZP_OBRIGA  						  //OBRIGATORIA
							sLin += StrZero(ARQ->ZP_MULTIPL * 100,4)				  //MULTIPLO

							If _lCliente
								sLin += StrZero(VAL(ARQ->A1_COD),8)  //CODIO CLIENTE									  //CÛdigo do Cliente
							Else
								sLin += space(8)
							Endif

							sLin += (cTmpAlias)->ZP_DTINI							  //Data Inicial
							sLin += (cTmpAlias)->ZP_DTFIN					  //Data Final

							If !Empty(aProdVen[nx])
								sLin += LEFT(ProdToPalm(aProdVen[nx]), 08)
							Else
								sLin += space(8)          //Codigo do grupo
							Endif

							sLin +=  StrZero(VAL(ARQ->ZP_CODIGO),8)							  //Codigo

							//20160804 - incluido novo campo para considerar sÛ pedido atual para bonificaÁ„o
							sLin += IIF(Empty(ARQ->ZP_PEDATU),"N",ARQ->ZP_PEDATU) //Pedido atual

							sLin += CRLF                                           	  //Quebra de linha e retorno do carro


							fwrite(nHdl,sLin,Len(sLin))
						Next
						ARQ->(DBSKIP())

					End Do

					DBSELECTAREA("ARQ")
					DBCLOSEAREA("ARQ")

					(cTmpAlias)->(DbSkip())

				END DO

				(cTmpAlias)->(DbCloseArea())
				RestArea(_aArea)

				fclose(nHdl)
				//fclose(nHdl2)
				//20160926
				sLin := ''
				If Len(aTIGRP) > 0
					For ni := 1 to len(aTIGRP)
						sLin := ''
						sLin += aTIGRP[ni][1]
						sLin += aTIGRP[ni][2]
						sLin += aTIGRP[ni][3]
						sLin += aTIGRP[ni][4]
						sLin += CRLF
						fwrite(nHdlIT,sLin,Len(sLin))
					Next
				Endif
				fclose(nHdlIT)

				Return

//Exportacao bonificacao promocao Mix Gold
Static Function expbonmix()

	Local sLin       := ""
	Local sLin2      := ""
	Local _cCodProm  := "######"
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'GOLD.TXT',0)
	Local nHdl2      := _fCreate(_sLocDef+'GOLDP.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT ZZ8.ZZ8_KCODPR, "
	_sQuery += "       ZZ8.ZZ8_KDTINI, "
	_sQuery += "       ZZ8.ZZ8_KDTFIM, "
	_sQuery += "       ZZ8.ZZ8_KQTDEL, "
	_sQuery += "       ZZ8.ZZ8_KQTDEM, "
	_sQuery += "       ZZ8.ZZ8_KQTDEB, "
	_sQuery += "       ZZ8.ZZ8_KPRIOP, "
	_sQuery += "       ZZ8.ZZ8_KCODGR, "
	_sQuery += "       ZZ8.ZZ8_KCDSUB, "
	_sQuery += "       ZZ8.ZZ8_KCDPRD, "
	_sQuery += "       ZZ8.ZZ8_KQTBON "
	_sQuery += "  FROM "+RetSqlName("ZZ8")+" ZZ8 "
	_sQuery += " WHERE ZZ8.ZZ8_FILIAL  = '"+xFilial("ZZ8")+"' "
	_sQuery += "   AND ZZ8.D_E_L_E_T_ = '' "
	_sQuery += "ORDER BY ZZ8.ZZ8_KCODPR "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	TcSetField(cTmpAlias,"ZZ8_KDTINI","D")
	TcSetField(cTmpAlias,"ZZ8_KDTFIM","D")
	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando Bonificacao MIX GOLD... " +(cTmpAlias)->ZZ8_KCODPR)

		//TESTA SE A DATA DA GERACAO ESTA NA VIGENCIA DA PROMOCAO
		If (cTmpAlias)->ZZ8_KDTINI <= DDATABASE .AND. DDATABASE <= (cTmpAlias)->ZZ8_KDTFIM

			//GRAVA O ARQUIVO DE CABECALHO
			If _cCodProm != (cTmpAlias)->ZZ8_KCODPR

				_cCodProm := (cTmpAlias)->ZZ8_KCODPR

				sLin := ""
				sLin := StrZero(VAL(_cCodProm),03)                        //Codigo da promocao
				sLin += StrZero((cTmpAlias)->ZZ8_KQTDEL,03)               //Quantidade de produtos lancamento
				sLin += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)               //Quantidade de produtos mixGold
				sLin += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)               //Quantidade maxima de produtos para bonificar
				sLin += StrZero(VAL((cTmpAlias)->ZZ8_KPRIOP),03)          //Prioridade da promocao
				sLin += CRLF                                              //Quebra de linha e retorno do carro

				fwrite(nHdl,sLin,Len(sLin))
			EndIf

			//GRAVA O ARQUIVO DE ITENS DA PROMOCAO
			If _cCodProm == (cTmpAlias)->ZZ8_KCODPR
				sLin2 := ""
				sLin2 := StrZero(VAL(_cCodProm),03)                       //Codigo da promocao
				sLin2 += StrZero(VAL((cTmpAlias)->ZZ8_KCODGR),04)         //Codigo do grupo
				sLin2 += StrZero(VAL((cTmpAlias)->ZZ8_KCDSUB),02)         //Codigo do subgrupo
				sLin2 += LEFT((cTmpAlias)->ZZ8_KCDPRD,08)                 //Codigo do produto a bonificar
				sLin2 += StrZero((cTmpAlias)->ZZ8_KQTDEB,03)              //Quantidade para bonificar
				sLin2 += CRLF                                             //Quebra de linha e retorno do carro

				fwrite(nHdl2,sLin2,Len(sLin2))
			EndIf

		EndIf

		(cTmpAlias)->(DbSkip())

	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)
	fclose(nHdl2)
Return

//novo arquivo do layout 
static function expbopagas(_cVend)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'VDGRP.TXT',0)

	Local _dPerIni   := FirstDate(DDATABASE)
	Local _dPerFin   := LastDate(DDATABASE)
	Local _aBon      := {}


	/*
	Select D2_GRUPO, B1_SUBGPO, D2_COD, D2_CLIENTE, SUM(D2_QUANT), SUM(D2_TOTAL)
	from SD2010 SD2,SB1010 SB1
	where SD2.D_E_L_E_T_ = ' '
	and SB1.D_E_L_E_T_ = ' '
	and D2_EMISSAO BETWEEN '20160201' and '20160229' 
	and B1_COD = D2_COD
	and B1_FILIAL = '  '
	and D2_CF = '5910'
	group by D2_GRUPO, B1_SUBGPO, D2_COD, D2_CLIENTE
	order by D2_GRUPO, B1_SUBGPO, D2_COD, D2_CLIENTE
	*/

	_sQuery := ""
	_sQuery := "SELECT SD2.D2_GRUPO, "
	_sQuery += "       SB1.B1_SUBGPO, "
	_sQuery += "       SD2.D2_COD, "
	_sQuery += "       SD2.D2_CLIENTE, "
	_sQuery += "       SD2.D2_CODBONI, "
	_sQuery += "       SB1.B1_KTPPALM, "
	_sQuery += "       Round(SUM(D2_QUANT),2) as QUANT, "
	_sQuery += "       Round(SUM(D2_TOTAL),2) as TOTAL "
	_sQuery += "  FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SB1")+" SB1 , "
	_sQuery += " "+ RetSqlName("SA1")+" SA1 , "+RetSqlName("SF2")+" SF2 ,"
	_sQuery += " "+ RetSqlName("SZR")+" SZR "
	_sQuery += " WHERE SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	_sQuery += "   	AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   	AND SZR.ZR_FILIAL  = '"+xFilial("SZR")+"' "
	_sQuery += "   	AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   	AND SD2.D_E_L_E_T_ = '' "
	_sQuery += "   	AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   	AND SF2.D_E_L_E_T_ = '' "
	_sQuery += "   	AND SZR.D_E_L_E_T_ = '' "
	_sQuery += "	AND SD2.D2_EMISSAO BETWEEN '"+DTOS(_dPerIni)+"' AND '"+DTOS(_dPerFin)+"'  "
	_sQuery += "	AND SD2.D2_CF = '5910' "
	_sQuery += "	AND B1_COD = D2_COD "
	_sQuery += "	AND A1_COD = D2_CLIENTE "
	_sQuery += "	AND A1_VEND = '"+_cVend+"' "
	_sQuery += "	AND SF2.F2_FILIAL = SD2.D2_FILIAL"
	_sQuery += "	AND SF2.F2_DOC = SD2.D2_DOC"
	_sQuery += "	AND SF2.F2_CLIENTE = SD2.D2_CLIENTE"
	_sQuery += "	AND SF2.F2_LOJA = SD2.D2_LOJA "
	_sQuery += "	AND SZR.ZR_CODIGO = SF2.F2_CTRBONI "
	_sQuery += "	AND SZR.ZR_IMPORTA = 'S' " //importados pelo smartphone , aÁıes promocioanis
	_sQuery += "	AND SD2.D2_CODBONI <> ' ' " //apenas notas com cÛdigo da bonificaÁ„o por aÁ„o promocional
	_sQuery += "    AND NOT EXISTS (SELECT D1_NFORI FROM "+RetSqlName("SD1")+" SD1 "
	_sQuery += "   		WHERE SD1.D_E_L_E_T_ = ''  "
	_sQuery += "   		AND SD1.D1_NFORI = SF2.F2_DOC "
	_sQuery += "   		AND SD1.D1_SERIORI = SD2.D2_SERIE "
	_sQuery += "   		AND SD1.D1_ITEMORI = SD2.D2_ITEM "
	_sQuery += "   		AND SD1.D1_FORNECE = SD2.D2_CLIENTE "
	_sQuery += "   		AND SD1.D1_LOJA = SD2.D2_LOJA) "
	_sQuery += "GROUP BY D2_GRUPO, B1_SUBGPO, D2_COD, D2_CLIENTE,D2_CODBONI ,B1_KTPPALM "
	_sQuery += "ORDER BY D2_GRUPO, B1_SUBGPO, D2_COD, D2_CLIENTE,D2_CODBONI ,B1_KTPPALM "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)


	Do While !(cTmpAlias)->(EOF())

		//incproc("Salvando BonificaÁıes Pagas ... " )

		aadd(_aBon, {(cTmpAlias)->D2_CLIENTE,StrZero(VAL((cTmpAlias)->D2_CODBONI),08)})


	/*sLin := ""
	sLin += StrZero(VAL((cTmpAlias)->D2_GRUPO),04)         //Codigo do grupo
	sLin += StrZero(VAL((cTmpAlias)->B1_SUBGPO),02)        //Codigo do subgrupo
	sLin += LEFT(ProdToPalm((cTmpAlias)->D2_COD),08)       //CÛdigo do Produto
	sLin += StrZero(VAL((cTmpAlias)->D2_CLIENTE),8) 	   //CÛdigo do Cliente
	sLin += StrZero((cTmpAlias)->QUANT * 100,14)         //Qtde Vendida 
	sLin += StrZero((cTmpAlias)->TOTAL * 100,14)		   //Valor Vendido
	sLin += StrZero(VAL((cTmpAlias)->D2_CODBONI),08)         //Codigo do grupo
	sLin += ALLTRIM((cTmpAlias)->B1_KTPPALM)         //L=Lancamento M=Mix Gold  O=Outros
	sLin += CRLF                                           //quebra linha

	fwrite(nHdl,sLin,Len(sLin))*/
	(cTmpAlias)->(DbSkip())
	End do 

	(cTmpAlias)->(DbCloseArea())
	

	//busca os vendidos
	_sQuery := "SELECT GRUPO, SUBGRUPO, B1_KTPPALM, COD, CLIENTE , SUM(QUANT) AS QUANT, SUM(TOTAL) AS TOTAL "+CRLF  
	_sQuery += " FROM (SELECT D2.D2_GRUPO AS GRUPO, "+CRLF  
	_sQuery += "        B1.B1_SUBGPO AS SUBGRUPO, "+CRLF  
	_sQuery += "        B1.B1_KTPPALM AS B1_KTPPALM, "+CRLF
	_sQuery += "        D2.D2_COD AS COD, "+CRLF  
	_sQuery += "        D2.D2_CLIENTE AS CLIENTE, "+CRLF  
	_sQuery += "        Round(SUM(D2_QUANT),2) as QUANT, "+CRLF  
	_sQuery += "        Round(SUM(D2_TOTAL),2) as TOTAL "+CRLF  
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "+CRLF  
	_sQuery += "        "+RetSqlName("SF4")+" F4, "+CRLF  
	_sQuery += "        "+RetSqlName("SF2")+" F2, "+CRLF  
	_sQuery += "        "+RetSqlName("SB1")+" B1 "+CRLF  
	_sQuery += "  WHERE D2_FILIAL      = '00' "+CRLF  
	_sQuery += "    AND D2.D2_GRUPO    BETWEEN '0001' AND '0007' "+CRLF  
	_sQuery += "    AND D2_EMISSAO     BETWEEN '"+DTOS(_dPerIni)+"' AND '"+DTOS(_dPerFin)+"' "+CRLF   
	_sQuery += "    AND D2.D2_LOCAL    = '01' "+CRLF  
	_sQuery += "    AND D2.D2_TIPO     = 'N' "+CRLF  
	_sQuery += "    AND F2_FILIAL      = '"+xFilial("SF2")+"' "+CRLF  
	_sQuery += "    AND D2_DOC         = F2_DOC "+CRLF  
	_sQuery += "    AND D2_SERIE       = F2_SERIE "+CRLF  
	_sQuery += "    AND D2_CLIENTE     = F2_CLIENTE "+CRLF  
	_sQuery += "    AND D2_LOJA        = F2_LOJA "+CRLF  
	_sQuery += "    AND F4_FILIAL      = '"+xFilial("SF4")+"' "+CRLF  
	_sQuery += "    AND F4_CODIGO = D2.D2_TES  "+CRLF
	_sQuery += "    AND F4.F4_CALCLIT  = 'S'  "+CRLF  
	_sQuery += "    AND B1.B1_FILIAL = '"+xFilial("SB1")+"' "+CRLF  
	_sQuery += "    AND B1.B1_COD = D2.D2_COD "+CRLF  
	_sQuery += "    AND F2.F2_VEND1 = '"+_cVend+"' "+CRLF  
	_sQuery += "    AND D2.D_E_L_E_T_  = '' "+CRLF  
	_sQuery += "    AND F2.D_E_L_E_T_  = '' "+CRLF  
	_sQuery += "    AND F4.D_E_L_E_T_  = '' "+CRLF  
	_sQuery += "    AND B1.D_E_L_E_T_  = '' "+CRLF  
	_sQuery += "  GROUP BY D2_GRUPO, B1_SUBGPO, B1_KTPPALM, D2_COD, D2_CLIENTE "+CRLF  
	_sQuery += " UNION ALL  "+CRLF  
	_sQuery += " SELECT  D1.D1_GRUPO  AS GRUPO , "+CRLF  
	_sQuery += "        B1.B1_SUBGPO  AS SUBGRUPO, "+CRLF  
	_sQuery += "        B1.B1_KTPPALM  AS B1_KTPPALM, "+CRLF
	_sQuery += "        D1.D1_COD AS COD, "+CRLF  
	_sQuery += "        D1.D1_FORNECE  AS CLIENTE, "+CRLF  
	_sQuery += "        Round(SUM(D1.D1_QUANT)*(-1),2) as QUANT, "+CRLF  
	_sQuery += "        Round(SUM(D1.D1_TOTAL)*(-1),2) as TOTAL "+CRLF  
	_sQuery += " 		  FROM SD1010 D1, "+CRLF    
	_sQuery += " 			   SB1010 B1, "+CRLF  
	_sQuery += " 			   SA1010 A1 "+CRLF  
	_sQuery += " 			WHERE D1.D1_FILIAL  = '"+xFilial("SD1")+"' "+CRLF  
	_sQuery += " 		   AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "+CRLF   
	_sQuery += " 		   AND D1.D_E_L_E_T_ = '' "+CRLF  
	_sQuery += " 		   AND B1.D_E_L_E_T_ = '' "+CRLF  
	_sQuery += " 		   AND A1.D_E_L_E_T_ = '' "+CRLF  
	_sQuery += " 		   AND D1.D1_TIPO    = 'D' "+CRLF  
	_sQuery += " 		   AND D1.D1_CF      IN ('1411','1202') "+CRLF  
	_sQuery += " 		   AND D1.D1_COD     = B1.B1_COD "+CRLF  
	_sQuery += " 		   AND D1.D1_LOCAL   = '01' "+CRLF  
	_sQuery += " 		   AND A1.A1_FILIAL = '"+xFilial("SA1")+"' "+CRLF  
	_sQuery += " 		   AND A1.A1_VEND = '"+_cVend+"' "+CRLF  
	_sQuery += " 		   AND D1.D1_FORNECE = A1.A1_COD "+CRLF  
	_sQuery += " 		   AND B1.B1_GRUPO    BETWEEN '0001' AND '0007' "+CRLF  
	_sQuery += " 		   AND D1.D1_DATORI  BETWEEN '"+DTOS(_dPerIni)+"' AND '"+DTOS(_dPerFin)+"' "+CRLF   
	_sQuery += "  GROUP BY D1.D1_GRUPO , B1.B1_SUBGPO, B1_KTPPALM,D1.D1_COD , D1.D1_FORNECE) AS VENDIDAS "+CRLF  
	_sQuery += " GROUP BY GRUPO, SUBGRUPO, B1_KTPPALM, COD, CLIENTE "+CRLF  
	_sQuery += " ORDER BY GRUPO, SUBGRUPO, B1_KTPPALM, COD, CLIENTE " 

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando BonificaÁıes Pagas / Vendidos ... " )	

		

		sLin := ""
		sLin += StrZero(VAL((cTmpAlias)->GRUPO),04)         //Codigo do grupo
		sLin += StrZero(VAL((cTmpAlias)->SUBGRUPO),02)      //Codigo do subgrupo
		sLin += LEFT(ProdToPalm((cTmpAlias)->COD),08)       //CÛdigo do Produto
		sLin += StrZero(VAL((cTmpAlias)->CLIENTE),8) 	    //CÛdigo do Cliente
		sLin += StrZero((cTmpAlias)->QUANT * 100,14)        //Qtde Vendida 
		sLin += StrZero((cTmpAlias)->TOTAL * 100,14)		//Valor Vendido
		sLin += Space(08)                                   //Codigo do grupo //parte dos vendidos fica em branco
		sLin += ALLTRIM((cTmpAlias)->B1_KTPPALM)            //L=Lancamento M=Mix Gold  O=Outros
		sLin += CRLF                                        //quebra linha

		fwrite(nHdl,sLin,Len(sLin))
		(cTmpAlias)->(DbSkip())
	End do 

	(cTmpAlias)->(DbCloseArea())


	RestArea(_aArea)
	fclose(nHdl)
return _aBon


//Exportacao itens merchandising
Static Function expmercha(_cVendedor, lCheckBx21)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MERC.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SB1.B1_COD, "
	_sQuery += "       SB1.B1_DESC "
	_sQuery += "  FROM "+RetSqlName("SB1")+" SB1 "
	_sQuery += " WHERE SB1.B1_FILIAL  = '"+xfilial("SB1")+"' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	//If !(lCheckBx21)
	// Exporta produtos inativos = "N"
	//	_sQuery += "   AND   B1.B1_ATIVO   <> 'N' "
	//EndIf
	_sQuery += "   AND SB1.B1_MSBLQL <> '1' "
	_sQuery += "   AND SB1.B1_TIPO    = 'ME' "
	_sQuery += "ORDER BY SB1.B1_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando itens de merchandising... " +(cTmpAlias)->b1_cod )

		//sLin := LEFT((cTmpAlias)->B1_COD,6)//20131212 - estava 15     //Codigo do item
		//sLin := LEFT(ProdToPalm((cTmpAlias)->B1_COD),6)//20131212 - estava 15     //Codigo do item
		sLin := LEFT(ProdToPalm((cTmpAlias)->B1_COD),8)//20131212 - estava 15     //Codigo do item
		sLin += LEFT((cTmpAlias)->B1_DESC,40) //Descricao do item
		sLin += CRLF                         //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao itens merchandising por cliente
Static Function expmerchc(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MCLI.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZO.ZO_CLIENTE, "
	_sQuery += "       SZO.ZO_PRODUTO, "
	_sQuery += "       SZO.ZO_QUANT, "
	_sQuery += "       SZO.ZO_DATA "
	_sQuery += "  FROM "+RetSqlName("SZO")+" SZO,"
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZO.ZO_FILIAL  = '"+xFilial("SZO")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "   AND SA1.A1_COD     = SZO.ZO_CLIENTE "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SA1.A1_MSBLQL  <> '1' "
	_sQuery += "   AND SA1.A1_CODCANC IN ('','01') "
	_sQuery += "   AND SA1.A1_POSFREG <> 'N' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZO.D_E_L_E_T_ = '' "
	_sQuery += "ORDER BY SZO.ZO_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Salvando itens merchandising X cliente... " +(cTmpAlias)->ZO_CLIENTE )

		sLin := StrZero(VAL((cTmpAlias)->ZO_CLIENTE),8) //Codigo do cliente
		sLin += Strzero((cTmpAlias)->ZO_QUANT,4)        //Quantidade de itens no cliente
		sLin += LEFT((cTmpAlias)->ZO_PRODUTO, 15)       //Codigo do item de merchandising
		sLin += (cTmpAlias)->ZO_DATA                    //Data da inclusao do item
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao marcas das conservadoras
Static Function expmarcac(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MARCA.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT ST7.T7_FABRICA, "
	_sQuery += "       ST7.T7_NOME "
	_sQuery += "  FROM "+RetSqlName("ST7")+" ST7 "
	_sQuery += " WHERE ST7.T7_FILIAL  = '" + xFilial("ST7")+"' "
	_sQuery += "   AND ST7.T7_FABRICA >= '000100' "
	_sQuery += "   AND ST7.D_E_L_E_T_ = '' "
	_sQuery += "ORDER BY ST7.T7_FABRICA"
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		Incproc("Salvando marcas das conservadoras... " +LEFT((cTmpAlias)->t7_nome,10) )

		sLin := LEFT((cTmpAlias)->T7_FABRICA,6) //Codigo da marca
		sLin += LEFT((cTmpAlias)->T7_NOME,40)   //Descricao da marca
		sLin += CRLF                           //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao modelo da conservadoras
Static Function expmodelc(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'MODC.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += "WHERE SX5.X5_FILIAL  = '"+xFilial("SX5")+"' "
	_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "  AND SX5.X5_TABELA  = 'ZC' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Modelo das conservadoras..." +(cTmpAlias)->x5_chave )

		sLin := LEFT((cTmpAlias)->X5_CHAVE,6)   //Codigo do modelo
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //Descricao do modelo
		sLin += CRLF                           //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao situacao das conservadoras
Static Function expsituac(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'SITCO.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += "  FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += " WHERE SX5.X5_FILIAL  = '"+xfilial("SX5")+"' "
	_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "   AND SX5.X5_TABELA  = 'Z3' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Situacao das conservadoras..." +(cTmpAlias)->x5_chave )

		sLin := LEFT((cTmpAlias)->X5_CHAVE,2)   //Codigo da situacao
		sLin += LEFT((cTmpAlias)->X5_DESCRI,30) //Descricao da situacao
		sLin += CRLF                           //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao metas de venda x realizado
Static Function expmetxre(_cVendedor, cEdit11)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'METAP.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZM.ZM_VEND, "
	_sQuery += "       SZM.ZM_ANOMES, "
	_sQuery += "       SZM.ZM_COD, "
	_sQuery += "       SZM.ZM_ESTCXS, "
	_sQuery += "       SZM.ZM_ATICXS "
	_sQuery += "  FROM "+RetSqlName("SZM")+" SZM,"
	_sQuery += "       "+RetSqlName("SB1")+" SB1 "
	_sQuery += " WHERE SZM.ZM_FILIAL  = '"+xFilial("SZM")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	_sQuery += "   AND SZM.ZM_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SB1.B1_COD     = SZM.ZM_COD "
	_sQuery += "   AND SZM.ZM_ANOMES  = '"+STRTRAN(cEdit11,"/","")+"' "
	_sQuery += "   AND SZM.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY SZM.ZM_VEND "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Meta de Vendas X Realizado..." +(cTmpAlias)->zm_anomes )

		sLin := (cTmpAlias)->ZM_ANOMES              //Ano e Mes
		sLin += LEFT((cTmpAlias)->ZM_COD, 6)        //Codigo do produto
		sLin += STRZERO((cTmpAlias)->ZM_ESTCXS, 13) //Meta
		sLin += STRZERO((cTmpAlias)->ZM_ATICXS, 13) //Atingido
		sLin += CRLF                               //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao frequencia de visita
Static Function expfreque(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'FREVI.TXT',0)

	//Codigo da frequencia + Descricao da frequencia
	sLin := "001"+"SEMANAL"+SPACE(33)
	sLin += CRLF

	fWrite(nHdl,sLin,Len(sLin))

	//Codigo da frequencia + Descricao da frequencia
	sLin := "002"+"BISEMANAL"+SPACE(31)
	sLin += CRLF

	fWrite(nHdl,sLin,Len(sLin))

	//Codigo da frequencia + Descricao da frequencia
	sLin := "003"+"QUINZENAL 0"+SPACE(29)
	sLin += CRLF

	fWrite(nHdl,sLin,Len(sLin))

	//Codigo da frequencia + Descricao da frequencia
	sLin := "004"+"QUINZENAL 1"+SPACE(29)
	sLin += CRLF

	fWrite(nHdl,sLin,Len(sLin))

	fclose(nHdl)

Return

//Exportacao prazo de entrega
Static Function expprazoe(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'PRZEN.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += "  FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += " WHERE SX5.X5_FILIAL  = '" + xfilial("SX5") + "' "
	_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "   AND SX5.X5_TABELA  = 'Z9' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Prazos de entrega..." +(cTmpAlias)->x5_chave )

		sLin := StrZero(Val((cTmpAlias)->X5_CHAVE),3) //Codigo do prazo de entrega
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40)       //Descricao do prazo de entrega
		sLin += CRLF                                 //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Exportacao contrato de bonificacao do cliente
Static Function expconbon(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CONBF.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZR.ZR_CLIENTE, "
	_sQuery += "       SZR.ZR_LOJA, "
	_sQuery += "       SZR.ZR_TOTAL AS TOTAL, "
	_sQuery += "       SZR.ZR_SALDO AS SALDO, "
	_sQuery += "       SUM(SZS.ZS_VALOR) AS VLRPAGO "
	_sQuery += "FROM "+RetSqlName("SZR")+" SZR, "
	_sQuery += "     "+RetSqlName("SZS")+" SZS, "
	_sQuery += "     "+RetSqlName("SA1")+" SA1 "
	_sQuery += "WHERE SZR.ZR_FILIAL   = '" + xFilial("SZR") + "' "
	_sQuery += "  AND SZS.ZS_FILIAL   = '" + xFilial("SZS") + "' "
	_sQuery += "  AND SA1.A1_FILIAL   = '" + xFilial("SA1") + "' "
	_sQuery += "  AND SZR.D_E_L_E_T_  = '' "
	_sQuery += "  AND SZS.D_E_L_E_T_  = '' "
	_sQuery += "  AND SA1.D_E_L_E_T_  = '' "
	_sQuery += "  AND SZR.ZR_CLIENTE  = SZS.ZS_CLIENTE "
	_sQuery += "  AND SZR.ZR_LOJA     = SZS.ZS_LOJA "
	_sQuery += "  AND SZR.ZR_CLIENTE  = SA1.A1_COD "
	_sQuery += "  AND SZR.ZR_LOJA     = SA1.A1_LOJA "
	_sQuery += "  AND SA1.A1_VEND     = '"+_cVendedor+"' "
	_sQuery += "  AND SZR.ZR_SALDO > 0 "
	//20140403 - Verifica data da bonificacao
	_sQuery += "   AND SZR.ZR_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZR.ZR_DTFIN >= '"+DTOS(DDATABASE)+"' "
	_sQuery += " GROUP BY SZR.ZR_CLIENTE, "
	_sQuery += "			 SZR.ZR_LOJA, "
	_sQuery += "          SZR.ZR_TOTAL, "
	_sQuery += "          SZR.ZR_SALDO "
	_sQuery += " ORDER BY SZR.ZR_CLIENTE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Contrato bonificacao cliente... " +(cTmpAlias)->zr_cliente )

		sLin := STRZERO(VAL((cTmpAlias)->ZR_CLIENTE),8) //Codigo do cliente
		sLin += STRZERO((cTmpAlias)->TOTAL , 9)         //Total bonificado
		sLin += STRZERO((cTmpAlias)->VLRPAGO , 9)       //Valor pago
		sLin += CRLF                                   //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Exportacao canal de distribuicao do cliente
Static Function expcanalc(_cVendedor)

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'CANAL.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += " WHERE SX5.X5_TABELA  = 'ZE'"
	_sQuery += "   AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Canal do cliente... " + x5_chave )

		sLin := LEFT((cTmpAlias)->X5_CHAVE,4)   //Codigo do canal
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //Descricao do canal
		sLin += CRLF                           //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Lacres de conservadoras
Static Function explacre(_cVendedor)

	Local nHdl       := _fCreate(_sLocDef+'LACRE.TXT',0)

	fclose(nHdl)

Return

//Operacoes
Static Function expoper(_cVendedor)

	Local nHdl       := _fCreate(_sLocDef+'OPER.TXT',0)

	fclose(nHdl)

Return

//Motivo de Atendimento Fora do Roteiro
Static Function expmotate(_cVendedor)

	Local _aArea     := GetArea()
	Local sLin       := ""
	Local nHdl       := _fCreate(_sLocDef+'MROT.TXT',0)
	Local _sQuery
	Local cAliasTmp

	_aAreaQry := GetArea()
	cAliasTmp := GetNextAlias()
	_sQuery := " SELECT ZZ5.ZZ5_CODMOT, "
	_sQuery += "        ZZ5.ZZ5_DESMOT "
	_sQuery += "   FROM "+RetSqlName("ZZ5")+" ZZ5 "
	_sQuery += "  WHERE ZZ5.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZZ5.ZZ5_FILIAL = '"+xFilial("ZZ5")+"'"
	_sQuery += " ORDER BY ZZ5.ZZ5_CODMOT "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
	Do While !(cAliasTmp)->(Eof())

		sLin := ""
		sLin := (cAliasTmp)->zz5_codmot    //CODIGO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO
		sLin += (cAliasTmp)->zz5_desmot    //DESCRICAO DO MOTIVO DE ATENDIMENTO FORA DO ROTEIRO
		sLin += CRLF                      //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cAliasTmp)->(DbSkip())
	End Do
	(cAliasTmp)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//Eportacao da Contagem de Produtos do Cliente
Static Function expctest(_cVendedor,dDataI,dDataF)

	Local _aArea     := GetArea()
	Local sLin       := ""
	Local nHdl       := _fCreate(_sLocDef+'ESTQ.TXT',0)
	Local _sQuery
	Local cAliasTmp

	//EXPORTA SOMENTE OS ITENS QUE TIVERAM CONTAGEM E NAO TIVERAM VENDA
	_aAreaQry := GetArea()
	cAliasTmp := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT ZZ6.ZZ6_DTEMIS, "
	_sQuery += "        ZZ6.ZZ6_CODCLI, "
	_sQuery += "        ZZ6.ZZ6_CODPRD, "
	_sQuery += "        ZZ6.ZZ6_QTDEST "
	_sQuery += "   FROM "+RetSqlName("ZZ6")+" ZZ6 "
	_sQuery += "  WHERE ZZ6.D_E_L_E_T_ = '' "
	_sQuery += "    AND ZZ6.ZZ6_FILIAL = '"+xFilial("ZZ6")+"' "
	_sQuery += "    AND ZZ6.ZZ6_CODVEN = '"+_cVendedor+"' "
	_sQuery += "    AND ZZ6.ZZ6_DTEMIS BETWEEN '"+DTOS(dDataBase-1)+"' AND '"+DTOS(dDataBase)+"'"
	_sQuery += "    AND NOT EXISTS ( SELECT SD2.D2_COD "
	_sQuery += " 							  FROM "+RetSqlName("SD2")+" SD2, "
	_sQuery += "                            "+RetSqlName("SF2")+" SF2 "
	_sQuery += " 							 WHERE SD2.D_E_L_E_T_ = '' "
	_sQuery += " 							   AND SF2.D_E_L_E_T_ = '' "
	_sQuery += " 							   AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
	_sQuery += " 							   AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
	_sQuery += " 							   AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	_sQuery += " 							   AND SD2.D2_LOJA    = SF2.F2_LOJA "
	_sQuery += " 							   AND SD2.D2_DOC     = SF2.F2_DOC "
	_sQuery += " 							   AND SD2.D2_SERIE   = SF2.F2_SERIE "
	_sQuery += " 							   AND SD2.D2_TIPO    = 'N' "
	_sQuery += " 							   AND SD2.D2_LOCAL   = '01' "
	_sQuery += " 							   AND SF2.F2_CLIENTE = ZZ6.ZZ6_CODCLI "
	_sQuery += " 							   AND SF2.F2_LOJA    = ZZ6.ZZ6_LOJCLI "
	_sQuery += " 							   AND SD2.D2_COD     = ZZ6.ZZ6_CODPRD "
	_sQuery += " 							   AND SD2.D2_EMISSAO = ZZ6.ZZ6_DTEMIS "
	_sQuery += " 							   AND SF2.F2_VEND1   = ZZ6.ZZ6_CODVEN "
	_sQuery += " 							GROUP BY SF2.F2_CLIENTE, "
	_sQuery += " 							         SD2.D2_COD ) "
	_sQuery += "   ORDER BY ZZ6.ZZ6_CODCLI, "
	_sQuery += "            ZZ6.ZZ6_CODPRD "
	_sQuery := ChangeQuery(_sQuery)
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
	Do While !(cAliasTmp)->(Eof())

		sLin := ""
		sLin := (cAliasTmp)->ZZ6_DTEMIS              //DATA DE EMISSAO DA CONTAGEM
		sLin += ALLTRIM((cAliasTmp)->ZZ6_CODCLI)     //CODIGO DO CLIENTE DA CONTAGEM
		sLin += (cAliasTmp)->ZZ6_CODPRD              //CODIGO DO PRODUTO
		sLin += STRZERO((cAliasTmp)->ZZ6_QTDEST, 8)  //QUANTIDADE INFORMADA NA CONTAGEM
		sLin += CRLF                                //QUEBRA DE LINHA E RETORNO DO CARRO

		fwrite(nHdl,sLin,Len(sLin))

		(cAliasTmp)->(DbSkip())
	End Do
	(cAliasTmp)->(DbCloseArea())
	RestArea(_aAreaQry)

	fclose(nHdl)

	RestArea(_aArea)
Return

//Notas fiscais de devolucao
Static Function expnfdev(_aHistCli,dEdit13,dEdit14)

	Local _aArea      := GetArea()
	Local _nX         := 0
	Local nQtdLitr    := 0
	Local cVendAtu    := "######"
	Local _sQuery
	Local cAliasTmp
	Local cAliasTmp2
	Local sLin
	Local nHd1
	Local nHd2


	For _nX := 1 To Len(_aHistCli)

		If _aHistCli[_nX,1] != cVendAtu
			nHd1     := _fCreate(_sLocDef+'NFSD.TXT',0)
			nHd2     := _fCreate(_sLocDef+'ITED.TXT',0)
			cVendAtu := _aHistCli[_nX,1]
		EndIf

		If _aHistCli[_nX,1] == cVendAtu

			sLin  := ""
			sLin2 := ""

			//EXPORTA A INFORMACAO DO CABECALHO DAS NOTAS
			_aAreaQry := GetArea()
			cAliasTmp := GetNextAlias()
			_sQuery := ""
			_sQuery := " SELECT SF1.F1_DOC, "
			_sQuery += "        SF1.F1_SERIE, "
			_sQuery += "        SF1.F1_FORNECE, "
			_sQuery += "        SF1.F1_LOJA, "
			_sQuery += "        SF1.F1_EMISSAO, "
			_sQuery += "        SF1.F1_VALBRUT, "  //TOTAL DA NOTA
			_sQuery += "        SF1.F1_DESCONT, " //TOTAL DE DESCONTOS DA NOTA
			_sQuery += "        SF1.F1_VALMERC "  //TOTAL DO VALOR DOS PRODUTOS
			_sQuery += "   FROM "+RetSQLName("SF1")+" SF1 "
			_sQuery += "  WHERE SF1.D_E_L_E_T_ = '' "
			_sQuery += "    AND SF1.F1_FILIAL  = '"+xFilial("SF1")+"' "
			_sQuery += "    AND SF1.F1_FORNECE = '"+_aHistCli[_nX,2]+"' "
			_sQuery += "    AND SF1.F1_LOJA    = '01' "
			_sQuery += "    AND SF1.F1_DTDIGIT BETWEEN '"+DTOS(dEdit13)+"' AND '"+DTOS(dEdit14)+"' "
			_sQuery += "    AND SF1.F1_TIPO    = 'D' " //TIPO DE NOTA DEVOLUCAO
			_sQuery += " ORDER BY SF1.F1_DOC "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
			Do While !(cAliasTmp)->(Eof())

				nQtdLitr := 0

				IncProc("Exportando historico de NF de Devolucao...")

				//EXPORTA A INFORMACAO DOS ITENS DAS NOTAS
				_aAreaQry2 := GetArea()
				cAliasTmp2 := GetNextAlias()
				_sQuery    := ""
				_sQuery := " SELECT SD1.D1_COD, "
				_sQuery += "        SD1.D1_GRUPO, "
				_sQuery += "        SD1.D1_QUANT, "
				_sQuery += "        SD1.D1_VUNIT, "
				_sQuery += "        SD1.D1_DESC, "
				_sQuery += "        SD1.D1_QTSEGUM "
				_sQuery += "   FROM "+RetSQLName("SD1")+" SD1 "
				_sQuery += "  WHERE SD1.D_E_L_E_T_ = '' "
				_sQuery += "    AND SD1.D1_FILIAL  = '"+xFilial("SD1")+"' "
				_sQuery += "    AND SD1.D1_DOC     = '"+(cAliasTmp)->F1_DOC+"' "
				_sQuery += "    AND SD1.D1_SERIE   = '"+(cAliasTmp)->F1_SERIE+"' "
				_sQuery += "    AND SD1.D1_FORNECE = '"+(cAliasTmp)->F1_FORNECE+"' "
				_sQuery += "    AND SD1.D1_LOJA    = '"+(cAliasTmp)->F1_LOJA+"' "
				DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.F.)
				Do While !(cAliasTmp2)->(Eof())

					sLin2 := ""
					sLin2 += RIGHT((cAliasTmp)->F1_DOC,6)    	          //NUMERO DA NOTA FISCAL
					//sLin2 += STRZERO(VAL((cAliasTmp2)->D1_COD),6) 	    //CODIGO DO PRODUTO
					sLin2 += STRZERO(VAL((cAliasTmp2)->D1_COD),8) 	    //CODIGO DO PRODUTO
					sLin2 += STRZERO(((cAliasTmp2)->D1_QUANT)*100,13)   //QUANTIDADE
					sLin2 += STRZERO(((cAliasTmp2)->D1_VUNIT)*100,7)    //PRECO DE VENDA
					sLin2 += STRZERO(((cAliasTmp2)->D1_DESC)*100,4)     //PERCENTUAL DE DESCONTO
					sLin2 += STRZERO(VAL((cAliasTmp)->F1_FORNECE),8)    //CODIGO DO CLIENTE
					sLin2 += (cAliasTmp)->F1_EMISSAO           		    //DATA DE EMISSAO
					sLin2 += CRLF 									  			 //Quebra de linha e retorno do carro

					fwrite(nHd2,sLin2,Len(sLin2))

					//nQtdLitr := nQtdLitr + (cAliasTmp2)->D1_QTSEGUM
					//Troca_Segunda_Unidade
					dbselectarea("SB1")
					dbsetorder(1)
					If dbseek(xFilial("SB1") + (cAliasTmp2)->D1_COD)					
						nQtdLitr := nQtdLitr + ROUND((cAliasTmp2)->D1_QTSEGUM * SB1->B1_DCONV,3)
					ELSE
						nQtdLitr := nQtdLitr + (cAliasTmp2)->D1_QTSEGUM
					EndIf
					
					(cAliasTmp2)->(DbSkip())
				End Do
				(cAliasTmp2)->(DbCloseArea())
				RestArea(_aArea)

				sLin := STRZERO(VAL((cAliasTmp)->F1_FORNECE),8)   //CODIGO DO CLIENTE
				sLin += RIGHT((cAliasTmp)->F1_DOC,6)     	      //NUMERO DA NOTA FISCAL
				sLin += "000000"                                  //PEDIDO DO PDA
				sLin += (cAliasTmp)->F1_EMISSAO                   //DATA DE EMISSAO
				sLin += "000000000000000"                         //NUMERO DA ORDEM DE COMPRA DO CLIENTE
				sLin += "1"                                       //TIPO DA OPERACAO (1=VENDA,2=BONIFICACAO)
				sLin += STRZERO(((cAliasTmp)->F1_VALBRUT)*100,13) //TOTAL DA NOTA
				sLin += STRZERO(((cAliasTmp)->F1_DESCONT)*100,9)  //TOTAL DE DESCONTOS
				sLin += "000000000"                               //TOTAL DE INDENIZACOES
				sLin += STRZERO(((cAliasTmp)->F1_VALMERC)*100,13) //TOTAL DOS PRODUTOS
				sLin += "000000000"                               //TOTAL SUBSTITUICAO TRIBUTARIA
				sLin += SPACE(100)                                //OBSERVACOES COM MOTIVO DA DEVOLUCAO
				sLin += STRZERO((nQtdLitr)*100,9)                 //LITRAGEM
				sLin += CRLF                                      //Quebra de linha e retorno do carro

				fwrite(nHd1,sLin,Len(sLin))

				(cAliasTmp)->(DbSkip())
			End Do
			(cAliasTmp)->(DbCloseArea())
			RestArea(_aAreaQry)

		EndIf

	Next _nX

	fclose(nHd2)
	fclose(nHd1)

	RestArea(_aArea)

	fclose(nHd2)
	fclose(nHd1)

Return

//Historico de vendas
Static Function exphistv(_aHistCli,dEdit13,dEdit14)

	Local _aArea      := GetArea()
	Local _nX         := 0
	Local nQtdLitr    := 0
	Local cVendAtu    := "######"
	Local _sQuery
	Local cAliasTmp
	Local cAliasTmp2
	Local sLin
	Local nHd1
	Local nHd2


	For _nX := 1 To Len(_aHistCli)

		If _aHistCli[_nX,1] != cVendAtu
			nHd1     := _fCreate('\EXPORTA\'+AllTrim(_aHistCli[_nX,1])+'\'+AllTrim(_aHistCli[_nX,1])+'NFS.TXT',0)
			nHd2     := _fCreate('\EXPORTA\'+AllTrim(_aHistCli[_nX,1])+'\'+AllTrim(_aHistCli[_nX,1])+'ITE.TXT',0)
			cVendAtu := _aHistCli[_nX,1]
			//msgalert(AllTrim(_aHistCli[_nX,1]) + "nHdl1"+ alltrim(str(nHd1)))
		EndIf

		If _aHistCli[_nX,1] == cVendAtu

			sLin  := ""
			sLin2 := ""

			//EXPORTA A INFORMACAO DO CABECALHO DAS NOTAS
			_aAreaQry := GetArea()
			cAliasTmp := GetNextAlias()
			//_sQuery := ""
			//_sQuery := " SELECT SF2.F2_DOC, "
			//_sQuery += "        SF2.F2_SERIE, "
			//_sQuery += "        SF2.F2_CLIENTE, "
			//_sQuery += "        SF2.F2_LOJA, "
			//_sQuery += "        SF2.F2_EMISSAO, "
			//_sQuery += "        SF2.F2_VALFAT, "  //TOTAL DA NOTA
			//_sQuery += "        SF2.F2_DESCONT, " //TOTAL DE DESCONTOS DA NOTA
			//_sQuery += "        SF2.F2_DESCCAB, " //TOTAL DE DESCONTOS DE INDENIZACAO                           
			//_sQuery += "        SF2.F2_VALMERC, "  //TOTAL DO VALOR DOS PRODUTOS
			////20140918
			//_sQuery += "        SA1.A1_PESSOA "  //FISICA OU JURIDICA
			//_sQuery += "   FROM "+RetSQLName("SF2")+" SF2, "+RetSQLName("SA1")+" SA1 "
			//_sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "   
			//_sQuery += "  AND SA1.D_E_L_E_T_ = '' "//20140918
			//_sQuery += "    AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
			//_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "//20140918
			//_sQuery += "    AND SF2.F2_CLIENTE = '"+_aHistCli[_nX,2]+"' "
			//_sQuery += "    AND SF2.F2_LOJA    = '01' "
			//_sQuery += "    AND SA1.A1_COD     = SF2.F2_CLIENTE "
			//_sQuery += "    AND SA1.A1_LOJA    = SF2.F2_LOJA " 
			//_sQuery += "    AND SF2.F2_EMISSAO BETWEEN '"+DTOS(dEdit13)+"' AND '"+DTOS(dEdit14)+"' "
			//_sQuery += "    AND SF2.F2_TIPO    = 'N' " //TIPO DE NOTA NORMAL
			//_sQuery += "    AND NOT EXISTS (SELECT D1_NFORI FROM "+RetSqlName("SD1")+" SD1 "
			//_sQuery += "   	where SD1.D_E_L_E_T_ = ''  "
			//_sQuery += "   	and SD1.D1_NFORI = SF2.F2_DOC "
			//_sQuery += "   	and SD1.D1_SERIORI = SF2.F2_SERIE "
			//_sQuery += "   	and SD1.D1_FORNECE = SF2.F2_CLIENTE "
			//_sQuery += "   	and SD1.D1_LOJA = SF2.F2_LOJA  ) "
			//_sQUery += " ORDER BY SF2.F2_DOC "

			_sQuery := ""
            _sQuery += " SELECT SF2.F2_TIPO, "
            _sQuery += "        SF2.F2_DOC, "
            _sQuery += "        SF2.F2_SERIE, "
            _sQuery += "        SF2.F2_CLIENTE, "
            _sQuery += "        SF2.F2_LOJA, "
            _sQuery += "        SF2.F2_EMISSAO, "
            _sQuery += "        SF2.F2_VALFAT, "   // TOTAL DA NOTA
            _sQuery += "        SF2.F2_DESCONT, " // TOTAL DE DESCONTOS DA NOTA
            _sQuery += "        SF2.F2_DESCCAB, " // TOTAL DE DESCONTOS DE INDENIZA«√O
            _sQuery += "        SF2.F2_VALMERC, " // TOTAL DO VALOR DOS PRODUTOS
            _sQuery += "        SA1.A1_PESSOA "   // FÕSICA OU JURÕDICA
            _sQuery += "   FROM " + RetSQLName("SF2") + " SF2 "
            _sQuery += "        INNER JOIN " + RetSQLName("SA1") + " SA1 "
            _sQuery += "        ON SA1.D_E_L_E_T_ = '' "
            _sQuery += "       AND SA1.A1_FILIAL  = '" + xFilial("SA1") + "' "
            _sQuery += "       AND SA1.A1_COD     = SF2.F2_CLIENTE "
            _sQuery += "       AND SA1.A1_LOJA    = SF2.F2_LOJA "
            _sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "
            _sQuery += "    AND SF2.F2_FILIAL  = '" + xFilial("SF2") + "' "
            _sQuery += "    AND SF2.F2_CLIENTE = '" + _aHistCli[_nX, 2] + "' "
            _sQuery += "    AND SF2.F2_LOJA    = '01' "
            _sQuery += "    AND SF2.F2_EMISSAO BETWEEN '" + DTOS(dEdit13) + "' AND '" + DTOS(dEdit14) + "' "
            _sQuery += "    AND SF2.F2_TIPO = 'N' " // TIPO DE NOTA NORMAL
            _sQuery += "    AND NOT EXISTS ("
            _sQuery += "        SELECT 1 "
            _sQuery += "          FROM " + RetSQLName("SD1") + " SD1 "
            _sQuery += "         WHERE SD1.D_E_L_E_T_ = '' "
            _sQuery += "           AND SD1.D1_NFORI   = SF2.F2_DOC "
            _sQuery += "           AND SD1.D1_SERIORI = SF2.F2_SERIE "
            _sQuery += "           AND SD1.D1_FORNECE = SF2.F2_CLIENTE "
            _sQuery += "           AND SD1.D1_LOJA    = SF2.F2_LOJA "
            _sQuery += "           AND NOT EXISTS ("
            _sQuery += "               SELECT 1 "
            _sQuery += "                 FROM " + RetSQLName("SD2") + " SD2 "
            _sQuery += "                WHERE SD2.D_E_L_E_T_ = '' "
            _sQuery += "                  AND SD2.D2_DOC = SF2.F2_DOC "
            _sQuery += "                  AND SD2.D2_COD = SD1.D1_COD "
            _sQuery += "           ) "
            _sQuery += "         HAVING COUNT(*) = ("
            _sQuery += "             SELECT COUNT(*) "
            _sQuery += "               FROM " + RetSQLName("SD2") + " SD2 "
            _sQuery += "              WHERE SD2.D_E_L_E_T_ = '' "
            _sQuery += "                AND SD2.D2_DOC = SF2.F2_DOC "
            _sQuery += "         ) "
            _sQuery += "    ) "
            _sQuery += " ORDER BY SF2.F2_DOC "
			DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.F.)
			Do While !(cAliasTmp)->(Eof())

				nQtdLitr := 0

				IncProc("Exportando historico NF de Venda...")

				//EXPORTA A INFORMACAO DOS ITENS DAS NOTAS
				_aAreaQry2 := GetArea()
				cAliasTmp2 := GetNextAlias()
				_sQuery := ""
				_sQuery := " SELECT SD2.D2_COD, "
				_sQuery += "        SD2.D2_GRUPO, "
				_sQuery += "        SD2.D2_QUANT, "
				_sQuery += "        SD2.D2_PRCVEN, "
				_sQuery += "        SD2.D2_DESC, "
				_sQuery += "        SD2.D2_QTSEGUM "
				_sQuery += "   FROM "+RetSQLName("SD2")+" SD2 "
				_sQuery += "  WHERE SD2.D_E_L_E_T_ = '' "
				_sQuery += "    AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
				_sQuery += "    AND SD2.D2_DOC     = '"+(cAliasTmp)->F2_DOC+"' "
				_sQuery += "    AND SD2.D2_SERIE   = '"+(cAliasTmp)->F2_SERIE+"' "
				_sQuery += "    AND SD2.D2_CLIENTE = '"+(cAliasTmp)->F2_CLIENTE+"' "
				_sQuery += "    AND SD2.D2_LOJA    = '"+(cAliasTmp)->F2_LOJA+"' "
				DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.F.)
				Do While !(cAliasTmp2)->(Eof())

					sLin2 := ""
					sLin2 += RIGHT((cAliasTmp)->F2_DOC,6)    	          //NUMERO DA NOTA FISCAL
					//	20131212			sLin2 += STRZERO(VAL((cAliasTmp2)->D2_COD),6) 	    //CODIGO DO PRODUTO
					sLin2 += STRZERO(VAL(Left((cAliasTmp2)->D2_COD,8)),8) 	    //CODIGO DO PRODUTO
					sLin2 += (cAliasTmp2)->D2_GRUPO        	          //GRUPO DO PRODUTO
					sLin2 += STRZERO(((cAliasTmp2)->D2_QUANT)*100,5)    //QUANTIDADE
					sLin2 += STRZERO(((cAliasTmp2)->D2_PRCVEN)*100,7)   //PRECO DE VENDA
					sLin2 += STRZERO(((cAliasTmp2)->D2_DESC)*100,4)     //PERCENTUAL DE DESCONTO
					
					//sLin2 += STRZERO(((cAliasTmp2)->D2_QTSEGUM)*1000,9) //LITRAGEM
					//Troca_Segunda_Unidade
					dbselectarea("SB1")
					dbsetorder(1)
					If dbseek(xFilial("SB1") + (cAliasTmp2)->D2_COD)					
						sLin2 += STRZERO((ROUND((cAliasTmp2)->D2_QUANT*SB1->B1_DCONV,3))*1000,9) //LITRAGEM
					ELSE
						sLin2 += STRZERO(((cAliasTmp2)->D2_QTSEGUM)*1000,9) //LITRAGEM
					EndIf

					sLin2 += STRZERO(VAL((cAliasTmp)->F2_CLIENTE),8)    //CODIGO DO CLIENTE
					sLin2 += (cAliasTmp)->F2_EMISSAO                    //DATA DE EMISSAO
					sLin2 += CRLF 									          //Quebra de linha e retorno do carro

					fwrite(nHd2,sLin2,Len(sLin2))

					nQtdLitr := nQtdLitr + (cAliasTmp2)->D2_QTSEGUM

					(cAliasTmp2)->(DbSkip())
				End Do
				(cAliasTmp2)->(DbCloseArea())
				RestArea(_aArea)

				sLin := STRZERO(VAL((cAliasTmp)->F2_CLIENTE),8)   //CODIGO DO CLIENTE
				sLin += RIGHT((cAliasTmp)->F2_DOC,6)     	        //NUMERO DA NOTA FISCAL
				sLin += "000000"                                  //PEDIDO DO PDA
				sLin += (cAliasTmp)->F2_EMISSAO                   //DATA DE EMISSAO
				sLin += "000000000000000"                         //NUMERO DA ORDEM DE COMPRA DO CLIENTE
				sLin += "1"                                       //TIPO DA OPERACAO
				sLin += STRZERO(((cAliasTmp)->F2_VALFAT)*100,13)  //TOTAL DA NOTA
				sLin += STRZERO(((cAliasTmp)->F2_DESCONT)*100,9)  //TOTAL DE DESCONTOS
				sLin += STRZERO(((cAliasTmp)->F2_DESCCAB)*100,9)  //TOTAL DE INDENIZACOES
				sLin += STRZERO(((cAliasTmp)->F2_VALMERC)*100,13) //TOTAL DOS PRODUTOS
				sLin += "000000000"                               //TOTAL SUBSTITUICAO TRIBUTARIA
				sLin += STRZERO((nQtdLitr)*100,9)                 //LITRAGEM
				//sLin += Iif(ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->F2_CLIENTE+(cAliasTmp)->F2_LOJA,"A1_PESSOA"))=="F","S","N") //FATURADA PARA PESSOA FISICA (S=SIM,N=NAO)
				sLin += Iif((cAliasTmp)->A1_PESSOA =="F","S","N") //FATURADA PARA PESSOA FISICA (S=SIM,N=NAO)
				sLin += "00000"                                   //QUANTIDADE EM ESTOQUE NO DIA DA VENDA
				sLin += CRLF                                     //Quebra de linha e retorno do carro

				fwrite(nHd1,sLin,Len(sLin))

				(cAliasTmp)->(DbSkip())
			End Do
			(cAliasTmp)->(DbCloseArea())
			RestArea(_aAreaQry)

		EndIf

	Next _nX                               


	fclose(nHd2)
	fclose(nHd1)

	RestArea(_aArea)

	fclose(nHd2)
	fclose(nHd1)

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE ZIPA OS ARQUIVOS GERADOS     ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _Zipa(_cVendedor)

	Local aLista     := {}

	aLista := DIRECTORY("\EXPORTA\"+Alltrim(_cVendedor)+"\*.*")

	If len(aLista) > 0
		MsgRun("Aguarde... Compactando Arquivo(s)",,{||TrataArqs(_cVendedor)})
	Else
		Alert("Nao ha arquivos a compactar na pasta do vendedor "+ALLTRIM(_cVendedor)+" !")
	EndIf

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥COMPACTA OS ARQUIVOS E APAGA DA PASTA PARA NAO HAVER PROBLEMAS COM A PROXIMA ≥
//≥GERACAO DE ARQUIVOS (REPLICAR OU IMPORTAR DOBRADO...)                        ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function TrataArqs(_cVendedor)
Local lBaseTST  := Upper(Alltrim(FWGetTopInfo()[5]))  == "DBP12_TST"
Local _sComand  := ""

	//2013 Local path       := "C:\Arquivos de Programas\7-zip\7za.exe"   
	Local path       := "C:\Arquivos de Programas\7-zip\7z.exe"   
	Local _sDirLoc   := "\EXPORTA\"+Alltrim(_cVendedor)+"\"
	//Local cFileOrg   := "C:\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP" - 20180913 - alterado para o arquivo ser gerado com nome minusculo.
	Local cFileOrg   := "\\10.250.11.12\remessa"+"\"+Alltrim(_cVendedor)+"rem.zip"
	//Local cFileDest  := "X:\ERP\PROTHEUS11\PROTHEUS_DATA\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP" - 20180913 - alterado para o arquivo ser gerado com nome minusculo.
	Local cFileDest  := "\\10.250.11.12\remessa"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"rem.zip"
	Local cFileDest  := "\EXPORTA\"+Alltrim(_cVendedor)
	//Local _sFileUp   := "\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"REM.ZIP" - 20180913 - alterado para o arquivo ser gerado com nome minusculo.
	Local _sFileUp   := "\EXPORTA\"+Alltrim(_cVendedor)+"\"+Alltrim(_cVendedor)+"rem.zip"

	Local _sTestCmd  := path+SPACE(01)+"t"      +SPACE(01)+cFileOrg+SPACE(01)+" *.txt"
	Local cNewDir	 := "\\10.250.11.12\remessa\" //"\\SRV-05\remessa\" //20180815 AGORA PRECISAMOS COLOCAR O SERVIDOR VMS-diw-app-01
	//Local cNewFile	 := Alltrim(_cVendedor)+"REM.ZIP" - 20180913 - alterado para o arquivo ser gerado com nome minusculo.
	Local cNewFile	 := Alltrim(_cVendedor)+"rem.zip"

	// -- DWT Luciano Souza 20221222
	If !lBaseTST
	
		_sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"\\10.250.11.12\exporta\"+Alltrim(_cVendedor)+"\*.txt" 
	Else

		_sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"\\10.250.11.12\exporta2\"+Alltrim(_cVendedor)+"\*.txt" 
	EndIf

	if !File(path) //caso esteja no servidor      
		path := "C:\Program Files (x86)\7-Zip\7z.exe" 
		if File(path)

			// -- DWT Luciano Souza 20221222
			If !lBaseTST

				_sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"\\10.250.11.12\exporta\"+Alltrim(_cVendedor)+"\*.txt" 
			Else

				_sComand   := path+SPACE(01)+"a -tzip"+SPACE(01)+cFileOrg+SPACE(01)+"\\10.250.11.12\exporta2\"+Alltrim(_cVendedor)+"\*.txt" 
			EndIf
			_sTestCmd  := path+SPACE(01)+"t"      +SPACE(01)+cFileOrg+SPACE(01)+" *.txt"
		Endif
	Endif

	//VERIFICA SE O 7ZIP ESTA INSTALADO
	If (File(path))

		If File(cNewDir+cNewFile)
			// Comentar para n„o gerar base de oficial.
			Ferase(cNewDir+cNewFile)
		EndIf

		//msgalert("antes Compactar")
		//EXECUTA COMPACTACAO MINIMIZADO
		WaitRunSrv(_sComand,.T.,"C:/")
		

		//EXECUTA TESTE DO ARQUIVO COMPACTADO
		//msgalert("antes teste")
		//WaitRun(_sTestCmd,0)

		//AGUARDA A FINALIZACAO DA COPIA ANTES DE APAGAR
		InKey(5)


		//COPIA PARA A PASTA DE EXPORTACAO CASO EXISTA O ARQUIVO
		//msgalert("antes copiar")
	//	If File(cFileOrg)
			//__COPYFILE(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest))) 
			//CpyT2S( "C:\TEMP\MANUAL.DOC", "\BKP" )
			//CPYT2S(UPPER(ALLTRIM(cFileOrg)), UPPER(ALLTRIM(cFileDest)), .F.) - 20180913 - alterado para o arquivo ser gerado com nome minusculo.
			//Comentar para n„o gerar base de oficial.
		//	CPYT2S(ALLTRIM(cFileOrg), ALLTRIM(cFileDest), .F.)
	//	EndIf

		//AGUARDA A FINALIZACAO DA COPIA ANTES DE APAGAR
		InKey(20)


		//APAGA TODOS ARQUIVOS DA PASTA SE O COMPUTADOR TIVER O 7-ZIP INSTALADO
		AEVAL(DIRECTORY("\EXPORTA\"+Alltrim(_cVendedor)+"\*.TXT"), { |aFile| FERASE(_sDirLoc+aFile[1])})


	Else
		MsgInfo("O Arquivo "+cFileOrg+" nao foi gerado. Verifique se o programa 7Zip esta instalado corretamente!")
	EndIf

	//ENVIA PARA O FTP
	If (lCheckBx27)
		//U__UpLoad(_sFileUp, ALLTRIM(_cVendedor))
		
		/*20180913 - N„o envia mais para o FTP
		//Teste com nova classe de FTP
		oDwFtp := DW_FTP():New("FS")
		aCaminho := Separa(UPPER(_sFileUp),"\",.F.)
		_lEnvia := oDwFtp:Envia(UPPER(_sFileUp), "remessa",aCaminho[len(aCaminho)])
		*/

		//20180817 - Verifica se o arquivo existe e exclui antes de tentar copiar


		//20180815 - CÛpia do arquivo para o novo diretÛrio atravÈs do mapeamento \\SRV-05\remessa
		// Comentar para n„o gerar base de oficial.
		//WaitRun("XCOPY " + "X:\ERP\PROTHEUS12\PROTHEUS_DATA" + _sFileUp + " " + cNewDir + " /K /R /Y /Z ")

	EndIf

Return


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Relatorio para a imprimir os produtos gerados para cada vendedor       ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Rel_FPROD(cArqTrb2, _d1, _d2)

	cString  := cArqTrb2
	cDesc1   := "Este programa tem como objetivo, Imprimir o relatorio dos "
	cDesc2   := "produtos gerados para cada vendedor "
	cDesc3   := ""
	tamanho  := "M"
	aReturn  := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
	aLinha   := {}
	nLastKey := 0
	cPerg    := Padr("RELPRD",Len(SX1->X1_GRUPO))
	titulo   := "Produtos Gerados p/ Vendedor"
	wnrel    := "Rel_fprod"
	nomeprog := wnrel
	nTipo    := 0
	nLin     := 0
	nTamNf   := 32

	wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

	If nLastKey == 27
		Return
	EndIf

	fErase(__RelDir + wnrel + '.##r')

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Return
	EndIf

	RptStatus({|| RptFProd(_d1, _d2)})

Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Funcao de impressao                                                    ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RptFProd(_d1, _d2)

	SetRegua(LastRec())

	_cArq:= StrTran("\relato\Produtos\"+DTOS(DATE())+"_"+Time()+"_"+UPPER(ALLTRIM(Substr(cUsername,1,15)))+".csv", ":", "")

	_nHandle:= FCREATE(_cArq)
	If _nHandle == -1
		Alert("Erro ao criar arquivo - ferror " + Str(Ferror()))
	EndIf


	nTipo := IIF(aReturn[4]==1,15,18)
	li    := 0
	m_pag := 1
	_codVnd := "######"

	cabec1 := "CODIGO     DESCRICAO DO PRODUTO              QPALM    QEST     QPC  QVEN    QTNF"
	cabec2 := "Periodo p/nf de venda: " + DTOC(_d1) +" ate " + DTOC(_d2)

	FWrite(_nHandle, "VENDEDOR;CODIGO;DESCRICAO DO PRODUTO;QPALM;QEST;QPC;QVEN;QTNF" +Chr(13)+Chr(10))


	li := 60
	DbSelectArea(cArqTrb2)
	(cArqTrb2)->(DbGoTop())

	Do While !(cArqTrb2)->(Eof())

		If li >= 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)

		EndIf

		If _codVnd != (cArqTrb2)->cod_vend
			li++
			@ li, 000 psay "Produtos gerados para o vendedor: "+(cArqTrb2)->cod_vend picture "@!"
			_codVnd := (cArqTrb2)->cod_vend
			li++
		EndIf

		@ li, 000 psay (cArqTrb2)->trb_codpro             picture "@!"
		@ li, 012 PSAY LEFT((cArqTrb2)->trb_descri, 28)   picture "@!"
		@ li, 041 PSAY (cArqTrb2)->trb_qtdisp             picture "@E 999,999.99"
		@ li, 052 PSAY (cArqTrb2)->trb_qest               picture "@E 999,999"
		@ li, 060 PSAY (cArqTrb2)->trb_qpedc              picture "@E 999,999"
		@ li, 067 PSAY (cArqTrb2)->trb_qvend              picture "@E 99,999"
		@ li, 073 PSAY (cArqTrb2)->trb_qnota              picture "@E 9999,999"

		_cLin := (cArqTrb2)->cod_vend + ";"
		_cLin += (cArqTrb2)->trb_codpro  +";"
		_cLin += LEFT((cArqTrb2)->trb_descri, 28)   +";"
		_cLin += Transform((cArqTrb2)->trb_qtdisp,"@E 999,999.99") +";"
		_cLin += Transform((cArqTrb2)->trb_qest,"@E 999,999.99")   +";"
		_cLin += Transform((cArqTrb2)->trb_qpedc ,"@E 999,999.99") +";"
		_cLin += Transform((cArqTrb2)->trb_qvend,"@E 999,999.99")  +";"
		_cLin += Transform((cArqTrb2)->trb_qnota,"@E 999,999.99") 
		FWrite(_nHandle, _cLin +Chr(13)+Chr(10))
		li++

		(cArqTrb2)->(DbSkip())

	EndDo

	FClose(_nHandle)

	Set Device To Screen

	If aReturn[5]==1
		Set Printer TO
		dbcommitAll()
		ourspool(wnrel)
	EndIf

	MS_FLUSH()

Return


Static function EnviaProd(cArqTrb2)

	Local _cArq := StrTran("\relato\Produtos\Est_"+DTOS(DATE())+"_"+Time()+"_"+UPPER(ALLTRIM(Substr(cUsername,1,15)))+".csv", ":", "")

	li    := 0
	_nHandle:= FCREATE(_cArq)


	If _nHandle == -1
		Alert("Erro ao criar arquivo - ferror " + Str(Ferror()))
	EndIf

	FWrite(_nHandle, "VENDEDOR;CODIGO;DESCRICAO DO PRODUTO;QPALM;QEST;QPC;QVEN;QTNF" +Chr(13)+Chr(10))


	DbSelectArea(cArqTrb2)
	(cArqTrb2)->(DbGoTop())

	Do While !(cArqTrb2)->(Eof())

		_cLin := (cArqTrb2)->cod_vend + ";"
		_cLin += (cArqTrb2)->trb_codpro  +";"
		_cLin += LEFT((cArqTrb2)->trb_descri, 28)   +";"
		_cLin += Transform((cArqTrb2)->trb_qtdisp,"@E 999,999.99") +";"
		_cLin += Transform((cArqTrb2)->trb_qest,"@E 999,999.99")   +";"
		_cLin += Transform((cArqTrb2)->trb_qpedc ,"@E 999,999.99") +";"
		_cLin += Transform((cArqTrb2)->trb_qvend,"@E 999,999.99")  +";"
		_cLin += Transform((cArqTrb2)->trb_qnota,"@E 999,999.99") 
		FWrite(_nHandle, _cLin +Chr(13)+Chr(10))
		li++

		(cArqTrb2)->(DbSkip())

	EndDo

	FClose(_nHandle)


	U_TSendMail(Alltrim(Getmv("DW_EMCOMER")),;
	"",;
	"Estoque enviado para Vendedores", ;
	"Segue arquivo com o relatÛrio de estoque de produtos enviados para os vendedores.",;
	,;
	_cArq)
Return 
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±                       Funcoes Genericas                                ∫±±
±±∫                                                                       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE AJUSTA A META DOS VENDEDORES ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function aju_meta(_sVend, _dDtIni)

	Local _aAreaQry  := {}
	Local _aAreaQry2 := {}
	Local cAliasTmp  := ""
	Local cAliasTmp2 := ""
	Local _sQuery    := ""
	Local _cMes      := RIGHT(_dDtIni,2)
	Local _cAno      := LEFT(_dDtIni,4)
	Local _dIni      := CTOD("01/"+_cMes+"/"+_cAno)
	Local _dFim      := LastDay(_dIni)

	//TOTAL FATURADO - ALIMENTA A COLUNA DE METAS ATINGIDAS
	_aAreaQry := GetArea()
	cAliasTmp := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SF2.F2_VEND1 ," //SA1.A1_VEND, "
	_sQuery += "        SD2.D2_GRUPO AS GRUPO, "
	//_sQuery += "        SUM(SD2.D2_QTSEGUM) AS LITROS "
	//Troca_Segunda_Unidade
	_sQuery += "        SUM(ROUND(SD2.D2_QUANT*SB1.B1_DCONV,3)) AS LITROS "
	_sQuery += " FROM "+RetSqlName("SD2")+" SD2, "
	_sQuery += "      "+RetSqlName("SB1")+" SB1, "
	_sQuery += "      "+RetSqLName("SA1")+" SA1, "
	_sQuery += "      "+RetSqLName("SF2")+" SF2, "
	_sQuery += "      "+RetSqlName("SF4")+" SF4 "
	_sQuery += " WHERE SD2.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SF2.D_E_L_E_T_ = '' "
	_sQuery += "   AND SF4.D_E_L_E_T_ = '' "
	_sQuery += "   AND SD2.D2_FILIAL  = '"+xFilial("SD2")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
	_sQuery += "   AND SF4.F4_FILIAL  = '"+xFilial("SF4")+"' "
	_sQuery += "   AND SD2.D2_COD     = SB1.B1_COD "
	_sQuery += "   AND SD2.D2_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SD2.D2_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SD2.D2_SERIE     = SF2.F2_SERIE "
	_sQuery += "   AND SD2.D2_DOC     = SF2.F2_DOC "
	_sQuery += "   AND SD2.D2_TES     = SF4.F4_CODIGO "
	_sQuery += "   AND SF4.F4_CALCLIT = 'S' "
	_sQuery += "   AND SD2.D2_EMISSAO BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
	//_sQuery += "   AND SA1.A1_VEND    = '"+_sVend+"' "
	_sQuery += "   AND SF2.F2_VEND1    = '"+_sVend+"' "
	_sQuery += "   AND SB1.B1_GRUPO   BETWEEN '0001' AND '0007' "
	_sQuery += " GROUP BY SF2.F2_VEND1, "
	_sQuery += "       SD2.D2_GRUPO "
	_sQuery += " ORDER BY SF2.F2_VEND1, "
	_sQuery += "       SD2.D2_GRUPO "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp,.T.,.f.)
	Do While !(cAliasTmp)->(Eof())

		DbSelectArea("SZN")
		DbSetOrder(1)
		If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp)->grupo)
			RecLock("SZN",.F.)
			SZN->ZN_ATING := (cAliasTmp)->LITROS
			MsUnlock("SZN")
		Else
			//Cria registro para n„o ficar se enviar meta
			//20140109 - Desativado por enquanto, atÈ que definam como fazer a criaÁ„o automatica do regirtro de metas
			/*RecLock("SZN",.T.)                   
			SZN->ZN_FILIAL := xFilial("SZN")
			SZN->ZN_MESANO := _cMes+_cAno
			SZN->ZN_VENDE := _sVend         
			SZN->ZN_NOMVEND := FBuscaCpo("SA3",1,xFilial("SA3")+_sVend, "A3_NOME")
			SZN->ZN_GRUPO := (cAliasTmp)->grupo
			SZN->ZN_ATING := (cAliasTmp)->LITROS  
			SZN->ZN_TOTAL := 0
			MsUnlock()*/         	
		EndIf
		(cAliasTmp)->(DbSkip())

	EndDo
	(cAliasTmp)->(DbCloseArea())
	RestArea(_aAreaQry)

	//TOTAL DEVOLVIDO - ALIMENTA A COLUNA DE METAS ATINGIDAS
	_aAreaQry2 := GetArea()
	cAliasTmp2 := GetNextAlias()
	_sQuery := ""
	/*_sQuery += " SELECT SA3.A3_COD, "
	_sQuery += "        SD1.D1_GRUPO AS GRUPO, "
	//_sQuery += "        SUM(SD1.D1_QTSEGUM) AS DEVOLU "
	//Troca_Segunda_Unidade
	_sQuery += "        SUM(ROUND(SD1.D1_QUANT*SB1.B1_DCONV,3)) AS DEVOLU "	
	_sQuery += " FROM "+RetSqlName("SD1")+" SD1, "
	_sQuery += "      "+RetSqlName("SA1")+" SA1, "
	_sQuery += "      "+RetSqlName("SB1")+" SB1, "
	_sQuery += "      "+RetSqlName("SF1")+" SF1, "
	_sQuery += "      "+RetSqlName("SA3")+" SA3 "
	_sQuery += " WHERE SD1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "   AND SB1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "   AND SA3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
	_sQuery += "   AND SD1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SB1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA3.D_E_L_E_T_ = '' "
	_sQuery += "   AND SD1.D1_FORNECE = SA1.A1_COD "
	_sQuery += "   AND SD1.D1_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = SA3.A3_COD "
	_sQuery += "   AND SD1.D1_TIPO    = 'D' "
	_sQuery += "   AND SD1.D1_CF      iN ('1411','1202') "
	_sQuery += "   AND SD1.D1_COD     = SB1.B1_COD "
	_sQuery += "   AND SD1.D1_LOCAL   = '01' "
	_sQuery += "   AND SD1.D1_DATORI BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
	_sQuery += "   AND SA1.A1_VEND    = '"+_sVend+"' "
	_sQuery += " GROUP BY SA3.A3_COD, "
	_sQuery += "       SD1.D1_GRUPO "
	_sQuery += " ORDER BY SA3.A3_COD, "
	_sQuery += "       SD1.D1_GRUPO "*/
	// Query alterada pois acima ele multiplicava as notas gerando um valor imenso de litragem a ser devolvida
	_sQuery += "SELECT "
	_sQuery += "	SA3.A3_COD AS VENDEDOR_COD, "
	_sQuery += "	SD1.D1_GRUPO AS GRUPO, "
	_sQuery += "	SUM(ROUND(SD1.D1_QUANT * SB1.B1_DCONV, 3)) AS DEVOLUCAO "
	_sQuery += "FROM " + RetSqlName("SD1") + " SD1 INNER JOIN "
	_sQuery += RetSqlName("SA1") + " SA1 ON SD1.D1_FORNECE = SA1.A1_COD AND SD1.D1_LOJA = SA1.A1_LOJA INNER JOIN "
	_sQuery += RetSqlName("SB1") + " SB1 ON SD1.D1_COD = SB1.B1_COD INNER JOIN "
	_sQuery += RetSqlName("SA3") + " SA3 ON SA1.A1_VEND = SA3.A3_COD INNER JOIN "
	_sQuery += RetSqlName("SF1") + " SF1 ON  D1_DOC = F1_DOC "
	_sQuery += "WHERE  "
	_sQuery += "	SD1.D1_FILIAL = '" + XFILIAL("SD1") + "' "
	_sQuery += "	AND SA1.A1_FILIAL = '" + XFILIAL("SA1") + "' 
	_sQuery += "	AND SB1.B1_FILIAL = '" + XFILIAL("SB1") + "'
	_sQuery += "	AND SA3.A3_FILIAL = '" + XFILIAL("SA3") + "'
	_sQuery += "	AND SD1.D_E_L_E_T_ = ''   "
	_sQuery += "	AND SA1.D_E_L_E_T_ = ''   "
	_sQuery += "	AND SB1.D_E_L_E_T_ = ''  "
	_sQuery += "	AND SA3.D_E_L_E_T_ = ''  "
	_sQuery += "	AND SD1.D1_TIPO = 'D'       "
	_sQuery += "	AND SD1.D1_CF IN ('1411', '1202') "  
	_sQuery += "	AND SD1.D1_LOCAL = '01'           "
	_sQuery += "	AND SD1.D1_DATORI BETWEEN '"+DTOS(_dIni)+"' AND '"+DTOS(_dFim)+"' "
	_sQuery += "	AND SA1.A1_VEND    = '"+_sVend+"' "
	_sQuery += "GROUP BY "
	_sQuery += "	SA3.A3_COD, SD1.D1_GRUPO "
	_sQuery += "ORDER BY "
	_sQuery += "	SA3.A3_COD, SD1.D1_GRUPO "
	DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTmp2,.T.,.f.)
	Do While !(cAliasTmp2)->(Eof())
		DbSelectArea("SZN")
		DbSetOrder(1)
		If DbSeek(xFilial("SZN")+_cMes+_cAno+_sVend+(cAliasTmp2)->grupo)
			RecLock("SZN",.F.)
			SZN->ZN_ATING := SZN->ZN_ATING - (cAliasTmp2)->DEVOLUCAO
			MsUnlock("SZN")         
		    //Else
			//Cria registro para n„o ficar se enviar meta
			/*RecLock("SZN",.T.)
			SZN->ZN_FILIAL := xFilial("SZN")
			SZN->ZN_MESANO := _cMes+_cAno
			SZN->ZN_VENDE := _sVend         
			SZN->ZN_NOMVEND := FBuscaCpo("SA3",1,xFilial("SA3")+_sVend, "A3_NOME")
			SZN->ZN_GRUPO := (cAliasTmp2)->grupo
			SZN->ZN_ATING := (cAliasTmp2)->DEVOLU  
			SZN->ZN_TOTAL := 0
			MsUnlock()            	*/
		EndIf
		(cAliasTmp2)->(DbSkip())
	EndDo
	(cAliasTmp2)->(DbCloseArea())
	RestArea(_aAreaQry2)

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE VERIFICA O STATUS DA BONIFICACAO DO CLIENTE ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _bonifica (_param1, _param2)

	Local _aArea := GetArea()

	_sit    := "L"
	DbSelectArea("SZZ")
	DbSetOrder(2)
	DbSeek(xFilial("SZZ") + _param1 + _param2 )
	Do While !Eof() .and. xFilial("SZZ") + _param1 + _param2 == zz_filial + zz_cliente + zz_loja
		If month(ddatabase) == month(zz_dtbonif) .and. year(ddatabase) == year(zz_dtbonif)
			_sit := "B"
		EndIf
		DbSelectArea("SZZ")
		DbSkip()
	End Do

	RestArea(_aArea)

Return(_sit)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥FUNCAO QUE CRIA TELA DE PARAMETROS PARA A EXPORTACAO  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function GeraParam(aComboBx1,   cComboBx1,   aComboBx2,   cComboBx2,   cEdit1,      cEdit11,;
	cEdit12,     cEdit2,      cEdit3,      cEdit4,      cEdit5,      nEdit6,;
	nEdit7,      lCheckBx1,   lCheckBx10,  lCheckBx11,  lCheckBx12,  lCheckBx13,;
	lCheckBx14,  lCheckBx15,  lCheckBx16,  lCheckBx17,  lCheckBx18,  lCheckBx19,;
	lCheckBx2,   lCheckBx20,  lCheckBx21,  lCheckBx22,  lCheckBx23,  lCheckBx24,;
	lCheckBx25,  lCheckBx26,  lCheckBx27,  lCheckBx28, lCheckBx29, lCheckBx30,  lCheckBx4,   lCheckBx5,;
	lCheckBx6,   lCheckBx7,   lCheckBx8,   lCheckBx9,   dEdit13,     dEdit14, cEdit15)

	// Variaveis Locais da Funcao
	Local oCheckBox1
	Local oCheckBox10
	Local oCheckBox11
	Local oCheckBox12
	Local oCheckBox13
	Local oCheckBox14
	Local oCheckBox15
	Local oCheckBox16
	Local oCheckBox17
	Local oCheckBox18
	Local oCheckBox19
	Local oCheckBox2
	Local oCheckBox20
	Local oCheckBox21
	Local oCheckBox22
	Local oCheckBox23
	Local oCheckBox24
	Local oCheckBox25
	Local oCheckBox26
	Local oCheckBox27
	Local oCheckBox28
	Local oCheckBox29
	Local oCheckBox30
	Local oCheckBox3
	Local oCheckBox4
	Local oCheckBox5
	Local oCheckBox6
	Local oCheckBox7
	Local oCheckBox8
	Local oCheckBox9
	Local oEdit1
	Local oEdit11
	Local oEdit12
	Local oEdit15
	Local oEdit2
	Local oEdit3
	Local oEdit4
	Local oEdit5
	Local oEdit6
	Local oEdit7
	Local _lRet := .F.

	// Variaveis da Funcao de Controle e GertArea/RestArea
	Local _aArea   		:= {}
	Local _aAlias  		:= {}

	// Variaveis Private da Funcao
	Private _oDlg

	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.    


	DEFINE MSDIALOG _oDlg TITLE "Selecao de Parametros" FROM 178,183 TO 665,985 PIXEL

	// Cria as Groups do Sistema
	@ 133,273 TO 190,392 LABEL "Rotas" PIXEL OF _oDlg
	@ 194,292 TO 231,385 LABEL ""      PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 009, 004 Say "Lacres ->" Size 024,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 094 CheckBox oCheckBox1 Var lCheckBx1 Prompt "Sim / N„o" Size  034,006 PIXEL OF _oDlg

	@ 009, 138 Say "Lista de PreÁo ->" Size  042,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 227 CheckBox oCheckBox17 Var lCheckBx17 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 009, 271 Say "Ano / Mes Meta Produto - >" Size 068,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 009, 358 MsGet oEdit11 Var cEdit11 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 023, 004 Say "Clientes ->" Size 026,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 023, 094 CheckBox oCheckBox2 Var lCheckBx2 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox2:Disable()

	@ 023, 138 Say "Ano Litragem De:" Size 043,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 023, 227 MsGet oEdit1 Var cEdit1 Picture "9999" Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 023, 271 Say "Conserv / Indep / Vendedor ->" Size 075,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 023, 360 CheckBox oCheckBox26 Var lCheckBx26 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg
	oCheckBox26:Disable()

	@ 037, 004 Say "Produtos ->" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 094 CheckBox oCheckBox3 Var lCheckBx3 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 037, 138 Say "Ano Litragem Ate:" Size 044,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 227 MsGet oEdit2 Var cEdit2 Picture "9999" Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 037, 271 Say "Bonificacoes ->" Size 038,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 037, 335 ComboBox cComboBx1 Items aComboBx1 Size 060,010 PIXEL OF _oDlg

	@ 051, 004 Say "Conservadoras ->" Size 043,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 051, 094 CheckBox oCheckBox4 Var lCheckBx4 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	//oCheckBox4:Disable()

	@ 051, 138 Say "Contratos Clientes ->" Size 050,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 051, 227 CheckBox oCheckBox18 Var lCheckBx18 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 066, 004 Say "Indenizacoes ->" Size 039,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 066, 094 CheckBox oCheckBox5 Var lCheckBx5 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 066, 138 Say "Metas de Vendas ->" Size 049,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 066, 227 CheckBox oCheckBox19 Var lCheckBx19 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox19:Disable()

	@ 142, 281 ComboBox cComboBx2 On Change(_oDlg:Refresh(), _VldTela(@cComboBx2,@_oDlg,@cEdit12,@oEdit12,@cEdit15, @oEdit15)) Items aComboBx2 Size 106,010 PIXEL OF _oDlg

	@ 079, 004 Say "Titulos ->" Size 023,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 079, 094 CheckBox oCheckBox6 Var lCheckBx6 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox6:Disable()

	@ 079, 138 Say "Concorrentes ->" Size 039,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 079, 227 CheckBox oCheckBox20 Var lCheckBx20 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 162, 283 Say "Especifica ->" Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 161, 320 MsGet oEdit12 Var cEdit12 F3 "SA3" Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	oEdit12:Disable()

	@ 175, 283 Say "V·rias (;)->" Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 174, 320 MsGet oEdit15 Var cEdit15 Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	oEdit15:Disable()

	@ 094, 004 Say "Grupos ->" Size 025,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 094, 094 CheckBox oCheckBox7 Var lCheckBx7 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 094, 138 Say "Produtos Inativos ->" Size 049,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 094, 227 CheckBox oCheckBox21 Var lCheckBx21 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 108, 004 Say "Roteiros ->" Size 027,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 108, 094 CheckBox oCheckBox8 Var lCheckBx8 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg
	oCheckBox8:Disable()

	@ 108, 138 Say "Dias N„o ⁄teis ->" Size 043,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 108, 227 CheckBox oCheckBox22 Var lCheckBx22 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 122, 138 Say "Ano/Mes Dias Nao Uteis ->" Size 067,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 122, 224 MsGet oEdit3 Var cEdit3 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 123, 004 Say "Litragem ->" Size 028,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 123, 094 CheckBox oCheckBox9 Var lCheckBx9 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 137, 004 Say "Condicao de Pagamento ->" Size 066,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 137, 094 CheckBox oCheckBox10 Var lCheckBx10 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 138, 138 Say "Clientes Excl. Concorrencia ->" Size 072,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 138, 227 CheckBox oCheckBox23 Var lCheckBx23 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 151, 004 Say "Contatos ->" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 151, 094 CheckBox oCheckBox11 Var lCheckBx11 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 151, 138 Say "Cliente X Concorrencia ->" Size 062,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 151, 227 CheckBox oCheckBox24 Var lCheckBx24 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 165, 004 Say "Mensagens ->" Size 035,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 165, 094 CheckBox oCheckBox12 Var lCheckBx12 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 165, 138 Say "Ano / Mes Metas De:" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 165, 224 MsGet oEdit4 Var cEdit4 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 180, 004 Say "Estados ->" Size 027,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 180, 094 CheckBox oCheckBox13 Var lCheckBx13 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 180, 138 Say "Ano / Mes Metas Ate:" Size 054,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 180, 224 MsGet oEdit5 Var cEdit5 Picture "9999/99" Size 038,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 195, 004 Say "Motivos ->" Size 026,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 195, 094 CheckBox oCheckBox14 Var lCheckBx14 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 195, 138 Say "Taxa de Juros Mes ->" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 195, 227 MsGet oEdit6  Var nEdit6  Picture "@E 999.99" Valid(Positivo(nEdit6),If(nEdit6==0, .F., .T.));
	Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 210, 004 Say "Cons. Saldo Pedido de Compra ->" Size 081,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 210, 094 CheckBox oCheckBox15 Var lCheckBx15 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 210, 138 Say "Taxa de Multa Mes ->" Size 053,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 210, 229 MsGet oEdit7 Var nEdit7  Picture "@E 999.99" Valid(Positivo(nEdit7),If(nEdit7==0, .F., .T.));
	Size 033,009 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 226, 004 Say "Descricao Lista ->" Size 044,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 226, 094 CheckBox oCheckBox16 Var lCheckBx16 Prompt "Sim / N„o" Size 034,006 PIXEL OF _oDlg

	@ 226, 138 Say "Metas Vendas de Produtos ->" Size 072,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 226, 227 CheckBox oCheckBox25 Var lCheckBx25 Prompt "Sim / Nao" Size 034,006 PIXEL OF _oDlg

	@ 051, 271 Say "Historico de Vendas De ->" Size 064,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 051, 350 MsGet oEdit13 Var dEdit13 Picture "@D" Valid(naoVazio(dEdit13)) Size 041, 008 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 066, 271 Say "Historico de Vendas Ate ->" Size 065,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 066, 350 MsGet oEdit14 Var dEdit14 Picture "@D" Valid(naoVazio(dEdit14)) Size 041, 008 COLOR CLR_BLACK PIXEL OF _oDlg

	@ 081,271 Say "Envia para o FTP?" Size 046,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 081,360 CheckBox oCheckBox27 Var lCheckBx27 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg

	@ 094,272 Say "Gera Estoque Adicional?" Size 060,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 094,361 CheckBox oCheckBox28 Var lCheckBx28 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg

	//20140509 - Adicionado checkbox para definir se sera gerado arquivo de pesquisa
	@ 107,272 Say "Pesquisa?" Size 060,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 107,361 CheckBox oCheckBox29 Var lCheckBx29 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg  
	//oCheckBox29:Disable()

	//20141204 - adicionando campo para liberar vendedore da digitaÁ„o de senha quando fora de rota
	@ 120,272 Say "Libera Senha?" Size 060,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 120,361 CheckBox oCheckBox30 Var lCheckBx30 Prompt "Sim / N„o" Size 035,008 PIXEL OF _oDlg


	//20131219 - colocar datas para exportar mais de 1 dia


	//define se sera todos ou uma rota definida
	DEFINE SBUTTON FROM 208,298 TYPE 2 ENABLE OF _oDlg ACTION (_lRet:=.F.,_oDlg:End()) //Cancelar
	DEFINE SBUTTON FROM 208,343 TYPE 1 ENABLE OF _oDlg ACTION (_lRet:=.T.,_oDlg:End()) //Ok

	ACTIVATE MSDIALOG _oDlg CENTERED

Return(_lRet)                                  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Funcao que apresenta janela par3a a informacao         ≥
//≥das datas para geraÁ„o de produto para os vendedores  ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _GeraProd(_d1,_d2)

	Local _oDlg
	Local oEdit1
	Local oEdit2

	DEFINE MSDIALOG _oDlg TITLE "Data de Referencia para Produtos" FROM 321,372 TO 463,642 PIXEL
	@ 008,018 Say "Data Inicial" Size 028,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 025,018 Say "Data Final" Size 026,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 008,049 MsGet oEdit1 Var _d1 Picture "@D" Valid(naoVazio(_d1)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 024,049 MsGet oEdit2 Var _d2 Picture "@D" Valid(naoVazio(_d2)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 056,029 Button "OK" Size 037,012 Action(_oDlg:End()) PIXEL OF _oDlg
	ACTIVATE MSDIALOG _oDlg CENTERED

Return

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Funcao para validacao dos componentes da tela≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
Static Function _VldTela(cComboBx2, _oDlg, cEdit12, oEdit12, cEdit15, oEdit15)

	If cComboBx2 == "Rota Especifica"
		oEdit12:Disable()
		oEdit15:Disable()
		cEdit15 := Space(30)
		_oDlg:Refresh()
		@ 162, 283 Say "Especifica ->"                   Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
		@ 161, 320 MsGet oEdit12 Var cEdit12 F3 "SA3" ;
		Valid(naovazio(cEdit12),ExistCpo("SA3",cEdit12)) Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	ElseIf cComboBx2 == "Varias Rotas"
		cEdit12 := Space(6)
		oEdit12:Disable()
		oEdit15:Disable()
		_oDlg:Refresh()
		@ 175, 283 Say "V·rias (;)->" Size 032,008 COLOR CLR_RED PIXEL OF _oDlg
		@ 174, 320 MsGet oEdit15 Var cEdit15 Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	Else
		oEdit12:Disable()
	EndIf

Return

//Conservadoras
Static Function expLocal()
	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'LOCAL.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT DISTINCT ZZ9_COD, ZZ9_DESCRI "
	_sQuery += "FROM "+RetSqlName("ZZ9")+" ZZ9 "
	_sQuery += "  WHERE ZZ9.ZZ9_FILIAL   = '"+xfilial("ZZ9")+"' "
	_sQuery += "  AND ZZ9.D_E_L_E_T_  = '' "
	_sQuery += " ORDER BY ZZ9.ZZ9_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Processando Local. Conservadoras ..." +(cTmpAlias)->ZZ9_COD )

		sLin := PADR((cTmpAlias)->ZZ9_COD,3) //Codigo do Local
		sLin += PADR((cTmpAlias)->ZZ9_DESCRI,40) //Descricao do Local
		sLin += CRLF                                   //Quebra de linha e retorno

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return


//Produtos MxGold xPontencial
Static Function expmixgo()

	Local nHdl       := _fCreate(_sLocDef+'MGOLD.TXT',0)
	Local _sQuery    := ""
	Local cTmpAlias  := GetNextAlias()
	//Local aPontenc   := {"V","A","B","C","D","N"}
	//Local aPontenc   := {"P","G","S","B"}
	Local aPontenc   := {"1","2","3","4","5"} //20180822


	_sQuery := "SELECT B1_COD, B1_KTPPALM "
	_sQuery += " FROM "+RetSqlName("SB1")+" SB1 " 
	_sQuery += " WHERE SB1.D_E_L_E_T_ = ' ' "
	_sQuery += " AND SB1.B1_KTPPALM = 'M' "
	_sQuery += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
	_sQuery += " ORDER BY B1_GRUPO,SB1.B1_COD "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)


	For nx := 1 to Len(aPontenc)

		incproc("Processando MixGold X Potencial ..." + aPontenc[nx] )

		(cTmpAlias)->(DbGotop())
		Do While !(cTmpAlias)->(EOF())

			sLin :=  aPontenc[nx]
			//sLin += PADR((cTmpAlias)->B1_COD,6) //Descricao do Local
			sLin += PADR(ProdToPalm((cTmpAlias)->B1_COD),8) //Descricao do Local
			sLin += CRLF                                   //Quebra de linha e retorno

			fwrite(nHdl,sLin,Len(sLin))

			(cTmpAlias)->(DbSkip())
		End Do          

	Next

	(cTmpAlias)->(DbCloseArea())	

	fclose(nHdl)

Return  

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//GeraÁ„o dos arquivos de pesquisa para importacao≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

// ExportaÁ„o arquivo Pesquisa - XXXPQCAD.TXT
Static Function ExpZZD()
	Local nHdl       := _fCreate(_sLocDef+'PQCAD.TXT',0)
	Local _sQuery    := "" 
	Local ZZD        := GetNextAlias()                                  

	_sQuery := " SELECT * FROM "+RetSqlName("ZZD")+" ZZD " 
	_sQuery += " WHERE ZZD.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZD_FILIAL = '"+xFilial("ZZD")+"' "
	_sQuery += " AND ZZD_ATIVO <> 'I' " // N„o gera as pesquisas Inativas
	_sQuery += " ORDER BY ZZD_COD "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZD ,.F.,.T.) 
	(ZZD)->(DbGotop())
	Do While !(ZZD)->(EOF())
		incproc("Processando Pesquisas..." + (ZZD)->ZZD_COD )		   
		//				                     				TIP TAM POS
		sLin :=	(ZZD)->ZZD_COD 			  		// Codigo    	NUM	3	1	CÛdigo da pesquisa
		sLin +=	(ZZD)->ZZD_DESC 				// DescriÁ„o	NUM	50	4	DescriÁ„o
		sLin +=	(ZZD)->ZZD_DTINI  				// Data inicial	NUM	8	54	Data Inicial (AAAAMMDD)
		sLin +=	(ZZD)->ZZD_DTFIM		 		// Data fim	    NUM	8	62	Data Final (AAAAMMDD)
		sLin +=	StrZero(0,5) 
		sLin += CRLF // Quebra linha

		fwrite(nHdl,sLin,Len(sLin))		
		(ZZD)->(DbSkip())
	EndDo          	
	(ZZD)->(DbCloseArea())	
	fclose(nHdl)
Return      

// ExportaÁ„o arquivo Pesquisa - XXXPQCLI.TXT - ZZE
Static Function ExpZZE()
	Local nHdl       := _fCreate(_sLocDef+'PQCLI.TXT',0)
	Local _sQuery    := "" 
	Local ZZE        := GetNextAlias()                                  
	Local _aLinha    := {}
	Local _aPesq    := {}
	Local _aRet      := {}    
	Local _nC        := 1  
	Local _lAll      := .T.

	_sQuery := " SELECT * FROM "+RetSqlName("ZZE")+ " ZZE"                      
	_sQuery += " WHERE ZZE.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZE_FILIAL = '"+xFilial("ZZE")+"' "
	_sQuery += " ORDER BY ZZE_CDPESQ,ZZE_GRPVEN, ZZE_WTIPNE, ZZE_KPOTEN, ZZE_CODECO, ZZE_CODCAN, ZZE_CANAL "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZE ,.F.,.T.) 

	(ZZE)->(DbGotop())
	Do While !(ZZE)->(EOF())                                 	
		If Posicione ("ZZD",1,xFilial("ZZD")+(ZZE)->ZZE_CDPESQ, "ZZD_ATIVO") <> 'I'   		
			incproc("Processando Pesquisas..." + (ZZE)->ZZE_CDPESQ )  

			_lAll := .T.

			_sQuery := " SELECT A1_COD, A1_LOJA FROM "+RetSqlName("SA1")+ " SA1 "
			_sQuery += " WHERE D_E_L_E_T_ =	'' "
			_sQuery += " AND A1_FILIAL = '"+xFilial("SA1")+"' "

			If ! Empty( (ZZE)->ZZE_CODCLI ) // Filtro cliente
				_sQuery += " AND A1_COD = '"+(ZZE)->ZZE_CODCLI+"'"
				_sQuery += " AND A1_LOJA = '"+(ZZE)->ZZE_LOJCLI+"'"
				_lAll := .F.
			EndIf	

			If ! Empty( (ZZE)->ZZE_GRPVEN ) // Filtro grupo
				_sQuery += " AND A1_GRPVEN = '"+(ZZE)->ZZE_GRPVEN+"'"
				_lAll := .F.
			EndIf		
			If ! Empty( (ZZE)->ZZE_WTIPNE ) // Filtro Segmento
				_sQuery += " AND A1_WTIPNEG = '"+(ZZE)->ZZE_WTIPNE+"'"
				_lAll := .F.
			EndIf		
			If ! Empty( (ZZE)->ZZE_KPOTEN ) // Filtro Potencial
				//_sQuery += " AND A1_KPOTEN1 = '"+(ZZE)->ZZE_KPOTEN+"'"
				//_sQuery += " AND A1_KNVPOTE = '"+Alltrim((ZZE)->ZZE_KPOTEN)+"'" //20181018
				_sQuery += " AND A1_KNVPOTE IN "+FormatIN(AllTrim((ZZE)->ZZE_KPOTEN),";")+" "
				_lAll := .F.
			EndIf		
			If ! Empty( (ZZE)->ZZE_CODECO ) // Filtro Grupo Econom
				_sQuery += " AND A1_CODECO = '"+(ZZE)->ZZE_CODECO+"'"
				_lAll := .F.
			EndIf
			If ! Empty( (ZZE)->ZZE_CODCAN ) // Filtro Canal
				_sQuery += " AND A1_CODCAN = '"+(ZZE)->ZZE_CODCAN+"'"
				_lAll := .F.
			EndIf  
			If ! Empty( (ZZE)->ZZE_CANAL ) // Filtro Tipo Negocio
				_sQuery += " AND A1_CANAL = '"+(ZZE)->ZZE_CANAL+"'"
				_lAll := .F.
			EndIf

			//20150611 - teste para n„o considerar clientes que j· tenhan respondido
			If ZZD->ZZD_REENVI <> '1' // se n„o for para reenviar, deve considerar os clientes que j· responderam
				_sQuery += " AND NOT EXISTS ( SELECT * FROM "+RetSqlName("ZZJ")+" ZZJ WHERE ZZJ.D_E_L_E_T_ = '' " 
				_sQuery += " 	 AND ZZJ_FILIAL = '"+xFilial("ZZJ")+"' " 
				_sQuery += " 	 AND SUBSTRING(ZZJ_CODCLI, 1, 6)= A1_COD AND ZZJ_CDPESQ = '"+(ZZE)->ZZE_CDPESQ+"' ) "
			Endif	 
			_sQuery += " ORDER BY A1_COD "     
			_aRet := U_Qry2Array(_sQuery)

			If _lAll  .and. AScan(_aPesq,(ZZE)->ZZE_CDPESQ,1) = 0 
				AAdd(_aPesq, (ZZE)->ZZE_CDPESQ )
				sLin :=	(ZZE)->ZZE_CDPESQ		 		// Codigo Pesquisa	NUM	3	1	CÛdigo da pesquisa
				sLin += Space(8)
				//sLin +=	IIF(!Empty((ZZE)->ZZE_CODCLI),PADL((ZZE)->ZZE_CODCLI,8,'0'),'        ')	// Codigo cliente	NUM	8	4	CÛdigo do cliente  									
				sLin += CRLF // Quebra linha 											
				fwrite(nHdl,sLin,Len(sLin))						
				AAdd(_aLinha,(ZZE)->ZZE_CDPESQ + Space(8))																												
			ElseIf Len(_aRet) > 0          
				For _nC := 1 To Len(_aRet)
					If AScan(_aLinha,(ZZE)->ZZE_CDPESQ+_aRet[_nC,1] + '01' , 1) = 0  .and. AScan(_aPesq,(ZZE)->ZZE_CDPESQ,1) = 0  // ValidaÁ„o para n„o gravar duas vezes o mesmo cliente
						//				                	     				TIP TAM POS
						sLin :=	(ZZE)->ZZE_CDPESQ		 		// Codigo Pesquisa	NUM	3	1	CÛdigo da pesquisa

						// 20150224 - Alterado o formato do codigo do clients '00'+'001234'
						sLin += '00'+_aRet[_nC,1]//+ '01' 
						//sLin +=	IIF(!Empty((ZZE)->ZZE_CODCLI),PADL((ZZE)->ZZE_CODCLI,8,'0'),'        ')	// Codigo cliente	NUM	8	4	CÛdigo do cliente  									
						sLin += CRLF // Quebra linha 											
						fwrite(nHdl,sLin,Len(sLin))						
						AAdd(_aLinha,(ZZE)->ZZE_CDPESQ + _aRet[_nC,1] + '01')														
					EndIf				
				Next	
			EndIf											   		
		EndIf


		(ZZE)->(DbSkip())
	EndDo          	
	(ZZE)->(DbCloseArea())	
	fclose(nHdl)
Return                         

// XXXPQPER.TXT: - ZZF - PERGUNTAS
Static Function ExpZZF()
	Local nHdl       := _fCreate(_sLocDef+'PQPER.TXT',0)
	Local _sQuery    := "" 
	Local ZZF        := GetNextAlias()                                  

	_sQuery := " SELECT * FROM "+RetSqlName("ZZF")+" ZZF " 
	_sQuery += " WHERE ZZF.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZF_FILIAL = '"+xFilial("ZZF")+"' "
	_sQuery += " ORDER BY ZZF_COD "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZF ,.F.,.T.) 
	(ZZF)->(DbGotop())
	Do While !(ZZF)->(EOF())
		incproc("Processando Pesquisas..." + (ZZF)->ZZF_COD )		   
		//				                	     				TIP TAM POS											
		sLin :=	(ZZF)->ZZF_COD 				// Codigo perguntas   	NUM	3	1	CÛdigo da pergunta
		sLin +=	(ZZF)->ZZF_DESC 			// DescriÁ„o        	NUM	100	4	DescriÁ„o
		sLin +=	(ZZF)->ZZF_MTESC			// Respostas multiplas 	NUM	1	104	Multipla Resposta (S/N)			
		sLin +=	StrZero(0,5) 	
		sLin += CRLF // Quebra linha 											
		fwrite(nHdl,sLin,Len(sLin))		
		(ZZF)->(DbSkip())
	EndDo          	
	(ZZF)->(DbCloseArea())	
	fclose(nHdl)
Return

// XXXPQPXP.TXT: - ZZG - PESQUISAS x PERGUNTAS
Static Function ExpZZG()
	Local nHdl       := _fCreate(_sLocDef+'PQPXP.TXT',0)
	Local _sQuery    := "" 
	Local ZZG        := GetNextAlias()                                  

	_sQuery := " SELECT * FROM "+RetSqlName("ZZG")+" ZZG " 
	_sQuery += " WHERE ZZG.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZG_FILIAL = '"+xFilial("ZZG")+"' "
	_sQuery += " ORDER BY ZZG_CODPES, ZZG_ORDEM "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZG ,.F.,.T.) 
	(ZZG)->(DbGotop())
	Do While !(ZZG)->(EOF())
		incproc("Processando Pesquisas..." + (ZZG)->ZZG_CODPES ) 
		If Posicione("ZZD",1,xFilial("ZZD")+(ZZG)->ZZG_CODPES,"ZZD_ATIVO") <> 'I' // N„o inclui as pesquisas inativas
			//				                	     	TIP TAM POS												
			sLin :=	(ZZG)->ZZG_CODPES // Codigo pesquisa	NUM	3	1	CÛdigo da pesquisa
			sLin +=	(ZZG)->ZZG_CODPER // Codigo Pergunta	NUM	3	4	Codigo da pergunta				
			sLin +=	StrZero(VAL((ZZG)->ZZG_ORDEM),5)  // Codigo Pergunta	NUM	3	4	Codigo da pergunta
			sLin += CRLF // Quebra linha 											
			fwrite(nHdl,sLin,Len(sLin))	
		EndIf	
		(ZZG)->(DbSkip())
	EndDo          	
	(ZZG)->(DbCloseArea())	
	fclose(nHdl)
Return


// XXXPQRES.TXT: - ZZH - RESPOSTAS   
Static Function ExpZZH()
	Local nHdl       := _fCreate(_sLocDef+'PQRES.TXT',0)
	Local _sQuery    := "" 
	Local ZZH        := GetNextAlias()                                  

	_sQuery := " SELECT * FROM "+RetSqlName("ZZH")+" ZZH " 
	_sQuery += " WHERE ZZH.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZH_FILIAL = '"+xFilial("ZZH")+"' "
	_sQuery += " ORDER BY ZZH_COD "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZH ,.F.,.T.) 
	(ZZH)->(DbGotop())
	Do While !(ZZH)->(EOF())
		incproc("Processando Pesquisas..." + (ZZH)->ZZH_COD )		   
		//				                	     	TIP TAM POS												 			
		sLin :=	(ZZH)->ZZH_COD    	 // Codigo resposta	NUM	3	1	CÛdigo da resposta		
		sLin +=	(ZZH)->ZZH_DESC  		  //DescriÁ„o	NUM	50	4	DescriÁ„o
		sLin +=	(ZZH)->ZZH_CPLIVRE //Mostra campo livre	NUM	1	54	Mostra campo digitaÁ„o livre (S/N)					
		sLin += CRLF // Quebra linha 											
		fwrite(nHdl,sLin,Len(sLin))		
		(ZZH)->(DbSkip())
	EndDo          	
	(ZZH)->(DbCloseArea())	
	fclose(nHdl)
Return


// XXXPQRXS.TXT: - ZZI - PERGUNTAS X RESPOSTAS
Static Function ExpZZI()
	Local nHdl       := _fCreate(_sLocDef+'PQRXS.TXT',0)
	Local _sQuery    := "" 
	Local ZZI        := GetNextAlias()                                  

	_sQuery := " SELECT * FROM "+RetSqlName("ZZI")+" ZZI " 
	_sQuery += " WHERE ZZI.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZI_FILIAL = '"+xFilial("ZZI")+"' "
	_sQuery += " ORDER BY ZZI_CDPERG "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), ZZI ,.F.,.T.) 
	(ZZI)->(DbGotop())
	Do While !(ZZI)->(EOF())
		incproc("Processando Pesquisas..." + (ZZI)->ZZI_CDPERG )		   
		//				        		       	     	TIP TAM POS	 
		sLin :=	(ZZI)->ZZI_CDPERG	// Codigo pergunta	    NUM	3	1	CÛdigo da pergunta
		sLin +=	(ZZI)->ZZI_CDRESP 	// Codigo da Resposta	NUM	3	4	CÛdigo da resposta
		sLin +=	(ZZI)->ZZI_PRPERG 	// Pergunta Subsequente	NUM	3	7	Codigo da proxima pergunta					
		sLin += CRLF // Quebra linha 											
		fwrite(nHdl,sLin,Len(sLin))		
		(ZZI)->(DbSkip())
	EndDo          	
	(ZZI)->(DbCloseArea())	
	fclose(nHdl)
Return


// PESQUISAS X CLIENTES RESPONDIDOS	XXXPQRCL.TXT
Static Function ExpPQRCL()
	Local nHdl       := _fCreate(_sLocDef+'PQRCL.TXT',0)
	Local _sQuery    := "" 
	Local PQR        := GetNextAlias()                                  

	_sQuery := " SELECT DISTINCT ZZJ_CDPESQ, ZZJ_CODCLI FROM "+RetSqlName("ZZJ")+" ZZJ " 
	_sQuery += " WHERE ZZJ.D_E_L_E_T_ = ' ' "
	_sQuery += " AND ZZJ_FILIAL = '"+xFilial("ZZJ")+"' "
	_sQuery += " GROUP BY ZZJ_CDPESQ, ZZJ_CODCLI "
	_sQuery += " ORDER BY ZZJ_CDPESQ, ZZJ_CODCLI "

	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), PQR ,.F.,.T.) 
	(PQR)->(DbGotop())
	Do While !(PQR)->(EOF())
		incproc("Processando Pesquisas..." + (PQR)->ZZJ_CDPESQ )		   
		//				        		       	    TIP TAM POS	 	    	
		sLin :=	(PQR)->ZZJ_CDPESQ // Codigo Pesquisa	NUM	3	1	

		//sLin +=	(PQR)->ZZJ_CODCLI // Codigo cliente		NUM	8	4	
		sLin +=	StrZero(VAL(Substr((PQR)->ZZJ_CODCLI,1,6)),8) // Codigo cliente		NUM	8	4					
		sLin += CRLF // Quebra linha 											
		fwrite(nHdl,sLin,Len(sLin))		
		(PQR)->(DbSkip())
	EndDo          	
	(PQR)->(DbCloseArea())	
	fclose(nHdl)
Return


static function _fCreate(_sArq,xTipo)                           
	Local _nHdl    := 0

	If file (_sArq)
		_nHdl = fOpen(_sArq, 1)
	
	Else
		_nHdl = fCreate(_sArq, xTipo)                                            
	Endif

return _nHdl

Static Function _ValidPerg ()
	local _aRegsPerg := {}

	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Data Final das Rotas", 			 "D", 8, 0,  "",   "", {},                           ""})


	U_ValPerg (cPerg, _aRegsPerg)

Return


static function ProdToPalm(_cCodigo)

	/*Tratamento para produtos da DIwibom com mais de 6 caracteres
	84138538 - 138538
	84138539 - 138539
	84138540 - 138540                                  
	84138239 - 138239
	*/

			Return STRZERO(val(_cCodigo),8)

/*	If Alltrim(_cCodigo) $ "84138538/84138539/84138540/84138239" // olhar em campo depois
//Return Right(Alltrim(_cCodigo), 6)
Return Right(Alltrim(_cCodigo), 8)
Else
//Return _cCodigo
Return Right(Alltrim("0000"+_cCodigo), 8)
Endif                       

Return*/



Static Function tembongru()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local _lTem      := .F.

	_sQuery := ""
	_sQuery := "SELECT SZI.ZI_GRUPO, "
	_sQuery += "       SZI.ZI_QTVEN, "
	_sQuery += "       SZI.ZI_QTBON, "
	_sQuery += "       SZI.ZI_CODPRO, "
	_sQuery += "       SZI.ZI_DTINI, "
	_sQuery += "       SZI.ZI_DTFIM, "
	_sQuery += "       SZI.ZI_SUBGRP "
	_sQuery += "  FROM " + RetSqlName("SZI") + " SZI "
	_sQuery += " WHERE SZI.ZI_FILIAL  = '" + xFilial("SZI") + "' "
	_sQuery += "   AND SZI.D_E_L_E_T_ = '' " 
	_sQuery += "   AND SZI.ZI_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZI.ZI_DTFIM >= '"+DTOS(DDATABASE)+"' "
	_sQuery += " ORDER BY SZI.ZI_GRUPO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)


	Do While !(cTmpAlias)->(EOF())
		_lTem := .T.
		(cTmpAlias)->(DbSkip())
	End Do

	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)


Return _lTem


//Exportacao bonificacao por grupo e valor
Static Function tembonval()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local _lTem      := .F.

	_sQuery := ""
	_sQuery := "SELECT SZP.ZP_GRUPO, "
	_sQuery += "       SZP.ZP_VALOR, "
	_sQuery += "       SZP.ZP_QTDBONI, "
	_sQuery += "       SZP.ZP_CODPRO, "
	_sQuery += "       SZP.ZP_SUBGRP, "
	_sQuery += "       SZP.ZP_DTINI , "
	_sQuery += "       SZP.ZP_DTFIN "
	_sQuery += "  FROM "+RetSqlName("SZP")+" SZP "
	_sQuery += " WHERE SZP.ZP_FILIAL  = '"+xFilial("SZP")+"' "
	_sQuery += "   AND SZP.D_E_L_E_T_ = '' "                  
	_sQuery += "   AND SZP.ZP_DTINI <= '"+DTOS(DDATABASE)+"' "
	_sQuery += "   AND SZP.ZP_DTFIN >= '"+DTOS(DDATABASE)+"' "
	_sQuery += "ORDER BY SZP.ZP_GRUPO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

	Do While !(cTmpAlias)->(EOF())
		_lTem := .T.

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)


Return _lTem




Static Function exinden(_cVendedor) 

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDEN.TXT',0)
	Local cAliasTEMP //20180125
	Local dDtSitu	 := ""

	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SZB.ZB_TOTAL, "
	_sQuery += "       SZB.ZB_SALDO,  "
	_sQuery += "       SZB.ZB_SITUA "
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "   AND SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZB.ZB_SITUA  <= '12' "// em aberto ou pagas.
	_sQuery += "   AND SZB.ZB_DATA >= '20150101' "
	_sQuery += " ORDER BY SZB.ZB_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)

	Do While !(cTmpAlias)->(EOF())
		/*
		// 20180125 ------* ALTERA«√O NO ARQUIVO, INCLUS√O DA DATA DA SITUA«√O *-------  
		cAliasTEMP := GetNextAlias()
		cQuery := " SELECT TOP 1 * FROM "+RetSqlName("ZZK")
		cQuery += " WHERE D_E_L_E_T_ = '' "
		cQuery += "   AND ZZK_CODIGO = '" + (cTmpAlias)->zb_codigo + "' "
		cQuery += " ORDER BY R_E_C_N_O_ DESC"
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTEMP,.F.,.T.)
		If !(cAliasTEMP)->(Eof())
			dDtSitu := ""
			dDtSitu := (cAliasTEMP)->ZZK_DATA	
		EndIf
		// -------------------------00-------------------------------------------------
		*/
			incproc("Indenizacoes ..." +(cTmpAlias)->zb_codigo )

			sLin := StrZero(Val((cTmpAlias)->ZB_CLIENTE),8) //Codigo do Cliente
			sLin += StrZero(Val((cTmpAlias)->ZB_CODIGO),6)  //Codigo de Indenizacao
			sLin += (cTmpAlias)->ZB_DATA                    //Data da Indenizacao
			sLin += StrZero((cTmpAlias)->ZB_TOTAL * 100,9)  //Valor da Indenizacao
			sLin += StrZero((cTmpAlias)->ZB_SALDO * 100,9)  //Saldo da Indenizacao
			sLin += "V"                                     //Tipo da Indenizacao (V=Valor,P=Produto)
			sLin += (cTmpAlias)->ZB_SITUA                   //Situacao
			//sLin += dDtSitu									//Data ˙ltima alteraÁ„o - 20180125
			sLin += CRLF                                    //Quebra de linha e retorno do carro

			fwrite(nHdl,sLin,Len(sLin))

			(cTmpAlias)->(DbSkip())
		End Do

		(cTmpAlias)->(DbCloseArea())
		RestArea(_aArea)

		fclose(nHdl)


		Return


//IndenizaÁıes Itens
Static Function exindpr(_cVendedor)


	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDPR.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SZC.ZC_PRODUTO, "
	_sQuery += "       SZC.ZC_QUANT, "
	_sQuery += "       SZC.ZC_TOTAL, "
	_sQuery += "       SZC.ZC_VLRUNI, SZC.ZC_SBMOTIN ,SZC.ZC_MOTIND "
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SZC")+" SZC, "
	_sQuery += "       "+RetSqlName("SZ4")+" SZ4, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SZC.ZC_CODIGO    = SZB.ZB_CODIGO "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xfilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xfilial("SA1")+"' "
	_sQuery += "   AND SZC.ZC_FILIAL  = '"+xfilial("SZC")+"' "
	_sQuery += "   AND SZ4.Z4_FILIAL  = '"+xfilial("SZ4")+"' "
	_sQuery += "   AND SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZC.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ4.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZB.ZB_SITUA  <= '12' "// em aberto ou pagas.
	_sQuery += "   AND SZB.ZB_DATA >= '20150101' "
	_sQuery += "   AND SZ4.Z4_COD = SZC.ZC_MOTIND
	_sQuery += " ORDER BY SZB.ZB_CODIGO "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Itens Indenizacoes ..." +(cTmpAlias)->zb_codigo )

		sLin := StrZero(Val((cTmpAlias)->ZB_CODIGO),6)  //Codigo de Indenizacao
		sLin += LEFT(ProdToPalm((cTmpAlias)->ZC_PRODUTO),8) //Codigo Produto
		sLin += StrZero((cTmpAlias)->ZC_QUANT * 100,12)  //Quantidade
		sLin += StrZero((cTmpAlias)->ZC_VLRUNI * 100,5)  //PreÁo
		sLin += (cTmpAlias)->ZC_MOTIND   				// Motivo
		sLin += (cTmpAlias)->ZC_SBMOTIN   				//Sub Motivo
		sLin += CRLF                                   //Quebra de linha e retorno do carro


		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return



Static Function exindpa(_cVendedor) //IndenizaÁıes Pagas

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDPA.TXT',0)
	Local _cDescri   :=""


	_sQuery := ""
	_sQuery := "SELECT SZD.ZD_CLIENTE, "
	_sQuery += "       SZD.ZD_LOJA, "
	_sQuery += "       SZD.ZD_NUMNF, "
	_sQuery += "       SZD.ZD_EMINF, "
	_sQuery += "       SZD.ZD_DTPGIND, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SZD.ZD_CODIGO, "
	_sQuery += "       SZD.ZD_TIPOPES, "
	_sQuery += "       SZD.ZD_TIPO, "
	_sQuery += "       SZD.ZD_CPF, "
	_sQuery += "       SZD.ZD_AGENCIA, "
	_sQuery += "       SZD.ZD_CONTA, "
	_sQuery += "       SZD.ZD_BCO, "  // 20140912 - adicionado o campo de banco
	_sQuery += "       SZD.ZD_VALOR AS VALOR "
	_sQuery += "  FROM "+RetSqlName("SZD")+" SZD, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZD.ZD_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZD.ZD_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SA1.A1_VEND    = '"+_cVendedor+"' "
	_sQuery += "   AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZD.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZD.ZD_DATA >= '20130101' "
	_sQuery += " ORDER BY SZD.ZD_CODIGO "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Indenizacoes Pagas ..."+(cTmpAlias)->zd_codigo)

		_cDescri := ""


		If !Empty((cTmpAlias)->ZD_NUMNF)
			_cDescri += "Nota fiscal: "+alltrim((cTmpAlias)->ZD_NUMNF)+" |"
		Endif

		If !Empty((cTmpAlias)->ZD_EMINF)
			_cDescri += "Emissao NF: "+DTOC(STOD((cTmpAlias)->ZD_EMINF))+" |"
		Endif

		If !Empty((cTmpAlias)->ZD_TIPO)
			_cDescri += Alltrim(FBuscaCpo("SX5",1,xFilial("SX5")+"Z1"+(cTmpAlias)->ZD_TIPO,"X5_DESCRI")) +" |"
		Endif

		If !Empty((cTmpAlias)->ZD_TIPOPES) .and. !Empty((cTmpAlias)->ZD_CPF)
			_cDescri += "Pessoa: "+alltrim((cTmpAlias)->ZD_TIPOPES) + " " + alltrim((cTmpAlias)->ZD_CPF) + " |"
		Endif

		If !Empty((cTmpAlias)->ZD_AGENCIA)
			_cDescri += "Banco: "+Alltrim((cTmpAlias)->ZD_BCO) + " Agencia: "+Alltrim((cTmpAlias)->ZD_AGENCIA) + " Conta: "+Alltrim((cTmpAlias)->ZD_CONTA) + "|"
		Endif

		//20180125 - Inclus„o do valor no campo livre
		If (cTmpAlias)->VALOR > 0
			_cDescri += "Valor: "+Alltrim(CValtoChar((cTmpAlias)->VALOR)) + " |"
		Endif

		_cDescri := PADR(Left(_cDescri,400),400) // tamanho do campo

		sLin := StrZero(Val((cTmpAlias)->ZD_CODIGO),6)  //Codigo de Indenizacao
		sLin += (cTmpAlias)->ZD_DTPGIND                 //Data da Indenizacao
		sLin += _cDescri 								//Descricao
		sLin += CRLF 	                                //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)



Return


Static Function exindsi(_cVendedor) //SituaÁıes

	Local _sQuery    := ""
	Local sLin       := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDSI.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SX5.X5_CHAVE, "
	_sQuery += "       SX5.X5_DESCRI "
	_sQuery += " FROM "+RetSqlName("SX5")+" SX5 "
	_sQuery += "WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' "
	_sQuery += "  AND SX5.D_E_L_E_T_ = '' "
	_sQuery += "  AND SX5.X5_TABELA  = 'XV' "
	_sQuery += "ORDER BY SX5.X5_CHAVE "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		incproc("Exportando SituaÁıes..."+(cTmpAlias)->X5_DESCRI)

		sLin := ALLTRIM((cTmpAlias)->X5_CHAVE)  //CODIGO DO STATUS
		sLin += LEFT((cTmpAlias)->X5_DESCRI,40) //DESCRICAO DO STATUS
		sLin += IIF(ALLTRIM((cTmpAlias)->X5_CHAVE) <= "11","A","P")
		sLin += CRLF

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)


Return

Static Function exindmo(_cVendedor) //Motivos


	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDMO.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT SZ4.Z4_COD, "
	_sQuery += "       SZ4.Z4_DESCRI, "
	_sQuery += "       SZ4.Z4_OBRATIV "
	_sQuery += "  FROM "+RetSqlName("SZ4")+" SZ4 "
	_sQuery += " WHERE SZ4.Z4_FILIAL  = '"+xFilial("SZ4")+"' "
	_sQuery += "   AND SZ4.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZ4.Z4_BLOQ <>  'S' "
	_sQuery += "   AND SZ4.Z4_ENVVEND <>  'N' "
	_sQuery += " ORDER BY SZ4.Z4_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		Incproc("Salvando Motivos de indenizacao... " +(cTmpAlias)->z4_cod )

		sLin := StrZero(VAL((cTmpAlias)->Z4_COD),3) //Codigo do Motivo de Indenizacao
		sLin += LEFT((cTmpAlias)->Z4_DESCRI,40)     //Descricao do Motivo de Indenizacao
		sLin += (cTmpAlias)->Z4_OBRATIV             //Obriga Ativo (S=Sim,N=Nao)
		sLin += CRLF                               //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)



Return

Static Function exindms(_cVendedor) //SubMotivos

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDMS.TXT',0)

	_sQuery := ""
	_sQuery := "SELECT ZZO.ZZO_CODMOT, "
	_sQuery += "       ZZO.ZZO_SUBMOT, "
	_sQuery += "       ZZO.ZZO_DESCRI "
	_sQuery += "  FROM "+RetSqlName("ZZO")+" ZZO "
	_sQuery += " WHERE ZZO.ZZO_FILIAL  = '"+xFilial("ZZO")+"' "
	_sQuery += "   AND ZZO.D_E_L_E_T_ = '' "
	_sQuery += " ORDER BY ZZO.ZZO_CODMOT,ZZO.ZZO_SUBMOT "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		Incproc("Salvando Sub Motivos de indenizacao... " +(cTmpAlias)->ZZO_CODMOT )

		sLin := StrZero(VAL((cTmpAlias)->ZZO_CODMOT),3) //Codigo do Motivo de Indenizacao
		sLin += StrZero(VAL((cTmpAlias)->ZZO_SUBMOT),3) //Sub da Motivo de Indenizacao
		sLin += LEFT((cTmpAlias)->ZZO_DESCRI,40)     //Descricao do Motivo de Indenizacao
		sLin += CRLF                               //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)


Return

Static Function exindos(_cVendedor) //Ordem de ServiÁo


	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local nHdl       := _fCreate(_sLocDef+'INDOS.TXT',0)

	_sQuery := ""
	_sQuery := "select TJ_TERMINO, "
	_sQuery += "       STJ.TJ_SITPALM,"
	_sQuery += "       SA1.A1_VEND,"
	_sQuery += "       STJ.TJ_ORDEM, "
	_sQuery += "       STJ.TJ_CODBEM , "
	_sQuery += "       STJ.TJ_CLIENTE,"
	_sQuery += "        STJ.TJ_DTORIGI,"
	_sQuery += "        STJ.TJ_APROPRI, "
	_sQuery += "       STJ.TJ_DTMRFIM,"
	_sQuery += "       STJ.TJ_STASSIS,"
	_sQuery += "       STJ.R_E_C_N_O_ Recno "
	_sQuery += "       from "+RetSqlName("STJ")+" STJ, "+RetSqlName("SA1")+" SA1 "
	_sQuery += "       where  STJ.D_E_L_E_T_ = '' "
	_sQuery += "       and SA1.D_E_L_E_T_ = ''  "
	_sQuery += "       and SA1.A1_COD = STJ.TJ_CLIENTE "
	_sQuery += "       and SA1.A1_LOJA = STJ.TJ_LOJA "
	_sQuery += "       and STJ.TJ_DTORIGI >= '"+DTOS(DDatabase-30)+"'"//apenas aberta nos ultimos 30 dias
	//_sQuery += "       and (STJ.TJ_TERMINO = 'N'  and TJ_SITPALM = 'A') "
	_sQuery += "       and SA1.A1_VEND = '"+_cVendedor+"' "
	_sQuery += "       order by TJ_ORDEM  "


	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		Incproc("Salvando Motivos de indenizacao... "  )

		sLin += StrZero(VAL((cTmpAlias)->TJ_ORDEM),6)
		sLin += StrZero(VAL((cTmpAlias)->TJ_CODBEM),7)  //,9  // -- DWT Luciano 20221222
		sLin += StrZero(VAL((cTmpAlias)->TJ_CLIENTE),8)

		DbSelectArea("STJ")
		STJ->(DbgoTo((cTmpAlias)->Recno))

		_cStatsOS := IIF((cTmpAlias)->TJ_SITPALM='A','Aberto','Realizada')

		_cObs := STJ->TJ_OBSERVA

		If AT(chr(13)+chr(10),_cObs) > 0
			_cObs:=STRTRAN(_cObs,chr(13)+chr(10),' | ')
		Endif

		If AT(chr(10),_cObs) > 0
			_cObs:=STRTRAN(_cObs,chr(10),' | ')
		Endif

		sLin += PADR(LEFT(_cObs,200),200)
		sLin += (cTmpAlias)->TJ_DTORIGI
		sLin += (cTmpAlias)->TJ_DTMRFIM
		sLin += PADR(_cStatsOS,20)
		sLin += CRLF                               //Quebra de linha e retorno do carro

		fwrite(nHdl,sLin,Len(sLin))

		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

Static Function exgeolocal(_cVendedor)
	//20180320 - Arquivo com a GeocalizaÁ„o de clientes
	Local sLin		:= ""
	Local cQuery	:= ""
	Local _aArea	:= GetArea()
	Local cAliasTMP	:= GetNextAlias()
	Local nHdl		:= _fCreate(_sLocDef+'GEO.TXT',0)

	If _cVendedor != NIL

		cQuery := " "
		cQuery := "SELECT A1_COD, A1_LATIVEN, A1_LONGVEN "
		cQuery += "FROM " + RetSqlName("SA1") + " "
		cQuery += "WHERE D_E_L_E_T_  = '' "
		cQuery += "  AND A1_MSBLQL = '2' "
		cQuery += "  AND (A1_LATIVEN = '' AND A1_LONGVEN = '') "
		cQuery += "  AND A1_VEND = '"+_cVendedor+"' "
		cQuery += "ORDER BY A1_COD "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)
		Do While !(cAliasTMP)->(EOF())

			Incproc("Processando geolocalizaÁ„o cliente ..." +(cAliasTMP)->A1_COD )

			sLin := StrZero(VAL((cAliasTMP)->A1_COD),8)					//Codigo do cliente
			sLin += Space(10) //sLin += StrTran(CValtoChar((cAliasTMP)->A1_LATIVEN),",","")	//Latitude
			sLin += Space(10) //sLin += StrTran(CValtoChar((cAliasTMP)->A1_LONGVEN),",","")	//Longitude
			sLin += CRLF												//Quebra de linha

			fwrite(nHdl,sLin,Len(sLin))

			(cAliasTMP)->(DbSkip())
		End Do
		(cAliasTMP)->(DbCloseArea())
		RestArea(_aArea)
	EndIf
	fclose(nHdl)

Return

//20180327
Static Function exQtdprocli()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _aArea     := GetArea()
	Local cAliasTMP  := GetNextAlias()
	Local cAliasTMP1
	Local nHdl       := _fCreate(_sLocDef+'PRODM.TXT',0)


	//Busca restriÁıes Prod x Cli v·lidas
	cQuery := " "
	cQuery += " SELECT * FROM " + RetSQLName("ZZQ") + " "
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND '" + DToS(DDATABASE) + "' BETWEEN ZZQ_DTINI AND ZZQ_DTFIM"
	cQuery += " ORDER BY ZZQ_COD "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)
	Do While !(cAliasTMP)->(EOF())
		cAliasTMP1 := GetNextAlias()

		//Verifica os produtos a serem vendidos
		cQry := " "
		_cWhere := " "
		_cWhere += "   AND ZZQ_COD = '" + (cAliasTMP)->ZZQ_COD + "' " + CRLF

		If Alltrim( (cAliasTMP)->ZZQ_CODCLI ) != ""
			_cWhere += "   AND A1_COD = '" + (cAliasTMP)->ZZQ_CODCLI + "' " + CRLF
			_cWhere += "   AND A1_LOJA = '" + (cAliasTMP)->ZZQ_LOJCLI + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_SEGMEN ) != ""
			_cWhere += "   AND A1_WTIPNEG = '" + (cAliasTMP)->ZZQ_SEGMEN + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_TPNEG ) != ""
			_cWhere += "   AND A1_CANAL = '" + (cAliasTMP)->ZZQ_TPNEG + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_GRPVEN ) != ""
			_cWhere += "   AND A1_GRPVEN = '" + (cAliasTMP)->ZZQ_GRPVEN + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_GRPECO ) != ""
			_cWhere += "   AND A1_CODECO = '" + (cAliasTMP)->ZZQ_GRPECO + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_POTEN ) != ""
			_cWhere += "   AND A1_KNVPOTE IN " + FormatIN(AllTrim((cAliasTMP)->ZZQ_POTEN),";") + " " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_CANAL ) != ""
			_cWhere += "   AND A1_CODCAN = '" + (cAliasTMP)->ZZQ_CANAL + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZQ_WCLASV ) != ""
			_cWhere += "   AND A1_WCLASVI = '"+(cAliasTMP)->ZZQ_WCLASV +"'" + CRLF
		Endif
		if Alltrim( (cAliasTMP)->ZZQ_CLIESP ) != ""
			_cWhere += "   AND A1_COD IN " + FormatIN(AllTrim((cAliasTMP)->ZZQ_CLIESP),";") + " " + CRLF
		Endif

		If Alltrim( (cAliasTMP)->ZZQ_SUBGRP ) != "" .OR. Alltrim( (cAliasTMP)->ZZQ_GRUPO ) != "" .OR. Alltrim( (cAliasTMP)->ZZQ_PRODVE ) != ""

			cQry += " SELECT A1_COD 'CLIENTE', B1_COD 'PROD', ZZQ_QTDE 'QTDE' "
			cQry += " FROM " + RetSQLName("ZZQ") + " ZZQ, " + RetSQlName("SA1") + " SA1, " + RetSQLName("SB1") + " SB1 " + CRLF
			cQry += " WHERE ZZQ.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' "
			cQry += _cWhere
			If Alltrim( (cAliasTMP)->ZZQ_SUBGRP ) != ""
				cQry += "   AND B1_SUBGPO = '"+(cAliasTMP)->ZZQ_SUBGRP+"'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_GRUPO ) != ""
				cQry += "   AND B1_GRUPO = '"+(cAliasTMP)->ZZQ_GRUPO+"'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZQ_PRODVE ) != ""
				cQry += "   AND B1_COD IN "+formatIN(AllTrim((cAliasTMP)->ZZQ_PRODVE),";")+" " + CRLF
			Endif
			cQry += "   AND B1_MSBLQL <> '1' " + CRLF
		EndIf

		If len(cQry) > 1
			cQry += " UNION ALL " + CRLF
		EndIf

		cQry += " SELECT A1_COD 'CLIENTE', ZZR_CODPRO 'PROD', ZZR_QTDE 'QTDE' FROM " + RetSQLName("ZZQ") + " ZZQ " + CRLF
		cQry += " INNER JOIN " + RetSQLName("ZZR") + " ZZR ON ZZR_COD = ZZQ_COD " + CRLF
		cQry += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD = ZZR_CODPRO, " + RetSQLName("SA1") + " SA1 " + CRLF
		cQry += " WHERE ZZQ.D_E_L_E_T_ = '' AND ZZR.D_E_L_E_T_ = '' " + CRLF
		cQry += "   AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF

		cQry += _cWhere
		cQry += "   AND B1_MSBLQL <> '1' " + CRLF

		cQry += " ORDER BY PROD, CLIENTE " + CRLF

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAliasTMP1,.F.,.T.)
		DbSelectArea(cAliasTMP1)

		While !(cAliasTMP1)->(EOF()) // produtos a serem bonificados

			Incproc("Restricoes qtd Produto X Cliente... " + (cAliasTMP)->ZZQ_COD)

			sLin := StrZero(VAL((cAliasTMP1)->CLIENTE),8)		//Codigo do cliente
			sLin += StrZero(VAL((cAliasTMP1)->PROD),8)	//Qtd de venda para cada bonificacao
			sLin += StrZero((cAliasTMP1)->QTDE, 8)	//Qtd bonificacao para cada venda	//20180906 - Ajustado o tamanho da linha
			sLin += CRLF
			fwrite(nHdl,sLin,Len(sLin))

			(cAliasTMP1)->(DbSkip())
		Enddo
		(cAliasTMP1)->(DbCloseArea())

		(cAliasTMP)->(DbSkip())
	EndDo

	(cAliasTMP)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)

Return

//20180418
Static Function exProdxCli()

	Local sLin		:= ""
	Local sLin2		:= ""
	Local _sQuery	:= ""
	Local _aArea	:= GetArea()
	Local cAliasTMP	:= GetNextAlias()
	Local cAliasTMP1
	Local nHdl		:= _fCreate(_sLocDef+'RESCL.TXT',0)
	Local nHdl2		:= _fCreate(_sLocDef+'RESPR.TXT',0)
	Local cCliAnt	:= ""
	Local cProdAnt	:= ""

	//Busca restriÁıes Prod x Cli v·lidas
	cQuery := " "
	cQuery += " SELECT * FROM " + RetSQLName("ZZS") + " "
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND '" + DToS(DDATABASE) + "' BETWEEN ZZS_DTINI AND ZZS_DTFIM"
	cQuery += " ORDER BY ZZS_COD "

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTMP,.F.,.T.)
	Do While !(cAliasTMP)->(EOF())
		cAliasTMP1 := GetNextAlias()

		//Verifica os produtos a serem vendidos
		cQry := " "
		_cWhere := " "
		_cWhere += "   AND ZZS_COD = '" + (cAliasTMP)->ZZS_COD + "' " + CRLF

		If Alltrim( (cAliasTMP)->ZZS_CODCLI ) != ""
			_cWhere += "   AND A1_COD = '" + (cAliasTMP)->ZZS_CODCLI + "' " + CRLF
			_cWhere += "   AND A1_LOJA = '" + (cAliasTMP)->ZZS_LOJCLI + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_SEGMEN ) != ""
			_cWhere += "   AND A1_WTIPNEG = '" + (cAliasTMP)->ZZS_SEGMEN + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_TPNEG ) != ""
			_cWhere += "   AND A1_CANAL = '" + (cAliasTMP)->ZZS_TPNEG + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_GRPVEN ) != ""
			_cWhere += "   AND A1_GRPVEN = '" + (cAliasTMP)->ZZS_GRPVEN + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_GRPECO ) != ""
			_cWhere += "   AND A1_CODECO = '" + (cAliasTMP)->ZZS_GRPECO + "' " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_POTEN ) != ""
			_cWhere += "   AND A1_KNVPOTE IN " + FormatIN(AllTrim((cAliasTMP)->ZZS_POTEN),";") + " " + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_CANAL ) != ""
			_cWhere += "   AND A1_CODCAN = '" + (cAliasTMP)->ZZS_CANAL + "'" + CRLF
		Endif
		If Alltrim( (cAliasTMP)->ZZS_WCLASV ) != ""
			_cWhere += "   AND A1_WCLASVI = '"+(cAliasTMP)->ZZS_WCLASV +"'" + CRLF
		Endif
		if Alltrim( (cAliasTMP)->ZZS_CLIESP ) != ""
			_cWhere += "   AND A1_COD IN " + FormatIN(AllTrim((cAliasTMP)->ZZS_CLIESP),";") + " " + CRLF
		Endif

		If Alltrim( (cAliasTMP)->ZZS_SUBGRP ) != "" .OR. Alltrim( (cAliasTMP)->ZZS_GRUPO ) != "" .OR. Alltrim( (cAliasTMP)->ZZS_PRODVE ) != ""

			cQry += " SELECT A1_COD 'CLIENTE', B1_COD 'PROD' " + CRLF
			cQry += " FROM " + RetSQLName("ZZS") + " ZZS, " + RetSQlName("SA1") + " SA1, " + RetSQLName("SB1") + " SB1 " + CRLF
			cQry += " WHERE ZZS.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF
			cQry += _cWhere
			If Alltrim( (cAliasTMP)->ZZS_SUBGRP ) != ""
				cQry += "   AND B1_SUBGPO = '"+(cAliasTMP)->ZZS_SUBGRP+"'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_GRUPO ) != ""
				cQry += "   AND B1_GRUPO = '"+(cAliasTMP)->ZZS_GRUPO+"'" + CRLF
			Endif
			If Alltrim( (cAliasTMP)->ZZS_PRODVE ) != ""
				cQry += "   AND B1_COD IN "+formatIN(AllTrim((cAliasTMP)->ZZS_PRODVE),";")+" " + CRLF
			Endif
		EndIf

		If len(cQry) > 1
			cQry += " UNION ALL " + CRLF
		EndIf

		cQry += " SELECT A1_COD 'CLIENTE', ZZT_CODPRO 'PROD' FROM " + RetSQLName("ZZS") + " ZZS " + CRLF
		cQry += " INNER JOIN " + RetSQLName("ZZT") + " ZZT ON ZZT_COD = ZZT_COD " + CRLF
		cQry += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD = ZZT_CODPRO, " + RetSQLName("SA1") + " SA1 " + CRLF
		cQry += " WHERE ZZS.D_E_L_E_T_ = '' AND ZZT.D_E_L_E_T_ = '' " + CRLF
		cQry += "   AND SA1.D_E_L_E_T_ = '' AND SB1.D_E_L_E_T_ = '' " + CRLF

		cQry += _cWhere
		cQry += "   AND B1_MSBLQL <> '1' " + CRLF

		cQry += " ORDER BY PROD, CLIENTE " + CRLF

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAliasTMP1,.F.,.T.)
		DbSelectArea(cAliasTMP1)

		While !(cAliasTMP1)->(EOF()) // produtos a serem restringidos

			Incproc("Restricoes Venda Produto X Cliente... " + (cAliasTMP)->ZZS_COD)

			If cCliAnt <> (cAliasTMP1)->CLIENTE //20180906 - IncluÌda validaÁ„o para n„o haver duplicidade nos arquivos
				sLin := StrZero(VAL((cAliasTMP)->ZZS_COD),10)	//Codigo da RestriÁ„o
				sLin += StrZero(VAL((cAliasTMP1)->CLIENTE),8)	//Codigo do cliente
				sLin += CRLF
				fwrite(nHdl,sLin,Len(sLin))
			EndIf

			If cProdAnt <> (cAliasTMP1)->PROD //20180906 - IncluÌda validaÁ„o para n„o haver duplicidade nos arquivos
				sLin2 := StrZero(VAL((cAliasTMP)->ZZS_COD),10)	//Codigo da RestriÁ„o
				sLin2 += StrZero(VAL((cAliasTMP1)->PROD),8)		//Qtd de venda para cada bonificacao
				sLin2 += CRLF
				fwrite(nHdl2,sLin2,Len(sLin2))
			EndIf

			cCliAnt	:= (cAliasTMP1)->CLIENTE
			cProdAnt:= (cAliasTMP1)->PROD

			(cAliasTMP1)->(DbSkip())
		Enddo
		(cAliasTMP1)->(DbCloseArea())

		(cAliasTMP)->(DbSkip())
	EndDo

	(cAliasTMP)->(DbCloseArea())
	RestArea(_aArea)

	fclose(nHdl)
	fclose(nHdl2)

Return


Static Function GeraEstAdic ()

	Local sLin       := ""
	Local _sQuery    := ""
	Local _nOpc      := 0
	Local _nSaldo    := 0.00
	Local _sLin      := ""
	Local _aArea     := GetArea()
	Local cTmpAlias  := GetNextAlias()
	Local oOk 	     := LoadBitmap(GetResources(), "LBOK")
	Local oNo 	     := LoadBitmap(GetResources(), "LBNO")
	Local oTimer
	Local nTimeOut   := 20*1000 //em segundos
	Local nHdl       := 0

	Local aEstoque    := {}


	Private _oDlgT
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.
	Private INCLUI := .F.
	Private ALTERA := .F.
	Private DELETA := .F.

	// Privates das ListBoxes
	Private aListBox1 := {}
	Private oListBoxT

	//Aadd(aListBox1,{.F.,"Codigo","DescriÁ„o"})

	//BUSCA TODOS OS PRODUTOS
	_sQuery := ""
	_sQuery := " SELECT SB1.B1_COD, "
	_sQuery += "        SB1.B1_DESC "
	_sQuery += "   FROM "+RetSqlName("SB1")+" SB1 "
	_sQuery += "  WHERE SB1.D_E_L_E_T_ = '' "
	_sQuery += "    AND SB1.B1_FILIAL  = '"+xFilial("SB1")+"' "
	If !(lCheckBx21)
		// Exporta produtos inativos = "N"
		_sQuery += "   AND   SB1.B1_ATIVO   <> 'N' "
	EndIf
	_sQuery += "    AND SB1.B1_MSBLQL <> '1' "
	_sQuery += "    AND SB1.B1_GRUPO  IN ('0001','0002','0003','0004','0005','0006','0007') "
	_sQuery += " ORDER BY SB1.B1_COD "
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())
		//AADD(aListBox1, {.F., ALLTRIM((cTmpAlias)->B1_COD), ALLTRIM((cTmpAlias)->B1_DESC), 0})
		AADD(aListBox1, {.F., (cTmpAlias)->B1_COD, (cTmpAlias)->B1_DESC, 0})
		(cTmpAlias)->(DbSkip())
	EndDo
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	//MONTA A TELA PARA A SELE«√O DOS PRODUTOS
	DEFINE MSDIALOG _oDlgT TITLE "Estoque Adicional de Produtos" FROM 264,382 TO 643,1051 PIXEL
	@ 178,247 Button "Cancelar" Size 037,012 Action(_nOpc := 2, _oDlgT:End()) PIXEL OF _oDlgT
	@ 178,292 Button "OK"       Size 037,012 Action(_nOpc := 1, _oDlgT:End()) PIXEL OF _oDlgT
	@ 003,004 ListBox oListBoxT Fields ;
		HEADER "","Codigo","DescriÁ„o", "Quantidade";
		Size 327,172 Of _oDlgT Pixel;
		ColSizes 20,80,10;
		On DBLCLICK ( MarkList() )

	//On DBLCLICK ( aListBox1[oListBoxT:nAt,1] := !(aListBox1[oListBoxT:nAt,1]), oListBoxT:Refresh() )

	oListBoxT:SetArray(aListBox1)
	oListBoxT:bLine := {||{If(aListBox1[oListBoxT:nAT,1],oOk,oNo),aListBox1[oListBoxT:nAT,02],aListBox1[oListBoxT:nAT,03],aListBox1[oListBoxT:nAT,04]}}
	//{ || {aListBox1[oListBoxT:nAT,1],aListBox1[oListBoxT:nAT,2]}}

	ACTIVATE MSDIALOG _oDlgT CENTERED

	//APOS A SELECAO DOS PRODUTOS GERA NO ARQUIVO PARA EXPORTACAO
	If _nOpc == 1

		//SO CRIA O ARQUIVO CASO O USUARIO NAO CANCELE A TELA DE SELECAO
		nHdl := _fCreate(_sLocDef+'ATUES.TXT',0)

		For x:=1 To Len(aListBox1)
			If (aListBox1[x,1])

				aADD(aEstoque, {DTOS(DDATABASE), ProdToPalm(ALLTRIM(aListBox1[x,2])), STRZERO(aListBox1[x,4],8)})

			EndIf
		Next x
	EndIf



Return aEstoque


Static Function MarkList()

	Local oOk 	     := LoadBitmap(GetResources(), "LBOK")
	Local oNo 	     := LoadBitmap(GetResources(), "LBNO")
	Local _nQuant := U__Get ("Quantidade:", ;
		"N", ;
		TamSX3 ("B2_QATU")[1], ;
		"@E 999,999,99", ;
		"", ;
		0	,;
		"Quantidade")

	aListBox1[oListBoxT:nAt,4] := _nQuant
	aListBox1[oListBoxT:nAt,1] := !(aListBox1[oListBoxT:nAt,1])

	oListBoxT:SetArray(aListBox1)
	oListBoxT:bLine := {||{If(aListBox1[oListBoxT:nAT,1],oOk,oNo),aListBox1[oListBoxT:nAT,02],aListBox1[oListBoxT:nAT,03],aListBox1[oListBoxT:nAT,04]}}


	oListBoxT:Refresh()


Return


Static Function SemMes(dDia)


	Local dPrimeira := LastDay(firstday(dDatabase),3) //20201228 - Marchi - FunÁ„o DATAVALIDA com problem. Trocada pela funÁ„o LastDay com parametro 3(retornar prÛximo dia ˙til). //DataValida(firstday(dDatabase))
	Local dSemana   := dPrimeira
	Local nContSem  := 0
	Local cSemAtu	:= retSem(dDia) //20180510
	Local nSemAtu	:= Val(substring(cSemAtu,At(":",cSemAtu)+1,2)) - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0) //20180510

	cSem 	:= retSem(dSemana) //20180510
	nSem	:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0) //20180510
	sem 	:= IIF((nSem%2 == 0),1,0) //20180510

	//While dSemana < dDia - 20180510
	While nSem <= nSemAtu .And. dSemana < dDia //20201228 - Marchi - Adicionada condiÁ„o .And. dSemana < dDia pois no final do ano dava bug por casua da virada do ano. Antes era apenas While nSem <= nSemAtu
		dSemana := dSemana + 7
		cSem 	:= retSem(dSemana)
		nSem	:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dDataBase), 4)+'0101'))==1, 1, 0)
		sem 	:= IIF((nSem%2 == 0),1,0)
		If nContSem > 3
			nContSem := 1
		Else
			nContSem += 1
		EndIf
	Enddo
//retsem(CTOD("01/12/2020"))
Return nContSem

Static Function PercPart(cGrpProd,cRota,nSald)
//20190214 - FunÁ„o para calcular o estoque por rota, com base em nova regra definida com base no percentual de participaÁ„o

	Local nPerc		:= 0
	Local nQtdDisp	:= 0
	/*20190816
	Do Case
		Case cGrpProd == "0001" //Impulse
		Do Case
			Case cRota == "002"
			nPerc := 5.56
			Case cRota == "003"
			nPerc := 5.77
			Case cRota == "004"
			nPerc := 6.06
			Case cRota == "005"
			nPerc := 5.28
			Case cRota == "006"
			nPerc := 6.50
			Case cRota == "007"
			nPerc := 4.41
			Case cRota == "008"
			nPerc := 5.36
			Case cRota == "009"
			nPerc := 5.51
			Case cRota == "010"
			nPerc := 5.27
			Case cRota == "011"
			nPerc := 5.06
			Case cRota == "012"
			nPerc := 4.65
			Case cRota == "013"
			nPerc := 5.38
			Case cRota == "014"
			nPerc := 5.69
			Case cRota == "015"
			nPerc := 6.42
			Case cRota == "016"
			nPerc := 1.12
			Case cRota == "017"
			nPerc := 1.06
			Case cRota == "018"
			nPerc := 4.16
			Case cRota == "019"
			nPerc := 5.14						
			Case cRota == "020"
			nPerc := 1.15
			Case cRota == "021"
			nPerc := 6.42
			Case cRota == "022"
			nPerc := 1.68
			Case cRota == "023"
			nPerc := 4.41											
		EndCase
		Case cGrpProd == "0002" //Take Home
		Do Case
			Case cRota == "002"
			nPerc := 2.27
			Case cRota == "003"
			nPerc := 2.28
			Case cRota == "004"
			nPerc := 2.43
			Case cRota == "005"
			nPerc := 2.24
			Case cRota == "006"
			nPerc := 3.36
			Case cRota == "007"
			nPerc := 2.35
			Case cRota == "008"
			nPerc := 2.05
			Case cRota == "009"
			nPerc := 3.39
			Case cRota == "010"
			nPerc := 2.98
			Case cRota == "011"
			nPerc := 2.06
			Case cRota == "012"
			nPerc := 4.01
			Case cRota == "013"
			nPerc := 3.96
			Case cRota == "014"
			nPerc := 3.04
			Case cRota == "015"
			nPerc := 3.88
			Case cRota == "016"
			nPerc := 13.77
			Case cRota == "017"
			nPerc := 9.79
			Case cRota == "018"
			nPerc := 2.76
			Case cRota == "019"
			nPerc := 2.66						
			Case cRota == "020"
			nPerc := 9.23
			Case cRota == "021"
			nPerc := 4.06
			Case cRota == "022"
			nPerc := 9.30
			Case cRota == "023"
			nPerc := 7.58											
		EndCase   
		Case cGrpProd == "0003" //Scooping
		Do Case
			Case cRota == "002"
			nPerc := 2.24
			Case cRota == "003"
			nPerc := 6.68
			Case cRota == "004"
			nPerc := 2.27
			Case cRota == "005"
			nPerc := 5.93
			Case cRota == "006"
			nPerc := 8.62
			Case cRota == "007"
			nPerc := 3.99
			Case cRota == "008"
			nPerc := 9.17
			Case cRota == "009"
			nPerc := 4.13
			Case cRota == "010"
			nPerc := 5.91
			Case cRota == "011"
			nPerc := 7.88
			Case cRota == "012"
			nPerc := 1.89
			Case cRota == "013"
			nPerc := 2.53
			Case cRota == "014"
			nPerc := 13.19
			Case cRota == "015"
			nPerc := 11.16
			Case cRota == "016"
			nPerc := 0
			Case cRota == "017"
			nPerc := 0.02
			Case cRota == "018"
			nPerc := 4.86
			Case cRota == "019"
			nPerc := 5.81						
			Case cRota == "020"
			nPerc := 0
			Case cRota == "021"
			nPerc := 2.43
			Case cRota == "022"
			nPerc := 0
			Case cRota == "023"
			nPerc := 0											
		EndCase   
	Endcase*/
	
	// Desativado para controlar percentual pela tabela ZZU
/*	Do Case
		Case cGrpProd == "0001" //Impulse
		Do Case
			Case cRota == "002"
			nPerc := 6.32
			Case cRota == "003"
			nPerc := 7.74
			Case cRota == "004"
			nPerc := 5.39
			Case cRota == "005"
			nPerc := 5.61
			Case cRota == "006"
			nPerc := 4.58
			Case cRota == "008"
			nPerc := 6.34
			Case cRota == "009"
			nPerc := 5.85
			Case cRota == "010"
			nPerc := 5.65
			Case cRota == "011"
			nPerc := 5.36
			Case cRota == "012"
			nPerc := 4.86
			Case cRota == "013"
			nPerc := 5.67
			Case cRota == "014"
			nPerc := 6.81
			Case cRota == "015"
			nPerc := 4.56
			Case cRota == "016"
			nPerc := 1.76
			Case cRota == "017"
			nPerc := 1.18
			Case cRota == "018"
			nPerc := 4.74
			Case cRota == "019"
			nPerc := 6.27						
			Case cRota == "020"
			nPerc := 3.6
			Case cRota == "021"
			nPerc := 5.83
			Case cRota == "022"
			nPerc := 1.86										
		EndCase
		Case cGrpProd == "0002" //Take Home
		Do Case
			Case cRota == "002"
			nPerc := 3.55
			Case cRota == "003"
			nPerc := 3.45
			Case cRota == "004"
			nPerc := 2.92
			Case cRota == "005"
			nPerc := 2.73
			Case cRota == "006"
			nPerc := 4.51
			Case cRota == "008"
			nPerc := 2.52
			Case cRota == "009"
			nPerc := 3.71
			Case cRota == "010"
			nPerc := 3.61
			Case cRota == "011"
			nPerc := 2.65
			Case cRota == "012"
			nPerc := 4.77
			Case cRota == "013"
			nPerc := 4.54
			Case cRota == "014"
			nPerc := 4.43
			Case cRota == "015"
			nPerc := 4.94
			Case cRota == "016"
			nPerc := 13.19
			Case cRota == "017"
			nPerc := 10.53
			Case cRota == "018"
			nPerc := 3.37
			Case cRota == "019"
			nPerc := 4.9					
			Case cRota == "020"
			nPerc := 5.83
			Case cRota == "021"
			nPerc := 4.07
			Case cRota == "022"
			nPerc := 9.68											
		EndCase   
		Case cGrpProd == "0003" //Scooping
		Do Case
			Case cRota == "002"
			nPerc := 4.55
			Case cRota == "003"
			nPerc := 7.07
			Case cRota == "004"
			nPerc := 1.59
			Case cRota == "005"
			nPerc := 5.45
			Case cRota == "006"
			nPerc := 5.14
			Case cRota == "008"
			nPerc := 9.04
			Case cRota == "009"
			nPerc := 4.36
			Case cRota == "010"
			nPerc := 6.91
			Case cRota == "011"
			nPerc := 7.23
			Case cRota == "012"
			nPerc := 1.81
			Case cRota == "013"
			nPerc := 2.57
			Case cRota == "014"
			nPerc := 14.57
			Case cRota == "015"
			nPerc := 12.3
			Case cRota == "016"
			nPerc := 0.01
			Case cRota == "017"
			nPerc := 0.01
			Case cRota == "018"
			nPerc := 4.56
			Case cRota == "019"
			nPerc := 5.99						
			Case cRota == "020"
			nPerc := 4.16
			Case cRota == "021"
			nPerc := 2.68
			Case cRota == "022"
			nPerc := 0										
		EndCase   
	Endcase	*/

	//20190905 - Criado cadastro de percentuais, se encontrou n„o faz manual.
	_aAreaAtual := GetArea()	
	
	DbSelectArea("ZZU")
	DbSetOrder(1)
	If DbSeek(xFilial("ZZU")+cGrpProd+cRota)
		nPerc := ZZU->ZZU_PERC
	EndIf
	
	RestArea(_aAreaAtual)
	
	
	If nPerc > 0
		 
		 //20221208 - Saldo menos o disponibilizado para o b2b
		_nPEnvEstq  := 100 - SuperGetMV("DW_B2BPSLD", .F., 0) 
		If cGrpProd <> '0004'
			nSald := NoRound(nSald * (_nPEnvEstq / 100),0)
		Endif

		nQtdDisp := Round(((nPerc * nSald)/100),2)
	EndIf

Return nQtdDisp
