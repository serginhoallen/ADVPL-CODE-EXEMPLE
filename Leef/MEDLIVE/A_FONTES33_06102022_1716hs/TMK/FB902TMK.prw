//{IX} ================================================================================
//{IX} 000030 = User Function FB902TMK( cRotina )
//{IX} 000079 = static Function ValdCom( cRotina, cCliCod, cCliLoja, cProduto )
//{IX} 000183 = Static Function fBlockUF( lRet )
//{IX} 000252 = Static Function fBlockSegm( lRet )
//{IX} 000323 = Static Function fBlockClie( lRet )
//{IX} 000390 = Static Function fBlockProd( lRet )
//{IX} 000458 = Static Function fBlockFabr( lRet )
//{IX} 000525 = Static Function fBlockGrup( lRet )
//{IX} 000591 = Static Function fSegmento( cCliente, cLoja )
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE 'Topconn.ch'
//*******************************************************
///*/{Protheus.doc} FB902TMK
//Rotina executada na validação dos campos que informam o código do produto.
//Realiza a validação dos bloqueios cadastrados na tabela SZE.
//A base da lógica da rotina consiste em buscar os possíveis registros que geram o bloqueio e validar cada um com base na Fabrica/Grupo/Produto do item informado.
//Essa rotina deverá ser usada em conjunto com a rotina FB903TMK. Ambas são parecidas mas possuem diferenças devido a serem chamadas ou pelo Arquivo Pai ou pelo Arquivo Filho.
//ATENÇÃO!! Sempre que realizar uma melhoria nesse fonte, analise se há necessidade no fonte informado acima.
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param cRotina, Caractere, Siglas identificando o módulo que está chamado a função
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//U_FB902TMK( "FAT" )
//@see FB903TMK
///*/
User Function FB902TMK( cRotina,_lnIndex )
   Local aArea := GetArea()
   Local lRet := .T.
   If FWIsInCallStack( "U_FB501TMK" )
      Return .T.
   Endif
   //verifico o parametro enviado para determinar os valores que serão processados
   If cRotina == "TMK"
      lRet := ValdCom("TMK",M->UA_CLIENTE,M->UA_LOJA, M->UB_PRODUTO)
   ElseIf cRotina == "TMK_COL"
      // -- nIndex é uma private chamada no ponto de entrada TK271BOK
      nPosProd  := aScan( aHeader, { |x| x[02] == PADR( "UB_PRODUTO", 10, "" ) } )
      cProd   := aCols [_lnIndex,nPosProd]
      lRet := ValdCom("TMK",M->UA_CLIENTE,M->UA_LOJA,cProd)
   ElseIf cRotina == "FAT"
      lRet := ValdCom("FAT",M->C5_CLIENTE,M->C5_LOJACLI, M->C6_PRODUTO)
   ElseIf cRotina == "FAT_COL"
      // -- nIndex é uma private chamada no ponto de entrada MT410OK
      nPosProd  := aScan( aHeader, { |x| x[02] == PADR( "C6_PRODUTO", 10, "" ) } )
      cProd   := aCols [_lnIndex,nPosProd]
      lRet := ValdCom("FAT",M->C5_CLIENTE,M->C5_LOJACLI, cProd)
   ElseIf cRotina == "CNT"
      lRet := ValdCom("CNT",M->CNA_CLIENT,M->CNA_LOJACL, M->CNB_PRODUT)
   ElseIf cRotina == "MED"
      lRet := ValdCom("MED",M->CND_CLIENT,M->CND_LOJACL,M->CNE_PRODUT)
   Endif
   RestArea( aArea )
Return lRet
///*/{Protheus.doc} ValdCom
//Contem os algoritmos necessários para validar o item informado.
//1. Valida se o cliente + loja foram informados.
//2. Valida se o cliente + loja possui no mínimo um segmento informado.
//3. Monta a query que deverá retornar todos os registros que "possivelmente" possuem relação com o ClienteLoja/Produto informados. Se não haver retorno, não há bloqueios.
//4. Chama as funções que utilizam do retorno da query para validar cada grupo de informações possíveis.
//5. Gera o Aviso caso encontre algum bloqueio.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param cRotina, character, Identifica o módulo da rotina que chamou a validação.
//@param cCliCod, character, Código do ciente.
//@param cCliLoja, character, Código da Loja
//@param cProduto, character, Código do Produto
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//ValdCom("TMK",M->UA_CLIENTE,M->UA_LOJA, M->UB_PRODUTO)
//@see FB903TMK
//
///*/
static Function ValdCom( cRotina, cCliCod, cCliLoja, cProduto )
   Local lBloqueio := .F.
   Local cSegmento := ""
   Local cAviso    := ""
   Local lRet      := .T.
   Local cQuery    := ""
   local lachou    := .t.
   local lfb108    := FWIsInCallStack('U_FB108FAT') .Or. FWIsInCallStack('U_FA108FAT')
   cAviso += "Produto, cliente ou segmento possui bloqueio comercial." + CRLF
   cAviso += "Nao pode ser comercializado para esta configuracao de pedido." + CRLF
   cAviso += "Contatar o Setor de Compras e a Gerencia Comercial." + CRLF
   dbSelectarea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   lachou:=SA1->(MsSeek( xFilial( "SA1" ) + cCliCod + cCliLoja ) )
   If !lachou
      if !lfb108 .AND. CCLILOJA<>"P"
         // 06/08/20 - COMPATIBILIZAÇÃO : quando chamar prospect do t11 vem com loja="P"
         // Chamado 43228 cleiton pede que nao de avisos para propect    - Leef Machado 19/09/19
         MsgAlert( "Informe um cliente + loja válido!", "Atenção!!1" )
      endif
      Return .T.
   Endif
   cSegmento := fSegmento( cCliCod, cCliLoja )
   If Empty( cSegmento )
      MsgAlert( "Atenção! Cliente não possui segmentos definidos em seu cadastro. Contate a Gerencia Comercial!", "Atenção!" )
      Return .F.
   Endif
   dbSelectArea( "SB1" )
   SB1->( dbSetOrder( 1 ) )
   SB1->( MsSeek( xFilial( "SB1" ) + cProduto ) )
   cQuery := " " + CRLF
   cQuery += " SELECT " + CRLF
   cQuery += "  * " + CRLF
   cQuery += " FROM " + CRLF
   cQuery += "  " + RetSQLName( "SZE" ) + " SZE " + CRLF
   cQuery += " WHERE " + CRLF
   cQuery += "  SZE.D_E_L_E_T_ <> '*' " + CRLF
   cQuery += "  AND SZE.ZE_FILIAL = '" + xFilial( "SZE" ) + "' " + CRLF
   cQuery += "  AND ( " + CRLF
   cQuery += "    ( SZE.ZE_FABRIC = '" + SB1->B1_MCODF + "' AND SZE.ZE_LOJFABR = '" + SB1->B1_LOJFAB + "' ) " + CRLF
   cQuery += "    OR SZE.ZE_UF = '" + SA1->A1_EST +"' " + CRLF
   cQuery += "    OR ( SZE.ZE_SEGMENT IN (" + cSegmento + ") ) " + CRLF
   cQuery += "    OR ( SZE.ZE_CLIENTE = '" + cCliCod + "' AND SZE.ZE_LOJACLI = '" + cCliLoja + "' ) " + CRLF
   cQuery += "    OR SZE.ZE_PRODUTO = '" + SB1->B1_COD + "' " + CRLF
   cQuery += "    OR SZE.ZE_GRUPO = '" + SB1->B1_GRUPO + "' " + CRLF
   cQuery += "   ) " + CRLF
   //na query buscamos todos os registros que poderão estar relacionados a algum bloqueio para o item ou cliente relacionado
   TCQuery cQuery NEW ALIAS "TRB_"
   //memowrite("C:\temp\fb902.txt", cQuery)
   //Se nao achou bloqueios
   If TRB_->( EOF() )
      TRB_->( DBCLOSEAREA() )
      Return .T.
   EndIf
   //nessa ordem
   srej:=""
   lRet := fBlockUF( lRet ) //estado
   if !lret .and. empty(srej)
      srej:="Não passou na validação por estado "
   endif
   lRet := fBlockSegm( lRet ) //segmento
   if !lret .and. empty(srej)
      srej:="Não passou na validação por segmento "
   endif
   lRet := fBlockClie( lRet ) //cliente
   if !lret .and. empty(srej)
      srej:="Não passou na validação por cliente "
   endif
   lRet := fBlockFabr( lRet ) //fabricante
   if !lret .and. empty(srej)
      srej:="Não passou na validação por fabricante "
   endif
   lRet := fBlockGrup( lRet ) //grupo
   if !lret .and. empty(srej)
      srej:="Não passou na validação por estado "
   endif
   lRet := fBlockProd( lRet ) //produto
   if !lret .and. empty(srej)
      srej:="Não passou na validação por produto"
   endif
   If !lRet
      MSGINFO( cAviso, "Bloqueio Comercial" )
      msginfo(srej, "Primeiro motivo")
      TRB_->(dbCloseArea())
      Return .F.
   Endif
   TRB_->(dbCloseArea())
Return lRet
///*/{Protheus.doc} fBlockUF
//Valida os bloqueios cadastrados para estados.
//Valida as chaves para certificar de que é um bloqueio de estado para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o estado informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockUF( lRet )
//@see FB903TMK
///*/
Static Function fBlockUF( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
            If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
               If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                     If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB_->ZE_UF = SA1->A1_EST // para ter bloqueio por estado, não pode ser "XX"
                           mtblq:=mtblq+"Bloqueio por UF"+chr(13)+chr(10)
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet //se existir o bloqueio
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E" //se for uma exceção
            If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
               If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                  If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                     If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                        If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                           //segue o mesmo conceito das validações acima
                           //só libera se for estado do cliente para a exceção
                           If TRB_->ZE_UF = SA1->A1_EST
                              lRet := .T. //libera do bloqueio
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert(mtblq,"Bloqueio em FB902TMK[335]")
   endif
Return lRet
///*/{Protheus.doc} fBlockSegm
//Valida os bloqueios cadastrados para segmentos.
//Valida as chaves para certificar de que é um bloqueio de segmento para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o segmento informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockSegm( lRet )
//@see FB903TMK
///*/
Static Function fBlockSegm( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
            If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                     If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB_->ZE_SEGMENT $ ( cSegmento ) //se for o mesmo segmento do cliente
                           mtblq:=mtblq+;
                           "B1_COD    : "+SB1->B1_COD+CHR(13)+CHR(10)+;
                           "ZE_SEGMENT: "+trb_->ZE_SEGMENT+CHR(13)+CHR(10)+;
                           "ZE_GRUPO  : "+TRB_->ZE_GRUPO+CHR(13)+CHR(10)+;
                           "B1_GRUPO  : "+SB1->B1_GRUPO
                           lRet := .F. //bloqueio
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet //se existir bloqueio para segmento
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E" //para a exceção
            If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
               If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
                  If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                     If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                        If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                           If TRB_->ZE_SEGMENT $ ( cSegmento )
                              lRet := .T.
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert("FB902TMK[449]-Ver Segmento no Cadastro de cliente",mtblq)
   endif
Return lRet
///*/{Protheus.doc} fBlockClie
//Valida os bloqueios cadastrados para clientes.
//Valida as chaves para certificar de que é um bloqueio de clientes para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o cliente informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockClie( lRet )
//@see FB903TMK
///*/
Static Function fBlockClie( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R" //se for uma regra de bloqueio
         If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
            If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                  If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                     If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA //se o bloqueio é para o cliente
                           mtblq:=mtblq+"Bloqueio de cliente."+chr(13)+chr(10)
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet //se houve bloqueio para o cliente
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E" //exceção
            If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
               If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
                  If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                     If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                        If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                           If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA //cliente do bloqueio
                              lRet := .T.
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert(mtblq,"Bloqueio em FB902TMK[558]")
   endif
Return lRet
///*/{Protheus.doc} fBlockProd
//Valida os bloqueios cadastrados para produtos.
//Valida as chaves para certificar de que é um bloqueio de produto para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o produtos informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockProd( lRet )
//@see FB903TMK
///*/
Static Function fBlockProd( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R"
         If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
            If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                  If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                     If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                        If TRB_->ZE_PRODUTO == SB1->B1_COD //se o bloqueio for do mesmo produto
                           mtblq:=mtblq+"Bloqueio de Produto: "+trb_->ze_produto+chr(13)+chr(10)
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E"
            If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
               If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
                  If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                     If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                        If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
                           If TRB_->ZE_PRODUTO == SB1->B1_COD
                              //só libera bloqueio se for uma exceção com as mesmas regras que constituem o bloqueio
                              lRet := .T.
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert(mtblq,"Bloqueio em FB902TMK[668]")
   endif
Return lRet
///*/{Protheus.doc} fBlockFabr
//Valida os bloqueios cadastrados para Fabricantes.
//Valida as chaves para certificar de que é um bloqueio de Fabricante para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o Fabricante informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockSegm( lRet )
//@see FB903TMK
///*/
Static Function fBlockFabr( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R" //busca a regra para o bloqueio
         If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
            If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                  If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                     If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                        If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB
                           mtblq:=mtblq+"Bloqueio de Fabrica:"+trb_->ze_fabric+chr(13)+chr(10)
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet // se houve bloqueio por fabricante
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E" //busca a exceção
            If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO ) .OR. TRB_->ZE_GRUPO == Replicate( "X", TAMSX3( "ZE_GRUPO" )[1] )
               If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
                  If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                     If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                        If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                           If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB
                              lRet := .T.
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert(mtblq,"Bloqueio em FB902TMK[778]")
   endif
Return lRet
///*/{Protheus.doc} fBlockGrup
//Valida os bloqueios cadastrados para Grupo.
//Valida as chaves para certificar de que é um bloqueio de Grupo para o item/cliente que está sendo informado.
//A ultima validação confirma se de fato é o Grupo informado obrigatoriamente para esse caso.
//Na primeira cadeia de validações, varre a tabela da consulta verifica se o registro atende ao bloqueio esperado.
//Na segunda cadeia, verifica se existe exceção varrendo os registros que retornou na query.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param lRet, lógico, identifica se já esta bloqueado por alguma validação
//@return lRet, Lógico identificando .T. para liberado e .F. bloqueado
//@example
//lRet := fBlockSegm( lRet )
//@see FB903TMK
///*/
Static Function fBlockGrup( lRet )
   Local cSegmento := fSegmento( SA1->A1_COD, SA1->A1_LOJA )
   dbSelectArea( "TRB_" )
   TRB_->( dbGoTop() )
   //Varre a consulta procurando por registros que se apliquem a cadeia de validações abaixo
   //para identificar se o item/cliente poderá ser bloqueado conforme as regras
   mtblq:=""
   While !TRB_->( EOF() )
      If TRB_->ZE_REGEXCE == "R" //busca as regras para bloqueio
         If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
            If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
               If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                  If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                     If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                        If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO )
                           mtblq:=mtblq+"Bloqueio de grupo de Produto:"+trb_->ze_grupo+chr(13)+chr(10)
                           lRet := .F.
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
      Endif
      TRB_->( dbSkip() )
   End
   If !lRet //se houve algum bloqueio por grupo
      TRB_->( dbGoTop() )
      While !TRB_->( EOF() )
         If TRB_->ZE_REGEXCE == "E" //busca exceções para os bloqueios
            If TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == SB1->B1_MCODF + SB1->B1_LOJFAB .OR. TRB_->ZE_FABRIC + TRB_->ZE_LOJFABR == Replicate( "X", TAMSX3( "ZE_FABRIC" )[1] + TAMSX3( "ZE_LOJFABR" )[1] )
               If TRB_->ZE_UF == SA1->A1_EST .OR. TRB_->ZE_UF == Replicate( "X", TAMSX3( "ZE_UF" )[1] )
                  If TRB_->ZE_SEGMENT $ ( cSegmento ) .OR. TRB_->ZE_SEGMENT == Replicate( "X", TAMSX3( "ZE_SEGMENT" )[1] )
                     If TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == SA1->A1_COD + SA1->A1_LOJA .OR. TRB_->ZE_CLIENTE + TRB_->ZE_LOJACLI == Replicate( "X", TAMSX3( "ZE_CLIENTE" )[1] + TAMSX3( "ZE_LOJACLI" )[1] )
                        If TRB_->ZE_PRODUTO == SB1->B1_COD .OR. TRB_->ZE_PRODUTO == Replicate( "X", TAMSX3( "ZE_PRODUTO" )[1] )
                           If AllTrim( TRB_->ZE_GRUPO ) == AllTrim( SB1->B1_GRUPO )
                              lRet := .T.
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Endif
         Endif
         TRB_->( dbSkip() )
      End
   Endif
   if !lret .and. !empty(mtblq)
      msgalert(mtblq,"Bloqueio em FB902TMK[888]")
   endif
   //TRB_->(DbCloseArea())
Return lRet
///*/{Protheus.doc} fSegmento
//Algoritmo para buscar os segmentos dos clientes.
//@type function
//@author Everson da Costa Almeida
//@since 13/07/2016
//@version 1.0
//@param cCliente, character, Código do cliente
//@param cLoja, character, Codigo da Loja
//@return cSegmento, String contendo códigos dos segmentos do cliente para inclusão na query principal
//@example
//(examples)
//@see (links_or_references)
//@todo Tornar dinamica a busca dos campos da rotina fSegmento(), caso crie-se mais campos com a mesma nomenclatura o fonte já estará pronto sem a necessidade de alteração
///*/
Static Function fSegmento( cCliente, cLoja )
   Local cSegmento := ""
   Local nI := 0
   Local cCampo := ""
   Local nTotalCpo := 0
   dbSelectArea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   If !SA1->( MsSeek( xFilial( "SA1" ) + cCliente + cLoja ) )
      MsgAlert( "Informe um cliente + loja válido!", "Atenção!!2" )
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
