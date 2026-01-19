#Include 'Protheus.ch'
#Include 'TOPCONN.ch'


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RELNEGOCI ºAutor  ³Microsiga           º Data ³  09/17/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de titulos em atrazo por centro de custo         º±±
±±º          ³ (Controle de negociacao)                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³                                                            º±±
±±º 20140917 ³ Alteracao das regras de filtro para utilizacao de          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function RelNegoci()
Private lTemAcesso 		:= .T.

VldFil()

//if lTemAcesso
	If ValidPerg()
		MontaTela()
	EndIf
//else
//	alert("Acesso Negado. Você não tem permissão para utilizar esta rotina") 
//EndIf
	
Return

Static Function VldFil()
Local cQuery 	:= ""
Local cAlias 	:= getNextAlias()

cQuery += " SELECT ZY_USUARIO FROM "+RetSqlName("SZY")+" ZY"
cQuery += " WHERE ZY_USUARIO = '"+retcodusr()+"' AND "
cQuery += " ZY.D_E_L_E_T_ = ' '"  

TCQUERY cQuery NEW ALIAS &cAlias

(cAlias)->(dbgotop())
if ! (cAlias)->(EOF())
	lTemAcesso 		:= .T.
else
	lTemAcesso 	:= .F.
ENDif

(cAlias)->(dbCloseArea())

Return

Static Function ValidPerg()
	
Local cPerg	:= "Relação de Negociações"
Local aPar	:= {}
Local aCombo:= {"1=Sim", "2=Não"}
Local aCombo2:= {"1=Cliente", "2=Vencimento"}

Private Opcoes	:= { || Opcoes() }

Aadd(aPar, {1, "Prefixo de:",     Space(TamSX3("E1_PREFIXO")[1]), "",     "",  "",    "", 50, .F.}) 		// MV_PAR01
Aadd(aPar, {1, "Prefixo até:",    Space(TamSX3("E1_PREFIXO")[1]), "",     "",  "",    "", 50, .F.}) 		// MV_PAR02
Aadd(aPar, {1, "Título de:",      Space(TamSX3("E1_NUM")[1]),     "",     "",  "",    "", 50, .F.})			// MV_PAR03
Aadd(aPar, {1, "Título até:",     Space(TamSX3("E1_NUM")[1]),     "",     "",  "",    "", 50, .F.})			// MV_PAR04
Aadd(aPar, {1, "Parcela de:",     Space(TamSX3("E1_PARCELA")[1]), "",     "",  "",    "", 50, .F.})	// MV_PAR05
Aadd(aPar, {1, "Parcela até:",    Space(TamSX3("E1_PARCELA")[1]), "",     "",  "",    "", 50, .F.}) // MV_PAR06
Aadd(aPar, {1, "Tipo de:",        Space(TamSX3("E1_TIPO")[1]),    "",     "",  "",    "", 50, .F.}) // MV_PAR07
Aadd(aPar, {1, "Tipo até:",       Space(TamSX3("E1_TIPO")[1]),    "",     "",  "",    "", 50, .F.}) // MV_PAR08
Aadd(aPar, {1, "Cliente de: ",    Space(TamSX3("E1_CLIENTE")[1]), "",     "",  "SA1", "", 50, .F.}) // MV_PAR09
Aadd(aPar, {1, "Cliente até: ",   Space(TamSX3("E1_CLIENTE")[1]), "",     "",  "SA1", "", 50, .F.}) // MV_PAR10
Aadd(aPar, {1, "Loja de: ",       Space(TamSX3("E1_LOJA")[1]),    "",     "",  "",    "", 50, .F.}) // MV_PAR11
Aadd(aPar, {1, "Loja até: ",      Space(TamSX3("E1_LOJA")[1]),    "",     "",  "",    "", 50, .F.}) // MV_PAR12
Aadd(aPar, {1, "Emissao de: ",    STOD(""),                       "",     "",  "",    "", 50, .F.}) // MV_PAR13
Aadd(aPar, {1, "Emissao até: ",   STOD(""),                       "",     "",  "",    "", 50, .F.}) // MV_PAR14
Aadd(aPar, {1, "Vencimento de:",  STOD(""),                       "",     "",  "",    "", 50, .F.}) // MV_PAR15
Aadd(aPar, {1, "Vencimento até:", STOD(""),                       "",     "",  "",    "", 50, .F.}) // MV_PAR16
Aadd(aPar, {1, "Natureza de:"	,   Space(TamSX3("E1_NATUREZ")[1]), "",     "",  "",    "", 50, .F.}) // MV_PAR17
Aadd(aPar, {1, "Natureza até:",   Space(TamSX3("E1_NATUREZ")[1]), "",     "",  "",    "", 50, .F.}) // MV_PAR18
Aadd(aPar, {1, "Layout:",         Space(TamSX3("ZY_LAYOUT")[1]),  "",     "",  "SZY", "", 50, .F.}) // MV_PAR19
aAdd(aPar, {2, "Baixa?",          "2",                              aCombo, 100, ".F.",						.F.})	// MV_PAR20
aAdd(aPar, {2, "Considera RAs?",  "2",                              aCombo, 100, ".F.",						.F.})	// MV_PAR21
aAdd(aPar, {1, "Desconsiderar tipos:", PadR("IN-|CS-|IS-|PI-|CF-|AB-|IR-", 50), "",     "",  "",    "", 50, .F.}) // MV_PAR22
aAdd(aPar, {2, "Mostra CTE?",     "2",                              aCombo, 100, ".F.",						.F.})	// MV_PAR23
aAdd(aPar, {2, "Convert. Mov.?",  "2",                              aCombo, 100, ".F.",						.F.})	// MV_PAR24
aAdd(aPar, {2, "Ordenar por?",  "1",                              aCombo2, 100, ".F.",						.F.})	// MV_PAR25

Return (ParamBox(aPar, "Negociações",,,,,,,, cPerg, .T., .T.))

Static Function MontaTela()

	Local cQuery := buscaSelect()
	Local aCoordA:= {6,1,22,75}
	
	Private cCadastro 	:= "Relação de Negociações"
	Private aRotina 	:= {}
	Private bPesquisa	:= {|| oMBrowse:Pesquisa()}
	Private bVisuHist	:= {|| VisuHistorico()}
	Private bCadastro	:= {|| InsereNegociacao(), oMBrowse:Refresh()}
	Private bPrintRel	:= {|| PrintRel()}
	Private oMBrowse	:= Nil
	
	aAdd( aRotina , { "Pesquisar" 			, "Eval(bPesquisa)"	, 0 , 1 } )
	aAdd( aRotina , { "Visualiza Historico"	, "Eval(bVisuHist)"	, 0 , 2 } )
	aAdd( aRotina , { "Insere Negociação"	, "Eval(bCadastro)"	, 0 , 4 } )
	aAdd( aRotina , { "Imprimir"			, "Eval(bPrintRel)"	, 0 , 6 } )
	
	oMBrowse := SmartMBrowse():New(aCoordA,"ZSZX",,)
	oMBrowse:cQuery := cQuery
	//oMBrowse:aIndex	:= {	{"Título"	,"Titulo"} }
	
	If mv_par25 == "1"
		oMBrowse:aIndex	:= {	{"Cliente"	,"A1_NOME+E1_CLIENTE+E1_LOJA+DtoS(E1_VENCREA)"} }
	Else
		oMBrowse:aIndex	:= {	{"Venc. real"	,"DtoS(E1_VENCREA)"} }	
	EndIf
	
	oMBrowse:cCampoMark := "ZX_OK"
	
	AADD(oMBrowse:aSetFields,{"E1_EMISSAO","D",nil,nil})
	AADD(oMBrowse:aSetFields,{"E1_VENCTO","D",nil,nil})
	AADD(oMBrowse:aSetFields,{"E1_VENCREA","D",nil,nil})
	AADD(oMBrowse:aSetFields,{"E1_BAIXA","D",nil,nil})
	AADD(oMBrowse:aSetFields,{"ZX_DTEMISS","D",nil,nil})
	AADD(oMBrowse:aSetFields,{"ZX_DTPAGTO","D",nil,nil})
	
	oMBrowse:ExecQuery()
	oMBrowse:Show(.t.)
	oMBrowse:Close()
	
Return

Static Function InsereNegociacao()
	U_NegInadi( oMBrowse:cAlias )
Return

Static Function buscaSelect()
	
	Local cQuery := ""
	
	cQuery := "     select distinct '  ' AS ZX_OK, " + CRLF
	cQuery += "            SE1.E1_FILIAL, " + CRLF
	cQuery += "            SE1.E1_FILDEB, " + CRLF
	cQuery += "            case SE1.E1_CCC when ' ' then SE1.E1_CCD else SE1.E1_CCC end as C_Custo, " + CRLF
	cQuery += "            SA1.A1_NOME, " + CRLF
	cQuery += "            SA1.A1_CGC, " + CRLF
	cQuery += "            SA1.A1_ZZCROB, " + CRLF
	cQuery += "            SA1.A1_ZZNOCB, " + CRLF
	cQuery += "            SE1.E1_CLIENTE, " + CRLF
	cQuery += "            SE1.E1_LOJA, " + CRLF
	cQuery += "            SE1.E1_NOMCLI, " + CRLF
	cQuery += "            SE1.E1_PREFIXO, " + CRLF
	cQuery += "            SE1.E1_NUM AS Titulo, " + CRLF
	cQuery += "            SE1.E1_NFELETR AS NF_ELETR, " + CRLF
	cQuery += "            SE1.E1_PARCELA, " + CRLF
	cQuery += "            SE1.E1_TIPO, " + CRLF
	cQuery += "            SE1.E1_NATUREZ, " + CRLF
	cQuery += "            SE1.E1_EMISSAO, " + CRLF
	cQuery += "            SE1.E1_VENCTO, " + CRLF
	cQuery += "            SE1.E1_VENCREA, " + CRLF
	cQuery += "            SE1.E1_BAIXA, " + CRLF
	cQuery += "            SE1.E1_SDACRES, " + CRLF
	cQuery += "            SE1.E1_SDDECRE, " + CRLF
	cQuery += "            SE1.E1_VALOR, " + CRLF
	cQuery += "            SE1.E1_SALDO, " + CRLF
	cQuery += "            SE1.E1_HIST, " + CRLF
	cQuery += "            case SE1.E1_ZZRECOB when '1' then 'Preventiva' else case SE1.E1_ZZRECOB when '2' then 'Inadimplente' else case SE1.E1_ZZRECOB when '3' then 'Comercial' else case SE1.E1_ZZRECOB when '4' then 'Protesto/Serasa' else case SE1.E1_ZZRECOB when '5' then 'Terceirizada' else case SE1.E1_ZZRECOB when '6' then 'Juridico' else case SE1.E1_ZZRECOB when '7' then 'Analise Financeira' else case SE1.E1_ZZRECOB when '8' then 'Pagamento Programado' else ' ' end end end end end end end end as E1_ZZRECOB, " + CRLF
	cQuery += "            ROUND(SE1.E1_SALDO - isnull( (SELECT SUM(IMP.E1_SALDO) AS SLDIMP FROM SE1000 IMP " + CRLF
	cQuery += "                         	 WHERE IMP.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "                         	 AND IMP.E1_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery += "                         	 AND IMP.E1_PREFIXO = SE1.E1_PREFIXO " + CRLF
	cQuery += "                         	 AND IMP.E1_NUM = SE1.E1_NUM " + CRLF
	cQuery += "                         	 AND IMP.E1_PARCELA = SE1.E1_PARCELA " + CRLF
	cQuery += "                         	 AND IMP.E1_CLIENTE = SE1.E1_CLIENTE " + CRLF
	cQuery += "                         	 AND IMP.E1_LOJA = SE1.E1_LOJA " + CRLF
	cQuery += "                         	 AND IMP.E1_TIPO IN ('IN-','CS-','IS-','PI-','CF-','AB-','IR-') " + CRLF
	cQuery += "                         	),0) + SE1.E1_SDACRES - SE1.E1_SDDECRE,2) AS E1_VALLIQ, " + CRLF 
	cQuery += "            datediff(day,cast(SE1.E1_VENCREA as datetime),cast('" + DTOS(dDataBase) + "' as datetime )) as ATRASO," + CRLF
	cQuery += "            case when SE1.E1_HIST <> ' ' and SE1.E1_EMISSAO <= '20131231' and ( upper(SE1.E1_HIST) like '%DATASUL%' or upper(SE1.E1_HIST) like '%MOVTO%' ) and SE1.E1_SALDO <> 0 " + CRLF 
	cQuery += "                 then 'S'" + CRLF 
	cQuery += "                 else 'N'" + CRLF
	cQuery += "             end as DATASUL," + CRLF //E1_VALOR - E1_IRRF - E1_CSLL - E1_COFINS - E1_PIS
	cQuery += "            SE1.E1_ISS, " + CRLF
	cQuery += "            SE1.E1_INSS, " + CRLF
	cQuery += "            SE1.E1_CSLL, " + CRLF
	cQuery += "            SE1.E1_COFINS, " + CRLF
	cQuery += "            SE1.E1_PIS, " + CRLF
	cQuery += "            SE1.E1_IRRF," + CRLF
	cQuery += "            SE1.E1_JUROS, " + CRLF
	cQuery += "            SE1.E1_MULTA, " + CRLF
	cQuery += "            SE1.E1_MOEDA, " + CRLF
	cQuery += "            SE1.E1_TXMOEDA, " + CRLF
	cQuery += "            SE1.E1_DESCONT, " + CRLF
	cQuery += "            SE1.E1_HIST, " + CRLF
	cQuery += "            isnull( (select top 1 max(ZXB.ZX_DTEMISS) as ZX_DTEMISS" + CRLF
	cQuery += "                       from "+RetSqlName("SZX")+" ZXB" + CRLF
	cQuery += "                      where ZXB.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "                        and ZXB.ZX_FILIAL  = SE1.E1_FILIAL " + CRLF
	cQuery += "                        and ZXB.ZX_PREFIXO = SE1.E1_PREFIXO " + CRLF
	cQuery += "                        and ZXB.ZX_NUM     = SE1.E1_NUM " + CRLF
	cQuery += "                        and ZXB.ZX_PARCELA = SE1.E1_PARCELA " + CRLF
	cQuery += "                        and ZXB.ZX_TIPO    = SE1.E1_TIPO " + CRLF
	cQuery += "                   group by ZX_FILIAL, ZX_CLIENTE, ZX_LOJA, ZX_PREFIXO, ZX_NUM, ZX_PARCELA, ZX_TIPO, ZX_DTEMISS, ZX_DTPAGTO" + CRLF 
	cQuery += "                   order by ZX_DTEMISS DESC),' ') AS ZX_DTEMISS," + CRLF 
	cQuery += "            isnull( (select top 1 max(ZXC.ZX_DTPAGTO) AS ZX_DTPAGTO" + CRLF
	cQuery += "                       from "+RetSqlName("SZX")+" ZXC" + CRLF
	cQuery += "                      where ZXC.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "                        and ZXC.ZX_FILIAL  = SE1.E1_FILIAL" + CRLF
	cQuery += "                        and ZXC.ZX_PREFIXO = SE1.E1_PREFIXO " + CRLF
	cQuery += "                        and ZXC.ZX_NUM     = SE1.E1_NUM " + CRLF
	cQuery += "                        and ZXC.ZX_PARCELA = SE1.E1_PARCELA " + CRLF
	cQuery += "                        and ZXC.ZX_TIPO    = SE1.E1_TIPO " + CRLF
	cQuery += "                   group by ZXC.ZX_FILIAL, " + CRLF
	cQuery += "                            ZXC.ZX_CLIENTE, " + CRLF
	cQuery += "                            ZXC.ZX_LOJA, " + CRLF
	cQuery += "                            ZXC.ZX_PREFIXO, " + CRLF
	cQuery += "                            ZXC.ZX_NUM, " + CRLF
	cQuery += "                            ZXC.ZX_PARCELA, " + CRLF
	cQuery += "                            ZXC.ZX_TIPO, " + CRLF
	cQuery += "                            ZXC.ZX_DTEMISS, " + CRLF
	cQuery += "                            ZXC.ZX_DTPAGTO" + CRLF 
	cQuery += "                   order by ZXC.ZX_DTEMISS DESC),' ') AS ZX_DTPAGTO," + CRLF
cQuery += "            isnull( (select top 1 ZXD.ZX_STATUS AS ZX_STATUS" + CRLF
	cQuery += "                       from "+RetSqlName("SZX")+" ZXD" + CRLF
	cQuery += "                      where ZXD.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "                        and ZXD.ZX_FILIAL  = SE1.E1_FILIAL" + CRLF
	cQuery += "                        and ZXD.ZX_PREFIXO = SE1.E1_PREFIXO " + CRLF
	cQuery += "                        and ZXD.ZX_NUM     = SE1.E1_NUM " + CRLF
	cQuery += "                        and ZXD.ZX_PARCELA = SE1.E1_PARCELA " + CRLF
	cQuery += "                        and ZXD.ZX_TIPO    = SE1.E1_TIPO " + CRLF
	cQuery += "						ORDER BY R_E_C_N_O_ DESC " + CRLF
	cQuery += "                   ),' ') AS ZX_STATUS," + CRLF	
	cQuery += "            ' ' as HISTORICO " + CRLF
	cQuery += "       from "+RetSqlName("SE1")+" SE1 " + CRLF
	cQuery += "  left join (select TOP 1 MAX(SZX.R_E_C_N_O_) as NRO, " + CRLF
	cQuery += "                    SZX.ZX_FILIAL, " + CRLF
	cQuery += "                    SZX.ZX_DTEMISS, " + CRLF
	cQuery += "                    SZX.ZX_DTPAGTO, " + CRLF
	cQuery += "                    SZX.ZX_CLIENTE, " + CRLF
	cQuery += "                    SZX.ZX_LOJA, " + CRLF
	cQuery += "                    SZX.ZX_PREFIXO, " + CRLF
	cQuery += "                    SZX.ZX_NUM, " + CRLF
	cQuery += "                    SZX.ZX_PARCELA, " + CRLF
	cQuery += "                    SZX.ZX_TIPO" + CRLF 
	cQuery += "               from " + RetSqlName("SZX") + " SZX" + CRLF
	cQuery += "              where SZX.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "           group by SZX.ZX_FILIAL, " + CRLF
	cQuery += "                    SZX.ZX_CLIENTE, " + CRLF
	cQuery += "                    SZX.ZX_LOJA, " + CRLF
	cQuery += "                    SZX.ZX_PREFIXO, " + CRLF
	cQuery += "                    SZX.ZX_NUM, " + CRLF
	cQuery += "                    SZX.ZX_PARCELA, " + CRLF
	cQuery += "                    SZX.ZX_TIPO, " + CRLF
	cQuery += "                    SZX.ZX_DTEMISS, " + CRLF
	cQuery += "                    SZX.ZX_DTPAGTO " + CRLF
	cQuery += "           order by SZX.ZX_DTEMISS DESC) as ZXA" + CRLF 
 	cQuery += "         on ZXA.ZX_FILIAL  = SE1.E1_FILIAL " + CRLF
	cQuery += "        and ZXA.ZX_CLIENTE = SE1.E1_CLIENTE " + CRLF
   cQuery += "        and ZXA.ZX_LOJA    = SE1.E1_LOJA " + CRLF
   cQuery += "        and ZXA.ZX_PREFIXO = SE1.E1_PREFIXO " + CRLF
   cQuery += "        and ZXA.ZX_NUM     = SE1.E1_NUM " + CRLF
   cQuery += "        and ZXA.ZX_PARCELA = SE1.E1_PARCELA " + CRLF
   cQuery += "        and ZXA.ZX_TIPO    = SE1.E1_TIPO " + CRLF
	cQuery += "  left join " + RetSqlName("CTT") + " CTT 
	cQuery += "         on CTT.CTT_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery += "        and ( CTT.CTT_CUSTO  = SE1.E1_CCC  " + CRLF
	cQuery += "           or CTT.CTT_CUSTO  = SE1.E1_CCD ) " + CRLF
	cQuery += "        and CTT.D_E_L_E_T_ =' ' " + CRLF 
	cQuery += "  left join "+RetSqlName("SA1")+" SA1 " + CRLF 
	cQuery += "         on SA1.A1_FILIAL  = SUBSTRING(SE1.E1_FILIAL,1,2) " + CRLF 
	cQuery += "        and SE1.E1_CLIENTE = SA1.A1_COD " + CRLF 
	cQuery += "        and SE1.E1_LOJA    = SA1.A1_LOJA " + CRLF 
	cQuery += "        and SA1.D_E_L_E_T_ = ' ' " + CRLF 
	//cQuery += "  left join "+RetSqlName("SU7")+" SU7 " + CRLF 
	//cQuery += "         on SA1.A1_FILIAL  = SUBSTRING(SU7.U7_FILIAL,1,2) " + CRLF 
	//cQuery += "        and SU7.U7_COD = SA1.A1_ZZCROB " + CRLF 
	//cQuery += "        and SU7.D_E_L_E_T_ = ' ' " + CRLF 
	cQuery += "      where SE1.E1_PREFIXO between '" + MV_PAR01 + "' and '" + MV_PAR02+"' " + CRLF
	cQuery += "        and SE1.E1_NUM     between '" + MV_PAR03 + "' and '" + MV_PAR04+"' " + CRLF
	cQuery += "        and SE1.E1_PARCELA between '" + MV_PAR05 + "' and '" + MV_PAR06+"' " + CRLF
	cQuery += "        and SE1.E1_TIPO    between '" + MV_PAR07 + "' and '" + MV_PAR08+"' " + CRLF
	cQuery += "        and SE1.E1_CLIENTE between '" + MV_PAR09 + "' and '" + MV_PAR10+"' " + CRLF
	cQuery += "        and SE1.E1_LOJA    between '" + MV_PAR11 + "' and '" + MV_PAR12+"' " + CRLF
	cQuery += "        and SE1.E1_EMISSAO between '" + dtos(MV_PAR13) + "' and '" + dtos(MV_PAR14) + "' " + CRLF
	cQuery += "        and SE1.E1_VENCREA between '" + dtos(MV_PAR15) + "' and '" + dtos(MV_PAR16) + "' " + CRLF
	cQuery += "        and SE1.E1_NATUREZ between '" + MV_PAR17 + "' and '" + MV_PAR18 + "' " + CRLF
   iF Alltrim(MV_PAR19) == '00009'
		cQuery += "        and (SE1.E1_CCD between ' ' and 'ZZZZZZ' or SE1.E1_CCC between ' ' and 'ZZZZZZ')"
		cQuery += "        and SUBSTRING(SE1.E1_FILIAL,1,2) = '14'"
	Else   
		cQuery += "        and ( " + CRLF
		cQuery += "               SE1.E1_CCD in ( select SZY.ZY_CCUSTO " + CRLF
		cQuery += "                               from " + RetSqlName("SZY") + " SZY " + CRLF
		cQuery += "                      			where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' " + CRLF
		cQuery += "                        			and SZY.ZY_FILUSR  = SE1.E1_FILIAL " + CRLF
	   cQuery += "                        			and SZY.ZY_USUARIO = '" + retcodusr() + "' " + CRLF
		cQuery += "                        			and SZY.ZY_LAYOUT  = '" + mv_par19 + "' " + CRLF
		cQuery += "                        			and SZY.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "                         	 ) " + CRLF
		cQuery += "            or SE1.E1_CCC in ( select SZY.ZY_CCUSTO " + CRLF
		cQuery += "                        			from " + RetSqlName("SZY") + " SZY " + CRLF
		cQuery += "                      			where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' " + CRLF
		cQuery += "                        			and SZY.ZY_FILUSR  = SE1.E1_FILIAL " + CRLF
	   cQuery += "                        			and SZY.ZY_USUARIO = '" + retcodusr() + "' " + CRLF
		cQuery += "                        			and SZY.ZY_LAYOUT  = '" + mv_par19 + "' " + CRLF
		cQuery += "                        			and SZY.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "                         	 ) " + CRLF
		cQuery += "            ) " + CRLF
	EndIf
	cQuery += "        and SE1.E1_TIPO    not in (" + InSql(mv_par22, "|")+ ") " + CRLF
	if MV_PAR20 == "2"
		cQuery += "        and SE1.E1_SALDO <> 0 " + CRLF
	endIf
	if MV_PAR21 == "2"
		cQuery += "        and SE1.E1_TIPO <> 'RA' " + CRLF
	endIf
	cQuery += "        and SE1.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   order by SE1.E1_CLIENTE, SE1.E1_LOJA "
	
	
	
Return (cQuery)

Static Function VisuHistorico(lMostra, lUltimo)
	Local aArea			:= SZX->(GetArea())
	Local cHistorico	:= ""
	
	Default lMostra := .t.
	Default lUltimo := .F.
	
	dbSelectArea("SZX")
	SZX->(dbSetOrder(2))
	if SZX->(MsSeek((oMBrowse:cAlias)->E1_FILIAL+(oMBrowse:cAlias)->E1_CLIENTE+(oMBrowse:cAlias)->E1_LOJA+(oMBrowse:cAlias)->E1_PREFIXO+(oMBrowse:cAlias)->TITULO+(oMBrowse:cAlias)->E1_PARCELA+(oMBrowse:cAlias)->E1_TIPO))
		Do While !SZX->(EOF()) .AND. (oMBrowse:cAlias)->E1_FILIAL+(oMBrowse:cAlias)->E1_CLIENTE+(oMBrowse:cAlias)->E1_LOJA+(oMBrowse:cAlias)->E1_PREFIXO+(oMBrowse:cAlias)->TITULO+(oMBrowse:cAlias)->E1_PARCELA+(oMBrowse:cAlias)->E1_TIPO ==; 
						SZX->ZX_FILIAL+SZX->ZX_CLIENTE+SZX->ZX_LOJA+SZX->ZX_PREFIXO+SZX->ZX_NUM+SZX->ZX_PARCELA+SZX->ZX_TIPO
						
				cCabec := "" // Clember 14/08/14
				if lUltimo
					cHistorico := cCabec
				else
					cHistorico += cCabec
				endIf
				cHistorico += "Data: "+DtoC(SZX->ZX_DTEMISS) + CRLF //Clember 14/08/14
				cHistorico +=  Alltrim(SZX->ZX_NEGOCIA) + CRLF //Clember 14/08/14
				cHistorico += "Usuário: "+alltrim(USRRETNAME(SZX->ZX_USUARIO)) + CRLF
				cHistorico += replicate("-",40) + CRLF // Clember 14/08/14
			SZX->(dbSkip())			
		endDo
		If lMostra
			TelaHist(cHistorico)
		EndIf
	else
		If lMostra
			MSGALERT("Não existe histórico de negociações para este título")
		endIf
	endIf

	RestArea(aArea)
	
Return cHistorico

Static Function TelaHist(cHistorico)
	Local oDlg, oFont, oPanel, oMemo
	DEFINE FONT oFont NAME "Mono AS" SIZE 6,15
	DEFINE MSDIALOG oDlg TITLE "Negociações" From 3,0 to 400,500 PIXEL
	
	@ 000,000 MSPANEL oPanel SIZE 300,300 OF oDlg CENTERED
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 5,5 GET oMemo  VAR cHistorico MEMO SIZE 243,175 OF oPanel PIXEL
	oMemo:lReadOnly	:= .T.
	oMemo:oFont		:= oFont
	oMemo:bRClicked	:= {||AllwaysTrue()}
	
	DEFINE SBUTTON  FROM 183,213 TYPE 1 ACTION oDlg:End() ENABLE OF oPanel PIXEL
	ACTIVATE MSDIALOG oDlg CENTER
Return

Static Function PrintRel()
	Local oReport
	//:oFont   := TFont():New( cName ,nWidth,nHeight,,lBold,,,,lUnderline,lItalic )   
	Private oFont09B	:= TFont():New("Arial",9,09,,.T.,,,,,.F.) // Negrito
	Private oFont10		:= TFont():New("Arial",8,08,,.F.,,,,,.F.) // Normal
	oReport := ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
   Local  oBreak  := NIL
   Local  oBreak2 := NIL
   Local  oBreak3 := NIL
   Local  oBreak4 := NIL
   Local  oBreak5 := NIL

	Local  oReport, oSection, oSection2
	Local  oCel1, oCel2, oCel3, oCel4, oCel5, oCel6, oCel7, oCel8, oCel9, oCel10, oCel10a, oCel10b, oCel10c, oCel1a, oCel2a, oCel3a, oCel1b
	Local  oTotValor, oTotSaldo, oTotValor2, oTotSaldo2, oTotValor3, oTotSaldo3, oTotValor4, oTotSaldo4
	
	Local cOrdem := Alltrim(mv_par25)	

	oReport := TReport():New("RELNEGOCI","Relação de Inadimplência",,{|oReport| PrintReport(oReport) })
	oReport:SetLandScape()//Impressao em Paisagem
	oReport:SetTotalInLine(.F.)
		
	oSection := TRSection():New(oReport,"Relação de Inadimplência",(oMBrowse:cAlias))
	oSection:AutoSize()
	oSection:SetTotalInLine(.F.)
	oSection:SetTotalText("Total Geral")

	oCel1b := TRCell():New(oSection,"E1_FILIAL"	,"", "Filial"		,Nil,7,,,,.t.) //Clember 14/08/14
	oCel1b:oFontBody := oFont10
	oCel2a := TRCell():New(oSection,"E1_CCC"	,"", "C.Custo"		,Nil,TamSX3("E1_CCC")[1])
	oCel2a:oFontBody := oFont10
	oCel1a := TRCell():New(oSection,"E1_CLIENTE","", "Cliente"		,Nil,TamSX3("E1_CLIENTE")[1]+15)
	oCel1a:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"A1_NOME"	,"", "Nom. Cliente"	,Nil,30,,,,.t.)
	oCel3a:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"CNPJ"	,"", "CNPJ"	,Nil,30,,,,.t.)
	oCel3a:oFontBody := oFont10
	oCel2 := TRCell():New(oSection,"E1_NUM"		,"", "Título"		,Nil,TamSX3("E1_NUM")[1]+15)
	oCel2:oFontBody := oFont10
	oCel2a := TRCell():New(oSection,"NF_ELETR"	,"", "NF Eletr"		,Nil,10)
	oCel2a:oFontBody := oFont10
	oCel2 := TRCell():New(oSection,"DT6_DOC"		,"", "CTe"		,Nil,TamSX3("DT6_DOC")[1]+6)
	oCel2:oFontBody := oFont10	
	oCel4 := TRCell():New(oSection,"E1_TIPO"	,"", "Tipo"			,PesqPict("SE1","E1_TIPO"),TamSX3("E1_TIPO")[1]+5)
	oCel4:oFontBody := oFont10
	oCel5 := TRCell():New(oSection,"E1_EMISSAO"	,"", "Emissão"		,Nil,TamSX3("E1_EMISSAO")[1]+2)
	oCel5:oFontBody := oFont10
	oCel7 := TRCell():New(oSection,"E1_VENCREA"	,"", "Venc. real"	,PesqPict("SE1","E1_VENCREA"),TamSX3("E1_VENCREA")[1]+5)
	oCel7:oFontBody := oFont10
	oCel8 := TRCell():New(oSection,"E1_VALOR"	,"", "Valor"		,PesqPict("SE1","E1_VALOR"),TamSX3("E1_VALOR")[1]+5)
	oCel8:oFontBody := oFont10
	oCel9 := TRCell():New(oSection,"E1_VALLIQ"	,"", "Val. Liquido"	,PesqPict("SE1","E1_VALLIQ"),TamSX3("E1_VALLIQ")[1]+5)
	oCel9:oFontBody := oFont10
	oCel9 := TRCell():New(oSection,"DT6_VALTOT"	,"", "Val. CTe"	,PesqPict("DT6","DT6_VALTOT"),TamSX3("DT6_VALTOT")[1]+5)
	oCel9:oFontBody := oFont10	
	oCel9a:= TRCell():New(oSection,"E1_JUROS"	,"", "Juros"		,PesqPict("SE1","E1_JUROS"),TamSX3("E1_JUROS")[1])
	oCel9a:oFontBody := oFont10
	oCel9b:= TRCell():New(oSection,"E1_DESCONT"	,"", "Desconto"		,PesqPict("SE1","E1_DESCONT"),TamSX3("E1_DESCONT")[1])
	oCel9b:oFontBody := oFont10
	oCel10:= TRCell():New(oSection,"ATRASO"		,"", "Atraso"		,NIL,10)
	oCel10:oFontBody := oFont10
	//oCel10a:= TRCell():New(oSection,"ZX_DTEMISS","", "Negociacao",NIL,10)
	//oCel10a:oFontBody := oFont10
	oCel10b:= TRCell():New(oSection,"ZX_DTPAGTO","", "Previsão Pagto"	,NIL,12)
	oCel10b:oFontBody := oFont10
	oCel10c:= TRCell():New(oSection,"HISTORICO"	,"", "Historico",NIL,33,,,,.t.)
	oCel10c:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"A1_ZZNOCB"	,"", "Nom. Cobrador"	,Nil,30,,,,.t.) 
	oCel10:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"E1_HIST"	,"", "Historico 2"	,Nil,30,,,,.t.) 
	oCel10:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"E1_ZZRECOB"	,"", "Regua Cobranca"	,Nil,30,,,,.t.) 
	oCel10:oFontBody := oFont10
	oCel3a := TRCell():New(oSection,"ZX_STATUS"	,"", "Status"	,Nil,30,,,,.t.) 
	oCel10:oFontBody := oFont10

	If cOrdem == "1" // Totaliza por Nome de Cliente
		oBreak2	:= TRBreak():New(oSection,oSection:Cell("E1_CLIENTE"),'Total Cliente')
		oBreak2:oFontBody := oFont09B
		oTotValor:= TRFunction():New(oSection:Cell("E1_VALOR"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_VALOR"),NIL,.F.,.F.)
		oTotValor:oFontBody := oFont09B
		oTotSaldo:= TRFunction():New(oSection:Cell("E1_VALLIQ"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_VALLIQ"),NIL,.F.,.F.)
		oTotSaldo:oFontBody := oFont09B
			
	ElseIf cOrdem == "2" // Totaliza por Vencimento Real
	  
		oBreak2	:= TRBreak():New(oSection,oSection:Cell("E1_VENCREA"),'Total p/ Dia')
		oBreak2:oFontBody := oFont09B
		oTotValor:= TRFunction():New(oSection:Cell("E1_VALOR"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_VALOR"),NIL,.F.,.F.)
		oTotValor:oFontBody := oFont09B
		oTotSaldo:= TRFunction():New(oSection:Cell("E1_VALLIQ"),NIL,"SUM",oBreak2," ",PesqPict("SE1","E1_VALLIQ"),NIL,.F.,.F.)
		oTotSaldo:oFontBody := oFont09B
	   
	EndIf

	oBreak3 := TRBreak():New( oSection, { || }, "Total Geral")
	oBreak3:oFontBody := oFont09B
	oTotValor:= TRFunction():New(oSection:Cell("E1_VALOR"),NIL,"SUM",oBreak3," ",PesqPict("SE1","E1_VALOR"),NIL,.F.,.F.)
	oTotValor:oFontBody := oFont09B
	oTotSaldo:= TRFunction():New(oSection:Cell("E1_VALLIQ"),NIL,"SUM",oBreak3," ",PesqPict("SE1","E1_VALLIQ"),NIL,.F.,.F.)
	oTotSaldo:oFontBody := oFont09B
   
	oCel8:SetAlign("RIGHT")
	oCel9:SetAlign("RIGHT")
	
Return (oReport)

Static Function PrintReport(oReport)
	
	Local oSec1		:= oReport:Section(1)
	Local aArea 	:= (oMBrowse:cAlias)->(GetArea())
	Local aAreaSZX	:= SZX->(GetArea())
	Local cTit		:= ""
	Local cCTe		:= ""
	Local nValCTe	:= 0
	Local nValLiq	:= 0
	Local nValor	:= 0
	Local nReg		:= 1
	Local _cQry		:= ""
	Local nQtdReg  := 0	
	Local nQtdDesc := 0	
	Local nSaldo   := 0	
	Local nImp     := 0	
	Local nValPcc  := 0	
	Local cMostraCte := AllTrim(mv_par23)
	Local cConvert := AllTrim(mv_par24)

	Private cMVBR10925 	:= SuperGetMv("MV_BR10925", ,"2") 
	
	(oMBrowse:cAlias)->(oReport:SetMeter(RecCount()))
	oSec1:Init()
	
	(oMBrowse:cAlias)->(dbGoTop())
	Do While ( (oMBrowse:cAlias)->(!Eof()) )
		
		If oReport:Cancel()
			Exit
		EndIf
		If (oMBrowse:cAlias)->(IsMark(oMBrowse:cCampoMark,oMBrowse:cMarca ))
			oSec1:Cell("E1_CLIENTE"):Setvalue( POSICIONE("SA1",1,(oMBrowse:cAlias)->E1_FILIAL + (oMBrowse:cAlias)->E1_CLIENTE + (oMBrowse:cAlias)->E1_LOJA,"A1_COD") )
			oSec1:Cell("E1_FILIAL"):Setvalue((oMBrowse:cAlias)->E1_FILIAL) //+"/"+FWFilialName(cEmpAnt,(oMBrowse:cAlias)->E1_FILIAL,1)) Clember 29/09/14
			oSec1:Cell("E1_CCC"):Setvalue((oMBrowse:cAlias)->C_CUSTO)
			
			_cQry	:= "SELECT * FROM "+RetSqlName("DT6")+" DT6 " + CRLF 
			_cQry += "      where DT6_FILDOC = '"+(oMBrowse:cAlias)->E1_FILDEB+"' "+ CRLF 
			_cQry += "        and DT6.DT6_NUM = '"+(oMBrowse:cAlias)->TITULO+"' "+ CRLF 
			_cQry += "        and DT6.DT6_PREFIX = '"+(oMBrowse:cAlias)->E1_PREFIXO+"' "+CRLF 
			_cQry += "        and DT6.DT6_TIPO = '"+(oMBrowse:cAlias)->E1_TIPO+"' " + CRLF 
			_cQry += "        and DT6.DT6_CLIDEV = '"+(oMBrowse:cAlias)->E1_CLIENTE+"' "+ CRLF 
			_cQry += "        and DT6.DT6_LOJDEV = '"+(oMBrowse:cAlias)->E1_LOJA+"' " + CRLF 
			_cQry += "        and DT6.DT6_SERIE <> 'RO' " + CRLF 
			_cQry += "        and DT6.D_E_L_E_T_ = ' ' " + CRLF 

			TcQuery _cQry New Alias "QRYDT6"
			Count to nQtdReg			

			nValLiq 	:= 0
			nValor	:= 0
			nValCTe	:= 0
			nImp		:= 0                      
			nTxDia   := If (RecMoeda((oMBrowse:cAlias)->E1_EMISSAO,(oMBrowse:cAlias)->E1_MOEDA)>0,RecMoeda((oMBrowse:cAlias)->E1_EMISSAO,(oMBrowse:cAlias)->E1_MOEDA),1)
         /*
         If (oMBrowse:cAlias)->DATASUL = 'N'
			
				_cQuery := "SELECT E1_SALDO, E1_FILIAL, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA"+ CRLF  
				_cQuery += " FROM "+ RetSqlName("SE1")+ CRLF 
	         _cQuery += " WHERE D_E_L_E_T_ = ' '"+ CRLF 
			   _cQuery += " AND E1_TIPO IN ('IN-','CS-','IS-','PI-','CF-','AB-','IR-')"+ CRLF 
			   _cQuery += " AND E1_FILIAL = '"+(oMBrowse:cAlias)->E1_FILIAL+"' "+ CRLF 
				_cQuery += " AND E1_PREFIXO = '"+(oMBrowse:cAlias)->E1_PREFIXO+"' "+ CRLF ///(oMBrowse:cAlias)->E1_PREFIXO+(oMBrowse:cAlias)->TITULO+(oMBrowse:cAlias)->E1_PARCELA
				_cQuery += " AND E1_NUM = '"+(oMBrowse:cAlias)->TITULO+"' "+ CRLF 
				_cQuery += " AND E1_PARCELA = '"+(oMBrowse:cAlias)->E1_PARCELA+"' "+ CRLF 
				_cQuery += " AND E1_CLIENTE = '"+(oMBrowse:cAlias)->E1_CLIENTE+"' "+ CRLF 
				_cQuery += " AND E1_LOJA = '"+(oMBrowse:cAlias)->E1_LOJA+"' " + CRLF 
	
				TcQuery _cQuery New Alias "QRYSE1"
				Count to nQtdDesc
				If nQtdDesc <> 0
					QRYSE1->(dbGoTop())
					Do While ( QRYSE1->(!Eof()) )
					nImp += QRYSE1->E1_SALDO
					QRYSE1->(dbSkip())
					EndDo
	         EndIf
				QRYSE1->(DbCloseArea())
				
			EndIf
			*/
			If Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "1"
				cStatus := "Inadimplente"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "2"
				cStatus := "Análise Financeira"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "3"
				cStatus := "Protesto/Serasa"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "4"
				cStatus := "Saldo de Pagamento
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "5"
				cStatus := "Notificação Extrajudicial"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "6"
				cStatus := "Jurídico"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "7"
				cStatus := "Ação de Cobrança"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "8"
				cStatus := "Seguros"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "9"
				cStatus := "Comercial/Operação"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "10"
				cStatus := "Intercompany"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "11"
				cStatus := "Aguardando baixa"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "12"
				cStatus := "PDD"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "13"
				cStatus := "Bloqueio da Prestação de Serviços"
			ElseIf Alltrim((oMBrowse:cAlias)->ZX_STATUS) == "14"
				cStatus := "Pagamento Programado"				
			Else 
				cStatus := ""	
			EndIf	

			If cMostraCte = "1" .and. nQtdReg > 0

				QRYDT6->(dbGoTop())
				Do While ( QRYDT6->(!Eof()) )
               
					cCTe		:= QRYDT6->DT6_DOC // Clember 29/09/14
					cTit 		:= Alltrim((oMBrowse:cAlias)->TITULO)+"/"+Alltrim((oMBrowse:cAlias)->E1_PARCELA)  // Clember 29/09/14
					If nReg = 1

						nValLiq 	:= (oMBrowse:cAlias)->E1_VALLIQ
						//nValLiq 	:= If (nImp > 0,((oMBrowse:cAlias)->E1_SALDO - nImp + (oMBrowse:cAlias)->E1_SDACRES - (oMBrowse:cAlias)->E1_SDDECRE),;
						//((oMBrowse:cAlias)->E1_SALDO + (oMBrowse:cAlias)->E1_SDACRES - (oMBrowse:cAlias)->E1_SDDECRE))
						nValor	:= (oMBrowse:cAlias)->E1_VALOR
						nValCTe	:= QRYDT6->DT6_VALFRE
	    				nReg += 1
	    				
						If	(oMBrowse:cAlias)->E1_MOEDA <> 1
						
						nValLiq 	:= xMoeda(nValLiq,(oMBrowse:cAlias)->E1_MOEDA,1,If(cConvert=="1",(oMBrowse:cAlias)->E1_EMISSAO,dDataBase),2,Iif((oMBrowse:cAlias)->E1_MOEDA==2,Iif(!Empty((oMBrowse:cAlias)->E1_TXMOEDA),(oMBrowse:cAlias)->E1_TXMOEDA,nTxDia),1),1)
						nValor	:= xMoeda(nValor,(oMBrowse:cAlias)->E1_MOEDA,1,If(cConvert=="1",(oMBrowse:cAlias)->E1_EMISSAO,dDataBase),2,Iif((oMBrowse:cAlias)->E1_MOEDA==2,Iif(!Empty((oMBrowse:cAlias)->E1_TXMOEDA),(oMBrowse:cAlias)->E1_TXMOEDA,nTxDia),1),1)
						
						EndIf
						
					Else
						nValLiq 	:= 0
						nValor	:= 0
						nValCTe	:= QRYDT6->DT6_VALFRE
						If	(oMBrowse:cAlias)->E1_MOEDA <> 1
						
							nValCTe 	:= xMoeda(nValCTe,(oMBrowse:cAlias)->E1_MOEDA,1,If(cConvert=="1",(oMBrowse:cAlias)->E1_EMISSAO,dDataBase),2,Iif((oMBrowse:cAlias)->E1_MOEDA==2,Iif(!Empty((oMBrowse:cAlias)->E1_TXMOEDA),(oMBrowse:cAlias)->E1_TXMOEDA,nTxDia),1),1)
						
						EndIf						
               EndIf
					oSec1:Cell("E1_CLIENTE"):Setvalue( POSICIONE("SA1",1,(oMBrowse:cAlias)->E1_FILIAL + (oMBrowse:cAlias)->E1_CLIENTE + (oMBrowse:cAlias)->E1_LOJA,"A1_COD"))
					oSec1:Cell("E1_FILIAL"):Setvalue((oMBrowse:cAlias)->E1_FILIAL) //+"/"+FWFilialName(cEmpAnt,(oMBrowse:cAlias)->E1_FILIAL,1)) Clember 29/09/14
					oSec1:Cell("E1_CCC"):Setvalue((oMBrowse:cAlias)->C_CUSTO)
					oSec1:Cell("E1_NUM"):Setvalue(cTit)//Clember 14/08/14
					oSec1:Cell("E1_TIPO"):Setvalue((oMBrowse:cAlias)->E1_TIPO)
					//oSec1:Cell("A1_NOME"):Setvalue(substr(Alltrim((oMBrowse:cAlias)->A1_NOME),1,20)) // Clember 14/08/14
					oSec1:Cell("A1_NOME"):Setvalue(Alltrim((oMBrowse:cAlias)->A1_NOME)) // Clember 14/08/14 
					oSec1:Cell("CNPJ"):Setvalue((oMBrowse:cAlias)->A1_CGC)
					oSec1:Cell("E1_VALLIQ"):Setvalue(nValLiq)
					oSec1:Cell("E1_VALOR"):Setvalue(nValor)
					oSec1:Cell("E1_EMISSAO"):Setvalue((oMBrowse:cAlias)->E1_EMISSAO)
					oSec1:Cell("E1_VENCREA"):Setvalue((oMBrowse:cAlias)->E1_VENCREA)
					oSec1:Cell("NF_ELETR"):Setvalue((oMBrowse:cAlias)->NF_ELETR)
					oSec1:Cell("DT6_DOC"):Setvalue(QRYDT6->DT6_DOC)
					oSec1:Cell("DT6_VALTOT"):Setvalue(nValCTe)
					oSec1:Cell("E1_JUROS"):Setvalue((oMBrowse:cAlias)->E1_JUROS)		
					oSec1:Cell("E1_DESCONT"):Setvalue((oMBrowse:cAlias)->E1_DESCONT)
					oSec1:Cell("ATRASO"):Setvalue((oMBrowse:cAlias)->ATRASO)		
					//oSec1:Cell("ZX_DTEMISS"):Setvalue((oMBrowse:cAlias)->ZX_DTEMISS)
					oSec1:Cell("ZX_DTPAGTO"):Setvalue((oMBrowse:cAlias)->ZX_DTPAGTO)		
					oSec1:Cell("HISTORICO"):Setvalue(strtran(VisuHistorico(.F.,.T.),"-",""))
					oSec1:Cell("A1_ZZNOCB"):Setvalue(Alltrim((oMBrowse:cAlias)->A1_ZZNOCB))
					oSec1:Cell("E1_HIST"):Setvalue(Alltrim((oMBrowse:cAlias)->E1_HIST)) 
					oSec1:Cell("E1_ZZRECOB"):Setvalue(Alltrim((oMBrowse:cAlias)->E1_ZZRECOB))  
					oSec1:Cell("ZX_STATUS"):Setvalue(cStatus)

					oSec1:PrintLine()
				QRYDT6->(dbSkip())
				EndDo
				QRYDT6->(DbCloseArea())	  		
  				nReg := 1
				(oMBrowse:cAlias)->(dbSkip())
				loop
			ELSE
				cTit := Alltrim((oMBrowse:cAlias)->TITULO)+"/"+Alltrim((oMBrowse:cAlias)->E1_PARCELA)
				nValLiq 	:= (oMBrowse:cAlias)->E1_VALLIQ
				//nValLiq 	:=  If (nQtdDesc > 0,((oMBrowse:cAlias)->E1_SALDO - nImp + (oMBrowse:cAlias)->E1_SDACRES - (oMBrowse:cAlias)->E1_SDDECRE),;
				//((oMBrowse:cAlias)->E1_SALDO + (oMBrowse:cAlias)->E1_SDACRES - (oMBrowse:cAlias)->E1_SDDECRE))
				nValor	:= (oMBrowse:cAlias)->E1_VALOR
				If	(oMBrowse:cAlias)->E1_MOEDA <> 1
						
					nValLiq 	:= xMoeda(nValLiq,(oMBrowse:cAlias)->E1_MOEDA,1,If(cConvert=="1",(oMBrowse:cAlias)->E1_EMISSAO,dDataBase),2,Iif((oMBrowse:cAlias)->E1_MOEDA==2,Iif(!Empty((oMBrowse:cAlias)->E1_TXMOEDA),(oMBrowse:cAlias)->E1_TXMOEDA,nTxDia),1),1)
					nValor	:= xMoeda(nValor,(oMBrowse:cAlias)->E1_MOEDA,1,If(cConvert=="1",(oMBrowse:cAlias)->E1_EMISSAO,dDataBase),2,Iif((oMBrowse:cAlias)->E1_MOEDA==2,Iif(!Empty((oMBrowse:cAlias)->E1_TXMOEDA),(oMBrowse:cAlias)->E1_TXMOEDA,nTxDia),1),1)
						
				EndIf
			EndIf
			
			oSec1:Cell("E1_NUM"):Setvalue(cTit)//Clember 14/08/14
			oSec1:Cell("E1_TIPO"):Setvalue((oMBrowse:cAlias)->E1_TIPO)
			//oSec1:Cell("A1_NOME"):Setvalue(substr(Alltrim((oMBrowse:cAlias)->A1_NOME),1,20)) // Clember 14/08/14
			oSec1:Cell("A1_NOME"):Setvalue(Alltrim((oMBrowse:cAlias)->A1_NOME)) // Clember 14/08/14   
			oSec1:Cell("CNPJ"):Setvalue((oMBrowse:cAlias)->A1_CGC)
			oSec1:Cell("E1_VALLIQ"):Setvalue(nValLiq)
			oSec1:Cell("E1_VALOR"):Setvalue(nValor)
			oSec1:Cell("E1_EMISSAO"):Setvalue((oMBrowse:cAlias)->E1_EMISSAO)
			oSec1:Cell("E1_VENCREA"):Setvalue((oMBrowse:cAlias)->E1_VENCREA)
			oSec1:Cell("NF_ELETR"):Setvalue((oMBrowse:cAlias)->NF_ELETR)
			oSec1:Cell("DT6_DOC"):Setvalue(Space(9))
			oSec1:Cell("DT6_VALTOT"):Setvalue(nValCTe)			
			oSec1:Cell("E1_JUROS"):Setvalue((oMBrowse:cAlias)->E1_JUROS)		
			oSec1:Cell("E1_DESCONT"):Setvalue((oMBrowse:cAlias)->E1_DESCONT)
			oSec1:Cell("ATRASO"):Setvalue((oMBrowse:cAlias)->ATRASO)		
			//oSec1:Cell("ZX_DTEMISS"):Setvalue((oMBrowse:cAlias)->ZX_DTEMISS)
			oSec1:Cell("ZX_DTPAGTO"):Setvalue((oMBrowse:cAlias)->ZX_DTPAGTO)		
			oSec1:Cell("HISTORICO"):Setvalue(strtran(VisuHistorico(.F.,.T.),"-",""))
			oSec1:Cell("A1_ZZNOCB"):Setvalue(Alltrim((oMBrowse:cAlias)->A1_ZZNOCB)) // Clember 14/08/14
			oSec1:Cell("E1_HIST"):Setvalue(Alltrim((oMBrowse:cAlias)->E1_HIST)) 
			oSec1:Cell("E1_ZZRECOB"):Setvalue(Alltrim((oMBrowse:cAlias)->E1_ZZRECOB))  
			oSec1:Cell("ZX_STATUS"):Setvalue(cStatus)  

			oSec1:PrintLine()

		QRYDT6->(DbCloseArea())	
		EndIf
	(oMBrowse:cAlias)->(dbSkip())
	EndDo

	oSec1:Finish()
	oReport:sKIPLINE()
	RestArea(aArea)
	RestArea(aAreaSZX)
Return

Static __cRetOpc

User Function SZYLAY()
 Local lRet     := .F.
 Local nUsado   := 0,  nOpcA    := 0, nSX3Campo := 0
 Local aColCTT  := {}, aHeadCTT := {}
 Local oDlgCons, oGetCons
 Local aCposIni := {"ZY_LAYOUT", "ZY_DESCLAY" }
 Local cSql     := ""

	__cRetOpc := ""
	HS_BDados("SZY", @aHeadCTT, @aColCTT, @nUsado, 1, .F.,,,,"/",,,,,,.T.,,,,,, aCposIni)

	cSql := " select distinct SZY.ZY_LAYOUT, SZY.ZY_DESCLAY "
	cSql += "   from " + RetSqlName("SZY") + " SZY "
	cSql += "  where SZY.ZY_FILIAL  = '" + xFilial("SZY") + "'
   cSql += "    and SZY.ZY_USUARIO = '" + retcodusr() + "' "
   cSql += "    and SZY.D_E_L_E_T_ = ' ' "
   
	aColCTT := {}
   TCQuery cSql New Alias "TMPSZY"
   
   While !TMPSZY->(Eof()) 
		AAdd(aColCTT, { TMPSZY->ZY_LAYOUT, TMPSZY->ZY_DESCLAY, .F.})
      TMPSZY->(DbSkip())
   End
   TMPSZY->(DbCloseArea())

	Define MsDialog oDlgCons Title OemToAnsi("Consulta Centro de Custo Filial ") From 000, 000 To 500, 600 Of oMainWnd PIXEL  

		oPPesq	:=	tPanel():New(000, 000,, oDlgCons,,,,,, 045, 600)
		oPPesq:Align := CONTROL_ALIGN_TOP

		oGetCons := MsNewGetDados():New(045, 000, 252, 302, 0,,,,,, 99999,,,, oDlgCons, aHeadCTT, aColCTT)

		U_GDPesqu( , , oGetCons, oPPesq, 002)

	Activate MsDialog oDlgCons Centered ON INIT EnchoiceBar (oDlgCons, {	|| nOpcA := 1, oDlgCons:End()},	{|| nOpcA := 0, oDlgCons:End()} )

	If nOpcA == 1
 		__cRetOpc := oGetCons:aCols[oGetCons:nAt, 1]
		lRet := .T.
	EndIf

Return(lRet)

User Function RETLAY()
Return __cRetOpc


Static Function InSql(cString, cSep)

Local cInSql := ""
Local aInSql := {}
Local i      := 0

cString := AllTrim(cString)
aInSql  := StrTokArr(cString,"|")

For i := 1 To Len(aInSql)
 cInSql += Iif(Empty(cInSql), "", ", ") + "'" + aInSql[i] + "'" 
Next

Return cInSql                   
