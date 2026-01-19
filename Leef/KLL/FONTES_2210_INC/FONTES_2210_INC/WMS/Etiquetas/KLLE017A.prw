#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"
#INCLUDE "APVT100.CH"

#Define ENTER  Chr(10) + Chr (13) // SALTO DE LINHA (CARRIAGE RETURN + LINE FEED)

/*/{Protheus.doc} KLLE017A
//Rotina para geracao e impressao de etiquetas de expedicao
@author Rafael Scheibler
@since 23/04/2021
@version 12.1.25
@type function
/*/
User Function KLLE017A()

Local cQuery   := ""

Private cPerg   := PadR("KLLE017A",10)
Private cTitulo :=  "Impressão de Etiquetas - Expedição"

If !Pergunte(cPerg,.T.) //Apenas Documento e Série
	Return()
EndIf

if (SELECT("TMP") <> 0)
	TMP->(dbCloseArea())
endif

cQuery := "SELECT DISTINCT SC5.C5_FILIAL,SC5.C5_NUM,SF2.F2_EMISSAO,SF2.F2_HORA,SF2.F2_PBRUTO,SF2.F2_TRANSP,SF2.F2_DOC,SF2.F2_SERIE,SF2.F2_CLIENTE,SF2.F2_LOJA, "
cQuery += "       SC5.C5_VOLUME1,SC5.C5_VOLUME2,SC5.C5_VOLUME3,SC5.C5_VOLUME4,  "
cQuery += "       SC5.C5_ESPECI1,SC5.C5_ESPECI2,SC5.C5_ESPECI3,SC5.C5_ESPECI4 "
       
cQuery += "FROM "+RetSqlName("SC5")+" SC5 "
cQuery += "     INNER JOIN "+RetSqlName("SC6")+" SC6 ON SC6.C6_FILIAL = SC5.C5_FILIAL AND SC6.C6_NUM = SC5.C5_NUM  "
cQuery += "     INNER JOIN "+RetSqlName("SF2")+" SF2 ON SF2.F2_FILIAL = SC5.C5_FILIAL AND SF2.F2_DOC = SC6.C6_NOTA AND SF2.F2_SERIE = SC6.C6_SERIE  "

cQuery += "WHERE SC5.D_E_L_E_T_ <> '*' AND SC6.D_E_L_E_T_ <> '*'  AND SF2.D_E_L_E_T_ <> '*'  "
cQuery += "AND SC6.C6_NOTA <> ' '  "

cQuery += "AND SF2.F2_DOC = '"+MV_PAR01+"' "
cQuery += "AND SF2.F2_SERIE = '"+MV_PAR02+"' "

cQuery += "AND SC6.C6_ENTREG >= '20190920'  "
cQuery += "ORDER BY SC5.C5_FILIAL,SC5.C5_NUM"

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "TMP", .F., .F. )

DbSelectArea("TMP")
TMP->(DbGoTop())

nTotReg := Contar("TMP","!Eof()")
TMP->(DbGoTop())

lContinua := .t.
aCliente  := {}

if nTotReg > 0

    //Dados do Cliente
    DBSelectArea("SA1")
    DBSetOrder(1)
    if DBSeek(xFilial("SA1")+TMP->F2_CLIENTE+TMP->F2_LOJA)
        lContinua := .t.

        _cCliente := alltrim(SA1->A1_NOME)      //CLIENTE
        _cEndCli  := alltrim(SA1->A1_END)       //ENDERECO
        _cComplem := alltrim(SA1->A1_COMPLEM)   //COMPLEMENTO
        _cEstado  := alltrim(SA1->A1_EST)       //ESTADO
        _cMunicip := alltrim(SA1->A1_MUN)       //MUNICIPIO
        _cBairro  := alltrim(SA1->A1_BAIRRO)    //BAIRRO
        _cCEP     := alltrim(SA1->A1_CEP)       //CEP

        aCliente := {_cCliente,_cEndCli,_cComplem,_cEstado,_cMunicip,_cBairro,_cCEP}

    endif

    //Dados da Transportadora
    DBSelectArea("SA4")
    DBSetOrder(1)
    IF DBSeek(xFilial("SA4")+TMP->F2_TRANSP)
        lContinua := .t.

        _cTransp := alltrim(SA4->A4_NOME) //NOME DA TRANSPORTADORA

        aTransp := {_cTransp}

    ENDIF

    //Verifica se há Volumes no WMS
    DBSelectArea("DCU")
    DBSetOrder(2)  //DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODMNT+DCU_CODVOL
    IF DBSEEK(xFilial("DCU")+ Padr ( "" , TAMSX3("DCU_CARGA")[1] ) + TMP->C5_NUM )
        //USA INFO DO WMS

    ELSE
        //USA INFO DO PEDIDO
        _nTotVol := TMP->C5_VOLUME1 + TMP->C5_VOLUME2 + TMP->C5_VOLUME3 + TMP->C5_VOLUME4
        PrintEti(MV_PAR03)
    ENDIF

else
    MsgAlert("Não há dados para imprimir.","A T E N Ç Ã O")
ENDIF

/*
nCount := 0

    If !TMP->( EOF() )

        While TMP->(!EOF())

            //Procura Produto na SA7
            DBSelectArea("SA7")
            DBSetOrder(1) //A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO
            IF DBSeek(xFilial("SA7")+TMP->F2_CLIENTE+TMP->F2_LOJA+TMP->D2_COD) .AND. !EMPTY(SA7->A7_CODCLI)
                _cCodCli := ALLTRIM(SA7->A7_CODCLI)
            ELSE
                _cCodCli := ""
            ENDIF

            //Dados do Produto para a Etiqueta
            _cCodKLL := ALLTRIM(TMP->D2_COD)
            _cDescri := ALLTRIM(POSICIONE("SB1",1,xFilial("SB1")+TMP->D2_COD,"SB1->B1_DESC"))
            _cQuantV := CVALTOCHAR(TMP->DCV_QUANT)

            _cDocum  := TMP->F2_DOC
            _cPedido := TMP->D2_PEDIDO
            _cData   := DTOC(STOD(TMP->F2_EMISSAO))
            _cVolum  := CVALTOCHAR(nCount) + "/" + CVALTOCHAR(nTotReg)

            //Envia para impressão
            aPrint := {_cCodCli,_cCodKLL,_cDescri,_cQuantV,_cDocum,_cPedido,_cData,_cVolum}

            //Processa( {||PrintEti(aCliente,aTransp,aPrint) }, "Imprimindo etiquetas" ,"Aguarde...." )
            PrintEti(aCliente,aTransp,aPrint)

            Exit 

            //TMP->(DBSKIP())
        EndDo //TMP

    Else
		MsgInfo("Conforme parâmetros informados não foi encontrado nenhum registro!")
    EndIf
*/

TMP->(dbCloseArea())

Return()



/*/{Protheus.doc} PrintEti
//Processamento de impressao de etiquetas - preparando objetos para impressao
//de etiquetas modelo grafico
@author Rafael Scheibler
@since 23/04/2021
@version 1.0

@param: nQtdVol = Quantidade de volumes (totais)
@param: nQtdPrn = Quantidade de impressões por etiqueta (MV_PAR03)

@type function
/*/
Static Function PrintEti(nQtdPrn)

Local cLogoNew  := "\logos\logo_kllsaf.bmp" //Logo novo KLL - SAF Holland Group (622L x 191A)
Local aSM0Data  := FWSM0Util():GetSM0Data()

//Box 1 - CABEÇALHO
Local b1lin1 := 010
Local b1col1 := 015
Local b1alt  := b1lin1 + 36
Local b1larg := 550

//Box 2 - DESTINATÁRIO
Local b2lin1 := b1alt //FIM DO BOX 1
Local b2col1 := 015
Local b2alt  := b1alt + 45
Local b2larg := 445

//Box 3 - PEDIDO - MESMA LINHA DO BOX 2
Local b3lin1 := b1alt //FIM DO BOX 1
Local b3col1 := 445
Local b3alt  := b1alt + 45 + 25 + 25
Local b3larg := 550

//Box 4 - DESCRICAO PRODUTO
Local b4lin1 := b2alt //FIM DO BOX 1
Local b4col1 := 015
Local b4alt  := b2alt + 25 + 25
Local b4larg := 445

//Box 5 - PRODUTO CLIENTE
Local b5lin1 := b3alt //FIM DO BOX 1
Local b5col1 := 015
Local b5alt  := b3alt + 100
Local b5larg := 290

//Box 6 - PRODUTO KLL
Local b6lin1 := b3alt //FIM DO BOX 1
Local b6col1 := 290
Local b6alt  := b3alt + 100
Local b6larg := 550

//Box 7 - PRODUTO KLL
Local b7lin1 := b6alt //FIM DO BOX 1
Local b7col1 := 290
Local b7alt  := b6alt + 25
Local b7larg := 550


Local nBorda := "-6" //BORDA BOX

//Logo KLL
Local loglarg := 105
Local logalt  := loglarg / 3.2565445

Local cEmpresa   := ""
Local cEndereco  := ""
Local cMunicipio := ""
Local cBairro    := ""
Local cCEP       := ""
Local cEstado    := ""
Local cTelefone  := ""

Local i

Private cFilePrint		:= "etiq_expvol2_"+DtoS( dDataBase ) + StrTran(Time(),":","")
Private cPathInServer	:= "\spool\"
Private aDevice			:= {}

Private oPrinter	  	:= Nil
Private oSetup  		:= Nil

Private lAdjustToLegacy := .F.
Private lDisableSetup  	:= .T.

Private cSession		:= GetPrinterSession()
Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )


//APAGAR QUANDO TERMINAR O DESENVOLVIMENTO
aCliente[3] := "APTO 300 - TORRE 2"
aPrint[1]   := "2W0701166BABCDE"

aAdd(aDevice,"DISCO") // 1
aAdd(aDevice,"SPOOL") // 2
aAdd(aDevice,"EMAIL") // 3
aAdd(aDevice,"EXCEL") // 4
aAdd(aDevice,"HTML" ) // 5
aAdd(aDevice,"PDF"  ) // 6

nLocal       	:= 2
nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
oSetup := FWPrintSetup():New( nFlags , cFilePrint )

oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
oSetup:SetPropert(PD_ORIENTATION , nOrientation)
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})

lAdjustToLegacy := .F.
lDisableSetup   := .T.
lViewPDF        := .T.
lPdfAsPng       := .T.

oPrinter := FWMSPrinter():New( cFilePrint , IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]
oPrinter:SetLandscape()
                    
_cFonte := "Courier" //Fonte padrão das etiquetas

//Fontes etiqueta de fracionamento
oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
oFont06N := TFont():New(_cFonte,09,06,,.T.,,,,,.F.,   ,.F.)
oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
oFont08N := TFont():New(_cFonte,09,08,,.T.,,,,,.F.,   ,.F.)
oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)

oFont13N := TFont():New(_cFonte,09,13,,.T.,,,,,.F.,   ,.F.)
oFont18N := TFont():New(_cFonte,09,18,,.T.,,,,,.F.,   ,.F.)

oFont20N := TFont():New(_cFonte,10,20,,.T.,,,,,.F.,   ,.t.)

//Dados para o cabeçalho
For i:=1 to len(aSM0Data)

    if "M0_NOMECOM" $ aSM0Data[i,1]
        cEmpresa := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_BAIRENT" $ aSM0Data[i,1]
        cBairro := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_ENDENT" $ aSM0Data[i,1]
        cEndereco := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_CIDENT" $ aSM0Data[i,1]
        cMunicipio := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_ESTENT" $ aSM0Data[i,1]
        cEstado := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_CEPENT" $ aSM0Data[i,1]
        cCEP := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_ESTENT" $ aSM0Data[i,1]
        cEstado := UPPER(ALLTRIM(aSM0Data[i,2]))
    endif

    if "M0_TEL" $ aSM0Data[i,1] .and. empty(cTelefone)
        cTelefone := "+55 " + TRANSFORM(ALLTRIM(aSM0Data[16,2]),"@R 99 9999-9999")
    endif

Next i

    oPrinter:StartPage()

    //CABEÇALHO
    oPrinter:Box( b1lin1, b1col1, b1alt, b1larg, nBorda)
    oPrinter:SayBitmap(b1lin1 + 2,b1col1 + 2 ,cLogoNew,loglarg,logalt)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

    nLin := b1lin1 + 10
    nCol := b1col1 + 115
    oPrinter:Say(nLin,nCol, alltrim(cEmpresa) ,oFont10N)
    nLin += 6

    oPrinter:Say(nLin,nCol, alltrim(cEndereco) ,oFont06N)
    nLin := nLin + 5
    oPrinter:Say(nLin,nCol, alltrim(cBairro) + " CEP: " + alltrim(cCEP) ,oFont06N)
    nLin := nLin + 5
    oPrinter:Say(nLin,nCol, alltrim(cMunicipio) + "/" + alltrim(cEstado) ,oFont06N)
    nLin := nLin + 5
    oPrinter:Say(nLin,nCol, alltrim(cTelefone) ,oFont06N)

    //DESTINATARIO
    oPrinter:Box( b2lin1, b2col1, b2alt, b2larg, nBorda)
    nLin := b2lin1 + 8
    nCol := b2col1 + 2
    oPrinter:Say(nLin,nCol, "Destinatário:" ,oFont06N)

    nLin := nLin + 8
    oPrinter:Say(nLin,nCol, aCliente[1] ,oFont10N)

    nLin := nLin + 8
    oPrinter:Say(nLin,nCol, "Endereço:" ,oFont06N)

    nLin := nLin + 8
    if !EMPTY(aCliente[3])
        oPrinter:Say(nLin,nCol, aCliente[2] +" - "+ aCliente[3] ,oFont10N)
    else
        oPrinter:Say(nLin,nCol, aCliente[2] ,oFont10N)
    endif

    nLin := nLin + 8
    oPrinter:Say(nLin,nCol, "BAIRRO: " + aCliente[6] +" - "+ aCliente[5] +"/"+ aCliente[4] + " CEP: " + aCliente[7] ,oFont10N)


    //PEDIDO
    oPrinter:Box( b3lin1, b3col1, b3alt, b3larg, nBorda)
    nLin := b3lin1 + 8
    nCol := b3col1 + 2
    oPrinter:Say(nLin,nCol, "Pedido:" ,oFont06N)
    
    nLin := nLin + 14
    oPrinter:Say(nLin,nCol, aPrint[6] ,oFont18N)

    nLin := nLin + 20
    oPrinter:Say(nLin,nCol, "Documento:" ,oFont06N)

    nLin := nLin + 14
    oPrinter:Say(nLin,nCol, aPrint[5] ,oFont18N)

    nLin := nLin + 20
    oPrinter:Say(nLin,nCol, "Data:" ,oFont06N)

    nLin := nLin + 14
    oPrinter:Say(nLin,nCol, aPrint[7] ,oFont18N)

    //DESCRICAO PRODUTO
    oPrinter:Box( b4lin1, b4col1, b4alt, b4larg, nBorda)

    nLind := mlcount(aPrint[3],50,,.t.)

    nLin := b4lin1 + 8
    nCol := b4col1 + 2
    oPrinter:Say(nLin,nCol, "Descrição:" ,oFont06N)
    
    For i:=1 to nLind
        nLin := nLin + 15
        oPrinter:Say(nLin,nCol, memoline(aPrint[3],50,i,,.t.) ,oFont13N)
    Next i

    //Cod. Cliente + CODBAR
    oPrinter:Box( b5lin1, b5col1, b5alt, b5larg, nBorda)
    oPrinter:Box( b6lin1, b6col1, b6alt, b6larg, nBorda)

    if !empty(aPrint[1])

        nLin := b5lin1 + 8
        nCol := b5col1 + 2
        oPrinter:Say(nLin,nCol, "Referência:" ,oFont06N)

        nLin := nLin + 20
        nCol := nCol + 60

        //oPrinter:Say(nLin,nCol, aPrint[1] ,oFont18N)

        //Codigo de barras PEDIDO DE VENDAS
        nWidth		:= 3 //Numero da Largura da barra. Default 0.025
        nHeigth		:= 35 //Numero da Altura  da barra. Default 1.5
        nTotalWidth := 148

        //nLin := nLin + 10
		oPrinter:Code128( nLin ,nCol , aPrint[1] , nWidth, nHeigth ,.T.,oFont18N,nTotalWidth)

    endif

    nLin := b5alt - 1
    nCol := b5col1 + 2
    oPrinter:Say(nLin,nCol, "Exclusivo para código do CLIENTE" ,oFont06N)

    //Cod. KLL + CODBAR
    nLin := b6lin1 + 8
    nCol := b6col1 + 2
    oPrinter:Say(nLin,nCol, "Referência KLL:" ,oFont06N)

    nLin := nLin + 20
    nCol := nCol + 60

    //oPrinter:Say(nLin,nCol, aPrint[1] ,oFont18N)

    //Codigo de barras PEDIDO DE VENDAS
    nWidth		:= 3 //Numero da Largura da barra. Default 0.025
    nHeigth		:= 35 //Numero da Altura  da barra. Default 1.5
    nTotalWidth := 148

    //nLin := nLin + 10
    oPrinter:Code128( nLin ,nCol , aPrint[2] , nWidth, nHeigth ,.T.,oFont18N,nTotalWidth)
    
    //BOX - VOLUMES
    oPrinter:Box( b7lin1, b7col1, b7alt, b7larg, nBorda)
    nLin := b7lin1 + 10
    nCol := b7col1 + 2
    oPrinter:Say(nLin,nCol, "Volume:" ,oFont06N)

    nLin := nLin + 10
    nCol := nCol + 30
    oPrinter:Say(nLin,nCol, aPrint[8] ,oFont18N)

    oPrinter:EndPage()
    oPrinter:Preview() // Abre preview

Return
