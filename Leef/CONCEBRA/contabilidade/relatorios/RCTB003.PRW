#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RCTB003 บAutor  ณ Tarcํsio Silva Miranda บ Data ณ 20/02/17 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Auditoria de lan็amentos contabeis.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ  Relatorios / Especificos / Autditoria contabil.           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function RCTB003()

	// Declaracao de Variaveis
	Local 	aArea 		 := GetArea()
	Local	cQry         := ""
	Local 	cEol         := chr(13)+chr(10)
	Local   dDataDe   	 := StoD("")
	Local 	dDataAte     := StoD("")
	Local 	cUser	 	 := ""
	Local   cLoteDe		 := ""
	Local 	cLoteAte	 := "" 

	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cLocFile    := ""
	Private cPerg       := "RCTB003"

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPer01()

	if !Pergunte(cPerg,.T.)
		return
	endif

	dDataDe     	:= mv_par01
	dDataAte    	:= mv_par02
	cLoteDe 		:= mv_par03
	cLoteAte 		:= mv_par04
	cUser	 	    := mv_par05
	cLocFile 	    := mv_par06

	cQry+=" SELECT ISNULL(D1_DOC,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR ,CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN SD1010 SD1 (NOLOCK) ON (CT2_FILIAL = '' AND D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM = CT2_KEY AND CT2.D_E_L_E_T_ = '' AND SD1.D_E_L_E_T_ = '') LEFT JOIN SD1010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = SD1.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = ''  AND CT2_TPSALD = '1' AND CT2_KEY <> '' AND CT2_LOTE = '008810' AND CT2_LP NOT IN ('660','650') AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(E1_NUM,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN SE1010 SE1 (NOLOCK) ON (CT2_FILIAL = '' AND E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO = CT2_KEY AND CT2.D_E_L_E_T_ = '' AND SE1.D_E_L_E_T_ = '') LEFT JOIN SE1010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = SE1.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = '' AND CT2_KEY <> '' AND CT2_TPSALD = '1' AND CT2_LP IN ('500','501','502') AND CT2_LOTE BETWEEN '"+Alltrim(cLoteDe)+"' AND '"+Alltrim(cLoteAte)+"' AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(E2_NUM,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN SE2010 SE2 (NOLOCK) ON (CT2_FILIAL = '' AND E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA = CT2_KEY AND CT2.D_E_L_E_T_ = '' AND SE2.D_E_L_E_T_ = '') LEFT JOIN SE2010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = SE2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = '' AND CT2_KEY <> '' AND CT2_TPSALD = '1' AND CT2_LP BETWEEN '508' AND '517' AND CT2_LOTE BETWEEN '"+Alltrim(cLoteDe)+"' AND '"+Alltrim(cLoteAte)+"' AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN CT2010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = '' AND CT2_KEY <> '' AND CT2_LOTE = '008850' AND CT2_TPSALD = '1' AND CT2_LP IN ('560','561','564','565') AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN CT2010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = '' AND CT2_KEY <> '' AND CT2_LOTE = '008850' AND CT2_TPSALD = '1' AND CT2_LP IN ('562','563')AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN CT2010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = ''  AND CT2_KEY <> '' AND CT2_TPSALD = '1' AND CT2_LOTE = '008850'  AND CT2_LP IN ('588','589','594','595') AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) LEFT JOIN CT2010_TTAT_LOG AT 	(NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2_FILIAL = '' AND CT2_TPSALD = '1' AND CT2_KEY <> '' AND CT2_LOTE = '008810' AND CT2_LP IN ('660','650') AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT  FROM CT2010 CT2 (NOLOCK)  LEFT JOIN CT2010_TTAT_LOG AT (NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I') WHERE CT2.D_E_L_E_T_ = ' ' AND AT.TTAT_DELET = '' AND CT2_MANUAL = '1'  AND CT2_LOTE BETWEEN '"+Alltrim(cLoteDe)+"' AND '"+Alltrim(cLoteAte)+"' AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	if !empty(Alltrim(cUser))
		cQry+=" AND TTAT_USER = '"+Alltrim(cUser)+"' " +cEOL
	endif
	cQry+=" UNION ALL " +cEOL
	cQry+=" SELECT  ISNULL(CT2_LOTE,' ') AS DOCUMENTO, CT2_LP, TTAT_USER, CONVERT(VARCHAR(10),TTAT_DTIME,105) DATA , CONVERT(VARCHAR(10),TTAT_DTIME,108) HR , CASE WHEN CT2_MANUAL = '1' THEN 'SIM' ELSE 'NAO' END CT2_MANUAL,CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_DOC, CT2_LINHA, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_DCD, CT2_DCC, CT2_VALOR, CT2_HIST, CT2_CCD, CT2_CCC, CT2_ITEMD, 	CT2_ITEMC, CT2_CLVLDB, CT2_CLVLCR, CT2_EMPORI,CT2_FILORI, CT2_TPSALD, CT2_SEQUEN, CT2_ORIGEM, CT2_ROTINA, CT2_AGLUT FROM CT2010 CT2 (NOLOCK) INNER JOIN CT2010_TTAT_LOG AT (NOLOCK) ON (TTAT_RECNO = CT2.R_E_C_N_O_ AND TTAT_OPERATI ='I'  ) 	WHERE CT2.D_E_L_E_T_ = ' ' AND AT.TTAT_DELET = '' AND CT2_KEY = '' AND CT2_MANUAL <> '1' AND CT2_LOTE BETWEEN '"+Alltrim(cLoteDe)+"' AND '"+Alltrim(cLoteAte)+"' AND CT2_DATA  BETWEEN '"+(dtos(dDataDe))+"' AND '"+(dtos(dDataAte))+"' " +cEOL
	if !empty(cUser)
		cQry+=" AND TTAT_USER = '"+Alltrim(cUser)+"'  " +cEOL
	endif

	MemoWrite("C:\temp\RCTB0013.sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"

	TcSetField("TRB","CT2_DATA","D",8,0)
	TcSetField("TRB","AT_DATE","D",8,0)

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| SPCPR01Excel()() }, "Aguarde...", "Gerando planilha eletronica com as informa็๕es...",.F.)

	TRB->(DbCloseArea())
	RestArea(aArea)
Return

/*??????????????????????????????????????????????????????????????????????????????????
????????????????????????????????????????????????????????????????????????????????????
???????????????????????????????????????????????????????????????????????????????????
???Programa   ? ValPerg()  ? Autor ? Diego Bueno               ? Data ?20/03/2014???
????????????????????????????????????????????????????????????????????????????????J??
???Descricao  ? Cria perguntas no SX1	                                         ???
????????????????????????????????????????????????????????????????????????????????J??
???Observacao ?                                                                  ???
???           ?                                                                  ???
???????????????????????????????????????????????????????????????????????????????????
????????????????????????????????????????????????????????????????????????????????????
??????????????????????????????????????????????????????????????????????????????????*/

Static Function ValPer01()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	putSx1( 	cPerg,"01","Data De  ?","."     ,"."       ,"mv_CH1","D",08,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Data Ate ?","."     ,"."       ,"mv_CH2","D",08,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
                            
	putSx1(     cPerg,"03","Lote De?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Lote De?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","")
	
	putSx1(     cPerg,"05","Usuario ?","."     ,"."       ,"mv_CH5","C",50,0,0,"G","","US3","","","MV_PAR05","","","","","","","","","","","","","","","","") 
	putSx1(     cPerg,"06","Salvar Em?"         ,"."     ,"."       ,"mv_CH6","C",50,0,0,"G","","DIR","","","MV_PAR06","","","","","","","","","","","","","","","","")	
	
	dbSelectArea(_sAlias)

Return

/*
?????????????????????????????????????????????????????????????????????????????
????????????????????????????????????????????????????????????????????????????
???Programa  SPCPR01Excel   ?Autor ?Diego Bueno      ? Data ?  20/03/14   ???
????????????????????????????????????????????????????????????????????????????
???Desc.     ? Gera a impress?o em planilha eletronica.                   ???
???          ?                                                            ???
????????????????????????????????????????????????????????????????????????????
???Uso       ? Concebra                                                   ???
????????????????????????????????????????????????????????????????????????????
?????????????????????????????????????????????????????????????????????????????
?????????????????????????????????????????????????????????????????????????????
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

	Local cWorkSheet := "Auditoria de Lan็amentos Contabeis "
	Local cTable     := "Auditoria de Lan็amentos Contabeis "+DtoC(Date())+" as "+Time()
	Local lTotalize  := .F.
	Local lPicture   := .F.
	Local cAtual 	 := ''

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	ProcRegua(TRB->(Reccount()) )



	_aHeadXls := {"Documento","Lp","Usuario","Data Auditada","Hora Auditada","Manual","Filial","Data Contabil","Lote","SubLote","Documento","Linha","Tipo de Lan็amento","Conta Debito","Conta Credito","Digito conta Debito","Digito conta Credito","Valor";
	,"Historico","Centro de Custo Debito","Centro de Custo Credito","Item Debito","Item Credito","Classe Valor Debito","Classe Valor Credito","Empresa Original","Filial de Origem","Tipo de Saldo","Sequencia","Origem","Rotina","Lan็amento Aglutinado"}
	
	While !TRB->(Eof())

		IncProc("Processando ... Lp "  + TRB->DOCUMENTO + "Nome "+ TRB->TTAT_USER + "Manual " + TRB->CT2_MANUAL + "Data " + TRB->DATA ) //talvez de problema na data.


		aAdd(_aColsXls,{TRB->DOCUMENTO,TRB->CT2_LP,TRB->TTAT_USER,TRB->DATA,TRB->HR,TRB->CT2_MANUAL,;
		TRB->CT2_FILIAL, TRB->CT2_DATA, TRB->CT2_LOTE, TRB->CT2_SBLOTE,TRB->DOCUMENTO, TRB->CT2_LINHA, TRB->CT2_DC, TRB->CT2_DEBITO, TRB->CT2_CREDIT,;
		TRB->CT2_DCD, TRB->CT2_DCC, TRB->CT2_VALOR, TRB->CT2_HIST, TRB->CT2_CCD, TRB->CT2_CCC, TRB->CT2_ITEMD, TRB->CT2_ITEMC, TRB->CT2_CLVLDB,;
		TRB->CT2_CLVLCR, TRB->CT2_EMPORI,TRB->CT2_FILORI, TRB->CT2_TPSALD, TRB->CT2_SEQUEN, TRB->CT2_ORIGEM, TRB->CT2_ROTINA, TRB->CT2_AGLUT})
		
		TRB->(DbSkip())

	EndDo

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
				MsgStop("Falha ao tentar abrir arquivo "+cFile+". Excel nao instalado!")
				BREAK
			EndIF

			oMsExcel:= MsExcel():New()
			oMsExcel:WorkBooks:Open( cFile )
			oMsExcel:SetVisible( .T. )
			oMsExcel:= oMsExcel:Destroy()
		END SEQUENCE

		oFWMSExcel := FreeObj( oFWMSExcel )

	else
		MsgInfo("Nใo hแ dados para serem impressos!","VERIFIQUE OS PARAMETROS")
	endif

Return