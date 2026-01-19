#include "protheus.ch"
#include "rwmake.ch"
#Include "FWPrintSetup.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "ERROR.CH"
#include "TOPCONN.CH"
#Include "RPTDEF.ch"
#include "Fileio.ch"

User Function CFATTA01()

	Local cQry := ""
	Local cQry2 := ""

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" //Apenas para setar o ambiente.

/*
	WRKSC7 := GetNextAlias()

	cQry2 := "SELECT * FROM SC7010 WHERE D_E_L_E_T_ <> '*' "

	Iif(Select("WRKSA2")>0,WRKSC7->(dbCloseArea()),Nil)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry2),"WRKSC7",.F.,.T.)
	WRKSC7->(dbGoTop())

	While WRKSC7->(!EoF())
		_cNomeUsr := UsrRetName(WRKSC7->C7_XUSERO)
/*
		cQry := "UPDATE SC7010 "
		cQry += "SET C7_XNOMEUS = '"+_cNomeUsr+"' "
		cQry += "FROM SC7010 AS SC7010  "
		cQry += "WHERE SC7010.C7_NUM = '"+WRKSC7->C7_NUM+"' AND SC7010.C7_FILIAL = '"+WRKSC7->C7_FILIAL+"' AND SC7010.D_E_L_E_T_ <> '*' "
 */       


	//	lret := TCSQLEXEC(cQry)

	//	WRKSC7->(DbSkip())
//	EndDo

    /*
	cQry := "UPDATE SC7010 "
	cQry += "SET SC7010.C7_XUSERO = SC7U.C7_XUSERO, SC7010.C7_USER = SC7U.C7_USER "
    cQry += "FROM SC7010 AS SC7010  "
	cQry += "INNER JOIN SC7010U AS SC7U ON SC7010.C7_NUM = SC7U.C7_NUM AND SC7U.D_E_L_E_T_ <> '*'  "
	cQry += "WHERE SC7010.C7_NUM = SC7U.C7_NUM AND SC7010.D_E_L_E_T_ <> '*' "
    */

	/*
	cQry := "UPDATE SE1010 "
	cQry += "SET SE1010.E1_ITEMCTA = SD2.D2_ITEMCC, SE1010.E1_CCUSTO = SD2.D2_CCUSTO "
	cQry += "FROM SE1010 AS SE1010  "
	cQry += "INNER JOIN SD2010 AS SD2 ON SE1010.E1_PREFIXO = SD2.D2_SERIE AND SD2.D2_DOC = SE1010.E1_NUM AND SD2.D2_CLIENTE = SE1010.E1_CLIENTE AND SD2.D2_LOJA = SE1010.E1_LOJA AND SE1010.E1_FILIAL = SD2.D2_FILIAL AND SD2.D_E_L_E_T_ <> '*'  "
	cQry += "WHERE SE1010.E1_TIPO = 'NF' "
	cQry += "AND SE1010.E1_ORIGEM = 'MATA460 ' "
	cQry += "AND SE1010.E1_PREFIXO = 'E' "
	cQry += "AND SE1010.E1_CCUSTO = '' "
	cQry += "AND SE1010.E1_ITEMCTA = '' "
	cQry += "AND SE1010.E1_EMISSAO >= '20250101' "
	cQry += "AND SE1010.D_E_L_E_T_ <> '*' "
	*/
/*
	cQry := "UPDATE SFT010  "
	cQry += "SET FT_BASEPIS = FT_VALCONT, FT_BASECOF=FT_VALCONT "
	cQry += "WHERE SFT010.D_E_L_E_T_ <> '*' AND  "
	cQry += "FT_ENTRADA BETWEEN '20250201' and '20250228'  "
	cQry += "AND FT_TIPOMOV = 'S'  "
	cQry += "AND FT_SERIE = 'E' AND FT_DTCANC = '' "
*/
/*
	cQry := "UPDATE SF3010  "
	cQry += "SET F3_REPROC = 'N'  "
	cQry += "WHERE   "
	cQry += "SF3010.D_E_L_E_T_ <> '*' AND   "
	cQry += "F3_ENTRADA BETWEEN '20250201' and '20250228'   "
	cQry += "AND F3_SERIE = 'E' AND F3_DTCANC = ''  "
	cQry += "AND F3_TIPO = 'S'  "
*/
	/*
	cQry := "UPDATE SB1020 SET SB1020.B1_XMODELO = SB1020S.B1_XMOD, SB1020.B1_XIMPMAN = SB1020S.B1_XIMP, SB1020.B1_XFACTOR = SB1020S.B1_XFACT, SB1020.B1_XIO = SB1020S.B1_XIO, SB1020.B1_XTYPE1 = SB1020S.B1_TYPE1, SB1020.B1_XTYPE = SB1020S.B1_TYPE, SB1020.B1_XREF1 = SB1020S.B1_XREF  "
	cQry += "FROM SB1020 "
	cQry += "INNER JOIN SB1020S " 
	cQry += "ON SB1020.B1_COD = SB1020S.B1_COD AND SB1020S.D_E_L_E_T_ <> '*' "
	cQry += "WHERE SB1020.D_E_L_E_T_ <> '*' "
	*/
	/*
	cQry := "UPDATE SB1010 SET B1_MSBLQL = '1'                "
	cQry += " WHERE B1_COD IN ('07498    ', "
	cQry += "'1405     ',                              "
	cQry += "'SV0005   ',                              "
	cQry += "'SV0006   ',                              "
	cQry += "'SV0049   ',                              "
	cQry += "'SV0054   ',                              "
	cQry += "'SV0057   ',                              "
	cQry += "'SV0081   ',                              "
	cQry += "'SV0085   ',                              "
	cQry += "'SV0092   ',                              "
	cQry += "'SV0094   ',                              "
	cQry += "'SV0095   ',                              "
	cQry += "'SV0106   ',                              "
	cQry += "'SV07021  ',                              "
	cQry += "'COSV0003 ',                              "
	cQry += "'SV0029   ',                              "
	cQry += "'SV0031   ',                              "
	cQry += "'SV0050   ',                              "
	cQry += "'SV0068   ',                              "
	cQry += "'SV0142   ',                              "
	cQry += "'COSV0023 ',                              "
	cQry += "'SV0131   ',                              "
	cQry += "'COSV0036 ',                              "
	cQry += "'043      ',                              "
	cQry += "'SV0036   ',                              "
	cQry += "'SV0039   ',                              "
	cQry += "'SV0073   ',                              "
	cQry += "'SV0075   ',                              "
	cQry += "'SV0076   ',                              "
	cQry += "'SV0078   ',                              "
	cQry += "'SV0079   ',                              "
	cQry += "'SV0082   ',                              "
	cQry += "'SV0123   ',                              "
	cQry += "'COSV0018 ',                              "
	cQry += "'SV00140  ',                              "
	cQry += "'COSV0007 ',                              "
	cQry += "'COSV0010 ',                              "
	cQry += "'COSV0017 ',                              "
	cQry += "'COSV0020 ',                              "
	cQry += "'COSV0022 ',                              "
	cQry += "'COSV0028 ',                              "
	cQry += "'COSV0032 ',                              "
	cQry += "'COSV0033 ',                              "
	cQry += "'COSV0034 ',                              "
	cQry += "'COSV0035 ',                              "
	cQry += "'COSV0040 ',                              "
	cQry += "'COSV0041 ',                              "
	cQry += "'SV0009   ',                              "
	cQry += "'SV0012   ',                              "
	cQry += "'SV0041   ',                              "
	cQry += "'SV0067   ',                              "
	cQry += "'COSV0019 ',                              "
	cQry += "'SV0027   ',                              "
	cQry += "'COSV0004 ',                              "
	cQry += "'SV0001   ',                              "
	cQry += "'COSV0015 ',                              "
	cQry += "'COSV0029 ',                              "
	cQry += "'SV0083   ',                              "
	cQry += "'COSV0009 ',                              "
	cQry += "'COSV0024 ',                              "
	cQry += "'COSV0031 ',                              "
	cQry += "'SV0046   ',                              "
	cQry += "'SV0069   ',                              "
	cQry += "'SV0087   ',                              "
	cQry += "'COSV0001 ',                              "
	cQry += "'COSV0012 ',                              "
	cQry += "'SV0044   ',                              "
	cQry += "'SV0047   ',                              "
	cQry += "'SV0056   ',                              "
	cQry += "'SV0072   ',                              "
	cQry += "'SV0090   ',                              "
	cQry += "'SV0124   ',                              "
	cQry += "'COSV0021 ',                              "
	cQry += "'SV       ',                              "
	cQry += "'COSV0013 ',                              "
	cQry += "'SV0015   ',                              "
	cQry += "'SV0074   ',                              "
	cQry += "'COSV0005 ',                              "
	cQry += "'COSV0039 ',                              "
	cQry += "'SV0004   ',                              "
	cQry += "'SV0130   ',                              "
	cQry += "'SV0025   ',                              "
	cQry += "'COSV0014 ',                              "
	cQry += "'SV0065   ',                              "
	cQry += "'SV0088   ',                              "
	cQry += "'SV0135   ',                              "
	cQry += "'COSV0011 ',                              "
	cQry += "'SV0013   ',                              "
	cQry += "'SV0102   ',                              "
	cQry += "'SV0134   ',                              "
	cQry += "'COSV0026 ',                              "
	cQry += "'COSV0042 ',                              "
	cQry += "'SV0030   ',                              "
	cQry += "'SV0033   ',                              "
	cQry += "'SV0045   ',                              "
	cQry += "'SV0137   ',                              "
	cQry += "'SV0089   ',                              "
	cQry += "'TESTE    ',                              "
	cQry += "'SV0101   ',                              "
	cQry += "'SV1104   ',                              "
	cQry += "'COSV0027 ',                              "
	cQry += "'COSV0008 ',                              "
	cQry += "'COSV0002 ') AND D_E_L_E_T_ <> '*'        "
	*/

	/*
	cQry := "UPDATE SF2010 "
	cQry += "SET SF2010.F2_EMINFE = SF2010A.F2_EMINFE, SF2010.F2_HORNFE = SF2010A.F2_HORNFE, SF2010.F2_CODNFE = SF2010A.F2_CODNFE, SF2010.F2_NFELETR = SF2010A.F2_NFELETR "
    cQry += "FROM SF2010 AS SF2010  "
	cQry += "INNER JOIN SF2010A AS SF2010A ON SF2010A.F2_DOC = SF2010.F2_DOC AND SF2010A.F2_SERIE = SF2010.F2_SERIE AND SF2010A.D_E_L_E_T_ <> '*'  "
	cQry += "WHERE SF2010.F2_DOC = SF2010A.F2_DOC AND SF2010.F2_SERIE = SF2010A.F2_SERIE AND SF2010.D_E_L_E_T_ <> '*' "
	*/

	cQry := "UPDATE SE1010 "
	cQry += "SET SE1010.E1_NFELETR = SF2010A.F2_NFELETR "
    cQry += "FROM SE1010 AS SE1010  "
	cQry += "INNER JOIN SF2010A AS SF2010A ON SF2010A.F2_DOC = SE1010.E1_NUM AND SF2010A.F2_SERIE = SE1010.E1_PREFIXO AND SF2010A.D_E_L_E_T_ <> '*'  "
	cQry += "WHERE SE1010.E1_NUM = SF2010A.F2_DOC AND SE1010.E1_PREFIXO = SF2010A.F2_SERIE AND SE1010.D_E_L_E_T_ <> '*' "

	lret := TCSQLEXEC(cQry)

	RESET ENVIRONMENT

RETURN
