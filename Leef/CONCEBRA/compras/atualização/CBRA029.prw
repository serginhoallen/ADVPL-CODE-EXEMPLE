#Include "PROTHEUS.CH"
#include "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ CBRA029  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para excluir os PDFs do servidor                     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function CBRA029

    local cQuery := ""
    Local cEoL   := chr(13)+chr(10)
    local nDif := GetMv("MV_XEXPDF",,90) // Quantidade de dias para exclusao do PDF capa de pedido
    local dDataLim := DaySub(Date(),nDif)

    cQuery := "SELECT " + cEoL
    cQuery += "ZZH.ZZH_FILIAL, " + cEoL
    cQuery += "ZZH.ZZH_NUM, " + cEoL
    cQuery += "ZZH.ZZH_FORNEC, " + cEoL
    cQuery += "ZZH.ZZH_LOJA " + cEoL
    cQuery += "FROM " +RetSqlName("ZZH")+ " ZZH" + cEoL
    cQuery += "WHERE ZZH.D_E_L_E_T_ <> '*' " + cEoL
    cQuery += "AND ZZH.ZZH_EMISSA < " + DtoS(dDataLim) + cEoL
    cQuery += "AND ZZH.ZZH_ELIMIN <> 'T' " + cEoL


    MemoWrite("C:\temp\CBRA029.TXT",cQuery)

    cQuery := ChangeQuery(cQuery)

    if Select("XZZH") > 0
        XZZH->(DbCloseArea())
    endif

    TcQuery cQuery New Alias "XZZH"



    While !XZZH->(EoF())
        fEliZZH(XZZH->ZZH_FILIAL,XZZH->ZZH_NUM,XZZH->ZZH_FORNEC,XZZH->ZZH_LOJA)
        XZZH->(DbSkip())
    enddo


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


