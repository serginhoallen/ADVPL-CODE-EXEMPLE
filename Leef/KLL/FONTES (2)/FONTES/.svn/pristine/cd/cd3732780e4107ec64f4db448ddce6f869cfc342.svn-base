#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TK271ABR
PE chamado pelos botões Visualizar, Incluir ou Alterar; Todos no browse do TeleVendas
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/12/2020
@param PARAMIXB, numeric, Opções selecionada pelo usuário
@return logical, .T. indica que será aberta a tela com os dados do atendimento, .F. a tela não será aberta
/*/
User Function TK271ABR()

    Local lRet := .T.
    Local nOpc := PARAMIXB[1]
    Local cOpAprov := ""
    
    // 2 - Visualizar, 3 - Incluir e 4 - Alterar
    If nOpc == 4 
    
        // Se o atendimento já está Aprovado por um Operador diferente, não terá alteração
        If !Empty( SUA->UA_APROV ) .And. SUA->UA_APROV <> SUA->UA_OPERADO
            lRet := .F.
            cOpAprov := AllTrim( Posicione("SU7",1,FWxFilial("SU7")+SUA->UA_APROV,"U7_NOME") )
            MsgInfo( "Atendimento não pode ser alterado pois já foi aprovado por " + cOpAprov + " em " + DtoC( SUA->UA_DTAPROV ) + " as " + SUA->UA_HRAPROV , "Atendimento já Aprovado" )
        Else

            // Grava a inclusão no Log do Atendimento
            U_GravaHistLig( 3, SUA->UA_NUM, dDatabase, Time(), ""/*cHrFim*/, SUA->UA_OPERADO )
        EndIf
    EndIf

Return( lRet )
