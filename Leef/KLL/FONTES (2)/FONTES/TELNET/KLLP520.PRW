#include 'protheus.ch'

#define FLAG_MARK      1
#define COD_PRODUTO    2
#define NOM_PRODUTO    3
#define COD_LOCAL      4
#define QTD_SALDO      5
#define COD_ENDORIG    6
#define COD_LOTECTL    7
#define COD_DESTINO    8
#define COD_RASTRO     9
#define DAT_VALIDADE   10
#define COD_QUANT      11
#define COD_ENDDEST    12

#define QTD_ELEMENTOS  12   // quantidade de elementos do array

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLP520  ³ Autor ³ MARLLON               ³ Data ³26/08/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transferencia de almoxarifado                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_KLLP520()                                                ³±±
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

User Function KLLP520()

	Local cPerg      := 'KLLP520   '
	Local aProdutos  := Array(0)
	Local lImp       := .f.
		
	If Pergunte(cPerg)
							
		// retorna os produtos a serem transferidos
		aProdutos := MontaBrowse()

		// marca os produtos a serem transferidos
		If len(aProdutos) > 0
			lImp := SelProdutos( @aProdutos )
    	Endif
    	
		// processa a transferencia
		If lImp
			Processa({|| R520Trans( aProdutos ), "Aguarde, Transferindo produtos..."})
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
	
	BeginSql Alias 'DBTMP'

		COLUMN D3_DTVALID AS DATE

		select * 
		from %Table:SD3% SD3
		where 
		    D3_FILIAL = %xFilial:SD3%
		and D3_DOC = %exp:MV_PAR01%
		and D3_TM < '500'
		and D3_ESTORNO <> 'S'
		and SD3.%notdel%
		ORDER BY D3_COD

	EndSql	

	While DBTMP->(! EoF())

		lFlag := .t.

		// posicionamentos
		SB1->( dbSeek(xFilial('SB1')+DBTMP->D3_COD) )

		// retorna saldo do endereco
		//SB2->( dbSeek(xFilial('SB2')+DBTMP->D3_COD+DBTMP->D3_LOCAL) )
		BeginSql Alias 'TMPSBF'
			select SUM(BF_QUANT) as QUANT_SBF, SUM(BF_EMPENHO) as EMP_SBF
			from %Table:SBF% SBF
			where 
			    BF_FILIAL = %xFilial:SD3%
			and BF_LOCAL = %exp:DBTMP->D3_LOCAL%
			and BF_LOCALIZ = %exp:DBTMP->D3_LOCALIZ%
			and BF_PRODUTO = %exp:DBTMP->D3_COD%
			and SBF.%notdel%
		EndSql	
	
		nSldSBF := TMPSBF->QUANT_SBF - TMPSBF->EMP_SBF
		TMPSBF->( dbCloseArea() )

		// testa se tem saldo no local origem para transferir
		nQtdSep := DBTMP->D3_QUANT
		If nQtdSep > nSldSBF
			lFlag := .f.
		EndIf

		aAdd(aList, { lFlag,;
					  DBTMP->D3_COD,;
					  SB1->B1_DESC,;
					  DBTMP->D3_LOCAL,;
					  nSldSBF,;
					  DBTMP->D3_LOCALIZ,;      // Endereco Origem
					  DBTMP->D3_LOTECTL,;
					  MV_PAR02,;               // ARMAZEM DESTINO
					  SB1->B1_RASTRO,;
					  DBTMP->D3_DTVALID,;
					  DBTMP->D3_QUANT,;
					  MV_PAR03,;               // ENDERECO DESTINO
					  })

		dbSelectArea("DBTMP")
		dbSkip()
		
	EndDo
	
	DBTMP->(dbCloseArea())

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

	DEFINE MSDIALOG oDlg TITLE "Seleciona Produtos" FROM 000, 000 TO 400, 800 PIXEL
			
		@ 001,001 TO 014,110 OF oDlg PIXEL // Retangulo 
		@ 003,003 SAY "Documento"			SIZE 050,010 OF oDlg PIXEL
		@ 003,045 MSGET MV_PAR01	    	WHEN .F.  SIZE 060,007 OF oDlg PIXEL
		
		@ 001,112 TO 014,308 OF oDlg PIXEL // Retangulo 
		@ 003,120 SAY "Loc.Dest."				SIZE 030,010 OF oDlg PIXEL
		@ 003,150 MSGET MV_PAR02	    	WHEN .F.  SIZE 020,007 OF oDlg PIXEL
		@ 003,180 SAY "End.Dest."				SIZE 030,010 OF oDlg PIXEL
		@ 003,210 MSGET MV_PAR03	    	WHEN .F.  SIZE 070,007 OF oDlg PIXEL
				
		@ 001,310 TO 014,399 OF oDlg PIXEL // Retangulo Imprimir e Cancelar
		@ 003,315 BUTTON "Transferir"			SIZE 035,010 ACTION ( IIF( TudoOk(@aProdutos),IIF( Iw_MSGBox("Confirma a transferência?","ATENCAO","YESNO"),(lImp:=.T.,oDlg:End()),Nil ), Alert("Produto não selecionado.") ) ) OF oDlg PIXEL
		@ 003,355 BUTTON "Cancelar"				SIZE 035,010 ACTION ( lImp:=.F.,oDlg:End()) OF oDlg PIXEL

		@ 015,000	LISTBOX oListBox;
					FIELDS HEADER "", "Prod.Orig/Dest", "Descrição do Produto", "Loc.Orig", "Ender.Orig.", "Sld.Orig", "Quant.Transf";
					SIZE 400,185 OF oDlg;       
					FIELDSIZES 10,050,100,030,050 PIXEL 
					//ON DbLCLICK ( lMark := Inverte( oListBox:nAt, @aProdutos ), oListBox:Refresh() )                       
		
		oListBox:SetArray( aProdutos )
		
		bLinha := {|| { Iif( 	aProdutos[oListBox:nAt,FLAG_MARK], oOk, oNo ),;
								aProdutos[oListBox:nAt,COD_PRODUTO],;
								aProdutos[oListBox:nAt,NOM_PRODUTO],;
								aProdutos[oListBox:nAt,COD_LOCAL],;
								aProdutos[oListBox:nAt,COD_ENDORIG],;
			                   	Transform(aProdutos[oListBox:nAt,QTD_SALDO], PESQPICT("SD3","D3_QUANT")),;
			                    Transform(aProdutos[oListBox:nAt,COD_QUANT], PESQPICT("SD3","D3_QUANT")) } }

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
	
	For nI := 1 To Len(aProdutos)
		If 1=2    // validacoes devem ser colocadas aqui
		   lRet := .F.
		   Exit
		EndIf
	Next nI
	
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R520Trans ³ Autor ³Marllon                ³ Data ³ 27/08/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a transferencia de local                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R520Trans( aProdutos )

	Local aAuto   := Array(0)
	Local aItem	  := {}
	Local cMsg	  := ""
	Local aMsg	  := {}
	Local nItem	  := 0
    Local cFim    := ""
	Local cInicio := TIME()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conteudo array aProdutos        ³
	//³                                 ³
	//³ aTransf[01] - FLAG              ³
	//³ aTransf[02] - Produto Ori/Des   ³
	//³ aTransf[03] - Descricao         ³
	//³ aTransf[04] - Local Origem      ³
	//³ aTransf[05] - Saldo SB2         ³
	//³ aTransf[06] - Endereco Origem   ³
	//³ aTransf[07] - Num. Lote         ³
	//³ aTransf[08] - Local Destino     ³
	//³ aTransf[09] - Rastro            ³
	//³ aTransf[10] - Validade          ³
	//³ aTransf[11] - Quantidade Transf ³
	//³ aTransf[12] - Endereco Destino  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	// documento de transferencia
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

	aAdd(aAuto,{ cDocumento, dDatabase} )
	
	For nItem := 1 To Len(aProdutos)
		
		//If ! aProdutos[nItem, FLAG_MARK]
		//	Loop
		//EndIf
		
		SB1->( dbSeek(xFilial("SB1")+aProdutos[nItem,COD_PRODUTO]) )
		
		aItem := {}
		
		//Origem
		aAdd(aItem,SB1->B1_COD)  	  					//D3_COD
		aAdd(aItem,SB1->B1_DESC)	  					//D3_DESCRI
		aAdd(aItem,SB1->B1_UM)  	  					//D3_UM
		aAdd(aItem,aProdutos[nItem,COD_LOCAL]) 			//D3_LOCAL
		aAdd(aItem,aProdutos[nItem,COD_ENDORIG])		//D3_LOCALIZ
		
		//Destino
		aAdd(aItem,SB1->B1_COD)  	  					//D3_COD
		aAdd(aItem,SB1->B1_DESC)	  					//D3_DESCRI
		aAdd(aItem,SB1->B1_UM)  	  					//D3_UM
		aAdd(aItem,aProdutos[nItem,COD_DESTINO]) 		//D3_LOCAL
		aAdd(aItem,aProdutos[nItem,COD_ENDDEST])		//D3_LOCALIZ
		
		//Origem
		aAdd(aItem,"")									//D3_NUMSERI
		If aProdutos[nItem,COD_RASTRO] <> 'N'  // produto com Rastro
			aAdd(aItem,aProdutos[nItem,COD_LOTECTL])	//D3_LOTECTL
			aAdd(aItem,"")         						//D3_NUMLOTE
			aAdd(aItem,aProdutos[nItem,DAT_VALIDADE])	//D3_DTVALID
		Else
			aAdd(aItem,"")								//D3_LOTECTL
			aAdd(aItem,"")         						//D3_NUMLOTE
			aAdd(aItem,Ctod(""))						//D3_DTVALID
		EndIf//B1_RASTRO
		aAdd(aItem,0)									//D3_POTENCI
		aAdd(aItem,aProdutos[nItem,COD_QUANT])		//D3_QUANT

		aAdd(aItem,0)									//D3_QTSEGUM
		aAdd(aItem,"")   								//D3_ESTORNO
		aAdd(aItem,"")         							//D3_NUMSEQ
		
		//Destino
		If aProdutos[nItem,COD_RASTRO] <> 'N'  // produto com Rastro
			aAdd(aItem,aProdutos[nItem,COD_LOTECTL])	//D3_LOTECTL
			aAdd(aItem,aProdutos[nItem,DAT_VALIDADE])	//D3_DTVALID
			aAdd(aItem,"")								//D3_SERVIC
		Else
			aAdd(aItem,"")								//D3_LOTECTL
			aAdd(aItem,Ctod(""))						//D3_DTVALID
			aAdd(aItem,"")         						//D3_SERVIC
		EndIf
		aAdd(aItem,"")         						    //D3_ITEMGRD
		
		aAdd(aAuto,aItem)
		
	Next nItem
	
	If Len(aAuto) > 1

		// gera a transferencia de local
		lAutoErrNoFile := .T.
		lMsErroAuto    := .F.
		lMSHelpAuto    := .F. // se igua a .T. nao aparecem os Avisos
		
		// executa a transferencia de estoque
		MSExecAuto({|x,y| MATA261(x,y)}, aAuto, 3)
		
		If lMsErroAuto
			
			cMsg := "Erro. Verifique a mensagem abaixo:" + CRLF
			
			aMsg := GetAutoGRLog()

			aEval(aMsg,{|x| cMsg += x + CRLF })
			
		Else
			
			cMsg := "Transferencia gerada. Numero: " + cDocumento + CRLF
			
		EndIf
		
		cFim := TIME()
		cMsg += cInicio + CRLF
		cMsg += cFim	+ CRLF
		Aviso("Transferencia", cMsg, {"Ok"}, 3)
		
	EndIf
	
Return
