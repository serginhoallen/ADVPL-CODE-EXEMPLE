#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

WSRESTFUL COTACOES DESCRIPTION "Métodos para gerenciamento de cotações"
    WSMETHOD POST CADASTRAR DESCRIPTION "Realizar Movimentações múltiplas via MATA241" PATH "/cadastrar"
END WSRESTFUL

WSMETHOD POST CADASTRAR WSSERVICE COTACOES
    Local lOk		:= .T.
    Local cBody		:= ::GetContent()
    Local cUaNum    := ""
    Local oProduto
    Local nIndex    := 0
    Local cFilial   := "0101"

    Private oJson

    ::SetContentType("application/json") //Define o tipo de retorno do metodo
    If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
        lOk := .F.
        SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
    Else
        //Valida campos
        if Empty(oJson:CNPJ)
            SetRestFault(10, "CNPJ obrigatorio")
            Return .F.
        ElseIf Empty(oJson:VENDEDOR)
            SetRestFault(20, "Vendedor obrigatorio")
            Return .F.
        ElseIf Empty(oJson:OPERADOR)
            SetRestFault(30, "Operador obrigatorio")
            Return .F.
        ElseIf Len(oJson:PRODUTOS) == 0
            SetRestFault(40, "Sem Itens")
            Return .F.
        ElseIf !Empty(oJson:FILIAL)
            cFilial := oJson:FILIAL
        Endif

        //--//

        RpcClearEnv()
        RpcSetType(3)
        RPCSetEnv("01", cFilial,"","","FAT","", {})

        //Procura CNPJ
        DBSelectArea("SA1")
        DBSetOrder(3)
        DBSeek(xFilial("SA1") + oJson:CNPJ)

        If !Found()
            SetRestFault(50, "CNPJ nao pertence a nenhum cliente.")
            Return .F.
        EndIf
        //--//

        //Procura vendedor
        DBSelectArea("SA3")
        DBSetOrder(1)
        DBSeek(xFilial("SA3") + oJson:VENDEDOR)

        If !Found()
            SetRestFault(50, "Vendedor nao encontrado.")
            Return .F.
        EndIf

        //--//
        DBSelectArea("SUA")
        DBSetOrder(1)
        DBSelectArea("SUB")
        DBSetOrder(1)
        Begin Transaction
            cUaNum := GetSXENum("SUA", "UA_NUM")
            ConfirmSx8()
          
            RecLock("SUA",.T.)
            SUA->UA_FILIAL := cFilial
            SUA->UA_NUM    := cUaNum
            SUA->UA_EMISSAO:= dDatabase
            SUA->UA_VEND   := SA3->A3_COD
            SUA->UA_MVEND  := SA3->A3_NOME
            SUA->UA_CLIENTE:= SA1->A1_COD
            SUA->UA_LOJA   := SA1->A1_LOJA
            SUA->UA_MORIGEM:= '10'  // Outros
            SUA->UA_PROSPEC:= .F.
            SUA->UA_MVLCURT:= SA1->A1_MDIAVLT
            SUA->UA_DTLIM  := dDatabase + 2 
            SUA->UA_VEND2  := "000127"
            SUA->UA_VOPE   := Posicione("SA3", 1, xFilial("SA3") + oJson:OPERADOR, "A3_COD")
            SUA->(MsUnLock())

            DBSelectArea("SB1")
            For nIndex := 1 to Len(oJson:PRODUTOS)
                oProduto = oJson:PRODUTOS[nIndex]
                
                if (!Empty(oProduto:CODIGO))
                    SB1->(DBSetOrder(1))
                    SB1->(DbSeek(xFilial("SB1") + oProduto:CODIGO))
                    If !SB1->(Found())
                        SetRestFault(60, "EAN inexistente: " + oProduto:CODIGO)
                        DisarmTransaction()
                        Return .F.
                    EndIf
                Else
                    SB1->(DBSetOrder(17))
                    SB1->(DbSeek(xFilial("SB1") + oProduto:EAN))
                    If !SB1->(Found())
                        SetRestFault(60, "EAN inexistente: " + oProduto:EAN)
                        DisarmTransaction()
                        Return .F.
                    EndIf
                EndIf

                RecLock("SUB", .T.)
                SUB->UB_FILIAL := xFilial("SUA")
                SUB->UB_ITEM   := PadL(nIndex, TamSx3('UB_ITEM')[1], "0")
                SUB->UB_NUM    := cUaNum
                SUB->UB_ITEMPC := PadL(cValToChar(nIndex),6,'0')
                SUB->UB_PRODUTO:= SB1->B1_COD
                SUB->UB_LOCAL  := SB1->B1_LOCPAD
                SUB->UB_DTVALID:= SB1->B1_MVALIDA
                SUB->UB_UM     := SB1->B1_UM
                SUB->UB_MPLUCRO:= 0
                SUB->UB_PRESP  := "N"

                If !Empty(SB1->B1_UND3M) .And. !Empty(SB1->B1_FATOR3M) .And. !Empty(SB1->B1_TPCV3M)
                    If Alltrim(SB1->B1_UND3M) != Alltrim(SB1->B1_UM)
                        SUB->UB_QUANT := IIF(SB1->B1_TPCV3M == 'D', oProduto:QUANTIDADE / SB1->B1_FATOR3M, oProduto:QUANTIDADE * SB1->B1_FATOR3M)
                    Else
                        SUB->UB_QUANT := oProduto:QUANTIDADE
                    EndIf
                Else 
                    SUB->UB_QUANT := IIF(SB1->B1_TIPCONV == 'D', oProduto:QUANTIDADE * SB1->B1_CONV, oProduto:QUANTIDADE / SB1->B1_CONV)
                EndIf

                SUB->UB_VRUNIT := oProduto:VALOR / SUB->UB_QUANT
                SUB->UB_VLRITEM:= oProduto:VALOR
                
                SUB->(MsUnLock())
            Next nIndex
        End Transaction

        ::SetStatus(200)
        ::SetResponse('{')
        ::SetResponse('"errorCode": "0",' )
        ::SetResponse('"errorMessage": ' + CHR(34) + "Cotacao criada com sucesso." + CHR(34) + "," )
        ::SetResponse('"cotacao": ' + CHR(34) + cUaNum + CHR(34) + ",")
        ::SetResponse('"recno": ' + cValToChar(SUA->(Recno())) )
        ::SetResponse('}')
    EndIf
Return( lOk )

