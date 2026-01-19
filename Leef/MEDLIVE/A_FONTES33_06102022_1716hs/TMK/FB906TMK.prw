//{IX} ================================================================================
//{IX} 000034 = User Function FB906TMK()
//{IX} 000085 = Static Function fProcessa( dDataIni, dDataFim, nTipo, cPedido )
//{IX} ================================================================================
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Call Center
// Fonte    : FB906TMK
// Função   : FB906TMK
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 17/03/2016
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Rotina para recalculo das margens com base nos Pedidos de Venda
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
#Include "Totvs.ch"
#Include "TopConn.ch"
#include "rwmake.ch"
User Function FB906TMK()
   Local aRet := {}
   Local aParamBox := {}
   Local bOk := {|| .T. }
   Local aButtons := {}
   Local lCentered := .T.
   Local nPosX := 0
   Local nPosY := 0
   Local oDlg := nil
   Local cLoad := ""
   Local lCanSave := .F.
   Local lUserSave := .F.
   Local lRet := .F.
   Private _oBarra := nil
   Private _lEnd := .F.
   AADD( aParambox, { 1, "Emissao de ", dDataBase, "", "", "", "", 50, .F. } )
   AADD( aParambox, { 1, "Emissao ate", dDataBase, "", "", "", "", 50, .F. } )
   AADD( aParambox, { 3, "Processa Faturados", 1, { "Não", "Sim" }, 100, "", .F., ""} )
   AADD( aParambox, { 1, "Pedido de Venda ", space(6), "@!", "", "", "", 50, .F. } )
   If ParamBox( aParamBox, "Recalculo de margens", @aRet, bOK, aButtons, lCentered, nPosX, nPosY, oDlg, cLoad, lCanSave, lUserSave )
      _oBarra := MsNewProcess():New( { |_lEnd| fProcessa( aRet[1], aRet[2], aRet[3], aRet[4] ) } /*[ bAction]*/, "Processando . . . " /*[ cTitle]*/,;
      "Aguarde!!"  /*[ cMsg]*/, .T. /*[ lAbort]*/ )
      _oBarra:Activate()
   Endif
Return
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Call Center
// Fonte    : FB906TMK
// Função   : fProcessa
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 17/03/2016
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| função para processamento de atualização das margens
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | dDataIni - Data Inicial para consulta de dados
//    2     | dDataFim - Data Final para consulta de dados
//    3     | nTipo - Identifica se deverá processar os itens já faturados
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
Static Function fProcessa( dDataIni, dDataFim, nTipo, cPedido )
   Local cQuery := ""
   Local nRec := 0
   Local nLucro := 0
   Local nSocial := 0
   Local cHora := Left( Time(), 5 )
   Local dData := CTOD( "" )
   if !empty(cPedido)
      MsgBox("Quando informado Pedido, somente ele será recalculado !", "Atenção", "Alert")
   endif
   Default nTipo := 1
   Default dDataIni := MsDate()
   Default dDataFim := MsDate()
   SC9->( dbSetOrder( 1 ) )
   SD2->( dbSetOrder( 8 ) )
   cQuery += " SELECT " + CRLF
   cQuery += "  SC6.C6_NUM, " + CRLF
   cQuery += "  SC6.C6_ITEM, " + CRLF
   cQuery += "  SC6.C6_PRODUTO, " + CRLF
   cQuery += "  SC6.C6_PRCVEN, " + CRLF
   cQuery += "  SC6.C6_QTDVEN, " + CRLF
   cQuery += "  SC6.C6_TES, " + CRLF
   cQuery += "  SC6.C6_LOCAL, " + CRLF
   cQuery += "  SC5.C5_CLIENTE, " + CRLF
   cQuery += "  SC5.C5_LOJACLI " + CRLF
   cQuery += " FROM " + RetSQLName( "SC6" ) + " SC6 " + CRLF
   cQuery += "  INNER JOIN " + RetSQLName( "SC5" ) + " SC5 " + CRLF
   cQuery += "   ON SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
   cQuery += "   AND SC6.C6_NUM = SC5.C5_NUM " + CRLF
   cQuery += " WHERE SC6.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SC6.C6_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
   If nTipo == 1 // traz somente os que ainda não foram faturados totalmente
      if empty(cpedido) // se pedido informado eh so o que interessa (Leef - Machado p /Renata ML 18/12/18)
         cQuery += "  AND SC6.C6_QTDENT < SC6.C6_QTDVEN " + CRLF
      endif
   Endif
   cQuery += "  AND SC6.C6_BLQ <> 'R' " + CRLF
   if empty(cPedido)
      cQuery += "  AND SC5.C5_EMISSAO >= '" + DTOS( dDataIni ) + "' " + CRLF
      cQuery += "  AND SC5.C5_EMISSAO <= '" + DTOS( dDataFim ) + "' " + CRLF
   else
      // se pedido informado eh so o que interessa (Leef - Machado p /Renata ML 18/12/18)
      cQuery += "  AND SC6.C6_NUM='" + cPedido+"'"+CRLF
   endif
   cQuery += "  AND SC5.D_E_L_E_T_ = '' " + CRLF
   TcQuery cQuery NEW ALIAS TRBC6
   TRBC6->( dbGoTop() )
   COUNT TO nRec
   TRBC6->( dbGoTop() )
   _oBarra:SetRegua1( nRec )
   SC6->( dbSetOrder( 1 ) )
   While !TRBC6->( EOF() )
      //if empty(TRBC6->C6_PRODUTO)
      //   conout("(200) erro em fb906tmk item : " + TRBC6->C6_NUM + TRBC6->C6_ITEM + TRBC6->C6_PRODUTO+" Avise MACHADO"  )
      //endif
      _oBarra:IncRegua1( "Inicio: " + cHora + " Total Registros: " + AllTrim( Str( nRec ) ) + " -> " + TRBC6->C6_NUM + "/" + TRBC6->C6_ITEM )
      _oBarra:SetRegua2( 6 )
      _oBarra:IncRegua2( "Buscando movimentações. . . " )
      //capturo(Pokemon) a data de faturamento/liberação para então usar essa data para buscar o ultimo preço de compra.
      dbselectarea("SD2")
      foundd2:=dbSeek( xFilial( "SD2" ) + TRBC6->C6_NUM + TRBC6->C6_ITEM )
      dbselectarea("SC9")
      foundc9:=dbseek( xFilial( "SC9" ) + TRBC6->C6_NUM + TRBC6->C6_ITEM )
      If foundd2 .AND. nTipo == 2
         dData := SD2->D2_EMISSAO
         _oBarra:IncRegua2( "Buscando movimentações/SD2 " )
      ElseIf foundc9
         //se não encontrar o item faturado
         dData := SC9->C9_DATALIB
         _oBarra:IncRegua2( "Buscando movimentações/SC9 " )
      Else
         dData := MsDate()
         _oBarra:IncRegua2( "Buscando movimentações/SC6 " )
      Endif
      _oBarra:IncRegua2( "Buscando movimentações. . . " )
      nLucro   := U_FB904TMK( "FB906TMK", "1", 1, TRBC6->C6_PRODUTO, TRBC6->C6_PRCVEN, TRBC6->C6_QTDVEN, TRBC6->C6_TES, dData, TRBC6->C5_CLIENTE, TRBC6->C5_LOJACLI, TRBC6->C6_LOCAL, TRBC6->C6_NUM )
      nSocial  := U_FB904TMK( "FB906TMK", "2", 1, TRBC6->C6_PRODUTO, TRBC6->C6_PRCVEN, TRBC6->C6_QTDVEN, TRBC6->C6_TES, dData, TRBC6->C5_CLIENTE, TRBC6->C5_LOJACLI, TRBC6->C6_LOCAL, TRBC6->C6_NUM  )
      nSocial2 := U_FB904TMK( "FB906TMK", "3", 1, TRBC6->C6_PRODUTO, TRBC6->C6_PRCVEN, TRBC6->C6_QTDVEN, TRBC6->C6_TES, dData, TRBC6->C5_CLIENTE, TRBC6->C5_LOJACLI, TRBC6->C6_LOCAL, TRBC6->C6_NUM  )
      nJf      := U_FB904TMK( "FB906TMK", "4", 1, TRBC6->C6_PRODUTO, TRBC6->C6_PRCVEN, TRBC6->C6_QTDVEN, TRBC6->C6_TES, dData, TRBC6->C5_CLIENTE, TRBC6->C5_LOJACLI, TRBC6->C6_LOCAL, TRBC6->C6_NUM  )
      dbselectarea("SC6")
      dbSeek( xFilial( "SC6" ) + TRBC6->C6_NUM + TRBC6->C6_ITEM + TRBC6->C6_PRODUTO )
      if found()
         //antes de chamar essa rotina é necessário posicionar no registro da SC6
         U_FB210FAT( nLucro, nSocial, nSocial2, nJf )
      else
         //conout("(200) erro em fb906tmk item : " + TRBC6->C6_NUM + TRBC6->C6_ITEM + TRBC6->C6_PRODUTO+" Avise MACHADO"  )
      endif
      _oBarra:IncRegua2( "Buscando movimentações. . . " )
      TRBC6->( dbSkip() )
   End
   TRBC6->( dbCloseArea() )
   _oBarra:IncRegua1( "Concluindo..." )
   Msginfo("Processo finalizado. " + Alltrim( Str( nRec ) ) + " processados de " + cHora + " até " + Left( Time(), 5 ) )
Return
