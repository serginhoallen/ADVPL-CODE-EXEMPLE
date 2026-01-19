#Include 'Protheus.ch'
#include "Topconn.ch"

/*/{Protheus.doc} KLLR100
Rotina para gerar planilha de conferência pós-virada.
@type function
@author Mauro - Solutio
@since 20/04/2022
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function KLLR100()

    Private _dData    := ""
    Private cPerg     := "KLLR100"+SPACE(3)
    Private oReport

    If !Pergunte(cPerg,.T.)
        Return()
    EndIf

    _dData := MV_PAR01 // DTOS(MV_PAR01)

    OReport := RptStruc(OReport)

    OReport:printDialog()

Return


Static Function RptStruc(OReport)

    Local cTitulo   := "Conferencia Pos-Virada"
    Local cHelp     := "Conferencia Pos-Virada"
    Local oSection1

    // Instanciando a classe TReport
    oReport := TReport():New( cPerg, cTitulo, cPerg, {|oReport| RPrint(oReport)},cHelp)
    oReport:ShowParamPage()
    oReport:lParamPage := .F.
    
    // Sessão
    oSection1 := TRSection():New(oReport, "Produtos", {"SB1"})

    //TRCell():New( <oParent> , <cName> , <cAlias> , <cTitle> , <cPicture> , <nSize> , <lPixel> , <bBlock> , <cAlign> , <lLineBreak> , <cHeaderAlign> , <lCellBreak> , <nColSpace> , <lAutoSize> , <nClrBack> , <nClrFore> , <lBold> ) ?
    TRCell():New(oSection1, "FILIAL",       "SB1",  "Filial")
    TRCell():New(oSection1, "CODIGO",       "SB1",  "Codigo",,9)
    TRCell():New(oSection1, "DESCRICAO",    "SB1",  "Descricao")
    TRCell():New(oSection1, "LOCAL",        "SB1",  "Local")
    
    TRCell():New(oSection1, "QFIM",         "SB1",  "Qtd. Fim Mes")
    TRCell():New(oSection1, "VFIM1",        "SB1",  "Vlr.Final")
    TRCell():New(oSection1, "QINI",         "SB1",  "Qtd.Inic.Mes")
    TRCell():New(oSection1, "VINI1",        "SB1",  "Sld.Ini.Mes")
    
Return (oReport)


Static Function RPrint( oReport)

    Local oSecao1 := oReport:Section(1)

    oSecao1:BeginQuery()

        BeginSQL Alias 'KLLSB1'

            SELECT SB2.B2_FILIAL FILIAL, SB2.B2_COD CODIGO, SB1.B1_DESC DESCRICAO, SB2.B2_LOCAL LOCAL, 
            SB2.B2_QFIM QFIM, SB2.B2_VFIM1 VFIM1, 
            ISNULL(SB9.B9_QINI,0) AS QINI, ISNULL(SB9.B9_VINI1,0) AS VINI1
            FROM %table:SB2% SB2
                LEFT OUTER JOIN %table:SB9% SB9 ON 
                SB9.B9_FILIAL = SB2.B2_FILIAL 
                AND SB9.B9_COD = SB2.B2_COD 
                AND SB9.B9_LOCAL = SB2.B2_LOCAL
                AND SB9.%notDel%
                //AND SB9.B9_DATA = '20220331'
                AND SB9.B9_DATA = %Exp:_dData%
                INNER JOIN %table:SB1% SB1 ON 
                SB1.B1_COD = SB2.B2_COD 
                AND SB1.%notDel%
            WHERE SB2.%notDel%

        EndSQL

    oSecao1:EndQuery()

    oSecao1:Print()

    KLLSB1->(DbCloseArea())

Return()
