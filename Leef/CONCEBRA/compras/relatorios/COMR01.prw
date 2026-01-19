#include "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CBRR05  ¦ Autor ¦ Joao Elso            ¦ Data ¦ 2020/04/23 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Relatorio de pedidos eliminados por residuo                 ¦¦¦
¦¦¦														                  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function COMR01()

    Local aArea := getArea()
    Local oReport

    Private cPerg := "COMR01"

    Private FilialDe
    Private FilialAte
    Private NumeroDe
    Private NumeroAte
    Private DataEmiDe
    Private DataEmiAte
    Private DataEliDe
    Private DataEliAte
    Private CCustoDe
    Private CCustoATe

    ////////////////////////////////////////////////////////////////////////
    ///Cria as perguntas no SX1
    ////////////////////////////////////////////////////////////////////////
    ValidPerg()


    Pergunte(cPerg,.F.)

    oReport := TReport():New(cPerg,"Relatorio Pedidos Eliminados por Residuo",cPerg,{|oReport| fDefReport(oReport)},"Relatorio com as informações Pedidos de Compras Eliminados Por Residuo")
    oReport:PrintDialog()

    restArea(aArea)
return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fDefReport  ¦ Autor ¦ Joao Elso        ¦ Data ¦ 2020/04/23 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Define a estrutura do relatorio							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

Static Function fDefReport(oReport)

    FilialDe    := MV_PAR01
    FilialAte   := MV_PAR02
    NumeroDe    := MV_PAR03
    NumeroAte   := MV_PAR04
    DataEmiDe   := MV_PAR05
    DataEmiAte  := MV_PAR06
    DataEliDe   := MV_PAR07
    DataEliAte  := MV_PAR08
    CCustoDe    := MV_PAR09
    CCustoATe   := MV_PAR10

    //TRCEll():New( oParent   , cName     , cAlias    , cTitle     , cPicture , nSize     , lPixel   ,
    //{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , ; lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
    oSection1 := TRSection():New(oReport,"Sintetico")
    TRCell():New(oSection1,"C7_FILIAL",,"Filial")
    TRCell():New(oSection1,"C7_NUM",,"Pedido")
    TRCell():New(oSection1,"C7_ITEM",,"Item",)
    TRCell():New(oSection1,"A2_COD",,"Fornecedor")
    TRCell():New(oSection1,"A2_NOME",,"Razão Social",,50,,,,.T.)
    TRCell():New(oSection1,"C7_TOTAL",,"Total","@E 9,999,999,999,999.99",18,.F.,,"LEFT")
    TRCell():New(oSection1,"DTELI",,"Data Eliminação")
    TRCell():New(oSection1,"TIPOELI",,"Tipo Eliminação")

    oSection1:SetPageBreak(.T.)

    fPrintSection(oReport,oSection1)

return

 /*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fPrintSection  ¦ Autor ¦ Joao Elso     ¦ Data ¦ 2019/12/03 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Imprime as secoes do relatorio   							  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

static function fPrintSection(oReport,oSection1,oSection2,oSection3,oSection4,DataContabil,aPrefixos)

    local cQuery := ""
    Local cEoL   := chr(13)+chr(10)

    FilialDe    := MV_PAR01
    FilialAte   := MV_PAR02
    NumeroDe    := MV_PAR03
    NumeroAte   := MV_PAR04
    DataEmiDe   := MV_PAR05
    DataEmiAte  := MV_PAR06
    DataEliDe   := MV_PAR07
    DataEliAte  := MV_PAR08
    CCustoDe    := MV_PAR09
    CCustoATe   := MV_PAR10

    cQuery := "SELECT SC7.C7_FILIAL,SC7.C7_NUM,SC7.C7_ITEM,SA2.A2_COD,SA2.A2_NOME,SC7.C7_TOTAL,ZZ6.ZZ6_DATA,ZZ6.ZZ6_TIPO "  + cEoL
    cQuery += "FROM "+RetSqlName("SC7")+" SC7" + cEoL
    cQuery += "INNER JOIN "+RetSqlName("SA2")+" SA2 ON SC7.C7_FORNECE = SA2.A2_COD AND SC7.C7_LOJA = SA2.A2_LOJA AND SC7.D_E_L_E_T_ = SA2.D_E_L_E_T_" + cEoL
    cQuery += "LEFT JOIN "+RetSqlName("ZZ6")+" ZZ6 ON ZZ6.ZZ6_FILIAL = SC7.C7_FILIAL AND ZZ6.ZZ6_NUM = SC7.C7_NUM AND ZZ6.ZZ6_ITEM = SC7.C7_ITEM AND ZZ6.D_E_L_E_T_ = SC7.D_E_L_E_T_" + cEoL
    cQuery += "WHERE SC7.D_E_L_E_T_ <> '*' AND SC7.C7_RESIDUO = 'S' " + cEoL
    cQuery += "AND SC7.C7_FILIAL BETWEEN '"+FilialDe+"' AND '"+FilialAte+"' " + cEoL
    cQuery += "AND SC7.C7_NUM BETWEEN '"+NumeroDe+"' AND '"+NumeroAte+"' " + cEoL
    cQuery += "AND SC7.C7_EMISSAO BETWEEN '"+DtoS(DataEmiDe)+"' AND '"+DtoS(DataEmiAte)+"' " + cEoL
    cQuery += "AND ZZ6.ZZ6_DATA BETWEEN '"+DtoS(DataEliDe)+"' AND '"+DtoS(DataEliAte)+"' " + cEoL
    cQuery += "AND SC7.C7_CC BETWEEN '"+CCustoDe+"' AND '"+CCustoATe+"'" +cEoL

    MemoWrite("C:\temp\COMR01.TXT",cQuery)

    cQuery := ChangeQuery(cQuery)

    if Select("XSC7") > 0
        XSC7->(DbCloseArea())
    endif

    TcQuery cQuery New Alias "XSC7"

    oSection1:Init()

    while XSC7->(!Eof())

        gdFilial := XSC7->C7_FILIAL
        gdNumero := XSC7->C7_NUM
        gdItem := XSC7->C7_ITEM
        gdFor := XSC7->A2_COD
        gdNome := XSC7->A2_NOME
        gdTotal := XSC7->C7_TOTAL
        gdDtEli := XSC7->ZZ6_DATA
        gdTpEli := iif(XSC7->ZZ6_TIPO == '2',"Automatico","Manual")

        oSection1:Cell("C7_FILIAL"):SetValue(gdFilial)
        oSection1:Cell("C7_NUM"):SetValue(gdNumero)
        oSection1:Cell("C7_ITEM"):SetValue(gdItem)
        oSection1:Cell("A2_COD"):SetValue(gdFor)
        oSection1:Cell("A2_NOME"):SetValue(gdNome)
        oSection1:Cell("C7_TOTAL"):SetValue(gdTotal)
        oSection1:Cell("DTELI"):SetValue(DtoC(StoD(gdDtEli)))
        oSection1:Cell("TIPOELI"):SetValue(gdTpEli)

        oSection1:Printline()

        XSC7->(DbSkip())
    enddo


    oSection1:Finish()
    oReport:ThinLine()

return

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ValidPerg  ¦ Autor ¦ Joao Elso         ¦ Data ¦ 2019/12/03 ¦¦¦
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

    u_xPutSx1(     cPerg,"01","Filial De              ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","XM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"02","Filial Ate             ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","XM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"03","Numero De              ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SC7","","","MV_PAR03","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"04","Numero Ate             ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SC7","","","MV_PAR04","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"05","Data de Emissao De     ?","."     ,"."       ,"mv_CH5","D",08,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"06","Data de Emissao Ate    ?","."     ,"."       ,"mv_CH6","D",08,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"07","Data de Eliminação De  ?","."     ,"."       ,"mv_CH7","D",08,0,0,"G","","","","","MV_PAR07","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"08","Data de Eliminação Ate ?","."     ,"."       ,"mv_CH8","D",08,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"09","Centro de Custo De     ?","."     ,"."       ,"mv_CH9","C",09,0,0,"G","","CTT","","","mv_CH9","","","","","","","","","","","","","","","","")
    u_xPutSx1(     cPerg,"10","Centro de Custo Ate    ?","."     ,"."       ,"mv_CHA","C",09,0,0,"G","","CTT","","","MV_PAR10","","","","","","","","","","","","","","","","")

    dbSelectArea(_sAlias)

Return