#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

User Function Ajusta_cli()

    Local cQuery := ''
    Local cNome := ''
    Local cEnd := ''
    Local cNReduz := ''
    Local cBairro := ''
    Local nHandle := FCreate('C:\Temp' + "\log_Ajuste_Clientes_" + FWTimeStamp() + ".txt")

    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    FWrite(nHandle, "Ajuste de Clientes - Inicio" + CRLF)

    IIF( Select('T_SA1')  !=0, T_SA1->(DbCLoseArea()  ), ) 
    cQuery := "SELECT A1_COD, A1_NOME, A1_END, A1_NREDUZ,A1_BAIRRO,A1_MUN,A1_COMPLEM FROM SA1010 WHERE D_E_L_E_T_ = '' "
    ConOut(cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SA1", .T., .T. )

    While T_SA1->(!EOF())
        If A1_COD == '027623'
            cNome := 'TST'
        EndIf 
        cNome   := DecodeUTF8(T_SA1->A1_NOME)
        cNome   := IIF(cNome == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_NOME, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cNome, .F., .T., .T.,.T.,.T.))
        
        cEnd    := DecodeUTF8(T_SA1->A1_END)
        cEnd    := IIF(cEnd == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_END, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cEnd, .F., .T., .T.,.T.,.T.))
        
        cNReduz := DecodeUTF8(T_SA1->A1_NREDUZ)
        cNReduz := IIF(cNReduz == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_NREDUZ, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cNReduz, .F., .T., .T.,.T.,.T.))
        
        cMun    := DecodeUTF8(T_SA1->A1_MUN)
        cMun    := IIF(cMun == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_MUN, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cMun, .F., .T., .T.,.T.,.T.))

        cBairro := DecodeUTF8(T_SA1->A1_BAIRRO)
        cBairro := IIF(cBairro == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_BAIRRO, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cBairro, .F., .T., .T.,.T.,.T.))

        cCompl  := DecodeUTF8(T_SA1->A1_COMPLEM)
        cCompl  := IIF(cCompl == Nil ,U_TRATA_CARACTER_ESP(T_SA1->A1_COMPLEM, .F., .T., .T.,.T.,.T.),U_TRATA_CARACTER_ESP(cCompl, .F., .T., .T.,.T.,.T.))

        FWrite(nHandle, T_SA1->A1_COD + ' $ ' + T_SA1->A1_NOME + ' $ ' + T_SA1->A1_END + ' $ ' + T_SA1->A1_NREDUZ + ' $ ' + T_SA1->A1_BAIRRO + ' $ ' + cNome + ' $ ' + cEnd + ' $ ' + cNReduz + ' $ ' + cBairro + CRLF)
        
        DbSelectArea("SA1") // Salva os links na SZX
		DbSetOrder(1) // Filial + Prefixo + Num + Parcela
        If dbseek(xFilial("SA1") + T_SA1->A1_COD )
            RecLock("SA1",.F.)
                SA1->A1_NOME    := AllTrim(cNome)
                SA1->A1_END     := AllTrim(cEnd)
                SA1->A1_NREDUZ  := AllTrim(cNReduz)
                SA1->A1_BAIRRO  := AllTrim(cBairro)
                SA1->A1_MUN     := AllTrim(cMun)
                SA1->A1_COMPLEM := AllTrim(cCompl)
            MsUnLock()
        EndIf 

        T_SA1->(DBSkip())
    EndDo
    FClose(nHandle)
    Reset Environment
Return 

