#Include 'Protheus.ch'
#include "Topconn.ch"

/*/{Protheus.doc} KLLR101
Rotina para gerar planilha de log das solicitoes ao armazem.
@type function
@author Mauro - Solutio
@since 20/04/2022
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function KLLR101()

    Private cPerg     := "KLLR101"
    Private oReport
    Private _dDataI := ""
    Private _dDataF := ""

    If !Pergunte(cPerg,.T.)
        Return()
    EndIf

    _dDataI := DTOC(MV_PAR01)
    _dDataF := DTOC(MV_PAR02)

    OReport := RptStruc(OReport)

    OReport:printDialog()

Return


Static Function RptStruc(OReport)

    Local cTitulo   := "Log das Solic. Armazem"
    Local cHelp     := "Log das Solic. Armazem"
    Local oSection1

    // Instanciando a classe TReport
    oReport := TReport():New( cPerg, cTitulo, cPerg, {|oReport| RPrint(oReport)},cHelp)
    oReport:ShowParamPage()
    oReport:lParamPage := .F.
    
    // Sessao
    oSection1 := TRSection():New(oReport, "Produtos", {"SB1"})

    //TRCell():New( <oParent> , <cName> , <cAlias> , <cTitle> , <cPicture> , <nSize> , <lPixel> , <bBlock> , <cAlign> , <lLineBreak> , <cHeaderAlign> , <lCellBreak> , <nColSpace> , <lAutoSize> , <nClrBack> , <nClrFore> , <lBold> ) ?
    TRCell():New(oSection1, "SANUMERO",         "SB1",  "SANUMERO")
    TRCell():New(oSection1, "CODIGO",           "SB1",  "CODIGO",,9)
    TRCell():New(oSection1, "PRODUTO",          "SB1",  "PRODUTO")
    TRCell():New(oSection1, "QUANT",            "SB1",  "QUANT")
    TRCell():New(oSection1, "OPER",             "SB1",  "OPERACAO")
    TRCell():New(oSection1, "TTAT_OPERATI",     "SB1",  "OPERATI")
    TRCell():New(oSection1, "TTAT_RECNO",       "SB1",  "RECNO")
    TRCell():New(oSection1, "TTAT_FIELD",       "SB1",  "CAMPO")
    TRCell():New(oSection1, "VLR_ANTERIOR",     "SB1",  "VALOR_ANTERIOR")
    TRCell():New(oSection1, "VLR_NOVO",         "SB1",  "VALOR_NOVO")
    TRCell():New(oSection1, "TTAT_USER",        "SB1",  "USUARIO")
    TRCell():New(oSection1, "TTAT_PROGRAM",     "SB1",  "PROGRAMA")
    TRCell():New(oSection1, "TTAT_DELET",       "SB1",  "DELETADO")
    TRCell():New(oSection1, "TTAT_DTIME",       "SB1",  "DATA-HORA")
    
Return (oReport)


Static Function RPrint( oReport)

    Local oSecao1 := oReport:Section(1)

    oSecao1:BeginQuery()

        BeginSQL Alias 'KLLSB1'

            SELECT	SCP.CP_NUM SANUMERO, 
                    SCP.CP_PRODUTO CODIGO, 
                    SB1.B1_DESC PRODUTO,
                    SCP.CP_QUANT QUANT, TAB.* 
            FROM (
                        SELECT '01-INCLUSAO ' OPER,
                        SCP0.TTAT_OPERATI,
                        SCP0.TTAT_RECNO,
                        SCP0.TTAT_FIELD, 
                        SCP0.TTAT_COLD VLR_ANTERIOR, 
                        SCP0.TTAT_CNEW VLR_NOVO, 
                        SCP0.TTAT_USER, 
                        SCP0.TTAT_PROGRAM,
                        SCP0.TTAT_DELET, 
                        TO_CHAR(SCP0.TTAT_DTIME, 'DD-MON-YYYY HH24:MI:SSxFF') TTAT_DTIME
                        FROM scp010_ttat_log SCP0
                        WHERE SCP0.TTAT_FIELD = 'CP_NUM' 
                        AND SCP0.TTAT_COLD is null 
                        AND SCP0.TTAT_CNEW is not null
                        AND SCP0.TTAT_DTIME >= to_date(%Exp:_dDataI%,'DD/MM/YYYY')
						AND SCP0.TTAT_DTIME <= to_date(%Exp:_dDataF%,'DD/MM/YYYY')
                UNION
                        SELECT '02-ALTERACAO' OPER,
                        SCP1.TTAT_OPERATI,
                        SCP1.TTAT_RECNO,
                        SCP1.TTAT_FIELD, 
                        SCP1.TTAT_COLD, 
                        SCP1.TTAT_CNEW, 
                        SCP1.TTAT_USER, 
                        SCP1.TTAT_PROGRAM,
                        SCP1.TTAT_DELET, 
                        TO_CHAR(SCP1.TTAT_DTIME, 'DD-MON-YYYY HH24:MI:SSxFF') TTAT_DTIME
                        FROM scp010_ttat_log SCP1
                        WHERE SCP1.TTAT_COLD is not null 
                        AND SCP1.TTAT_CNEW is not null 
                        AND SCP1.TTAT_COLD <> SCP1.TTAT_CNEW 
                        AND NOT SCP1.TTAT_FIELD = 'CP_STATSA' 
                        AND SCP1.TTAT_CNEW = 'L'
                        AND SCP1.TTAT_FIELD NOT IN ('CP_OK')
                        AND SCP1.TTAT_DTIME >= to_date(%Exp:_dDataI%,'DD/MM/YYYY')
						AND SCP1.TTAT_DTIME <= to_date(%Exp:_dDataF%,'DD/MM/YYYY')
                UNION
                        SELECT '03-LIBERACAO' OPER,
                        SCP2.TTAT_OPERATI,
                        SCP2.TTAT_RECNO,
                        SCP2.TTAT_FIELD, 
                        SCP2.TTAT_COLD, 
                        SCP2.TTAT_CNEW, 
                        SCP2.TTAT_USER, 
                        SCP2.TTAT_PROGRAM,
                        SCP2.TTAT_DELET, 
                        TO_CHAR(SCP2.TTAT_DTIME, 'DD-MON-YYYY HH24:MI:SSxFF') TTAT_DTIME
                        FROM scp010_ttat_log SCP2
                        WHERE SCP2.TTAT_COLD is not null 
                        AND SCP2.TTAT_CNEW is not null 
                        AND SCP2.TTAT_COLD <> SCP2.TTAT_CNEW 
                        AND ( SCP2.TTAT_FIELD = 'CP_STATSA' AND SCP2.TTAT_CNEW = 'L')
                        AND SCP2.TTAT_DTIME >= to_date(%Exp:_dDataI%,'DD/MM/YYYY')
						AND SCP2.TTAT_DTIME <= to_date(%Exp:_dDataF%,'DD/MM/YYYY')
                UNION
                        SELECT '04-ENTREGA ' OPER,
                        TO_CHAR(SD3.D3_QUANT)||' '||SD3.D3_UM,
                        SCP3.TTAT_RECNO,
                        ' ', 
                        ' ', 
                        ' ', 
                        SD3.D3_USUARIO, 
                        'MATA240',
                        SD3.D_E_L_E_T_, 
                        '99 - '||SD3.D3_EMISSAO
                        FROM scp010_ttat_log SCP3
                        INNER JOIN %table:SCP% SCP ON SCP.R_E_C_N_O_ = SCP3.TTAT_RECNO
                        INNER JOIN %table:SD3% SD3 ON SD3.D3_FILIAL = '0101' 
                        AND SD3.D3_NUMSA||SD3.D3_ITEMSA = SCP.CP_NUM||SCP.CP_ITEM
                        WHERE SCP3.TTAT_COLD is not null 
                        AND SCP3.TTAT_CNEW is not null 
                        AND SCP3.TTAT_COLD <> SCP3.TTAT_CNEW 
                        AND ( SCP3.TTAT_FIELD = 'CP_STATSA' AND SCP3.TTAT_CNEW = 'L')
                        AND SCP3.TTAT_DTIME >= to_date(%Exp:_dDataI%,'DD/MM/YYYY')
						AND SCP3.TTAT_DTIME <= to_date(%Exp:_dDataF%,'DD/MM/YYYY')
            ) TAB
            INNER JOIN %table:SCP% SCP ON SCP.R_E_C_N_O_ = TAB.TTAT_RECNO
            INNER JOIN %table:SB1% SB1 ON SB1.B1_COD = SCP.CP_PRODUTO
            ORDER BY TAB.TTAT_RECNO, TAB.TTAT_DTIME


        EndSQL

    oSecao1:EndQuery()

    oSecao1:Print()

    KLLSB1->(DbCloseArea())

Return
