#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWCOMMAND.CH"

#Include "FwPrintSetup.ch"

#Include "Totvs.ch"
#Include "RptDef.CH"

/*/{Protheus.doc} KLLNS01
Rotina de Geração de Numeros de Série KLL

@type function
@author Rafael Scheibler
@since 18/08/2021
@version P12.1.25

@return char
/*/

User function KLLNS01()

Local aPergs   := {}
Local cOP      := SPACE(TamSX3("ZZS_OP")[1])
Local nQuant   := 0

    While .t.

        aPergs   := {}
        cOP      := SPACE(TamSX3("ZZS_OP")[1])
        nQuant   := 0

        aAdd(aPergs, {1, "Digite a OP:"     , cOP   , ""        , ".T."       , "SC2KLL", ".T.", 80, .T.})
        aAdd(aPergs, {1, "Informe Quant:"   , nQuant, "@E 9,999", "Positivo()", ""      , ".T.", 80, .T.})
        
        If ParamBox(aPergs, "Informe os parâmetros", , , , , , , , , .F., .F.) //Sem Salvamento
            xProcessa()
        Else
            Exit
        EndIf

    Enddo

    MsgAlert("Rotina encerrada!", "ATENÇÃO")

Return

//Rotina de Impressão das etiquetas de Nro Série
Static Function xProcessa()

Local lContinua  := .f.
Local cCategoria := ""
Local cProduto   := ""

DbSelectArea("SC2")
DBSetOrder(1)
IF DBSEEK(xFilial("SC2")+MV_PAR01)
    _nQuant := SC2->C2_QUANT
    lContinua := .t.
ELSE
    MsgAlert("Não foi possível localizar dados da OP!", "ATENÇÃO")
ENDIF

IF lContinua
    lContinua := xValQtde(_nQuant,MV_PAR02) //Verificará se pode imprimir a quantidade
ELSE
    MsgAlert("Inconsistência na quantidade solicitada. Verifique!", "ATENÇÃO")
ENDIF

//Busca dados fundamentais no Cadastro de Produto
IF lContinua
    DbSelectArea("SB1")
    DbSetOrder(1)
    IF DBSEEK(xFilial("SB1")+SC2->C2_PRODUTO)

        cProduto := SB1->B1_COD

        //Verifica se os dados básicos estão preenchidos
        IF EMPTY(SB1->B1_ECATEG)
            MsgAlert("Inconsistência de Cadastro do Produto. Verifique!", "ATENÇÃO")
            lContinua := .f.
        ELSE
            cCategoria := SB1->B1_ECATEG
        ENDIF

    ELSE
        MsgAlert("Não foi possível localizar o Produto!", "ATENÇÃO")
        lContinua := .f.
    ENDIF
ENDIF

IF lContinua //Pode gerar/imprimir etiqueta
   lContinua :=  U_xPrnNS(MV_PAR01,MV_PAR02,cProduto,cCategoria,.F.) //PREVER OUTROS DADOS
ENDIF

Return

//Rotina que vai validar se quantidade solicitada pode ser impressa
Static Function xValQtde(nQtdOP,nQtdImp)

Local lRet   := .f.
Local cQuery := ""
Local nQtdJI := 0 //Quantidade já impressa para a OP
Local cAlias := ""

cQuery := "SELECT COUNT(*) IMP FROM "+RetSqlName("ZZS")+" WHERE D_E_L_E_T_ <> '*' AND ZZS_OP = '"+MV_PAR01+"' "
TCQuery cQuery New Alias ( cAlias := GetNextAlias() )

nQtdJI := (cAlias)->IMP
(cAlias)->( DbCloseArea() )

IF (nQtdOP-nQtdJI) >= nQtdImp .and. (nQtdOP-nQtdJI) > 0
    lret := .t.
ELSE
    MsgAlert("Quantidade inválida! Você só pode imprimir "+CValToChar(nQtdOP-nQtdJI)+" ", "ATENÇÃO")
    lRet := .f.
ENDIF

Return lRet

//ROTINA DE IMPRESSÃO DE NROS DE SÉRIE
User Function xPrnNS(cOP,nQuan,cProduto,cCategoria,lReimp)

Local cDia := Day2Str(Date())
Local cMes := Month2Str(Date())
Local cAno := substr(Year2Str(Date()),3,2)
Local i
Local lRet := .f.

Private cFilePrint		:= "nserie"+alltrim(cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
Private cPathInServer	:= "\spool\"
Private aDevice			:= {}

Private oPrinter	  	:= Nil
Private oSetup  		:= Nil

Private lAdjustToLegacy := .F.
Private lDisableSetup  	:= .T.

Private cSession		:= GetPrinterSession()
Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )

aAdd(aDevice,"DISCO") // 1
aAdd(aDevice,"SPOOL") // 2
aAdd(aDevice,"EMAIL") // 3
aAdd(aDevice,"EXCEL") // 4
aAdd(aDevice,"HTML" ) // 5
aAdd(aDevice,"PDF"  ) // 6

nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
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

oPrinter:SetPortrait()
                    
_cFonte := "Courier" //Fonte padrão das etiquetas

//Fontes etiqueta de fracionamento
oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
oFont15N := TFont():New(_cFonte,18,15,,.T.,,,,,.F.,   ,.F.)

//Posiciona no registro da Categoria - depois só atualiza um a um
DBSelectArea("ZZR")
DBSetOrder(1)
IF DBSeek(xFilial("ZZR")+cCategoria)

    lRet := .t.

    For i:=1 to nQuan

        if !lReimp
            _cUltimo   := SubStr(ZZR->ZZR_USERG, 8, 3)
            
            IF EMPTY(_cUltimo)
                _cUltimo := "001"
            ELSEIF _cUltimo == "999"
                _cUltimo := "001"
            ELSE
                _cUltimo := SOMA1(_cUltimo)
            ENDIF

            _cNumSeri := cCategoria+cDia+cMes+cAno+_cUltimo

            RecLock("ZZR", .F.)
                ZZR->ZZR_USERG := _cNumSeri
            MsUnlock()

            //GRAVA O REGISTRO NA ZZS
            RecLock("ZZS", .T.)
                ZZS->ZZS_FILIAL := xFilial("ZZS")
                ZZS->ZZS_NUM    := _cNumSeri
                ZZS->ZZS_DATA   := DATE()
                ZZS->ZZS_HORA   := substr(time(),1,5)
                ZZS->ZZS_USER   := RetCodUsr()
                ZZS->ZZS_OP     := MV_PAR01
            MsUnlock()

        else

            //Pega dados da Tabela Temporária atual ...
            If Select( cTMP ) > 0
                
                _cNumSeri := (cTMP)->NROSER
                
            EndIf

        endif

        nLin := 25
        nCol := 35

        //Impressao na Etiqueta 7 x 4.5
        oPrinter:StartPage()

            oPrinter:Say(nLin,nCol,"SERIAL: " + _cNumSeri ,oFont10N)
            nLin := nLin + 10

            //Codigo de barras - CB0 - ID  
            nWidth		:= 3 //Numero da Largura da barra. Default 0.025
            nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
            nTotalWidth := 130

            //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
            oPrinter:Code128( nLin ,nCol , alltrim(_cNumSeri) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

            nLin := nLin + 40
            oPrinter:Say(nLin,nCol,"OP: " + ALLTRIM(MV_PAR01) ,oFont10N)

        oPrinter:EndPage()

    Next i

ELSE

    MsgAlert("Esta categoria é inválida para impressão!", "ATENÇÃO")

ENDIF

//Imprimir o que gerou
oPrinter:Preview() //Imprime todas as etiquetas

Return lRet


//Conta eixos já emitidos na OP
Static Function xQEixos(_cOP)

Local cQuery := ""
Local cAlias := ""
Local nRet   := 0

    cQuery := "SELECT COUNT(*) COUNT FROM "+RetSqlName("ZZS")+" WHERE D_E_L_E_T_ <> '*' AND ZZS_OP = '"+_cOP+"' "

    TCQuery cQuery New Alias ( cAlias := GetNextAlias() )
    nRet := (cAlias)->COUNT
    (cAlias)->( DbCloseArea() )

Return nRet



//Opções do Cadastro de Produtos - Campo B1_ECATEG
User Function xECateg()

Local aArea   := GetArea()
Local cOpcoes := ""

DBSelectArea("ZZR")
DbSetOrder(1)
ZZR->(DBGotop())

While ZZR->(!EOF())
    cOpcoes += alltrim(ZZR->ZZR_CATEG) + "=" + alltrim(ZZR->ZZR_DESCRI) + ";"
    ZZR->(DbSkip())
EndDo

cOpcoes := (SubStr(cOpcoes, 1, Len(cOpcoes)-1))

RestArea(aArea)
Return cOpcoes
