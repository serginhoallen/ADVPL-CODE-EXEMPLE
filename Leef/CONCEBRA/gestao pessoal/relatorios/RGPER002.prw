#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER002 ³ Autor ³ Diego Bueno           ³ Data ³ 05/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão do Indicador G.R.I.                              ³±±
±±³          ³ Planilha enviada mensalmente a BOVESPA  			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / G.R.I.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function RGPER002()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local   aArea 		:= GetArea()
	Local   cFilialDe  := " "
	Local 	cFilialAte  := " "
	Local	cMatriDe  	:= " "
	Local	cMatriAte   := " "
	Local 	cFuncaoDe  := " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde := " "
	Local	cCCate := " "
	Local 	dDataDe  := StoD("")
	Local 	dDataAte  := StoD("")
	Local 	cSitFol := " ("
	Local 	cCateg  := " ("
	Local   cEol          := chr(13)+chr(10)
	Local   nOrdem		:= 1
	
	Local I := 1
	
	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private   cQry          := ""
	Private cLocFile    := ""
	Private cPerg       := "RGPER002"

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPerg()
	if !Pergunte(cPerg,.t.)
		return
	endif

	cFilialDe     	:= mv_par01
	cFilialAte    	:= mv_par02
	cMatriDe  	 	:= mv_par03
	cMatriAte   	:= mv_par04
	cFuncaoDe     	:= mv_par05
	cFuncaoAte    	:= mv_par06
	cCcDe			:= mv_par07
	cCcAte			:= mv_par08
	dDataDe	    	:= mv_par09
	dDataAte	   	:= mv_par10
	dDataDemDe	    := mv_par11
	dDataDemAte	   	:= mv_par12
	Private dRefDe  := substr(mv_par13,3,4)+substr(mv_par13,1,2) // Inverte Mes Ano para AnoMes   022016
	Private dRefAte := substr(mv_par14,3,4)+substr(mv_par14,1,2)

	For I := 1 To Len(AllTrim(mv_par15))
		cSitFol += "'"+SubSTr(mv_par15,I,1)+"'"
		If I <> Len(AllTrim(mv_par15))
			cSitFol += ","
		EndIf
	Next
	cSitFol += ")"

	For I := 1 To Len(AllTrim(mv_par16))
		cCateg += "'"+SubSTr(mv_par16,I,1)+"'"
		If I <> Len(AllTrim(mv_par16))
			cCateg += ","
		EndIf
	Next     
	cCateg += ")"

	nOrdem  		:= mv_par17
	cLocFile 	    := mv_par18

	if Empty((cLocFile))
		MsgInfo("Por favor, informe o diretório onde sera salvo a Planilha Eletrônica!","PARAMETROS INVALIDOS")
		return
	endif

	cQry:="SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, "	
	cQry+="CASE WHEN SRA.RA_SEXO = 'M' THEN 'MASCULINO' WHEN SRA.RA_SEXO = 'F' THEN 'FEMININO' ELSE 'NAO INFORMADO' END AS RA_SEXO, "
	cQry+="SRA.RA_NASC,

	//	cQry+=" ( SELECT RA_ADMISSA, RE_DATA FROM " +RetSqlName("SRE")+ " SRE "
	//	cQry+="  	LEFT JOIN  " +RetSqlName("SRA")+" ON RA_MAT = RE_MATP AND  SRE.D_E_L_E_T_ = SRE.D_E_L_E_T_ "
	// 	cQry+="   WHERE SRE.D_E_L_E_T_<>'*'  "
	//	cQry+="   ORDER BY RE_DATA ) AS RA_ADMISSA, "
	cQry+=" SRA.RA_ADMISSA, "	 	 
	cQry+="CASE WHEN SUBSTRING(RA_DEMISSA,1,4)+SUBSTRING(RA_DEMISSA,5,2) BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' THEN SRA.RA_DEMISSA ELSE ' ' END AS RA_DEMISSA, "
	cQry+="CASE WHEN SRA.RA_RACACOR = '1' THEN 'INDIGENA' WHEN SRA.RA_RACACOR = '2' THEN 'BRANCA' WHEN SRA.RA_RACACOR = '4' THEN 'NEGRA' WHEN SRA.RA_RACACOR = '6' THEN 'AMARELA' WHEN SRA.RA_RACACOR = '8' THEN 'PARDA' ELSE 'NAO INFORMADO' END RA_RACACOR,"
	cQry+="CASE WHEN SRA.RA_DEFIFIS = '1' THEN 'SIM' ELSE 'NAO' END RA_DEFIFIS,"
	cQry+="SX5.X5_DESCRI AS ESCOLARIDADE,"		
	cQry+="CASE WHEN SRA.RA_TPCONTR = '1' THEN 'NAO' ELSE 'SIM' END RA_TPCONTR,"
	//	cQry+="CASE WHEN SRA.RA_SITFOLH = ' ' OR SRA.RA_SITFOLH = 'F' OR SRA.RA_SITFOLH = 'T' THEN 'ATIVO'

	cQry+="CASE WHEN SUBSTRING(RA_DEMISSA,1,4)+SUBSTRING(RA_DEMISSA,5,2) BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' THEN 'DEMITIDO'
	cQry+="     WHEN SRA.RA_SITFOLH = 'A' THEN 'SUSPENSO' ELSE 'ATIVO' END AS RA_SITFOLH,"
	//	cQry+="     WHEN SRA.RA_SITFOLH = 'A' THEN 'SUSPENSO' ELSE 'DEMITIDO' END AS RA_SITFOLH,"
	cQry+="(SELECT X5_DESCRI FROM "+RetSqlName("SX5")+"WHERE D_E_L_E_T_ = ' ' AND X5_TABELA = '28' AND X5_CHAVE = RA_CATFUNC) RA_CATFUNC,"
	cQry+="SRJ.RJ_DESC, "
	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 'MENOR APRENDIZ' ELSE 'INDEFINIDO' END AS CATEGORIA,	"

	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 'EMPREGADOS PROPRIOS/CLT' "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 'EMPREGADOS PROPRIOS/CLT' "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 'EMPREGADOS PROPRIOS/CLT' "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 'EMPREGADOS PROPRIOS/CLT' "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 'EMPREGADOS PROPRIOS/CLT' "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 'EMPREGADOS PROPRIOS/CLT' "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 'ESTAGIARIOS' "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 'APRENDIZES' ELSE 'INDEFINIDO' END AS TIPOCONTRATACAO, "//'MENOR APRENDIZ' ELSE 'INDEFINIDO' END AS CATEGORIA,	"

	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 'NAO' "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 'NAO' "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 'SIM' "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 'SIM' "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 'SIM' "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 'SIM' "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 'NAO' "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 'NAO' ELSE 'INDEFINIDO' END AS ACORDOCOLETIVO, "//'MENOR APRENDIZ' 

	//	"INSS", 
	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 20 "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 20 "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 20 "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 20 "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 20 "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 20 "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 0 "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 20 ELSE 0 END AS INSS, "//'MENOR APRENDIZ' 

	//	"Terceiros",
	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 5.8 "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 5.8 "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 5.8 "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 5.8 "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 5.8 "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 5.8 "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 0 "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 5.8 ELSE 0 END AS TERCEIROS, "//'MENOR APRENDIZ' 

	//	"Sat/Rat",
	cQry+="CASE WHEN SRJ.RJ_XNIVEL = '1' THEN 3 "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 3 "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 3 "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 3 "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 3 "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 3 "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 3 "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 3 ELSE 0 END AS SATRAT, "//'MENOR APRENDIZ' 

	//	"FGTS",
	cQry+="CASE WHEN SRA.RA_CATFUNC = 'A' THEN 0 "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '1' THEN 0 "//'CONSELHEIRO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '2' THEN 0 "//'DIRETORES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '3' THEN 8 "//'GERENTES' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '4' THEN 8 "//'COORDERNADOR-SUPERVISOR' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '5' THEN 8 "//'ADMINISTRATIVO' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '6' THEN 8 "//'OPERACIONAL' "
	cQry+=" WHEN SRJ.RJ_XNIVEL = '7' THEN 0 "//'ESTAGIARIO'	"
	cQry+=" WHEN SRJ.RJ_XNIVEL = '8' THEN 2 ELSE 0 END AS FGTS, "//'MENOR APRENDIZ'

	//	cQry+="	SQB.QB_DESCRIC, SRA.RA_CC, COALESCE(R3_VALOR,RA_SALARIO) AS RA_SALARIO, SRA.RA_DTFIMCT, CTT_DESC01 "	
	cQry+="	SQB.QB_DESCRIC, SRA.RA_CC, SRA.RA_SALARIO, SRA.RA_DTFIMCT, CTT_DESC01 "	
	cQry+="		FROM "+RetSqlName("SRA")+" SRA "+cEOL	
	cQry+="INNER JOIN "+RetSqlName("SRD")+" SRD ON SRA.RA_FILIAL = SRD.RD_FILIAL AND SRA.RA_MAT = SRD.RD_MAT "+cEOL	
	cQry+="	AND SRD.RD_DATARQ BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' AND SRD.RD_VALOR > 0 AND SRD.D_E_L_E_T_  <> '*' "+cEOL

	// Desconsiderar rescisao complementar	
	cQry+="	AND SRD.RD_FILIAL+SRD.RD_MAT NOT IN "+cEOL    
	cQry+="		(SELECT RG_FILIAL+RG_MAT FROM "+RetSqlName("SRG")+" SRG WHERE  RG_FILIAL = RD_FILIAL AND RG_MAT = RD_MAT AND RG_RESCDIS <> '0' "+cEOL
	cQry+="	  		AND SUBSTRING(RG_DATAHOM,1,6 ) = SRD.RD_DATARQ AND SRG.D_E_L_E_T_ <> '*' "+cEOL
	cQry+="	  		AND RG_FILIAL+RG_MAT NOT IN ( SELECT RG_FILIAL+RG_MAT FROM "+RetSqlName("SRG")+" WHERE  RG_FILIAL = SRG.RG_FILIAL "+cEOL
	cQry+="	  		AND RG_MAT = SRG.RG_MAT AND RG_RESCDIS = '0' AND SUBSTRING(RG_DATAHOM,1,6 ) = SRD.RD_DATARQ AND D_E_L_E_T_ <> '*') ) "+cEOL

	cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO AND SQB.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON SRA.RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SX5")+" SX5 ON X5_FILIAL = '"+xFilial("SX5")+"' AND SX5.X5_TABELA = '26' AND SRA.RA_GRINRAI = SX5.X5_CHAVE AND SX5.D_E_L_E_T_  <> '*'"+cEOL	
	//	cQry+="LEFT JOIN "+RetSqlName("SR7")+" SR7 ON SR7.R7_FILIAL = RA_FILIAL  "+cEOL
	//	cQry+="		AND SR7.R7_MAT = RA_MAT AND SUBSTRING(R7_DATA,1,4)+SUBSTRING(R7_DATA,5,2) = SRD.RD_DATARQ AND SR7.D_E_L_E_T_  <> '*' "+cEOL	
	//	cQry+="		AND SR7.R7_MAT = RA_MAT AND SUBSTRING(R7_DATA,1,4)+SUBSTRING(R7_DATA,5,2) = '"+dRefAte+"' AND SR7.D_E_L_E_T_  <> '*' "+cEOL	
	//	cQry+="LEFT JOIN "+RetSqlName("SR3")+" SR3 ON SR3.R3_FILIAL = SR7.R7_FILIAL  "+cEOL
	//	cQry+="		AND SR7.R7_MAT = SR3.R3_MAT AND SR7.R7_DATA = SR3.R3_DATA AND SR7.R7_TIPO = SR3.R3_TIPO AND SR3.D_E_L_E_T_  <> '*' "+cEOL	
	cQry+="WHERE SRA.D_E_L_E_T_ <> '*'	"+cEOL

	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO
	cQry+= "  AND '"+cEmpAnt+"'+RA_FILIAL+RA_MAT NOT IN  ( SELECT LTRIM(RTRIM(RE_EMPD))+LTRIM(RTRIM(RE_FILIALD))+RE_MATD  FROM ("
	cQry+= "	SELECT TOP 1 * FROM " +RetSqlName("SRE")+" WHERE D_E_L_E_T_<>'*' AND RE_MATD = RA_MAT ORDER BY R_E_C_N_O_ DESC ) TRANSFILIAL  "
	cQry+= "  WHERE TRANSFILIAL.D_E_L_E_T_<>'*' "
	cQry+= "	AND ( TRANSFILIAL.RE_FILIALD <> TRANSFILIAL.RE_FILIALP OR TRANSFILIAL.RE_EMPD <> TRANSFILIAL.RE_EMPP ) "
	cQry+= "	AND TRANSFILIAL.RE_FILIALP <> RA_FILIAL "
	cQry+= "	AND SUBSTRING(TRANSFILIAL.RE_DATA,1,4)+SUBSTRING(TRANSFILIAL.RE_DATA,5,2) >= '"+dRefDe +"' "
	cQry+= "	AND SUBSTRING(TRANSFILIAL.RE_DATA,1,4)+SUBSTRING(TRANSFILIAL.RE_DATA,5,2) <= '"+dRefAte +"'  " 
	cQry+="  	AND TRANSFILIAL.RE_DATA = (SELECT MAX(RE_DATA) FROM "+RetSqlName("SRE")+" RE WHERE RE.RE_MATD = TRANSFILIAL.RE_MATD AND RE.D_E_L_E_T_ <> '*' ))  "+cEOL
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	cQry+="AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="AND SRA.RA_MAT BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"+cEOL
	cQry+="AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
	cQry+="AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	cQry+="AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	

	cQry+=" AND ( SRD.RD_ROTEIR = 'FOL'  OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42107

	cQry+="GROUP BY SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_SEXO, "+cEOL
	cQry+=" SRA.RA_NASC,SRA.RA_ADMISSA,SRA.RA_DEMISSA,SRA.RA_RACACOR, "+cEOL
	cQry+=" SRA.RA_DEFIFIS,RA_DEFIFIS,SX5.X5_DESCRI,SRA.RA_TPCONTR, "+cEOL
	cQry+=" SRA.RA_SITFOLH,RA_CATFUNC,SRJ.RJ_DESC,SRJ.RJ_XNIVEL, "+cEOL
	cQry+=" SQB.QB_DESCRIC,SRA.RA_CC, "+cEOL
	//	cQry+=" SR3.R3_VALOR,SRA.RA_SALARIO, "+cEOL
	cQry+=" SRA.RA_SALARIO, "+cEOL
	cQry+=" SRA.RA_DTFIMCT,CTT_DESC01  "+cEOL

	If nOrdem == 1 // matricula
		cQry+="ORDER BY SRA.RA_MAT"
	ElseIf nOrdem == 2 // Nome
		cQry+="ORDER BY SRA.RA_NOME"
	ElseIf nOrdem == 3 // Funcao
		cQry+="ORDER BY SRJ.RJ_DESC "
	ElseIf nOrdem == 4 // Departamento
		cQry+="ORDER BY SQB.QB_DESCRIC "
	ElseIf nOrdem == 5 // Ordem de data
		cQry+="ORDER BY CTT_DESC01"
	Endif

	cQry := ChangeQuery(cQry)
	/*if Select("TRB") > 0
	TRB->(DbCloseArea())
	endif
	*/

	//MemoWrite("C:\temp\RGEPR002.sql",cQry)

	Processa( {|| RGPER02A() }, "Aguarde...", "Selecionando os dados...",.F.)
	
	RestArea(aArea)
Return


Static Function RGPER02A
	
	ProcRegua(RecCount())
	
	IncProc("Selecionando os dados..." )
	
	TcQuery cQry New Alias "TRB"
	//TcSetField("TRB","SRA.RA_SALARIO","N",TamSx3("SRA.RA_SALARIO")[1],TamSx3("SRA.RA_SALARIO")[2])
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_DEMISSA","D",8,0)
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR02Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)
	
	TRB->(DbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ ValPerg()  ³ Autor ³ Diego Bueno               ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria perguntas no SX1	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)

	putSx1(     cPerg,"01","Filial De           ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0"/**campo para consulta padrão*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Filial Ate          ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"03","Matricula De        ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Matricula Ate       ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"05","Funcao De           ?","."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"06","Funcao Ate          ?","."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"07","C. Custo De		    ?","."     ,"."       ,"mv_CH7","C",09,0,0,"G","","CTT","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"08","C. Custo Ate        ?","."     ,"."       ,"mv_CH8","C",09,0,0,"G","","CTT","","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"09","Data Admissao De    ?","."     ,"."       ,"mv_CH9","D",08,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"10","Data Admissao Ate   ?","."     ,"."       ,"mv_CHA","D",08,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"11","Data Demissao De    ?","."     ,"."       ,"mv_CHB","D",08,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"12","Data Demissao Ate   ?","."     ,"."       ,"mv_CHC","D",08,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"13","Data Referencia De  ?","."     ,"."       ,"mv_CHD","C",06,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"14","Data Referencia Ate ?","."     ,"."       ,"mv_CHE","C",06,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"15","Situação Folha      ?","."     ,"."       ,"mv_CHF","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR15","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"16","Categoria           ?","."     ,"."       ,"mv_CHG","C",20,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR16","","","","","","","","","","","","","","","","")
	putSx1( 	cPerg,"17","Ordem               ?","."     ,"."       ,"mv_CHH","N",01,0,0,"C","","","","","MV_PAR17","Matricula","Matricula","Matricula","Nome","Nome","Nome","Funcao","Funcao","Funcao","Departamento","Departamento","Departamento","C.Custo","C.Custo","C.Custo")
	putSx1(     cPerg,"18","Salvar Em           ?","."     ,"."       ,"mv_CHI","C",50,0,0,"G","","GW_DIR","","","MV_PAR18","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR02Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SPCPR02Excel()
	Local oFWMSExcel := FWMSExcel():New()
	Local oMsExcel
	Local aCells
	Local cType
	Local cColumn
	Local cFile
	Local cFileTMP
	Local cPicture
	Local lTotal
	Local nRow
	Local nRows
	Local nField
	Local nFields
	Local nAlign
	Local nFormat
	Local uCell
	Local _aHeadXls :={}
	Local _aColsXls :={}

	Local cWorkSheet := "Relação de Funcionarios - Ordem Matrícula em "+DtoC(Date())+" as "+Time()
	Local cTable     := cWorkSheet
	Local lTotalize  := .F.
	Local lPicture   := .F.

	dbSelectArea("TRB")
	TRB->(dbGoTop())


	nRecSM0 := SM0->( Recno() )
	DBSelectArea("SM0")
	IF DBSeek(cEmpAnt + TRB->RA_FILIAL)
		cEmpregador:= SUBSTR(SM0->M0_NOMECOM,1,45) //"CONCEBRA-CONCESSIONARIA DAS RODOVIAS CENTRAIS"
		nCNPJ := SUBS(SM0->M0_CGC,1,14)
		cLogra:=SUBSTR(SM0->M0_ENDENT,1,49)
	ENDIF

	_aHeadXls := {"Nome empresa","Filial","Matricula","Nome","Sexo","Dt.nasc.","Região","Etnia","Deficiente","Escolaridade","Situação","Dt.Admissão","Dt.Demissão","Categoria funcional","Periodo de trabalho","Cont.Prazo det","Dt. termino cont.","Tipo contratação";
	,"Acordo de negociacao","Licenca mat/pat","Dt.ini licenca","Dt.ret licenca","Funcao/tit do cargo","Desc departamento","Cod. CC","C.custo","Salario", "INSS (%)", "Terceiros (%)", "Sat/Rat (%)", "FGTS (%)", "Adicionais fixo"}

	ProcRegua(RecCount())
	While !TRB->(Eof())    

		IncProc("Gerando a matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)

		cQry:="SELECT MAX(R8_DATAINI)R8_DATAINI,R8_DATAFIM "
		cQry+="FROM "+RetSqlName("SR8")
		cQry+=" WHERE D_E_L_E_T_ <> '*'"
		cQry+="AND R8_MAT = '"+TRB->RA_MAT+"'"
		cQry+=" AND R8_TIPO IN ('Q') "
		cQry+="GROUP BY R8_DATAINI,R8_DATAFIM"

				//MemoWrite("C:\temp\RGEPR002a.sql",cQry)

		TcQuery cQry New Alias "TRC"
		dbSelectArea("TRC")
		TRC->(dbGoTop())

		aAdd(_aColsXls,{cEmpregador,TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_SEXO,STOD(TRB->RA_NASC),"CENTRO-OESTE",TRB->RA_RACACOR,TRB->RA_DEFIFIS,TRB->ESCOLARIDADE,TRB->RA_SITFOLH,TRB->RA_ADMISSA,TRB->RA_DEMISSA,TRB->CATEGORIA,;
		getHorasPadrao(TRB->RA_MAT),TRB->RA_TPCONTR,IIF(TRB->RA_TPCONTR== 'SIM',STOD(TRB->RA_DTFIMCT),""),TRB->TIPOCONTRATACAO,TRB->ACORDOCOLETIVO,IIF(TRC->(EOF()),'NAO','SIM'),STOD(TRC->R8_DATAINI),STOD(TRC->R8_DATAFIM),TRB->RJ_DESC,;
		TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_SALARIO,TRB->INSS,TRB->TERCEIROS,TRB->SATRAT, TRB->FGTS,isAdNoturno(TRB->RA_MAT)})
		TRC->(dbclosearea())

		TRB->(DbSkip())
	End

	If Len(_aColsXls) > 0

		BEGIN SEQUENCE

			oFWMSExcel:AddworkSheet(cWorkSheet)
			oFWMSExcel:AddTable(cWorkSheet,cTable)

			nFields := Len( _aHeadXls )
			For nField := 1 To nFields
				cType   := "C"
				cType := ValType(_aColsXls[1][nField])
				nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
				nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
				cColumn := _aHeadXls[nField]
				lTotal  := .F. // ( lTotalize .and. cType == "N" )
				oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
			Next nField

			oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
			oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'

			aCells := Array(nFields)
			nRows  := Len( _aColsXls )
			For nRow := 1 To nRows
				IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")
				For nField := 1 To nFields
					uCell := _aColsXls[nRow][nField]
					If Valtype(uCell) == "D" .AND. EMPTY(uCell)
						aCells[nField] := space(8)
					Else
						aCells[nField] := uCell
					Endif
				Next nField
				oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
			Next nRow
			oFWMSExcel:Activate()

			cFile := ( CriaTrab( NIL, .F. ) + ".xls" )

			While File( cFile )
				cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
			End While

			oFWMSExcel:GetXMLFile( cFile )
			oFWMSExcel:DeActivate()

			IF .NOT.( File( cFile ) )
				MsgStop("Falha ao tentar criar arquivo "+cFile)
				cFile := ""
				BREAK
			EndIF

			cLocFile := AllTrim(cLocFile)
			if SubStr(cLocFile,Len(cLocFile),1) <> '\'
				cLocFile += '\'
			endif

			cFileTMP := ( cLocFile + cFile )
			IF .NOT.( __CopyFile( cFile , cFileTMP ) )
				MsgStop("Falha ao tentar salvar arquivo em "+cLocFile)
				fErase( cFile )
				cFile := ""
				BREAK
			EndIF

			fErase( cFile )

			cFile := cFileTMP

			IF .NOT.( File( cFile ) )
				MsgStop("Falha ao tentar salvar arquivo em "+cLocFile)
				cFile := ""
				BREAK
			EndIF

			IF .NOT.( ApOleClient("MsExcel") )
				MsgStop("Falha ao tentar abrir arquivo "+cFile+". Excel não instalado!")
				BREAK
			EndIF

			oMsExcel:= MsExcel():New()
			oMsExcel:WorkBooks:Open( cFile )
			oMsExcel:SetVisible( .T. )
			oMsExcel:= oMsExcel:Destroy()
		END SEQUENCE

		oFWMSExcel := FreeObj( oFWMSExcel )


	else
		MsgInfo("Não há dados para serem impressos!","VERIFIQUE OS PARAMETROS")	
	endif

Return




Static Function getHorasPadrao(cMatricula)
	Local nHorasDias := 0
	Local cQry := " "
	Default cMatricula := ''

	if ! Empty(cMatricula)
		cQry := " SELECT SUM(TOTAL) / 5.5 AS HORASDIAS, R6_XHRSDIA FROM "
		cQry += " ( "
		cQry += " 		SELECT R6_XHRSDIA, ISNULL(PF_TURNOPA,RA_TNOTRAB) AS PF_TURNOPA, "
		cQry += " 				ISNULL(PF_SEQUEPA,RA_SEQTURN) AS PF_SEQUEPA, "
		cQry += " 				(PJ_HRTOTAL - PJ_HRSINT1 - PJ_HRSINT2 - PJ_HRSINT3) TOTAL, "
		cQry += " 				PF_DATA, SPJ.R_E_C_N_O_ "
		cQry += " 		FROM "+RetSqlName("SRA")+" SRA "
		cQry += " 		LEFT JOIN  "+RetSqlName("SPF")+" SPF ON PF_FILIAL = RA_FILIAL "
		cQry += " 			AND PF_MAT = RA_MAT "
		cQry += " 			AND PF_DATA = (SELECT MAX(PF_DATA) FROM  "+RetSqlName("SPF")+" WHERE PF_MAT = '"+cMatricula+"' AND D_E_L_E_T_ <> '*') "
		cQry += " 			AND SRA.D_E_L_E_T_ =  SPF.D_E_L_E_T_            "
		cQry += " 		INNER JOIN  "+RetSqlName("SPJ")+" SPJ ON PJ_FILIAL = '"+xFilial("SPJ")+"'           "
		cQry += " 			AND PJ_TURNO = ISNULL(PF_TURNOPA,RA_TNOTRAB)  "
		cQry += " 			AND PJ_SEMANA = ISNULL(PF_SEQUEPA,RA_SEQTURN) "
		cQry += " 			AND SPJ.D_E_L_E_T_ = SPF.D_E_L_E_T_ "
		cQry += " 		INNER JOIN "+RetSqlName("SR6")+" SR6 ON R6_FILIAL = '"+xFilial("SR6")+"' "
		cQry += " 			AND R6_TURNO = PJ_TURNO	"
		cQry += " 		 WHERE RA_MAT = '"+cMatricula+"' AND SRA.D_E_L_E_T_ <> '*' AND PJ_HRTOTAL > 0 "
		cQry += " 		GROUP BY PF_TURNOPA,RA_TNOTRAB,PF_SEQUEPA,RA_SEQTURN,PJ_HRTOTAL,R6_XHRSDIA, "
		cQry += " 					PJ_HRSINT1,PJ_HRSINT2,PJ_HRSINT3,PF_DATA,SPJ.R_E_C_N_O_	"
		cQry += " ) AA GROUP BY R6_XHRSDIA "

		cQry := ChangeQuery(cQry)
		if Select("HORAS") > 0
			HORAS->(DbCloseArea())
		endif

		//	MemoWrite("C:\temp\RGEPR001b.sql",cQry)

		TcQuery cQry New Alias "HORAS"
		TcSetField("HORAS","HORASDIAS","N",17,2)
		TcSetField("HORAS","R6_XHRSDIA","N",17,2)		

		dbSelectArea("HORAS")
		//	nHorasDias	:= HORAS->HORASDIAS
		nHorasDias	:= HORAS->R6_XHRSDIA
		HORAS->(DbCloseArea())		
	endif	

Return(nHorasDias)




Static Function isAdNoturno(cMatricula)
	Local nQtd := 0
	Local cQry := " "
	Default cMatricula := ''

	if !Empty(cMatricula)

		cQry += "	SELECT COUNT(*) AS QTD FROM "+RetSqlName("SRD")+" SRD "
		cQry += "		WHERE  D_E_L_E_T_ <> '*'  AND RD_MAT = '"+cMatricula+"' "
		cQry += " 		AND ( RD_ROTEIR = 'FOL'  OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582		
		cQry += "		AND ( RD_PD = '110' OR RD_PD = '112' ) AND RD_DATARQ BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' "

		cQry := ChangeQuery(cQry)
		if Select("ADNOTURNO") > 0
			ADNOTURNO->(DbCloseArea())
		endif

		//	MemoWrite("C:\temp\RGEPR001b.sql",cQry)

		TcQuery cQry New Alias "ADNOTURNO"
		TcSetField("ADNOTURNO","QTD","N",17,2)

		dbSelectArea("ADNOTURNO")
		nQtd	:= ADNOTURNO->QTD
		ADNOTURNO->(DbCloseArea())		
	endif	

Return( iif(nQtd > 0,"ADICIONAL NOTURNO","") )