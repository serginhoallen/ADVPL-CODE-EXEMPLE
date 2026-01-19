#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TMKVFIM
PE chamado no botão Gravar do TeleVendas, usado para gravar informações customizadas da KLL.
 - GRAVA CAMPOS SERVIÇO WMS
 - GRAVA ENDERECO PADRAO WMS
 - GRAVA C6_LOCAL = 40


@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/12/2020
@param cNumSUA, character, Numero do Atendimento ( SUA )
@param cNumSC5, character, Numero do Pedido de Venda ou vazio.
/*/
User Function TMKVFIM( cNumSUA, cNumSC5 )

    Local cMotivo := ""
    Local aPergs  := {}
    Local aMotivo := {}

    aAdd( aPergs,{ 11,"Informe o motivo",@cMotivo,".T.",".T.",.T.} )

    While .T.
    
        If !ParamBox( aPergs, "Informe o Motivo da Ligação", @aMotivo )
            Loop
        EndIf

        cMotivo := aMotivo[1]
    
        If Empty( cMotivo )
            MsgInfo("É obrigatório informar o Motivo do Atendimento !", "Motivo")
        Else
            Exit
        EndIf
    EndDo

    U_GravaHistLig( 4, cNumSUA, dDatabase, ""/*cHrInicio*/, Time(), SUA->UA_OPERADO, cMotivo )

    // campos Customizados para que seja gravado os dados de quem Aprovou
    If M->UA_OPER == "1"
        DbSelectArea("SUA")
        RecLock( "SUA", .F. )
            SUA->UA_APROV   := TKOPERADOR() // Código do Operador
            SUA->UA_DTAPROV := dDatabase
            SUA->UA_HRAPROV := Time()
        MsUnLock()

        DbSelectArea("SC5")
        DbSetOrder(1) // C5_FILIAL+C5_NUM
        If DbSeek( xFilial("SC5") + SUA->UA_NUMSC5 )
            RecLock( "SC5", .F. )
                SC5->C5_SEGMENT := SUA->UA_SEGMENT
                SC5->C5_PEDREPO := "S" //"N" -> alterado CH61664 - Douglas - Leef
                SC5->C5_GERAWMS := "1" //Rafael Scheibler
                SC5->C5_FECENT  := SUA->UA_DTENT // CH64434 - Douglas - Leef 02/03/2023
            MsUnLock()

            DbSelectArea("SC6")
            DbSetOrder(1) // C6_FILIAL + C6_NUM + C6_ITEM + C6_PRODUTO

            DbSelectArea("SUB")
            DbSetOrder(1) // UB_FILIAL + UB_NUM + UB_ITEM + UB_PRODUTO
            DbSeek( xFilial("SUB") + SUA->UA_NUM )
            while SUB->( !EOF() ) .And. SUB->UB_NUM == SUA->UA_NUM
                
                If !Empty( SUB->UB_ITEMPV )
                    If SC6->( DbSeek( xFilial("SC6") + SUB->UB_NUMPV + SUB->UB_ITEMPV ) )

                            RecLock( "SC6", .F. )
                                //SC6->C6_SERVIC := "907"
                                //SC6->C6_ENDPAD := GETMV("ES_ENDSEP")
                                SC6->C6_LOCAL  := "40"
                            MsUnLock()

                    EndIf
                EndIf

                SUB->( DbSkip() )
            EndDo
        
        EndIf

    EndIf

    // Variável Publica declarada no PE_TMKACTIVE e usada nos fontes da pasta \Recalculos\
    aProdxImp := {}

Return
