

USER function limparZZH(pdFilial,pdNumero,pdFornece,pdLoja)

    local _aArea := getArea()
    local dtEmissao := Date()
    local cDir := GetMV("MV_XENVDIR",,"\pedidos\")


    DbSelectArea("SA2")
    SA2->(DbSetOrder(1))//A2_FILIAL, A2_NOME, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
    if SA2->(DbSeek(xFilial("SE2")+pdFornece+pdLoja))
        ForMail := alltrim(SA2->A2_EMAIL)
    endif

    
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

        pdArquivo := ZZH->ZZH_ARQUIV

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

    endif




    restArea(_aArea)
return