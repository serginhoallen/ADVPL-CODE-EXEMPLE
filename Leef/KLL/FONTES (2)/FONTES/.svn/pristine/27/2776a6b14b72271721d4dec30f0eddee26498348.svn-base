#include 'protheus.ch'
		
#define MARK_SALDO     1
#define COD_PRODUTO    2
#define NOM_PRODUTO    3
#define COD_LOCAL      4
#define SALDO_SB2      5
#define SALDO_EMP      6
#define QTD_SEPARAR    7
#define QTD_JASEPAR    8
#define OP_SEP         9
#define KIT_SB1       10

#define QTD_ELEMENTOS 10   // quantidade de elementos do array

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLP510  ³ Autor ³ MARLLON               ³ Data ³29/04/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±                 
±±³Descricao ³ Movimentacao Multipla                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_KLLP510()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KLLP510()

	Local cPerg      := 'KLLP510B  '
	Local aProdutos  := Array(0)
	Local lImp       := .f.
	
	If Pergunte(cPerg)
							
		// retorna os produtos a serem separados
		aProdutos := MontaBrowse()

		// apresenta a interface
		If len(aProdutos) > 0
			lImp := SelProdutos( @aProdutos )
    	Endif
    	
		// processa a separacao
		If lImp
			Processa({|| R510Gera( aProdutos ), "Aguarde, Separando produtos..."})
		Endif
				
	EndIf	
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    MontaBrowse   Autor ³Marllon               ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaBrowse()

	Local aList	    := {}
	Local nSldDist  := 0
	
	BeginSql Alias 'SD4TMP'

		COLUMN D4_DTVALID AS DATE

		select * 
		from %Table:SD4% SD4
		where 
		    D4_FILIAL = %xFilial:SD4%
		and D4_OP = %exp:MV_PAR01%
		and SD4.%notdel%
		ORDER BY D4_COD

	EndSql	

	While SD4TMP->(! EoF())

		// posicionamentos
		SB1->( dbSeek(xFilial('SB1')+SD4TMP->D4_COD) )
		SB2->( dbSeek(xFilial('SB2')+SD4TMP->D4_COD+MV_PAR04) )
		SC2->( dbSeek(xFilial('SC2')+SD4TMP->D4_OP) )

		// calcula a quantidade a ser separada
		lSaldo := .t.
		nQtdSep := MV_PAR02 * SD4TMP->D4_QTDEORI / SC2->C2_QUANT 
		
		// saldo disponivel
		nSldDist := SB2->( SaldoSB2() )

		// aqui devo subtrair o que ja foi separado para este insumo
		BeginSql Alias 'SD3TMP'
			select Sum(D3_QUANT) AS QTDSD3
			from %Table:SD3% SD3
			where 
			    D3_FILIAL = %xFilial:SD3%
			and D3_TM = %exp:MV_PAR03%
			and D3_LOCAL = %exp:MV_PAR04%
			and D3_COD = %exp:SD4TMP->D4_COD%
			and D3_OPSEP = %exp:MV_PAR01%
			and SD3.%notdel%
		EndSql	
		nQtdJaSep := SD3TMP->QTDSD3
		SD3TMP->(dbCloseArea())
		
		dbSelectArea("SD4TMP")

		// calcula o saldo do empenho a separar
		nSldEmp := SD4TMP->D4_QUANT - nQtdJaSep

		// validacao da separacao
		//If nQtdSep > SB2->B2_QATU .or. nQtdSep > nSldEmp
		If nQtdSep > nSldDist .or. nQtdSep > nSldEmp
			lSaldo := .f.
		EndIf

		// se nao tiver saldo de empenho
		If SD4TMP->D4_QUANT <= 0 .or. nQtdSep > SD4TMP->D4_QUANT
			lSaldo := .f.
		EndIf

		aAdd(aList, { lSaldo,;
		              SD4TMP->D4_COD,;
					  SB1->B1_DESC,;
					  MV_PAR04,;
					  nSldDist,;          // SB2->B2_QATU,;
					  nSldEmp,;
					  nQtdSep,;
					  nQtdJaSep,;
					  MV_PAR01,;
					  SB1->B1_KIT })
		dbSelectArea("SD4TMP")
		dbSkip()
		
	EndDo
	
	SD4TMP->(dbCloseArea())

Return(aList)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    SelProdutos Autor ³Marllon                 ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SelProdutos( aProdutos )

	Local oDlg
	Local oListBox 
	Local oCopia
	Local oOk 		:= LoadBitmap( GetResources(), "BR_VERDE" )
	Local oNo 		:= LoadBitmap( GetResources(), "BR_VERMELHO" )	
	Local nAt		:= 0
	Local nI        := 0
	Local nCol      := 0
	Local nColLst   := 0 	
	Local nCopia	:= 1
	Local bLinha	:= {||} 	
	Local lMark	    := .T.	
	Local lImp	    := .F.

	DEFINE MSDIALOG oDlg TITLE "Lista de Separação" FROM 000, 000 TO 460, 840 PIXEL
			
		@ 001,001 TO 039,300 OF oDlg PIXEL // Retangulo 
		@ 003,003 SAY "Num.OP"				SIZE 030,010 OF oDlg PIXEL
		@ 003,040 MSGET MV_PAR01	    	WHEN .F.  SIZE 050,007 OF oDlg PIXEL
		@ 003,120 SAY "T.M."				SIZE 030,010 OF oDlg PIXEL
		@ 003,150 MSGET MV_PAR03	    	WHEN .F.  SIZE 015,007 OF oDlg PIXEL

		@ 015,003 SAY "Quantidade"			SIZE 030,010 OF oDlg PIXEL
		@ 015,040 MSGET MV_PAR02	    	WHEN .F.  SIZE 050,007 OF oDlg PIXEL  PICTURE "@ER 999,999,999.99"
		@ 015,120 SAY "Armaz. Sep."			SIZE 030,010 OF oDlg PIXEL
		@ 015,150 MSGET MV_PAR04	    	WHEN .F.  SIZE 015,007 OF oDlg PIXEL
				
		@ 027,003 SAY "Serviço WMS"			SIZE 040,010 OF oDlg PIXEL
		@ 027,040 MSGET MV_PAR05	    	WHEN .F.  SIZE 080,007 OF oDlg PIXEL  
		@ 027,120 SAY "Endereço"			SIZE 030,010 OF oDlg PIXEL
		@ 027,150 MSGET MV_PAR06	    	WHEN .F.  SIZE 080,007 OF oDlg PIXEL
				
		@ 001,301 TO 014,400 OF oDlg PIXEL // Retangulo
		@ 003,315 BUTTON "Confirmar"			SIZE 035,010 ACTION ( IIF( TudoOk(@aProdutos),IIF( Iw_MSGBox("Confirma a separação?","ATENCAO","YESNO"),(lImp:=.T.,oDlg:End()),Nil ), Alert("Produto não selecionado.") ) ) OF oDlg PIXEL
		@ 003,355 BUTTON "Cancelar"				SIZE 035,010 ACTION ( lImp:=.F.,oDlg:End()) OF oDlg PIXEL

		@ 020,355 BUTTON "Legenda"				SIZE 035,010 ACTION ( Legenda() ) OF oDlg PIXEL

		@ 040,000	LISTBOX oListBox;
					FIELDS HEADER "", "Produto", "Descrição do Produto", "Local", "Sld Estoque", "Saldo Empenho", "Qtd a Separar", "Qtd Já Separada", "Kit", "OP Separação";
					SIZE 400,185 OF oDlg;       
					FIELDSIZES 10,40,100,020,040,040,040,040,100,100;
					PIXEL 
					//ON DbLCLICK ( lMark := Inverte( oListBox:nAt, @aProdutos ), oListBox:Refresh() )                       
		
		oListBox:SetArray( aProdutos )

		bLinha := {|| { Iif(aProdutos[oListBox:nAt,MARK_SALDO], oOk, oNo ),;
						aProdutos[oListBox:nAt,COD_PRODUTO],;
						aProdutos[oListBox:nAt,NOM_PRODUTO],;
						aProdutos[oListBox:nAt,COD_LOCAL],;
			            Transform(aProdutos[oListBox:nAt,SALDO_SB2], PESQPICT("SB2","B2_QATU")),;
		    	        Transform(aProdutos[oListBox:nAt,SALDO_EMP], PESQPICT("SD4","D4_QUANT")),;
		    	        Transform(aProdutos[oListBox:nAt,QTD_SEPARAR], PESQPICT("SD4","D4_QUANT")),;
		    	        Transform(aProdutos[oListBox:nAt,QTD_JASEPAR], PESQPICT("SD4","D4_QUANT")),;
				        aProdutos[oListBox:nAt,KIT_SB1],;
				        aProdutos[oListBox:nAt,OP_SEP] } }

		oListBox:bLine := @bLinha
								
	ACTIVATE MSDIALOG oDlg CENTERED

Return( lImp )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Inverte   ³ Autor ³Giovanni Melo          ³ Data ³ 26/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inverte a marcacao na listbox                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function Inverte(nMarca, aProdutos)

	aProdutos[nMarca,FLAG_MARK] := !aProdutos[nMarca,FLAG_MARK]

Return( aProdutos[nMarca,FLAG_MARK] )
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MarcaTodos³ Autor ³Giovanni Melo          ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Marca e desmarca os itens da listbox.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function MarcaTodos(lMark, aProdutos)

	Local nI := 0
	
	For nI := 1 To Len(aProdutos)

		aProdutos[nI,FLAG_MARK] := !lMark
	
	Next nI                     
	
	lMark := !lMark

Return
*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TudoOk    ³ Autor ³Giovanni Melo          ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se foi selecionado pelo menos um item.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TudoOk(aProdutos)

	Local lRet	:= .t.
	Local nI	:= 0
	
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R050Gera  ³ Autor ³Marllon                ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a separacao dos produtos                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R510Gera( aProdutos )

	Local aAuto   := Array(0)
	Local aCab    := {}
	Local aItem	  := {}
	Local cMsg	  := ""
	Local aMsg	  := {}
	Local nItem	  := 0
    Local cFim    := ""
	Local cInicio := TIME()


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conteudo array aProdutos    ³
	//³                             ³
	//³ aTransf[01] - FLAG          ³
	//³ aTransf[02] - Produto       ³
	//³ aTransf[03] - Descricao     ³
	//³ aTransf[04] - Local         ³
	//³ aTransf[05] - Saldo SB2     ³
	//³ aTransf[06] - Saldo EMP     ³
	//³ aTransf[07] - Qtd Separar   ³
	//³ aTransf[08] - Qtd Ja Separad³
	//³ aTransf[09] - OP Separacao  ³
	//³ aTransf[10] - Kit           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	// numero do documento
	dbSelectArea('SD3')
	
	cDocumento := Criavar("D3_DOC")
	cDocumento := IIF(Empty(cDocumento),GetSX8Num("SD3", "D3_DOC",,1),cDocumento)

	DBSelectArea("SD3")
	DBSetOrder(2) //D3_FILIAL+D3_DOC+D3_COD
	MsSeek(xFilial("SD3")+cDocumento)

	While Found()
		If ( __lSx8 )
			ConfirmSx8()
		EndIf
		// Se já existe essa numeração, deverá pegar um novo
		cDocumento := GetSX8Num("SD3", "D3_DOC",,1)
		MsSeek(xFilial("SD3")+cDocumento)
	EndDo
	
	// Monta o cabecalho da movimentacao interna
	aCab := { {"D3_TM",      MV_PAR03,	    	 NIL},;
			  {"D3_DOC",     cDocumento,         NIL},;
	          {"D3_EMISSAO", dDataBase,			 NIL} }
		
	For nItem := 1 To Len(aProdutos)

		// verifica se o produto pode ser movimentado
		If ! aProdutos[nItem,MARK_SALDO]
			Loop
		Endif

		// posicionamentos
		SB1->(dbSetOrder(1))	// B1_FILIAL+B1_COD
		SB1->( dbSeek(xFilial('SB1')+aProdutos[nItem,COD_PRODUTO]) )
	
		aAdd( aItem , { {"D3_COD",     aProdutos[nItem,COD_PRODUTO],		NIL},;
						{"D3_UM",      SB1->B1_UM,							NIL},;
						{"D3_QUANT",   aProdutos[nItem,QTD_SEPARAR],		NIL},;
						{"D3_LOCAL",   MV_PAR04,				 			NIL},;
						{"D3_OP",      MV_PAR01,				 			NIL},;
						{"D3_SERVIC",  Iif(SB1->B1_LOCALIZ == 'S', MV_PAR05, Space(Len(MV_PAR05))),			NIL},;
						{"D3_OPSEP",   aProdutos[nItem,OP_SEP],				NIL},;
						{"D3_KIT",     aProdutos[nItem,KIT_SB1],			NIL} } )
						
	Next
		
	If Len(aItem) > 1

		// gera a transferencia de local
		lAutoErrNoFile := .T.
		lMsErroAuto    := .F.
		lMSHelpAuto    := .F. // se igua a .T. nao aparecem os Avisos
			
		// executa o movimento interno
		//MSExecAuto({|x,y| MATA241(x,y)}, aCab, aItem)
		MATA241(aCab, aItem)
	
		If lMsErroAuto
			
			cMsg := "Erro. Verifique a mensagem abaixo:" + CRLF
				
			aMsg := GetAutoGRLog()
	
			aEval(aMsg,{|x| cMsg += x + CRLF })
				
		Else
				
			cMsg := "Documento gerado. Numero: " + cDocumento + CRLF
				
		EndIf
			
		cFim := TIME()
		cMsg += cInicio + CRLF
		cMsg += cFim	+ CRLF
		Aviso("Transferencia", cMsg, {"Ok"}, 3)

	Else
	
		Aviso("Transferencia", "Não há itens selecionados para transferência ou não há saldo de estoque disponivel.", {"Ok"}, 3)
	
	EndIf
			
Return



//----------------------------------------------------------------------------------------------------------
Static Function Legenda()

Private cPedido := "Legenda"

brwLegenda(cPedido,"Estoques",{{"BR_VERMELHO","Produto sem Saldo em Estoque"} ,;
							   {"BR_VERDE",   "Produto com Saldo em Estoque"}} )

Return(.T.)



//----------------------------------------------------------------------------------------------------------
User Function ValQtdC2()
Local lRet     := .t.
Local nSalOP   := 0

SC2->( dbSeek(xFilial('SC2')+MV_PAR01) )
nSalOP   := aSC2Sld()

If MV_PAR02 > nSalOp
	Msginfo('A Quantidade não pode ser maior que o Saldo da OP.')
	lRet := .f.
EndIf

Return(lRet)
