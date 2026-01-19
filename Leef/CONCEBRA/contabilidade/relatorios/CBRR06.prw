#Include 'Protheus.ch'
#Include 'Report.ch'
#INCLUDE "topconn.ch"

User Function CBRR06()

	Local oReport
	private cPerg := "CBRR06"

	private FilialDe := "" 			//(CT2_FILORI)
	private FilialAte := ""			//(CT2_FILORI)
	private DataDe := StoD("")		//(CT2_DATA)
	private DataAte := StoD("")		//(CT2_DATA)
	private ContaDe := ""			//(CT1_CONTA)
	private ContaAte := ""			//(CT1_CONTA)
	//	private ImpConta := ""			//(Classe Conta (CT1_CLASSE) 1. sintética, 2. analítica ou 3.ambas) 
	private gwMoeda := ""			//(CT1_MOEDA)
	private gwTpSld := ""			//((CT2_TPSALD) Consulta padrão SLW )
	private gwLtDe := ""			//(CT2_LOTE)
	private gwLtAte := ""			//(CT2_LOTE)
	private gwCCustoDe := ""			//(CT2_CCC OU CT2_CCD)
	private gwCCustoAte := ""			//(CT2_CCC OU CT2_CCD)
	private gwLtAte := ""			//(CT2_LOTE)

	Private cLocFile    := ""

	private TipoConta := 0 // 1- Devedora , 2- Credora

	validPergunta(cPerg)
	if !Pergunte(cPerg,.T.)
		return
	endif

	//Carregar parametros
	FilialDe 	:= MV_PAR01
	FilialAte 	:= MV_PAR02
	DataDe 		:= MV_PAR03
	DataAte 	:= MV_PAR04
	ContaDe 	:= MV_PAR05
	ContaAte 	:= MV_PAR06
	//	ImpConta 	:= MV_PAR07
	gwMoeda 	:= MV_PAR07
	gwTpSld 	:= MV_PAR08
	gwLtDe 		:= MV_PAR09
	gwLtAte 	:= MV_PAR10
	gwCCustoDe  := MV_PAR11
	gwCCustoAte := MV_PAR12
	cLocFile 	:= MV_PAR13

	Processa( {|| ImpRel() }, "Aguarde...", "Gerando planilha eletrônica com as informações...",.F.)

	//oReport := geraCab()

return

Static Function ImpRel()
	Local oFWMSExcel := FWMSExcel():New()
	Local oMsExcel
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
	Local aHeadAna :={}
	Local aHeadSint :={}
	Local aColsAna :={}
	//Local aColsSint :={}
	Local lRet := .T.
	Local cNome := "Razao Contabil" +".xls"
	local cEoL := chr(13)+chr(10)
	Local cWSAna := "Razao Contabil "
	Local cTableAna     := "Razao Contabil "+DtoC(Date())+" as "+Time()

	local TotCredit := 0
	local TotDebit 	:= 0

	private aContas := {}

	aHeadAna := {"Conta","Descricao", "Lote/Sub/Doc/Linha", "Data","Documento","Serie","Emissao","Fornecedor","Razao Social","Historico",;
	"C/ Partida", "Filial","C Custo", "Item Conta", "Cl Val", "Debito","Credito",;
	"Saldo Atual","DC"}

	lRet := fMontaContas()

	for xCount := 1 to len(aContas)


		gwSaldo := aContas[xCount][3]
		TotDebit := 0
		TotCredit := 0

		aAdd(aColsAna,{aContas[xCount][1],;
		aContas[xCount][2],;
		"Saldo Anterior",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		TRANSFORM(gwSaldo,"@E 9,999,999,999.99"),;
		IIF(TipoConta == '1', "D","C")   })

		fMontaQry()

		dbSelectArea("SINT")
		SINT->(dbGoTop())

		if SINT->(EoF())
			aAdd(aColsAna,{"Nao ha movimentos",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"" })
		endif

		ProcRegua(SINT->(Reccount()))

		While !SINT->(Eof())

			IncProc("Processando Lançamentos" )

			gwSaldo := gwSaldo + IIF(TipoConta == '1', SINT->DEBITO - SINT->CREDITO,SINT->CREDITO -SINT->DEBITO)	

			aAdd(aColsAna,{aContas[xCount][1],;
			aContas[xCount][2],;
			alltrim(SINT->CT2_LOTE) + "/" + alltrim(SINT->CT2_SBLOTE) +"/"+alltrim(SINT->CT2_DOC)+"/"+alltrim(SINT->CT2_LINHA),;
			StoD(SINT->CT2_DATA),;
			alltrim(SINT->F1_DOC),;
			alltrim(SINT->F1_SERIE),;
			alltrim(SINT->F1_EMISSAO),;
			alltrim(SINT->A2_COD),;
			alltrim(SINT->A2_NOME),;
			alltrim(SINT->CT2_HIST),;
			alltrim(SINT->PARTIDA),;
			SINT->CT2_FILORI,;
			alltrim(SINT->CCUSTO),;
			alltrim(SINT->ITEM),;
			alltrim(SINT->CLVL),;
			SINT->DEBITO,;
			SINT->CREDITO,;
			TRANSFORM(gwSaldo,"@E 9,999,999,999.99"),;
			IIF(TipoConta == '1', "D","C") })

			TotDebit += SINT->DEBITO
			TotCredit += SINT->CREDITO


			SINT->(DbSkip())

		End

		aAdd(aColsAna,{aContas[xCount][1],;
		aContas[xCount][2],;
		"TOTAL",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		"",;
		TotDebit,;
		TotCredit,;
		TRANSFORM(gwSaldo,"@E 9,999,999,999.99"),;
		IIF(TipoConta == '1', "D","C") })

	next xCount 

	If Len(aColsAna) > 0

		BEGIN SEQUENCE

			fMontaPlanilha(oFWMSExcel,cWSAna,cTableAna,aHeadAna,aColsAna)

			fMontaPlanilha(oFWMSExcel,"Parametros","Parametros",{"Parametro","Valor"},{{"Filial De",FilialDe},{"Filial Ate",FilialAte},{"Data De",DataDe},{"Data Ate",DataAte},{"Conta De",ContaDe},{"Conta Ate",ContaAte}/*,{"Imp. Conta",ImpConta}*/,{"Moeda",gwMoeda},{"Lote De",gwLtDe},{"Lote Ate",gwLtAte},{'C. de Custo De',gwCCustoDe},{'C. de Custo Ate',gwCCustoAte}})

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

			cFileTMP := ( cLocFile + cNome )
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


static function fMontaPlanilha(oFWMSExcel,cWorkSheet,cTable,aColunas,aDados)
	Local aCells
	Local lTotalize  := .F.
	Local lPicture   := .F.

	If Len(aDados) > 0

		oFWMSExcel:AddworkSheet(cWorkSheet)
		oFWMSExcel:AddTable(cWorkSheet,cTable)

		nFields := Len( aColunas )
		For nField := 1 To nFields
			cType   := "C"
			cType := ValType(aDados[1][nField])
			nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
			nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
			cColumn := aColunas[nField]
			lTotal  := .F. // ( lTotalize .and. cType == "N" )
			oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
		Next nField

		oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
		oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'

		aCells := Array(nFields)
		nRows  := Len( aDados )
		For nRow := 1 To nRows
			IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+" de "+TRANSFORM(Len(aDados),"@E 999999")+" ]    ")
			For nField := 1 To nFields
				uCell := aDados[nRow][nField]
				If Valtype(uCell) == "D" .AND. EMPTY(uCell)
					aCells[nField] := space(8)
				Else
					aCells[nField] := uCell
				Endif
			Next nField
			oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
		Next nRow
	else
		MsgInfo("Não há dados para serem impressos!","VERIFIQUE OS PARAMETROS")	
	endif

return

static function fMontaQry()
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	cQuery := "SELECT" + cEoL
	//Conta
	cQuery += "CT1.CT1_CONTA, CT1.CT1_DESC01," + cEoL

	//Key
	cQuery += "CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,"+ cEoL

	//Data
	cQuery += "CT2_DATA,"+ cEoL

	//Documento
	cQuery += "F1_DOC,"+ cEoL

	//Serie
	cQuery += "F1_SERIE,"+ cEoL

	//Emissao
	cQuery += "F1_EMISSAO,"+ cEoL

	//Cod Fornecedor
	cQuery += "A2_COD,"+ cEoL

	//Nome Fornecedor
	cQuery += "A2_NOME,"+ cEoL

	//Historico
	cQuery += "CT2_HIST,"+ cEoL

	//Conta Partida
	cQuery += "CASE"+ cEoL
	cQuery += "WHEN CT2_DEBITO = CT1_CONTA THEN CT2_CREDIT"+ cEoL
	cQuery += "WHEN CT2_CREDIT = CT1_CONTA THEN CT2_DEBITO"+ cEoL
	cQuery += "END AS PARTIDA,"+ cEoL

	//Filial
	cQuery +="CT2_FILORI,"+ cEoL

	//Centro de Custo
	cQuery +="CASE"+ cEoL
	cQuery += "WHEN CT2_DEBITO = CT1_CONTA THEN CT2_CCD"+ cEoL
	cQuery += "WHEN CT2_CREDIT = CT1_CONTA THEN CT2_CCC"+ cEoL
	cQuery += "END AS CCUSTO,"+ cEoL

	//Item Contabil
	cQuery += "CASE"+ cEoL
	cQuery += "WHEN CT2_DEBITO = CT1_CONTA THEN CT2_ITEMD"+ cEoL
	cQuery += "WHEN CT2_CREDIT = CT1_CONTA THEN CT2_ITEMC"+ cEoL
	cQuery += "END AS ITEM,"+ cEoL

	//Classe Valor
	cQuery += "CASE"+ cEoL
	cQuery += "WHEN CT2_DEBITO = CT1_CONTA THEN CT2_CLVLDB"+ cEoL
	cQuery += "WHEN CT2_CREDIT = CT1_CONTA THEN CT2_CLVLCR"+ cEoL
	cQuery += "END AS CLVL,"+ cEoL

	//Debito
	cQuery += "CASE"+ cEoL
	cQuery += "WHEN CT2_DEBITO = CT1_CONTA THEN CT2_VALOR"+ cEoL
	cQuery += "ELSE 0"+ cEoL
	cQuery += "END DEBITO,"+ cEoL

	//Credito
	cQuery += "CASE"+ cEoL
	cQuery += "WHEN CT2_CREDIT = CT1_CONTA THEN CT2_VALOR"+ cEoL
	cQuery += "ELSE 0"+ cEoL
	cQuery += "END CREDITO"+ cEoL

	cQuery += "FROM ("+ cEoL
	cQuery += "SELECT DISTINCT"+ cEoL
	cQuery += "F1_DOC,F1_SERIE,F1_EMISSAO,"+ cEoL
	cQuery += "A2_COD,A2_NOME,"+ cEoL
	cQuery += "CT2_DATA,"+ cEoL
	cQuery += "CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,"+ cEoL
	cQuery += "CT2_DC,"+ cEoL
	cQuery += "CT2_CCC,CT2_CCD,CT2_ITEMC,CT2_ITEMD,CT2_CLVLDB,CT2_CLVLCR,"+ cEoL
	cQuery += "CT2_DEBITO, CT2_CREDIT,CT2_VALOR AS CT2_VALOR,CT2_HIST, CT2_FILORI, CT2_MANUAL, CT2_LP, CT2_ORIGEM ,CT2_KEY, CT2_TPSALD,"+ cEoL
	cQuery += "CT2_FILIAL+CT2_DATA+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQIDX AS UNQ"+ cEoL
	cQuery += "FROM CT2010 "+ cEoL
	cQuery += "LEFT JOIN SF1010 ON ( SF1010.D_E_L_E_T_ <> '*' AND F1_FILIAL = SUBSTRING(CT2_KEY,1,2) AND F1_DOC = SUBSTRING(CT2_KEY,3,9) AND F1_SERIE = SUBSTRING(CT2_KEY,12,3) AND F1_FORNECE = SUBSTRING(CT2_KEY,15,6) AND F1_LOJA = SUBSTRING(CT2_KEY,21,2))"+ cEoL
	cQuery += "LEFT JOIN SA2010 ON ( SA2010.D_E_L_E_T_ <> '*' AND A2_COD = SUBSTRING(CT2_KEY,15,6) AND A2_LOJA = SUBSTRING(CT2_KEY,21,2) )"+ cEoL
	cQuery += "WHERE CT2010.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND CT2_DATA BETWEEN '"+DtoS(DataDe)+"' AND '"+DtoS(DataAte)+"'"+ cEoL
	cQuery += "AND CT2_TPSALD = '"+gwTpSld+"'"+ cEoL
	cQuery += "AND CT2_FILORI BETWEEN '"+FilialDe+"' AND '"+FilialAte+"'"+ cEoL
	cQuery += "AND CT2_LOTE BETWEEN '"+gwLtDe+"' AND '"+gwLtAte+"'"+ cEoL
	cQuery += "AND ((CT2_CCC BETWEEN '"+gwCCustoDe+"' AND '"+gwCCustoAte+"') OR (CT2_CCD BETWEEN '"+gwCCustoDe+"' AND '"+gwCCustoAte+"'))"+ cEoL
	cQuery += "AND CT2_DC IN ('1','2')"+ cEoL
	cQuery += " AND (CT2_DEBITO = '"+aContas[xCount][1]+"' OR CT2_CREDIT ='"+aContas[xCount][1]+"')" + cEoL
	cQuery += "AND CT2_MOEDLC = '"+gwMoeda+"'"+ cEoL

	cQuery += "UNION ALL" + cEoL

	cQuery += "SELECT DISTINCT"  + cEoL
	cQuery += "F1_DOC,F1_SERIE,F1_EMISSAO,"+ cEoL
	cQuery += "A2_COD,A2_NOME,"+ cEoL
	cQuery += "CT2_DATA,"+ cEoL
	cQuery += "CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,"+ cEoL
	cQuery += "CT2_DC,"+ cEoL
	cQuery += "CT2_CCC,CT2_CCD,CT2_ITEMC,CT2_ITEMD,CT2_CLVLDB,CT2_CLVLCR,"+ cEoL
	cQuery += "CT2_DEBITO, CT2_CREDIT,CT2_VALOR AS CT2_VALOR,CT2_HIST, CT2_FILORI, CT2_MANUAL, CT2_LP, CT2_ORIGEM ,CT2_KEY, CT2_TPSALD,"+ cEoL
	cQuery += "CT2_FILIAL+CT2_DATA+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQIDX AS UNQ"+ cEoL
	cQuery += "FROM CT2010"+ cEoL
	cQuery += "LEFT JOIN SF1010 ON ( SF1010.D_E_L_E_T_ <> '*' AND F1_FILIAL = SUBSTRING(CT2_KEY,1,2) AND F1_DOC = SUBSTRING(CT2_KEY,3,9) AND F1_SERIE = SUBSTRING(CT2_KEY,12,3) AND F1_FORNECE = SUBSTRING(CT2_KEY,15,6) AND F1_LOJA = SUBSTRING(CT2_KEY,21,2))"+ cEoL
	cQuery += "LEFT JOIN SA2010 ON ( SA2010.D_E_L_E_T_ <> '*' AND A2_COD = SUBSTRING(CT2_KEY,15,6) AND A2_LOJA = SUBSTRING(CT2_KEY,21,2) )"+ cEoL
	cQuery += "WHERE CT2010.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND CT2_DATA BETWEEN '"+DtoS(DataDe)+"' AND '"+DtoS(DataAte)+"'"+ cEoL
	cQuery += "AND CT2_TPSALD = '"+gwTpSld+"'"+ cEoL
	cQuery += "AND CT2_FILORI BETWEEN '"+FilialDe+"' AND '"+FilialAte+"'"+ cEoL
	cQuery += "AND CT2_LOTE BETWEEN '"+gwLtDe+"' AND '"+gwLtAte+"'"+ cEoL
	cQuery += "AND ((CT2_CCC BETWEEN '"+gwCCustoDe+"' AND '"+gwCCustoAte+"') OR (CT2_CCD BETWEEN '"+gwCCustoDe+"' AND '"+gwCCustoAte+"'))"+ cEoL
	cQuery += "AND CT2_DC = '3'"+ cEoL
	cQuery += " AND (CT2_DEBITO = '"+aContas[xCount][1]+"' OR CT2_CREDIT ='"+aContas[xCount][1]+"')" + cEoL
	cQuery += "AND CT2_MOEDLC = '"+gwMoeda+"'"+ cEoL
	cQuery += ") CT2"+ cEoL

	cQuery +="INNER JOIN "+RetSqlName("CT1")+" CT1 ON CT1.CT1_CONTA = '"+aContas[xCount][1]+"' AND CT1.D_E_L_E_T_ <> '*'"

	MemoWrite("C:\temp\CBRR06QRY.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("SINT") > 0
		SINT->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "SINT"

return


static function fMontaContas()
	local lRet := .T.
	local aArea := getArea()
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	/*DbSelectArea("CT1")
	CT1->(DbSetOrder(1)) //CT1_FILIAL, CT_N_O_, D_E_L_E_T_1_CONTA, R_E_C
	if CT1->(DbSeek(xFilial("CT1") + ContaDe),.T.)
	while CT1->(!EoF()) .AND. alltrim(CT1->CT1_CONTA) >= alltrim(ContaDe) .AND. alltrim(CT1->CT1_CONTA) <= alltrim(ContaAte) // (IIF(ImpConta == 3,.T.,IIF(ImpConta == 1,CT1->CT1_CLASSE == '1',CT1->CT1_CLASSE == '2')))
	if  CT1->CT1_CLASSE == '2'//Pegar somente analitica
	TipoConta := CT1->CT1_NORMAL
	fSaldoConta()
	endif
	CT1->(DbSkip())
	enddo
	endif
	*/

	cQuery := "SELECT CT1.CT1_CONTA,CT1.CT1_NORMAL,CT1.CT1_DESC01" + cEoL
	cQuery += "FROM CT1010 CT1" + cEoL
	cQuery += "WHERE CT1.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND CT1.CT1_CONTA BETWEEN '"+ContaDe+"' AND '"+ContaAte+"'" + cEoL
	cQuery += "AND CT1.CT1_CLASSE = '2'" + cEoL //Pegar somente analitica
	cQuery += "ORDER BY CT1.CT1_FILIAL, CT1.CT1_CONTA, CT1.R_E_C_N_O_, CT1.D_E_L_E_T_"+ cEoL 

	MemoWrite("C:\temp\CBRR06CT1.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XCT1") > 0
		XCT1->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XCT1"

	while XCT1->(!(EoF()))
		TipoConta := XCT1->CT1_NORMAL
		fSaldoConta()
		XCT1->(DbSkip())
	enddo

	if Empty(aContas)
		MsgInfo("Nao ha dados, por favor verifique os parametros","Nao ha dados (fMontaContas)")
		lRet := .F.
	endif

	restArea(aArea)
return lRet

static function fSaldoConta()
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	cQuery := "SELECT " + IIF(TipoConta == '1',"SUM(CQ1.CQ1_DEBITO) - SUM(CQ1.CQ1_CREDIT) ","SUM(CQ1.CQ1_CREDIT)- SUM(CQ1.CQ1_DEBITO)") + "AS SALDO" + cEoL
	cQuery += "FROM " +RetSqlName("CQ1")+ " CQ1" + cEoL
	cQuery += "WHERE  CQ1_CONTA = '"+XCT1->CT1_CONTA+"'" + cEoL
	cQuery += "AND CQ1_TPSALD = '"+gwTpSld+"'" + cEoL
	cQuery += " AND CQ1.CQ1_DATA < '"+DtoS(DataDe)+"'" + cEoL
	cQuery += "AND CQ1.CQ1_MOEDA = '"+gwMoeda+"'"+ cEoL

	MemoWrite("C:\temp\CBRR06SLD.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("QRYSLD") > 0
		QRYSLD->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "QRYSLD"

	if QRYSLD->(EoF())
		aAdd(aContas,{alltrim(XCT1->CT1_CONTA),alltrim(XCT1->CT1_DESC01),0}) 
		return
	else
		aAdd(aContas,{alltrim(XCT1->CT1_CONTA),alltrim(XCT1->CT1_DESC01),QRYSLD->SALDO})
		return
	endif


return 

Static Function validPergunta(cPerg)
	local aArea := getArea()
	/*
	Filial de? (CT2_FILORI)
	Filial Ate? (CT2_FILORI)
	Data Inicial? (CT2_DATA)
	Data Final? (CT2_DATA)
	Conta Inicial? (CT1_CONTA)
	Conta Final?   (CT1_CONTA)
	Imprime Contas? (Classe Conta (CT1_CLASSE) 1. sintética, 2. analítica ou 3.ambas) 
	Moeda? 
	Tipo de Saldo? ((CT2_TPSALD) Consulta padrão SLW )
	Lote de? (CT2_LOTE)
	Lote Ate? (CT2_LOTE)
	gwCCustoDe (CT2_CCC OU CT2_CCD)
	gwCCustoAte (CT2_CCC OU CT2_CCD)
	*/
	U_xPutSx1(     cPerg,"01","Filial de?","."     ,"."       ,"mv_CH1","C",TamSX3("CT2_FILORI")[1],0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"02","Filial Ate?","."     ,"."       ,"mv_CH2","C",TamSX3("CT2_FILORI")[1],0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"03","Data Inicial?","."     ,"."       ,"mv_CH3","D",TamSX3("CT2_DATA")[1],0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"04","Data Final?","."     ,"."       ,"mv_CH4","D",TamSX3("CT2_DATA")[1],0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"05","Conta Inicial?","."     ,"."       ,"mv_CH5","C",TamSX3("CT1_CONTA")[1],0,0,"G","","CT1","","","MV_PAR05","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"06","Conta Final?","."     ,"."       ,"mv_CH6","C",TamSX3("CT1_CONTA")[1],0,0,"G","","CT1","","","MV_PAR06","","","","","","","","","","","","","","","","")
	//U_xPutSx1(     cPerg,"07","Imprime Contas?","."     ,"."       ,"mv_CH7","N",1,0,1,"C","","","","","MV_PAR07","Sintetica","","","","Analitica","","","Ambas","","","","","","","","")
	U_xPutSx1(     cPerg,"07","Moeda?","."     ,"."       ,"mv_CH7","C",TamSX3("CTO_MOEDA")[1],0,0,"G","","CTO","","","MV_PAR07","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"08","Tipo de Saldo?","."     ,"."       ,"mv_CH8","C",TamSX3("CT2_TPSALD")[1],0,0,"G","","SLW","","","MV_PAR08","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"09","Lote de?","."     ,"."       ,"mv_CH9","C",TamSX3("CT2_LOTE")[1],0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"10","Lote Ate?","."     ,"."       ,"mv_CHA","C",TamSX3("CT2_LOTE")[1],0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"11","C. de Custo De?","."     ,"."       ,"mv_CHB","C",TamSX3("CTT_CUSTO")[1],0,0,"G","","CTT","","","MV_PAR11","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"12","C. de Custo Ate?","."     ,"."       ,"mv_CHC","C",TamSX3("CTT_CUSTO")[1],0,0,"G","","CTT","","","MV_PAR12","","","","","","","","","","","","","","","","")
	U_xPutSx1(     cPerg,"13","Salvar Em?","."     ,"."       ,"mv_CHD","C",50,0,0,"G","","GW_DIR","","","MV_PAR13","","","","","","","","","","","","","","","","")
	restArea(aArea)
return
