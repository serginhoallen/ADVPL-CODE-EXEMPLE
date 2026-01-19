#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER006 ³ Autor ³ Diego Bueno           ³ Data ³ 16/02/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão do Absenteismo                                   ³±±
±±³          ³ Planilha gerado mensalmente.         			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Absenteismo                     ³±±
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

#DEFINE DIAS 1
#DEFINE HORA 2

User Function RGPER006()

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
	Local 	cCateg   := " ("
	
	Local 	I := 1
	
	Local   cQry          := ""

	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cPerg       := "RGPER006"
	Private   cEol      := chr(13)+chr(10)

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPerg()
	if ! Pergunte(cPerg,.t.)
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
//	Private dRefDe  := substr(mv_par13,3,4)+substr(mv_par13,1,2) // Inverte Mes Ano para AnoMes   022016
	Private dRefAte := substr(mv_par13,3,4)+substr(mv_par13,1,2)	

	For I := 1 To Len(AllTrim(mv_par14))
		cSitFol += "'"+SubSTr(mv_par14,I,1)+"'"
		If I <> Len(AllTrim(mv_par14))
			cSitFol += ","
		EndIf
	Next
	cSitFol += ")"
	
	For I := 1 To Len(AllTrim(mv_par15))
		cCateg += "'"+SubSTr(mv_par15,I,1)+"'"
		If I <> Len(AllTrim(mv_par15))
			cCateg += ","
		EndIf
	Next     
	cCateg += ")"
	
	Private nTpImp  := mv_par16 
	Private cLocFile:= mv_par17

	if Empty(cLocFile)
		MsgInfo("Informe o local onde deve salvar a Planilha!","SALVAR EM?")
		return
	endif

	if Len(cSitFol) < 4
		MsgInfo("Escolha pela menos uma Situação Folha!","SITUACAO FOLHA?")
		return
	endif
	
	if Len(cCateg) < 4
		MsgInfo("Escolha pela menos uma Categoria!","CATEGORIA?")
		return
	endif
		
	cQry:="SELECT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, RA_TNOTRAB, R6_DESC, RA_HRSMES, "
	cQry+=" SRA.RA_ADMISSA, COALESCE(  " 

	cQry+="  	( SELECT TOP 1 SR3.R3_VALOR "  // HA INCOERENCIA NA BASE COM 2 AJUSTES EM MESMO DIA E SEQ.
	cQry+=" 	FROM  "+RetSqlName("SR7")+"  SR7 " 
	cQry+=" 	LEFT JOIN  "+RetSqlName("SR3")+"  SR3 ON SR3.R3_FILIAL = SR7.R7_FILIAL " 
	cQry+=" 	AND SR7.R7_MAT = SR3.R3_MAT AND SR7.R7_DATA = SR3.R3_DATA AND SR7.R7_TIPO = SR3.R3_TIPO AND SR3.D_E_L_E_T_ <> '*' "  
	cQry+=" 	WHERE SR7.R7_FILIAL = SRA.RA_FILIAL AND SR7.R7_MAT = SRA.RA_MAT "  
	cQry+=" 			AND SUBSTRING(R7_DATA , 1 , 4)+ SUBSTRING(R7_DATA , 5 , 2) = SRD.RD_DATARQ " 
	cQry+=" 			AND SR7.D_E_L_E_T_ <> '*' AND R3_SEQ = '1' AND R3_PD = '000'  "  
	cQry+=" 	) " 
	
	cQry+="	,RA_SALARIO) AS RA_SALARIO, "
	cQry+="CASE WHEN SUBSTRING(RA_DEMISSA,1,4)+SUBSTRING(RA_DEMISSA,5,2) = '"+dRefAte+"' THEN SRA.RA_DEMISSA ELSE ' ' END AS RA_DEMISSA, "
	cQry+="SRA.RA_TPCONTR,"
	cQry+="RA_CATFUNC,"
	cQry+="RA_CODFUNC,SRJ.RJ_DESC, "
	cQry+="	RA_DEPTO, SQB.QB_DESCRIC, SRA.RA_CC, SRA.RA_SALARIO, SRA.RA_DTFIMCT, CTT_DESC01, "
	cQry+="	SRD.RD_DATARQ, SUM(SRD.RD_VALOR) AS RD_VALOR, SUM(RD_HORAS) AS RD_HORAS  "
	cQry+=" FROM "+RetSqlName("SRA")+" SRA "+cEOL
	cQry+=" INNER JOIN "+RetSqlName("SRD")+" SRD ON SRA.RA_FILIAL = SRD.RD_FILIAL AND SRA.RA_MAT = SRD.RD_MAT "+cEOL
	cQry+="	AND SRD.RD_DATARQ = '"+dRefAte+"' AND SRD.RD_VALOR > 0 AND SRD.D_E_L_E_T_  <> '*' "+cEOL
	cQry+="	AND SRD.RD_MAT NOT IN (SELECT RG_MAT FROM "+RetSqlName("SRG")+" SRG WHERE RG_FILIAL = RD_FILIAL AND RG_MAT = RD_MAT AND RG_RESCDIS <> '0' AND SRG.D_E_L_E_T_ <> '*' ) "+cEOL  // Desconsiderar rescisao complementar
	cQry+="INNER JOIN "+RetSqlName("SRV")+" SRV ON SRV.RV_FILIAL = '"+xFilial("SRV")+"' AND SRV.RV_COD = SRD.RD_PD AND SRV.RV_TIPOCOD = '1' AND SRV.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO AND SQB.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON SRA.RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*'"+cEOL
//	cQry+="LEFT JOIN "+RetSqlName("SR7")+" SR7 ON SR7.R7_FILIAL = RA_FILIAL  "+cEOL
//	cQry+="		AND SR7.R7_MAT = RA_MAT AND SUBSTRING(R7_DATA,1,4)+SUBSTRING(R7_DATA,5,2) = SRD.RD_DATARQ AND SR7.D_E_L_E_T_  <> '*' "+cEOL
//	cQry+="LEFT JOIN "+RetSqlName("SR3")+" SR3 ON SR3.R3_FILIAL = SR7.R7_FILIAL  "+cEOL
//	cQry+="		AND SR7.R7_MAT = SR3.R3_MAT AND SR7.R7_DATA = SR3.R3_DATA AND SR7.R7_TIPO = SR3.R3_TIPO AND SR3.D_E_L_E_T_  <> '*' "+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SR6")+" SR6 ON R6_FILIAL = '"+xFilial("SR6")+"' AND R6_TURNO = RA_TNOTRAB "+cEOL 
	cQry+=" 	AND SR6.D_E_L_E_T_ = SRA.D_E_L_E_T_  "+cEOL 
	cQry+="WHERE SRA.D_E_L_E_T_ <> '*' AND RA_TNOTRAB <> '99'	"+cEOL
	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '" + DtoS(LastDay(StoD(dRefAte+'01')))+"' ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '" + DtoS(LastDay(StoD(dRefAte+'01')))+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	
	cQry+="AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriAte+"'"+cEOL
	cQry+="AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
	cQry+="AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	cQry+="AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	
	
	cQry+=" AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582 
	
	cQry+="GROUP BY SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_SEXO, RA_TNOTRAB, R6_DESC, RA_HRSMES, "+cEOL
	cQry+=" SRA.RA_NASC,SRA.RA_ADMISSA,SRA.RA_DEMISSA,SRA.RA_RACACOR, "
	cQry+=" SRA.RA_DEFIFIS,RA_DEFIFIS,SRA.RA_TPCONTR, "
	cQry+=" SRA.RA_SITFOLH,RA_CATFUNC,RA_CODFUNC,SRJ.RJ_DESC,SRJ.RJ_XNIVEL, "
	cQry+=" RA_DEPTO, SQB.QB_DESCRIC,SRA.RA_CC, SRA.RA_SALARIO, "
	cQry+=" SRA.RA_DTFIMCT,CTT_DESC01,SRD.RD_DATARQ "
	cQry+=" ORDER BY SRA.RA_FILIAL, SRA.RA_MAT "

	cQry := ChangeQuery(cQry)
	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

//	MemoWrite("C:\temp\RGEPR006a.sql",cQry)

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","SRA.RA_HRSMES","N",TamSx3("RA_HRSMES")[1],TamSx3("RA_HRSMES")[2])
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_DEMISSA","D",8,0)
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR06Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)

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

	putSx1(     cPerg,"01","Filial De?"			,"."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0"/**campo para consulta padrão*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Filial Ate?"		,"."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"03","Matricula De?"		,"."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Matricula Ate?"		,"."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"05","Funcao De?"			,"."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"06","Funcao Ate?"		,"."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"07","C. Custo De?"		,"."     ,"."       ,"mv_CH7","C",09,0,0,"G","","CTT","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"08","C. Custo Ate?"		,"."     ,"."       ,"mv_CH8","C",09,0,0,"G","","CTT","","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"09","Data Admissao De?"	,"."     ,"."       ,"mv_CH9","D",08,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"10","Data Admissao Ate?"	,"."     ,"."       ,"mv_CHA","D",08,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"11","Data Demissao De?"	,"."     ,"."       ,"mv_CHB","D",08,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"12","Data Demissao Ate?"	,"."     ,"."       ,"mv_CHC","D",08,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"13","Referencia? (MMAAAA)","."     ,"."       ,"mv_CHD","C",06,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","")
//	putSx1(     cPerg,"14","Referencia Ate? (MMAAAA)","."   ,"."       ,"mv_CHE","C",06,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"14","Situação Folha?"	,"."     ,"."       ,"mv_CHE","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"15","Categoria           ?","."   ,"."       ,"mv_CHF","C",20,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR15","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"16","Imprimir Dias/Horas ?","."   ,"."       ,"mv_CHG","N",01,0,0,"C","","","","","MV_PAR16","Dias","Dias","Dias","Horas","Horas","Horas","","","","","","","","","")
	putSx1(     cPerg,"17","Salvar Em           ?","."   ,"."       ,"mv_CHH","C",50,0,0,"G","","GW_DIR","","","MV_PAR17","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR06Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cepago                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SPCPR06Excel()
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

	Local cWorkSheet := "Absenteismo: "+dRefAte
	Local cTable     := "Absenteismo Referencia'"+dRefAte+"'  - "+DtoC(Date())+" as "+Time()
	Local lTotalize  := .F.
	Local lPicture   := .F.      
	Local aRet       := {}
	Local aHE        := {}
	Local nHorasPrevistas := 0
	Local nDiasEscala     := 0 
	Local nHorasEscala	  := 0
	Local nMedioHrsDias   := 0
	Local nQtdAtestados   := 0
	Local nValorAtestados := 0   
	Local nValorFaltasDesc:= 0   
	Local nDescFaltas	  := 0    
	Local nValorDevolv	  := 0
	Local nDevFaltas   	  := 0 
	Local nTotalAbsenteis := 0   
	Local nQtdPgEmpresa   := 0
	Local nValorPorHora	  := 0
	Local nVlrPgAbonadas  := 0
	Local nQtdAbonadas    := 0
	Local nVlrPgEmpresa   := 0
	Local cMotivosAfasta  := '' 
	Local nEncargos	 	  := GetMV("MV_XINDGPE",,36.8)/100 
	
	Local nI := 1
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	nRecSM0 := SM0->( Recno() )
	DBSelectArea("SM0")
	IF DBSeek(cEmpAnt + TRB->RA_FILIAL)
		cEmpregador:= SUBSTR(SM0->M0_NOMECOM,1,45) //"CONCEBRA-CONCESSIONARIA DAS RODOVIAS CENTRAIS"
		nCNPJ := SUBS(SM0->M0_CGC,1,14)
		cLogra:=SUBSTR(SM0->M0_ENDENT,1,49)
	ENDIF

	If nTpImp == DIAS
	
		_aHeadXls := {"Nome empresa",;
		"Filial",;
		"Matricula",;
		"Nome",;
		"Código da Função",;
		"Descrição da Função",;		
		"Código do Centro de Custo",;
		"Descrição do Centro de Custo",;
		"Código do Departamento",;
		"Descrição do Departamento",;
		"Código do Turno de Trabalho",;
		"Descrição do Turno de Trabalho",;
		"Referencia",;
		"Salário",;
		"Valor de Encargos sobre Salário",;
		"Valor Por Dia Trabalhado (sem encargos)",;
		"Quantidade em Dias Planejadas para o período",;
		"Quantidade em Dias de Escala para o período",;		
		"Quantidade em Dias de Férias conforme escala",;
		"Quantidade em Dias Abonadas no Ponto",;
		"Quantidade de Dias por Falta Justificadas ( Afast. O,P e Q )",;
		"Motivo do Afastamento",;
		"Custo para empresa de Dias Justificadas/Abonadas (sem encargos)",;
		"Quantidade em Dias Descontados por Falta Não Justificada",;
		"Valor Descontado por Falta não Justificada",;
		"Quantidade em Dias Devolvidos por Falta Descontadas Indevidamente",;
		"Valor Devolvido por Falta Descontadas Indevidamente",;
		"Quantidade em Dias do Absenteísmo",;
		"Quantidades em Dias Trabalhadas conforme escala",;
		"Quantidade de H.E. Pagas",;
		"Valor de H.E. Pagas",;
		"Quantidade de H.E. Treinamento ",;
		"Valor de H.E. Treinamento"}
	Else			
		_aHeadXls := {"Nome empresa",;
		"Filial",;
		"Matricula",;
		"Nome",;
		"Código da Função",;
		"Descrição da Função",;		
		"Código do Centro de Custo",;
		"Descrição do Centro de Custo",;
		"Código do Departamento",;
		"Descrição do Departamento",;
		"Código do Turno de Trabalho",;
		"Descrição do Turno de Trabalho",;
		"Referencia",;
		"Salário",;
		"Valor de Encargos sobre Salário",;
		"Valor Por Hora Trabalhada (sem encargos)",;
		"Quantidade em Horas Planejadas para o período",;
		"Quantidade em Horas de Escala para o período",;			
		"Quantidade em Horas de Férias conforme escala",;
		"Quantidade em Horas Abonadas no Ponto",;
		"Quantidade de Horas por Falta Justificadas ( Afast. O,P e Q )",;
		"Motivo do Afastamento",;
		"Custo para empresa de Horas Justificadas/Abonadas (sem encargos)",;
		"Quantidade em Horas Descontados por Falta Não Justificada",;
		"Valor Descontado por Falta não Justificada",;
		"Quantidade em Horas Devolvidas por Falta Descontadas Indevidamente",;
		"Valor Devolvido por Falta Descontadas Indevidamente",;
		"Quantidade em Horas do Absenteísmo",;
		"Quantidades em Horas Trabalhadas conforme escala",;
		"Quantidade de H.E. Pagas",;
		"Valor de H.E. Pagas",;
		"Quantidade de H.E. Treinamento",;
		"Valor de H.E. Treinamento"}
	Endif
	//_aHeadXls := {"Nome empresa","Filial","Matricula","Nome","Funcao","Cod. CC","C.custo","Departamento","Valor Previsto","Horas Planejadas",;
	//              "Valor Pago","Horas Realizadas"," Percentual(%)","Valor H.E.","Horas Extras","Percentual (%)" }

	ProcRegua(RecCount())
	While ! TRB->(Eof())

		IncProc("Gerando a matrícula: " + TRB->RA_FILIAL +"-"+ TRB->RA_MAT )	
																				 // Se .T., traz horas previstas no Periodo do Ponto	
		aRet            := u_fHorasPrevistas(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ,.T.) 	// [ diasEscala, HorasPorDia, diasAfastamento, diasFerias, cMotivos, diasINSS ]	
		nMedioHrsDias   := aRet[2] 		
		nHorasPrevistas	:= TRB->RA_HRSMES     		
		nValorPorHora	:= (TRB->RA_SALARIO ) / 30 / nMedioHrsDias 		         					
		
		nQtdAtestados   := iif( aRet[3] > aRet[6] , aRet[3] - aRet[6], 0 )		
		nValorAtestados := fMultHoras( nQtdAtestados, nMedioHrsDias ) *  nValorPorHora //aRet[1] //aRet            := fVlrPgAtestados(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ)
		nQtdAtestados   := iif ( nTpImp == DIAS, nQtdAtestados  , fMultHoras( nQtdAtestados, nMedioHrsDias ) )  //aRet[2] => em Dias com DSR incluso gerado em folha

		if ( aRet[1] + aRet[3]) > aRet[6]
			nDiasEscala		:= aRet[1] + aRet[3]// - aRet[6] // Dias de Previsao da Escala é a soma dos dias de trabalho + dias de afastamento - dias pelo INSS ( não soma-se os dias de férias )
			nHorasEscala 	:= fMultHoras( nDiasEscala, nMedioHrsDias )		
		     
			nHorasPrDec		:= int(nHorasPrevistas)  + ( ( nHorasPrevistas - int(nHorasPrevistas) ) / 60 * 100 )	
			nHorasPrevistas := iif ( nTpImp == DIAS, ( nHorasPrDec /  nMedioHrsDias ) , nHorasPrevistas )
		endif
		nDiasFerias 	:= iif ( nTpImp == DIAS, aRet[4], fMultHoras( aRet[4], nMedioHrsDias ) ) 
		
		cMotivosAfasta  := ' ' 
		
		For nI := 1 to Len(aRet[5])
			if ! Empty( SubStr(aRet[5],nI,3) ) 			
				cMotivosAfasta += iif( ! Empty(cMotivosAfasta)," / ","") + AllTrim(Posicione("RCM",1,xFilial("RCM") +  SubStr(aRet[5],nI,3), "RCM_DESCRI" ) ) 
			endif
		Next 3 
			 		
		nQtdAbonadas	:= fQtdAbonadasNoPonto( TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ )  // em Horas		
		nQtdAboDecimal  := int(nQtdAbonadas)  + ( ( nQtdAbonadas - int(nQtdAbonadas) ) / 60 * 100 )
		nVlrPgAbonadas  := nQtdAboDecimal * nValorPorHora  // tem que calcular o valor antes de converter para dias
		nQtdAbonadas    := iif ( nTpImp == DIAS, ( nQtdAboDecimal / nMedioHrsDias ) , nQtdAbonadas )  // em dias ou horas
				
		nQtdPgEmpresa   := iif ( nTpImp == DIAS, nQtdAbonadas + nQtdAtestados, SomaHoras( nQtdAbonadas, nQtdAtestados  ) )
		nVlrPgEmpresa	:= nVlrPgAbonadas + nValorAtestados

		aRet            := fVlrFaltaDescontada(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ)	
		nValorFaltasDesc:= aRet[1]
		nDescFaltas		:= iif(nTpImp == DIAS , aRet[2]  , fMultHoras( nMedioHrsDias , aRet[2] )  )

		aRet            := fDevFaltas(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ)	
		nValorDevolv 	:= aRet[1]
		nDevFaltas		:= iif(nTpImp == DIAS , aRet[2]  , fMultHoras( nMedioHrsDias , aRet[2] )  )

		nTotalAbsenteis := iif(nTpImp == DIAS , nQtdPgEmpresa + nDescFaltas - nDevFaltas, ;
								 SubHoras( SomaHoras ( nQtdPgEmpresa , nDescFaltas ) ,nDevFaltas)  )
		//nVlrAbsenteis	:= nValorAtestados + nVlrPgAbonadas + nValorFaltasDesc + nValorAfasta

		aHE             := fGetHE(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ)
		
		aHETreinamento  := fGetTreinamento(TRB->RA_FILIAL,TRB->RA_MAT,TRB->RD_DATARQ)

		aAdd(_aColsXls,{cEmpregador, ;																		    // A  - Nome empresa
		TRB->RA_FILIAL,;																				     	// B  - Filial
		TRB->RA_MAT,;																						    // C  - Matricula
		TRB->RA_NOME,;																						    // D  - Nome
		TRB->RA_CODFUNC,;																						// E  - Cod. Função
		TRB->RJ_DESC,;																						    // F  - Desc. Funcao
		AllTrim(TRB->RA_CC),; 																					// G  - Cód. C.C.
		AllTrim(TRB->CTT_DESC01) ,;											    								// H  - Desc. Centro de custo
		AllTrim(TRB->RA_DEPTO) ,;																				// I  - Cód. Departamento
		AllTrim(TRB->QB_DESCRIC), ;										    									// J  - Desc. Departamento
		AllTrim(TRB->RA_TNOTRAB), ;																				// K  - Cód. Turno
		AllTrim(TRB->R6_DESC),;     										    								// I  - Desc. Turno de Trabalho
		Substr(TRB->RD_DATARQ,5,2) + "/" + Substr(TRB->RD_DATARQ,1,4),;										    // J
		TRB->RA_SALARIO,;																					    // L  - Valor Previsto para o mês
		Round( TRB->RA_SALARIO * nEncargos,2) ,;								         					    // M  - Valor Encargaos Previstos para o mês
		iif( DIAS ==  nTpImp, Round( nValorPorHora * nMedioHrsDias, 2), Round( nValorPorHora,2 ) ), ;	        // N  - Valor Por Hora trabalhada
		iif( DIAS ==  nTpImp, nHorasPrevistas, u_fFormataHoras(StrTran( Str( nHorasPrevistas ) , '.',':' ))), ;	// O  - Horas Planejadas para o periodo
		iif( DIAS ==  nTpImp, nDiasEscala, u_fFormataHoras(StrTran( Str( nHorasEscala ) , '.',':' ))), ;		// P  - Horas Escala para o periodo
		iif( DIAS ==  nTpImp, nDiasFerias, u_fFormataHoras(StrTran( Str( nDiasFerias  ), '.',':' ))), ;	    	// Q  - Quantidade em Horas de Férias conforme escala	
		iif( DIAS ==  nTpImp, nQtdAbonadas, u_fFormataHoras(StrTran( Str( nQtdAbonadas  ), '.',':' ))), ;       // R  - Quantidade em Horas Abonadas		
		iif( DIAS ==  nTpImp, nQtdAtestados, u_fFormataHoras(StrTran( Str( nQtdAtestados  ), '.',':' ))), ;	    // S  - Quantidade em Horas Justificadas
		cMotivosAfasta ,;																						// T  - Motivo do Afastamento		
		Transform(nVlrPgEmpresa,"@E 999,999,999.99") ,;	   												        // U  - Valor de Faltas Pagas pela Empresa
		iif( DIAS ==  nTpImp, nDescFaltas, u_fFormataHoras(StrTran( Str( nDescFaltas ) , '.',':' ))),;			// V  - Quantidade em Horas Descontados por Falta Não Justificada	
		Transform(nValorFaltasDesc,"@E 999,999,999.99") , ;                                                     // X  - Valor Descontado por Falta não Justificada
		iif( DIAS ==  nTpImp, nDevFaltas, u_fFormataHoras(StrTran( Str( nDevFaltas ) , '.',':' ))),;			// W  - Quantidade em Horas Descontados por Falta Não Justificada	
		Transform(nValorDevolv,"@E 999,999,999.99") , ; 														// Y  -
		iif( DIAS ==  nTpImp, nTotalAbsenteis, u_fFormataHoras(StrTran( Str ( nTotalAbsenteis ), '.',':' ))), ; // Z  - Quantidade em Horas do Absenteísmo		
		iif( DIAS ==  nTpImp, nDiasEscala - nTotalAbsenteis, u_fFormataHoras(StrTran( Str ( SubHoras(nHorasEscala, nTotalAbsenteis) ), '.',':' ))), ; // AA - Quantidades em Horas Realizadas
		u_fFormataHoras(StrTran( Str ( aHE[2] ), '.',':' )) , ;													// AB  - Quantidade de H.E. Pagas
		aHE[1], ;																								// AC  - Valor de H.E. Pagas
		u_fFormataHoras(StrTran( Str ( aHETreinamento[2] ), '.',':' )) , ;						     			// AD  - Quantidade de H.E. de Treinamento Pagas	
		aHETreinamento[1] } )																					// AE  - Valor de H.E. de Treinamento Pagas
//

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
Return( cFile )

Static Function fVlrPgAtestados(cFilSRD,cMatricula,cPeriodo)
	Local nAtestado := 0            
	Local nDias     := 0
	Local nAbonado  := 0
	Local cQry      := " "

	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if ! Empty(cMatricula)

		// Busca eventos de atestado na folha
		cQry += "	SELECT ISNULL(SUM(RD_VALOR),0) AS VALOR,  ISNULL(SUM(RD_HORAS),0) AS QTD FROM "+RetSqlName("SRD")+" SRD  "
		cQry += "		INNER JOIN  "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
		cQry += "			AND SRV.RV_CODFOL = '0041' "  // ATESTADO MEDICO
		cQry += "			AND SRD.D_E_L_E_T_ = SRV.D_E_L_E_T_ "
		cQry += "	WHERE SRD.D_E_L_E_T_ <> '*'  "
		cQry +=" 			AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582 
		cQry += "			AND RD_FILIAL = '"+cFilSRD+"' "
		cQry += "			AND RD_MAT = '"+cMatricula+"' "
		cQry += "			AND RD_DATARQ BETWEEN '"+cPeriodo+"' AND '"+cPeriodo+"' "

		cQry := ChangeQuery(cQry)
		if Select("ATESTADO") > 0
			ATESTADO->(DbCloseArea())
		endif

		//MemoWrite("C:\temp\RGEPR006c.sql",cQry)

		TcQuery cQry New Alias "ATESTADO"
		TcSetField("ATESTADO","VALOR","N",17,2)
		TcSetField("ATESTADO","QTD","N",17,2)	

		dbSelectArea("ATESTADO")
		nAtestado := ATESTADO->VALOR
		nDias	  := ATESTADO->QTD
		ATESTADO->(DbCloseArea())
	endif

Return( { nAtestado, nDias  })


Static Function fQtdAbonadasNoPonto(cFilSRD,cMatricula,cPeriodo)
	Local nAbonado  := 0.0
	Local cQry      := " "  
	Local cPerIni   := cPeriodo
	Local nFracao   := 0

	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if ! Empty(cMatricula)

		//	dDataIni := StoD(cPeriodo+"01")
		//	dDataFim := LastDate(StoD(cPeriodo+"01"))

		//  Wesley Lomazzi - 12/05/2016 - O periodo de apontamento é de 15 a 14 do mês anterior.
		If (Substr(cPerIni,5,2) == '01')
			cPerIni := alltrim(str(val(Substr(cPerIni,1,4))-1)) + '12'
		Else
			cPerIni := substr(cPerIni,1,4)+alltrim(strzero(val(Substr(cPerIni,5,2))-1,2))
		Endif

		dDataIni := StoD(cPerIni + "15")
		dDataFim := StoD(cPeriodo + "14")

		cQry := "		SELECT PH_FILIAL, PH_MAT, "

		cQry += "			PH_QUANTC AS PH_QUANTC, "
		cQry += "			PH_QUANTI AS PH_QUANTI, "
		cQry += "			PH_QTABONO	AS PH_QTABONO "
		cQry += "			FROM "+RetSqlName("SPH")+" SCP "
		cQry += "		 INNER JOIN "+RetSqlName("SP6")+" SP6 ON  "
		cQry += "			 PH_FILIAL = '"+cFilSRD+"' AND "
		cQry += "			 P6_CODIGO = PH_ABONO "
		cQry += "			AND SCP.D_E_L_E_T_ = SP6.D_E_L_E_T_ "
		cQry += "		 WHERE SCP.D_E_L_E_T_ <> '*' "
		cQry += "			AND PH_ABONO <> ' ' "
		cQry += "			AND P6_ABHORAS = 'S' "
		cQry += "			AND PH_MAT = '"+cMatricula+"' "
		cQry += "			AND PH_DATA BETWEEN '"+DtoS(dDataIni)+"' AND '"+DtoS(dDataFim)+"' "
		cQry += "		 GROUP BY PH_FILIAL, PH_MAT, PH_QUANTC , PH_QUANTI , PH_QTABONO "

		cQry := ChangeQuery(cQry)
		if Select("ABONADO") > 0
			ABONADO->(DbCloseArea())
		endif

		//MemoWrite("C:\temp\RGEPR006d.sql",cQry)

		TcQuery cQry New Alias "ABONADO"
		//TcSetField("ABONADO","PH_QTABONO","N",17,2)

		dbSelectArea("ABONADO")

		While ! ABONADO->(EOF())
			nAbonado := SomaHoras( ABONADO->PH_QTABONO , nAbonado )    
			ABONADO->(DbSkip())	
		End
		
		ABONADO->(DbCloseArea())		

	EndIf

Return( nAbonado )


Static Function fVlrFaltaDescontada(cFilSRD,cMatricula,cPeriodo)
	Local nValor    := 0            
	Local nDias     := 0
	Local nAbonado  := 0
	Local cQry      := " " 
	Local cPdFaltas := GetMV("MV_XPDVFAL",,'')

	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if !Empty(cMatricula) .And. !Empty(cPdFaltas)

		// Busca eventos de atestado na folha
		cQry += "	SELECT ISNULL(SUM(RD_VALOR),0) AS VALOR, ISNULL(SUM(RD_HORAS),0) AS QTD FROM "+RetSqlName("SRD")+" SRD "
		cQry += "	INNER JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
		cQry += "			AND SRD.D_E_L_E_T_ = SRV.D_E_L_E_T_ "
		cQry += "	WHERE SRD.D_E_L_E_T_ <> '*'  "
		cQry += " 			AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582		
		cQry += "			AND RD_FILIAL = '"+cFilSRD+"' "	
		cQry += "			AND "+cPdFaltas+" "
		cQry += "			AND RD_MAT = '"+cMatricula+"' "
		cQry += "			AND RD_DATARQ BETWEEN '"+cPeriodo+"' AND '"+cPeriodo+"' "

		cQry := ChangeQuery(cQry)
		if Select("FALTAS") > 0
			FALTAS->(DbCloseArea())
		endif

		//MemoWrite("C:\temp\RGEPR006e.sql",cQry)

		TcQuery cQry New Alias "FALTAS"
		TcSetField("FALTAS","VALOR","N",17,2)
		TcSetField("FALTAS","QTD","N",17,2)	

		dbSelectArea("FALTAS")
		nValor    := FALTAS->VALOR
		nDias	  := FALTAS->QTD
		FALTAS->(DbCloseArea())
	endif

Return( { nValor, nDias  })





Static Function fDevFaltas(cFilSRD,cMatricula,cPeriodo)
	Local nValor    := 0            
	Local nDias     := 0
	Local nAbonado  := 0
	Local cQry      := " " 
	Local cPdDevFaltas := GetMV("MV_XPDDEVO",,'')

	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if !Empty(cMatricula) .And. !Empty(cPdDevFaltas)

		// Busca eventos de atestado na folha
		cQry += "	SELECT ISNULL(SUM(RD_VALOR),0) AS VALOR, ISNULL(SUM(RD_HORAS),0) AS QTD FROM "+RetSqlName("SRD")+" SRD "
		cQry += "	INNER JOIN "+RetSqlName("SRV")+" SRV ON RV_COD = RD_PD "
		cQry += "			AND SRD.D_E_L_E_T_ = SRV.D_E_L_E_T_ "
		cQry += "	WHERE SRD.D_E_L_E_T_ <> '*'  "
		cQry += " 			AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582		
		cQry += "			AND RD_FILIAL = '"+cFilSRD+"' "	
		cQry += "			AND "+cPdDevFaltas+" "
		cQry += "			AND RD_MAT = '"+cMatricula+"' "
		cQry += "			AND RD_DATARQ BETWEEN '"+cPeriodo+"' AND '"+cPeriodo+"' "

		cQry := ChangeQuery(cQry)
		if Select("DEVFALTAS") > 0
			DEVFALTAS->(DbCloseArea())
		endif

		//MemoWrite("C:\temp\RGEPR006e.sql",cQry)

		TcQuery cQry New Alias "DEVFALTAS"
		TcSetField("DEVFALTAS","VALOR","N",17,2)
		TcSetField("DEVFALTAS","QTD","N",17,2)	

		dbSelectArea("DEVFALTAS")
		nValor    := DEVFALTAS->VALOR
		nDias	  := DEVFALTAS->QTD
		DEVFALTAS->(DbCloseArea())
	endif

Return( { nValor, nDias  })




Static Function fGetHE(cFilSRD,cMatricula,cPeriodo)
	Local nValor := 0
	Local nHoras := 0.0
	Local cQry   := " "
	Local cPdHE  := AllTrim(GetMv("MV_XPDHEXT",,""))
	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if !Empty(cMatricula) .And. !Empty(cPdHE)

		cQry += "	SELECT ISNULL((RD_VALOR),0) AS VALOR, ISNULL((RD_HORAS),0) AS HORAS FROM "+RetSqlName("SRD")+" SRD "
		cQry += "	 	WHERE RD_FILIAL = '"+cFilSRD+"' "
		cQry += " 		AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582
		cQry += "		AND D_E_L_E_T_ <> '*'  AND RD_MAT = '"+cMatricula+"' "
		
		cQry += "		AND "+cPdHE+" AND RD_DATARQ = '"+dRefAte+"' "
		

		cQry := ChangeQuery(cQry)
		if Select("HE") > 0
			HE->(DbCloseArea())
		endif

		//MemoWrite("C:\temp\RGEPR006g.sql",cQry)

		TcQuery cQry New Alias "HE"
		TcSetField("HE","VALOR","N",17,2)
	//	TcSetField("HE","HORAS","N",17,2)	
	

		dbSelectArea("HE")
		
		While ! HE->(EOF())
		
			nValor	+= HE->VALOR
			nHoras  := SomaHoras ( HE->HORAS , nHoras )
			
			HE->(DbSkip())
		
		End
		
		HE->(DbCloseArea())

	endif

Return( {nValor, nHoras } )


Static Function fGetTreinamento(cFilSRD,cMatricula,cPeriodo)
	Local nValor := 0
	Local nHoras := 0.0
	Local cQry   := " "
	Local cPdHeTr:= AllTrim(GetMv("MV_XPDTREI",,""))
	Default cFilSRD    := ''
	Default cMatricula := ''
	Default cPeriodo   := ''

	if !Empty(cMatricula) .And. !Empty(cPdHeTr)

		cQry += "	SELECT ISNULL((RD_VALOR),0) AS VALOR, ISNULL((RD_HORAS),0) AS HORAS FROM "+RetSqlName("SRD")+" SRD "
		cQry += "	 	WHERE RD_FILIAL = '"+cFilSRD+"' "
		cQry +=	" 		AND ( SRD.RD_ROTEIR = 'FOL' OR  SRD.RD_ROTEIR = 'AUT' ) " // Qualitor 42582
		cQry += "		AND D_E_L_E_T_ <> '*'  AND RD_MAT = '"+cMatricula+"' "
		cQry += "		AND "+cPdHeTr+" AND RD_DATARQ = '"+dRefAte+"' "

		cQry := ChangeQuery(cQry)
		if Select("HETR") > 0
			HETR->(DbCloseArea())
		endif

	//	MemoWrite("C:\temp\RGEPR006g.sql",cQry)

		TcQuery cQry New Alias "HETR"
		TcSetField("HETR","VALOR","N",17,2)
	//	TcSetField("HE","HORAS","N",17,2)	

		dbSelectArea("HETR")
		
		While ! HETR->(EOF())
		
			nValor	+= HETR->VALOR
			nHoras  := SomaHoras ( HETR->HORAS , nHoras )
			
			HETR->(DbSkip())
		
		End
		
		HETR->(DbCloseArea())

	endif

Return( {nValor, nHoras } )



Static Function fMultHoras(nHora, nVezes)
Local cTotal := 0
Local nI := 1
Default nVezes := 1
Default nHora  := 0

For nI := 1 to nVezes
	
	cTotal := SomaHoras(cTotal, nHora)
	
Next

Return( cTotal )