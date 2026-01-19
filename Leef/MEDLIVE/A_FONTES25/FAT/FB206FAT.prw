//{IX} ================================================================================
//{IX} 000031 = User Function FB206FAT( cPedido )
//{IX} ================================================================================
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Faturamento
// Fonte    : FB206FAT
// Função   : FB206FAT
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 03/07/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Processo para bloqueio
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     |
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
User Function FB206FAT( cPedido )
   Local aArea := GetArea()
   Local lAviso1 := .F.
   Local lAviso2 := .F.          
   //
   if FWIsInCallStack( "U_T5" )
      // CALLCENTER NOVO 17/03/19 - MACHADO - LEEF
      // SE PEDIDO FEITO POR LÁ, AS REGRAS JÁ FORAM AVALIADAS.
      Return
   endif
   //
   dbSelectArea( "SC5" )
   SC5->( dbSetOrder( 1 ) )
   dbSelectArea( "SC6" )
   SC6->( dbSetOrder( 1 ) )
   dbSelectArea( "SB1" )
   SB1->( dbSetOrder( 1 ) )
   dbSelectArea( "SF4" )
   SF4->( dbSetOrder( 1 ) )
   If SC5->( MsSeek( xFilial( "SC5" ) + cPedido ) )
      If SC5->C5_TIPO == "N" .OR. SC5->C5_TIPO == "C"
         If SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
            If SF4->( MsSeek( xFilial( "SF4" ) + SC6->C6_TES ) )
               If SF4->F4_DUPLIC == "N"
                  Return
               Endif
            Endif
            While !SC6->( EOF() ) .AND. SC6->C6_FILIAL + SC6->C6_NUM == xFilial( "SC6" ) + SC5->C5_NUM
               If SB1->( MsSeek( xFilial( "SB1" ) + SC6->C6_PRODUTO ) )
                  If SB1->B1_MPRCMIN > 0
                     If SC6->C6_PRCVEN < SB1->B1_MPRCMIN
                        RecLock( "SC6", .F. )
                        SC6->C6_QTDLIB := 0
                        SC6->( MsUnlock() )
                        lAviso1 := .T.
                     Endif
                  Endif
                  If SC6->C6_MPLUCRO < -2    // machado/leef 12/09/19  chamado 43503 (assis)
                     RecLock( "SC6", .F. )
                     SC6->C6_QTDLIB := 0
                     SC6->( MsUnlock() )
                     lAviso2 := .T.
                  Endif
               Endif
               SC6->( dbSkip() )
            EndDo
         Endif
      Endif
   Endif
   If lAviso1 .OR. lAviso2
      If lAviso1
         MsgInfo( "Pedido de Venda bloqueado por PREÇO DE VENDA abaixo do MÍNIMO!" + CRLF + "Numero:"+ SC5->C5_NUM, "Bloqueio" )
      Endif
      If lAviso2
         MsgInfo( "Pedido de Venda bloqueado por MARGEM NEGATIVA!" + CRLF + "Numero:"+ SC5->C5_NUM, "Bloqueio" )
      Endif
      RecLock( "SC5", .F. )
      SC5->C5_BLQ := "1"
      SC5->( MsUnlock() )
   Endif
   RestArea( aArea )
Return
