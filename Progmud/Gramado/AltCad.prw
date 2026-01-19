#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

// ------------------------------------------------------------------------
// |  Desenvolvido por: Sérgio Ortória Simões                             |
// |  Data: 14/05/2025                                                    |
// |  "O passado te condena."                                             |
// |  Linkedin: http://shre.ink/sergiosimoes                              |
// ------------------------------------------------------------------------ 

User function AjustCad()

	Local nX       := 1
	Local nRec1    := 1
	Local cQry     := ""

	Static cAlias1  := GetNextAlias()
	Static cTab   := ""
	Static cCod   := ""
	Static cIdent := ""

	Static aTabCamp := { ;
		{"AK1", "AK1_CODIGO,", "AK1_VERSAO"}, ;
		{"AK2", "AK2_ID,",     "AK2_CO"}, ;
		{"AK3", "AK3_ORCAME,", "AK3_CO"}, ;
		{"AK5", "AK5_CODIGO,", "AK5_DESCRI"}, ;
		{"AK6", "AK6_CODIGO,", "AK6_DESCRI"}, ;
		{"AK8", "AK8_CODIGO,", "AK8_FUNCAO"}, ;
		{"AKA", "AKA_PROCES,", "AKA_DESCRI"}, ;
		{"AKB", "AKB_PROCES,", "AKB_DESCRI"}, ;
		{"AKC", "AKC_PROCES,", "AKC_ATIVO"}, ;
		{"AKE", "AKE_ORCAME,", "AKE_REVISA"}, ;
		{"AKG", "AKG_ORCAME,", "AKG_CO"}, ;
		{"AKI", "AKI_PROCES,", "AKI_ATIVO"}, ;
		{"AKJ", "AKJ_COD,",    "AKJ_PRVCFG"}, ;
		{"AKL", "AKL_CONFIG,", "AKL_DESCRI"}, ;
		{"AKM", "AKM_CONFIG,", "AKM_TITULO"}, ;
		{"AKN", "AKN_CODIGO", ""}, ;
		{"AKO", "AKO_CODIGO", ""}, ;
		{"AKW", "AKW_COD,",    "AKU_DESCRI"}, ;
		{"AL1", "AL1_CONFIG,", "AL1_CONCDE"}, ;
		{"AL2", "AL2_TPSALD,", "AL2_DESCRI"}, ;
		{"AL3", "AL3_CODIGO,", "AL3_DESCRI"}, ;
		{"AL4", "AL4_CODIGO,", "AL4_CONFIG"}, ;
		{"AL6", "AL6_ENTIDA,", "AL6_CONDPAD"}, ;
		{"AL7", "AL7_ID,",     "AL7_ENTIDA"}, ;
		{"AM1", "AM1_CODIGO", ""}, ;
		{"AMB", "AMB_CODIGO", ""}, ;
		{"AMC", "AMC_CFGPLN", ""}, ;
		{"AMD", "AMD_CFGPLN", ""}, ;
		{"AMG", "AMG_COD,",    "AMG_DESCRI"}, ;
		{"AMH", "AMH_CODFAS,", "AMH_CODEVT"}, ;
		{"AMI", "AMI_CODEVT,", "AMI_DESCRI"}, ;
		{"AMO", "AMO_FASE,",   "AMO_DESCRI"}, ;
		{"AMQ", "AMQ_EVENT,",  "AMQ_DESCRI"}, ;
		{"AMR", "AMR_FASE,",   "AMR_EVENT"}, ;
		{"AMU", "AMU_CODPLN", ""}, ;
		{"CT1", "CT1_CONTA,",  "CT1_DESC01"}, ;
		{"CT5", "CT5_LANPAD,", "CT5_DEBITO"}, ;
		{"CTN", "CTN_CODIGO,", "CTN_DESC"}, ;
		{"CTO", "CTO_MOEDA,",  "CTO_SIMB"}, ;
		{"CTS", "CTS_CODPLA,", "CTS_ORDEM"}, ;
		{"CTT", "CTT_CUSTO,",  "CTT_CUTSO"}, ;
		{"CVD", "CVD_CONTA,",  "CVD_CTAREF"}, ;
		{"CVE", "CVE_CODIGO,", "CVE_DESCRI"}, ;
		{"CVF", "CVF_CONTAG,", "CVF_DESCCG"}, ;
		{"CVN", "CVN_CTAREF,", "CVN_CTAREF"}, ;
		{"DHL", "DHL_COD,",    "DHL_LIMMIN"}, ;
		{"FKB", "FKB_TPDOC,",  "FKB_DESCR"}, ;
		{"SA1", "A1_COD,",     "A1_CGC"}, ;
		{"SA2", "A2_COD,",     "A2_CGC"}, ;
		{"SA5", "A5_FORNECE,", "A5_NOMEFOR"}, ;
		{"SAD", "AD_FORNECE,", "AD_NOMEFOR"}, ;
		{"SB1", "B1_COD,",     "B1_DESC"}, ;
		{"SB5", "B5_COD,",     "B5_CEME"}, ;
		{"SBM", "BM_GRUPO,",   "BM_DESC"}, ;
		{"SE4", "E4_CODIGO,",  "E4_COND"}, ;
		{"SEB", "EB_BANCO,",   "EB_DESCRI"}, ;
		{"SED", "ED_CODIGO,",  "ED_DESCRIC"}, ;
		{"SF4", "F4_CODIGO,",  "F4_TEXTO"}, ;
		{"SF5", "F5_CODIGO,",  "F5_TIPO"}, ;
		{"SG1", "G1_COD,",     "G1_COMP"}, ;
		{"SM4", "M4_CODIGO,",  "M4_FORMULA"}, ;
		{"SNG", "NG_GRUPO,",   "NG_DESCRIC"}, ;
		{"SY1", "Y1_COD,",     "Y1_NOME"}, ;
		{"SYD", "YD_TEC,",     "YD_DESC_P"},;
		}

	For nX := 1 to len(aTabCamp)

		cQry := " Select *, TAB.R_E_C_N_O_ AS RECNO"
		cQry += " from "+RetSqlName(aTabCamp[nX][1])+" as TAB "
		cQry += " Where TAB.D_E_L_E_T_<>'*' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAlias1,.T.,.T.)

		cCod  := Alltrim((cAlias1)->aTabCamp[nX][2]) // pega o resultado do campo codigo
		cTab  := Alltrim((cAlias1)->aTabCamp[nX][1]) // pega a tabela do alias
		nRec1 := (cAlias1)->RECNO                    // pega o resultado o recno

		cCampo1 := aTabCamp[nX][2]                  // Armazeno o campo  

		If !Empty(aTabCamp[nX][3])
			cIdent  := Alltrim((cAlias1)->aTabCamp[nX][3])
			cCampo2 += ","+aTabCamp[nX][3]
		Endif

		If !Empty(cCod)
			buscadantigo(cTab,cCod,cIdent,cCampo1,cCampo2)
			(cAlias1)->(dbgoto(nRec1))
		Endif

		(cAlias1)->(dbskip())

	Next

Return


static function buscadantigo(cTab,cCod,cIdent,cCampo1,cCampo2)

	Local nRec2     := 0
	Local cQry2     := ""

	Static cAlias2   := GetNextAlias()
	Static cAntCod := ""

	if !Empty(cCod)

		if !Empty(cCampo2) // Se a identificação não tiver vazia, eu procuro por ela na base antiga
			cQry2 := " SELECT "+cCampo1+" AS CODANTIGO"
			cQry2 += cCampo2
			cQry2 += " TAB.R_E_C_N_O_ AS REC "
			cQry2 += " FROM PROTHEUS_HOMOLOG.dbo."+RetSqlName(cTab)+" as TAB "
			cQry2 += " WHERE "+cCampo2+" LIKE '%"+cIdent+"%'"
		endif

		if Empty(cCampo2) // Se a identificação  tiver vazia, eu procuro pelo codigo na base antiga
			cQry2 := " SELECT "+cCampo1+" AS CODANTIGO"
			cQry2 += " FROM PROTHEUS_HOMOLOG.dbo."+RetSqlName(cTab)+" as TAB "
			cQry2 += " WHERE "+cCampo1+" LIKE '%"+cCod+"%'"
		endif
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry2),cAlias2,.T.,.T.)

		cAntCod := (cAlias2)->CODANTIGO
		nRec2   := (cAlias2)->REC

		IF !Empty(cAntCod)
			buscarelacao(cTab,cCod,cAntCod)
			(cAlias2)->(DBGOTO(nRec2))
		endif

		(cAlias2)->(DBSKIP())

	endif

return

static function buscarelacao(cTab,cCod,cAntCod)

	Local 	cQryX9  := ""
	Static 	cAlias3 := GetNextAlias()
	Static  aTabRel := {}

	cQryX9 := " SELECT X9_DOM AS ORIGEM ,X9_CDOM AS DESTINO ,X9_EXPDOM AS CAMPOORIGEM, X9_EXPCDOM AS CAMPODESTINO "
	cQryX9 += " FROM "+RetSqlName('SX9')+ " X9 "
	cQryX9 += " WHERE X9_DOM = '"+cTab+"' "
	cQryX9 += " ORDER BY X9_IDENT "
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryX9),cAlias3,.T.,.T.)

	Do While (cAlias3)->(!EOF())

		cOrigem := (cAlias3)->ORIGEM
		aAdd(aTabRel, {(cAlias3)->DESTINO,(cAlias3)->CAMPODESTINO,(cAlias3)->CAMPOORIGEM})
		(cAlias3)->(dbskip())

	enddo

	if len(aTabRel) > 1
		atualizareg(aTabRel,cOrigem,cCod,cAntCod)
	endif

return


static function atualizareg(aTabRel,cOrigem,cCod,cAntCod)

	Local  cQryDest := ""
	Local  nZ       := 1
	Static cAlias4  := GetNextAlias()

	For nZ := 1 to len(aTabRel)
	
		cQryDest := " SELECT count("+aTabRel[nZ][2]+") AS REGTOTAL "
		cQryDest := " FROM  "+RetSqlName(aTabRel[nZ][1])+" AS DESTINO"
		cQryDest := " INNER JOIN "+RetSqlName(cOrigem)+" AS ORIGEM ON "+aTabRel[nZ][3]+" = "+aTabRel[nZ][2]+" "
		cQryDest := " WHERE "+aTabRel[nZ][3]+" '" +cAntCod+"' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryDest),cAlias4,.T.,.T.)

		if (cAlias4)->REGTOTAL > 1
			// Faz a troca dos campos filial = 0101 para 010101 da tabela posicionada
			cQryCamp := " UPDATE "+aTabRel[nZ][1]+" " + CRLF
			cQryCamp += " SET "+aTabRel[nZ][2]+  " = '"+cCod+"' " + CRLF
			cQryCamp += " WHERE "+aTabRel[nZ][2]+" = '"+aTabRel[nZ][3]+"'; " + CRLF
			nErro := Tcsqlexec(cQryCamp) //Roda o update na query
			If nErro <> 0
				MsgInfo("Erro na execução da query: "+TcSqlError(), "Atenção") // Se der erro
				DisarmTransaction()
			EndIf

		endif

		cAlias4 := GetNextAlias()

	Next


return
