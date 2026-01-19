//{IX} ================================================================================
//{IX} 000011 = User Function FB903TMK( cRotina, cCod, cCliLoja )
//{IX} 000032 = Static Function ValdCom( cCliCod, cCliLoja )
//{IX} 000086 = Static Function fBlockUF( lRet )
//{IX} 000133 = Static Function fBlockSegm( lRet )
//{IX} 000180 = Static Function fBlockClie( lRet )
//{IX} 000227 = Static Function fSegmento( cCliente, cCliLoja )
//{IX} ================================================================================
#Include 'Protheus.ch'
#include 'TopConn.ch'
User Function FB903TMK( cRotina, cCod, cCliLoja )
   // chamado no VALID dos campos  C5_CLIENTE,  C5_LIBFIN, UA_CLIENTE, UA_LOJA de onde ele so passa a rotina
   Local aArea := GetArea()
   Local lRet := .T.
   Default cCod := ""
   Default cCliLoja := ""
   If FWIsInCallStack( "U_FB501TMK" )
      Return .T.
   Endif
   If !Empty( cCod ) .AND. !Empty( cCliLoja )
      lRet := ValdCom( cCod, cCliLoja )
   Elseif cRotina == "TMK"
      lRet := ValdCom( M->UA_CLIENTE, M->UA_LOJA )
   Elseif cRotina == "FAT"
      lRet := ValdCom( M->C5_CLIENTE, M->C5_LOJACLI )
   Elseif cRotina == "CNT"
      lRet := ValdCom( M->CNA_CLIENT, M->CNA_LOJACL )
   Elseif cRotina == "MED"
      lRet := ValdCom( M->CND_CLIENT, M->CND_LOJACL )
   endif
   RestArea( aArea )
Return lRet
Static Function ValdCom( cCliCod, cCliLoja )
   Local lRet := .T.
   Local cQuery := ""
   Local cAviso := ""
   Local cSegmento := ""
   cAviso += "Produto, cliente ou segmento possui bloqueio comercial." + CRLF
   cAviso += "Nao pode ser comercializado para esta configuracao de pedido." + CRLF
   cAviso += "Contatar o Setor de Compras e a Gerencia Comercial." + CRLF
   If Empty( cCliLoja ) .OR. Empty( cCliCod )
      Return lRet
   Endif
   dbSelectarea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   If !SA1->(MsSeek( xFilial( "SA1" ) + cCliCod + cCliLoja ) )
      MsgAlert( "Informe um cliente + loja válido!", "Atenção!!3" )
      Return .T.
   Endif
   cSegmento := fSegmento( cCliCod, cCliLoja )
   If Empty( cSegmento )
      MsgAlert( "Atenção! Cliente não possui segmentos definidos em seu cadastro. Contate a Gerencia Comercial!", "Atenção!" )
      Return .F.
   Endif
   dbSelectArea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   SA1->( MsSeek( xFilial( "SA1" ) + cCliCod + cCliLoja ) )
   cQuery := " " + CRLF
   cQuery += " SELECT " + CRLF
   cQuery += "  * " + CRLF
   cQuery += " FROM " + CRLF
   cQuery += "  " + RetSQLName( "SZE" ) + " SZE " + CRLF
   cQuery += " WHERE " + CRLF
   cQuery += "  SZE.D_E_L_E_T_ <> '*' " + CRLF
   cQuery += "  AND SZE.ZE_FILIAL = '" + xFilial( "SZE" ) + "' " + CRLF
   cQuery += "  AND ( " + CRLF
   cQuery += "    SZE.ZE_UF = '" + SA1->A1_EST +"' " + CRLF
   cQuery += "    OR ( SZE.ZE_SEGMENT IN (" + cSegmento + ") ) " + CRLF
   cQuery += "    OR ( SZE.ZE_CLIENTE = '" + cCliCod + "' AND SZE.ZE_LOJACLI = '" + cCliLoja + "' ) " + CRLF
   cQuery += "   ) " + CRLF
   TCQuery cQuery NEW ALIAS "TRB903"
   //Se nao achou bloqueios
   If TRB903->( EOF() )
      TRB903->( DBCLOSEAREA() )
      Return .T.
   EndIf
   lRet := fBlockUF( lRet ) //estado
   lRet := fBlockSegm( lRet ) //segmento
   lRet := fBlockClie( lRet ) //cliente
   If !lRet
      MSGINFO( cAviso, "Bloqueio Comercial" )
      TRB903->( dbCloseArea() )
      Return .F.
   Endif
   TRB903->( dbCloseArea() )
Return lRet
Static Function fBlockUF( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB903" )
   TRB903->( dbGoTop() )
   //bloqueio por produto
   While !TRB903->( EOF() )
      If TRB903->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB903->ZE_SEGMENT $ ( cSegmento ) .OR. TRB903->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
            If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
               //Produtos/Grupos/Fabricantes só poderão ser validados/processados pela rotina FB902TMK
               //por isso testo se os mesmos são de valor genérico 'X'
               If TRB903->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
                     If TRB903->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB903->ZE_UF = SA1->A1_EST
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB903->( dbSkip() )
   End
   If !lRet
      TRB903->( dbGoTop() )
      While !TRB903->( EOF() )
         If TRB903->ZE_REGEXCE == "E"
            If TRB903->ZE_SEGMENT $ ( cSegmento ) .OR. TRB903->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
               If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                  //para liberara o cliente, dentro da validação do produto, no mínimo um dos items abaixo deverá ser diferente de 'X'
                  If (  TRB903->ZE_PRODUTO <> Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] ) .OR.;
                     TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR <> Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] ) .OR. ;
                     TRB903->ZE_GRUPO <> Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] );
                     )
                     If TRB903->ZE_UF = SA1->A1_EST
                        lRet := .T.
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB903->( dbSkip() )
      End
   Endif
Return lRet
Static Function fBlockSegm( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB903" )
   TRB903->( dbGoTop() )
   //bloqueio por produto
   While !TRB903->( EOF() )
      If TRB903->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB903->ZE_UF = SA1->A1_EST .OR. TRB903->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
            If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
               //Produtos/Grupos/Fabricantes só poderão ser validados/processados pela rotina FB902TMK
               //por isso testo se os mesmos são de valor genérico 'X'
               If TRB903->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
                     If TRB903->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB903->ZE_SEGMENT $ ( cSegmento )
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB903->( dbSkip() )
   End
   If !lRet
      TRB903->( dbGoTop() )
      While !TRB903->( EOF() )
         If TRB903->ZE_REGEXCE == "E"
            If TRB903->ZE_UF = SA1->A1_EST .OR. TRB903->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                  //para liberara o cliente, dentro da validação do produto, no mínimo um dos items abaixo deverá ser diferente de 'X'
                  If (  TRB903->ZE_PRODUTO <> Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] ) .OR.;
                     TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR <> Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] ) .OR. ;
                     TRB903->ZE_GRUPO <> Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] );
                     )
                     If TRB903->ZE_SEGMENT $ ( cSegmento )
                        lRet := .T.
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB903->( dbSkip() )
      End
   Endif
Return lRet
Static Function fBlockClie( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB903" )
   TRB903->( dbGoTop() )
   //bloqueio por produto
   While !TRB903->( EOF() )
      If TRB903->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB903->ZE_UF = SA1->A1_EST .OR. TRB903->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
            If TRB903->ZE_SEGMENT $ ( cSegmento ) .OR. TRB903->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
               //Produtos/Grupos/Fabricantes só poderão ser validados/processados pela rotina FB902TMK
               //por isso testo se os mesmos são de valor genérico 'X'
               If TRB903->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
                     If TRB903->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB903->( dbSkip() )
   End
   If !lRet
      TRB903->( dbGoTop() )
      While !TRB903->( EOF() )
         If TRB903->ZE_REGEXCE == "E"
            If TRB903->ZE_UF = SA1->A1_EST .OR. TRB903->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB903->ZE_SEGMENT $ ( cSegmento ) .OR. TRB903->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                  //para liberara o cliente, dentro da validação do produto, no mínimo um dos items abaixo deverá ser diferente de 'X'
                  If (  TRB903->ZE_PRODUTO <> Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] ) .OR.;
                     TRB903->ZE_FABRIC + TRB903->ZE_LOJFABR <> Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] ) .OR. ;
                     TRB903->ZE_GRUPO <> Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] );
                     )
                     If TRB903->ZE_CLIENTE + TRB903->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA
                        lRet := .T.
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB903->( dbSkip() )
      End
   Endif
Return lRet
Static Function fSegmento( cCliente, cCliLoja )
   Local cSegmento := ""
   Local nI := 0
   Local cCampo := ""
   Local nTotalCpo := 0
   dbSelectArea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   If !SA1->( MsSeek( xFilial( "SA1" ) + cCliente + cCliLoja ) )
      MsgAlert( "Informe um cliente + loja válido!", "Atenção!!4" )
      Return .T.
   Endif
   For nI := 1 To 8
      cCampo := &( "SA1->A1_SATIV" + cValToChar( nI ) )
      If !Empty( cCampo )
         If !Empty( cSegmento )
            cSegmento += ","
         Endif
         cSegmento += "'" + cCampo + "'"
      Endif
   Next nI
Return cSegmento
