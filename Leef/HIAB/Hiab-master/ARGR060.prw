#include 'rwmake.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ARGR060  ³ Autor ³ Luciano Correa        ³ Data ³ 18/02/14 ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Original  ³ MATR225  ³ Autor ³ Marcos V. Ferreira    ³ Data ³ 08/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao simplificada das estruturas                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ArgR060()

Private cPerg		:= 'ARGR060'
Private aDados		:= {{ "Do Produto:"			, "", "", "mv_ch1", "C", TamSX3('B1_COD')[1], 0, 0, "G", ""								, "mv_par01", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SB1"	, "030" }, ;
						{ "Até o Produto:"		, "", "", "mv_ch2", "C", TamSX3('B1_COD')[1], 0, 0, "G", ""								, "mv_par02", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SB1"	, "030" }, ;
						{ "Do Tipo:"			, "", "", "mv_ch3", "C",  2					, 0, 0, "G", ""								, "mv_par03", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "02"	, ""	}, ;
						{ "Até o Tipo:"			, "", "", "mv_ch4", "C",  2					, 0, 0, "G", ""								, "mv_par04", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "02"	, ""	}, ;
						{ "Do Grupo:"			, "", "", "mv_ch5", "C",  4					, 0, 0, "G", ""								, "mv_par05", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SBM"	, ""	}, ;
						{ "Até o Grupo:"		, "", "", "mv_ch6", "C",  4					, 0, 0, "G", ""								, "mv_par06", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "SBM"	, ""	}, ;
						{ "Salta Página:"		, "", "", "mv_ch7", "N",  1					, 0, 0, "C", ""								, "mv_par07", "Sim"    		, "", "", "", "", "Nao"			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, ""	}, ;
						{ "Revisão Estrutura:"	, "", "", "mv_ch8", "C",  3					, 0, 0, "G", ""								, "mv_par08", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, ""	}, ;
						{ "Imprime até Nível?:"	, "", "", "mv_ch9", "C",  3					, 0, 0, "G", ""								, "mv_par09", ""      		, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, ""	}} 
//						{ "Imprime Estrutura?:"	, "", "", "mv_chA", "N",  1					, 0, 0, "C", ""								, "mv_par10", "Sim"    		, "", "", "", "", "Nao"			, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, ""	}}

//AjustaSx1( cPerg, aDados )

Pergunte( cPerg, .f. )

Private cString		:= "SG1"
Private Titulo		:= "Calculo do Caminho Critico"
Private cDesc1		:= "Este programa emite a relacao de estrutura de um determinado produto"
Private cDesc2		:= "selecionado pelo usuario. Esta relacao nao demonstra custos. Caso o"
Private cDesc3		:= "produto use opcionais, sera listada a estrutura com os opcionais padrao."
Private Tamanho		:= 'G'
Private aOrdem		:= {}
Private aReturn		:= { 'Zebrado', 1, 'Administracao', 2, 2, 1, '', 1 }
Private nomeprog	:= FunName()
Private nLastKey	:= 0
//           			01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           			0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//           			99999999999999999999 999999999999999 999 99 9999999999999999999999999999999999 XXXXXXXXX1XXXXXXXXX2XXXXXXXXX3XXXXXXXXX4XXXXX 9999 9999999.999999 XX 99.99 9999999.999999   9999999  XXXXXXXX  99/99/9999 99/99/9999 XXX  XXXX
Private Cabec1		:= 'Nivel                Código          TRT Tp Descrição                          Observação                                   Prazo     Quantidade UM Perda     Quantidade  Qtd Base  Tipo de     Início      Fim     Grp  Item'
Private Cabec2		:= '                                                                                                                             Ent      Necessária      %                  Estrutura   Quant     Validade   Validade  Opc   Opc'
Private m_pag		:= 1
Private wnrel		:= SetPrint( cString, nomeprog, cPerg, titulo, cDesc1, cDesc2, cDesc3, .f., aOrdem,, tamanho )

If nLastKey == 27
	Set Filter to
	Return
EndIf

SetDefault( aReturn, cString )

If nLastKey == 27
	Set Filter to
	Return
EndIf

RptStatus( { |lEnd| RptDetail( @lEnd ) }, Titulo )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C225IMP  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 11.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR225			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function RptDetail( lEnd )

Local cProduto
Local nNivel
Local nPosCnt	:= 0
Local nPosOld	:= 0
Local i 		:= 0

Private lNegEstr	:= GETMV("MV_NEGESTR")
Private aNivel := {}

Cabec( Titulo, cabec1, cabec2, nomeprog, tamanho )

SetRegua( SG1->( LastRec() ) )

SB1->( dbSetOrder( 1 ) )

SG1->( dbSetOrder( 1 ) )
SG1->( dbSeek( xFilial( 'SG1' ) + mv_par01, .t. ) )

While SG1->( !Eof() ) .and. SG1->G1_FILIAL+G1_COD <= xFilial( 'SG1' ) + mv_par02
	
	IncRegua()
	
	If lEnd
		@ pRow()+1, 001 pSay 'CANCELADO PELO OPERADOR'
		Exit
	EndIf
	
	cProduto	:= SG1->G1_COD
	nNivel		:= 2
	
	SB1->( dbSetOrder( 1 ) )
	SB1->( dbSeek( xFilial( 'SB1' ) + cProduto, .f. ) )
	
	If SB1->B1_TIPO < mv_par03 .or. SB1->B1_TIPO > mv_par04 .Or.;
		SB1->B1_GRUPO < mv_par05 .or. SB1->B1_GRUPO > mv_par06
		
		While SG1->( !EOF() ) .and. SG1->G1_FILIAL+G1_COD <= xFilial( 'SG1' ) + cProduto
			
			SG1->( dbSkip() )
			IncRegua()
		End
	Else
		
		If pRow() > 58 .or. m_pag == 1
			
			Cabec( Titulo, Cabec1, Cabec2, NomeProg, Tamanho )
		EndIf
		
		//If MV_PAR10 == 1
		
			@ pRow()+1, 004 pSay AllTrim( cProduto )
			@ pRow()  , 024 pSay SB1->B1_TIPO
			@ pRow()  , 032 pSay SubStr( SB1->B1_DESC, 1, 34 )
			@ pRow()  , 105 pSay SB1->B1_UM
			@ pRow()  , 129 pSay If( RetFldProd( SB1->B1_COD, 'B1_QB' ) == 0, 1, RetFldProd( SB1->B1_COD, 'B1_QB' ) ) Picture PesqPict( 'SB1', 'B1_QB', 11 )
			
			If !Empty( RetFldProd( SB1->B1_COD, 'B1_OPC' ) )
				
				@ pRow()  , 137 PSAY 'Opc. '
				@ pRow()  , 142 PSAY RetFldProd( SB1->B1_COD, 'B1_OPC') Picture PesqPict( 'SB1', 'B1_OPC', 80 )
			EndIf
			@ pRow()+1, 004 pSay ' '
			
		//EndIf
		
		nPosOld	:= nPosCnt
		nPosCnt	+= MR225Expl(cProduto,If(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),nNivel,RetFldProd(SB1->B1_COD,"B1_OPC"),IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),If(Empty(mv_par08),SB1->B1_REVATU,mv_par08))
		
		For i := nPosOld to nPosCnt
			
			IncRegua()
		Next I
		
		If mv_par07 == 1
			
			Cabec( Titulo, Cabec1, Cabec2, NomeProg, Tamanho )
		Else
	 		@ pRow()+1,000 pSay __PrtThinLine()
		EndIf
	EndIf
End

//tarasconi em 05.03.2014 impressao do caminho critico
//Ordena por Nivel
@ pRow()+1,000 pSay __PrtThinLine()
@ pRow()+1,000 pSay 'Impressão do caminho critico'
@ pRow()+2,000 pSay 'Nivel     Produto                                              Prazo Entrega'

aNivelFim := {}
aNivel    := Asort(aNivel,,,{|x, y| x[1] < y[1] }) 

i := 0
Do While .T.

	i++
	
	If i == 1
	    aAdd( aNivelFim, {aNivel[i][1], aNivel[i][2], aNivel[i][3], aNivel[i][4] } )
	    nPE := aNivel[i][4]
	ElseIf nPE == aNivel[i][4]
	    aAdd( aNivelFim, {aNivel[i][1], aNivel[i][2], aNivel[i][3], aNivel[i][4] } )
	    nPE := aNivel[i][4]
	ElseIf aNivel[i][4] > nPE  
	    aNivelFim := {}
	    aAdd( aNivelFim, {aNivel[i][1], aNivel[i][2], aNivel[i][3], aNivel[i][4] } )
	    nPE := aNivel[i][4]
	EndIf
	
	If i == Len(aNivel)
		For t:= 1 to Len(aNivelFim)
			@ pRow()+1, 004 pSay aNivelFim[t][1]
			@ pRow()  , 010 pSay aNivelFim[t][2]
			@ pRow()  , 020 pSay aNivelFim[t][3]
			@ pRow()  , 070 pSay aNivelFim[t][4]
	    Next t
       
       Exit
	EndIf

	If aNivel[i][1] <> aNivel[i+1][1] //Chegou ao final do nivel
	    
	    //faz impressao
		For t:= 1 to Len(aNivelFim)
			@ pRow()+1, 004 pSay aNivelFim[t][1]
			@ pRow()  , 010 pSay aNivelFim[t][2]
			@ pRow()  , 020 pSay aNivelFim[t][3]
			@ pRow()  , 070 pSay aNivelFim[t][4]
	    Next t
	    aNivelFim := {} 
	    aAdd( aNivelFim, {aNivel[i+1][1], aNivel[i+1][2], aNivel[i+1][3], aNivel[i+1][4] } )
	    nPE := aNivel[i+1][4]
	    
	EndIf
EndDo

Roda( 0, '', tamanho )

Set Filter to

If aReturn[ 5 ] == 1
	Set Printer to
	dbCommitAll()
	OurSpool( wnrel )
EndIf

MS_FLUSH()

Return
                   

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MR225Expl ³ Autor ³ Eveli Morasco         ³ Data ³ 08/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz a explosao de uma estrutura                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ MR225Expl(ExpC1,ExpN1,ExpN2,ExpC2,ExpC3,ExpC4,ExpN3)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade do pai a ser explodida                  ³±±
±±³          ³ ExpN2 = Nivel a ser impresso                               ³±±
±±³          ³ ExpC2 = Opcionais do produto                               ³±±
±±³          ³ ExpN3 = Quantidade do Produto Nivel Anterior               ³±±
±±³          ³ As outras 6 variaveis sao utilizadas pela funcao Cabec     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Static Function MR225Expl( cProduto, nQuantPai, nNivel, cOpcionais, nQtdBase, cRevisao )

Local nReg,nQuantItem,nCntItens := 0
Local nPrintNivel
Local nX		:= 0
Local aObserv	:= {}
Local aAreaSB1	:={}
Local cAteNiv	:= If(mv_par09=Space(3),"999",mv_par09)

While SG1->( !Eof() ) .and. SG1->G1_FILIAL + SG1->G1_COD == xFilial('SG1') + cProduto
	
	nReg		:= Recno()
	nQuantItem	:= ExplEstr(nQuantPai,,cOpcionais,cRevisao)
	
	If nNivel <= Val(cAteNiv)
		
		If (lNegEstr .Or. (!lNegEstr .And. QtdComp(nQuantItem,.T.) > QtdComp(0) )) .And. (QtdComp(nQuantItem,.T.) # QtdComp(0,.T.))

			If pRow() > 58
				
				aAreaSB1	:= SB1->( GetArea() )

				//If MV_PAR10 == 1

					Cabec( Titulo, Cabec1, Cabec2, NomeProg, Tamanho )
					
				
					SB1->( dbSeek( xFilial( 'SB1' ) + cProduto, .f. ) )
					
					@ pRow()+1, 004 pSay AllTrim( cProduto )
					@ pRow()  , 024 pSay SB1->B1_TIPO
					@ pRow()  , 032 pSay SubStr( SB1->B1_DESC, 1, 34 )
					@ pRow()  , 105 pSay SB1->B1_UM
					@ pRow()  , 129 pSay If( RetFldProd( SB1->B1_COD, 'B1_QB' ) == 0, 1, RetFldProd( SB1->B1_COD, 'B1_QB' ) ) Picture PesqPict( 'SB1', 'B1_QB', 11 )
					
					If !Empty( RetFldProd( SB1->B1_COD, 'B1_OPC' ) )
						
						@ pRow()  , 137 PSAY 'Opc. '
						@ pRow()  , 142 PSAY RetFldProd( SB1->B1_COD, 'B1_OPC') Picture PesqPict( 'SB1', 'B1_OPC', 80 )
					EndIf
					@ pRow()+1, 004 pSay ' '
				
				//EndIf	
				
				RestArea( aAreaSB1 )
			EndIf
		
			//-- Divide a Observa‡„o em Sub-Arrays com 45 posi‡”es
			aObserv := {}
			For nX := 1 to MlCount(AllTrim(SG1->G1_OBSERV),45)
				aAdd(aObserv, MemoLine(AllTrim(SG1->G1_OBSERV),45,nX))
			Next nX
			
			SB1->( dbSeek( xFilial( 'SB1') + SG1->G1_COMP, .f. ) )
			
			nPrintNivel	:= If( nNivel > 17, 17, nNivel-2 )
			
			//If MV_PAR10 == 1

				@ pRow()+1, nPrintNivel pSay StrZero(nNivel,3)
				@ pRow()  , 021 pSay SG1->G1_COMP
				@ pRow()  , 037 pSay SubStr(SG1->G1_TRT,1,3)
				@ pRow()  , 041 pSay SB1->B1_TIPO
				@ pRow()  , 044 pSay SubStr(SB1->B1_DESC,1,34)
				@ pRow()  , 079 pSay If(Len(aObserv)>0,aObserv[1],Left(SG1->G1_OBSERV,45))
				@ pRow()  , 125 pSay SB1->B1_PE		Picture "@E 9999'
		  	    @ pRow()  , 130 pSay nQuantItem		Picture '@E 9999999.999999'
	 			@ pRow()  , 145 pSay SB1->B1_UM
				@ pRow()  , 148 pSay SG1->G1_PERDA	Picture '@E 99.99'
				@ pRow()  , 154 pSay SG1->G1_QUANT	Picture '@E 9999999.999999'
				@ pRow()  , 168 pSay If(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")) Picture PesqPict("SB1","B1_QB",11)
				@ pRow()  , 180 pSay If(SG1->G1_FIXVAR $' úV',"VARIAVEL","FIXA")
				@ pRow()  , 190 pSay SG1->G1_INI	Picture PesqPict("SG1","G1_INI",10)
				@ pRow()  , 201 pSay SG1->G1_FIM	Picture PesqPict("SG1","G1_FIM",10)
				@ pRow()  , 212 pSay SG1->G1_GROPC	Picture PesqPict("SG1","G1_GROPC",3)
				@ pRow()  , 216 pSay SG1->G1_OPC	Picture PesqPict("SG1","G1_OPC",4)
           
				//-- Caso existam, Imprime as outras linhas da Observa‡„o
				If Len(aObserv) > 1
					For nX := 2 to Len(aObserv)
						@ pRow()+1, 084 pSay aObserv[nX]
					Next nX
				EndIf
	
			//EndIf

	  	    //tratamento caminho critico, devo guardar em anivel nivel, produto, pe
	  	    aAdd( aNivel, {nNivel, SB1->B1_COD, SB1->B1_DESC, SB1->B1_PE } )
			
			SG1->( dbSetOrder( 1 ) )
			If SG1->( dbSeek( xFilial( 'SG1' ) +G1_COMP, .f. ) )
				MR225Expl(G1_COD,nQuantItem,nNivel+1,cOpcionais,IF(RetFldProd(SB1->B1_COD,"B1_QB")==0,1,RetFldProd(SB1->B1_COD,"B1_QB")),If(!Empty(SB1->B1_REVATU),SB1->B1_REVATU,mv_par08))
			EndIf
			
			SG1->( dbGoto( nReg ) )
		EndIf
	EndIf
	
	SG1->( dbSkip() )
	
	nCntItens++
End
nCntItens--

Return( nCntItens )
