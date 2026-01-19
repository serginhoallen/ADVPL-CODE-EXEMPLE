#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} 

PE chamado na opção "Prepara Doc. Saida" na tela do Pedido de Venda.
@type function
@version 12.1.25
@author AlbertoJ
@since 11/02/2022
@return logical, .T. se pode gerar NF ou .F. caso contratio
/*/
User Function M410PVNF()

    Local lRet    := .T.
    Local cQuery  := ""
    Local cAlias  := ""
    Local cArmExp := "" // Armazém da Expedição

    If SC5->C5_TIPO == "N"

        cArmExp := SuperGetMV("ES_ARMAEXP",,"40")

        cQuery := "SELECT C6_ITEM, C6_LOCAL "
        cQuery += "FROM " + RetSqlName("SC6") + " "
        cQuery += "WHERE D_E_L_E_T_ = ' ' "
        cQuery += "AND C6_FILIAL = '" + xFilial("SC6") + "' "
        cQuery += "AND C6_NUM = '" + SC5->C5_NUM + "' "
        cQuery += "AND C6_LOCAL <> '" + cArmExp + "' "

        cQuery := ChangeQuery(cQuery)
    
        cAlias := MPSysOpenQuery(cQuery)

        If (cAlias)->( .NOT. EOF() )
            lRet := .F.
            MsgStop("Um ou mais Produtos estão utilizando o Armazém diferente do armazém da Expedição ( "+cArmExp+" )."+CRLF+CRLF+;
                    "Altere o Armazém informado no PV para o da Expedição antes de gerar NF.";
                    , "Armazém inválido (M410PVNF)" )
        EndIf
        (cAlias)->(DbCloseArea())
    EndIf

Return( lRet )
