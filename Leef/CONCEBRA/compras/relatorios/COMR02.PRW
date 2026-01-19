#include 'fivewin.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "AP5MAIL.CH"
#include "topconn.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"


//Alinhamentos
#Define PAD_LEFT    0
#Define PAD_RIGHT   1
#Define PAD_CENTER  2

//Cores
#Define COR_CINZA   RGB(180, 180, 180)
#Define COR_PRETO   RGB(000, 000, 000)

//Colunas
#Define CAB_POS1    0015
#Define CAB_POS2    1025
#Define CAB_POS3    2000

//Definicoes colunas Corpo
#Define COL_ITEM    0030
#Define COL_COD     0130
#Define COL_DESCR   0330
#Define COL_UM      1000
#Define COL_QUANT   1100
#Define COL_VAL     1300
#Define COL_PIPI    1500
#Define COL_VTOT    1600
#Define COL_DTENT   1900
#Define COL_CC      2050
#Define COL_SC      2200
#Define COL_DESC    0030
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
#Define nPageWidth	 2400
#Define nPageHeight  3000
#Define nStartBody   0290
#Define nEndBody     2000
#Define nEndFooter   3000
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ COMR02  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para gerar PDF da capa do pedido e enviar para o     ¦¦¦
¦¦¦fornecedor											                  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function COMR02(gdFilial, gdEmpresa, cAlias, nReg, nOpcx)
	local aArea := getArea()

	//Diretorio de escrita dos arquivos PDF
	local cDir
	//Variavel logica para criacao do arquivo
	local lCriado := .F.
	local cEmails := ""
	//Nome do arquivo
	Private cChave
	Private cFileName
	Private cPathRelativo
	//Dados Empresa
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
	
	private pdLiber := .F.
	private pdEncerrado := .F.
	private pdComprador
	private pdMailCom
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
	private ForMail

	//Condicao de Pagamento
	private cCondPag

	//Objeto de Impressão
	Private oPrint

	//Linhas e colunas
	Private nLinAtu   := 000
	Private nTamLin   := 010

	Private nLinFin   := 820
	Private nColIni   := 010
	Private nColFin   := 550
	Private nColMeio  := (nColFin-nColIni)/2
	//Fontes
	Private cNomeFont := "Arial"
	Private oFontDet  := TFont():New(cNomeFont, , -10, ,.F.)
	Private oFontDetN := TFont():New(cNomeFont, , -10, ,.F.)
	Private oFontRod  := TFont():New(cNomeFont, , -08, ,.F.)
	//Desconto
	Private nDescProd := 0

	//Quebra Body
	Private ItemBody := ""
	Private lExcuteBody := .T.

	//Quebra footer
	Private nObs := 1
	Private lExecuteObs := .T.


	Private cAllObs := ""

	RpcSetType(3)
	RpcSetEnv(gdEmpresa,gdFilial,,,,GetEnvServer(),{ }) //Abertura do ambiente em rotinas automáticas



	cDir := GetMV("MV_XENVDIR",,"\pedidos\") //Define o diretorio para salvar os PDFs

	//Verificar se o diretorio existe
	if !ExistDir( cDir, , .F. )
		if MakeDir( cDir, , .F. ) <> 0
			//Erro nao criou o diretorio
		endif
	endif
	//Preencher Informacoes Pedido
	dbSelectArea("SC7")
	SC7->(DbGoTo(nReg))

	pdFilial := SC7->C7_FILIAL
	pdNumero := SC7->C7_NUM
	pdFornece := SC7->C7_FORNECE
	pdLoja := SC7->C7_LOJA

	pdDtEmi := SC7->C7_EMISSAO

	If SC7->C7_CONAPRO != "B"
		pdLiber := .T.
	EndIf

	if SC7->C7_ENCER == "E"
		pdEncerrado := .T.
	endif

	pdComprador := UsrFullName(SC7->C7_USER)
	pdMailCom := AllTrim(Posicione('SY1',3,xFilial('SY1')+SC7->C7_USER,'Y1_EMAIL')) //28/04/2021 Eder Fernandes Alterado para buscar e-mail do cadastro comprador



	cObs := alltrim(SC7->C7_XOBS)
	cAllObs := fGetObs(pdFilial,pdNumero) //Carregar toda a observacao

	pdRespC := alltrim(SC7->C7_XRCARG)
	pdTpFrete := RetTipoFrete(SC7->C7_TPFRETE)

	//Preencher Informacoes Fornecedor
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))//A2_FILIAL, A2_NOME, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
	if SA2->(DbSeek(xFilial("SE2")+pdFornece+pdLoja))
		ForNome := SA2->A2_NOME
		ForCod := SA2->A2_COD
		ForLoja:= SA2->A2_LOJA
		ForEnd := SA2->A2_END
		ForBairro := SA2->A2_BAIRRO
		ForMun := SA2->A2_MUN
		ForEst := SA2->A2_EST
		ForCEP := SA2->A2_CEP
		ForCGC := SA2->A2_CGC
		ForCGCF := Transform(SA2->A2_CGC,Iif(SA2->A2_TIPO == 'F',Substr(PICPES(SA2->A2_TIPO),1,17),Substr(PICPES(SA2->A2_TIPO),1,21)))
		ForTel := "("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,15)
		ForIE := If( cPaisLoc$"ARG|POR|EUA",space(18), SA2->A2_INSCR )
		ForMail := alltrim(SA2->A2_EMAIL)
	endif

	cEmails := alltrim(pdMailCom) + ";" + alltrim(ForMail)


	//Preencher Informacoes Condicao Pgmto
	SE4->(dbSetOrder(1))
	SE4->(dbSeek(xFilial("SE4")+SC7->C7_COND))

	cCondPag := SE4->E4_COND

	//Preencher informacoes Empresa
EndEnt := SM0->M0_ENDENT
CompEnt := SM0->M0_COMPENT
BaiEnt := SM0->M0_BAIRENT
CidEnt := SM0->M0_CIDENT
EstEnt := SM0->M0_ESTENT
CepEnt := SM0->M0_CEPENT
EmpNome := SM0->M0_NOMECOM
EmpCNPJ := SM0->M0_CGC
EmpIE := SM0->M0_INSC

EndCob := SM0->M0_ENDCOB
CompCob := SM0->M0_COMPCOB
BaiCob := SM0->M0_BAIRCOB
CidCob := SM0->M0_CIDCOB
EstCob := SM0->M0_ESTCOB
CepCob := SM0->M0_CEPCOB




//Registrar tabela ZZH
fRegistra(pdFilial,pdNumero,pdFornece,pdLoja,ForMail)

//Definir o nome do arquivo
//cDate := DtoS(Date())
//cTime := StrTran( Time(), ":", "")
cChave :=  alltrim(pdFilial)+alltrim(pdNumero)+alltrim(ForCGC)+alltrim(ForCod)+alltrim(ForLoja)
cFileName := cChave+".pdf"
cPathRelativo := cDir+cFileName

oPrint := fDefReport()

while lExcuteBody .or. lExecuteObs
	//Imprime o cabeçalho
	fPrintCab()

	//Imprime Corpo
	fPrintBody()

	//Imprime rodape
	fPrintFooter()
enddo


oPrint:Print()



//Verificar se o arquivo existe
lCriado := fVerArquivo(cPathRelativo)

if lCriado
	if !Empty(ForMail) .and. !Empty(pdMailCom)

		fEnvMail(cEmails,cPathRelativo)
	endif
endif



restArea(aArea)
return

static function fDefReport()


	local cPathInServer := "\pedidos\"

	local lAdjustToLegacy := .T.
	local lDisableSetup  := .T.
	local lTReport := .F.
	local cPrinter := ""
	local lServer := .F.
	local cFiltro := ""

	//FWMsPrinter(): New ( < cFilePrintert >, [ nDevice], [ lAdjustToLegacy],
	//[ cPathInServer], [ lDisabeSetup ], [ lTReport], [ @oPrintSetup],
	//[ cPrinter], [ lServer], [ lPDFAsPNG], [ lRaw], [ lViewPDF], [ nQtdCopy] )
	oPrint := FWMSPrinter():New(cFileName, IMP_PDF, lAdjustToLegacy, cPathInServer,;
		lDisableSetup,lTReport,,cPrinter,lServer)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4)
	oPrint:SetMargin(10,10,10,10) // nEsquerda, nSuperior, nDireita, nInferior


	//Preencher Informacoes Fiscais

	R110FIniPC(pdNumero,,,cFiltro)

return oPrint

static function fPrintCab()
	Local nLinCab  := 030
	Local cTexto   := ""
	//Diretorio Logo
	local DirLogo := "\system\lgrl01.bmp"
	//Configuracoes de tamanho
	local oFontCab  := TFont():New(cNomeFont, , -09,, .T.)
	local oFontCab2  := TFont():New(cNomeFont, , -12,, .T.)
	local nDifCab   := 030




	//Iniciando Página
	oPrint:StartPage()
	//Cabeçalho
	//Box Dados Empresa
	oPrint:Box( 030, 010, 260, 1000, "-4")

	//Logo Marca
	oPrint:SayBitmap(035, 015, DirLogo,320,88)

	nLinCab := 120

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

	oPrint:Box( 030 , 1010,  260 , nPageWidth-030,"-4")

	//reset da linha para comecar segunda coluna
	nLinCab := 040
	cTexto := "PEDIDO DE COMPRAS: "+alltrim(pdNumero) +"/"+ alltrim(pdFilial)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
	nLinCab += nDifCab

	cTexto := "Razão Social: "+alltrim(ForNome) //+"   Codigo: "+ alltrim(ForCod) +"   Loja: "+alltrim(ForLoja)
	oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 80, COR_PRETO, PAD_LEFT, 0)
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

    /*cTexto := "Municipio: "+alltrim(ForMun) +"   Estado: "+ alltrim(ForEst)
    oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
    nLinCab += nDifCab*/

    cTexto := "CNPJ/CPF: "+alltrim(ForCGCF) +"   IE: "+ alltrim(ForIE)
    oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
    nLinCab += nDifCab

    cTexto := "Telefone "+alltrim(ForTel)
    oPrint:SayAlign(nLinCab, CAB_POS2, cTexto, oFontCab, 970, 20, COR_PRETO, PAD_LEFT, 0)
    nLinCab += nDifCab


    //reset da linha para comecar terceira coluna
    nLinCab := 040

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
    local oFontCorpo := TFont():New(cNomeFont, , -10, ,.T.)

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
    local oFFooter := TFont():New(cNomeFont, , -10, ,.F.)
    local oFFooter2 := TFont():New(cNomeFont, , -10, ,.T.)

    local xCount := 1

  

    local aAprovadores := {}
    local nAprovador := 1

    nStartFooter := nEndBody + 030
    nLinFooter := nStartFooter + 040
    //Rodape
    oPrint:Box( nStartFooter, 010, nEndFooter, nPageWidth-030, "-4")

    nBoxStart := nStartFooter+10
    nBoxEnd := nBoxStart+110

    //Outros Valores
    oPrint:Box( nBoxStart, 025, nBoxEnd, nPageWidth-060, "-4")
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

    oPrint:Box( nBoxStart, 025, nBoxEnd, nPageWidth-060, "-4")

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
    oPrint:Box( nBoxStart, 025, nBoxEnd, nPageWidth-060, "-4")
    cTexto := "COMPRADOR: " + alltrim(pdComprador)+"   EMAIL: " +alltrim(pdMailCom)
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 2400, 20, COR_PRETO, PAD_LEFT, 0)


    //Aprovadores
    nBoxStart := nBoxEnd + 10
    nBoxEnd := nBoxStart + 300
    nLinFooter := nBoxStart+10

    oPrint:Box( nBoxStart, 025, nBoxEnd, nPageWidth-060, "-4")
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
    oPrint:Box( nBoxStart, 025, nBoxEnd, nPageWidth-060, "-4")
    cTexto := "OBSERVACAO"
    oPrint:SayAlign(nLinFooter, COL_DESC, cTexto, oFFooter, 300, 20, COR_PRETO, PAD_LEFT, 0)
    nLinFooter += nDifFooter

	if !lExecuteObs
        return
	endif

    nLinhas := Ceiling(len(cAllObs)/160)
    
    nEscrita := 0

	for xCount := nObs to nLinhas
        cObs := substr(cAllObs,(xCount-1)*160,160)

        oPrint:SayAlign(nLinFooter, COL_DESC, cObs, oFFooter, nPageWidth-060, 20, COR_PRETO, PAD_LEFT, 0)
        nLinFooter += nDifFooter
		if  nEscrita > 8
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
    local oFontCCab  := TFont():New(cNomeFont, , -10, ,.T.)

    nStartCab := 300

    //Corpo do relatorio
    oPrint:Box( nStartBody, 010, nEndBody, nPageWidth-030, "-4")

    //Cabecalho Itens
    oPrint:Box(nStartCab, 020, 330 ,nPageWidth-040,"-4")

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

	DEFAULT cSequen	:= ""
	DEFAULT cFiltro	:= ""

	MaFisEnd()

	dbSelectArea("SC7")
	dbSetOrder(1)
	If dbSeek(xFilial("SC7")+cPedido+cItemDe+Alltrim(cSequen))
		MaFisEnd()
		MaFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,"F","N","R",{})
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

			For nX := 1 To Len(aStru)
				cValid	:= StrTran(UPPER(GetCbSource(aStru[nX][7]))," ","")
				cValid	:= StrTran(cValid,"'",'"')
				If "MAFISREF" $ cValid .and. (aStru[nX][3] <> "C7_OPER" )
					nPosRef  := AT('MAFISREF("',cValid) + 10
					cRefCols := Substr(cValid,nPosRef,AT('","MT120",',cValid)-nPosRef )
					// Carrega os valores direto do SC7.
					MaFisLoad(cRefCols,&("SC7->"+ aStru[nX][3]),nItem)
				EndIf
			Next nX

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

static function fRegistra(pdFilial,pdNumero,pdFornece,pdLoja,ForMail)
	local aArea := GetArea()
	local dtEmissao := Date()
	DbSelectArea("ZZH")
	ZZH->(DbSetOrder(1))//ZZH_FILIAL, ZZH_NUM, ZZH_FORNEC, ZZH_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if ZZH->(DbSeek(pdFilial+pdNumero+pdFornece+pdLoja))
		//Alteracao
		ZZH->(RecLock("ZZH",.F.))
		ZZH->ZZH_EMAIL := ForMail
		ZZH->ZZH_EMISSA := dtEmissao
		//Reseta informacoes
		ZZH->ZZH_CRIADO := .F.
		ZZH->ZZH_DTCRI := StoD("")
		ZZH->ZZH_ENVI := .F.
		ZZH->ZZH_DTENVI := StoD("")
		ZZH->ZZH_RECEBI := .F.
		ZZH->ZZH_DTREC := StoD("")
		ZZH->ZZH_ELIMIN := .F.
		ZZH->ZZH_DTELIM := StoD("")
		ZZH->(MsUnlock())
	else
		//Inclusao
		ZZH->(RecLock("ZZH",.T.))
		ZZH->ZZH_FILIAL := pdFilial
		ZZH->ZZH_NUM :=  pdNumero
		ZZH->ZZH_FORNEC := pdFornece
		ZZH->ZZH_LOJA := pdLoja
		ZZH->ZZH_EMAIL := ForMail
		ZZH->ZZH_EMISSA := dtEmissao

		ZZH->(MsUnlock())
	endif

	restArea(aArea)
return

static function fVerArquivo(cPathRelativo)
	local aArea := GetArea()
	local lCriado := .F.
	local dtCriado := Date()

	lCriado := FILE(cPathRelativo)

	DbSelectArea("ZZH")
	ZZH->(DbSetOrder(1))//ZZH_FILIAL, ZZH_NUM, ZZH_FORNEC, ZZH_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if ZZH->(DbSeek(pdFilial+pdNumero+pdFornece+pdLoja))
		//Alteracao
		ZZH->(RecLock("ZZH",.F.))
		ZZH->ZZH_CRIADO := lCriado
		if lCriado
			ZZH->ZZH_ARQUIV := cFileName
			ZZH->ZZH_DTCRI := dtCriado
		else
			ZZH->ZZH_ARQUIV := ""
			ZZH->ZZH_DTCRI := StoD("")
		endif
		ZZH->(MsUnlock())

	endif


	restArea(aArea)
return lCriado

//nTipo -> 1. Fornecedor, 2.Comprador
static function fEnvMail(cEmail,cFile)
	local aArea := GetArea()
	//Dados envio e-mail
	local oServer  := Nil
	local oMessage := Nil
	local nErr     := 0
	local cPopAddr  := ""   // Endereco do servidor POP3
	local cSMTPAddr := AllTrim(GetMv('MV_XNRSMTP',,"smtp.office365.com:587")) //AllTrim(GetMv('MV_RELSERV'))   // Endereco do servidor SMTP
	local cPOPPort  := GetMv("MV_XNRPOP",,995)            // Porta do servidor POP
	local cSMTPPort := GetMv("MV_XNRSMTP",,587)            // Porta do servidor SMTP
	local cUser     := AllTrim(GetMv('MV_XNRUSR',,"noreply@triunfoconcebra.com.br"))   //  AllTrim(GetMv('MV_RELACNT'))   // Usuario que ira realizar a autenticacao
	local cPass     := AllTrim(GetMV("MV_XNRPSS",,"C0nc@2020"))   //AllTrim(GetMV('MV_RELAPSW'))   // Senha do usuario
	local nSMTPTime := GetMV("MV_RELTIME")            // Timeout SMTP
	local lSSL      := GetMV("MV_XNRSSL",,.T.)             // SSL
	local lTLS		:= GetMV("MV_XNRTLS",,.T.)			  // TLS
	local lAuth     := GetMV("MV_XNRAUTH",,.T.)			 //  Auth?
	//local cURL := GetMv("MV_XURLEN",,"pedidos.triunfoconcebra.com.br") //URL da API para tratar o download da capa do pedido de compras
	Local cEoL  := chr(13) + chr(10)

	local cAssunto :=  "Pedido de Compras "+pdFilial+"-"+pdNumero
	local cCC  := ""
	local cBcc := ""
	//local cFile := ""
	local cBody := ""

	//Dados ZZH
	local lEnvio := .T.
	local dtEnvio

	//Parametros corpo do e-mail

	cBdy00 := GetMv("MV_XEVLI00",,"<b>Crit&eacute;rios para faturamento e emiss&atilde;o da Nota Fiscal:</b>")
	cBdy01 := GetMv("MV_XEVLI01",,'- Data limite para emiss&atilde;o da Nota Fiscal: <font color="#FF0000"> dia 25/M&ecirc;s</font>')
	cBdy02 := GetMv("MV_XEVLI02",,'- EMAIL EXCLUSIVO para envio de NF:  <a href="mailto:nfe@triunfoconcebra.com.br" >nfe@triunfoconcebra.com.br</a>')
	cBdy03 := GetMv("MV_XEVLI03",,'- EMAIL EXCLUSIVO para envio de NF espec&iacute;ficas de manuten&ccedil;&atilde;o e peças veicular:  <a href="frotasnfe@triunfoconcebra.com.br" >frotasnfe@triunfoconcebra.com.br</a>')
	cBdy04 := GetMv("MV_XEVLI04",,'- Frete:')
	cBdy05 := GetMv("MV_XEVLI05",,'- Carga / Descarga por conta do (a):')
	cBdy06 := GetMv("MV_XEVLI06",,'- Endere&ccedil;o Para Entrega:')
	cBdy07 := GetMv("MV_XEVLI07",,'- CNPJ Para Faturamento:')
	cBdy08 := GetMv("MV_XEVLI08",,'- Endere&ccedil;o Para Cobran&ccedil;a: <font color="#0000FF">Rua Caiapi&aacute;, N. º 86 Qd. E-5 Lt. 05 Bairro Alphaville Flamboyant – Goi&acirc;nia/GO – CEP: 74.884-554</font>')
	cBdy09 := GetMv("MV_XEVLI09",,'- Meio de Pagamento: <font color="#0000FF">Boleto Registrado e/ou Transfer&ecirc;ncia Banc&aacute;ria ao CNPJ Titular da Conta.</font>')
	cBdy10 := GetMv("MV_XEVLI10",,'- <font color="#0000FF">FISPQ deve ser enviada por e-mail junto a Nota Fiscal e Boleto.</font>')
	cBdy11 := GetMv("MV_XEVLI11",,'Caso o pagamento seja por <font color="#FF0000">Dep&oacute;sito Banc&aacute;rio</font>, favor descrever os Dados Banc&aacute;rios no campo <font color="#FF0000">“informa&ccedil;&otilde;es complementares constante no corpo do referido Documento Fiscal”</font>.')
	cBdy12 := GetMv("MV_XEVLI12",,'Destacar no campo de “Informa&ccedil;&otilde;es Complementares” da Nota Fiscal o n&uacute;mero do respectivo Pedido de Compra.')
	cBdy13 := GetMv("MV_XEVLI13",,'N&Atilde;O &Eacute; PERMITIDO caucionar qualquer contrato celebrado com a CONCEBRA, descontar duplicatas, seja com PESSOAS F&Iacute;SICAS, INSTITUI&Ccedil;&Otilde;ES FINANCEIRAS e/ou FACTORING.')
	cBdy14 := GetMv("MV_XEVLI14",,'No caso da Nota Fiscal possuir “quantidade e/ou valores superior ao Pedido de Compra Liberado” que lhe foi enviado, o referido documento fiscal n&atilde;o ser&aacute; reconhecido para pagamento.')
	cBdy15 := GetMv("MV_XEVLI15",,'&Eacute; obrigat&oacute;ria a apresenta&ccedil;&atildeo da FISPQ (Ficha de Informa&ccedil;&otilde;es de Segurança de Produtos Qu&iacute;micos) para os produtos abaixo:')
	cBdy16 := GetMv("MV_XEVLI16",,'- Limpeza espec&iacute;ficos para os concentrados de uso profissional;')
	cBdy17 := GetMv("MV_XEVLI17",,'- Insumos de Obras: Betuminosos e Derivados (CAP / RC-1C / CBUQ;')
	cBdy18 := GetMv("MV_XEVLI18",,'- Sinaliza&ccedil;&atilde;o Horizontal: Tintas e Solventes;')
	cBdy19 := GetMv("MV_XEVLI19",,'- Poda Qu&iacute;mica: Defensivos N&atildeo Agr&iacute;colas;')
	cBdy20 := GetMv("MV_XEVLI20",,'- Poda Mecanizada: &oacute;leos e Lubrificantes.')
	cBdy21 := GetMv("MV_XEVLI21",,'Em atendimento ao item 8.4.3, al&iacute;nea “e” da Norma NBR-ISO-9001-2015, informamos que sua empresa &eacute; avaliada e reavaliada conforme Processo de Gest&atilde;o de Provedores Externos Cr&iacute;ticos instituido dentro das Pol&iacute;ticas internas da Concebra.')
	cBdy22 := GetMv("MV_XEVLI22",,'As Empresas TRIUNFO n&atilde;o pactuam com pr&aacute;ticas contr&aacute;rias ao <b>Programa de Integridade (Compliance)</b> e prev&ecirc; no <b>C&oacute;digo e Conduta e Pol&iacute;tica Anticorrup&ccedil;&atilde;o</b> interno, a forma como fazemos neg&oacute;cio e nos relacionamentos')
	cBdy23 := GetMv("MV_XEVLI23",,'com nossos Colaboradores e Parceiros (Fornecedores e Terceiros) e Agentes P&uacute;blicos. Por isso, incentivamos que adotem condutas compat&iacute;veis &agrave;s nossas Pol&iacute;ticas dando conhecimento &agrave; todas as pessoas que atuam de alguma forma em nome da TRIUNFO CONCEBRA')
	cBdy24 := GetMv("MV_XEVLI24",,'e que, diante de qualquer irregularidade suspeita ou identificada, <u>utilizem o canal confidencial para realiza&ccedil;&atilde;o de den&uacute;ncias an&ocirc;nimas</u> atrav&eacute;s dos seguintes contatos:')
	cBdy25 := GetMv("MV_XEVLI25",,'-<b>0800-721-0756</b> ou site  <a href="http:// www.canalconfidencialtriunfo.com" target="_blank" > www.canalconfidencialtriunfo.com</a>')
	cBdy26 := GetMv("MV_XEVLI26",,'Desde j&aacute; agrade&ccedil;o pela sua aten&ccedil;&atilde;o e contamos com a sua colabora&ccedil;&atilde;o!')
	cBdy27 := GetMv("MV_XEVLI27",,'<i><font color="#FF0000"> “A Concebra n&atilde;o &eacute; contribuinte do ICMS. Somos consumidor final!”</i></font>')


	cCC += cEmail + ';'


	//cFile := cPathRelativo //Relatorio em PDF

	cBody	 := " <html> " + cEoL
	cBody	 += " <head> "+ cEoL
	cBody	 += " <meta charset='utf-8'> "+ cEoL
	cBody	 += " <meta http-equiv='X-UA-Compatible' content='IE=edge'> "+ cEoL
	cBody	 += " <meta name='viewport' content='width=device-width, initial-scale=1'> "+ cEoL
	cBody	 += " <title>Simple Theme</title> "+ cEoL
	cBody	 += " <link href='http://portaldocandidato.triunfoconcebra.com.br/pc/pedidocompras/multiColumnTemplate.css' rel='stylesheet' type='text/css'> "+ cEoL
	cBody	 += " <!-- HTML5 shim and Respond.js for IE8 support of HTML5 elements and media queries --> "+ cEoL
	cBody	 += " <!-- WARNING: Respond.js doesn't work if you view the page via file:// --> "+ cEoL
	cBody	 += " <!--[if lt IE 9]> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/html5shiv/3.7.2/html5shiv.min.js'></script> "+ cEoL
	cBody	 += "       <script src='https://oss.maxcdn.com/respond/1.4.2/respond.min.js'></script> "+ cEoL
	cBody	 += "     <![endif]--> "+ cEoL
	cBody += '<style>'+ cEoL
	cBody += 'table, th, td {'+ cEoL
	cBody += 'border: 1px solid black;'+ cEoL
	cBody += 'border-collapse: collapse;'+ cEoL
	cBody += '} '+ cEoL
	cBody += 'th, td { '+ cEoL
	cBody += 'padding: 5px; '+ cEoL
	cBody += '} '+ cEoL
	cBody += '</style> '+ cEoL
	cBody += " </head> "+ cEoL
	cBody += " <body> "+ cEoL

   /* if nTipo == 1
        cBody += "<p><a href='"+cURL+"/pdf?id="+cChave+"'>Clique aqui</a> para baixar o PDF do Pedido de Compras "+pdFilial+"-"+pdNumero+" para faturamento e entrega. </p>"+ cEoL
elseif nTipo == 2
       
endif*/

     cBody += "<p>Segue em anexo Pedido de Compra "+pdFilial+"-"+pdNumero+" para faturamento e entrega. </p>"+ cEoL

    cBody += "<p>A Nota Fiscal deve obedecer todas as informações constantes no referido pedido de compra.  </p>"+ cEoL

    //<b>Criterios para faturamento e emissao da Nota Fiscal:</b>
    cBody += "<p>"
    cBody += cBdy00 + "<br>"
    //    - Data limite para emissao da Nota Fiscal: <font color="#FF0000"> dia 25/Mes</font>
    cBody += cBdy01 + "<br>"
    //    - EMAIL EXCLUSIVO para envio de NF:  <a href="mailto:nfe@triunfoconcebra.com.br" >nfe@triunfoconcebra.com.br</a>
    cBody += cBdy02 + "<br>"
    //    - EMAIL EXCLUSIVO para envio de NF espec&iacute;ficas de manuten&ccedil;&atilde;o e peças veicular:  <a href="frotasnfe@triunfoconcebra.com.br" >frotasnfe@triunfoconcebra.com.br</a>'
    cBody += cBdy03 + "<br>"
    //    - Frete:
    cBody += cBdy04 + ' <font color="#FF0000">'+pdTpFrete+"</font><br>"
    //   - Carga / Descarga por conta do (a):
    cBody += cBdy05 +' <font color="#FF0000">'+pdRespC+ "</font><br>"
    //   -Endereco Para Entrega:
    cBody += cBdy06+ ' <font color="#FF0000">'+ alltrim(EndEnt)+"  "+Rtrim(CidEnt)+"  - "+EstEnt+" - CEP:" +Trans(Alltrim(CepEnt),PesqPict("SA2","A2_CEP")) + "</font><br>"
    //   - CNPJ Para Faturamento:
    cBody += cBdy07+ ' <font color="#FF0000">'+alltrim(transform(EmpCNPJ,"@R 99.999.999/9999-99"))+ "</font><br>"
    //   - Endereco Para Faturamento:
    cBody += cBdy08 + "<br>"
    //   - Endereco Para Faturamento: <fontcolor="#0000FF">Boleto Registrado e/ou Transferencia Bancaria ao CNPJ Titular da Conta.</font>
    cBody += cBdy09 + "<br>"
    //   - <font color="#0000FF">FISPQ deve ser enviada por e-mail junto a Nota Fiscal e Boleto.</font>
    cBody += cBdy10 + "<br>"
    cBody += "</p>"
    //Caso o pagamento seja por Depósito Bancário, favor descrever os Dados Bancários no campo “informações complementares constante no corpo do referido Documento Fiscal”.
    cBody += "<p>"+cBdy11+"</p>"+ cEoL
    //Destacar no campo de “Informações Complementares” da Nota Fiscal o número do respectivo Pedido de Compra.
    cBody += "<p>"+cBdy12+"</p>" +cEoL
    //NÃO É PERMITIDO caucionar qualquer contrato celebrado com a CONCEBRA
    cBody += "<p>"+cBdy13+"</p>" + cEoL
    //No caso da Nota Fiscal possuir “quantidade e/ou valores superior ao Pedido de Compra Liberado”
    cBody += "<p>"+cBdy14+"</p>" + cEoL

    cBody += "<p>"
    //É obrigatória a apresentação da FISPQ (Ficha de Informações de Segurança de Produtos Químicos)
    cBody += cBdy15 + "<br>"
    //   - Limpeza especificos para os concentrados de uso profissional;
        cBody += cBdy16 + "<br>"
    //   - Insumos de Obras: Betuminosos e Derivados (CAP / RC-1C / CBUQ;
        cBody += cBdy17 + "<br>"
    //   - Sinalizacao Horizontal: Tintas e Solventes;
        cBody += cBdy18 + "<br>"
    //   - Poda Quimica: Defensivos Nao Agricolas;
        cBody += cBdy19 + "<br>"
    //      - Poda Mecanizada: Oleos e Lubrificantes.
    cBody += cBdy20 + "<br>"
    cBody += "</p>" + cEoL
    //Em atendimento ao item 8.4.3, alínea “e” da Norma NBR-ISO-9001-2015
    cBody += "<p>" +cBdy21 + "</p>" + cEoL
    cBody += "<p>" + cEoL
    //As Empresas TRIUNFO nao pactuam com praticas contrarias ao <b>Programa de Integridade (Compliance)</b> e preve no <b>Codigo e Conduta e Politica Anticorrupcao</b> interno, a forma como fazemos negocio e nos relacionamentos
    cBody += alltrim(cBdy22) + " "
    //com nossos Colaboradores e Parceiros (Fornecedores e Terceiros) e Agentes Publicos. Por isso, incentivamos que adotem condutas compativeis as nossas Politicas dando conhecimento a todas as pessoas que atuam de alguma forma em nome da TRIUNFO CONCEBRA
    cBody += alltrim(cBdy23) + " "
    //e que, diante de qualquer irregularidade suspeita ou identificada, utilizem o canal confidencial para realizacao de denuncias anonimas atraves dos seguintes contatos:
    cBody += alltrim(cBdy24)
    cBody += "</p>" + cEoL
    //-<b>0800-721-0756<\b> ou site  <a href="http:// www.canalconfidencialtriunfo.com" target="_blank" > www.canalconfidencialtriunfo.com</a>
    cBody += "<p>"+cBdy25+"</p>" + cEoL
    //Desde já agradeço pela sua atenção e contamos com a sua colaboração!
    cBody += "<p>"+cBdy26+"</p>" + cEoL
    // <i><font color="#FF0000"> “A Concebra nao e contribuinte do ICMS. Somos consumidor final!”</i></font>
    cBody += '<p>'+cBdy27+'</p>' + cEoL
    cBody += "</body>"+ cEoL

    nPos := At(":",cSMTPAddr)
if nPos > 0
        cSMTPAddr := SubStr(cSMTPAddr,1,nPos - 1)
endif

    nPos := At(":",cPopAddr)
if nPos > 0
        cPopAddr := SubStr(cPopAddr,1,nPos - 1)
endif

    // Instancia um novo TMailManager
    oServer := tMailManager():New()
    //oServer:set(lAuth)// Usa Auth?
    oServer:setUseSSL(lSSL)// SSL?
    oServer:SetUseTLS(lTLS)// TLS?
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

    // Define o Timeout SMTP
if oServer:SetSMTPTimeout(nSMTPTime) != 0

        lEnvio := .F.
endif

    // Conecta ao servidor
    nErr := oServer:smtpConnect()
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.
endif

    // Realiza autenticacao no servidor
    nErr := oServer:smtpAuth(cUser, cPass)
if nErr <> 0

        oServer:smtpDisconnect()
        lEnvio := .F.

endif

    // Cria uma nova mensagem (TMailMessage)
    oMessage 		  := tMailMessage():new()
    oMessage:clear()
    oMessage:cFrom    := AllTrim(cUser)
    oMessage:cTo      := cCC
    oMessage:cCC      := '' //AllTrim(GetMv("MV_RELFROM"))
    oMessage:cBCC     := cBcc
    oMessage:cSubject := cAssunto
    oMessage:cBody    := cBody

if !Empty(cFile) .And. oMessage:AttachFile( cFile ) < 0
        lEnvio := .F.
endif

    // Envia a mensagem
    nErr := oMessage:send(oServer)

if nErr <> 0
        //if lGrvLog
        //    u_GwLog("JobSendMail.log","[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr) + cEoL)
        //endif
        //MsgInfo()
        oServer:smtpDisconnect("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr),"SendMail")
        lEnvio := .F.

endif

    // Disconecta do Servidor
    oServer:smtpDisconnect()


    dtEnvio := Date()
    //Gravar tabela ZZH
    DbSelectArea("ZZH")
    ZZH->(DbSetOrder(1))//ZZH_FILIAL, ZZH_NUM, ZZH_FORNEC, ZZH_LOJA, R_E_C_N_O_, D_E_L_E_T_

if ZZH->(DbSeek(pdFilial+pdNumero+pdFornece+pdLoja))
        //Alteracao
        ZZH->(RecLock("ZZH",.F.))
        ZZH->ZZH_ENVI := lEnvio
	if lEnvio
            ZZH->ZZH_DTENVI := dtEnvio
	else
            ZZH->ZZH_DTENVI := StoD("")
	endif

        ZZH->(MsUnlock())

endif
//Elimina o PDF
fEliZZH(pdFilial,pdNumero,pdFornece,pdLoja)

    restArea(aArea)
return

static function fEliZZH(pdFilial,pdNum,pdForn,pdLoja)
    local aArea := getArea()
    //Define o diretorio para salvar os PDFs
    local cDir := GetMV("MV_XENVDIR",,"\pedidos\")

    DbSelectArea("ZZH")
    ZZH->(DbSetOrder(1))//ZZH_FILIAL, ZZH_NUM, ZZH_FORNEC, ZZH_LOJA, R_E_C_N_O_, D_E_L_E_T_

	if ZZH->(DbSeek(pdFilial+pdNum+pdForn+pdLoja))

        pdArquivo := ZZH->ZZH_ARQUIV

	endif

    cPathRelativo := cDir+alltrim(pdArquivo)+".pdf"

    lArquivo := FILE(cPathRelativo)
	if lArquivo
        nErase := FErase( cPathRelativo, , .F. )
		if nErase == 0 .and. !(FILE(cPathRelativo))
            ZZH->(RecLock("ZZH",.F.))
            ZZH->ZZH_ELIMIN := .T.
            ZZH->ZZH_DTELIM := date()
            ZZH->(MsUnlock())
		endif
	endif


    restArea(aArea)
return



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
