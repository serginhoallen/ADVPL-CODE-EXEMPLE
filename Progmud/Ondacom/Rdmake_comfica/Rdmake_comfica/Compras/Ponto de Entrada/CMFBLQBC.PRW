User Function CMFBLQBC(nOpc)

    Local cZZUSRVSBC := AllTrim(SuperGetMV("ZZ_USRVSBC", .F., "000000"))
    Local cUserIACB := Substr(Embaralha(ACB->ACB_USERGI, 1), 3, 6)
    Local cUserIAC9 := Substr(Embaralha(AC9->AC9_USERGI, 1), 3, 6)
    Local cCodigos := cUserIACB + "|" + cUserIAC9 + "|" + cZZUSRVSBC

    If (__cUserId $ cCodigos)
        If nOpc == 1
            Ft340UpdFil()
        ElseIf nOpc == 2
            Ft340SavAs()
        EndIf
    Else
        MsgInfo("Usuário sem acesso para atualizar e/ou salvar o objeto do banco de conhecimento!", "CMFBLQBC")
    EndIf

Return Nil
