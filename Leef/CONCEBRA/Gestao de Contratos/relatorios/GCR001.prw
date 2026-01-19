#INCLUDE 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#include 'parmtype.ch'

#DEFINE CODREDTRI "BF3119"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ GCR001       ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2020/01/07¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao¦ Relatorio do Gestao de Contratos com informacoes dos		  ¦¦¦ 
¦¦¦contratos							     							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User function GCR001
	Local aArea := getArea()
	Local oExcel:= YExcel():new()

	Local cPath := ""

	Private cPerg := "GCTR001"

	Private cFilialDe
	Private cFilialAte
	Private cContDe
	Private cContAte
	Private DtAssDe
	Private DtAssAte
	Private cForDe
	Private cForAte
	Private cSituacao

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValidPerg()

	if Pergunte("GCTR001",.T.)

		oExcel:ADDPlan("CGC - CONTROLE GERAL DE CONTRATOS",CODREDTRI)

		fRelCab(oExcel)

		cPath := MV_PAR13

		oExcel:Gravar(cPath,.T.,.T.)
	endif

	restArea(aArea)
return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fRelCab  ¦ Autor ¦ Joao Elso        	  ¦ Data ¦ 2020/01/07 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Constroi o cabecalho do relatorio							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦

AddStyles(numFmtId,fontId,fillId,borderId,xfId,aValores,aOutrosAtributos)
numFtId
0 General
1 0
2 0.00
3 #,##0
4 #,##0.00
9 0%
10 0.00%
11 0.00E+00
12 # ?/?
13 # ??/??
14 mm-dd-yy
15 d-mmm-yy
16 d-mmm
17 mmm-yy
18 h:mm AM/PM
19 h:mm:ss AM/PM
20 h:mm
21 h:mm:ss
22 m/d/yy h:mm
37 #,##0 ;(#,##0)
38 #,##0 ;[Red](#,##0)
39 #,##0.00;(#,##0.00)
40 #,##0.00;[Red](#,##0.00)
45 mm:ss
46 [h]:mm:ss
47 mmss.0
48 ##0.0E+0
49 @

166 $#,##0.00
44 - Contabil R$  #.##0,00

Alinhamento(cHorizontal,cVertical,lReduzCaber,lQuebraTexto,ntextRotation)
AddFont(nTamanho,cCorRGB,cNome,cfamily,cScheme,lNegrito,lItalico,lSublinhado,lTachado,cLocal)
Img(nID,nLinha,nColuna,nX,nY,cUnidade,nRot,nQtdPlan)
AddTamCol(nMin,nMax,nWidth,lbestFit,lcustomWidth)
*/

Static Function fRelCab(oExcel)

	local xCount := 1

	//Logomarca
	local nIDLogo
	local nCorTri		:= oExcel:CorPreenc(CODREDTRI)	//Cor Vermelha Triunfo
	local oAlinhamento	:= oExcel:Alinhamento("center","center",,.F.)
	//local BordaAll		:= oExcel:Borda("ALL")

	//Definicoes do Titulo
	local FontTitle		:= oExcel:AddFont(24,"FFFFFFFF","Calibri","2")
	local nTitleStyle	:= oExcel:AddStyles(/*numFmtId*/,FontTitle/*fontId*/,nCorTri/*fillId*/,/*BordaAll*/,/*xfId*/,{oAlinhamento})

	//Definicoes do Header
	local FontHeader 	:= oExcel:AddFont(12,"FFFFFFFF","Calibri","2")
	local nHeaderStyle  := oExcel:AddStyles(/*numFmtId*/,FontHeader/*fontId*/,nCorTri/*fillId*/,/*BordaAll*/,/*xfId*/,{oAlinhamento})

	local aHeader := {"Nº CONTRATO","DEPARTAMENTO","TIPO","SITUAÇÃO","VALOR CONTRATO","DATA DE ASSINATURA","DATA DE VIGENCIA",;
	"FIM DE VIGENCIA","OBJETO DO CONTRATO","PLANILHA","COD FORNECEDOR","RAZAO SOCIAL",;
	"CNPJ","C CUSTO","VALOR PLANILHA","VALOR MEDIDO","% PAGO", "SALDO"}


	//Definir o tamanho das colunas
	oExcel:AddTamCol(1,1,16.00) //NR CONTRATO
	oExcel:AddTamCol(2,2,18.00) //DEPARTAMENTO
	oExcel:AddTamCol(3,3,18.00) //TIPO
	oExcel:AddTamCol(4,4,15.00) //SITUACAO
	oExcel:AddTamCol(5,5,18.00) //VALOR CONTRATADO
	oExcel:AddTamCol(6,6,15.00) //DATA ASSINATURA
	oExcel:AddTamCol(7,7,15.00) //DATA DE VIGENCIA
	oExcel:AddTamCol(8,8,15.00) //FIM DE VIGENCIA
	oExcel:AddTamCol(9,9,25.00) //OBJETO DO CONTRATO

	
	//Titulo
	oExcel:Cell(1,1,"CGC CONTROLE GERAL DE CONTRATOS",,nTitleStyle)
	oExcel:mergeCells(1,1,3,18)

	//Logomarca
	nIDLogo		:= oExcel:ADDImg("\Images\ConcebraLogo.png")
	oExcel:Img(nIDLogo,1,1,274,58,"px")

	//Headers
	for xCount := 1 to len(aHeader)
		oExcel:Cell(4,xCount,aHeader[xCount],,nHeaderStyle)
	next xCount

	//Congelar linhas
	//oExcel:AddPane(4,18)

	Processa({|| U_GCR001A(oExcel)},"Aguarde...","Imprimindo",.F.)

return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPrintSection  ¦ Autor ¦ Joao Elso     ¦ Data ¦ 2020/01/07 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Imprime as secoes do relatorio   							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function GCR001A(oExcel)

	local xCount := 1
	Private aContratos := {}
	Private nLinha := 0
	
	cFilialDe	:= MV_PAR01
	cFilialAte	:= MV_PAR02
	cContDe		:= MV_PAR03
	cContAte	:= MV_PAR04
	DtAssDe		:= MV_PAR05
	DtAssAte	:= MV_PAR06
	cForDe		:= MV_PAR07
	cForAte		:= MV_PAR08
	Finalizado 	:= MV_PAR09
	DtFinDe 	:= MV_PAR10
	DtFinAte 	:= MV_PAR11
	Cancelado 	:= MV_PAR12
	//DtCanDe		:= MV_PAR14
	//DtCanAte		:= MV_PAR15

	//Carregar Contratos Vigentes
	cSituacao := '05'
	fGetContra(cSituacao)

	//Carregar Contratos Finalizados
	if Finalizado == 1
		cSituacao := '08'
		fGetContra(cSituacao)

	endif

	//Carregar Contratos Cancelados
	if Cancelado == 1
		cSituacao := '01'
		fGetContra(cSituacao)
	endif
	
	nLinha := 5
	
	ProcRegua(len(aContratos))
	
	for xCount := 1 to len(aContratos)
		IncProc() 
		fImpContrato(oExcel,aContratos[xCount])
	next xCount

return

static function fGetContra(cSituacao)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT DISTINCT " + cEoL
	cQuery += "CN9.CN9_FILIAL,"+ cEoL
	cQuery += "CN9.CN9_NUMERO,"+ cEoL
	cQuery += "CN9.CN9_REVISA,"+ cEoL
	cQuery += "CN9_SITUAC,"+ cEoL
	cQuery += "CN9.CN9_DEPART,"+ cEoL
	cQuery += "CN9.CN9_DTASSI,"+ cEoL
	cQuery += "CN9.CN9_DTINIC,"+ cEoL
	cQuery += "CN1.CN1_DESCRI,"+ cEoL
	cQuery += "CN9.CN9_CODOBJ,"+ cEoL
	cQuery += "CASE " +cEoL
	cQuery += 	"WHEN CN9.CN9_UNVIGE = '4' then 'Indeterminado'"+ cEoL
	cQuery += 	"ELSE CN9.CN9_DTFIM"+ cEoL
	cQuery += "END as DTFIM" + cEoL
	cQuery += "FROM "+RetSqlName("CN9")+" CN9" + cEoL
	cQuery += "INNER JOIN "+RetSqlName("CN1")+" CN1 ON CN1.CN1_FILIAL = CN9.CN9_FILIAL AND CN1.CN1_CODIGO = CN9.CN9_TPCTO AND CN1.D_E_L_E_T_ = CN9.D_E_L_E_T_"  + cEoL
	cQuery += "LEFT JOIN "+RetSqlName("CNC")+" CNC ON CNC.CNC_FILIAL = CN9.CN9_FILIAL AND CNC.CNC_NUMERO = CN9.CN9_NUMERO AND CNC.CNC_REVISA = CN9.CN9_REVISA AND CNC.D_E_L_E_T_ = CN9.D_E_L_E_T_" + cEoL
	cQuery += "WHERE CN9.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND CN9.CN9_ESPCTR = 1" + cEoL
	cQuery += "AND CN9.CN9_FILIAL BETWEEN '"+cFilialDe+"' AND '"+cFilialAte+"'" + cEoL
	cQuery += "AND CN9.CN9_NUMERO BETWEEN '"+cContDe+"' AND '"+cContAte+"'" + cEoL
	cQuery += "AND CN9.CN9_DTASSI BETWEEN '"+DtoS(DtAssDe)+"' AND '"+DtoS(DtAssAte)+"'"  + cEoL
	cQuery += "AND CNC.CNC_CODIGO BETWEEN '"+cForDe+"' AND '"+cForAte+"'" + cEoL
	cQuery += "AND CN9.CN9_REVATU = ''" + cEoL
	cQuery += "AND CN9.CN9_SITUAC = '"+cSituacao+"' "

	if cSituacao == '08'
		cQuery += "AND CN9.CN9_DTENCE BETWEEN '"+DtoS(DtFinDe)+"' AND '"+DtoS(DtFinAte)+"'" + cEoL
	endif

	cQuery += "ORDER BY CN9.CN9_NUMERO"
	MemoWrite("C:\temp\fGetContra.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XCN9") > 0                       
		XCN9->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XCN9" 

	
	
	while XCN9->(!Eof())
		
		cObjeto := fGetObjeto(XCN9->CN9_FILIAL,XCN9->CN9_NUMERO,XCN9->CN9_REVISA,XCN9->CN9_CODOBJ)
		aAdd(aContratos,{XCN9->CN9_FILIAL,XCN9->CN9_NUMERO,XCN9->CN9_REVISA,;
		XCN9->CN9_SITUAC,XCN9->CN9_DEPART,XCN9->CN9_DTASSI,XCN9->CN9_DTINIC,XCN9->DTFIM,XCN9->CN1_DESCRI,cObjeto})
		XCN9->(DbSkip())
	enddo

return

static function fImpContrato(oExcel,aContrato)

	/*Definicoes Excel*/
	local oAliCont:= oExcel:Alinhamento("center","center",,.F.)
	local oAliPlan	:= oExcel:Alinhamento("right","top",,.F.)
	//local BordaAll		:= oExcel:Borda("ALL")
	local nContStyle  := oExcel:AddStyles(/*numFmtId*/,/*fontId*/,/*fillId*/,/*idBorda*/,/*xfId*/,{oAliCont})
	local nPlanStyle  := oExcel:AddStyles(/*numFmtId*/,/*fontId*/,/*fillId*/,/*idBorda*/,/*xfId*/,{oAliPlan})

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	local nColCont := 1
	local PosCol := 1
	local xCount := 1
	
	local cNumFilial := aContrato[1]
	local cNumCont := aContrato[2]
	local cNumRev := aContrato[3]
	local cSituacao := aContrato[4]
	local cDepart := IIF(Empty(aContrato[5]),"Não Informado",cDepart)
	local dDtAssi := DtoC(StoD(aContrato[6]))
	local dDtInc := DtoC(StoD(aContrato[7]))
	local cDtFim := iif(aContrato[8] == "Indeterminado",aContrato[8],DtoC(StoD(aContrato[8])))
	local cTipo := aContrato[9]
	local cObjeto := aContrato[10]

	local aPlanilhas := {}

	local nTotalCont := 0

	local cCCusto := ""
	local nMedido := 0 

	DO CASE
		CASE cSituacao == '01'
		cSituacao := "Cancelado"
		CASE cSituacao == '05'
		cSituacao := "Vigente"
		CASE cSituacao == '08'
		cSituacao := "Finalizado"
	ENDCASE

	cQuery := "SELECT CNA.CNA_NUMERO, CNA.CNA_FORNEC, CNA.CNA_LJFORN, CNA.CNA_VLTOT, CNA.CNA_SALDO,SA2.A2_NOME, SA2.A2_CGC  " + cEoL
	cQuery += "FROM "+RetSqlName("CNA")+" CNA"+ cEoL
	cQuery += "INNER JOIN "+RetSqlName("SA2")+" SA2 ON SA2.A2_COD = CNA.CNA_FORNEC AND SA2.A2_LOJA = CNA.CNA_LJFORN AND SA2.D_E_L_E_T_ = CNA.D_E_L_E_T_"
	cQuery += "WHERE CNA.D_E_L_E_T_ <> '*'"
	cQuery += "AND CNA.CNA_FILIAL = '"+cNumFilial+"' AND CNA.CNA_CONTRA = '"+cNumCont+"' AND CNA.CNA_REVISA = '"+cNumRev+"'"


	MemoWrite("C:\temp\XCNA.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XCNA") > 0                       
		XCNA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XCNA" 
	if XCNA->(Eof())
	   // Alert("contrato "+cNumCont + " Revisao "+ cNumRev + "Não encontrado na Tabela CNA")
	   return
	endif   
	while XCNA->(!Eof())
		nMedido := XCNA->CNA_VLTOT - XCNA->CNA_SALDO
		
		
		nPercent := iif(XCNA->CNA_SALDO == 0,0,nMedido/XCNA->CNA_VLTOT)
		
		 
		//Buscar Centro de Custo CNB
		cCCusto := fCCust(cNumFilial,cNumCont,cNumRev,XCNA->CNA_NUMERO)
		aAdd(aPlanilhas,{XCNA->CNA_NUMERO,XCNA->CNA_FORNEC,XCNA->A2_NOME,XCNA->A2_CGC,cCCusto,TRANSFORM(XCNA->CNA_VLTOT,"@E 999,999,999.99"),TRANSFORM(nMedido,"@E 999,999,999.99"),TRANSFORM(nPercent,"@E 999,999,999.99"),TRANSFORM(XCNA->CNA_SALDO,"@E 999,999,999.99")})
		nTotalCont += XCNA->CNA_VLTOT
		XCNA->(DbSkip())
	enddo

	nTotalCont := TRANSFORM(nTotalCont,"@E 999,999,999.99")
	nMescla := len(aPlanilhas) + nLinha - 1

	aDadoCont := {cNumCont,cDepart,cTipo,cSituacao,nMedido,dDtAssi,dDtInc,cDtFim,cObjeto}

	for nColCont := 1 to len(aDadoCont)
	
		oExcel:mergeCells(nLinha,nColCont,nMescla,nColCont)
		oExcel:Cell(nLinha,nColCont,aDadoCont[nColCont],,nContStyle)
		
	next nColCont
	
	
	
	for  xCount := 1 to len(aPlanilhas)
		nColPlan := 10
		for PosCol := 1  to len(aPlanilhas[xCount])
			
			oExcel:Cell(nLinha,nColPlan,aPlanilhas[xCount][PosCol],,nPlanStyle)
			nColPlan += 1
		next PosCol
		nLinha += 1
	next xCount

return

static function fGetObjeto(cNumFilial,cNumCont,cNumRev,cCodObj)
	local cObjeto := ""

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT ''+RTRIM(SYP.YP_TEXTO) as OBJETO  FROM "+RetSqlName("SYP")+" SYP" +cEoL
	cQuery += "WHERE SYP.YP_CHAVE = '"+cCodObj+"' AND SYP.YP_CAMPO = 'CN9_CODOBJ' AND SYP.D_E_L_E_T_ <> '*'" +cEoL

	MemoWrite("C:\temp\XSYP.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSYP") > 0                       
		XSYP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSYP" 

	while XSYP->(!Eof())
		cObjeto += XSYP->OBJETO
		XSYP->(DbSkip())
	enddo

	if Empty(cObjeto)
		cObjeto := 'Não Informado'
	endif
return cObjeto

static function fCCust(cNumFilial,cNumCont,cNumRev,cNumPlani)

	local cQuery := ""
	local cEoL   := chr(13)+chr(10)
	local cCCusto := ""

	cQuery := "SELECT TOP 1 CNB.CNB_RATEIO,CNB.CNB_CC FROM CNB010 CNB" + cEoL
	cQuery += "WHERE CNB.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND CNB.CNB_FILIAL = '"+cNumFilial+"' AND CNB.CNB_CONTRA = '"+cNumCont+"' AND CNB.CNB_REVISA = '"+cNumRev+"'" + cEoL
	cQuery += "AND  CNB.CNB_NUMERO = '"+cNumPlani+"'" + cEoL
	cQuery += "ORDER BY CNB.CNB_ITEM" + cEoL

	MemoWrite("C:\temp\fCCust.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XCNB") > 0                       
		XCNB->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XCNB" 

	if XCNB->(!Eof())
		if XCNB->CNB_RATEIO == '1'
			cCCusto := 'Rateio'
		else
			cCCusto := XCNB->CNB_CC
		endif
	else
		cCCusto := 'Não Informado'
	endif

return cCCusto


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ValidPerg  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2020/01/07 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Validar as perguntas na tabela SX1						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Filial De           ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","YM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Filial Ate          ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","YM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"03","Contrato De         ?","."     ,"."       ,"mv_CH3","C",15,0,0,"G","","CN9","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"04","Contrato Ate        ?","."     ,"."       ,"mv_CH4","C",15,0,0,"G","","CN9","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"05","Data Assinatura De  ?","."     ,"."       ,"mv_CH5","D",08,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"06","Data Assinatura Ate ?","."     ,"."       ,"mv_CH6","D",08,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"07","Fornecedor De       ?","."     ,"."       ,"mv_CH7","C",06,0,0,"G","","SA2","","","MV_PAR07","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"08","Fornecedor Ate      ?","."     ,"."       ,"mv_CH8","C",06,0,0,"G","","SA2","","","MV_PAR08","","","","","","","","","","","","","","","","")

	u_xPutSx1(     cPerg,"09","Imprime Finalizados ?","."     ,"."       ,"mv_CH9","C",01,0,0,"C","","","","","MV_PAR09","Sim","","","","Não","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"10","Dt Finalização De   ?","."     ,"."       ,"mv_CHA","D",08,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"11","Dt Finalização Ate  ?","."     ,"."       ,"mv_CHB","D",08,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"12","Imprime Cancelados  ?","."     ,"."       ,"mv_CHC","C",01,0,0,"C","","","","","MV_PAR12","Sim","","","","Não","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"13","Salvar Em   		   ?","."    ,"."        ,"mv_CHD","C",50,0,0,"G","","GW_DIR","","","MV_PAR13","","","","","","","","","","","","","","","","")
	//u_xPutSx1(     cPerg,"05","Data Assinatura De  ?","."     ,"."       ,"mv_CH5","D",08,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
	//u_xPutSx1(     cPerg,"06","Data Assinatura Ate ?","."     ,"."       ,"mv_CH6","D",08,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return 
