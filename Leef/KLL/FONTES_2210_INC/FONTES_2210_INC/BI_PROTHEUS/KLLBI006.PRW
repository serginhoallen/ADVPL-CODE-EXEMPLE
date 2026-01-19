#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLBI006
Spend V3 - Dados Brutos por erro do Logix - não comporta extração de dados

@type function
@author Rafael Scheibler
@since 13/08/2021
@version P12.1.25

/*/

User function KLLBI006()

	//Local dDataRef    := CTOD("")
	


	Local aTamSX3     := {}

	Private aParamBox := {}
	Private aRet      := {}
	Private dDataIni  := STOD(SPACE(8))
	Private dDataFim  := dDatabase
	Private cProdDe   := ""
	Private cProdAte  := ""

	Private nTotalReg := 0
	Private aDados    := {}
	Private cMailAdd  := ""

	aTamSX3  := TamSX3("B1_COD")
	cProdDe  := SPACE(aTamSX3[1])
	cProdAte := SPACE(aTamSX3[1]) //REPLICATE("Z",aTamSX3[1])


	aAdd(aParamBox,{1,"Data De "   , dDataIni,"@R 99/99/9999",'NAOVAZIO()',""   ,"",50,.F.        }) //1
	aAdd(aParamBox,{1,"Data Até"   , dDataFim,"@R 99/99/9999",'NAOVAZIO()',""   ,"",50,.F.        }) //2
	aAdd(aParamBox,{1,"Do Produto" , cProdDe ,""         ,""               ,"SB1","",50,.F.        }) //3
	aAdd(aParamBox,{1,"Até Produto", cProdAte,""         ,""               ,"SB1","",50,.F.        }) //4

	If !ParamBox( aParamBox, "SPEND - Ano Referência", @aRet,,,,,,,"KLLBI006",.T.,.T. )
		Return
	EndIf

	Processa({|| xProcSpe()}, "Carregando dados ... " )

Return

//Processamento 
Static Function xProcSpe()

    //local cBanco := Alltrim(Upper(TCGetDb()))
	Local cquery := ""
	local cBanco := Alltrim(Upper(TCGetDb()))
	Private cAlias  := GetNextAlias()

	dDataIni := aRet[1]
	dDataFim := aRet[2]
	cProdDe  := aRet[3]
	cProdAte := aRet[4]


	cQuery := "SELECT DISTINCT D1_PEDIDO, D1_COD, B1_DESC, B1_TIPO, D1_UM, D1_FORNECE, "
	cQuery += "SA2.A2_NOME, "
	cQuery += "CASE "
	cQuery += "   WHEN SA2.A2_EST = 'EX' THEN 'IMPORTADO' "
	cQuery += "   ELSE 'NACIONAL' "
	cQuery += "END AS NACIONALIDADE, "

	cQuery += "D1_DTDIGIT, "
	//-------------------------
	//cQuery += "NVL(C7_USER, '      ')   AS COMPRADOR, "
	cQuery += "COALESCE(C7_USER, '      ')   AS COMPRADOR, " // ch 68049 - leef - machado
	//-------------------------
	cQuery += "D1_QUANT,D1_VUNIT,D1_TOTAL,D1_IPI AS IPI,D1_PICM AS ICMS,D1_ALQIMP5 AS COFINS,D1_ALQIMP6 AS PIS,B1_POSIPI AS NCM, "
	cQuery += "F1_COND AS COND,D1_TES,SF4.F4_TEXTO,D1_DOC AS NOTA_FISCAL,D1_ITEM AS ITEM "

	cQuery += "FROM "+RetSqlName("SD1")+" SD1 "

	cQuery += "LEFT OUTER JOIN "+RetSqlName("SC7")+" SC7 ON SC7.C7_NUM = SD1.D1_PEDIDO AND  SC7.C7_ITEM = SD1.D1_ITEMPC  "
	cQuery += "LEFT OUTER JOIN "+RetSqlName("SA2")+" SA2 ON SD1.D1_FORNECE = SA2.A2_COD AND SD1.D1_LOJA = SA2.A2_LOJA  "
	cQuery += "LEFT OUTER JOIN "+RetSqlName("SB1")+" SB1 ON SD1.D1_COD = SB1.B1_COD "
	cQuery += "LEFT OUTER JOIN "+RetSqlName("SF4")+" SF4 ON SD1.D1_TES = SF4.F4_CODIGO "
	cQuery += "LEFT OUTER JOIN "+RetSqlName("SF1")+" SF1 ON SD1.D1_FILIAL = SF1.F1_FILIAL AND SD1.D1_SERIE = SF1.F1_SERIE AND SD1.D1_DOC = SF1.F1_DOC AND SD1.D1_TIPO = SF1.F1_TIPO AND SD1.D1_FORNECE = SF1.F1_FORNECE "

	cQuery += "WHERE "
	if cBanco=='ORACLE'
       cQuery += " SD1.D1_FILIAL > CHR(0) AND SF4.F4_FILIAL = '"+ xFilial("SF4")+ "' AND SB1.B1_FILIAL = '"+ xFilial("SB1")+"'"
	else   
	   cQuery += " SD1.D1_FILIAL <> '' AND SF4.F4_FILIAL = '"+ xFilial("SF4")+ "' AND SB1.B1_FILIAL = '"+ xFilial("SB1")+"'"
	endif   
    cQuery += " AND SD1.D_E_L_E_T_ <> '*' AND SA2.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' AND SF4.D_E_L_E_T_ <> '*' AND SF1.D_E_L_E_T_ <> '*'  "
	cQuery += "AND SD1.D1_DTDIGIT >=  '"+ DTOS(dDataIni) +"' AND  SD1.D1_DTDIGIT <= '"+ DTOS(dDataFim) +"'"
	If !Empty(cProdDe+cProdAte)
		cQuery += "AND SD1.D1_COD >=  '"+ cProdDe +"' AND  SD1.D1_COD <= '"+ cProdAte +"'"
	Endif
	cQuery += "AND D1_TES IN ( '001','002','003','004','006','007','008','013','045','046','047','048','049','050','052','053','054','058','059','060','061', "
	cQuery += "                '062','070','073','074','088','089','090','091','093','094','095','096','097','098','099','102','104','109','110','111','112', "
	cQuery += "                '113','114','116','122','124','130','134','137','149','150','151','152','153','155','157','159','160','162','174','175','176', "
	cQuery += "                '177','178','179','182','185','187','188','189','190','192','194','204','209','210','218','252','253','254','255','256','257', "
	cQuery += "                '258','259','260','262','303','307','278','279') "
	cQuery += "ORDER BY SD1.D1_DTDIGIT "

	DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )
	TcSetField((cAlias), "D1_DTDIGIT", "D", 8, 0)

	DBSelectArea(cAlias)
	(cAlias)->(DBGotop())

	nTotalReg := Contar(cAlias, "!EOF()")
	(cAlias)->(DBGoTop())
	ProcRegua(nTotalReg)

	IF !(cAlias)->(eof()) .and. nTotalReg <= 1048576
		ExpExcel()
	elseif !(cAlias)->(eof()) .and. nTotalReg > 1048576
		MsgAlert("Consulta excede o número máximo de linhas do Excel!","PROCESSO ABORTADO")
	elseif (cAlias)->(eof())
		MsgAlert("Não há dados para exibir.","A T E N Ç Ã O")
	ENDIF

	(cAlias)->(DBCloseArea())

Return


//Rotina para exportar para Excel
Static Function ExpExcel()

	Local nX          := 0
	Local cTime       := Time()

	Local cArquivo    := CriaTrab(NIL,.F.)+".xml"
	Local cPath       := GetTempPath()

	Local oExcel
	Local oExcelApp

	Private cArqAnexo := ""

	aColunas := {}
	aLocais := {}
	oBrush1 := TBrush():New(, RGB(193,205,205))

// Verifica se o Excel está instalado na máquina
	If !ApOleClient("MSExcel")
		MsgAlert("Microsoft Excel não instalado!")
		Return
	EndIf

	oExcel  := FWMSExcel():New()
	cAba    := "SPEND"
	cTabela := "SPEND " + substr(alltrim(mv_par01),5,4)

// Criação de nova aba 
	oExcel:AddworkSheet(cAba)

// Criação de tabela
	oExcel:AddTable (cAba,cTabela)

//OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR

// Criação de colunas 
	oExcel:AddColumn(cAba,cTabela,"D1_PEDIDO"   ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_COD"      ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"B1_DESC"     ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"B1_TIPO"     ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_UM"       ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_FORNECE"  ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"A2_NOME"     ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"NACIONALIDADE" ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"DIGITACAO"   ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"MES"         ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"ANO"         ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"COMPRADOR"   ,1,1,.F.)

	oExcel:AddColumn(cAba,cTabela,"D1_QUANT"    ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_VUNIT"    ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_TOTAL"    ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"IPI"         ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"ICMS"        ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"COFINS"      ,3,2,.F.)
	oExcel:AddColumn(cAba,cTabela,"PIS"         ,3,2,.F.)

	oExcel:AddColumn(cAba,cTabela,"NCM"         ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"COND"        ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"D1_TES"      ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"F4_TEXTO"    ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"NOTA_FISCAL" ,1,1,.F.)
	oExcel:AddColumn(cAba,cTabela,"ITEM"        ,1,1,.F.)

	DBSelectArea(cAlias)
	(cAlias)->(DBGotop())

	nCount := 0

	While (cAlias)->(!eof())

		nCount ++

		IncProc("Atualizando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))

		_cDia := Day2Str((cAlias)->D1_DTDIGIT)
		_cMes := Month2Str((cAlias)->D1_DTDIGIT)
		_cAno := substr(Year2Str((cAlias)->D1_DTDIGIT),3,2)

		// Criação de Linhas
		oExcel:AddRow(cAba,cTabela, { (cAlias)->D1_PEDIDO,;
			(cAlias)->D1_COD,;
			(cAlias)->B1_DESC,;
			(cAlias)->B1_TIPO,;
			(cAlias)->D1_UM,;
			(cAlias)->D1_FORNECE,;
			(cAlias)->A2_NOME,;
			(cAlias)->NACIONALIDADE,;
			_cDia+"/"+_cMes+"/"+_cAno,;
			_cMes,;
			_cAno,;
			UPPER(UsrFullName((cAlias)->COMPRADOR)),;
			(cAlias)->D1_QUANT,;
			(cAlias)->D1_VUNIT,;
			(cAlias)->D1_TOTAL,;
			(cAlias)->IPI,;
			(cAlias)->ICMS,;
			(cAlias)->COFINS,;
			(cAlias)->PIS,;
			(cAlias)->NCM,;
			(cAlias)->COND,;
			(cAlias)->D1_TES,;
			(cAlias)->F4_TEXTO,;
			(cAlias)->NOTA_FISCAL,;
			(cAlias)->ITEM})
		(cAlias)->(DBSkip())
	Enddo

	IncProc()

	//Aba 02 - Parâmetros
		cAba02 := "Parâmetros"
		cTitTabela02 := 'Parâmetros do Relatório'

		oExcel:AddworkSheet(cAba02)
		//Criando a Tabela
		oExcel:AddTable(cAba02,cTitTabela02)
		oExcel:AddColumn(cAba02,cTitTabela02,"Parâmetro",1)
		oExcel:AddColumn(cAba02,cTitTabela02,"Conteúdo",1)

		// //Criando as Linhas... Enquanto não for fim da query
		For nX := 1 TO Len(aRet)
			
			cConteudo := &("MV_PAR"+AllTrim(Strzero(nX,2)))
			DO CASE
				//CASE aParamBox[nX][1] == 2 //Combobox
				//	aCombo := aParamBox[nX][4]
				//	oExcel:AddRow(cAba02,cTitTabela02, { aParambox[nX][2],  aCombo[cConteudo] })
			CASE aParamBox[nX][1] == 2 .and. ValType("aParamBox[nx][3]") == 'D'
				oExcel:AddRow(cAba02,cTitTabela02, { aParambox[nX][2],  DTOC(cConteudo) })
			CASE aParamBox[nX][1] == 2 .and. ValType("aParamBox[nx][3]") == 'N'
				oExcel:AddRow(cAba02,cTitTabela02, { aParambox[nX][2],  STR(cConteudo) })
			OTHERWISE
				oExcel:AddRow(cAba02,cTitTabela02, { aParambox[nX][2],  cConteudo})
			END CASE
		Next nX
		oExcel:AddRow(cAba02,cTitTabela02, { "Data de Geração:",  DTOC(dDatabase) + " " + cTime })

	If !Empty(oExcel:aWorkSheet)

		oExcel:Activate()
		oExcel:GetXMLFile(cArquivo)

		CpyS2T("\SYSTEM\"+cArquivo, cPath)

		oExcelApp := MsExcel():New()
		oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
		oExcelApp:SetVisible(.T.)

	EndIf

Return
