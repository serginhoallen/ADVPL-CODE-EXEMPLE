#include "PROTHEUS.CH"

#Define  CRLF Chr(13) + Chr(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³IPSR170   ³ Autor ³ Joao Mattos           ³ Data ³ 24-08-2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Relatorio de Acompanhamento do Pedido de Venda               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPS               						                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSR170()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea         := GetArea()
Local cDesc1        := "Este programa tem como objetivo imprimir relatorio de "
Local cDesc2        := "Acompanhamento do Pedido de Venda."
Local cDesc3        := ""
Local cPict         := ""

Local nLin          := 80
Local imprime       := .T.
Local aOrd          := {}

Private titulo      := "ACOMPANHAMENTO DO PEDIDO DE VENDA - Periodo de Emissao: "
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "IPSR170" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 15
Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "IPSR170" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString     := "CTT"
Private aPerg       := {}
Private cPerg       := Pad("IPSR170",Len(SX1->X1_GRUPO))
Private cAno        := ""
Private aGrupos     := {} // Totais dos Centros nos Grupos
Private aCentros    := {} // Totais dos Centros

Private Cabec1      := "Pedido Produto         Descricao                      Dt Inclusao Dt Alteracao  Prev. Fatur Dt Lib.Cred. Dt Lib.Exped. Dt. N.Fisc. Nota Fiscal Dt.Conhecim. Dt.Exclusao NF  Prev. Fat. x Dt. NF Dt.Incl.x Dt.Conhec. TP Frete"
//                      XXXXXX XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99/99/9999   99/99/9999   99/99/9999   99/99/9999   99/99/9999   99/99/9999  999999999   99/99/9999   99/99/9999        999,999            999,999
//                      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22                          

Private Cabec2      := ""

//                           1        2                                 3       4     5   6       7       8    9     10     11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 Variavel  Tipo  Tam Dec   Variavel  GSC   F3   Def01  Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Data de Emissao De?"        		, "mv_ch1", "D",  8 , 0 ,"MV_PAR01" ,"G" ,"   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"02", "Data de Emissao Ate?"       		, "mv_ch2", "D",  8 , 0 ,"MV_PAR02" ,"G" ,"   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"03", "Pedido De?"       				, "mv_ch3", "C",  6 , 0 ,"MV_PAR03" ,"G" ,"SC5", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"04", "Pedido Ate?"       				, "mv_ch4", "C",  6 , 0 ,"MV_PAR04" ,"G" ,"SC5", "  " ,"   "," ","   ","    "  ,  ""      } )

DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
		MsUnlock()
	End
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.f.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| AcomPV(cPerg) },"Imprimindo Acomp. Pedido Venda","Aguarde" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

RestArea( aArea )

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcomPV      ³ Autor ³ Joao Mattos         ³ Data ³ 24-08-2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir Acompanhamento do Pedido de Venda.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSR170  		  						                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcomPV(cPerg)
                                              
Local nLin      := 80
Local dDtEmisDe := Ctod('')
Local dDtEmisAt := Ctod('')
Local cPediDe   := ""
Local cPediAt   := ""
    
Pergunte(cPerg,.f.)
dDtEmisDe := Mv_Par01
dDtEmisAt := Mv_Par02
cPediDe   := Mv_Par03
cPediAt   := Mv_Par04

titulo += Dtoc(dDtEmisDe) + " Ate " + Dtoc(dDtEmisAt) 

// Query de acompanhamento do pedido de venda
//cQuery := " SELECT C5_NUM, C6_PRODUTO, B1_DESC, C5_IPDTINC, C5_IPDTALT, C6_ENTREG, C6_IPDLIBC, C6_IPDLIBE, F2_EMISSAO, F2_DOC, C6_IPDTCON, C6_IPDEXCN " + CRLF
cQuery := " SELECT C5_NUM, C6_ITEM, C6_PRODUTO, B1_DESC, C5_IPDTINC, C5_IPDTALT, C6_ENTREG, C6_IPDLIBC, C6_IPDLIBE, C6_IPDTCON, C6_IPDEXCN,C6_NOTA,C6_SERIE,C5_CLIENTE,C5_LOJACLI,C5_TPFRETE " + CRLF
cQuery += " FROM " + RetSqlName("SC5") + " SC5 " + CRLF
cQuery += " INNER JOIN " + RetSqlName("SC6") + " SC6 ON C6_FILIAL = '" + xFilial("SC6") + "' AND C6_NUM = C5_NUM " + CRLF
cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = C6_PRODUTO " + CRLF
//cQuery += " INNER JOIN " + RetSqlName("SF2") + " SF2 ON F2_FILIAL = '" + xFilial("SF2") + "' AND F2_DOC = C6_NOTA AND F2_SERIE = C6_SERIE " + CRLF
cQuery += " WHERE	C5_FILIAL = '" + xFilial("SC5") + "' " + CRLF
cQuery += " 	AND C5_EMISSAO BETWEEN ('" + Dtos(dDtEmisDe) + "') AND ('" + Dtos(dDtEmisAt) + "') " + CRLF
cQuery += " 	AND C5_NUM	   BETWEEN ('" + cPediDe         + "') AND ('" + cPediAt         + "') " + CRLF
//SOLICITADO POR ANA IMPERATRIZ - 14/10/11 -> FILTRAR SOMENTE PRODUTOS ACABADOS TIPO = 01
//ALTERADO TIPO = PA - lEANDRO PEREIRA - TI-IPS - 13/03/2015

cQuery += " 	AND B1_TIPO        = 'PA'" + CRLF                                         

cQuery += " 	AND SC5.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " 	AND SC6.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " 	AND SB1.D_E_L_E_T_ = ' ' " + CRLF
cQuery += " ORDER BY C5_NUM, C6_ITEM"
MEMOWRITE( "\CPROVA\IPSR170.SQL" ,cQuery ) // Grava query na pasta cprova
cQuery := ChangeQuery(cQuery)                           
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "ACOMPANHA", .F., .T.) // executa query
TcSetField("ACOMPANHA","C5_IPDTINC","D",  8, 0)
TcSetField("ACOMPANHA","C5_IPDTALT","D",  8, 0)
TcSetField("ACOMPANHA","C6_ENTREG","D",  8, 0)
TcSetField("ACOMPANHA","C6_IPDLIBC","D",  8, 0)
TcSetField("ACOMPANHA","C6_IPDLIBE","D",  8, 0)
//TcSetField("ACOMPANHA","F2_EMISSAO","D",  8, 0)
TcSetField("ACOMPANHA","C6_IPDTCON","D",  8, 0)
TcSetField("ACOMPANHA","C6_IPDEXCN","D",  8, 0)
Count To nRegistros
DbGoTop()
SetRegua(nRegistros)
While !Eof()

	IncRegua()

	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek( xFilial("SF2") +  ACOMPANHA->C6_NOTA + ACOMPANHA->C6_SERIE  + ACOMPANHA->C5_CLIENTE + ACOMPANHA->C5_LOJACLI  )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 60 // Salto de Página. Neste caso o formulario tem 60 linhas...

		nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo) + 1
	EndIf

	@nLin,000 PSAY Left(ACOMPANHA->C5_NUM,6) 		// Numero do Pedido de Venda
	@nLin,007 PSAY Left(ACOMPANHA->C6_PRODUTO,15) 	// Codigo do Produto
	@nLin,023 PSAY Left(ACOMPANHA->B1_DESC,30) 		// Descrição do Produto
	@nLin,055 PSAY ACOMPANHA->C5_IPDTINC	 		// Data de Inclusao do Pedido de Venda
	@nLin,068 PSAY ACOMPANHA->C5_IPDTALT	 		// Data de Alteração do Pedido de Venda
	@nLin,081 PSAY ACOMPANHA->C6_ENTREG		 		// Data de Entrega
	@nLin,094 PSAY ACOMPANHA->C6_IPDLIBC		 	// Data de Liberação do credito
	@nLin,107 PSAY ACOMPANHA->C6_IPDLIBE		 	// Data de Liberação na Expedicao
	//@nLin,120 PSAY ACOMPANHA->F2_EMISSAO		 	// Data de Emissao da Nota Fiscal
	//@nLin,132 PSAY ACOMPANHA->F2_DOC			 	// Número da Nota Fiscal
	@nLin,120 PSAY SF2->F2_EMISSAO		 	// Data de Emissao da Nota Fiscal
	@nLin,132 PSAY SF2->F2_DOC			 	// Número da Nota Fiscal
	@nLin,144 PSAY ACOMPANHA->C6_IPDTCON		 	// Data do Conhecimento
	@nLin,157 PSAY ACOMPANHA->C6_IPDEXCN		 	// Data de Expedicao
	
	//If !Empty(ACOMPANHA->F2_EMISSAO) .and. !Empty(ACOMPANHA->C6_ENTREG)
	If !Empty(SF2->F2_EMISSAO) .and. !Empty(ACOMPANHA->C6_ENTREG)
	
		@nLin,175 PSAY ( SF2->F2_EMISSAO - ACOMPANHA->C6_ENTREG ) Picture "999,999"	// Diferenca dias entre Faturamento x Entrega
	EndIf

	//If !Empty(ACOMPANHA->F2_EMISSAO) .and. !Empty(ACOMPANHA->C5_IPDTINC)
	/*If !Empty(SF2->F2_EMISSAO) .and. !Empty(ACOMPANHA->C5_IPDTINC)
	
		@nLin,194 PSAY ( SF2->F2_EMISSAO - ACOMPANHA->C5_IPDTINC ) Picture "999,999"	// Diferenca dias entre Faturamento x Inclusao Pedido de Venda

	EndIf*/
	
	If !Empty(ACOMPANHA->C6_IPDTCON) .and. !Empty(ACOMPANHA->C5_IPDTINC)
	
		@nLin,194 PSAY ( ACOMPANHA->C6_IPDTCON - ACOMPANHA->C5_IPDTINC ) Picture "999,999"	// Diferenca de dias entre Dt. Conheimento x Dt. Imclusão do pedido de venda

	EndIf

	@nLin,215 PSAY ACOMPANHA->C5_TPFRETE
	nLin ++

	DbSelectArea("ACOMPANHA")
	DbSkip()
EndDo
DbSelectArea("ACOMPANHA")
DbCloseArea()

Return Nil
