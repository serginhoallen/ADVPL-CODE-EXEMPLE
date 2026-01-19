#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER010 ³ Autor ³ Tarcísio Silva        ³ Data ³ 10/08/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ tarcisio@gwaya.com             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão em excel do relatório de folha de pagamento.     ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Folha de Pagto.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Ng Asfaltos.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

#DEFINE FECHADA 1
#DEFINE ABERTA  2

User Function RGPER010()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local   aArea 		:= GetArea()
	Local   cFilialDe 	:= " "
	Local 	cFilialAte  := " "
	Local	cMatriDe  	:= " "
	Local	cMatriAte   := " "
	Local 	cFuncaoDe  	:= " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde	    := " "
	Local	cCCate 		:= " "
	Local 	dDataDe  	:= StoD("")
	Local 	dDataAte 	:= StoD("")
	Local 	cSitFol 	:= " ("
	Local 	cCateg  	:= " ("
	Local   nFolha		:= 1
	Local   cEol        := chr(13)+chr(10)
	
	Local I := 1
	
	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cQry        := ""
	Private cLocFile    := ""
	Private cPerg       := "RGPER010"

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
	nFolha			:= mv_par18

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

	cLocFile 	    := mv_par17

	if Empty((cLocFile))
		MsgInfo("Por favor, informe o diretório onde sera salvo a Planilha Eletrônica!","PARAMETROS INVALIDOS")
		return
	endif

	

	if nFolha == FECHADA
	
		cQry:=" SELECT RD_FILIAL, RD_DATARQ ,RD_CC,SUBSTRING(CTT_DESC01,1,50) DESC_CC,RA_MAT,
		cQry+=" SUBSTRING(RA_NOME,1,50) RA_NOME,RA_CODFUNC,
		cQry+=" SUBSTRING(RJ_DESC,1,50) RJ_DESC,  RA_CATFUNC, RA_SALARIO, CASE WHEN RV_TIPOCOD = '1' THEN 'Provento' WHEN RV_TIPOCOD = '2' THEN 'Desconto' ELSE 'Base' END AS RV_TIPOCOD,
		cQry+=" RD_PD, SUBSTRING(RV_DESC,1,50) RV_DESC,RD_HORAS,COALESCE(RD_VALOR,RD_VALOR,0) RD_VALOR
		cQry+=" FROM "+ RetSqlName("SRD") +" SRD "
		cQry+="         INNER JOIN "+ RetSqlName("SRA") +" SRA
		cQry+=" 			ON RD_FILIAL = RA_FILIAL AND RD_MAT = RA_MAT AND SRA.D_E_L_E_T_ = SRD.D_E_L_E_T_ 
		cQry+="         LEFT JOIN  "+ RetSqlName("CTT") +" CTT
		cQry+=" 			ON CTT_FILIAL = '" + xFilial("CTT") + "' AND RD_CC = CTT_CUSTO AND CTT.D_E_L_E_T_ = SRD.D_E_L_E_T_
		cQry+="         LEFT JOIN  "+ RetSqlName("SRV") +" SRV
		cQry+=" 			ON RV_FILIAL = '" + xFilial("SRV") + "' AND RD_PD = RV_COD AND SRV.D_E_L_E_T_ = SRD.D_E_L_E_T_
		cQry+="         LEFT JOIN  "+ RetSqlName("SRJ") +" SRJ
		cQry+=" 			ON RJ_FILIAL = '" + xFilial("SRJ") + "' AND RA_CODFUNC = RJ_FUNCAO AND SRJ.D_E_L_E_T_ = SRD.D_E_L_E_T_
		cQry+=" WHERE SRD.D_E_L_E_T_ <> '*' 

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

		cQry+=" AND RD_DATARQ BETWEEN '" + dRefDe + "' AND '" + dRefAte + "'
		cQry+=" AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
		cQry+=" AND SRA.RA_MAT BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"+cEOL
		cQry+=" AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
		cQry+=" AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
		cQry+=" AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
		cQry+=" AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
		cQry+=" AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
		cQry+=" AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	

		cQry+=" GROUP BY RD_FILIAL, RD_DATARQ ,RD_CC,CTT_DESC01,RA_MAT,RA_NOME,RA_CODFUNC, RJ_DESC, RA_CATFUNC, RA_SALARIO, RV_TIPOCOD, " 
		cQry+=" RD_PD, RV_DESC,RD_HORAS, RD_VALOR "  

		cQry+=" ORDER BY RD_FILIAL, RD_DATARQ, RA_MAT, RV_TIPOCOD DESC " 

	elseif nFolha == ABERTA

		cQry:=" SELECT RC_FILIAL AS RD_FILIAL, '"+ AllTrim(GetMV("MV_FOLMES",,'')) +"' AS RD_DATARQ, RC_CC AS RD_CC,SUBSTRING(CTT_DESC01,1,50) DESC_CC,RA_MAT,
		cQry+=" SUBSTRING(RA_NOME,1,50) RA_NOME,RA_CODFUNC,
		cQry+=" SUBSTRING(RJ_DESC,1,50) RJ_DESC,  RA_CATFUNC, RA_SALARIO, CASE WHEN RV_TIPOCOD = '1' THEN 'Provento' WHEN RV_TIPOCOD = '2' THEN 'Desconto' ELSE 'Base' END AS RV_TIPOCOD,
		cQry+=" RC_PD AS RD_PD, SUBSTRING(RV_DESC,1,50) RV_DESC, RC_HORAS AS RD_HORAS,COALESCE(RC_VALOR,RC_VALOR,0) AS RD_VALOR
		cQry+=" FROM "+ RetSqlName("SRC") +" SRC "
		cQry+="         INNER JOIN "+ RetSqlName("SRA") +" SRA
		cQry+=" 			ON RC_FILIAL = RA_FILIAL AND RC_MAT = RA_MAT AND SRA.D_E_L_E_T_ = SRC.D_E_L_E_T_ 
		cQry+="         LEFT JOIN  "+ RetSqlName("CTT") +" CTT
		cQry+=" 			ON CTT_FILIAL = '" + xFilial("CTT") + "' AND RC_CC = CTT_CUSTO AND CTT.D_E_L_E_T_ = SRC.D_E_L_E_T_
		cQry+="         LEFT JOIN  "+ RetSqlName("SRV") +" SRV
		cQry+=" 			ON RV_FILIAL = '" + xFilial("SRV") + "' AND RC_PD = RV_COD AND SRV.D_E_L_E_T_ = SRC.D_E_L_E_T_
		cQry+="         LEFT JOIN  "+ RetSqlName("SRJ") +" SRJ
		cQry+=" 			ON RJ_FILIAL = '" + xFilial("SRJ") + "' AND RA_CODFUNC = RJ_FUNCAO AND SRJ.D_E_L_E_T_ = SRC.D_E_L_E_T_
		cQry+=" WHERE SRC.D_E_L_E_T_ <> '*' 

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

		cQry+=" AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
		cQry+=" AND SRA.RA_MAT BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"+cEOL
		cQry+=" AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
		cQry+=" AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
		cQry+=" AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
		cQry+=" AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
		cQry+=" AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
		cQry+=" AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	

		cQry+=" GROUP BY RC_FILIAL, SUBSTRING(RC_DATA,1,6) ,RC_CC,CTT_DESC01,RA_MAT,RA_NOME,RA_CODFUNC, RJ_DESC, RA_CATFUNC, RA_SALARIO, RV_TIPOCOD, " 
		cQry+=" RC_PD, RV_DESC,RC_HORAS, RC_VALOR "  

		cQry+=" ORDER BY RC_FILIAL, RA_MAT, RV_TIPOCOD DESC " 

	endif

	cQry := ChangeQuery(cQry)

	MemoWrite("C:\temp\RGPER010.sql",cQry)

	Processa( {|| RGPER02A() }, "Aguarde...", "Selecionando os dados...",.F.)

	RestArea(aArea)
Return


Static Function RGPER02A

	ProcRegua(RecCount())

	IncProc("Selecionando os dados..." )

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","RA_SALARIO","N",TamSx3("RA_SALARIO")[1],TamSx3("RA_SALARIO")[2])
	TcSetField("TRB","RD_HORAS","N",TamSx3("RD_HORAS")[1],TamSx3("RD_HORAS")[2])
	TcSetField("TRB","RD_VALOR","N",TamSx3("RD_VALOR")[1],TamSx3("RD_VALOR")[2])	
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
	putSx1(     cPerg,"17","Salvar Em           ?","."     ,"."       ,"mv_CHH","C",50,0,0,"G","","GW_DIR","","","MV_PAR17","","","","","","","","","","","","","","","","")
	putSx1( 	cPerg,"18","Folha Aberta/Fechada?","."     ,"."       ,"mv_CHI","N",01,0,0,"C","","","","","MV_PAR18","Fechada","Fechada","Fechada","Aberta","Aberta","Aberta","","","","","","","","","")
	dbSelectArea(_sAlias)

Return()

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

	Local cWorkSheet := "Resumo da Folha de Pagamento de " + dRefDe + " a " + dRefAte + ". Gerado em "+DtoC(Date())+" as "+Time()
	Local cTable     := cWorkSheet
	Local lTotalize  := .F.
	Local lPicture   := .F.

	dbSelectArea("TRB")
	TRB->(dbGoTop())


	_aHeadXls := {"Filial","Período da Folha","Centro de Custo","Desc Centro de Custo",;
	"Matrícula","Nome do Colaborador","Codigo da Função","Descrição da Função","Categoria","Salário",;
	"Tipo de Verba","Código da Verba","Descrição da Verba","Referência","Valor"}

	ProcRegua(RecCount())

	TRB->(DbGotop())

	nLinha := 1

	While ! TRB->(Eof()) 

		nLinha++

		IncProc("Gerando a matrícula: " + TRB->RD_FILIAL + "-" + TRB->RA_MAT)

		aAdd(_aColsXls,{TRB->RD_FILIAL,TRB->RD_DATARQ,TRB->RD_CC,TRB->DESC_CC,;
		TRB->RA_MAT,TRB->RA_NOME,TRB->RA_CODFUNC,TRB->RJ_DESC,TRB->RA_CATFUNC,TRB->RA_SALARIO,;
		TRB->RV_TIPOCOD,TRB->RD_PD,TRB->RV_DESC,TRB->RD_HORAS,TRB->RD_VALOR}) 		

		TRB->(DbSkip())

	EndDo

	If Len(_aColsXls) > 0
		//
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