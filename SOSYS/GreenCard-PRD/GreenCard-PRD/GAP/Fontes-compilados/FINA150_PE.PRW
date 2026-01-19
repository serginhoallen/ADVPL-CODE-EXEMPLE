#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} FINA150_PE.PRW
Pontos de Entrada da Rotina FINA150 - Arquivo de Cobrancas
Geracao de CNAB de Cobranca
@author By Wise
@since 02/2023
@version 1.0
/*/

STATIC aGerBor := {}

//PE para validar se o CNAB pode ser gerado
User Function F150EXC()

    Local aArea     := GetArea()
    Local cAliasTrb := GetNextAlias()
    Local lRet      := .T.
	Local cQuery := "SELECT COUNT(*) AS QTDTIT "
    cQuery += "FROM "+	RetSqlName("SE1") + " SE1"
    cQuery += " WHERE E1_NUMBOR <> '" + Space(TamSX3("E1_NUMBOR")[1]) + "'"
    cQuery += " AND E1_NUMBOR = '" + SE1->E1_NUMBOR + "'"
    cQuery += " AND (E1_NUMBCO = ' ' OR E1_XBOLFTP = ' ')"
    cQuery += " AND D_E_L_E_T_ = ' ' "

    cQuery := ChangeQuery(cQuery)

    If Select(cAliasTrb) > 0
        (cAliasTrb)->(DbCloseArea())
    EndIf

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb, .F., .T.)

    (cAliasTrb)->(DbGoTop())

    If !(cAliasTrb)->(Eof()) .And. (cAliasTrb)->QTDTIT > 0
        lRet := .F.
        AADD(aGerBor,{SE1->E1_NUMBOR, lRet})        
        If Empty(SE1->E1_NUMBCO) .Or. Empty(SE1->E1_XBOLFTP)
            ProcLogAtu("ERRO","F150EXC_NOBOL","Boderô " + SE1->E1_NUMBOR + ". Título " + SE1->(E1_PREFIXO + "-" + E1_NUM + "/" + E1_PARCELA) + " não gerou boleto.")
        EndIf
    EndIf

    (cAliasTrb)->(DbCloseArea())

    RestArea(aArea)

Return lRet

//PE para gravacao adicional ao arquivo gerado - Utilizado para atualizar o SE1 com o nome do arquivo
User Function F150GRV()

    Local cArqCNAB := MV_PAR04 //Parametros Arq. Saida do Pergunte "AFI150"

    If !SE1->(Eof())
        SE1->(RecLock('SE1',.F.))
        SE1->E1_XARCNAB := cArqCNAB
        SE1->(MsUnlock())
    EndIf

Return
