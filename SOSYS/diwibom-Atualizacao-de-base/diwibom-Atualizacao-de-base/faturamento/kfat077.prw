#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ KFAT077  ³ Autor ³ MARCOS MARTINS        ³ Data ³ 06/10/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Faturamento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 06/06/03 ³ Eleandro      ³ Revisao de conversao para o AP7            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KFAT077()

	//ÚÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro    ³
	//³ mv_par01      Data Inicio              ³
	//³ mv_par02      Data Fim                 ³
	//³ mv_par03      Grupo de Produto de      ³
	//³ mv_par04      Grupo de Produto Ate     ³
	//³ mv_par05      Produto de               ³
	//³ mv_par06      Produto Ate              ³
	//³ mv_par07      Considera Devolucao      ³
	//³ mv_par08      Analitico / Sintetico    ³
	//³ mv_par09      Tes de                   ³
	//³ mv_par10      Tes ate                  ³
	//³ mv_par11      Almoxarifado  de         ³
	//³ mv_par12      Almoxarifado ate         ³
	//³ mv_par13      Vendedor de              ³
	//³ mv_par14      Vendedor Ate             ³
	//³ mv_par15      Sub Grupo de             ³
	//³ mv_par16      Sub Grupo Ate            ³
	//³ mv_par17      Data Retroativa Inicio   ³
	//³ mv_par18      Data Retroativa Final    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Private cPerg    := Padr("KFT077",Len(SX1->X1_GRUPO))
	Private aLinha   := {}
	Private aOrd     := {}
	Private cbcont   := 0
	Private cbtxt    := space(10)
	Private cabec1   := ""
	Private cabec2   := ""
	Private cabec3   := ""
	Private li       := 80
	Private m_pag    := 1
	Private cString  := "SD2"
	Private cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
	Private cDesc2   := OemToAnsi("Grupo de Produto / Produto .")
	Private cDesc3   := ""
	Private tamanho  := "G"
	Private aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	Private cPerg    := Padr("KFT077",Len(SX1->X1_GRUPO))
	Private nomeprog := "KFAT077"
	Private wnrel    := "KFAT077"
	Private nLastKey := 0
	Private titulo   := "Faturamento por Grupo de Produto e Produto"
	Private cCancel  := "***** CANCELADO PELO OPERADOR *****"

	Public _aArqTrb := {}

	_ValidPerg()
	Pergunte(cPerg,.F.)

	SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

	If nLastKey == 27
		Set Filter To
		Return
	Endif

	//Define o cabecalho do relatorio

	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	//        10        20        30        40        50        60        70        80        90       100       110       120        130      140 
	cabec1  := "PRODUTO  NOME DO PRODUTO                   QTD P/PALET     VENDA      ESTOQUE       SALDO     SUGESTA.   LITRAGEM              R$         PALET   S/PAL"

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Set Filter To
		Return
	Endif

	RptStatus({|| RptDetail() })

	// Para garantir que nao ficou nenhum aberto na execucao anterior.
	u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT077   ºAutor  ³Microsiga           º Data ³  06/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RptDetail()

	Local _xPrd     := "###############"
	Local _sQuery   := ""
	Local _aArea    := GetArea()
	Local cTmpAlias := GetNextAlias()
	Local cAliasTrb := GetNextAlias()

	_cGrupo := Space(04)

	aTotGrp := {0,0,0,0,0}
	aTotGer := {0,0,0,0,0}

	_totpgr := 0   // total de palets grupo
	_totpge := 0   // total de palets geral

	_totspa := 0   // total da divisao s/pal
	_totgsp := 0   // total da divisao geral

	titulo  := "Faturamento por Grupo de Produto e Produto - De: " + dtoc(mv_par01) + ' a ' + dtoc(mv_par02)

	//CRIA O ARQUIVO TEMPORARIO PARA A IMPRESSAO
	u_ArqTrb ("Cria", cAliasTrb, {{"ALX",       "C", 002, 0}, ; // Almoxarifado
	{"GRUPO",     "C", 004, 0}, ; // Grupo do produto
	{"CODPROD",   "C", 015, 0}, ; // Codigo do produto
	{"B1_SUBGPO", "C", 002, 0}, ; // Subgrupo do produto
	{"NOMPROD",   "C", 040, 0}, ; // Descricao do produto
	{"QUANT",     "N", 011, 2}, ; // Quantidade
	{"VALFAT",    "N", 014, 2}, ; // Valor Faturado
	{"VALICMS",   "N", 014, 2}, ; // Valor do ICMS
	{"LITROS",    "N", 014, 2}, ; // Litros
	{"EST1",      "N", 014, 2}, ; // Estoque 1
	{"EST2",      "N", 014, 4}, ; // Estoque 2
	{"B1_QTDPL",  "N", 012, 2}}, ; // Quantidade do palet
	{"GRUPO+B1_SUBGPO+CODPROD+NOMPROD",; //INDICE 1
	"CODPROD"}, ; //INDICE 2
	_aArqTrb)

	//VENDAS
	If Empty(mv_par17)

		//20230606 - Troca_Segunda_Unidade

		_sQuery += " SELECT D2.D2_LOCAL        AS ALX, "
		_sQuery += "        D2.D2_GRUPO        AS GRUPO, "
		_sQuery += "        D2.D2_COD          AS CODPROD, "
		_sQuery += "        B1.B1_SUBGPO, "
		_sQuery += "        B1.B1_DESC         AS NOMPROD, "
		_sQuery += "        SUM(D2.D2_QUANT)   AS QUANT, " //20200709 - abater devolucoes //SUM(D2.D2_QUANT-D2.D2_QTDEDEV)   AS QUANT
		/*
		_sQuery += "  (   SUM(D2.D2_QUANT)- "
	    _sQuery += "isnull((select SUM(D1_QUANT) NOTA FROM SD1010 WHERE D_E_L_E_T_ = '' AND D1_FILIAL = '"+XfILIAL("SD1")+"' AND "  
		_sQuery += "D1_FORNECE = A1_COD AND D1_TIPO = 'D' AND D1_NFORI = D2_DOC AND D1_COD = D2_COD "
		_sQuery += "    ),0))   "	    
	    _sQuery += " AS QUANT, "
		*/
		_sQuery += "        SUM(D2.D2_TOTAL)   AS VALFAT , " //20200709 - abater devolucoes //"        SUM(D2.D2_TOTAL-D2.D2_VALDEV)   AS VALFAT , "
		_sQuery += "        SUM(D2.D2_ICMSRET) AS VALICMS, "
		//Troca_Segunda_Unidade _sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "  //20200709 - abater devolucoes
		_sQuery += "        SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS, " 	
		_sQuery += "        MAX(B2.B2_QATU)    AS EST1, "
		_sQuery += "        MAX(B2.B2_SALPEDI) AS EST2, "
		_sQuery += "        MAX(B1_QTDPL)      B1_QTDPL "
		_sQuery += "   FROM "+RetSqlName("SD2")+" D2 (nolock), "
		_sQuery += "        "+RetSqlName("SB1")+" B1 (nolock), "
		_sQuery += "        "+RetSqlName("SB2")+" B2 (nolock), "
		_sQuery += "        "+RetSqlName("SA1")+" A1 (nolock), "
		_sQuery += "        "+RetSqlName("SF2")+" F2 (nolock), "
		_sQuery += "        "+RetSqlName("SF4")+" F4 (nolock) "
		_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "    AND B1.D_E_L_E_T_ = '' "
		_sQuery += "    AND B2.D_E_L_E_T_ = '' "
		_sQuery += "    AND A1.D_E_L_E_T_ = '' "
		_sQuery += "    AND F2.D_E_L_E_T_ = '' "
		_sQuery += "    AND F4.D_E_L_E_T_ = '' "
		_sQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
		_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "    AND B2.B2_FILIAL  = '"+XFILIAL("SB2")+"' "
		_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		_sQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
		_sQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
		_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_LOCAL   = D2.D2_LOCAL "
		_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
		_sQuery += "    AND D2.D2_LOJA    = A1.A1_LOJA "
		_sQuery += "    AND D2.D2_CLIENTE = F2.F2_CLIENTE "
		_sQuery += "    AND D2.D2_LOJA    = F2.F2_LOJA "
		_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
		_sQuery += "    AND D2.D2_SERIE   = F2.F2_SERIE "
		_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
		_sQuery += "    AND F4.F4_CALCLIT = 'S' "
		_sQuery += "    AND F2.F2_VEND1    BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
		_sQuery += "    AND B1.B1_SUBGPO  BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' "
		_sQuery += "    AND F4.F4_CODIGO  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
		_sQuery += "    AND D2.D2_TIPO    = 'N' "
		_sQuery += "    AND D2.D2_LOCAL   BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
		_sQuery += "    AND D2.D2_GRUPO   BETWEEN '0001' AND '0007' " //AND D2.D2_GRUPO   IN ('0001','0002','0003','0005','0006','0007') "
		_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		_sQuery += "    AND D2.D2_COD     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
		_sQuery += " GROUP BY D2.D2_GRUPO, "
		_sQuery += "          B1.B1_SUBGPO, "
		_sQuery += "          D2.D2_COD, "
		_sQuery += "          B1.B1_DESC, "
		_sQuery += "          D2.D2_LOCAL "
		_sQuery += " ORDER BY D2.D2_GRUPO, "
		_sQuery += "          B1.B1_SUBGPO, "
		_sQuery += "          D2.D2_COD "	
	Else
		_sQuery += "(SELECT DISTINCT D2.D2_LOCAL AS ALX, "
		_sQuery += "                D2.D2_GRUPO AS GRUPO, "
		_sQuery += "                D2.D2_COD AS CODPROD, "
		_sQuery += "                B1.B1_SUBGPO, "
		_sQuery += "                B1.B1_DESC NOMPROD, "
		_sQuery += "                SUM(D2.D2_QUANT) AS QUANT, "
		_sQuery += "                SUM(D2.D2_TOTAL) AS VALFAT, "
		_sQuery += "                SUM(D2.D2_ICMSRET) AS VALICMS, "
		//Troca_Segunda_Unidade _sQuery += "                SUM(D2.D2_QTSEGUM) AS LITROS, "
		_sQuery += "                SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS, " 	
		_sQuery += "                MAX(B2.B2_QATU) AS EST1, "
		_sQuery += "                MAX(B2.B2_SALPEDI) AS EST2, "
		_sQuery += "                MAX(B1_QTDPL) B1_QTDPL "
		_sQuery += "   FROM "+RetSqlName("SD2")+" D2 (nolock), "
		_sQuery += "        "+RetSqlName("SB1")+" B1 (nolock), "
		_sQuery += "        "+RetSqlName("SB2")+" B2 (nolock), "
		_sQuery += "        "+RetSqlName("SA1")+" A1 (nolock), "
		_sQuery += "        "+RetSqlName("SF2")+" F2 (nolock), "
		_sQuery += "        "+RetSqlName("SF4")+" F4 (nolock) "
		_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "    AND B1.D_E_L_E_T_ = '' "
		_sQuery += "    AND B2.D_E_L_E_T_ = '' "
		_sQuery += "    AND A1.D_E_L_E_T_ = '' "
		_sQuery += "    AND F2.D_E_L_E_T_ = '' "
		_sQuery += "    AND F4.D_E_L_E_T_ = '' "
		_sQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
		_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "    AND B2.B2_FILIAL  = '"+XFILIAL("SB2")+"' "
		_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		_sQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
		_sQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
		_sQuery += "    AND F4.F4_CODIGO  BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
		_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_LOCAL   = D2.D2_LOCAL "
		_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
		_sQuery += "    AND D2.D2_LOJA    = A1.A1_LOJA "
		_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO " 
		_sQuery += "    AND D2.D2_CLIENTE = F2.F2_CLIENTE "
		_sQuery += "    AND D2.D2_LOJA    = F2.F2_LOJA "
		_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
		_sQuery += "    AND D2.D2_SERIE   = F2.F2_SERIE " 
		_sQuery += "    AND F4.F4_CALCLIT = 'S' " //20200325
		_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		_sQuery += "    AND B1.B1_GRUPO   BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		_sQuery += "    AND D2.D2_COD     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
		_sQuery += "    AND  F2.F2_VEND1    BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
		_sQuery += "    AND D2.D2_LOCAL   BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
		_sQuery += "    AND B1.B1_SUBGPO  BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' "
		_sQuery += " GROUP BY D2.D2_GRUPO, "
		_sQuery += "          B1.B1_SUBGPO , "
		_sQuery += "          B1.B1_DESC, "
		_sQuery += "          D2.D2_COD, "
		_sQuery += "          D2.D2_LOCAL ) "
		_sQuery += " UNION "
		_sQuery += "(SELECT DISTINCT D2.D2_LOCAL AS ALX, "
		_sQuery += "                 D2.D2_GRUPO AS GRUPO, "
		_sQuery += "                 D2.D2_COD AS CODPROD, "
		_sQuery += "                 B1.B1_SUBGPO, "
		_sQuery += "                 B1.B1_DESC NOMPROD, "
		_sQuery += "                 SUM(D2.D2_QUANT) AS QUANT, "
		_sQuery += "                 SUM(D2.D2_TOTAL) AS VALFAT, "
		_sQuery += "                 SUM(D2.D2_ICMSRET) AS VALICMS, "
		//Troca_Segunda_Unidade _sQuery += "                SUM(D2.D2_QTSEGUM) AS LITROS, "
		_sQuery += "                 SUM(ROUND(D2.D2_QUANT*B1.B1_DCONV,3)) AS LITROS, " 	
		_sQuery += "                 MAX(B2.B2_QATU) AS EST1, "
		_sQuery += "                 MAX(B2.B2_SALPEDI) AS EST2, "
		_sQuery += "                 MAX(B1_QTDPL) B1_QTDPL  "
		_sQuery += "   FROM "+RetSqlName("SD2")+" D2 (nolock), "
		_sQuery += "        "+RetSqlName("SB1")+" B1 (nolock), "
		_sQuery += "        "+RetSqlName("SB2")+" B2 (nolock), "
		_sQuery += "        "+RetSqlName("SA1")+" A1 (nolock), "
		_sQuery += "        "+RetSqlName("SF2")+" F2 (nolock), "
		_sQuery += "        "+RetSqlName("SF4")+" F4 (nolock) "
		_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "    AND B1.D_E_L_E_T_ = '' "
		_sQuery += "    AND B2.D_E_L_E_T_ = '' "
		_sQuery += "    AND A1.D_E_L_E_T_ = '' "
		_sQuery += "    AND F2.D_E_L_E_T_ = '' "
		_sQuery += "    AND F4.D_E_L_E_T_ = '' "
		_sQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
		_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "    AND B2.B2_FILIAL  = '"+XFILIAL("SB2")+"' "
		_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		_sQuery += "    AND F2.F2_FILIAL  = '"+XFILIAL("SF2")+"' "
		_sQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
		_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_COD     = B1.B1_COD "
		_sQuery += "    AND B2.B2_LOCAL   = D2.D2_LOCAL "
		_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD "
		_sQuery += "    AND D2.D2_LOJA    = A1.A1_LOJA "
		_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
		_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
		_sQuery += "    AND D2.D2_SERIE   = F2.F2_SERIE "
		_sQuery += "    AND D2.D2_CLIENTE = F2.F2_CLIENTE "
		_sQuery += "    AND D2.D2_LOJA    = F2.F2_LOJA "
		_sQuery += "    AND F4.F4_CALCLIT = 'S' " //20200325
		_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		_sQuery += "    AND B1.B1_SUBGPO  BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' "
		_sQuery += "    AND B1.B1_GRUPO   BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		_sQuery += "    AND  F2.F2_VEND1  BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
		_sQuery += "    AND F4.F4_CODIGO  BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
		_sQuery += "    AND D2.D2_COD     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
		_sQuery += "    AND D2.D2_LOCAL   BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
		_sQuery += " GROUP BY D2.D2_GRUPO, "
		_sQuery += "          B1.B1_SUBGPO , "
		_sQuery += "          B1.B1_DESC, "
		_sQuery += "          D2.D2_COD, "
		_sQuery += "          D2.D2_LOCAL ) "
	EndIf
	//memowrite("c:\query.txt", _sQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	Do While !(cTmpAlias)->(EOF())

		//ALIMENTA O ARQUIVO DE TABALHO
		DbSelectArea(cAliasTrb)
		DbSetOrder(2)
		If DbSeek((cTmpAlias)->CODPROD)
			RecLock(cAliasTrb,.F.)
			(cAliasTrb)->QUANT  += (cTmpAlias)->QUANT //Quantidade
			(cAliasTrb)->LITROS += (cTmpAlias)->LITROS //Litros
			MsUnlock(cAliasTrb)
		Else
			RecLock(cAliasTrb,.T.)
			(cAliasTrb)->ALX       := (cTmpAlias)->ALX       // Almoxarifado
			(cAliasTrb)->GRUPO     := (cTmpAlias)->GRUPO     // Grupo do produto
			(cAliasTrb)->CODPROD   := (cTmpAlias)->CODPROD   // Codigo do produto
			(cAliasTrb)->B1_SUBGPO := (cTmpAlias)->B1_SUBGPO // Subgrupo do produto
			(cAliasTrb)->NOMPROD   := (cTmpAlias)->NOMPROD   // Descricao do produto
			(cAliasTrb)->QUANT     := (cTmpAlias)->QUANT     // Quantidade
			(cAliasTrb)->VALFAT    := (cTmpAlias)->VALFAT    // Valor Faturado
			(cAliasTrb)->VALICMS   := (cTmpAlias)->VALICMS   // Valor do ICMS
			(cAliasTrb)->LITROS    := (cTmpAlias)->LITROS    // Litros
			(cAliasTrb)->EST1      := (cTmpAlias)->EST1      // Estoque 1
			(cAliasTrb)->EST2 	  := (cTmpAlias)->EST2      // Estoque 2
			(cAliasTrb)->B1_QTDPL  := (cTmpAlias)->B1_QTDPL  // Quantidade
			MsUnlock(cAliasTrb)
		EndIf
		(cTmpAlias)->(DbSkip())
	End Do
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)

	//DEVOLUCOES
	//If 1 == 2 //20200709 klaus If mv_par08 == 2 .and. mv_par07 == 1

		_aAreaTmp := GetArea()
		cAliasD2 := GetNextAlias()
		
		_sQuery := ""
		_sQuery := " SELECT D1.D1_GRUPO AS GRUPO, "
		_sQuery += "        D1.D1_COD AS CODPROD, "
		_sQuery += "        SUM(D1.D1_QUANT) AS QUANTD, "
		//Troca_Segunda_Unidade _sQuery += "                SUM(D1.D1_QTSEGUM) AS LITROSD, " //
		_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS LITROSD, " 	
		_sQuery += "        SUM(D1.D1_TOTAL) AS TOTALD " //20200709 klaus
		_sQuery += " FROM "+RetSqlName("SD1")+" D1, "
		_sQuery += "      "+RetSqlName("SB1")+" B1, "
		_sQuery += "      "+RetSqlName("SA1")+" A1  "
		_sQuery += " WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
		_sQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
		_sQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
		_sQuery += "   AND D1.D_E_L_E_T_ = '' "
		_sQuery += "   AND A1.D_E_L_E_T_ = '' "
		_sQuery += "   AND B1.D_E_L_E_T_ = '' "
		_sQuery += "   AND D1.D1_FORNECE = A1.A1_COD "
		_sQuery += "   AND D1.D1_LOJA    = A1.A1_LOJA "
		_sQuery += "   AND A1.A1_VEND    BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"' "
		_sQuery += "   AND D1.D1_TIPO    = 'D' "
		//	_sQuery += "   AND D1.D1_CF      IN ('1411','1949') "
		//20150507 - foi definido deixar apenas devolução de venda, pois 1949 pega também retorno de bonificação.
//		_sQuery += "    AND D1.D1_CF      IN ('1411') "
        _sQuery += "    AND D1.D1_TES    IN ("+GETMV("DW_FB601LT")+")"		//alterado 31/07
		_sQuery += "   AND D1.D1_COD     = B1.B1_COD "
		_sQuery += "   AND B1.B1_GRUPO   BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		_sQuery += "   AND B1.B1_SUBGPO  BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"' "
		_sQuery += "   AND D1.D1_COD     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
		_sQuery += "   AND D1.D1_LOCAL   BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
		//_sQuery += "   AND D1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		If mv_par19 == 1
			_sQuery += "    AND D1.D1_DATORI BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		Else
			_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
		Endif
		_sQuery += " GROUP BY D1.D1_GRUPO, "
		_sQuery += "          D1.D1_COD "
		_sQuery += " ORDER BY D1.D1_GRUPO, "
		_sQuery += "          D1.D1_COD "
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cAliasD2,.F.,.F.)	
		DbSelectArea(cAliasD2)
		Do While !(cAliasD2)->(EOF())
			//TIRA AS DEVOLUCOES DO ARQUIVO TEMPORARIO
			DbSelectArea(cAliasTrb)
			DbSetOrder(2)
			//20200326 If 
			DbSeek((cAliasD2)->CODPROD)
			if found()
				//msgalert("val "+(cAliasD2)->CODPROD+" "+str((cAliasD2)->LITROSD))
				RecLock(cAliasTrb, .F.)
				(cAliasTrb)->QUANT   -= (cAliasD2)->QUANTD
				(cAliasTrb)->LITROS  -= (cAliasD2)->LITROSD
				(cAliasTrb)->VALFAT  -= (cAliasD2)->TOTALD //20200709 klaus
				MsUnlock(cAliasTrb)
			else
				//msgalert("nao achou "+(cAliasD2)->CODPROD+" "+str((cAliasD2)->LITROSD))
				
				RecLock(cAliasTrb,.T.)
			(cAliasTrb)->ALX       := "01"//(cTmpAlias)->ALX       // Almoxarifado
			(cAliasTrb)->GRUPO     := (cAliasD2)->GRUPO//(cTmpAlias)->GRUPO     // Grupo do produto
			(cAliasTrb)->CODPROD   := (cAliasD2)->CODPROD  // Codigo do produto
			(cAliasTrb)->B1_SUBGPO := ""//(cTmpAlias)->B1_SUBGPO // Subgrupo do produto
			(cAliasTrb)->NOMPROD   := ""//(cTmpAlias)->NOMPROD   // Descricao do produto
			(cAliasTrb)->QUANT     := (cAliasD2)->QUANTD * -1     // Quantidade
			(cAliasTrb)->VALFAT    := (cAliasD2)->TOTALD *-1 //(cTmpAlias)->VALFAT    // Valor Faturado //20200709 klaus era fixo 0
			(cAliasTrb)->VALICMS   := 0//(cTmpAlias)->VALICMS   // Valor do ICMS
			(cAliasTrb)->LITROS    := (cAliasD2)->LITROSD *-1   // Litros
			(cAliasTrb)->EST1      := 0//(cTmpAlias)->EST1      // Estoque 1
			(cAliasTrb)->EST2 	  := 0//(cTmpAlias)->EST2      // Estoque 2
			(cAliasTrb)->B1_QTDPL  := 0//(cTmpAlias)->B1_QTDPL  // Quantidade
			MsUnlock(cAliasTrb)
			EndIf
			(cAliasD2)->(dbskip())	   
		EndDo
		(cAliasD2)->(DbCloseArea())
		RestArea(_aAreaTmp)
	//EndIf

	DbSelectArea(cAliasTrb)
	(cAliasTrb)->(DbGoTop())
	ProcRegua(LastRec())

	//INICIO DA IMPRESSAO
	DbSelectArea(cAliasTrb)
	(cAliasTrb)->(DbGoTop())

	DbSelectArea(cAliasTrb)
	(cAliasTrb)->(DbSetOrder(1))
	(cAliasTrb)->(DbGoTop())
	While !(cAliasTrb)->(EOF())

		IncProc("Imprimindo faturamento...")

		If li>=60
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
			@ li, 000 psay "Vendedor de "+ALLTRIM(mv_par13)+" ate "+ALLTRIM(mv_par14)+" Data de: "+DTOC(mv_par01) +" ate "+ DTOC(mv_par02)
			li += 1
		Endif

		If (cAliasTrb)->GRUPO != _cGrupo
			DbSelectArea("SBM")
			DbSetOrder(1)
			If (DbSeek(xFilial("SBM")+(cAliasTrb)->GRUPO))
				_DscGrp := ALLTRIM(SBM->BM_DESC)
			EndIf
			@ li, 000 Psay "Grupo  : "+(cAliasTrb)->GRUPO+" - "+_DscGrp
			li += 1
			_cGrupo := (cAliasTrb)->GRUPO
		EndIf

		If mv_par08 == 1

			If((cAliasTrb)->QUANT - ((cAliasTrb)->EST1 + (cAliasTrb)->EST2)) > 0
				_sinT := '-'
			Else
				_sinT := '+'
			EndIf

			@ li, 000 PSAY left((cAliasTrb)->CODPROD,6)
			@ li, 010 PSAY (cAliasTrb)->NOMPROD
			@ li, 044 PSAY (cAliasTrb)->B1_QTDPL                                         PICTURE "@E 9,999.99" 
			@ li, 055 PSAY (cAliasTrb)->QUANT                                            PICTURE "@E 999,999.99"
			@ li, 070 PSAY ((cAliasTrb)->EST1+(cAliasTrb)->EST2)                         PICTURE "@E 99,999.99"
			@ li, 081 PSAY PADL(_sinT+ALLTRIM(TRAN(ABS((cAliasTrb)->QUANT-((cAliasTrb)->EST1+(cAliasTrb)->EST2)),"@E 99,999,999.99")),9,' ')
			@ li, 093 PSAY PADL(_sinT+ALLTRIM(TRAN(ABS((cAliasTrb)->QUANT-((cAliasTrb)->EST1+(cAliasTrb)->EST2))/(cAliasTrb)->B1_QTDPL, "@E 99,99,999.99")),9,' ')
			@ li, 104 PSAY (cAliasTrb)->LITROS                                           PICTURE "@E 99,999,999.99"
			//@ li, 125 PSAY (cAliasTrb)->VALICMS+(cAliasTrb)->VALFAT                      PICTURE "@E 9,999,999.99"
			@ li, 125 PSAY (((cAliasTrb)->EST1+(cAliasTrb)->EST2)/(cAliasTrb)->B1_QTDPL) PICTURE "@E 999.99" 
			//@ li, 140 PSAY (((cAliasTrb)->EST1+(cAliasTrb)->EST2)/(cAliasTrb)->B1_QTDPL) PICTURE "@E 999.99"
			@ li, 140 PSAY ((cAliasTrb)->QUANT/(cAliasTrb)->B1_QTDPL)                    PICTURE "@E 999.99" 
			//	@ li, 150 PSAY ((cAliasTrb)->QUANT/(cAliasTrb)->B1_QTDPL)                    PICTURE "@E 999.99"

			li += 1

		Endif

		// total de palets por grupo
		_totpgr := _totpgr + (((cAliasTrb)->EST1+(cAliasTrb)->EST2)/(cAliasTrb)->B1_QTDPL)

		// total da divisao de palet
		_totspa := _totspa + round((cAliasTrb)->QUANT / (cAliasTrb)->B1_QTDPL , 2)   

		For x:=1 to 5
			//ARMAZENA EM UM ARRAY OS TOTAIS POR GRUPO
			Do Case 
				Case x == 1
				aTotGrp[x] += (cAliasTrb)->QUANT
				Case x == 2 
				aTotGrp[x] += ((cAliasTrb)->EST1 + (cAliasTrb)->EST2)
				Case x == 3     

				aTotGrp[x] += ((cAliasTrb)->QUANT - ((cAliasTrb)->EST1 + (cAliasTrb)->EST2))
				Case x == 4 
				aTotGrp[x] += (cAliasTrb)->LITROS
				Case x == 5
				aTotGrp[x] += ((cAliasTrb)->VALFAT + (cAliasTrb)->VALICMS)
			End Case

			//ARMAZENA EM UM ARRAY OS TOTAIS GERAIS
			Do Case
				Case x == 1
				aTotGer[x] += (cAliasTrb)->QUANT
				Case x == 2
				aTotGer[x] += ((cAliasTrb)->EST1 + (cAliasTrb)->EST2)
				Case x == 3
				aTotGer[x] += ((cAliasTrb)->QUANT - ((cAliasTrb)->EST1 + (cAliasTrb)->EST2))
				Case x == 4
				aTotGer[x] += (cAliasTrb)->LITROS
				Case x == 5
				aTotGer[x] += ((cAliasTrb)->VALFAT + (cAliasTrb)->VALICMS)
			EndCase
		Next

		(cAliasTrb)->(DbSkip())

		If (cAliasTrb)->GRUPO <> _cGrupo
			If ((aTotGrp[1]-aTotGrp[2]) > 0)
				_sinF := '-'
			Else
				_sinF := '+'
			EndIf

			@ li, 000 PSAY "Total do Grupo  : "+_cGrupo
			@ li, 050 PSAY aTotGrp[1] PICTURE "@E 999,999,999.99"
			@ li, 064 PSAY aTotGrp[2] PICTURE "@E 999,999,999.99"
			@ li, 078 PSAY _sinF
			@ li, 079 PSAY aTotGrp[3] PICTURE "@E 999,999,999.99"
			@ li, 102 PSAY aTotGrp[4] PICTURE "@E 999,999,999.99"
			@ li, 121 PSAY aTotGrp[5] PICTURE "@E 999,999,999.99"

			@ li, 134 PSAY _totpgr PICTURE "@E 9,999.99"
			@ li, 144 PSAY _totspa PICTURE "@E 9,999.99"

			For x:=1 to 5
				aTotGrp[x] := 0
			Next
			li += 2

			_totpge := _totpge + _totpgr      
			_totgsp := _totgsp + _totspa
			//
			_totpgr := 0
			_tptspa := 0

		Endif

		_sinT := ''
		_sinF := ''

	EndDo

	If li>=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
		@ li, 000 PSAY "Data de: "+DTOC(mv_par01)+" ate "+DTOC(mv_par02)
	Endif

	li += 1
	@ li, 000 PSAY "Total Geral     : "
	If(aTotGer[1] - aTotGer[2]) > 0
		_sinG := '-'
	Else
		_sinG := '+'
	EndIf
	@ li, 050 PSAY aTotGer[1] PICTURE "@E 999,999,999.99"
	@ li, 064 PSAY aTotGer[2] PICTURE "@E 999,999,999.99"
	@ li, 078 PSAY _sinG
	@ li, 079 PSAY aTotGer[3] PICTURE "@E 999,999,999.99"
	@ li, 102 PSAY aTotGer[4] PICTURE "@E 999,999,999.99"
	@ li, 121 PSAY aTotGer[5] PICTURE "@E 999,999,999.99"
	@ li, 133 PSAY _totpge    PICTURE "@E 99,999.99"

	If (aReturn[5]==1)
		Set Print to
		dbCommitall()
		ourspool(wnrel)
	EndIf

	MS_Flush()

Return

//Cria Perguntas no SX1
Static Function _ValidPerg()

	local _aArea  := GetArea()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3   GRPSXG
	AADD(_aRegs,{cPerg, "01", "Data inicio                  ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "02", "Data final                   ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "03", "Grupo de                     ?", "",    "",    "mv_ch3", "C", 04, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
	AADD(_aRegs,{cPerg, "04", "Grupo ate                    ?", "",    "",    "mv_ch4", "C", 04, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SBM", ""})
	AADD(_aRegs,{cPerg, "05", "Produto de                   ?", "",    "",    "mv_ch5", "C", 15, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
	AADD(_aRegs,{cPerg, "06", "Produto ate                  ?", "",    "",    "mv_ch6", "C", 15, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})
	AADD(_aRegs,{cPerg, "07", "Considera Devolucao (Sint.)  ?", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",   "mv_par07", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "08", "Analitico/Sintetico          ?", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Analitico",  "",           "",           "",   "",   "Sintetico",  "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "09", "Tes de Saida  De             ?", "",    "",    "mv_ch9", "C", 03, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF4", ""})
	AADD(_aRegs,{cPerg, "10", "Tes de Saida Ate             ?", "",    "",    "mv_cha", "C", 03, 0,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF4", ""})
	AADD(_aRegs,{cPerg, "11", "Almoxarifado  De             ?", "",    "",    "mv_chb", "C", 02, 0,  0,     "G", "",   "mv_par11", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "12", "Almoxarifado Ate             ?", "",    "",    "mv_chc", "C", 02, 0,  0,     "G", "",   "mv_par12", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "13", "Vendedor De                  ?", "",    "",    "mv_chd", "C", 06, 0,  0,     "G", "",   "mv_par13", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg, "14", "Vendedor Ate                 ?", "",    "",    "mv_che", "C", 06, 0,  0,     "G", "",   "mv_par14", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg, "15", "Sub Grupo De                 ?", "",    "",    "mv_chf", "C", 02, 0,  0,     "G", "",   "mv_par15", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "Z6 ", ""})
	AADD(_aRegs,{cPerg, "16", "Sub Grupo Ate                ?", "",    "",    "mv_chg", "C", 02, 0,  0,     "G", "",   "mv_par16", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "Z6 ", ""})
	AADD(_aRegs,{cPerg, "17", "Data Retr Inicio             ?", "",    "",    "mv_chh", "D", 08, 0,  0,     "G", "",   "mv_par17", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "18", "Data Retr Final              ?", "",    "",    "mv_chi", "D", 08, 0,  0,     "G", "",   "mv_par18", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "19", "Data da Devolução            ?", "",    "",    "mv_chj", "N", 01, 0,  1,     "C", "",   "mv_par19", "Dt.Origem",  "",           "",           "",   "",   "D.Digitacao","",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg+_aRegs[_i, 2])
			RecLock ("SX1",.T.)
		Else
			RecLock ("SX1",.F.)
		EndIf
		For _j:=1 to FCount()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j<=Len (_aRegs[_i]) .And. LEFT(Fieldname(_j),6) != "X1_CNT" .And. Fieldname(_j) != "X1_PRESEL"
				FieldPut (_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock("SX1")
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while !eof() .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			DBDelete()
			msunlock("SX1")
		endif
		DbSkip()
	enddo

	restarea(_aArea)

Return
