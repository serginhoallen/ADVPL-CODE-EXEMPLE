#include "fivewin.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#include "topconn.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

/*
//Alinhamentos
#Define PAD_LEFT    0
#Define PAD_RIGHT   1
#Define PAD_CENTER  2

//Cores
#Define COR_CINZA   RGB(180, 180, 180)
#Define COR_PRETO   RGB(000, 000, 000)

//Colunas
#Define CAB_POS1    060
#Define CAB_POS2    1025
#Define CAB_POS3    1900

//Definicoes colunas Corpo
#Define COL_ITEM    0065
#Define COL_COD     0145
#Define COL_DESCR   0330
#Define COL_UM      1000
#Define COL_QUANT   1100
#Define COL_VAL     1300
#Define COL_PIPI    1500
#Define COL_VTOT    1600
#Define COL_DTENT   1800
#Define COL_CC      1950
#Define COL_SC      2050
#Define COL_DESC    0065
#Define COL_IMP1    1030
#Define COL_IMP2    1330

//Definicoes Colunas Footer
#Define COL_VAL1   0010
#Define COL_VAL2   0190
#Define COL_VAL3   0370
#Define COL_VAL4   0550
#Define COL_VAL5   0730
#Define COL_VAL6   0910
#Define COL_VAL7   1090
#Define COL_VAL8   1270
#Define COL_VAL9   1450
#Define COL_VAL10  1630
#Define COL_VAL11  1810
#Define COL_VAL12  1990

//Tamanho da pagina
#Define nPageWidth	 2300
#Define nPageHeight  3000
#Define nStartBody   0290
#Define nEndBody     2000
#Define nEndFooter   2950
*/

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ COMR03  ¦ Autor ¦João Elso      ¦ Data ¦ 2021/09/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para imprimir capa do pedido				    	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
User function COMR03()
	local aArea := getArea()

	//Alinhamentos
private  PAD_LEFT   := 0
private  PAD_RIGHT  := 1
private  PAD_CENTER:= 2

//Cores
private  COR_CINZA := RGB(180, 180, 180)
private  COR_PRETO:=  RGB(000, 000, 000)

//Colunas
private CAB_POS1  := 060
private  CAB_POS2 :=  1025
private  CAB_POS3 :=  1900

//Definicoes colunas Corpo
private  COL_ITEM  := 0065
private  COL_COD  :=  0145
private  COL_DESCR := 0330
private  COL_UM    := 1000
private COL_QUANT := 1100
private COL_VAL  :=  1300
private COL_PIPI  := 1500
private COL_VTOT  := 1600
private COL_DTENT := 1800
private COL_CC    := 1950
private COL_SC    := 2050
private COL_DESC  := 0065
private COL_IMP1  := 1030
private COL_IMP2  := 1330

//Definicoes Colunas Footer
private COL_VAL1:=  0010
private COL_VAL2:=   0190
private COL_VAL3:=  0370
private COL_VAL4:=  0550
private COL_VAL5:=  0730
private COL_VAL6:=  0910
private COL_VAL7:=  1090
private COL_VAL8:=  1270
private COL_VAL9:=  1450
private COL_VAL10:= 1630
private COL_VAL11:= 1810
private COL_VAL12:= 1990

//Tamanho da pagina
private nPageWidth	:= 2300
private nPageHeight:= 3000
private nStartBody := 0290
private nEndBody   := 2000
private nEndFooter := 2950

	Private cFileName := ""

	private EndEnt
	private CompEnt
	private BaiEnt
	private CidEnt
	private EstEnt
	private CepEnt

	private EmpNome
	private EmpCNPJ
	private EmpIE


	private EndCob
	private CompCob
	private BaiCob
	private CidCob
	private EstCob
	private CepCob


	//Informações Pedidos
	private pdFilial
	private pdNumero
	private pdFornece
	private pdLoja
	private pdDtEmi
	private pdTotal
	private nTotIpi
	private nTotIcms
	private nTotDesp
	private nTotFrete
	private nTotSeguro
	private nTotISS
	private nTotCSLL
	private nTotINSS
	private nTotIR
	private nTotPis
	private nTotCof


	private pdLiber     := .F.
	private pdEncerrado := .F.
	private pdComprador
	private pdMailCom   := AllTrim(Posicione( 'SY1' ,3,xFilial( 'SY1' )+SC7->C7_USER, 'Y1_EMAIL' ))
	private cObs
	private pdRespC
	private pdTpFrete

	//Informacoes Fornecedor
	private ForNome
	private ForCod
	private ForLoja
	private ForEnd
	private ForBairro
	private ForMun
	private ForEst
	private ForCEP
	private ForCGC
	private ForCGCF
	private ForTel
	private ForIE

	//Condicao de Pagamento
	private cCondPag

	//Objeto de Impressão
	Private oPrint

	//Fontes
	Private cNomeFont := "Arial"

	//Desconto
	Private nDescProd := 0

	//Quebra Body
	Private ItemBody    := ""
	Private lExcuteBody := .T.

	//Quebra footer
	Private nObs        := 1
	Private lExecuteObs := .T.
	Private cAllObs     := ""

	//Preencher Informacoes Pedido
	/*dbSelectArea("SC7")
	SC7->(DbGoTo(nReg))*/

	pdFilial  := SC7->C7_FILIAL
	pdNumero  := SC7->C7_NUM
	pdFornece := SC7->C7_FORNECE
	pdLoja    := SC7->C7_LOJA
	pdDtEmi   := SC7->C7_EMISSAO

	If SC7->C7_CONAPRO != "B"
		pdLiber := .T.
	EndIf

	if SC7->C7_ENCER == "E"
		pdEncerrado := .T.
	endif

	pdComprador := UsrFullName(SC7->C7_USER)


	cObs      := alltrim(SC7->C7_XOBS)
	cAllObs   := fGetObs(pdFilial,pdNumero) //Carregar toda a observacao
	pdRespC   := alltrim(SC7->C7_XRCARG)
	pdTpFrete := RetTipoFrete(SC7->C7_TPFRETE)

	//Preencher Informacoes Fornecedor
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))//A2_FILIAL, A2_NOME, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	if SA2->(DbSeek(xFilial("SE2")+pdFornece+pdLoja))
		ForNome   := SA2->A2_NOME
		ForCod    := SA2->A2_COD
		ForLoja   := SA2->A2_LOJA
		ForEnd    := SA2->A2_END
		ForBairro := SA2->A2_BAIRRO
		ForMun    := SA2->A2_MUN
		ForEst    := SA2->A2_EST
		ForCEP    := SA2->A2_CEP
		ForCGC    := SA2->A2_CGC
		ForCGCF   := Transform(SA2->A2_CGC,Iif(SA2->A2_TIPO == 'F' ,Substr(PICPES(SA2->A2_TIPO),1,17),Substr(PICPES(SA2->A2_TIPO),1,21)))
		ForTel    := "("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,15)
		ForIE     := If( cPaisLoc$"ARG|POR|EUA",space(18), SA2->A2_INSCR )
		//ForMail   := alltrim(SA2->A2_EMAIL)
	endif


	

	//Preencher Informacoes Condicao Pgmto
	SE4->(dbSetOrder(1))
	SE4->(dbSeek(xFilial("SE4")+SC7->C7_COND))

	cCondPag := SE4->E4_COND

	//Preencher informacoes Empresa
EndEnt  := SM0->M0_ENDENT
CompEnt := SM0->M0_COMPENT
BaiEnt  := SM0->M0_BAIRENT
CidEnt  := SM0->M0_CIDENT
EstEnt  := SM0->M0_ESTENT
CepEnt  := SM0->M0_CEPENT
EmpNome := SM0->M0_NOMECOM
EmpCNPJ := SM0->M0_CGC
EmpIE   := SM0->M0_INSC

EndCob  := SM0->M0_ENDCOB
CompCob := SM0->M0_COMPCOB
BaiCob  := SM0->M0_BAIRCOB
CidCob  := SM0->M0_CIDCOB
EstCob  := SM0->M0_ESTCOB
CepCob  := SM0->M0_CEPCOB



oPrint := fDefReport()

//verifica se foi pressionado OK
if oPrint:nModalResult == 1
	while lExcuteBody .or. lExecuteObs
		//Imprime o cabeçalho
		fPrintCab()
		
		//Imprime Corpo
		fPrintBody()


		//Imprime rodape
		fPrintFooter()
		lExcuteBody := .F.
		lExecuteObs := .F.
	enddo

	oPrint:Print()
endif

restArea(aArea)
return

static function fDefReport()


	//local cPathInServer := "\pedidos\"

	local lAdjustToLegacy := .T.
	local lDisableSetup  := .F.
	local lTReport := .F.
	local cPrinter := ""
	local lServer := .F.
	local cFiltro := ''

	//cCaminho := GetTempPath()


	cFileName := "capa pedido " + pdNumero + "-" + pdFilial + "_" + DTOS(ddatabase) +"_" + replace(time(),":","") + ".pdf"
	//FWMsPrinter(): New ( < cFilePrintert >, [ nDevice], [ lAdjustToLegacy],
	//[ cPathInServer], [ lDisabeSetup ], [ lTReport], [ @oPrintSetup],
	//[ cPrinter], [ lServer], [ lPDFAsPNG], [ lRaw], [ lViewPDF], [ nQtdCopy] )
	oPrint := FWMSPrinter():New(cFileName, IMP_PDF, lAdjustToLegacy, /*cPathInServer*/,;
		lDisableSetup,lTReport,,cPrinter,lServer)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(10,10,10,10) // nEsquerda, nSuperior, nDireita, nInferior

	//Preencher Informacoes Fiscais
	
	R110FIniPC(pdNumero,,,cFiltro)

	//oPrint:cPathPDF := cCaminho
return oPrint

static function fPrintCab()
	Local nLinCab  := 060
	Local cTexto   := ""
	local nTexto := 0
	//Diretorio Logo
	local DirLogo := "\system\lgrl01.bmp"
	//Configuracoes de tamanho
	local oFontCab  := TFont():New(cNomeFont, , -08,, .T.)
	local oFontCab2  := TFont():New(cNomeFont, , -10,, .T.)
	local nDifCab   := 030

	//Iniciando Página
	oPrint:StartPage()
	//Cabeçalho
	//Box Dados Empresa
	oPrint:Box( 060, 050, 270, 1000, "-4")

	//Logo Marca
	oPrint:SayBitmap(065, 055, DirLogo,320,88)

	nLinCab := 150

	cTexto := "Empresa: "+alltrim(EmpNome)
	nTexto := len(cTexto)
	oPrint:SayAlign(nLinCab, CAB_POS1, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Endereço: "+alltrim(EndEnt)+ ", " + alltrim(CompEnt)
	oPrint:SayAlign(nLinCab, CAB_POS1, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "CEP: "+alltrim(transform(CepEnt,"@R 99.999-999"))+"   Cidade: "+alltrim(CidEnt)
	cTexto +="   UF: "+alltrim(EstEnt)
	oPrint:SayAlign(nLinCab, CAB_POS1, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "CNPJ: "+alltrim(transform(EmpCNPJ,"@R 99.999.999/9999-99"))+"   IE: "+alltrim(EmpIE)
	oPrint:SayAlign(nLinCab, CAB_POS1, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	//Box Dados Pedido

	oPrint:Box( 060 , 1010,  270 , nPageWidth-055,"-4")

	//reset da linha para comecar segunda coluna
	nLinCab := 065
	cTexto := "PEDIDO DE COMPRAS: "+alltrim(pdNumero) +"/"+ alltrim(pdFilial)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Razão Social: "+alltrim(ForNome) //+"   Codigo: "+ alltrim(ForCod) +"   Loja: "+alltrim(ForLoja)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Codigo: "+ alltrim(ForCod) +"   Loja: "+alltrim(ForLoja)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Endereço: "+alltrim(ForEnd)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Bairro: "+ alltrim(ForBairro) +"   Municipio: "+alltrim(ForMun) +"   Estado: "+ alltrim(ForEst)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab


	cTexto := "CNPJ/CPF: "+alltrim(ForCGCF) +"   IE: "+ alltrim(ForIE)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Telefone "+alltrim(ForTel)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab


	//reset da linha para comecar terceira coluna
	nLinCab := 065

	cTexto := "Data Emissão: "+DtoC(pdDtEmi)
	oPrint:SayAlign(nLinCab, CAB_POS3, cTexto, oFontCab2, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Total: "+ alltrim(TransForm(pdTotal,"@E 99,999,999,999.99"))
	oPrint:SayAlign(nLinCab, CAB_POS3, cTexto, oFontCab2, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	//Aprovacao
	if pdLiber
		cTexto := "PEDIDO APROVADO"
	else
		cTexto := "PEDIDO BLOQUEADO"
	endif

	if pdEncerrado
		cTexto := "PEDIDO ENCERRADO"
	endif

	oPrint:SayAlign(nLinCab, CAB_POS3, cTexto, oFontCab2, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab


return

static function fPrintBody()
	local aArea := getArea()
	local cTexto := ''
	
	//Definicoes de linhas
	local nLinItens := 0
	local nDifItens := 30

	//Definicoes de fonte
	local oFontCorpo := TFont():New(cNomeFont, , -08, ,.T.)

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	//Variaveis item Pedido de Compras
	local nTotPed := 0

	local lBreakBody := .F.


	//FWMsPrinter(): Box ( < nRow>, < nCol>, < nBottom>, < nRight>, [ cPixel] )
	nLinItens :=  CreateBody()

	if !lExcuteBody
		restArea(aArea)
		return
	endif

	nLinItens := 330

	cQuery := "SELECT " + cEoL
	cQuery += "SC7.C7_NUM,"+ cEoL
	cQuery += "SC7.C7_ITEM,"+ cEoL
	cQuery += "SC7.C7_PRODUTO,"+ cEoL
	cQuery += "SC7.C7_UM,"+ cEoL
	cQuery += "SC7.C7_QUANT,"+ cEoL
	cQuery += "SC7.C7_PRECO,"+ cEoL
	cQuery += "SC7.C7_IPI,"+ cEoL
	cQuery += "SC7.C7_TOTAL,"+ cEoL
	cQuery += "SC7.C7_DATPRF,"+ cEoL
	cQuery += "SC7.C7_CC,"+ cEoL
	cQuery += "SC7.C7_ITEMSC,"+ cEoL
	cQuery += "SC7.C7_NUMSC,"+ cEoL
	cQuery += "SC7.C7_DESC1,"+ cEoL
	cQuery += "SC7.C7_DESC2,"+ cEoL
	cQuery += "SC7.C7_DESC3,"+ cEoL
	cQuery += "SC7.C7_VLDESC"+ cEoL
	cQuery += "FROM " +RetSqlName("SC7")+ " SC7 " + cEoL
	cQuery += "WHERE D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND SC7.C7_FILIAL = '"+pdFilial+"' AND SC7.C7_NUM = '"+pdNumero+"'" + cEoL
	cQuery += iif(!Empty(ItemBody),"AND SC7.C7_ITEM >= '"+ItemBody+"'","")
	cQuery += "ORDER BY SC7.C7_ITEM" + cEoL

	MemoWrite("C:\temp\COMR02.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery), "TMP", .F., .T.)


	While ! TMP->(eof()) .and. !lBreakBody

		cItem := alltrim(TMP->C7_ITEM)
		cProduto := alltrim(TMP->C7_PRODUTO)

		SB1->(dbSetOrder(1))
		SB1->(dbSeek( xFilial("SB1") + TMP->C7_PRODUTO ))
		cDescPro := alltrim(SB1->B1_DESC)

		cUM := alltrim(TMP->C7_UM)
		cQuant := transform(TMP->C7_QUANT,"@E 999,999,999.99")
		cValUnit := transform(TMP->C7_PRECO,"@E 999,999,999.99")
		cPIPI := transform(TMP->C7_IPI,"@E 99.99")
		cValTot := transform(TMP->C7_TOTAL,"@E 99,999,999,999.99")
		nTotPed += TMP->C7_TOTAL
		cDtEnt := DtoC(StoD(TMP->C7_DATPRF))
		cCC := alltrim(TMP->C7_CC)
		cSC := alltrim(TMP->C7_NUMSC ) +"/"+alltrim(TMP->C7_ITEMSC)

		If TMP->C7_DESC1 != 0 .Or. TMP->C7_DESC2 != 0 .Or. TMP->C7_DESC3 != 0
			nDescProd+= CalcDesc(TMP->C7_TOTAL,TMP->C7_DESC1,TMP->C7_DESC2,TMP->C7_DESC3)
		Else
			nDescProd+=TMP->C7_VLDESC
		Endif

		if nLinItens > nEndBody - nDifItens
			lBreakBody := .T.
			lExcuteBody := .T.
			ItemBody := cItem
			EXIT
            /*oPrint:EndPage()
            fPrintCab()
            nLinItens :=  CreateBody()*/
		endif
        //Impressao dos itens
        cTexto := cItem
        oPrint:SayAlign(nLinItens, COL_ITEM, cTexto, oFontCorpo, 100, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cProduto
        oPrint:SayAlign(nLinItens, COL_COD, cTexto, oFontCorpo, 200, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cDescPro
        oPrint:SayAlign(nLinItens, COL_DESCR, cTexto, oFontCorpo, 665, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cUM
        oPrint:SayAlign(nLinItens, COL_UM, cTexto, oFontCorpo, 100, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cQuant
        oPrint:SayAlign(nLinItens, COL_QUANT, cTexto, oFontCorpo, 200, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cValUnit
        oPrint:SayAlign(nLinItens, COL_VAL, cTexto, oFontCorpo, 200, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cPIPI
        oPrint:SayAlign(nLinItens, COL_PIPI, cTexto, oFontCorpo, 100, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cValTot
        oPrint:SayAlign(nLinItens, COL_VTOT, cTexto, oFontCorpo, 300, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cDtEnt
        oPrint:SayAlign(nLinItens, COL_DTENT, cTexto, oFontCorpo, 150, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cCC
        oPrint:SayAlign(nLinItens, COL_CC, cTexto, oFontCorpo, 150, 20, COR_PRETO, PAD_LEFT, 0)

        cTexto := cSC
        oPrint:SayAlign(nLinItens, COL_SC, cTexto, oFontCorpo, 150, 20, COR_PRETO, PAD_LEFT, 0)

        nLinItens += nDifItens

        TMP->(DbSkip())
	enddo

	if TMP->(eof())
        lExcuteBody := .F.
        ItemBody := ""
	endif

    restArea(aArea)
return

static function fPrintFooter()
    local cTexto := ''
    //Definicoes de linhas
    local nLinFooter := 0
    local nDifFooter := 30

    //Definicoes de fonte
    local oFFooter := TFont():New(cNomeFont, , -08, ,.F.)
    local oFFooter2 := TFont():New(cNomeFont, , -08, ,.T.)

    local xCount := 1

	local nStartFooter := 0
	local nBoxStart := 0 
	local nBoxEnd := 0
  

    local aAprovadores := {}
    local nAprovador := 1

	local nCol := 0
	local nLinhas := 0
	local nEscrita := 0 

	local cNome := ""
	local cNivel := ""
	local DtAprov := ""


    nStartFooter := nEndBody + 030
    nLinFooter := nStartFooter + 040
    //Rodape
    oPrint:Box( nStartFooter, 050, nEndFooter, nPageWidth-055, "-4")

    nBoxStart := nStartFooter+10
    nBoxEnd := nBoxStart+110

    //Outros Valores
    oPrint:Box( nBoxStart, 060, nBoxEnd, nPageWidth-060, "-4")
    //Descontos
    cTexto := "VAL DESCONTO"
    oPrint:SayAlign(nLinFooter, COL_VAL1, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    cTexto := "IPI"
    oPrint:SayAlign(nLinFooter, COL_VAL2, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    cTexto := "ICMS"
    oPrint:SayAlign(nLinFooter, COL_VAL3, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    cTexto := "FRETE"
    oPrint:SayAlign(nLinFooter, COL_VAL4, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    cTexto := "DESPESA"
    oPrint:SayAlign(nLinFooter, COL_VAL5, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    cTexto := "SEGURO"
    oPrint:SayAlign(nLinFooter, COL_VAL6, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
    
	  cTexto := "ISS"
    oPrint:SayAlign(nLinFooter, COL_VAL7, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
    
	  cTexto := "IR"
    oPrint:SayAlign(nLinFooter, COL_VAL8, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	cTexto := "INSS"
    oPrint:SayAlign(nLinFooter, COL_VAL9, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
 	
	cTexto := "PIS"
    oPrint:SayAlign(nLinFooter, COL_VAL10, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	cTexto := "COFINS"
    oPrint:SayAlign(nLinFooter, COL_VAL11, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	cTexto := "CSLL"
    oPrint:SayAlign(nLinFooter, COL_VAL12, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
    nLinFooter += nDifFooter

    //Valor Desconto
    cTexto := alltrim(TransForm(nDescProd,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL1, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

   
    //Valor IPI
    cTexto := alltrim(TransForm(nTotIpi,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL2, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    //Valor ICMS
    cTexto := alltrim(TransForm(nTotIcms,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL3, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    //Valor FRETE
    cTexto := alltrim(TransForm(nTotFrete,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL4, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    //Valor DESPESA
    cTexto := alltrim(TransForm(nTotDesp,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL5, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    //Valor SEGURO
    cTexto := alltrim(TransForm(nTotSeguro,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL6, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	 //Valor ISS
    cTexto := alltrim(TransForm(nTotISS,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL7, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	//Valor IR
    cTexto := alltrim(TransForm(nTotIR,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL8, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
	
	//Valor INSS
	cTexto := alltrim(TransForm(nTotINSS,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL9, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	//Valor PIS
    cTexto := alltrim(TransForm(nTotPis,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL10, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)
	
	//Valor COFINS
    cTexto := alltrim(TransForm(nTotCof,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL11, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

	//Valor CSLL
	cTexto := alltrim(TransForm(nTotCSLL,"@E 99,999,999,999.99"))
    oPrint:SayAlign(nLinFooter, COL_VAL12, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_CENTER, 0)

    nLinFooter += nDifFooter

    nBoxStart := nBoxEnd + 10
    nBoxEnd := nBoxStart+110

    oPrint:Box( nBoxStart, 060, nBoxEnd, nPageWidth-060, "-4")

    nLinFooter := nStartFooter+140

    //Endereco Entrega
    cTexto := "Endereço Entrega:   " + alltrim(EndEnt)+"  "+Rtrim(CidEnt)+"  - "+EstEnt+" - CEP:" +Trans(Alltrim(CepEnt),PesqPict("SA2","A2_CEP"))
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 1590, 20, COR_PRETO, PAD_LEFT, 0)

    //Condicao de Pagamento
    cTexto := "Condição de Pagamento"
    oPrint:SayAlign(nLinFooter, 1600, cTexto, oFFooter, 790, 20, COR_PRETO, PAD_CENTER, 0)
    nLinFooter += nDifFooter

    cTexto :=  alltrim(cCondPag )
    oPrint:SayAlign(nLinFooter, 1600, cTexto, oFFooter, 790, 20, COR_PRETO, PAD_CENTER, 0)

    //Endereco Cobranca

    cTexto := "Endereço Cobrança:   " + alltrim(EndCob)+"  "+Rtrim(CidCob)+"  - "+EstCob+" - CEP:" +Trans(Alltrim(CepCob),PesqPict("SA2","A2_CEP"))
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 1590, 20, COR_PRETO, PAD_LEFT, 0)
    nLinFooter += nDifFooter

    //Nota
    cTexto := "NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter2, 1590, 20, COR_PRETO, PAD_LEFT, 0)

    //Comprador
    nBoxStart := nBoxEnd + 10
    nBoxEnd := nBoxStart + 50
    nLinFooter := nBoxStart+10
    oPrint:Box( nBoxStart, 060, nBoxEnd, nPageWidth-060, "-4")
    cTexto := "COMPRADOR: " + alltrim(pdComprador)+"   EMAIL: " +alltrim(pdMailCom)
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 2400, 20, COR_PRETO, PAD_LEFT, 0)

	
    //Aprovadores
    nBoxStart := nBoxEnd + 10
    nBoxEnd := nBoxStart + 300
    nLinFooter := nBoxStart+10

    oPrint:Box( nBoxStart, 060, nBoxEnd, nPageWidth-060, "-4")
    cTexto := "APROVADORES"
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_LEFT, 0)
    nLinFooter += nDifFooter

    aAprovadores := fGetAprov(pdFilial,pdNumero)

	for nAprovador := 1 to iif(len(aAprovadores) > 24,24,len(aAprovadores))
        cNome := alltrim(aAprovadores[nAprovador][1])
        cNivel := alltrim(aAprovadores[nAprovador][2])
        DtAprov := DtoC(StoD(aAprovadores[nAprovador][3]))
        cTexto := " Nivel - " + cNivel  + " - " +cNome + " ("+DtAprov+")"
		if nAprovador <= 07
            nCol := 065
		elseif nAprovador > 08 .and. nAprovador <= 16
            nCol := 680
			if nAprovador == 09
                nLinFooter :=  nLinFooter - 08*nDifFooter
			endif
		elseif nAprovador > 16 .and. nAprovador <= 24
            nCol := 1330
			if nAprovador == 17
                nLinFooter :=  nLinFooter - 08*nDifFooter
			endif
		endif
        oPrint:SayAlign(nLinFooter, nCol, cTexto, oFFooter, 650, 20, COR_PRETO, PAD_LEFT, 0)
        nLinFooter += nDifFooter
	next nAprovador


    //Observacao
    nBoxStart := nBoxEnd + 10
    nBoxEnd := nEndFooter-010
    nLinFooter := nBoxStart+10
    oPrint:Box( nBoxStart, 060, nBoxEnd, nPageWidth-060, "-4")
    cTexto := "OBSERVACAO"
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_LEFT, 0)
    nLinFooter += nDifFooter

	if !lExecuteObs
        return
	endif

    nLinhas := Ceiling(len(cAllObs)/160)
    
    nEscrita := 1

	for xCount := nObs to nLinhas
        cObs := substr(cAllObs,(xCount-1)*160,160)

        oPrint:SayAlign(nLinFooter, COL_DESC, cObs, oFFooter, nPageWidth-060, 20, COR_PRETO, PAD_LEFT, 0)
        nLinFooter += nDifFooter
		if  nEscrita > 7
            lExecuteObs := .T.
            nObs := xCount
            Exit
		endif

		if xCount == nLinhas
            lExecuteObs := .F.
		endif

        nEscrita += 1
	next xCount
    

return

static function CreateBody()
    local nLinItens := 0
    //Definicoes de fonte
    local oFontCCab  := TFont():New(cNomeFont, , -08, ,.T.)

    nStartCab := 300

    //Corpo do relatorio
    oPrint:Box( nStartBody, 050, nEndBody, nPageWidth-055, "-4")

    //Cabecalho Itens
    oPrint:Box(nStartCab, 060, 330 ,nPageWidth-060,"-4")

    cTexto := "Item"
    oPrint:SayAlign(nStartCab, COL_ITEM, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Produto"
    oPrint:SayAlign(nStartCab, COL_COD, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Descrição"
    oPrint:SayAlign(nStartCab, COL_DESCR, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "UM"
    oPrint:SayAlign(nStartCab, COL_UM, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Quantidade"
    oPrint:SayAlign(nStartCab, COL_QUANT, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Val Unit"
    oPrint:SayAlign(nStartCab, COL_VAL, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "% IPI"
    oPrint:SayAlign(nStartCab, COL_PIPI, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Val Total"
    oPrint:SayAlign(nStartCab, COL_VTOT, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Dt Entre"
    oPrint:SayAlign(nStartCab, COL_DTENT, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "C.Custo"
    oPrint:SayAlign(nStartCab, COL_CC, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    cTexto := "Solicitação"
    oPrint:SayAlign(nStartCab, COL_SC, cTexto, oFontCCab, 970, 20, COR_PRETO, PAD_LEFT, 0)

    nLinItens := nStartCab + 30
return nLinItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R110FIniPC³ Autor ³ Edson Maricate        ³ Data ³20/05/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa as funcoes Fiscais com o Pedido de Compras      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R110FIniPC(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Pedido                                  ³±±
±±³          ³ ExpC2 := Item do Pedido                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR110,MATR120,Fluxo de Caixa                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R110FIniPC(cPedido,cItem,cSequen,cFiltro)

	Local aArea		:= GetArea()
	Local aAreaSC7	:= SC7->(GetArea())
	Local cValid	:= ""
	Local nPosRef	:= 0
	Local nItem		:= 0
	Local cItemDe	:= IIf(cItem==Nil,'',cItem)
	Local cItemAte	:= IIf(cItem==Nil,Repl('Z',Len(SC7->C7_ITEM)),cItem)
	Local cRefCols	:= ''
	Local aStru		:= FWFormStruct(3,"SC7",,.F.)[1]
	Local nX

	//local 	aItens := {}

	DEFAULT cSequen	:= ""
	DEFAULT cFiltro	:= ""

	MaFisEnd()

	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek(xFilial("SC7")+cPedido+cItemDe+Alltrim(cSequen))
		MaFisEnd()
		MaFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,"F","N","R")
		While !Eof() .AND. SC7->C7_FILIAL+SC7->C7_NUM == xFilial("SC7")+cPedido .AND. ;
				SC7->C7_ITEM <= cItemAte .AND. (Empty(cSequen) .OR. cSequen == SC7->C7_SEQUEN)

			// Nao processar os Impostos se o item possuir residuo eliminado
			If &cFiltro
				dbSelectArea('SC7')
				dbSkip()
				Loop
			EndIf

			// Inicia a Carga do item nas funcoes MATXFIS
			nItem++
			MaFisIniLoad(nItem)

			//RefCols := {}
			For nX := 1 To Len(aStru)
				cValid	:= StrTran(UPPER(GetCbSource(aStru[nX][7]))," ","")
				cValid	:= StrTran(cValid,"'",'"')
				If "MAFISREF" $ cValid .and. (aStru[nX][3] <> "C7_OPER" )
					nPosRef  := AT('MAFISREF("',cValid) + 10
					cRefCols := Substr(cValid,nPosRef,AT('","MT120",',cValid)-nPosRef )
					// Carrega os valores direto do SC7.
					//aAdd(RefCols,{cRefCols,&("SC7->"+ aStru[nX][3])})

					MaFisLoad(cRefCols,&("SC7->"+ aStru[nX][3]),nItem)
				EndIf
			Next nX

			//aAdd(aItens,RefCols)
			MaFisEndLoad(nItem,2)
			dbSelectArea('SC7')
			dbSkip()
		End
	EndIf

	If MaFisFound("NF")
		//aTodosImpostos := MaFisNFCab()

		pdTotal  := MaFisRet(,'NF_TOTAL')
		nTotIpi	  := MaFisRet(,'NF_VALIPI')
		nTotIcms  := MaFisRet(,'NF_VALICM')
		nTotDesp  := MaFisRet(,'NF_DESPESA')
		nTotFrete := MaFisRet(,'NF_FRETE')
		nTotSeguro:= MaFisRet(,'NF_SEGURO')
		nTotISS := MaFisRet(,'NF_VALISS')
		nTotCSLL := MaFisRet(,'NF_VALCSL')
		nTotINSS := MaFisRet(,'NF_VALINS')
		nTotIR := MaFisRet(,'NF_VALIRR')
		nTotPis := MaFisRet(,'NF_VALPIS')
		nTotCof := MaFisRet(,'NF_VALCOF')
	EndIf


	MaFisEnd()

	RestArea(aAreaSC7)
	RestArea(aArea)

Return .T.






	//local cFile := ""


	//cFile := cPathRelativo //Relatorio em PDF





static function fGetAprov(pdFilial,pdNumero)
	local aAprovadores := {}

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)

	cQuery := "SELECT Distinct SAK.AK_NOME,SCR.CR_DATALIB,SCR.CR_NIVEL " + cEoL
	cQuery += "FROM SCR010 SCR" + cEoL
	cQuery += "INNER JOIN SAK010 SAK ON SAK.AK_COD = SCR.CR_LIBAPRO AND SAK.D_E_L_E_T_ = SCR.D_E_L_E_T_" + cEoL
	cQuery += "WHERE SCR.D_E_L_E_T_<> '*' " + cEoL
	cQuery += "AND SCR.CR_FILIAL = '"+pdFilial+"' AND  SCR.CR_NUM = '"+pdNumero+"' AND SCR.CR_TIPO = 'PC'" + cEoL
	cQuery += "ORDER BY SCR.CR_NIVEL"

	MemoWrite("C:\temp\fGetAprov.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSAK") > 0
		XSAK->(DbCloseArea())
	endif

	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery), "XSAK", .F., .T.)

	while !(XSAK->(EoF()))
		aAdd(aAprovadores,{XSAK->AK_NOME,XSAK->CR_NIVEL,XSAK->CR_DATALIB})
		XSAK->(DbSkip())
	enddo

return aAprovadores


static function fGetObs(pdFilial,pdNumero)
	local cAllObs := ""

	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)


	cAllObs := alltrim(cObs) + iif(!Empty(alltrim(cObs)),"; ","")

	cQuery := "SELECT SC7.C7_OBS " + cEoL
	cQuery += "FROM SC7010 SC7" + cEoL
	cQuery += "WHERE SC7.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SC7.C7_FILIAL = '"+pdFilial+"' AND SC7.C7_NUM = '"+pdNumero+"'" + cEoL

	MemoWrite("C:\temp\fGetAprov.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XOBS") > 0
		XOBS->(DbCloseArea())
	endif

	dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery), "XOBS", .F., .T.)

	while !(XOBS->(EoF()))
		cAllObs += alltrim(XOBS->C7_OBS) + iif(!Empty(alltrim(XOBS->C7_OBS)),"; ","")
		XOBS->(DbSkip())
	enddo

return cAllObs
