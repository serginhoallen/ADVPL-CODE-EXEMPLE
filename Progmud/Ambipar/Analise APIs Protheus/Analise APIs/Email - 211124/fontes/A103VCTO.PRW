#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A103VCTO

Ponto de Entrada que permite manipular array com vencimentos da NF.

@author    Joaquim Novaes Jr
@version   12
@since     17/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function A103VCTO()

    Local aVencto := {}
    Local cQuery := ""
    Local cAlias := GetNextAlias()
    Local aArea := GetArea()
    
    cQuery := "SELECT *"+Chr(13)+Chr(10)
    cQuery += " FROM "+RetSqlName("SZL")+" SZL"+Chr(13)+Chr(10)
    cQuery += " WHERE"+Chr(13)+Chr(10)
    cQuery += " ZL_FILIAL = '"+xFilial("SZL")+"' AND"+Chr(13)+Chr(10)
    cQuery += " ZL_DOC = '"+cNFiscal+"' AND"+Chr(13)+Chr(10)
    cQuery += " ZL_SERIE = '"+cSerie+"' AND"+Chr(13)+Chr(10)
    cQuery += " ZL_FORNECE = '"+cA100For+"' AND"+Chr(13)+Chr(10)
    cQuery += " ZL_LOJA = '"+cLoja+"' AND"+Chr(13)+Chr(10)
    cQuery += " ZL_TIPO = '"+cTipo+"' AND"+Chr(13)+Chr(10)
    cQuery += " SZL.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)
    cQuery += " ORDER BY ZL_SEQ"
    dbUseARea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
    If !(cAlias)->(Eof())
        While !(cAlias)->(Eof())
            AADD(aVencto,{Stod((cAlias)->ZL_VENCTO),(cAlias)->ZL_VALPARC})
            
            (cAlias)->(dbSkip())
        End
    EndIf
    (cAlias)->(dbCloseArea())

    RestArea(aArea)

Return(aVencto)
