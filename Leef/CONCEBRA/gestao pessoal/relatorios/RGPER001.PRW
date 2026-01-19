#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER001 ³ Autor ³ Diego Bueno           ³ Data ³ 25/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressão da Relação de Funcionários x CNH                 ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Funcion.x CNH                   ³±±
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

#DEFINE FILIAL     	1
#DEFINE MATRICULA  	2
#DEFINE NOME		3
#DEFINE DATAADM		4
#DEFINE DATADEM		5
#DEFINE DESCFUNCAO	6
#DEFINE FUNCAO		7
#DEFINE CODCCUSTO	8
#DEFINE SALARIO		9


User Function RGPER001()

	// Declaracao de Variaveis                                             
	Local 	aArea 		:= GetArea()
	Local	cQry         	:= ""
	Local 	cEol         	:= chr(13)+chr(10)
	Local   cFilialDe  := " "
	Local 	cFilialAte  := " "
	Local	cMatriDe  	:= " "
	Local	cMatriAte   := " "
	Local 	cFuncaoDe  := " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde := " "
	Local	cCCate := " "
	Local   cDepDe  := " "
	Local   cDepAte := " "
	Local 	dDataDe  := StoD("")
	Local 	dDataAte  := StoD("")
	Local 	cSitFol := " ("
	Local 	cCategCNH  := " ("
	Local   cQry          := ""
	Local   cEol          := chr(13)+chr(10)
	Local   nPendentes  := 1
	Local   nOrdem		:= 1
	
	Local I := 1
	
	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cLocFile    := ""
	Private cPerg       := "RGPER001"

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPer01()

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
	cDepDe  		:= mv_par09
	cDepAte 		:= mv_par10		
	dDataDe	    	:= mv_par11
	dDataAte	   	:= mv_par12
	dDataDemDe	    := mv_par13
	dDataDemAte	   	:= mv_par14

	For I := 1 To Len(AllTrim(mv_par15))
		cSitFol += "'"+SubSTr(mv_par15,I,1)+"'"
		If I <> Len(AllTrim(mv_par15))
			cSitFol += ","
		EndIf
	Next     
	cSitFol += ")"

	For I := 1 To Len(AllTrim(mv_par16))
		cCategCNH += "'"+SubSTr(mv_par16,I,1)+"'"
		If I <> Len(AllTrim(mv_par16))
			cCategCNH += ","
		EndIf
	Next     
	cCategCNH += ")"

	nOrdem  		:= mv_par17
	cLocFile 	    := mv_par18

	if Empty((cLocFile))
		MsgInfo("Por favor, informe o diretório onde sera salvo a Planilha Eletrônica!","PARAMETROS INVALIDOS")
		return
	endif

	cQry+=" SELECT SRA.RA_FILIAL, SRA.RA_MAT RA_MAT, SRA.RA_NOME RA_NOME,SRA.RA_CC, CTT_DESC01,    "+cEOL
	cQry+=" SRJ.RJ_DESC RJ_DESC, SQB.QB_DESCRIC QB_DESCRIC,SRA.RA_ADMISSA RA_ADMISSA,   "+cEOL
	cQry+=" SRA.RA_HABILIT RA_HABILIT,   "+cEOL
	cQry+=" 	CASE WHEN RA_CATCNH = '1' THEN 'A'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '2' THEN 'B'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '3' THEN 'C'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '4' THEN 'D'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '5' THEN 'E'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '6' THEN 'AB'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '7' THEN 'AC'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '8' THEN 'AD'   "+cEOL
	cQry+=" 	     WHEN RA_CATCNH = '9' THEN 'AE'   "+cEOL
	cQry+=" 	     ELSE ' ' END AS RA_CATCNH,   "+cEOL
	cQry+="  SRA.RA_DTEMCNH RA_DTEMCNH,SRA.RA_DTVCCNH RA_DTVCCNH "+cEOL
	cQry+=" FROM "+RetSqlName("SRA")+" SRA "+cEOL
	cQry+=" LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT.CTT_FILIAL = '"+xFilial("CTT")+"' AND SRA.RA_CC = CTT.CTT_CUSTO AND CTT.D_E_L_E_T_  <> '*' "+cEOL		
	cQry+=" LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO AND SRJ.D_E_L_E_T_  <> '*' "+cEOL
	cQry+=" LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO AND SQB.D_E_L_E_T_  <> '*' "+cEOL
	cQry+=" WHERE SRA.D_E_L_E_T_ <> '*' "+cEOL	
	cQry+="		AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="		AND SRA.RA_MAT BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"+cEOL
	cQry+="		AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="		AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="		AND SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' "+cEOL
	cQry+="		AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="		AND SRA.RA_DEPTO BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+cEOL 	
	
	if Len(cSitFol) > 4
		cQry+="		AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja não filtrar por Situação?","SITUAÇAO NA FOLHA") 
		return
	endif   
	
	if Len(cCategCNH) > 4
		cQry+="		AND SRA.RA_CATCNH IN "+cCategCNH+" "+cEOL
	elseif ! MsgYesNo("Realmente deseja não filtrar por Categoria?","CATEGORIA") 
		return
	endif		

	cQry+="   	AND SRA.RA_CATFUNC NOT IN ('A') " + cEol  

	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '"+DTOS(dDataDemAte)+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	

	cQry+="GROUP BY SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME,SRA.RA_CC, CTT_DESC01, "+cEOL
	cQry+=" SRJ.RJ_DESC, SQB.QB_DESCRIC,SRA.RA_ADMISSA, "+cEOL
	cQry+=" SRA.RA_HABILIT,RA_CATCNH,SRA.RA_DTEMCNH,SRA.RA_DTVCCNH "+cEOL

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

	//MemoWrite("C:\temp\RGPER001.sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"

	TcSetField("TRB","DTADMISSAO","D",8,0)

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR01Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)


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

Static Function ValPer01()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	putSx1(     cPerg,"01","Filial De          ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Filial Ate         ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"03","Matricula De       ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Matricula Ate      ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"05","Funcao De          ?","."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"06","Funcao Ate         ?","."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"07","C.Custo de         ?","."     ,"."       ,"mv_CH7","C",10,0,0,"G","","CTT","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"08","C.Custo ate        ?","."     ,"."       ,"mv_CH8","C",10,0,0,"G","","CTT","","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1( 	cPerg,"09","Depto De           ?","."     ,"."       ,"mv_CH9","C",09,0,0,"G","","SQB","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1( 	cPerg,"10","Depto Ate          ?","."     ,"."       ,"mv_CHA","C",09,0,0,"G","","SQB","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"11","Data Admissao De   ?","."     ,"."       ,"mv_CHB","D",08,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"12","Data Admissao Ate  ?","."     ,"."       ,"mv_CHC","D",08,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"13","Data Demissao De   ?","."     ,"."       ,"mv_CHD","D",08,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"14","Data Demissao Ate  ?","."     ,"."       ,"mv_CHE","D",08,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"15","Situacao Folha     ?","."     ,"."       ,"mv_CHF","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR15","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"16","Categoria de CNH   ?","."     ,"."       ,"mv_CHG","C",20,0,0,"G","u_fCategCNH()"/*campo para validacao na pergunta*/,"","","","MV_PAR16","","","","","","","","","","","","","","","","")
	putSx1( 	cPerg,"17","Ordem              ?","."     ,"."       ,"mv_CHH","N",01,0,0,"C","","","","","MV_PAR17","Matricula","Matricula","Matricula","Nome","Nome","Nome","Funcao","Funcao","Funcao","Departamento","Departamento","Departamento","C.Custo","C.Custo","C.Custo")
	putSx1(     cPerg,"18","Salvar Em          ?","."     ,"."       ,"mv_CHI","C",50,0,0,"G","","GW_DIR","","","MV_PAR18","","","","","","","","","","","","","","","","")
	dbSelectArea(_sAlias)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR01Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SPCPR01Excel()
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

	Local cWorkSheet := "Funcionários x CNH "
	Local cTable     := "Relação de Funcionarios por CNH em "+DtoC(Date())+" as "+Time()
	Local lTotalize  := .F.
	Local lPicture   := .F.

	dbSelectArea("TRB")
	TRB->(dbGoTop())



	ProcRegua(TRB->(Reccount()) )

	_aHeadXls := {"Filial", "Matrícula", "Nome",'Função','Departamento',"Centro de Custo","Data de Admissão", "CNH", "Categoria da CNH", "Emissão da CNH", "Validade da CNH"}

	While !TRB->(Eof())

		IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)

		aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,TRB->RJ_DESC,TRB->QB_DESCRIC,TRB->CTT_DESC01,STOD(TRB->RA_ADMISSA),TRB->RA_HABILIT,TRB->RA_CATCNH, STOD(TRB->RA_DTEMCNH),STOD(TRB->RA_DTVCCNH)})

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
				IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+" de "+TRANSFORM(Len(_aColsXls),"@E 999999")+" ]    ")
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

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  fCategCNH      ºAutor ³Diego Bueno      º Data ³  25/08/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ MarkBrowser para escolha da Categocia da CNH.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fCategCNH(l1Elem)

	Local cTitulo:="Categorias de CNH"
	Local MvPar
	Local MvParDef:=""
	Local oWnd
	Local MvRetor     := ""
	Local MvParam     := ""
	Local nAuxFor     := 1
	
	Local nFor := 1
	Local I := 1
	
	Private aSit:={}
	l1Elem := If (l1Elem = Nil , .F. , .T.)
	l1Elem := .F.

	oWnd := GetWndDefault()

	cAlias    := Alias()               // Salva Alias Anterior
	MvPar     := &(Alltrim(ReadVar())) // Carrega Nome da Variavel do Get em Questao
	mvRet     := Alltrim(ReadVar())    // Iguala Nome da Variavel ao Nome variavel de Retorno

	If !l1Elem
		For nFor := 1 TO Len(alltrim(MvPar))
			Mvparam += Subs(MvPar,nAuxFor,1)
			MvParam += Replicate("*",1)
			nAuxFor := (nFor * 1) + 1
		Next
	Endif      

	mvPar     := MvParam
	Aadd(aSit," A - Motocicleta                      ")
	MvParDef+=Left("1",1)
	Aadd(aSit," B - Automóvel                        ")
	MvParDef+=Left("2",1)         
	Aadd(aSit," C - Caminhão                         ")
	MvParDef+=Left("3",1)
	Aadd(aSit," D - Caminhão/Onibus                   ")
	MvParDef+=Left("4",1)
	Aadd(aSit," E - Caminhão com Reboque              ")
	MvParDef+=Left("5",1)
	Aadd(aSit," AB - Motocicleta/Automóvel            ")
	MvParDef+=Left("6",1)
	Aadd(aSit," AC - Motocicleta/Caminhão             ")
	MvParDef+=Left("7",1)
	Aadd(aSit," AD - Motocicleta/Caminhão/Onibus      ")
	MvParDef+=Left("8",1)
	Aadd(aSit," AE - Motocicleta/Caminhão com Reboque ")
	MvParDef+=Left("9",1)

	f_Opcoes(@MvPar,cTitulo,aSit,MvParDef,12,49,l1Elem,1,10)

	For I=1 to len(mvpar) step 1
		If substr(mvpar,I,1) # "*"
			mvRetor += substr(mvpar,I,1)
		Endif
	Next

	&MvRet :=alltrim(Mvretor)  // Devolve Resultado
	dbSelectArea(cAlias)       // Retorna Alias
Return .T.
