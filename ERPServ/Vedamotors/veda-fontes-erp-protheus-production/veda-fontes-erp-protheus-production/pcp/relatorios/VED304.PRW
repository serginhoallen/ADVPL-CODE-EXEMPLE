#include "protheus.ch"
#include "topconn.ch"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VED304    ∫Autor  ≥Willian Wamser Rosa    ∫ Data ≥          02/09/19∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc: ACOMPANHAMENTO DIARIO DE ESTATISTICAS DO PCP - OPS x ITENS POR CATEGORIAS∫±±
±±∫          ≥                                                                    ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                                 ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function VED304()
**********************
	Local oReport
	Local cPerg	:= 'VED304'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	oReport := TReport():New('VED304',"RelatÛrio de OPS x ITENS POR CATEGORIAS",,{|oReport| PrintReport(oReport)},"RelatÛrio de OPS x ITENS POR CATEGORIAS")
	oReport:SetLandscape()	
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"OPS X ITENS",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

	//monta cabeÁalho

	TRCell():New(oSection1,"DATA"		        ,"QRY","DATA"	   		,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_MAQ"       		,"QRY","OPS M·quinas"	,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PC_MAQ"				,"QRY","PC M·quinas"	,,07,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"OPS_BORRAC"	    	,"QRY","OPS Borrachas"  ,,60,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PC_BORRAC"			,"QRY","PC Borrachas"	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"OPS_PINT"			,"QRY","OPS Pintura"	,,12,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"PC_PINT"		    ,"QRY","PC Pintura"	  	,,08,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"OPS_AVUL"	    	,"QRY","OPS Avulsas"	,,10,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_AVUL"		    ,"QRY","PC Avulsas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_JUNTAS"		    ,"QRY","OPS Juntas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_JUNTAS"		    ,"QRY","PC Juntas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_JOGOS"		    ,"QRY","OPS Jogos"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_JOGOS"		    ,"QRY","PC Jogos"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"MEDIA_PCS"		    ,"QRY","MÈdia PCS"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TOTAL_OPS"		    ,"QRY","Total OPS"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TOTAL_PC"		    ,"QRY","Total PC"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_ABERT"			,"QRY","OPS Abertas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_ABERT" 			,"QRY","PC Abertas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_IND"			,"QRY","OPS Industria"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_IND"				,"QRY","PC Industria"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ENCERRADAS"	    	,"QRY","Encerradas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_MAQ1"			,"QRY","OPS M·quinas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_MAQ1"			,"QRY","PC M·quinas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_BORRAC1"		,"QRY","OPS Borrachas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_BORRAC1"			,"QRY","PC Borrachas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_PINT1"			,"QRY","OPS Pintura"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_PINT1"		    ,"QRY","PC Pintura"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_AVUL1"			,"QRY","OPS Avulsas"	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_AVUL1"		    ,"QRY","PC Avulsas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_JUNTAS1"		,"QRY","OPS Juntas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_JUNTAS1"		    ,"QRY","PC Juntas"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"OPS_JOGOS1"		    ,"QRY","OPS Jogos"	    ,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"PC_JOGOS1"		    ,"QRY","PC Jogos"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TOTAL_OPS1"		    ,"QRY","Total OPS"	   	,,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"TOTAL_PC1"		    ,"QRY","Total PC"	   	,,50,.F.,/*{|| code-block de impressao }*/)
	oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
	Local oSection1 := oReport:Section(1) 
	Local cQuery:=""
	//consulta SQL

//--**************** QUERY PARA GERACAO DE RELATORIO PARA DIRECAO *****************--
//--** ACOMPANHAMENTO DIARIO DE ESTATISTICAS DO PCP - OPS x ITENS POR CATEGORIAS **--
//--*******************************************************************************--

/*cQuery +="DECLARE"
cQuery +="               @PC_MAQU           REAL, "// PECAS PRODUCAO, MAQUINAS
cQuery +="               @PC_BORR            REAL, "// PECAS PRODUCAO BORRACHAS (A.13)
cQuery +="               @PC_EMBA            REAL, "// PECAS EMBALAGEM
cQuery +="               @PC_ANEI              REAL, "// ANEIS DO GRUPO B.03
cQuery +="               @PC_PINT              REAL, "// PECAS PARA PINTURA, NAO ENVOLVE PRODUTO 'MA009T'
cQuery +="               @PC_JUNT             REAL, "// PECAS EMBALADAS EM CARTELAS (OPERAC X5)
cQuery +="               @PC_JOGO            REAL, "// PECAS EM JOGOS
cQuery +="               @PC_INDU             REAL, "// PECAS PARA INDUSTRIA
cQuery +="               @PC_ABER             REAL, "// PECAS ABERTAS NO DIA ATUAL
         //---------------------------------------------------------------------------------------------------
cQuery +="               @OP_MAQU REAL, @OP_EMBA REAL, @OP_ANEI REAL, @OP_PINT REAL, @OP_JUNT REAL, @OP_BORR REAL,"
cQuery +="               @OP_JOGO REAL, @OP_INDU REAL, @OP_ABER REAL, @ENPC_MAQU          REAL, @ENPC_BORR REAL, @ENPC_EMBA REAL,"
cQuery +="               @ENPC_ANEI REAL, @ENPC_PINT       REAL, @ENPC_JUNT REAL, @ENPC_JOGO REAL, @ENPC_INDU REAL,             "
        // ---------------------------------------------------------------------------------------------------
cQuery +="               @ENOP_MAQU REAL, @ENOP_EMBA REAL, @ENOP_ANEI REAL, @ENOP_PINT REAL, @ENOP_JUNT REAL, @ENOP_BORR REAL,"
cQuery +="               @ENOP_JOGO REAL, @ENOP_INDU REAL, @DATA VARCHAR(10), "+dData+" VARCHAR(8)"
//--*******************************************************************************--
cQuery +="SET          @DATA = '"+dtos(mv_par01)+"'"*/

//--*******************************************************************************--
//--********************* NAO ALTERAR DESTE PONTO PARA BAIXO **********************--
//--*******************************************************************************--

local nOpMaqu:=0
local nOpBorr:=0
local nOpEmba:=0
local nOpAnei:=0
local nOpPint:=0
local nOpJunt:=0
local nOpJogo:=0
local nOpIndu:=0
local nOpAber:=0
local nPcMaqu:=0
local nPcBorr:=0
local nPcEmba:=0
local nPcAnei:=0
local nPcPint:=0
local nPcJunt:=0
local nPcJogo:=0
local nPcIndu:=0
local nPcAber:=0
local nEnopMaqu:=0
local nEnopBorr:=0
local nEnopEmba:=0
local nEnopAnei:=0
local nEnopPint:=0
local nEnopJunt:=0
local nEnopJogo:=0
local nEnopIndu:=0
local nEnpcMaqu:=0
local nEnpcBorr:=0
local nEnpcEmba:=0
local nEnpcAnei:=0
local nEnpcPint:=0
local nEnpcJunt:=0
local nEnpcJogo:=0
local nEnpcIndu:=0
local dData:= dtos(mv_par01)
local cQuery :=""

cQuery +="                              SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_MAQU"
cQuery +="                               FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                               WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                               AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND NOT B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif
	
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpMaqu:= QRY->OP_MAQU

cQuery :=""
cQuery +="                             SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_BORR "
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif
	
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpBorr:= QRY->OP_BORR

cQuery :=""
cQuery +="                             SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_EMBA "
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = ''"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpEmba:= QRY->OP_EMBA

cQuery :=""
cQuery +="         SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_ANEI"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND B1_GRUPO = 'B.03' AND LEFT(B1_DESC,3) = 'ANE'"
cQuery +="                              AND LEFT(C2_PRODUTO,1) = 'S'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpAnei:= QRY->OP_ANEI

cQuery :=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_PINT "
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' "
cQuery +="                              INNER JOIN SG2010  G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = '' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND G2_OPERAC IN ('Q3','Q5','Q8') AND C2_PRODUTO NOT IN ('MA009T', 'MA023T')"


If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpPint:= QRY->OP_PINT

cQuery :=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_JUNT "
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              INNER JOIN SG2010 G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = ''  "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND G2_OPERAC = 'X5'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpJunt:= QRY->OP_JUNT

cQuery :=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_JOGO"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_UM = 'JG' AND C2_DATRF = ''"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpJogo:= QRY->OP_JOGO

cQuery :=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) OP_INDU"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_NOMCLI <> ' ' AND C2_DATRF = ''"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpIndu:= QRY->OP_INDU

cQuery :=""
cQuery +="			SELECT COUNT (DISTINCT C2_NUM) OP_ABER"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_EMISSAO = "+dData+" AND C2_UM NOT IN ('M2', 'KG', 'M', 'L')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nOpAber:= QRY->OP_ABER

//--============================================--
//--============================================--
cQuery :=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_MAQU"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND NOT B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcMaqu:= QRY->PC_MAQU

cQuery :=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_BORR"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcBorr:= QRY->PC_BORR

cQuery :=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_EMBA "
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = ''"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcEmba:= QRY->PC_EMBA

cQuery :=""
cQuery +="			SELECT ISNULL(SUM(CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_ANEI"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND B1_GRUPO = 'B.03' AND LEFT(B1_DESC,3) = 'ANE'"
cQuery +="                              AND LEFT(C2_PRODUTO,1) = 'S'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcAnei:= QRY->PC_ANEI

cQuery :=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END),0) PC_PINT"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' "
cQuery +="                              INNER JOIN SG2010  G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = '' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND G2_OPERAC IN ('Q3','Q5','Q8') AND C2_PRODUTO NOT IN ('MA009T', 'MA023T')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcPint:= QRY->PC_PINT

cQuery :=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_JUNT"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              INNER JOIN SG2010 G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = ''  "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = '' AND G2_OPERAC = 'X5'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcJunt:= QRY->PC_JUNT

cQuery:=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_JOGO"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_UM = 'JG' AND C2_DATRF = ''"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcJogo:= QRY->PC_JOGO


cQuery:=""
cQuery +="			SELECT ISNULL(SUM (CASE WHEN C2_UM = 'ML' THEN (C2_QUANT*1000)-(C2_QUJE*1000) ELSE (C2_QUANT - C2_QUJE) END), 0) PC_INDU"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_NOMCLI <> ' ' AND C2_DATRF = '' AND C2_UM NOT IN ('L ', 'KG', 'M2')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcIndu:= QRY->PC_INDU

cQuery:=""
cQuery +="			SELECT ROUND(SUM(CASE WHEN C2_UM = 'ML' THEN C2_QUANT*1000 ELSE C2_QUANT END),2) PC_ABER"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_EMISSAO = "+dData+" AND C2_UM NOT IN ('M2', 'KG', 'M', 'L')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nPcAber:= QRY->PC_ABER

//--*******************************************************************************--
//--*******************************************************************************--

cQuery:=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_MAQU"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+" AND NOT B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopMaqu:= QRY->ENOP_MAQU

cQuery:=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_BORR"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL <> '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+" AND B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopBorr:= QRY->ENOP_BORR

cQuery:=""
cQuery +="			SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_EMBA"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+""

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopEmba:= QRY->ENOP_EMBA

cQuery:=""
cQuery +="				SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_ANEI"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND C2_LOCAL = '01' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+" AND B1_GRUPO = 'B.03' AND LEFT(B1_DESC,3) = 'ANE'"
cQuery +="                              AND LEFT(C2_PRODUTO,1) = 'S'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopAnei:= QRY->ENOP_ANEI

cQuery:=""
cQuery +="				SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_PINT"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' "
cQuery +="                              INNER JOIN SG2010  G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = '' "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+" AND G2_OPERAC IN ('Q3','Q5','Q8') AND C2_PRODUTO NOT IN ('MA009T', 'MA023T')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopPint:= QRY->ENOP_PINT

cQuery:=""
cQuery +="          	SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_JUNT"
cQuery +="                              FROM SC2010 C2 INNER JOIN SB1010 B1 ON C2_PRODUTO = B1_COD AND B1_FILIAL = '  ' AND C2_LOCAL = B1_LOCPAD"
cQuery +="                              INNER JOIN SG2010 G2 ON C2_PRODUTO = G2_PRODUTO AND C2_ROTEIRO = G2_CODIGO"
cQuery +="                              WHERE C2.D_E_L_E_T_ = '' AND          B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = ''  "
cQuery +="                              AND C2_FILIAL IN ('01','03') AND C2_UM <> 'JG' AND C2_DATRF = "+dData+" AND G2_OPERAC = 'X5'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopJunt:= QRY->ENOP_JUNT

cQuery:=""
cQuery +="				SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_JOGO"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_UM = 'JG' AND C2_DATRF = "+dData+""

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopJogo:= QRY->ENOP_JOGO

cQuery:=""
cQuery +="				SELECT COUNT (C2_NUM+C2_ITEM+C2_SEQUEN) ENOP_INDU"
cQuery +="                              FROM SC2010"
cQuery +="                              WHERE D_E_L_E_T_ = '' AND C2_NOMCLI <> ' ' AND C2_DATRF = "+dData+""

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnopIndu:= QRY->ENOP_INDU

//--============================================--
//--============================================--

cQuery:=""
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0)  ENPC_MAQU"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND H6_LOCAL <> '01' AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR') AND NOT B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcMaqu:= QRY->ENPC_MAQU

cQuery:=""
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_BORR"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND H6_LOCAL <> '01' AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR') AND B1_GRUPO = 'A.13'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcBorr:= QRY->ENPC_BORR

cQuery:=""
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_EMBA"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND H6_LOCAL = '01' AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcEmba:= QRY->ENPC_EMBA


cQuery:=""                               
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_ANEI"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND H6_LOCAL = '01' AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR') AND B1_GRUPO = 'B.03' AND LEFT(B1_DESC,3) = 'ANE' AND LEFT(H6_PRODUTO,1) = 'S' "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcAnei:= QRY->ENPC_ANEI

cQuery:="" 	                           
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_PINT"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD "
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = ''  "
cQuery +="                              AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR') AND H6_OPERAC IN ('Q3','Q5','Q8') AND H6_PRODUTO NOT IN ('MA009T', 'MA023T')"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcPint:= QRY->ENPC_PINT

cQuery:="" 	                               
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_JUNT"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD "
cQuery +="                              INNER JOIN SG2010 G2 ON H6_PRODUTO = G2_PRODUTO"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND G2.D_E_L_E_T_ = '' "
cQuery +="                              AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+"  "
cQuery +="                              AND B1_UM IN ('ML', 'UN', 'PR') AND G2_OPERAC = 'X5'"

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcJunt:= QRY->ENPC_JUNT

cQuery:="" 
cQuery +="				SELECT ISNULL(SUM(H6_QTDPROD), 0) ENPC_JOGO"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD "
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+" "
cQuery +="                              AND B1_UM = 'JG' "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcJogo:= QRY->ENPC_JOGO


cQuery:="" 
cQuery +="				SELECT ISNULL(SUM(CASE WHEN B1_UM = 'ML' THEN (H6_QTDPROD*1000) ELSE (H6_QTDPROD) END), 0) ENPC_INDU"
cQuery +="                              FROM SH6010 H6 INNER JOIN SB1010 B1 ON H6_PRODUTO = B1_COD AND H6_FILIAL = B1_FILIAL AND H6_LOCAL = B1_LOCPAD "
cQuery +="                              INNER JOIN SC2010 C2 ON H6_OP = (C2_NUM+C2_ITEM+C2_SEQUEN)"
cQuery +="                              WHERE H6.D_E_L_E_T_ = '' AND B1.D_E_L_E_T_ = '' AND C2.D_E_L_E_T_ = '' "
cQuery +="                              AND H6_FILIAL IN ('01','03') AND H6_DTAPONT = "+dData+"  "
cQuery +="                              AND B1_UM NOT IN ('L ', 'KG', 'M2') AND C2_NOMCLI <> ' ' "

If Select("QRY") > 0
	dbSelectARea("QRY")
	dbCloseArea()
Endif

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "QRY"
nEnpcIndu:= QRY->ENPC_INDU                               

//--*******************************************************************************--
//--*******************************************************************************--
/*cQuery +="SELECT"
cQuery +="               @DATA DATA,"
cQuery +="               @OP_MAQU + @OP_ANEI AS OPS_MAQ,"
cQuery +="               @PC_MAQU + @PC_ANEI AS PC_MAQ,"
cQuery +="               @OP_BORR AS OPS_BORRAC,"
cQuery +="               @PC_BORR AS PC_BORRAC,"
cQuery +="               @OP_PINT AS OPS_PINT,"
cQuery +="               @PC_PINT AS PC_PINT,"
cQuery +="               @OP_EMBA - @OP_ANEI - @OP_JUNT AS OPS_AVUL,"
cQuery +="               @PC_EMBA - @PC_ANEI - @PC_JUNT AS PC_AVUL,"
cQuery +="               @OP_JUNT AS OPS_JUNTAS,"
cQuery +="               @PC_JUNT AS PC_JUNTAS,"
cQuery +="               @OP_JOGO AS OPS_JOGOS,"
cQuery +="               @PC_JOGO AS PC_JOGOS,"
cQuery +="               (@PC_JOGO + @PC_BORR + @PC_JUNT + @PC_MAQU - @PC_ANEI - @PC_JUNT + @PC_MAQU)/"
cQuery +="               (@OP_JOGO + @OP_BORR + @OP_JUNT + @OP_MAQU - @OP_ANEI - @OP_JUNT + @OP_MAQU)  AS MEDIA_PCS,"
cQuery +="               (@OP_JOGO + @OP_BORR + @OP_JUNT + (@OP_MAQU - @OP_ANEI - @OP_JUNT) + @OP_MAQU) AS TOTAL_OPS,"
cQuery +="               (@PC_JOGO + @PC_BORR + @PC_JUNT + (@PC_MAQU - @PC_ANEI - @PC_JUNT) + @PC_MAQU) AS TOTAL_PC,"
cQuery +="               @OP_ABER AS OPS_ABERT,"
cQuery +="               @PC_ABER AS PC_ABERT,"
cQuery +="               @OP_INDU AS OPS_IND,"
cQuery +="               @PC_INDU AS PC_IND,"
cQuery +="               'ENCERRADAS' AS ENCERRADAS,"
cQuery +="               @ENOP_MAQU + @ENOP_ANEI AS OPS_MAQ,"
cQuery +="               @ENPC_MAQU + @ENPC_ANEI AS PC_MAQ,"
cQuery +="               @ENOP_BORR AS OPS_BORRAC,"
cQuery +="               @ENPC_BORR AS PC_BORRAC,"
cQuery +="               @ENOP_PINT AS OPS_PINT,"
cQuery +="               @ENPC_PINT AS PC_PINT,"
cQuery +="               @ENOP_EMBA - @ENOP_ANEI - @ENOP_JUNT AS OPS_AVUL,"
cQuery +="               @ENPC_EMBA - @ENPC_ANEI - @ENPC_JUNT AS PC_AVUL,"
cQuery +="               @ENOP_JUNT AS OPS_JUNTAS,"
cQuery +="               @ENPC_JUNT AS PC_JUNTAS,"
cQuery +="               @ENOP_JOGO AS OPS_JOGOS,"
cQuery +="               @ENPC_JOGO AS PC_JOGOS,"
cQuery +="               (@ENOP_MAQU + @ENOP_BORR + (@ENOP_EMBA - @ENOP_ANEI - @ENOP_JUNT) + @ENOP_JUNT + @ENOP_JOGO) AS TOTAL_OPS,"
cQuery +="               (@ENPC_MAQU + @ENPC_BORR + (@ENPC_EMBA - @ENPC_ANEI - @ENPC_JUNT) + @ENPC_JUNT + @ENPC_JOGO) AS TOTAL_PC"*/
	
	oSection1:CELL("DATA"):SetBlock({|| mv_par01 })

	oSection1:CELL("OPS_MAQ"):SetBlock({|| round(nOpMaqu + nOpAnei,2) })
	oSection1:CELL("PC_MAQ"):SetBlock({|| round(nPcMaqu + nPcAnei,2) })

	oSection1:CELL("OPS_BORRAC"):SetBlock({|| round(nOpBorr,2) })
	oSection1:CELL("PC_BORRAC"):SetBlock({|| round(nPcBorr,2) })

	oSection1:CELL("OPS_PINT"):SetBlock({|| round(nOpPint,2) })
	oSection1:CELL("PC_PINT"):SetBlock({|| round(nPcPint,2) })

	  
	oSection1:CELL("OPS_AVUL"):SetBlock({|| round(nOpEmba - nOpAnei - nOpJunt,2) })
	oSection1:CELL("PC_AVUL"):SetBlock({|| round(nPcEmba - nPcAnei - nPcJunt,2) })
	
	
	oSection1:CELL("OPS_JUNTAS"):SetBlock({|| round(nOpJunt,2) })
	oSection1:CELL("PC_JUNTAS"):SetBlock({|| round(nPcJunt,2) })

	oSection1:CELL("OPS_JOGOS"):SetBlock({|| round(nOpJogo,2) })
	oSection1:CELL("PC_JOGOS"):SetBlock({|| round(nPcJogo,2) })


	nPcsMedia:=((nPcJogo + nPcBorr + nPcJunt + nPcMaqu - nPcAnei - nPcJunt + nPcMaqu)/(nOpJogo + nOpBorr + nOpJunt + nOpMaqu - nOpAnei - nOpJunt + nOpMaqu))
	oSection1:CELL("MEDIA_PCS"):SetBlock({|| round(nPcsMedia,2) })

	nTotalOps:=(nOpJogo + nOpBorr + nOpJunt + (nOpMaqu - nOpAnei - nOpJunt) + nOpMaqu)
	oSection1:CELL("TOTAL_OPS"):SetBlock({|| round(nTotalOps,2) })

	nTotalPcs:=(nPcJogo + nPcBorr + nPcJunt + (nPcMaqu - nPcAnei - nPcJunt) + nPcMaqu)
	oSection1:CELL("TOTAL_PC"):SetBlock({|| round(nTotalPcs,2) })

	oSection1:CELL("OPS_ABERT"):SetBlock({|| round(nOpAber,2) })
	oSection1:CELL("PC_ABERT"):SetBlock({|| round(nPcAber,2) })

	oSection1:CELL("OPS_IND"):SetBlock({|| round(nOpIndu,2) })
	oSection1:CELL("PC_IND"):SetBlock({|| round(nPcIndu,2) })

	oSection1:CELL("ENCERRADAS"):SetBlock({|| "ENCERRADAS" }) //Encerradas

	oSection1:CELL("OPS_MAQ1"):SetBlock({|| round(nEnopMaqu - nEnopAnei,2) })
	oSection1:CELL("PC_MAQ1"):SetBlock({|| round(nEnpcMaqu - nEnpcAnei,2) })

	oSection1:CELL("OPS_BORRAC1"):SetBlock({|| round(nEnopBorr,2) })
	oSection1:CELL("PC_BORRAC1"):SetBlock({|| round(nEnpcBorr,2) })

	oSection1:CELL("OPS_PINT1"):SetBlock({|| round(nEnopPint,2) })
	oSection1:CELL("PC_PINT1"):SetBlock({|| round(nEnpcPint,2) })

	oSection1:CELL("OPS_AVUL1"):SetBlock({|| round(nEnopEmba - nEnopAnei - nEnopJunt,2) })
	oSection1:CELL("PC_AVUL1"):SetBlock({|| round(nEnpcEmba - nEnpcAnei - nEnpcJunt,2) })

	oSection1:CELL("OPS_JUNTAS1"):SetBlock({|| round(nEnopJunt,2) })
	oSection1:CELL("PC_JUNTAS1"):SetBlock({|| round(nEnpcJunt,2) })

	oSection1:CELL("OPS_JOGOS1"):SetBlock({|| round(nEnopJogo,2) })
	oSection1:CELL("PC_JOGOS1"):SetBlock({|| round(nEnpcJogo,2) })

	oSection1:CELL("TOTAL_OPS1"):SetBlock({|| round(nEnopMaqu + nEnopBorr +(nEnopEmba - nEnopAnei - nEnopJunt) + nEnopJunt + nEnopJogo,2) })
	oSection1:CELL("TOTAL_PC1"):SetBlock({|| round(nEnpcMaqu + nEnpcBorr +(nEnpcEmba - nEnpcAnei - nEnpcJunt) + nEnpcJunt + nEnpcJogo,2) })

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
	//coloca os registros na tela
		
		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		QRY->(dbSkip())
		
	End

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Data"	,"","","mv_ch1","D",8,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Data"},{""},{""})
		
Return