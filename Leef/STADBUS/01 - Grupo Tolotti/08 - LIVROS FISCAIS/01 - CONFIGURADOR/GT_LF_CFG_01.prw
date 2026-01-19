#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'PROTHEUS.CH'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑ|Programa  GTLFCFG1 | Versใo 001 |Autor Dario Jr  | Data   21/08/21  |  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑ|Desc.     | Fun็๕es para uso nas f๓rmulas dos m๓dulos Materiais        บฑฑ
ฑฑ|          | Tabela SM4   		               						  บฑฑ
ฑฑ|          |                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑ|Uso       | PROTHEUS                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ|Obs:      | GTLFCFG1 - FUNวรO PARA TRAZER DADOS DA TABELA SFT		  บฑฑ
ฑฑ|          |                                    						  บฑฑ
ฑฑ|          |                                    						  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ|Analista  | Data	    Manutencao Efetuada                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ|          |   /  /  |                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////	GTLFCFG1	///////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
USER FUNCTION GTLFCFG1(cDescFun,aParam)
Local xRet
Local cQry      :=  ""
Local aRetQry   :=  {}

DO CASE 
    Case    cDescFun    ==  "MSGLF_ENT_CFOP_5117"
        cQry    :=  "	SELECT		DISTINCT	SFT1.FT_NFORI,SFT1.FT_SERORI,SFT2.FT_ENTRADA	"
        cQry    +=  "	FROM		"   + RetSqlName("SFT")   +   "	AS	SFT1	"
        cQry    +=  "	INNER JOIN	"   + RetSqlName("SFT")   +   "	AS	SFT2	"
        cQry    +=  "	ON			SFT1.FT_FILIAL	=	SFT2.FT_FILIAL	"
        cQry    +=  "	AND			SFT1.FT_CLIEFOR	=	SFT2.FT_CLIEFOR	"
        cQry    +=  "	AND			SFT1.FT_LOJA	=	SFT2.FT_LOJA	"
        cQry    +=  "	AND			SFT1.FT_SERORI	=	SFT2.FT_SERIE	"
        cQry    +=  "	AND			SFT1.FT_NFORI	=	SFT2.FT_NFISCAL	"
        cQry    +=  "	WHERE		SFT1.FT_FILIAL	=	'"  +   cFilAnt  +   "'	"
        cQry    +=  "	AND			SFT1.FT_CLIEFOR	=	'"  +   aParam[1]  +   "'	"
        cQry    +=  "	AND			SFT1.FT_LOJA	=	'"  +   aParam[2]  +   "'	"
        cQry    +=  "	AND			SFT1.FT_SERIE	=	'"  +   aParam[3]  +   "'	"
        cQry    +=  "	AND			SFT1.FT_NFISCAL	=	'"  +   aParam[4]  +   "'	"
        cQry    +=  "	AND			SFT1.D_E_L_E_T_	=	''	"
        cQry    +=  "	AND			SFT2.D_E_L_E_T_	=	''	"

        aRetQry := U_Qry2Array(cQry)

        xRet    :=  "REFERENTE NF "     +   aRetQry[1,1]  //  NF ORIGEM
        xRet    +=  "/"                 +   aRetQry[1,2]  //  SERIE ORIGEM
        xRet    +=  " REGISTRADA EM "   +   DToC(aRetQry[1,3])  //  DATA DE DIGITAวรO (ENTRADA) DA NF ORIGEM
END CASE

RETURN(xRet)
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
