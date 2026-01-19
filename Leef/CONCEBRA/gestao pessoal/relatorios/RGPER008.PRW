#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER008 ³ Autor ³ Diego Bueno           ³ Data ³ 29/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório de Conferência do Plano de Saúde.                ³±±
±±³          ³                                       			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Conf.Plano Saude                ³±±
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

User Function RGPER008()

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
	Local   cQry          := ""
	Local   cEol          := chr(13)+chr(10)
	Local   nOrdem		:= 1
	
	Local I := 1
	
	Private 	nDescDepen	:= 0						// 481
	Private 	cDescDepen	:= GetMV("MV_XPDDEPE",," '481' " )
	Private   	nDescCopar	:= 0						// 482
	Private 	cDescCopar	:= GetMV("MV_XPDDCOP",," '482' " )	
	Private 	nDescFolha	:= nDescDepen + nDescCopar 
	Private   	nPagoEmpresa:= 0 						// verbas 850 e 851
	Private 	cPagoEmpresa:= GetMV("MV_XPDPGEM",," '850', '851'  " )	
	Private		nPagoGestor := 0						// Criar a verba de Base conforme a 482 para informar em Mensais os valores da Co participacao dos Gestores
	Private 	cPagoGestor := GetMV("MV_XPDGEST",, " '857'  ")	
	
	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cLocFile    := ""
	Private cPerg       := "RGPER008"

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
	cQry+=" SRA.RA_ADMISSA, RA_DEMISSA, "
	cQry+="CASE WHEN SUBSTRING(RA_DEMISSA,1,4)+SUBSTRING(RA_DEMISSA,5,2) BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' THEN 'DEMITIDO'
	cQry+="     WHEN SRA.RA_SITFOLH = 'A' THEN 'SUSPENSO' ELSE 'ATIVO' END AS RA_SITFOLH,"
	cQry+=" RA_CODFUNC, SRJ.RJ_DESC, RA_DEPTO , SQB.QB_DESCRIC, SRA.RA_CC, CTT_DESC01,RD_DATARQ, RD_PD, SUM(RD_VALOR) AS RD_VALOR "
	cQry+="		FROM "+RetSqlName("SRA")+" SRA "+cEOL	
	cQry+="INNER JOIN "+RetSqlName("SRD")+" SRD ON SRA.RA_FILIAL = SRD.RD_FILIAL AND SRA.RA_MAT = SRD.RD_MAT "+cEOL	
	cQry+="	AND SRD.RD_DATARQ BETWEEN '"+dRefDe+"' AND '"+dRefAte+"' AND SRD.RD_VALOR > 0 AND SRD.D_E_L_E_T_  <> '*' "+cEOL

	// Desconsiderar rescisao complementar	
	cQry+="	AND SRD.RD_FILIAL+SRD.RD_MAT NOT IN "+cEOL    
	cQry+="		(SELECT RG_FILIAL+RG_MAT FROM "+RetSqlName("SRG")+" SRG WHERE  RG_FILIAL = RD_FILIAL AND RG_MAT = RD_MAT AND RG_RESCDIS <> '0' "+cEOL
	cQry+="	  		AND SUBSTRING(RG_DATAHOM,1,6 ) = SRD.RD_DATARQ AND SRG.D_E_L_E_T_ <> '*' "+cEOL
	cQry+="	  		AND RG_FILIAL+RG_MAT NOT IN ( SELECT RG_FILIAL+RG_MAT FROM "+RetSqlName("SRG")+" WHERE  RG_FILIAL = SRG.RG_FILIAL "+cEOL
	cQry+="	  		AND RG_MAT = SRG.RG_MAT AND RG_RESCDIS = '0' AND SUBSTRING(RG_DATAHOM,1,6 ) = SRD.RD_DATARQ AND D_E_L_E_T_ <> '*'  ) ) "+cEOL

	cQry+="LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO AND SQB.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("CTT")+" CTT ON SRA.RA_CC = CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*'"+cEOL
	cQry+="LEFT JOIN "+RetSqlName("SX5")+" SX5 ON X5_FILIAL = '"+xFilial("SX5")+"' AND SX5.X5_TABELA = '26' AND SRA.RA_GRINRAI = SX5.X5_CHAVE AND SX5.D_E_L_E_T_  <> '*'"+cEOL	
	cQry+="WHERE SRA.D_E_L_E_T_ <> '*' "  
	cQry+=" AND SRD.RD_PD IN " + "( " 
	
	cPdIn := ''
	
	if ! Empty(cDescDepen)
	
		if ! Empty(cPdIn)
			cPdIn += ' , '			 
		endif

		cPdIn+= cDescDepen 
		
	endif
	
	if ! Empty(cDescCopar)
	
		if ! Empty(cPdIn)
			cPdIn += ' , '			 
		endif
		
		cPdIn+= cDescCopar
		  
	endif
	
	if ! Empty(cPagoEmpresa) 

		if ! Empty(cPdIn)
			cPdIn += ' , '			 
		endif

		cPdIn+=  cPagoEmpresa  

	endif
	
	if ! Empty(cPagoGestor)

		if ! Empty(cPdIn)
			cPdIn += ' , '			 
		endif
	 
		cPdIn+=  cPagoGestor
	endif
	
	cQry+= cPdIn + ") " + cEOL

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
	cQry+="AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriAte+"'"+cEOL
	cQry+="AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
	cQry+="AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	cQry+="AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	

	cQry+="GROUP BY RA_FILIAL,RA_MAT, RA_NOME,RA_ADMISSA, RA_DEMISSA,RA_SITFOLH, RD_DATARQ, RD_PD, "
	cQry+="	RA_CODFUNC, RJ_DESC, RA_DEPTO , QB_DESCRIC, RA_CC, CTT_DESC01, RA_SALARIO,RA_DTFIMCT,CTT_DESC01  "+cEOL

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
	//MemoWrite("C:\temp\RGEPR008.sql",cQry)

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","RD_VALOR","N",TamSx3("RD_VALOR")[1],TamSx3("RD_VALOR")[2])
	TcSetField("TRB","RA_ADMISSA","D",8,0)
	TcSetField("TRB","RA_DEMISSA","D",8,0)
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR08Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)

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
Static Function SPCPR08Excel()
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

	Local cWorkSheet := "Conferência Plano de Saúde | "+DtoC(Date())+" as "+Time()
	Local cTable     := cWorkSheet
	Local lTotalize  := .F.
	Local lPicture   := .F.

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	_aHeadXls := {"Filial","Matricula","Nome","Dt.Admissão","Dt.Demissão","Situação","Referência";
					,"Departamento","Desc departamento","Cod. CC","C.custo","Função", "Desc.Função", "Desc.Folha Dependente" ;
					,"Desc.Folha Co-participação","Total de Desconto em Folha","Valor Pago Co-participação dos Gestores", ;
					"Valor Pago Pela Empresa","Valor Total Pago do Plano"}

	ProcRegua(RecCount())
	While !TRB->(Eof())    

		IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)
	
		nDescDepen	:= 0
		nDescCopar	:= 0
		nPagoEmpresa:= 0
		nPagoGestor := 0
		nDescFolha  := 0
	
		Do Case
		
			Case  TRB->RD_PD $ cDescDepen
				nDescDepen := TRB->RD_VALOR
			
			Case  TRB->RD_PD $ cDescCopar
				nDescCopar := TRB->RD_VALOR
	
			Case  TRB->RD_PD $ cPagoEmpresa
				nPagoEmpresa := TRB->RD_VALOR
		
			Case  TRB->RD_PD $ cPagoGestor
				nPagoGestor := TRB->RD_VALOR
											
		End Case
		
		nDescFolha	:= nDescDepen + nDescCopar 
				
		if (x:= aScan(_aColsXls, {|X| (x[2]) == TRB->RA_MAT } )) > 0		

			_aColsXls[x,14] := Transform( Val(_aColsXls[x,14]) + nDescDepen,"@E 999999.99")
			_aColsXls[x,15] := Transform( Val(_aColsXls[x,15]) + nDescCopar,"@E 999999.99")
			_aColsXls[x,16] := Transform( Val(_aColsXls[x,16]) + nDescFolha,"@E 999999.99")			
			_aColsXls[x,17] := Transform( Val(_aColsXls[x,17]) + nPagoGestor,"@E 999999.99")
			_aColsXls[x,18] := Transform( Val(_aColsXls[x,18]) + nPagoEmpresa,"@E 999999.99")
			_aColsXls[x,19] := Transform( Val(_aColsXls[x,19]) + nDescFolha + nPagoGestor + nPagoEmpresa,"@E 999999.99")
		
		else
																								// Referencia em Mes + Ano
			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RA_ADMISSA,TRB->RA_DEMISSA,TRB->RA_SITFOLH,TRB->RD_DATARQ,;
				TRB->RA_DEPTO,TRB->QB_DESCRIC,TRB->RA_CC,TRB->CTT_DESC01,TRB->RA_CODFUNC,TRB->RJ_DESC, Transform(nDescDepen,"@E 999999.99") , ;
				Transform(nDescCopar,"@E 999999.99") ,  Transform(nDescFolha,"@E 999999.99")  , Transform(nPagoGestor ,"@E 999999.99"), Transform( nPagoEmpresa,"@E 999999.99") , ;
				Transform( nDescFolha + nPagoGestor + nPagoEmpresa,"@E 999999.99")})
			
		endif
		
			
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
