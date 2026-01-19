#INCLUDE "totvs.ch"   
#INCLUDE "fileio.ch"   
#INCLUDE "topconn.ch"     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER003 ³ Autor ³ Diego Bueno           ³ Data ³ 25/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão da Relação de Funcionários por Layout.           ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Funcion.x Situação              ³±±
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

User Function RGPER003()

	Local aArea   := GetArea()
	Local   cQry  := ""
	Local   cEol  := chr(13)+chr(10)

	Private cFilDe  := ""
	Private cFilAte := ""
	Private cMatDe  := ""
	Private cMatAte := ""
	Private cFunDe  := ""
	Private cFunAte := ""
	Private cDepDe  := ""
	Private cDepAte := ""
	Private cCCDe   := ""
	Private cCCAte  := ""
	Private dDataDe := StoD("")
	Private dDataAte:= StoD("")
	Private cSutac  := ""

	Private nLayout := 0 // 1=ADMITIDOS | 2=DEMITIDOS | 3=ATIVOS | 4=TRANSFERIDOS | 5=ALTERACAO SALARIAL
	Private nOrdem  := 0 // 1=Matricula | 2=Nome |3=Empresa/Filial  | 4=Funcao | 5=Departamento | 6=Data
	Private cPerg   := "RGPER003" 
	Private cTipoRel:= ""
	Private cLocFile:= ""

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPerg()
	if !Pergunte(cPerg,.t.)
		return
	endif

	cFilDe  := mv_par01
	cFilAte := mv_par02
	cMatDe  := mv_par03
	cMatAte := mv_par04
	cFunDe  := mv_par05
	cFunAte := mv_par06
	cDepDe  := mv_par07
	cDepAte := mv_par08
	cCCDe   := mv_par09 // CC de
	cCCAte  := mv_par10 // CC ate
	dDataDe	:= mv_par11 // Admissao de
	dDataAte:= mv_par12 // Admissao ate
	nLayout := mv_par13 // 1=ADMITIDOS | 2=DEMITIDOS | 3=ATIVOS | 4=TRANSFERIDOS | 5=ALTERACAO SALARIAL
	nOrdem  := mv_par14 
	cLocFile:= mv_par15

	if Empty((cLocFile))
		MsgInfo("Por favor, informe o diretório onde sera salvo a Planilha Eletrônica!","PARAMETROS INVALIDOS")
		return
	endif

	Do Case
		Case nLayout == 1
		cTipoRel := "Admitidos"
		Case nLayout == 2
		cTipoRel := "Demitidos"
		Case nLayout == 3
		cTipoRel := "Ativos"
		Case nLayout == 4
		cTipoRel := "Trasnferidos"
		Case nLayout == 5
		cTipoRel := "Alteração Salarial"
	End

	// ADMITIDOS OU ATIVOS
	If 	nLayout == 1 .OR. nLayout == 3

		cQry:="SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, CTT_DESC01, SRA.RA_ADMISSA, SRA.RA_DEMISSA, SRJ.RJ_DESC, SQB.QB_DESCRIC, SRA.RA_CC, SRA.RA_ITEM, ISNULL(CTD_DESC01,' ') CTD_DESC01, SRA.RA_SALARIO "+cEOL
		cQry+="FROM "+RetSqlName("SRA")+" SRA"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_FILIAL = '"+xFilial("CTT")+"' AND SRA.RA_CC = CTT.CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*' "+cEOL
		cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRJ.RJ_FUNCAO = SRA.RA_CODFUNC AND SRJ.D_E_L_E_T_  <> '*'"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SQB.QB_DEPTO  = SRA.RA_DEPTO  AND SQB.D_E_L_E_T_  <> '*'"+cEOL
		cQry+="LEFT JOIN " + RetSqlName("CTD") + " CTD ON CTD_FILIAL = '"+xFilial("CTD")+"' " 
		cQry+="		AND CTD_ITEM = RA_ITEM " 
		cQry+="		AND CTD.D_E_L_E_T_ = SRA.D_E_L_E_T_ " 	 
		cQry+="WHERE SRA.D_E_L_E_T_ <> '*'"+cEOL
		cQry+="AND SRA.RA_FILIAL   BETWEEN '"+cFilDe   +"' AND '"+cFilAte +"'"+cEOL // FILIAL
		cQry+="AND SRA.RA_MAT      BETWEEN '"+cMatDe   +"' AND '"+cMatAte +"'"+cEOL // MATRICULA 
		cQry+="AND SRA.RA_CODFUNC  BETWEEN '"+cFunDe   +"' AND '"+cFunAte +"'"+cEOL // FUNCAO
		cQry+="AND SRA.RA_DEPTO    BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL // DEPARTAMENTO
		cQry+="AND SRA.RA_CC       BETWEEN '"+cCCDe    +"' AND '"+cCCAte  +"'"+cEOL // C.CUSTO

		If nLayout == 1 // Admitidos entre
			cQry+="   AND SRA.RA_ADMISSA >= '"+dtos(dDataDe)+"'" + cEol 
			cQry+="   AND SRA.RA_ADMISSA <= '"+dtos(dDataAte)+"'" + cEol 
		elseif nLayout == 3 // Ativos

			// Ativos no periodo especificado
			cQry+="   AND SRA.RA_ADMISSA >= '"+dtos(dDataDe)+"'" + cEol 
			cQry+="   AND SRA.RA_ADMISSA <= '"+dtos(dDataAte)+"'" + cEol 
			// Inclui os demitidos fora deste periodo
			cQry+="   AND ( SRA.RA_DEMISSA = ' ' OR ( SRA.RA_DEMISSA < '"+dtos(dDataDe)+"' AND SRA.RA_DEMISSA > '"+dtos(dDataAte)+"' ) ) " + cEol 

			//cQry+="   AND SRA.RA_DEMISSA = ' ' "  //OR SRA.RA_DEMISSA > '"+dtos(dDataAte)+"' ) " + cEol
		endif 
		cQry+="   AND SRA.RA_CATFUNC NOT IN ('A') " + cEol  

		// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	
		cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'  ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
		cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
		cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
		cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '"+DTOS(dDataAte)+"' "
		cQry+= "	  ORDER BY RE_DATA DESC )  ) "
		///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

		cQry+=" GROUP BY SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, CTT_DESC01, SRA.RA_ADMISSA, SRA.RA_DEMISSA, SRJ.RJ_DESC, SQB.QB_DESCRIC, SRA.RA_CC,SRA.RA_ITEM, CTD_DESC01,SRA.RA_SALARIO "+cEOL

	Elseif nLayout == 2 // Demitidos 

		cQry:="SELECT RA_FILIAL,RA_MAT,RA_NOME,SRA.RA_CC, CTT_DESC01, RA_ADMISSA,RJ_DESC,QB_DESCRIC,RA_CC,RA_SALARIO,RA_DEMISSA, RCC1.RCC_CONTEU AS MOTIVO,  SRA.RA_ITEM, ISNULL(CTD_DESC01,' ') CTD_DESC01 "
		cQry+="FROM "+RetSqlName("SRA")+" SRA"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_FILIAL = '"+xFilial("CTT")+"' AND SRA.RA_CC = CTT.CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*' "+cEOL
		cQry+="LEFT  JOIN "+RetSqlName("SRG")+" SRG ON RA_MAT = RG_MAT AND RA_AFASFGT = RG_TPAVISO "+cEOL
		cQry+="LEFT  JOIN "+RetSqlName("RCC")+" RCC ON SUBSTRING(RCC.RCC_CONTEU,1,2) = RG_TIPORES AND RCC.RCC_CODIGO ='S043' AND RCC.D_E_L_E_T_  <> '*' "+cEOL
		cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRJ.RJ_FUNCAO  = SRA.RA_CODFUNC AND SRJ.D_E_L_E_T_  <> '*'"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SQB.QB_DEPTO   = SRA.RA_DEPTO  AND SQB.D_E_L_E_T_  <> '*'"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("SX5")+" SX5 ON SX5.X5_CHAVE   = SRA.RA_AFASFGT AND SX5.X5_TABELA = '30'"+cEOL
		cQry+="LEFT JOIN "+RetSqlName("RCC")+" RCC1 ON RCC1.RCC_CODIGO = 'S046' AND SRA.RA_AFASFGT = SUBSTRING(RCC1.RCC_CONTEU,1,2) AND RCC1.D_E_L_E_T_  <> '*' "+cEOL
		cQry+="LEFT JOIN " + RetSqlName("CTD") + " CTD ON CTD_FILIAL = '"+xFilial("CTD")+"' " 
		cQry+="		AND CTD_ITEM = RA_ITEM " 
		cQry+="		AND CTD.D_E_L_E_T_ = SRA.D_E_L_E_T_ " 	 		
		cQry+="WHERE SRA.D_E_L_E_T_ <> '*'"+cEOL
		cQry+="AND SRA.RA_FILIAL   BETWEEN '"+cFilDe   +"' AND '"+cFilAte +"'"+cEOL // FILIAL
		cQry+="AND SRA.RA_MAT      BETWEEN '"+cMatDe   +"' AND '"+cMatAte +"'"+cEOL // MATRICULA 
		cQry+="AND SRA.RA_CODFUNC  BETWEEN '"+cFunDe   +"' AND '"+cFunAte +"'"+cEOL // FUNCAO
		cQry+="AND SRA.RA_DEPTO    BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL // DEPARTAMENTO
		cQry+="AND SRA.RA_CC       BETWEEN '"+cCCDe    +"' AND '"+cCCAte  +"'"+cEOL // C.CUSTO
		cQry+="AND SRA.RA_DEMISSA  BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL // DEMISSAO

		cQry+="   AND SRA.RA_CATFUNC NOT IN ('A') " + cEol  

		// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	
		cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'  ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
		cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
		cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
		cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '"+DTOS(dDataAte)+"' "
		cQry+= "	  ORDER BY RE_DATA DESC )  ) "
		///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

		cQry+="GROUP BY RA_FILIAL,RA_MAT,RA_NOME, SRA.RA_CC, CTT_DESC01, RA_ADMISSA,RJ_DESC,QB_DESCRIC,RA_CC,RA_SALARIO,RA_DEMISSA, RCC1.RCC_CONTEU,SRA.RA_ITEM, CTD_DESC01 "

	ElseIF nLayout == 4   //transferidos   

		cQry:="SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRE.RE_DATA, SRE.RE_EMPD, SRE.RE_EMPP, SRE.RE_FILIALD, SRE.RE_FILIALP, "
		cQry+="SRJ.RJ_DESC, SQB.QB_DESCRIC, CTT.CTT_DESC01 , "
		cQry+="SRE.RE_CCD, SRE.RE_CCP, SRE.RE_DEPTOD, SRE.RE_DEPTOP, "
		cQry+="SRA.RA_NOME,SRA.RA_ADMISSA,SRJ.RJ_DESC,SQB.QB_DESCRIC,  SRA.RA_ITEM, ISNULL(CTD_DESC01,' ') CTD_DESC01  "
		cQry+="FROM "+RetSqlName("SRA")+" SRA  "
		cQry+="INNER JOIN "+RetSqlName("SRE")+" SRE ON SRA.RA_FILIAL = RE_FILIALP AND SRA.RA_MAT = RE_MATP "
		cQry+="AND SRE.R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM SRE010 WHERE  D_E_L_E_T_<>'*' AND RE_MATP = SRE.RE_MATP )  "
		cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_FILIAL = '  ' AND SRA.RA_CC = CTT.CTT_CUSTO AND CTT.D_E_L_E_T_ <> '*'  "
		cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_ <> '*'  "
		cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO AND SQB.D_E_L_E_T_ <> '*'  "
		cQry+="LEFT JOIN " + RetSqlName("CTD") + " CTD ON CTD_FILIAL = '"+xFilial("CTD")+"' " 
		cQry+="		AND CTD_ITEM = RA_ITEM " 
		cQry+="		AND CTD.D_E_L_E_T_ = SRA.D_E_L_E_T_ " 	 		
		cQry+="WHERE SRA.D_E_L_E_T_ <> '*' "+cEOL
		cQry+="AND SRA.RA_FILIAL   BETWEEN '"+cFilDe   +"' AND '"+cFilAte +"'"+cEOL // FILIAL
		cQry+="AND SRA.RA_MAT      BETWEEN '"+cMatDe   +"' AND '"+cMatAte +"'"+cEOL // MATRICULA 
		cQry+="AND SRA.RA_CODFUNC  BETWEEN '"+cFunDe   +"' AND '"+cFunAte +"'"+cEOL // FUNCAO
		cQry+="AND SRA.RA_DEPTO    BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL // DEPARTAMENTO
		cQry+="AND SRA.RA_CC       BETWEEN '"+cCCDe    +"' AND '"+cCCAte  +"'"+cEOL // C.CUSTO
		cQry+="AND SRE.RE_DATA     BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
		cQry+="GROUP BY  SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, SRE.RE_DATA, SRE.RE_EMPD, SRE.RE_EMPP, SRE.RE_FILIALD, SRE.RE_FILIALP,  "
		cQry+="SRJ.RJ_DESC, SQB.QB_DESCRIC, CTT.CTT_DESC01, SRA.RA_ITEM, CTD_DESC01, "
		cQry+="SRE.RE_CCD, SRE.RE_CCP, SRE.RE_DEPTOD, SRE.RE_DEPTOP, "
		cQry+="SRA.RA_NOME,SRA.RA_ADMISSA,SRJ.RJ_DESC,SQB.QB_DESCRIC  "


	elseif nLayout == 5 //alteração salarial

		cQry:="SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_CC, CTT_DESC01, SRA.RA_NOME, SRA.RA_ADMISSA, SRJ.RJ_DESC,SR7.R_E_C_N_O_ AS SR7REC, SQB.QB_DESCRIC, "+cEOL 
		cQry+="       SRA.RA_CC, SRA.RA_SALARIO SAL_ATU, SR3_SATU.R3_DATA DT_ALT_ATU, SR3_SATU.R3_VALOR VLR_ATU, SR3_SATU.R3_TIPO, RTRIM(X5_DESCRI) DESC_TIPO, R3_PD,  SRA.RA_ITEM, ISNULL(CTD_DESC01,' ') CTD_DESC01 "+cEOL 
		cQry+="FROM "+RETSQLNAME("SR3")+" SR3_SATU "+cEOL 

		cQry+="INNER JOIN "+RETSQLNAME("SRA")+" SRA ON SRA.D_E_L_E_T_ = ' ' AND SRA.RA_FILIAL = SR3_SATU.R3_FILIAL AND SRA.RA_MAT = SR3_SATU.R3_MAT "+cEOL
		cQry+="INNER JOIN "+RETSQLNAME("SR7")+" SR7 ON SR7.R7_FILIAL = SR3_SATU.R3_FILIAL AND SR7.R7_MAT = SR3_SATU.R3_MAT AND SR7.R7_DATA = SR3_SATU.R3_DATA AND SR7.R7_TIPO = SR3_SATU.R3_TIPO AND SR7.D_E_L_E_T_ = SR3_SATU.D_E_L_E_T_" +cEOL 
		cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_FILIAL = '"+xFilial("CTT")+"' AND SRA.RA_CC = CTT.CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*' "+cEOL
		cQry+="LEFT  JOIN "+RETSQLNAME("SRJ")+" SRJ ON SRJ.D_E_L_E_T_ = ' ' AND SRJ.RJ_FUNCAO = SR7.R7_FUNCAO   "+cEOL 
		cQry+="LEFT  JOIN "+RETSQLNAME("SQB")+" SQB ON SQB.D_E_L_E_T_ = ' ' AND SQB.QB_DEPTO  = SRA.RA_DEPTO  "+cEOL 
		cQry+="LEFT  JOIN "+RETSQLNAME("SX5")+" SX5 ON SX5.D_E_L_E_T_ = ' ' AND SX5.X5_TABELA  = '41' AND SX5.X5_CHAVE = SR3_SATU.R3_TIPO "+cEOL
		cQry+="LEFT JOIN " + RetSqlName("CTD") + " CTD ON CTD_FILIAL = '"+xFilial("CTD")+"' " 
		cQry+="		AND CTD_ITEM = RA_ITEM " 
		cQry+="		AND CTD.D_E_L_E_T_ = SRA.D_E_L_E_T_ " 	 		 
		cQry+="WHERE SR3_SATU.D_E_L_E_T_ = ' ' "+cEOL 
		cQry+="AND SRA.RA_MAT      BETWEEN '"+cMatDe   +"' AND '"+cMatAte +"' "+cEOL // MATRICULA 
		cQry+="AND SRA.RA_CODFUNC  BETWEEN '"+cFunDe   +"' AND '"+cFunAte +"' "+cEOL // FUNCAO
		cQry+="AND SRA.RA_DEPTO    BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"' "+cEOL // DEPARTAMENTO
		cQry+="AND SRA.RA_CC       BETWEEN '"+cCCDe    +"' AND '"+cCCAte  +"' "+cEOL // C.CUSTO
		cQry+="AND SRA.RA_FILIAL   BETWEEN '"+cFilDe   +"' AND '"+cFilAte +"' "+cEOL // FILIAL
		cQry+="AND SR3_SATU.R3_PD NOT IN ('157') "+cEOL
		cQry+="AND SR3_SATU.R3_DATA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL

		cQry+= "   AND SRA.RA_CATFUNC NOT IN ('A') " + cEol  

		// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	
		cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'  ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
		cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
		cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
		cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '"+DTOS(dDataAte)+"' "
		cQry+= "	  ORDER BY RE_DATA DESC )  ) "
		///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

		cQry+="GROUP BY SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, CTT_DESC01, SRA.RA_ADMISSA, SRJ.RJ_DESC,SR7.R_E_C_N_O_, SQB.QB_DESCRIC, "+cEOL 
		cQry+="         SRA.RA_CC, SRA.RA_SALARIO, SR3_SATU.R3_DATA , SR3_SATU.R3_VALOR, SR3_SATU.R3_TIPO, RTRIM(X5_DESCRI), R3_PD, SRA.RA_ITEM, CTD_DESC01 "+cEOL 

	endif

	If nOrdem == 1 // matricula
		cQry+="ORDER BY SRA.RA_MAT " + IIF(nLayout == 5,",R3_DATA","")
	ElseIf nOrdem == 2 // Nome
		cQry+="ORDER BY SRA.RA_NOME " + IIF(nLayout == 5,",R3_DATA","")
	ElseIf nOrdem == 3 // Funcao
		cQry+="ORDER BY SRJ.RJ_DESC " + IIF(nLayout == 5,",R3_DATA","")
	ElseIf nOrdem == 4 // Departamento
		cQry+="ORDER BY SQB.QB_DESCRIC " + IIF(nLayout == 5,",R3_DATA","") 
	ElseIf nOrdem == 5 // Ordem de data
		cQry+="ORDER BY CTT_DESC01 " + IIF(nLayout == 5,",R3_DATA","")
	Endif

	MemoWrite("C:\temp\RGEPR003.txt",cQry)

	cQry := ChangeQuery(cQry)
	

	TcQuery cQry New Alias "TRB" 
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_DEMISSA","D",8,0)
	If nLayout == 5
		TcSetField("TRB","DT_ALT_ATU","D",8,0)
	Endif

	If nLayout == 4
		TcSetField("TRB","RE_DATA","D",8,0)
	Endif	

	dbSelectArea("TRB") 
	TRB->(dbGoTop())

	Processa( {|| SPCPR03Excel()() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)

	TRB->(DbCloseArea())
	RestArea(aArea)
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
	cPerg 	:=	PADR(cPerg,10)

	putSx1( cPerg,"01","Filial De  ?"	,"."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"02","Filial Ate ?"	,"."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"03","Matricula De?"	,"."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"04","Matricula Ate?"	,"."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"05","Funcao De ?"	,"."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"06","Funcao Ate?"	,"."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"07","Depto De ?"		,"."     ,"."       ,"mv_CH7","C",09,0,0,"G","","SQB","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"08","Depto Ate ?"	,"."     ,"."       ,"mv_CH8","C",09,0,0,"G","","SQB","","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"09","C.Custo De ?"	,"."     ,"."       ,"mv_CH9","C",09,0,0,"G","","CTT","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"10","C.Custo Ate ?"	,"."     ,"."       ,"mv_CHA","C",09,0,0,"G","","CTT","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"11","Data De ?"		,"."     ,"."       ,"mv_CHB","D",08,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"12","Data Ate?"		,"."     ,"."       ,"mv_CHC","D",08,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")
	putSx1( cPerg,"13","Layout Impressao?","."   ,"."       ,"mv_CHD","N",01,0,0,"C","","","","","MV_PAR13","Admitidos","Admitidos","Admitidos","Demitidos","Demitidos","Demitidos","Ativos","Ativos","Ativos","Transferidos","Transferidos","Transferidos","Alt. Salarial","Alt. Salarial","Alt. Salarial")
	putSx1( cPerg,"14","Ordem ?          ","."   ,"."       ,"mv_CHE","N",01,0,0,"C","","","","","MV_PAR14","Matricula","Matricula","Matricula","Nome","Nome","Nome","Funcao","Funcao","Funcao","Departamento","Departamento","Departamento","C.Custo","C.Custo","C.Custo")
	putSx1( cPerg,"15","Salvar Em ?      ","."   ,"."       ,"mv_CHF","C",50,0,0,"G","","GW_DIR","","","MV_PAR15","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)
Return  

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR03Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SPCPR03Excel()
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
	Local cWorkSheet := "Funcionários "+cTipoRel
	Local cTable     := "Relação de Funcionarios ["+cTipoRel+"] " + iif(nLayout <> 3,"- Período: "+dtoc(dDataDe)+" a "+dtoc(dDataAte),"")+" - Emitido em "+DtoC(Date())+" as "+Time()
	Local lTotalize  := .F.
	Local lPicture   := .F.
	Local cTipoTransf := ''
	
	Local   cEol  := chr(13)+chr(10)
	
	dbSelectArea("TRB") 
	TRB->(dbGoTop())       
	ProcRegua(TRB->(Reccount()) )

	if nLayout == 1     //admitidos
		_aHeadXls := {"Filial", "Matrícula", "Nome", "Data Admissão", "Função", "Departamento", "Cod.Centro de Custo", "Centro de Custo","Cod.Item Contabil","Item Contabil", "Salário"} 
		While !TRB->(Eof())

			IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)

			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_ADMISSA,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_ITEM,TRB->CTD_DESC01,TRB->RA_SALARIO})
			TRB->(DbSkip())        
		End  
	elseif nLayout == 2 //demitidos
		_aHeadXls := {"Filial", "Matrícula", "Nome","Data Admissão", "Função", "Departamento", "Cod.Centro de Custo","Centro de Custo", "Cod.Item Contabil","Item Contabil", "Salário","Data Demissão", "Motivo"}
		While !TRB->(Eof())

			IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)

			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_ADMISSA,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->RA_CC, TRB->CTT_DESC01,TRB->RA_ITEM,TRB->CTD_DESC01,TRB->RA_SALARIO,TRB->RA_DEMISSA,TRB->MOTIVO})
			TRB->(DbSkip())        
		End  
	elseif nLayout == 3 //Ativos
		_aHeadXls := {"Filial", "Matrícula", "Nome", "Data Admissão", "Função", "Departamento", "Cod.Centro de Custo", "Centro de Custo", "Cod.Item Contabil" , "Item Contabil", "Salário"}
		While !TRB->(Eof())

			IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)		

			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_ADMISSA,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_ITEM,TRB->CTD_DESC01,TRB->RA_SALARIO})
			TRB->(DbSkip())        
		End  

	elseif nLayout == 4 // Transferidos 

		_aHeadXls := {"Filial","Matrícula", "Nome", "Data Admissão", "Função", "Departamento", "Cod.Centro de Custo", "Centro de Custo", ;
		"Cod.Item Contabil","Item Contabil","Data Transf.", "Empresa/Filial Origem", "Empresa/Filial Destino", "Centro de Custo de Origem", "Centro de Custo de Destino", ;
		"Departamento de Origem", "Departamento de Destino" , "Tipo de Transferência" }

		While !TRB->(Eof())

			IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)		

			Do Case 

				Case TRB->RE_EMPD + TRB->RE_FILIALD <> TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD <> TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD <> TRB->RE_DEPTOP

				cTipoTransf := 'Empresa/Filial, Centro de Custo e Departamento'


				Case TRB->RE_EMPD + TRB->RE_FILIALD <> TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD <> TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD = TRB->RE_DEPTOP

				cTipoTransf := 'Empresa/Filial e Centro de Custo'


				Case TRB->RE_EMPD + TRB->RE_FILIALD <> TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD = TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD = TRB->RE_DEPTOP

				cTipoTransf := 'Empresa/Filial'


				Case TRB->RE_EMPD + TRB->RE_FILIALD = TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD <> TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD <> TRB->RE_DEPTOP

				cTipoTransf := 'Centro de Custo e Departamento'


				Case TRB->RE_EMPD + TRB->RE_FILIALD = TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD <> TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD = TRB->RE_DEPTOP

				cTipoTransf := 'Centro de Custo'


				Case TRB->RE_EMPD + TRB->RE_FILIALD = TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD = TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD <> TRB->RE_DEPTOP

				cTipoTransf := 'Departamento'


				Case TRB->RE_EMPD + TRB->RE_FILIALD <> TRB->RE_EMPP + TRB->RE_FILIALP ;
				.And. TRB->RE_CCD = TRB->RE_CCP ;
				.And. TRB->RE_DEPTOD <> TRB->RE_DEPTOP

				cTipoTransf := 'Empresa/Filial e Departamento'


				OtherWise
				cTipoTransf := 'Não identificado'

			End Case

			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT, TRB->RA_NOME, TRB->RA_ADMISSA,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_ITEM,TRB->CTD_DESC01,TRB->RE_DATA, ;
			TRB->RE_EMPD + TRB->RE_FILIALD +" "+ FWFilialName(TRB->RE_EMPD, TRB->RE_FILIALD), ;
			TRB->RE_EMPP + TRB->RE_FILIALP +" "+ FWFilialName(TRB->RE_EMPD, TRB->RE_FILIALP), ; 
			TRB->RE_CCD +" "+ AllTrim( Posicione("CTT",1,xFilial("CTT") + TRB->RE_CCD,"CTT_DESC01" ) ) , ;
			TRB->RE_CCP +" "+  AllTrim( Posicione("CTT",1,xFilial("CTT") + TRB->RE_CCP,"CTT_DESC01" ) ) , ;
			TRB->RE_DEPTOD +" "+ AllTrim( Posicione("SQB",1,xFilial("SQB") + TRB->RE_DEPTOD, "QB_DESCRIC" ) ) , ;
			TRB->RE_DEPTOP +" "+  AllTrim( Posicione("SQB",1,xFilial("SQB") + TRB->RE_DEPTOP, "QB_DESCRIC" ) ) , ;
			cTipoTransf})

			TRB->(DbSkip())        
		End   
	elseif nLayout == 5 // alteracao salarial 
		_aHeadXls := {"Filial", "Matrícula", "Nome", "Data Admissão", "Data Reajuste","Função Anterior", "Função Atual", "Departamento", "Cod.Centro de Custo","Centro de Custo","Cod.Item Contabil","Item Contabil", "Salário Anterior","Salário Atual","Motivo Alteração"}
		While !TRB->(Eof()) 

			IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)

			cQry := "SELECT R3_VALOR SAL_ANT"
			cQry += "FROM "+RETSQLNAME("SR3")+" SR3_SANT"
			cQry += "WHERE SR3_SANT.D_E_L_E_T_ = ' '"
			cQry += "AND R3_FILIAL = '"+TRB->RA_FILIAL+"' "
			cQry += "AND R3_MAT    = '"+TRB->RA_MAT+"' "        
			cQry += "AND R3_PD NOT IN ('157')"
			cQry += "AND R3_DATA < '"+dtos(TRB->DT_ALT_ATU)+"'"
			cQry += "AND R3_PD     = '"+TRB->R3_PD   +"' "
			cQry += "ORDER BY R3_DATA DESC, R3_VALOR"
			cQry := ChangeQuery(cQry)
			TcQuery cQry New Alias "SAL_ANT" 


			cQry := "SELECT TOP 1 RJ_DESC " + cEol
			cQry += "FROM "+RETSQLNAME("SR7")+" SR7" + cEol
			cQry += "INNER JOIN "+RETSQLNAME("SRJ")+" SRJ ON SRJ.D_E_L_E_T_ = ' ' AND SRJ.RJ_FUNCAO = SR7.R7_FUNCAO AND SRJ.D_E_L_E_T_ = SR7.D_E_L_E_T_" + cEol
			cQry += "WHERE SR7.D_E_L_E_T_ <> '*'" + cEol
			cQry += "AND SR7.R7_FILIAL = '"+TRB->RA_FILIAL+"'" + cEol
			cQry += "AND SR7.R7_MAT = '"+TRB->RA_MAT+"'" + cEol
			cQry += "AND SR7.R_E_C_N_O_ < '"+cValtoChar(TRB->SR7REC)+"'" + cEol
			//cQry += "AND RJ_DESC <> '"+TRB->RJ_DESC+"'" + cEol
			cQry += "ORDER BY SR7.R_E_C_N_O_ DESC" + cEol
			cQry := ChangeQuery(cQry)
			TcQuery cQry New Alias "FUN_ANT" 
			//MemoWrite("C:\temp\RGEPR003FUN_ANT.TXT",cQry)

			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_ADMISSA, TRB->DT_ALT_ATU,/*IIF(TRB->R3_TIPO <> '003',FUN_ANT->RJ_DESC,"")*/FUN_ANT->RJ_DESC,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_ITEM,TRB->CTD_DESC01,IF(SAL_ANT->SAL_ANT<TRB->VLR_ATU,SAL_ANT->SAL_ANT,0), IF(TRB->VLR_ATU>0,TRB->VLR_ATU,SAL_ANT->SAL_ANT),TRB->DESC_TIPO})
			SAL_ANT->(DbCloseArea())
			FUN_ANT->(DbCloseArea())
			TRB->(DbSkip())        
		End  

	endif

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
				IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999") + " de " + TRANSFORM(nRows,"@E 999999") +"]")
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