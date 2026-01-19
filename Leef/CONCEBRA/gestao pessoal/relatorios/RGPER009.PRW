#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER009 ³ Autor ³ Diego Bueno           ³ Data ³ 02/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório de Aptantes pelo Vale Tranporte.                 ³±±
±±³          ³                                       			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Relatorios / Especificos / Optantes Vale Transp.           ³±±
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

User Function RGPER009()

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
	Local 	cCCde    := " "
	Local	cCCate   := " "
	Local 	cMeioDe  := " "
	Local 	cMeioAte := " "
	Local 	dDataDe  := StoD("")
	Local 	dDataAte := StoD("")
	Local 	cSitFol  := " ("
	Local 	cCateg   := " ("
	Local   cQry     := ""
	
	Local I := 1
	
	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cLocFile    := ""
	Private cPerg       := "RGPER009"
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
	cMeioDe  		:= mv_par13
	cMeioAte 		:= mv_par14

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
	
	cQry+= "SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_CC, CTT_DESC01, "
	cQry+= "  		RA_DEPTO, ISNULL(QB_DESCRIC,' ') AS QB_DESCRIC , RA_CODFUNC, ISNULL(RJ_DESC,' ') AS RJ_DESC, "
	cQry+= "  		R0_CODIGO, ISNULL(RN_DESC,' ') AS RN_DESC, RA_XTRANSP, R0_XCARTAO, R0_QDIAINF, R0_VLRVALE "
	cQry+= "FROM "+RetSqlName("SR0")+" SR0 "
	cQry+= "INNER JOIN "+RetSqlName("SRA")+" SRA ON RA_FILIAL = R0_FILIAL AND RA_MAT = R0_MAT  "
	cQry+= "	AND SRA.D_E_L_E_T_ = SR0.D_E_L_E_T_ "
	cQry+= "LEFT JOIN "+RetSqlName("SRN")+" SRN ON RN_FILIAL = ' ' AND RN_COD = R0_CODIGO "
	cQry+= "	 AND SRN.D_E_L_E_T_ = SR0.D_E_L_E_T_ "
	cQry+= "LEFT JOIN "+RetSqlName("SRJ")+" SRJ ON SRA.RA_CODFUNC = SRJ.RJ_FUNCAO  "
	cQry+= "	AND SRJ.D_E_L_E_T_ = SR0.D_E_L_E_T_ "
	cQry+= "LEFT JOIN "+RetSqlName("SQB")+" SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO  "
	cQry+= "	AND SQB.D_E_L_E_T_ = SR0.D_E_L_E_T_ "
	cQry+= "LEFT JOIN "+RetSqlName("CTT")+" CTT ON SRA.RA_CC = CTT_CUSTO  "
	cQry+= "	AND CTT.D_E_L_E_T_ = SR0.D_E_L_E_T_ "
	cQry+= "WHERE SR0.D_E_L_E_T_ <> '*' "
	// ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO		
	cQry+= "  AND ( (SELECT COUNT(*) FROM "+RetSqlName("SRE")+" WHERE RE_MATP = RA_MAT AND D_E_L_E_T_ <> '*'  AND RE_EMPP = '"+cEmpAnt+"'   ) = 0 OR '"+cEmpAnt+"'+RA_FILIAL+RA_MAT IN  ( " 
	cQry+= "  	 SELECT TOP 1 LTRIM(RTRIM(RE_EMPP))+LTRIM(RTRIM(RE_FILIALP))+LTRIM(RTRIM(RE_MATP)) " 
	cQry+= "  	 FROM " +RetSqlName("SRE")+" SRE  "
	cQry+= " 	  WHERE RE_MATP = RA_MAT AND SRE.D_E_L_E_T_ <> '*' AND RE_EMPP = '"+cEmpAnt+"' AND RE_DATA <= '"+DTOS(dDataAte)+"' "
	cQry+= "	  ORDER BY RE_DATA DESC )  ) "
	///FIM DA ROTINA QUE EXCLUI FUNCIONARIOS COM TRANSFERENCIAS NO PERIODO	
	cQry+="AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+cEOL
	cQry+="AND SRA.RA_MAT BETWEEN '"+cMatriDe+"' AND '"+cMatriAte+"'"+cEOL
	cQry+="AND SR0.R0_CODIGO BETWEEN '"+cMeioDe+"' AND '"+cMeioAte+"'"+cEOL
	cQry+="AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+cEOL
	cQry+="AND SRA.RA_ADMISSA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' "+cEOL
	cQry+="AND ( ( SRA.RA_DEMISSA BETWEEN '"+DtoS(dDataDemDe)+"' AND '"+DtoS(dDataDemAte)+"' ) OR SRA.RA_DEMISSA = ' ' ) "+cEOL
	cQry+="AND SRA.RA_CC BETWEEN '"+cCcDe+"' AND '"+cCcAte+"'"+cEOL
	cQry+="AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL
	cQry+="AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL	
	cQry+=" GROUP BY RA_FILIAL, RA_MAT, RA_NOME, RA_CC, CTT_DESC01, "+cEOL
	cQry+=" RA_DEPTO, QB_DESCRIC, RA_CODFUNC, RJ_DESC,  "+cEOL
	cQry+=" R0_CODIGO, RN_DESC, RA_XTRANSP, R0_XCARTAO, R0_QDIAINF, R0_VLRVALE "+cEOL	

	cQry := ChangeQuery(cQry)
	//MemoWrite("C:\temp\RGEPR009.sql",cQry)

	TcQuery cQry New Alias "TRB"
	TcSetField("TRB","R0_QDIAINF","N",TamSx3("R0_QDIAINF")[1],TamSx3("R0_QDIAINF")[2])
	TcSetField("TRB","R0_VLRVALE","N",TamSx3("R0_VLRVALE")[1],TamSx3("R0_VLRVALE")[2])
	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR09Excel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)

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
	putSx1(     cPerg,"13","Meio Transp. De?"   ,"."     ,"."       ,"mv_CHD","C",03,0,0,"G","","SRN","","","MV_PAR13","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"14","Meio Transp. Ate?   ","."    ,"."       ,"mv_CHE","C",03,0,0,"G","","SRN","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"15","Situação Folha?"	,"."     ,"."       ,"mv_CHF","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR15","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"16","Categoria           ?","."     ,"."     ,"mv_CHG","C",20,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR16","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"17","Salvar Em           ?","."    ,"."       ,"mv_CHH","C",50,0,0,"G","","GW_DIR","","","MV_PAR17","","","","","","","","","","","","","","","","")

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
Static Function SPCPR09Excel()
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

	Local cWorkSheet := "Optantes pelo Vale Transporte | "+DtoC(Date())+" as "+Time()
	Local cTable     := cWorkSheet
	Local lTotalize  := .F.
	Local lPicture   := .F.

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	_aHeadXls := {"Filial","Matricula","Nome","Centro de Custo","Departamento";
					,"Função","Meio de Transporte","Leiaute Integração","Numero do Cartão","Qtde. por Dia", "Valor Unitário", "Dias Escala" } 

	ProcRegua(RecCount())
	While ! TRB->(Eof())    

		IncProc("Processando matrícula: " + TRB->RA_FILIAL + "-" + TRB->RA_MAT)
																									
			aAdd(_aColsXls,{TRB->RA_FILIAL,TRB->RA_MAT,TRB->RA_NOME,AllTrim(TRB->RA_CC) + ' - ' + AllTrim(TRB->CTT_DESC01),;
							AllTrim(TRB->RA_DEPTO) + '-' + AllTrim(TRB->QB_DESCRIC), AllTrim(TRB->RA_CODFUNC) +' - ' + AllTrim(TRB->RJ_DESC),;
							AllTrim(TRB->R0_CODIGO) + '-' + AllTrim(TRB->RN_DESC), TRB->RA_XTRANSP, TRB->R0_XCARTAO , ;
							Transform(TRB->R0_QDIAINF,"@E 999,999.99") ,  Transform(TRB->R0_VLRVALE,"@E 999,999.99"), ;  
							u_fHorasPrevistas(TRB->RA_FILIAL,TRB->RA_MAT,SubStr(DtoS(Date()),1,6),.F.)[1] })
			
					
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
