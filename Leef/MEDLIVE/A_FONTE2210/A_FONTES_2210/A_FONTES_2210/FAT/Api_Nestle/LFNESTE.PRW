#INCLUDE "TOTVS.CH"
#Include 'Protheus.ch'
#Include 'TopConn.ch'
#Include "FileIo.ch"
#INCLUDE "RESTFUL.CH"
#Include 'FWMVCDEF.ch'
#include "Protheus.ch"
#INCLUDE "tbiconn.ch"
/*
sold:  3869288
SecrectKeyDistribuidora: 198E7360-12DB-40AD-BA73-541CAD5B1270

Link Serviço
Desenvolvimento/Teste
https://apinestleselloutintegracaodev.magically.com.br/api/Importacao
https://apinestleselloutintegracaodev.magically.com.br/api/Inventario
https://apinestleselloutintegracaodev.magically.com.br/swagger/index.html
Produção
http://apinestleselloutintegracaoprod.magically.com.br/api/Importacao
http://apinestleselloutintegracaoprod.magically.com.br/api/Inventario
http://apinestleselloutintegracaoprod.magically.com.br/swagger/index.html

*/

User Function nestle
	Local aPergs	:= {}
	Local lCancel 	:= .T.
	local nX := 0
	Private aRet 	:= {}
	Private cArqLog	:= "C:\"
	Private aRetEnv := {}

	Private cAmbNest := "T"
	Private cUrlNesT	:= 'https://apinestleselloutintegracaodev.magically.com.br/api/'
	Private cUrlNesP	:= 'https://apinestleselloutintegracaoprod.magically.com.br/api/'
	Private cURLENV:= iif(cAmbNest == 'T',cUrlNesT,cUrlNesP)

	Private cCab:=''
	Private cCliF:=''
	Private cCliE:=''
	Private cVend:=''
	Private aItem:={}
	Private cMsgErr	:= ''
	Private cRetJson
	Private oExcel
	Private cArquivo:= 'C:\TEMP\SellOut.xml'
	Private wsheet  := "SellOut"
	Private ctable  := "Importação"
	Private cFilQry := ''
// Ajscli()
	Private aEscFil:={}
	aadd(aEscFil,{'0101','Matriz Vera Cruz'})
	aadd(aEscFil,{'0105','Filial São Paulo'})
	aadd(aEscFil,{'0108','Filial Paraná'})
	aadd(aEscFil,{'0109','Filial Santa Catarina'})
	//Private aEscFil:=u_zCCHFil()
	For nX := 1 To len(aEscFil)
		If !Empty( cFilQry )
			cFilQry += ", "
		Endif
		cFilQry += aEscFil[nX,1]
	Next nX
	XLFPAR()  // Cria/ Lê os parametros refentes a API da Nestle.
	// Monta Parambox
	cUrlNesP	:= 'https://apinestleselloutintegracaoprod.magically.com.br/api/'
	cUrlNesT	:= 'https://apinestleselloutintegracaodev.magically.com.br/api/'

	cURLENV:= iif(cAmbNest == 'T',cUrlNesT,cUrlNesP)
	aAdd(aPergs,{ 1, "Nota Emissao de  :" 				  	, dDataBase  , PesqPict("SD1", "D1_DTDIGIT")		, "", ""	, "", 50, .T. })
	aAdd(aPergs,{ 1, "Nota Emissao até :" 				  	, dDataBase  , PesqPict("SD1", "D1_DTDIGIT")		, "", ""	, "", 50, .T. })
	aAdd(aPergs,{ 2, "Ambiente do envio:"        	      	,	'1'        , {"1=Teste/Homologação","2=Produção"} ,122, ".T."	, .F.})
	aAdd(aPergs,{ 2, "Enviar dados de  : "				  	,	'1'        , {"1=Sell-Out","2=Inventário"} 	    ,122, ".T."	, .F.})
	aAdd(aPergs,{ 1, "Data Inventário  :"		      		, dDataBase  , PesqPict("SD1", "D1_DTDIGIT")		, "", ""	, "", 50, .T. })
	aAdd(aPergs,{ 2, "Alterar S/ Segmento:"				  	,	'1'        , {"1=Sim","2=Não"} 	    ,122, ".T."	, .F.})
	If ParamBox(aPergs , "API - Neste - Parametros de leitura dos dados ", aRet, , , , , , , , .F. , )
		cAmbNest := iif(aRet[3] == '1', 'T' , 'P')
//		nApiEnv := aRet[4]
		dDtaInv := aRet[5]
		cURLENV:= iif(cAmbNest == 'T',cUrlNesT,cUrlNesP) + iif(aRet[4] ='1' ,'Importacao','Inventario')

		if aRet[4] == '1'
			aApiHd:={"x-api-version: 1.1"}
			Processa({|| cRetJson:=Sellout()},"Gerando Json para API SellOut - Nestle ..." ,"Gerando JSON")
		elseif aRet[4] == '2'
			aApiHd:={"x-api-version: 1.0"}
			Processa({|| cRetJson:=InveNest()},"Gerando Json para API Inventario - Nestle ..." ,"Gerando JSON")
		endif
		lCancel := .F.
	EndIf
	if len(cMsgErr)>0 .and.  !lCancel
		if aRet[4] == '1'
			SetPrvt("oDlg1","oSay1","oMGet1","oBtn1","oBtn2")
			oDlg1      := MSDialog():New( 092,232,380,802,"Retorno da Operação",,,.F.,,,,,,.T.,,,.T. )
			oMGet1     := TMultiGet():New( 004,004,{|u| If(PCount()>0,cMsgErr:=u,cMsgErr)},oDlg1,268,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
			oBtn2      := TButton():New( 120,100,"Sair",oDlg1,{||oDlg1:End()},042,012,,,,.T.,,"",,,,.F. )
			oDlg1:Activate(,,,.T.)
		endif
	endif
	if  !lCancel .and. len(alltrim(cRetJson))>0
		If MsgYesNo('Pode Enviar os dados ? Ambiente = ['+ iif(cAmbNest =='T',"TESTE/HOMOLOGAÇÃO","PRODUÇÃO") +']')
			MsgRun("ENVIO NESTLÉ " + iif(aRet[4] == '1' ,"SELLOUT","INVENTARIO") + ", aguarde...","",{|| aRetEnv:= APINESTLE(cRetJson,aApiHd) })  // REtorno array com o codigo do statsu[1] e o Retorno-Body(Json)
			MsgInfo(iif(cValtoChar(aRetEnv[1]) == "200","Processo Concluido com sucesso.",cURLENV+CRLF+cvaltochar(aRetEnv[2]))+ CRLF + "Ambiente :" + iif(cAmbNest =='T',"TESTE/HOMOLOGAÇÃO","PRODUÇÃO") + CRLF + " Recurso :" + iif(aRet[4] = '1' ,'Importacao','Inventario'))
		endif
	else
	endif
Return



Static Function Sellout
	local cAjson := ''
	Private cMotivo		:= ""
	Private cTipo		:= ""
	Private cQuery		:= ""
	Private cQuantidade	:= ""
	Private cCodCliAnt	:= ""
	Private cNotaV		:=''
	Private cEndereco 	:= ""
	Private cCondPag	:= ""
	Private cCodCliRec:= ""
	Private cCFOParq:= ""
	Private lGrava	:= .T.
	Private cCfopCM	:= GetMV("MV_CFOPCM")
	Private cCfopCO	:= GetMV("MV_CFOPCO")
	Private cCfopDT	:= GetMV("MV_CFOPDT")
	Private cCfopTR	:= GetMV("MV_CFOPTR")
	Private cCfopVR	:= GetMV("MV_CFOPVR")
	Private cCfopVE	:= GetMV("MV_CFOPVE")
	cArquivo:= 'C:\TEMP\SellOut.xml'
	wsheet  := "SellOut"
	ctable  := "Importação"
	If 	(Select('TRB')) > 0
		TRB->(dbCloseArea())
	EndIf

	If !File("c:\temp")
		MKDIR("c:\temp")
	EndIf

	cQuery := " SELECT SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE,  SF2.F2_EMISSAO, SF2.F2_VALBRUT,  SF2.F2_COND,  " + CRLF
	cQuery += "        SD2.D2_COD, SD2.D2_CF, SUM(SD2.D2_QUANT) AS D2_QUANT, SD2.D2_DESCON, " + CRLF
	cQuery += "        SB1.B1_COD, SB1.B1_FABRIC, SB1.B1_MCODF, SB1.B1_EDICONV, SB1.B1_CODFAB, SB1.B1_DESC, SB1.B1_UM, SB1.B1_CONV, " + CRLF
	cQuery += "        SA1.A1_COD, 'P'+SA1.A1_PESSOA A1_PESSOA,SA1.A1_NOME ,SA1.A1_CEP, SA1.A1_CGC, SA1.A1_COMPLEM, SA1.A1_END, SA1.A1_EST, SA1.A1_LOJA, SA1.A1_MMOTCAN, SA1.A1_MUN, SA1.A1_NREDUZ, SA1.A1_PRICOM, SA1.A1_MMOTCAN, SA1.A1_SATIV1, SA1.A1_SEGNEST " + CRLF
	cQuery += " FROM " + RetSqlName("SF2") + " SF2 " + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SD2") + " SD2 ON (SD2.D2_DOC = SF2.F2_DOC AND 	SD2.D2_SERIE=SF2.F2_SERIE AND SD2.D2_CLIENTE=SF2.F2_CLIENTE AND SD2.D2_LOJA=SF2.F2_LOJA)" + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (SB1.B1_COD = SD2.D2_COD) " + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA=SF2.F2_LOJA) " + CRLF
	cQuery += " WHERE SF2.F2_EMISSAO BETWEEN " + DToS(aRet[1])  + " AND " + DToS(aRet[2]) + CRLF
	cQuery += " AND SF2.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SD2.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SA1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SB1.B1_MCODF  = " + "'" + 	  "00268"    + "' " + CRLF
	cQuery += " AND SF2.F2_FILIAL = " + "'" + xFilial("SF2") + "' " + CRLF
	cQuery += " AND SD2.D2_FILIAL = " + "'" + xFilial("SD2") + "' " + CRLF
	cQuery += " AND SB1.B1_FILIAL = " + "'" + xFilial("SB1") + "' " + CRLF
	cQuery += " AND SA1.A1_FILIAL = " + "'" + xFilial("SA1") + "' " + CRLF
	cQuery += " GROUP BY F2_CLIENTE, F2_LOJA, F2_DOC, F2_SERIE,  F2_EMISSAO, F2_VALBRUT,  F2_COND, D2_COD, D2_CF,D2_DESCON, " + CRLF
	cQuery += "        B1_COD, B1_FABRIC, B1_MCODF, B1_EDICONV, B1_CODFAB, B1_DESC, B1_UM, B1_CONV, " + CRLF
	cQuery += "        A1_COD, A1_PESSOA,A1_NOME ,A1_CEP, A1_CGC, A1_COMPLEM, A1_END, A1_EST, A1_LOJA, A1_MMOTCAN, A1_MUN, A1_NREDUZ, A1_PRICOM, A1_MMOTCAN, A1_SATIV1, A1_SEGNEST " + CRLF
	cQuery += " ORDER BY SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE" + CRLF

	MemoWrite("C:\temp\NESTLE_QRY.txt", cQuery)

	TCQUERY cQuery ALIAS "TRB" NEW
	ProcRegua(TRB->(RecCount()))
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	if TRB->(eof())
		MsgAlert("Nenhum dado foi encontrado no periodo")
		TRB->(dbCloseArea())
		return("")
	endif

	dbSelectArea("SE4")
	SE4->(dbSetOrder(1))

	dbSelectArea("SX5")
	SX5->(dbSetOrder(1))

//	cAJson:=LFJSON1()
	oExcel:=FWMsExcelEx():New()
	oExcel:AddworkSheet(wsheet)
	oExcel:AddTable(wsheet,ctable)
	oExcel:AddColumn(wsheet,ctable,"razaoSocialFaturado",1,1)  // 1
	oExcel:AddColumn(wsheet,ctable,"cnpjFaturado",1,1)  // 2
	oExcel:AddColumn(wsheet,ctable,"codCLienteFaturado",3,1)  // 3
	oExcel:AddColumn(wsheet,ctable,"segmentoClienteFaturado",3,1)  // 4
	oExcel:AddColumn(wsheet,ctable,"CFOP",3,1)  // 5
	oExcel:AddColumn(wsheet,ctable,"TipodeDocumento",3,1)  // 5
	oExcel:AddColumn(wsheet,ctable,"notaFiscal",3,1)  // 6
	oExcel:AddColumn(wsheet,ctable,"dataVenda",3,4)  // 7
	oExcel:AddColumn(wsheet,ctable,"Cod.Protheus",3,1)  // 8
	oExcel:AddColumn(wsheet,ctable,"codProdutoNestle_CodEAN",3,1)  // 9
	oExcel:AddColumn(wsheet,ctable,"nomeProduto",3,1)  // 10
	oExcel:AddColumn(wsheet,ctable,"unidade",3,1)  // 11
	oExcel:AddColumn(wsheet,ctable,"unidadeMedida",3,1)  // 12
	oExcel:AddColumn(wsheet,ctable,"fator",3,1)  // 13
	oExcel:SetCelBold(.T.)
	oExcel:SetCelFont('Arial')
	oExcel:SetCelUnderLine(.T.)
	oExcel:SetCelSizeFont(10)
	oExcel:SetCelFrColor("#FFFFFF")
	oExcel:SetCelBgColor("#008000")
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	cAJson:=LfJnsOut()
	TRB->(dbCloseArea())
	oExcel:Activate()
	oExcel:GetXMLFile(cArquivo)
	If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
		oExcel:=MsExcel():New()
		oExcel:WorkBooks:Open(cArquivo)
		oExcel:SetVisible(.T.)
		oExcel:Destroy()
	else
		MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
	EndIf
	Freeobj(oExcel)
Return(cAJson)

Static Function InveNest
	Local cAjson := ''
	Private cAliasSB1 := GetNextAlias()
	Private cMotivo		:= ""
	Private cTipo		:= ""
	Private cQuery		:= ""
	Private cQuantidade	:= ""
	Private cCodCliAnt	:= ""
	Private cNotaV		:=''
	Private cEndereco 	:= ""
	Private cCondPag	:= ""
	Private cCodCliRec:= ""
	Private cCFOParq:= ""
	Private lGrava	:= .T.
	Private cCfopCM	:= GetMV("MV_CFOPCM")
	Private cCfopCO	:= GetMV("MV_CFOPCO")
	Private cCfopDT	:= GetMV("MV_CFOPDT")
	Private cCfopTR	:= GetMV("MV_CFOPTR")
	Private cCfopVR	:= GetMV("MV_CFOPVR")
	Private cCfopVE	:= GetMV("MV_CFOPVE")

	cArquivo:= 'C:\TEMP\Inventario.xml'
	wsheet  := "Inventario"
	ctable  := "Inventario"
	/*
	If 	(Select('TRB')) > 0
		TRB->(dbCloseArea())
	EndIf
	*/
	If !File("c:\temp")
		MKDIR("c:\temp")
	EndIf
	/*	
	cOrderBy := "%"
	cOrderBy += "B1_FILIAL, B1_COD "
	cOrderBy += "%"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ WHERE - Adicional                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere   := "%"
	cWhere   += "SB1.B1_MCODF = '00268' AND SB7.B7_ESCOLHA = 'S'"
	cWhere   += "%"
	BeginSql Alias cAliasSB1
		SELECT 	SB1.B1_FILIAL, SB1.B1_COD, SB1.B1_FABRIC, SB1.B1_MCODF, SB1.B1_EDICONV, SB1.B1_CODFAB, SB1.B1_DESC, SB1.B1_UM, SB1.B1_CONV,
				SB7.B7_FILIAL, SB7.B7_COD, SB7.B7_DATA, SB7.B7_DOC, SB7.B7_ESCOLHA,	SUM(SB7.B7_QUANT) B7_QUANT
		FROM %table:SB7% SB7
		INNER JOIN %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1%
				AND SB1.B1_COD = SB7.B7_COD
				AND SB1.%NotDel%
		WHERE
			SB7.B7_FILIAL =  %xFilial:SB7%
			AND SB7.B7_DATA = %Exp:Dtos(aRet[5])%
			AND SB7.%NotDel%
			AND %Exp:cWhere%
		GROUP BY SB1.B1_FILIAL, SB1.B1_COD, SB1.B1_FABRIC, SB1.B1_MCODF, SB1.B1_EDICONV, SB1.B1_CODFAB, SB1.B1_DESC, SB1.B1_UM, SB1.B1_CONV,
				SB7.B7_FILIAL, SB7.B7_COD, SB7.B7_DATA, SB7.B7_DOC, SB7.B7_ESCOLHA
		ORDER BY %Exp:cOrderBy%
	EndSql

	MemoWrite("C:\temp\INVNESTLE_QRY.txt", cQuery)

	dbSelectArea(cAliasSB1)
	(cAliasSB1)->(dbGoTop())
	if (cAliasSB1)->(eof())
		MsgAlert("Nenhum dado foi encontrado no periodo")
		(cAliasSB1)->(dbCloseArea())
		return("")
	endif
	*/
	dbSelectArea("SE4")
	SE4->(dbSetOrder(1))
	dbSelectArea("SX5")
	SX5->(dbSetOrder(1))
	//	cAJson:=LFJSON1()
	oExcel:=FWMsExcelEx():New()
	oExcel:AddworkSheet(wsheet)
	oExcel:AddTable(wsheet,ctable)
	oExcel:AddColumn(wsheet,ctable,"Cod.Protheus",3,1)  // 8
	oExcel:AddColumn(wsheet,ctable,"codProdutoNestle_CodEAN",3,1)  // 9
	oExcel:AddColumn(wsheet,ctable,"nomeProduto",3,1)  // 10
	oExcel:AddColumn(wsheet,ctable,"unidade",3,1)  // 11
	oExcel:AddColumn(wsheet,ctable,"unidadeMedida",3,1)  // 12
	oExcel:AddColumn(wsheet,ctable,"diasDeEstoque",3,1)  // 13
	oExcel:AddColumn(wsheet,ctable,"fator",3,1)  // 13
	oExcel:SetCelBold(.T.)
	oExcel:SetCelFont('Arial')
	oExcel:SetCelUnderLine(.T.)
	oExcel:SetCelSizeFont(10)
	oExcel:SetCelFrColor("#FFFFFF")
	oExcel:SetCelBgColor("#008000")
//	dbSelectArea(cAliasSB1)
//	(cAliasSB1)->(dbGoTop())
	cAJson:=LFUJsnInv()           // ROTINA QUE ACUMULA OS DADOS
//	(cAliasSB1)->(dbCloseArea())
	oExcel:Activate()
	oExcel:GetXMLFile(cArquivo)
	If ApOleClient("MSExcel") // TESTE INTEGRACAO COM EXCEL
		oExcel:=MsExcel():New()
		oExcel:WorkBooks:Open(cArquivo)
		oExcel:SetVisible(.T.)
		oExcel:Destroy()
	else
		MSGINFO("Este computador não tem o Excel para abrir o arquivo:"+ CRLF + cArquivo)
	EndIf
	Freeobj(oExcel)
Return(cAJson)

Static Function LFUJsnInv
	local wrk
	Local aProduto := {}
	local cJson := ''
	Local aPrdDem:={}
	local lGravou := .f.
	aTbArea:=GETAREA()
	aPrdDem:=nestdem()  // Função que faz a leitura das vendas apartir do SellOut
	MemoWrite("C:\temp\NESTLE_Inve_prd.txt",varinfo("aPrdDem",aPrdDem))
	wrk := JsonObject():new()
	wrk['soldDistribuidor'] :=3869288
	wrk['secrectKeyDistribuidora'] := '198E7360-12DB-40AD-BA73-541CAD5B1270'
	wrk['periodoRef'] := left(fwtimestamp(5,ctod('01/'+strzero(month(aRet[1]),2)+'/'+str(year(aRet[1])))),10)
	wrk['grupoDistribuidor'] := 'MEDLIVE'
	wrk['nomeDistribuidor'] := 'MEDILAR'
	// SB7->(dbSetOrder(1))
	SB1->(dbSetOrder(1))
	SB1->(DbGotop())
	SB1->(DbSeek(cFilAnt))
	cCodFab:=''
	lGravou:=.f.
	nSB7Cnt  := 0

	While  !(SB1->(Eof())) .AND. SB1->B1_FILIAL == cFilAnt
		if SB1->B1_MCODF <> '00268'  // SE DIFERENTE DESTE CODIGO  (codigo do fabricante)   pula o registro (skip)
			SB1->(DbSkip())
			loop
		endif
      	If SB1->B1_ATIVO == "N" .or. SB1->B1_MSBLQL == '1'   // Se o produto na estiver ativo, pula o registro e não vai para o arquivo de envio. 
			SB1->(DbSkip())
			loop
		endif
		if cCodFab == ''
			cCodFab:=SB1->B1_CODFAB
			cB1COD:=SB1->B1_COD
			nSB7Cnt  := LFGetSaldo(SB1->B1_COD,aEscFil)
			CcodProdutoNestle_CodEAN :=int(val(SB1->B1_CODFAB))
			CnomeProduto :=alltrim(SB1->B1_DESC)
			CunidadeMedida :=SB1->B1_UM
			Cfator :=int(SB1->B1_CONV)
			lGravou := .F.
		else
			IF cCodFab == SB1->B1_CODFAB
				cB1COD += alltrim(cB1COD) + '|' + alltrim(SB1->B1_COD)
				nSB7Cnt  += LFGetSaldo(SB1->B1_COD,aEscFil)
			ELSEIF cCodFab<>SB1->B1_CODFAB
				nDeman:=0
				nPosAr:=ascan(aPrdDem, {|x| x[1] == cCodFab })
				if nPosAr > 0
					nDeman:=aPrdDem[nPosAr,2]
				endif
				Aadd(aProduto,JsonObject():new())
				nPosPr := Len(aProduto)
				aProduto[nPosPr]['codProdutoNestle_CodEAN'] :=int(val(cCodFab))
				aProduto[nPosPr]['nomeProduto'] :=CnomeProduto
				aProduto[nPosPr]['unidades'] := int(nSB7Cnt)
				aProduto[nPosPr]['unidadeMedida'] :=CunidadeMedida
				aProduto[nPosPr]['diasDeEstoque'] :=INT(iif(nDeman>0,(nDeman/30),nDeman))
				aProduto[nPosPr]['fator'] :=Cfator
				acolunas:={cB1COD,cCodFab,CnomeProduto,str(nSB7Cnt),CunidadeMedida,str(nDeman),alltrim(cvaltochar(Cfator))}
				oExcel:AddRow(wsheet,ctable,acolunas)
				cCodFab:=SB1->B1_CODFAB
				cB1COD:=SB1->B1_COD
				nSB7Cnt  := LFGetSaldo(SB1->B1_COD,aEscFil)
				CcodProdutoNestle_CodEAN :=int(val(SB1->B1_CODFAB))
				CnomeProduto :=alltrim(SB1->B1_DESC)
				CunidadeMedida :=SB1->B1_UM
				Cfator :=int(SB1->B1_CONV)
			endif
		endif
		SB1->(dbSkip())
	EndDo
	if nSB7Cnt >0
		nDeman:=0
		nPosAr:=ascan(aPrdDem, {|x| x[1] == cCodFab })
		if nPosAr > 0
			nDeman:=aPrdDem[nPosAr,2]
		endif
		Aadd(aProduto,JsonObject():new())
		nPosPr := Len(aProduto)
		aProduto[nPosPr]['codProdutoNestle_CodEAN'] :=int(val(cCodFab))
		aProduto[nPosPr]['nomeProduto'] :=CnomeProduto
		aProduto[nPosPr]['unidades'] := int(nSB7Cnt)
		aProduto[nPosPr]['unidadeMedida'] :=CunidadeMedida
		aProduto[nPosPr]['diasDeEstoque'] :=INT(iif(nDeman>0,(nDeman/30),nDeman))
		aProduto[nPosPr]['fator'] :=Cfator
		acolunas:={cB1COD,cCodFab,CnomeProduto,str(nSB7Cnt),CunidadeMedida,str(nDeman),alltrim(cvaltochar(Cfator))}
		oExcel:AddRow(wsheet,ctable,acolunas)
	endif
	wrk['produtos']:= aProduto
	cJson:=wrk:toJSON()
	MemoWrite("C:\temp\NESTLE_Inve_json.txt", cJson)
	restarea(aTbArea)
return(cJson)

Static Function LFGetSaldo(cProduto,aEscFil)
	Local nSaldo := 0 //Saldo em Estoque
	Local aArea := GetArea() //Area
	Local aAreaSB2 := SB2->(GetArea())
	Local nSaldoAtu := 0
	local cAntaFi:= cFilAnt
	local nXX := 0
	Default lAltera := .f.

	For nXX:=1 to len(aEscFil)
		cCodFil:= aEscFil[nXX,1]
//		_aParametros := {cEmpAnt,cCodFil,cProduto}
//		MsgRun("Lendo Filial: "+cCodFil+" "+ aEscFil[nXX,2],"Leitura SaldosSB2("+cProduto+")",{|| nSaldo += StartJob("U_BusSB2",GetEnvServer(),.T.,_aParametros) })  // REtorno array com o codigo do statsu[1] e o Retorno-Body(Json)
		cFilAnt := cCodFil
		SB2->( dbSetOrder(1) )
		SB2->( dbSeek(cCodFil+ cProduto ) )
		While !SB2->( Eof() ) .And. SB2->B2_FILIAL + SB2->B2_COD == cCodFil + cProduto
//			nSaldoAtu := SaldoSB2()
			nSaldoAtu := (SB2->B2_QATU - ( SB2->(B2_RESERVA+B2_QEMP+B2_QACLASS+B2_QEMPSA+B2_QEMPPRJ+B2_QTNP+B2_QNPT+B2_QEMPPRE)))
			/*
			SALDO ATUAL (B2_QATU)] - (  [RESERVAS (B2_RESERVA)] + [SOMA DE EMPENHOS NO SD4 (B2_QEMP)] 
			                          + [QTDE NÃO ENDEREÇADA (B2_QACLASS)] + [EMPENHOS DE PRÉ-REQUISIÇÃO (B2_QEMPSA)] 
			                          + [EMPENHOS DE PROJETOS (B2_QEMPPRJ)] + [SALDO DE TERCEIROS EM NOSSO PODER (B2_QTNP)] 
									  + [SALDO NOSSO EM PODER DE TERCEIROS (B2_QNPT)] - [EMPENHOS PREVISTOS (B2_QEMPPRE)  )			
			*/
			nSaldo += nSaldoAtu
		/*
		If nSaldoAtu <> SB2->B2_ECSALDO
			lAltera := .T.
			If SB2->( SoftLock("SB2") ) //Se nao conseguir travar ira provavelmente ser enviado novamente no proximo processamento.
				SB2->B2_ECSALDO := nSaldoAtu //Grava com o mesmo calculo usado na Query da MF1.
				SB2->( MsUnLock() )
			EndIf
		EndIf
		*/
			SB2->( dbSkip() )
		EndDO
	Next
	cFilAnt := cAntaFi
	IF nSaldo < 0
		nSaldo := 0
	EndIf
	RestArea(aAreaSB2)
	RestArea(aArea)
Return nSaldo


// Static Function LFGetSaldo(cProduto,aEscFil)
// 	Local nSaldo 	:= 0 //Saldo em Estoque
// 	Local aAreaB2 	:= GetArea() //Area
// 	local cCodFil 	:= ''
// 	local nXX		:= 0
// //	For nXX:=1 to len(aEscFil)
// //		cCodFil:= aEscFil[nXX,1]
// //		_aParametros := {cEmpAnt,cCodFil,cProduto}
// //		MsgRun("Lendo Filial: "+cCodFil+" "+ aEscFil[nXX,2],"Leitura SaldosSB2("+cProduto+")",{|| nSaldo += StartJob("U_BusSB2",GetEnvServer(),.T.,_aParametros) })  // REtorno array com o codigo do statsu[1] e o Retorno-Body(Json)
// 	//Next
// 	restarea(aAreaB2)
// Return(nSaldo)


User Function BusSB2(paramixb)
	Local _cEmpresa 	:= paramixb[1] // Usar o paramixb
	Local _cFilial  	:= paramixb[2]
	Local _cProduto   	:= paramixb[3]
	Local nSaldo		:= 0
   /* A maioria das funcoes que sao chamadas de Job devem usar o prepare environment */
	// Memowrit("C:\temp\ECO10.txt","Acesso o JOB")
	RpcClearEnv()
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial Modulo "COM" tables "SC7", "SB2", "SB1", "SB8", "SBF", "SB7"
	SB2->( dbSetOrder(1) )
	SB2->( dbSeek(xFilial("SB2") + _cProduto ) )
	While !SB2->( Eof() ) .And. SB2->B2_FILIAL + SB2->B2_COD == xFilial("SB2") + _cProduto
		nSaldo += SaldoSB2()
		SB2->( dbSkip() )
	EndDO
	IF nSaldo < 0
		nSaldo := 0
	EndIf
	RpcClearEnv()
Return(nSaldo)





Static Function LfJnsOut
	local wrk
	Local aClien := {}
	Local aVenda := {}
	Local aProduto := {}
	Local cCodCliAnt := ''
	local nPos:=0
	Local cTXTSEG:=''
	Local nPosvN := 0
	local cJson := ''
	Local acolunas:={}
	wrk := JsonObject():new()
	wrk['sold'] :=3869288
	wrk['secrectKeyDistribuidora'] := '198E7360-12DB-40AD-BA73-541CAD5B1270'
	wrk['periodo'] := left(fwtimestamp(5,ctod('01/'+strzero(month(aRet[1]),2)+'/'+str(year(aRet[1])))),10)
	While TRB->(!EOF())
		lGrava := .T.
		IncProc(1)
		cCodCliRec := PADL(TRB->A1_COD			, 8, "0") 					// Ajusta cod. Cli a esquerda
		cCodCliRec := PADR(AllTrim(cCodCliRec)  , 8, "0") + TRB->A1_LOJA	// Ajusta cod. Cli a direita  + Loja
		cTipo:= "  "
		cValBrut := PADL( cValToChar(TRB->F2_VALBRUT * 100),8, "0" )
		cMotivo	:= "V"
		If AllTrim(TRB->D2_CF) $ cCfopCM
			cTipo := "CM"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopCO
			cTipo := "CO"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopDT
			cTipo := "DT"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopTR
			cTipo := "TR"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopVE .or.  AllTrim(TRB->D2_CF) $ cCfopVR
			//cTipo := "VR"
			cTipo := "VE"
		Else
			If ! AllTrim(TRB->D2_CF) $ cCFOParq
				cCFOParq += AllTrim(TRB->D2_CF) + "; "
			EndIf
			lGrava := .F.
		EndIf
		If AllTrim(TRB->D2_CF) $ cCfopVE
			cMotivo	:= "V"
		Else
			cMotivo	:= "R"
		EndIf
		cTXTSEG:=ALLTRIM(TRB->A1_SEGNEST)
		if cTXTSEG == ''
			if aRet[6] = '1'
				if !(LFAJSN(TRB->A1_COD + TRB->A1_LOJA))
					lGrava := .F.
				endif
			endif
			cTXTSEG:=	ALLTRIM(POSICIONE("SA1",1,xFilial("SA1")+TRB->A1_COD + TRB->A1_LOJA,"A1_SEGNEST"))
			if  cTXTSEG == ''
				if !(TRB->F2_CLIENTE +'-' + TRB->F2_LOJA $ cMsgErr)
					cMsgErr += "Cliente "+ TRB->F2_CLIENTE +'-' + TRB->F2_LOJA+ " " +TRB->A1_NREDUZ+",  Seg. Nestle em Branco." + CRLF
				endif
				lGrava := .F.
			endif
		endif
		if lGrava
			lMesmoCli:=(cCodCliAnt == (TRB->F2_CLIENTE + TRB->F2_LOJA))
			If cCodCliAnt <> (TRB->F2_CLIENTE + TRB->F2_LOJA)
				if !(cCodCliAnt == '')
					aClien[nPos]['Vendas']:= aVenda
				endif
				cCodCliAnt := TRB->F2_CLIENTE + TRB->F2_LOJA
				cEndereco := AllTrim(TRB->A1_END)
				If !Empty(TRB->A1_COMPLEM)
					cEndereco += Space(1) + alltrim(TRB->A1_COMPLEM)
				EndIf
				cEndereco := strtran(cEndereco,'"','')
				cEndereco := AllTrim(cEndereco)
				cDesconto := cValToChar(TRB->D2_DESCON * 100)
				cDesconto := SubStr(cDesconto,1,Len(cDesconto)-2)
				cDesconto := PADL(cDesconto, 5, "0")
				If !Empty(TRB->A1_PRICOM)
					cPriCom := "V"
				Else
					cPriCom := "I"
				EndIf
				If SE4->(MsSeek(xFilial("SE4") + TRB->F2_COND ))
					If	AllTrim(SE4->E4_DESCRI) == "07 DIAS"
						cCondPag := "07D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "15 DIAS"
						cCondPag := "15D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "30 DIAS"
						cCondPag := "30D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "60 DIAS"
						cCondPag := "60D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "90 DIAS"
						cCondPag := "90D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "A VISTA"
						cCondPag := "COD"
					ElseIf AllTrim(SE4->E4_DESCRI) == "ADTO"
						cCondPag := "CIA"
					Else
						cCondPag := "CND"
					EndIf
				EndIf
				Aadd(aClien,JsonObject():new())
				nPos := Len(aClien)
				aClien[nPos]['razaoSocialFaturado'] := alltrim(TRB->A1_NOME)
				aClien[nPos]['cnpjFaturado'] :=  TRB->A1_CGC
				aClien[nPos]['codCLienteFaturado'] := cCodCliRec
				aClien[nPos]['enderecoClienteFaturado'] :=  cEndereco
				aClien[nPos]['cepFaturado'] := TRANSFORM(TRB->A1_CEP,"@R #####-###")
				aClien[nPos]['cidadeFaturado'] :=  alltrim(TRB->A1_MUN)
				aClien[nPos]['ufFaturado'] :=  TRB->A1_EST
				aClien[nPos]['tipoClienteFaturado'] := TRB->A1_PESSOA
				aClien[nPos]['segmentoClienteFaturado'] := cTXTSEG
				aVenda:={}
				lMesmoCli := .f.
			else
				lMesmoCli := .t.
			endif
			if TRB->F2_DOC <> cNotaV
				//if !(cNotaV == '')  .and. lMesmoCli
				//	cAJson+=','  // outra nota do mesmo cliente
				//endif
				Aadd(aVenda,JsonObject():new())
				nPosvN := Len(aVenda)
				cNotaV:=TRB->F2_DOC
				aVenda[nPosvN]['razaoSocialEntrega'] :=  alltrim( TRB->A1_NOME)
				aVenda[nPosvN]['cnpjEntrega']:=TRB->A1_CGC
				aVenda[nPosvN]['codClienteEntrega']:=cCodCliRec
				aVenda[nPosvN]['enderecoClienteEntrega']:=cEndereco
				aVenda[nPosvN]['cepEntrega']:=TRANSFORM(TRB->A1_CEP,"@R #####-###")
				aVenda[nPosvN]['cidadeEntrega']:=alltrim(TRB->A1_MUN)
				aVenda[nPosvN]['ufEntrega']:=TRB->A1_EST
				aVenda[nPosvN]['tipoClienteEntrega']:=TRB->A1_PESSOA
				aVenda[nPosvN]['tipoDeDocumento']:=cTipo
				aVenda[nPosvN]['segmentoClienteEntrega']:=cTXTSEG
				aVenda[nPosvN]['notaFiscal']:=cNotaV
				aVenda[nPosvN]['dataVenda']:=left(fwtimestamp(5,stod(TRB->F2_EMISSAO)),10)
				aProduto:={}
				While TRB->F2_DOC = cNotaV
					acolunas:={alltrim( TRB->A1_NOME),TRB->A1_CGC,cCodCliRec,cTXTSEG,AllTrim(TRB->D2_CF),cTipo,cNotaV,stod(TRB->F2_EMISSAO),TRB->B1_COD,TRB->B1_CODFAB,alltrim(TRB->B1_DESC),str(TRB->D2_QUANT),TRB->B1_UM,alltrim(cvaltochar(TRB->B1_CONV))}
					oExcel:AddRow(wsheet,ctable,acolunas)
					Aadd(aProduto,JsonObject():new())
					nPosPr := Len(aProduto)
					cQuantidade := cValToChar(int(TRB->D2_QUANT))
					aProduto[nPosPr]['codProdutoNestle_CodEAN'] :=int(val(TRB->B1_CODFAB))
					aProduto[nPosPr]['nomeProduto'] :=alltrim(TRB->B1_DESC)
					aProduto[nPosPr]['unidade'] := int(TRB->D2_QUANT)// cQuantidade
					aProduto[nPosPr]['unidadeMedida'] :=TRB->B1_UM//'CT'
					aProduto[nPosPr]['fator'] :=int(TRB->B1_CONV)
					TRB->(dbSkip())
				enddo
				aVenda[nPosvN]['produtos']:= aProduto
			endif
		else
			TRB->(dbSkip())
		endif
	EndDo
	aClien[nPos]['Vendas']:= aVenda
	wrk['clientes']:=aClien
	cJson:=wrk:toJSON()
	MemoWrite("C:\temp\NESTLE_json2.txt", cJson)
return(cJson)

/*
static function	LFJSON1
	cCab:='{ "sold": 3869288,'+;
		'"secrectKeyDistribuidora": "198E7360-12DB-40AD-BA73-541CAD5B1270",'+;
		'"periodo": "'+left(fwtimestamp(5,ctod('01/'+strzero(month(aRet[1]),2)+'/'+str(year(aRet[1])))),10)+'",'+;
		'"clientes": ['
	cAJson:=cCab
	While TRB->(!EOF())
		lGrava := .T.
		IncProc(1)
		cCodCliRec := PADL(TRB->A1_COD			, 8, "0") 					// Ajusta cod. Cli a esquerda
		cCodCliRec := PADR(AllTrim(cCodCliRec)  , 8, "0") + TRB->A1_LOJA	// Ajusta cod. Cli a direita  + Loja
		cTipo:= "  "
		cValBrut := PADL( cValToChar(TRB->F2_VALBRUT * 100),8, "0" )
		cMotivo	:= "V"
		If AllTrim(TRB->D2_CF) $ cCfopCM
			cTipo := "CM"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopCO
			cTipo := "CO"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopDT
			cTipo := "DT"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopTR
			cTipo := "TR"
		ElseIf AllTrim(TRB->D2_CF) $ cCfopVR
			cTipo := "VR"
		Else
			If ! AllTrim(TRB->D2_CF) $ cCFOParq
				cCFOParq += AllTrim(TRB->D2_CF) + "; "
			EndIf
			lGrava := .F.
		EndIf
		If AllTrim(TRB->D2_CF) $ cCfopVE
			cMotivo	:= "V"
		Else
			cMotivo	:= "R"
		EndIf
		if ALLTRIM(TRB->A1_SEGNEST) == ''
			if !(TRB->F2_CLIENTE +'-' + TRB->F2_LOJA $ cMsgErr)
				cMsgErr += "Cliente "+ TRB->F2_CLIENTE +'-' + TRB->F2_LOJA+ ", está com Seg. Nestle em Branco." + CRLF
			endif
			lGrava := .F.
		endif
		if lGrava
			lMesmoCli:=(cCodCliAnt == (TRB->F2_CLIENTE + TRB->F2_LOJA))
			If cCodCliAnt <> (TRB->F2_CLIENTE + TRB->F2_LOJA)
				if !(cCodCliAnt == '')
					cAJson+=']'  // fecha o Vendas(aberto apos o cliente)
					cAJson+='},'  // Fecha o Cliente
				endif
				cCodCliAnt := TRB->F2_CLIENTE + TRB->F2_LOJA
				// Cria string com endereço + complemento (se existir)
				cEndereco := AllTrim(TRB->A1_END)
				If !Empty(TRB->A1_COMPLEM)
					cEndereco += Space(1) + alltrim(TRB->A1_COMPLEM)
				EndIf
				cEndereco := strtran(cEndereco,'"','')
				cEndereco := AllTrim(cEndereco)
				cDesconto := cValToChar(TRB->D2_DESCON * 100)
				cDesconto := SubStr(cDesconto,1,Len(cDesconto)-2)
				cDesconto := PADL(cDesconto, 5, "0")
				If !Empty(TRB->A1_PRICOM)
					cPriCom := "V"
				Else
					cPriCom := "I"
				EndIf
				If SE4->(MsSeek(xFilial("SE4") + TRB->F2_COND ))
					If	AllTrim(SE4->E4_DESCRI) == "07 DIAS"
						cCondPag := "07D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "15 DIAS"
						cCondPag := "15D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "30 DIAS"
						cCondPag := "30D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "60 DIAS"
						cCondPag := "60D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "90 DIAS"
						cCondPag := "90D"
					ElseIf AllTrim(SE4->E4_DESCRI) == "A VISTA"
						cCondPag := "COD"
					ElseIf AllTrim(SE4->E4_DESCRI) == "ADTO"
						cCondPag := "CIA"
					Else
						cCondPag := "CND"
					EndIf
				EndIf
				cCliF:='{'+;
					'"razaoSocialFaturado": "'+alltrim(TRB->A1_NOME)+'",'+;
					'"cnpjFaturado": "'+TRB->A1_CGC+'",'+;
					'"codCLienteFaturado": "'+cCodCliRec+'",'+;
					'"enderecoClienteFaturado": "'+cEndereco+'",'+;
					'"cepFaturado": "'+TRANSFORM(TRB->A1_CEP,"@R #####-###")+'",'+;
					'"cidadeFaturado": "'+alltrim(TRB->A1_MUN)+'",'+;
					'"ufFaturado": "'+TRB->A1_EST+'",'+;
					'"tipoClienteFaturado": "'+TRB->A1_PESSOA +'",'+;
					'"segmentoClienteFaturado": "'+ALLTRIM(TRB->A1_SEGNEST)+'",'+;
					'"vendas": ['
				cAJson+=cCliF
				lMesmoCli := .f.
			else
				lMesmoCli := .t.
			endif
			if TRB->F2_DOC <> cNotaV
				if !(cNotaV == '')  .and. lMesmoCli
					cAJson+=','  // outra nota do mesmo cliente
				endif
				cNotaV:=TRB->F2_DOC
				cVendas:='{'+;
					'"razaoSocialEntrega": "'+alltrim(TRB->A1_NOME)+'",'+;
					'"cnpjEntrega": "'+TRB->A1_CGC+'",'+;
					'"codClienteEntrega": "'+cCodCliRec+'",'+;
					'"enderecoClienteEntrega": "'+cEndereco+'",'+;
					'"cepEntrega": "'+TRANSFORM(TRB->A1_CEP,"@R #####-###")+'",'+;
					'"cidadeEntrega": "'+alltrim(TRB->A1_MUN)+'",'+;
					'"ufEntrega": "'+TRB->A1_EST+'",'+;
					'"tipoClienteEntrega": "'+TRB->A1_PESSOA+'",'+;
					'"tipoDeDocumento": "'+cTipo+'",'+;
					'"segmentoClienteEntrega": "'+ALLTRIM(TRB->A1_SEGNEST)+'",'+;
					'"notaFiscal": "'+cNotaV+'",'+;
					'"dataVenda": "'+left(fwtimestamp(5,stod(TRB->F2_EMISSAO)),10)+'",'
				cAJson+=cVendas
				cItens:='"produtos": ['
				While TRB->F2_DOC = cNotaV
					cQuantidade := cValToChar(int(TRB->D2_QUANT))
					cItens+='{'+;
						'"codProdutoNestle_CodEAN": '+alltrim(TRB->B1_CODFAB)+','+;
						'"nomeProduto": "'+alltrim(TRB->B1_DESC)+'",'+;
						'"unidade": '+cQuantidade+','+;
						'"unidadeMedida": "CT",'+;
						'"fator": 1 '+;
						'},'
					TRB->(dbSkip())
				enddo
				cItens:=left(cItens,len(cItens)-1)
				cAJson+=cItens
				cAJson+=']'  // Fecha o Produtos
				cAJson+='}'  // Fecha o venda da Nota
			endif
		else
			TRB->(dbSkip())
		endif

	EndDo
	cAJson+=']'  // Fecha o Produtos
	cAJson+='}'  // Fecha o venda da Nota
	cAJson+=']'  // fecha o Clientes (Array)
	cAJson+='}'  // Fecha o Cabeçalho.
	MemoWrite("C:\temp\NESTLE_json.txt", cAJson)
	MemoWrite("C:\Temp\CFOPnaoExistentes.txt", cCFOParq )
return(cAJson)
*/

/*
	cCab:='{ "sold": 3869288,'+;
		'"secrectKeyDistribuidora": "198E7360-12DB-40AD-BA73-541CAD5B1270",'+;
		'"periodo": "'+transform(dtos(date()),"@R9999-99-99")+'",'+;
		'"clientes": ['

	cCli:='{'+;
		'"razaoSocialFaturado": "string",'+;
		'"cnpjFaturado": "string",'+;
		'"codCLienteFaturado": "string",'+;
		'"enderecoClienteFaturado": "string",'+;
		'"cepFaturado": "string",'+;
		'"cidadeFaturado": "string",'+;
		'"ufFaturado": "string",'+;
		'"tipoClienteFaturado": "string",'+;
		'"segmentoClienteFaturado": "string",'
	'"vendas": [' +;

	cVendas:=
	'{'+;
		'"razaoSocialEntrega": "string",'+;
		'"cnpjEntrega": "string",'+;
		'"codClienteEntrega": "string",'+;
		'"enderecoClienteEntrega": "string",'+;
		'"cepEntrega": "string",'+;
		'"cidadeEntrega": "string",'+;
		'"ufEntrega": "string",'+;
		'"tipoClienteEntrega": "string",'+;
		'"tipoDeDocumento": "string",'+;
		'"segmentoClienteEntrega": "string",'+;
		'"notaFiscal": "string",'+;
		'"codCupom": "string",'+;
		'"dataVenda": "string",'+;
		'"produtos": ['+;
		aItens:=
	'{'+;
		'"codProdutoNestle_CodEAN": "string",'+;
		'"nomeProduto": "string",'+;
		'"unidade": "string",'+;
		'"unidadeMedida": "string",'+;
		'"fator": "string"'+;
		'}'+;

	']'+;
		'}'+;
		']'+;
		'}'+;
		']'+;
		'}'

              "codProdutoNestle_CodEAN": 0,
              "nomeProduto": "string",
              "unidade": 0,
              "unidadeMedida": "string",
              "fator": 0

*/


Static Function XLFPAR
	// URL API NESTLE PRODUCAO
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SF2") + "ML_URLNESP" ) )
		RecLock("SX6", .T.)
		SX6->X6_FIL 	:= xFilial("SF2")
		SX6->X6_VAR     := "ML_URLNESP"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Url API NESTLE - PRODUCAO "
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cUrlNesP
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	cUrlNesP:= iif(len(AllTrim( SuperGetMv("ML_URLNESP",.F.,"") ))>0,AllTrim( SuperGetMv("ML_URLNESP",.F.,"") ),cUrlNesP)
	// URL API NESTLE TESTE
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SF2") + "ML_URLNEST" ) )
		RecLock("SX6", .T.)
		SX6->X6_FIL 	:= xFilial("SF2")
		SX6->X6_VAR     := "ML_URLNEST"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Url API NESTLE - TESTE  "
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cUrlNesT
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	cUrlNesT:= iif(len(AllTrim( SuperGetMv("ML_URLNEST",.F.,"") ))>0,AllTrim( SuperGetMv("ML_URLNEST",.F.,"") ),cUrlNesT)
	// AMBIENTE - > "P" Produção - "T" Teste
	dbSelectArea("SX6")
	If !SX6->( DbSeek( xFilial("SF2") + "ML_AMBNES" ) )
		RecLock("SX6", .T.)
		SX6->X6_FIL 	:= xFilial("SF2")
		SX6->X6_VAR     := "ML_AMBNES"
		SX6->X6_TIPO    := "C"
		SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  := "Url API NESTLE - TESTE  "
		SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG := cAmbNest
		SX6->X6_PROPRI  := 'U'
		SX6->( MsUnlock() )
	EndIf
	cAmbNest:= iif(len(AllTrim( SuperGetMv("ML_AMBNES",.F.,"") ))>0,AllTrim( SuperGetMv("ML_AMBNES",.F.,"") ),cAmbNest)
	cURLENV := iif(cAmbNest == 'T',cUrlNesT,cUrlNesP)
return


/*/{Protheus.doc} APINESTLE
Funãõ que executa o consumo de um Serviço REST metodo POST e com arquivo Json e pode retornar Resposta.
@type function
@version   1.0
@author leef.assis
@since 01/07/2022
@param cBody, character, Jdon promto
@param aHeaAdd, array, Header de passagem.
@return variant, Retorna uma array com status e o jSon de Resposta.
/*/
Static Function APINESTLE(cBody,aHeadAdd)
	local aHeadStr:={}
	Local nTimeOut := 1800
	//Local cHeaderRet :=  ''
	local cHeadRet  :=''
	Local cError := ""
	Local cResponse := ""
	default aHeadAdd := {}
	cBody:=encodeutf8(cBody)
	aHeadStr := aHeadAdd
	AAdd(aHeadStr, "Content-Type: application/json-patch+json")
	//aadd(aHeadStr,"accept: application/json")
/*	
	curl -X POST "https://apinestleselloutintegracaoprod.magically.com.br/api/Inventario" 
	-H "accept: application/json" 
	-H "x-api-version: 1.0" 
	-H "Content-Type: application/json-patch+json" 
	-d "{ \"secrectKeyDistribuidora\": \"string\", \"soldDistribuidor\": 0, \"grupoDistribuidor\": \"string\", \"nomeDistribuidor\": \"string\", \"periodoRef\": \"2022-11-04T20:54:48.713Z\", \"produtos\": [ { \"codProdutoNestle_CodEAN\": 0, \"nomeProduto\": \"string\", \"unidades\": 0, \"unidadeMedida\": \"string\", \"diasDeEstoque\": 0, \"fator\": 0 } ]}"
*/	

aHeadOut:=aHeadStr
//aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
//aadd(aHeadOut,'Content-Type: application/x-www-form-urlencoded')
cResponse := HttpPost(cURLENV,,cBody,nTimeOut,aHeadOut,@cHeadRet)

	//cResponse := HTTPQuote( cURLENV, "POST",,cBody,nTimeOut,aHeadStr,@cHeaderRet)
	cResponse := decodeutf8(cResponse)
	sleep(1500)
	nStatus := HTTPGetStatus(@cError)
	MemoWrite("C:\temp\envio.txt", "Status Retorno :"+cvaltochar(nStatus) + CRLF + cResponse)
	if nStatus >= 200 .And. nStatus <= 299
		if Empty(cResponse)
			MsgInfo(nStatus)
		else
			MsgInfo(cResponse + CRLF + "Ambiente :" + cAmbNest)
		endif
		_cPara:=UsrRetMail(__cUserID)
		_cBCC:="ti@medlive.com.br;assis@leef.com.br"
		if empty(_cPara)
			_cPara:="ti@medlive.com.br"
			_cBCC:="assis@leef.com.br;jstuelp@medlive.com.br"
		endif
		_cCc :=''
		_cTitulo:="ENVIO VENDAS NESTLÉ VIA API  "
		_cMsg:="<html><body>"
		_cMsg+="<table><tr><td>?"
		_cMsg+="#################################################################################### </br></br>"
		_cMsg+="</tr></td>"
		_cMsg+="<tr><td>"
		_cMsg+="# "+cResponse+" # </br></br>"
		_cMsg+="</tr></td>"
		_cMsg+="<tr><td>"
		_cMsg+="# Ambiente : " + cAmbNest +" # </br></br>"
		_cMsg+="</tr></td>"
		_cMsg+="<tr><td>"
		_cMsg+="#################################################################################### </br></br> "
		_cMsg+="</tr></td>"
		_cMsg+='</table>'
		_cMsg+='</body>'
		_cMsg+='</html>'
		_aAnexo:={}
		if aRet[4] == '1'
			cNomArq:='\temp\NestleSellout_'+fwtimestamp(1)+'.txt'
			cArqXml := '\TEMP\SellOut.xml'
			__CopyFile("C:\temp\NESTLE_json2.txt", cNomArq)
			__CopyFile('C:\TEMP\SellOut.xml',cArqXml)

		else
			cNomArq:='\temp\NestleInvetario_'+fwtimestamp(1)+'.txt'
			cArqXml := '\TEMP\Inventario.xml'
			__CopyFile("C:\temp\NESTLE_Inve.txt", cNomArq)
			__CopyFile('C:\TEMP\Inventario.xml', cArqXml)

		endif
		aAdd(_aAnexo, cNomArq )
		aAdd(_aAnexo, cArqXml )
		U_FBEMAIL(_cPara, _cCc, _cBCC, _cTitulo, _aAnexo, _cMsg, .F.)
	else
		MsgStop("URL="+cURLENV+CRLF+cError+ CRLF + "Ambiente :" + cAmbNest)
	endif
return({nStatus,cResponse})

static function Ajscli
	Local nGetNo:= nOR( GETF_LOCALHARD , GETF_MULTISELECT )
	Local pArq    := CGETFILE( 'Arquivos Csv|*.csv*' , 'Arquivos', 0, 'C:\', .F.,nGetNo ,.T., .T. )
	Local aDados  := {}
	Local cLinha  := ""
	Local nRegAtu := 0
	Private aErro := {}
	If !File(pArq)
		MsgStop("O arquivo "+ pArq + " não foi encontrado. A importação será abortada!","[FB902FAT] - ATENCAO")
		Return
	EndIf
	FT_FUSE(pArq)
	nTotReg := FT_FLASTREC()
	FT_FGOTOP()
	While !FT_FEOF()
		nRegAtu++
		if nRegAtu > 1
			cLinha := FT_FREADLN()
			aDados := Separa(cLinha,";",.T.)
			DbSelectArea("SA1")
			DbSetOrder(3)
			IF SA1->(MsSeek(xFilial("SA1") + PADR(aDados[1], 14)))
				Reclock("SA1",.F.)
				SA1->A1_SEGNEST := aDados[2]
				MsUnlock()
			endif
		EndIf
		FT_FSKIP()
	EndDo
	FT_FUSE()
	MsgInfo("Atualizacao concluida.")
Return


Static Function nestdem
	Local aProdInv 	:={}
	Local cQuery 	:=''
	dInic:=(ctod('01/'+strzero(month(aRet[1]),2)+'/'+str(year(aRet[1]))) - 31 )
	dFimc:=(ctod('01/'+strzero(month(aRet[1]),2)+'/'+str(year(aRet[1]))) - 1 )
	cQuery := " SELECT SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE,  SF2.F2_EMISSAO, SF2.F2_VALBRUT,  SF2.F2_COND, SD2.D2_COD, " + CRLF
	cQuery += "        SD2.D2_CF, SUM(SD2.D2_QUANT) D2_QUANT, SD2.D2_DESCON, " + CRLF
	cQuery += "        SD2.D2_CF, SUM(SD2.D2_QUANT) D2_QUANT, SD2.D2_DESCON, " + CRLF
	cQuery += "        SB1.B1_COD, SB1.B1_FABRIC, SB1.B1_MCODF, SB1.B1_EDICONV, SB1.B1_CODFAB, SB1.B1_DESC, SB1.B1_UM, SB1.B1_CONV, " + CRLF
	cQuery += "        SA1.A1_COD, 'P'+SA1.A1_PESSOA A1_PESSOA,SA1.A1_NOME ,SA1.A1_CEP, SA1.A1_CGC, SA1.A1_COMPLEM, SA1.A1_END, SA1.A1_EST, SA1.A1_LOJA, SA1.A1_MMOTCAN, SA1.A1_MUN, SA1.A1_NREDUZ, SA1.A1_PRICOM, SA1.A1_MMOTCAN, SA1.A1_SATIV1, SA1.A1_SEGNEST " + CRLF
	cQuery += " FROM " + RetSqlName("SF2") + " SF2 " + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SD2") + " SD2 ON (SD2.D2_DOC = SF2.F2_DOC AND 	SD2.D2_SERIE=SF2.F2_SERIE AND SD2.D2_CLIENTE=SF2.F2_CLIENTE AND SD2.D2_LOJA=SF2.F2_LOJA)" + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (SB1.B1_COD = SD2.D2_COD) " + CRLF
	cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA=SF2.F2_LOJA) " + CRLF
	cQuery += " WHERE SF2.F2_EMISSAO BETWEEN '" + DToS(dInic)  + "' AND '" + DToS(dFimc) +"'"+ CRLF
	cQuery += " AND SF2.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SD2.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SB1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SA1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += " AND SB1.B1_MCODF  = " + "'" + 	  "00268"    + "' " + CRLF

	// Incluido por Assis em 031122 as 18:00
	// ALTERADO por Assis em 041122 as 11:16
	cQuery += "  AND (SF2.F2_FILIAL  = '0101' OR  SF2.F2_FILIAL = '0105'  OR  SF2.F2_FILIAL  =  '0108' OR  SF2.F2_FILIAL  =  '0109') "
	cQuery += "  AND (SD2.D2_FILIAL  = '0101' OR  SD2.D2_FILIAL = '0105'  OR  SD2.D2_FILIAL  =  '0108' OR  SD2.D2_FILIAL  =  '0109') "
	cQuery += "  AND (SB1.B1_FILIAL  = '0101' OR  SB1.B1_FILIAL = '0105'  OR  SB1.B1_FILIAL  =  '0108' OR  SB1.B1_FILIAL  =  '0109') "
//	cQuery += " AND SF2.F2_FILIAL  IN ('"+cFilQry+"')" + CRLF
//	cQuery += " AND SD2.D2_FILIAL  IN ('"+cFilQry+"')" + CRLF
//	cQuery += " AND SB1.B1_FILIAL  IN ('"+cFilQry+"')" + CRLF
	cQuery += " AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' " + CRLF

	// Comentando por Assis em 031122 as 18:00
//	cQuery += " AND SF2.F2_FILIAL = " + "'" + xFilial("SF2") + "' " + CRLF
//	cQuery += " AND SD2.D2_FILIAL = " + "'" + xFilial("SD2") + "' " + CRLF
//	cQuery += " AND SB1.B1_FILIAL = " + "'" + xFilial("SB1") + "' " + CRLF
//	cQuery += " AND SA1.A1_FILIAL = " + "'" + xFilial("SA1") + "' " + CRLF


	cQuery += " GROUP BY F2_CLIENTE, F2_LOJA, F2_DOC, F2_SERIE,  F2_EMISSAO, F2_VALBRUT,  F2_COND, D2_COD, D2_CF,D2_DESCON, " + CRLF
	cQuery += "        B1_COD, B1_FABRIC, B1_MCODF, B1_EDICONV, B1_CODFAB, B1_DESC, B1_UM, B1_CONV, " + CRLF
	cQuery += "        A1_COD, A1_PESSOA,A1_NOME ,A1_CEP, A1_CGC, A1_COMPLEM, A1_END, A1_EST, A1_LOJA, A1_MMOTCAN, A1_MUN, A1_NREDUZ, A1_PRICOM, A1_MMOTCAN, A1_SATIV1, A1_SEGNEST " + CRLF
	cQuery += " ORDER BY SD2.D2_COD" + CRLF
// cQuery += " ORDER BY SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE" + CRLF





	MemoWrite("C:\temp\NESTLE_INV_QRY.txt", cQuery)
	TCQUERY cQuery ALIAS "TRB1" NEW
	ProcRegua(TRB1->(RecCount()))
	dbSelectArea("TRB1")
	TRB1->(dbGoTop())
	if TRB1->(eof())
		TRB1->(dbCloseArea())
		return(aProdInv)
	endif
	While TRB1->(!EOF())
		lGrava:=.t.
		cCodCliRec := PADL(TRB1->A1_COD			, 8, "0") 					// Ajusta cod. Cli a esquerda
		cCodCliRec := PADR(AllTrim(cCodCliRec)  , 8, "0") + TRB1->A1_LOJA	// Ajusta cod. Cli a direita  + Loja
		cTipo:= "  "
		cValBrut := PADL( cValToChar(TRB1->F2_VALBRUT * 100),8, "0" )
		If AllTrim(TRB1->D2_CF) $ cCfopCM
			cTipo := "CM"
		ElseIf AllTrim(TRB1->D2_CF) $ cCfopCO
			cTipo := "CO"
		ElseIf AllTrim(TRB1->D2_CF) $ cCfopDT
			cTipo := "DT"
		ElseIf AllTrim(TRB1->D2_CF) $ cCfopTR
			cTipo := "TR"
		ElseIf AllTrim(TRB1->D2_CF) $ cCfopVE .or.  AllTrim(TRB1->D2_CF) $ cCfopVR
			cTipo := "VE"
		Else
			If ! AllTrim(TRB1->D2_CF) $ cCFOParq
				cCFOParq += AllTrim(TRB1->D2_CF) + "; "
			EndIf
			lGrava := .F.
		EndIf
		if ALLTRIM(TRB1->A1_SEGNEST) == ''
			if aRet[6] = '1'
				if !(LFAJSN(TRB1->A1_COD + TRB1->A1_LOJA))
					lGrava := .F.
				endif
			else
				lGrava := .F.
			endif
		endif
		if lGrava
			if TRB1->F2_DOC <> cNotaV
				cNotaV:=TRB1->F2_DOC
				While TRB1->F2_DOC = cNotaV
					cProdProc := TRB1->B1_CODFAB
					nPosAr:=ascan(aProdInv, {|x| x[1] == cProdProc })
					if nPosAr == 0
						Aadd(aProdInv,{cProdProc, int(TRB1->D2_QUANT) })
					else
						IF cTipo == "DT"
							aProdInv[nPosAr,2] := aProdInv[nPosAr,2] - int(TRB1->D2_QUANT)
						elseif cTipo == "VE" .or. cTipo == "CM" .or.  cTipo == "CO"
							aProdInv[nPosAr,2] := aProdInv[nPosAr,2] + int(TRB1->D2_QUANT)
						endif
					endif
					TRB1->(dbSkip())
				enddo
			endif
		else
			TRB1->(dbSkip())
		endif
	EndDo
	TRB1->(dbCloseArea())
Return(aProdInv)

static Function LFAJSN(cCodCloj)
	Local aSeg :={}
	Local lConf := .F.
	Local nSegCBOX
	local nPos := 1
	Local aAreJDN := getarea()
	aadd(aSeg , "                                      ")
	aadd(aSeg , "Licitação - Secretarias e Prefeituras ")
	aadd(aSeg , "Licitação - Hospitais                 ")
	aadd(aSeg , "Cotação - Hospitais                   ")
	aadd(aSeg , "Concessionárias                       ")
	aadd(aSeg , "Filantrópico                          ")
	aadd(aSeg , "OSS                                   ")
	aadd(aSeg , "Rede Verticalizada                    ")
	aadd(aSeg , "Rede não Verticalizada                ")
	aadd(aSeg , "Hospital Independente                 ")
	aadd(aSeg , "Associações / ONG                     ")
	aadd(aSeg , "Consultórios / Clínicas/Ambulatórios  ")
	aadd(aSeg , "Home Care                             ")
	aadd(aSeg , "Operadora de Saúde                    ")
	aadd(aSeg , "Distribuidor / Operador Logístico     ")
	aadd(aSeg , "Residencial para Idosos - RID/ ILPI   ")
	aadd(aSeg , "Unidade de Transição Hospitalar - UTH ")
	aadd(aSeg , "Unidade de Cuidados Prolongados - UCP ")
	aadd(aSeg , "Farmácias / Drogarias                 ")
	aadd(aSeg , "PDV Cirúrgicas                        ")
	aadd(aSeg , "PDV Saudável / Suplementos            ")
	aadd(aSeg , "Empório                               ")
	aadd(aSeg , "Compra em Venda Balcão                ")
	aadd(aSeg , "E-commerce                            ")
	aadd(aSeg , "NAV                                   ")

	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSegCBOX","oBtn1")
	SA1->(DbSetOrder(1))
	SA1->(MsSeek(xFilial("SA1") + cCodCloj ))

	oDlg1      := MSDialog():New( 137,216,286,621,"Medlive - Cliente Sem o Segmento Nestlé",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Cliente  :" + alltrim(SA1->A1_NOME)},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,290,008)
	oSay2      := TSay():New( 016,004,{||"Cnpj     :" + alltrim(SA1->A1_CGC) },oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,250,008)
	oSay3      := TSay():New( 032,004,{||"Segmento :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSegCBOX   := TComboBox():New( 032,040,{|u| If(PCount() > 0, nSegCBOX:=u,nSegCBOX)},aSeg  ,144,010,oDlg1 ,, ,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nSegCBOX)
	oBtn1      := TButton():New( 052,004,"Confirma",oDlg1,{|| (lConf := .T.,nPoS:=oSegCBOX:nAt, oDlg1:End())  },037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 052,048,"Sair",oDlg1,{|| (lConf := .F.,nPos:=1, oDlg1:End())  },037,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
	if len(alltrim(aSeg[nPos])) == 0
		lConf:= .F.
	endif
	IF lConf
		SA1->(MsSeek(xFilial("SA1") +cCodCloj ))
		if Reclock("SA1",.F.)
			SA1->A1_SEGNEST := alltrim(aSeg[nPos])
			MsUnlock()
		endif
	endif
	restarea(aAreJDN)
return(lConf)

//  "01044 01"  limpar SA1->A1_SEGNEST := ''

User Function zCCHFil()
	Local aRetFil := {}
	Local n    := 0
	Local cRet := ''
	Local lCheckUser := .F. // - Exibe apenas as filiais que o usuário possui acesso. Default: .T.
	Local lAllEmp    := .T. // - Exibe todas as empresas do grupo ou apenas unidade de negócio e filiais da empresa logada. Default: .F.
	Local lOnlySelect := .T. // - Indica se o retorno da função irá considerar todos registros
	aRetFil := FwListBranches(lCheckUser,lAllEmp,lOnlySelect,{'FLAG','SM0_EMPRESA','SM0_CODFIL','SM0_NOMRED','SM0_CGC'})
	For n := 1 To Len(aRetFil)
		cRet += 'Empresa : '+aRetFil[n][2]+CRLF
		cRet += 'Filial  : '+aRetFil[n][3]+CRLF
		cRet += 'Nome Red: '+aRetFil[n][4]+CRLF
		cRet += 'CNPJ    : '+aRetFil[n][5]+CRLF
	Next
	//MsgInfo(cRet)
Return ( aRetFil )


