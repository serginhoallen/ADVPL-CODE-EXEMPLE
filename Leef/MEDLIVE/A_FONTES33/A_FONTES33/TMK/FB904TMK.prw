//{IX} ================================================================================
//{IX} 000029 = User Function FB904TMK( cRotina, cTipo, nItem, cProduto, nPreco, nQuant, cTES, dData, cCliente, cLoja, cLocal, cDocum )
//{IX} 000269 = Static Function FULTCOMPRA( dEmissao, cProduto )
//{IX} 000315 = user Function qualuc  // informa ultima compra para conferencia
//{IX} 000372 = User Function MEMCALC   // relata memoria de calculo gerada em FB904TMK
//{IX} ================================================================================
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : CallCenter
// Fonte    : FB904TMK
// Função   : FB904TMK
// Data     | 03/07/2015
// Autor    | Everson da Costa Almeida
// Descrição| Calculo da Margem de Lucro, rotina executada através de gatilhos, e chamada para recalculo da margem
// Params   |
//    1     | cRotina = Nome da rotina da chamada da função
//    2     | cTipo = 1 - Margem; 2 - Contribuição Social
//    3     | nItem = posição do item na lista de itens a serem processados
//    4     | cProduto
//    5     | nPreco = preço informado na inclusão
//    6     | nQuant = preço informado na inclusão
//    7     | cTES = preço informado na inclusão
//    8     | dData = Data a ser considerada para o processo(inclusao, alteracao, liberacao ou faturamento)
//    9     | cCliente
//   10     | cLoja
//   11     | cLocal  // leef
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
#Include "TopConn.ch"
// MACHADO 05/05/21
User Function FB904TMK( cRotina, cTipo, nItem, cProduto, nPreco, nQuant, cTES, dData, cCliente, cLoja, cLocal, cDocum )
   Local nImpostos  := 0
   Local nUltPreco  := 0
   Local nCustoUnit := 0
   Local nCustoOper := 0
   Local nMargem := 0
   Local nRet    := 0
   Local lMafis  := .F.
   Local cOper   := ""
   Local nCustoB1:= 0
   Local aAreaCNA:= {}
   Local oModel
   //-----------------------
   Default cLocal   :="01"  // sb1->b1_locpad machado 31/07/19 41622
   Default cDocum   :=""    // para a memoria de calculo
   If cRotina == "MATA410"
      nItem   := N
      cProduto:= GDFIELDGET( "C6_PRODUTO", N )
      nPreco  := GDFIELDGET( "C6_PRCVEN", N )
      nQuant  := GDFIELDGET( "C6_QTDVEN", N )
      dData   := dDataBase
      cCliente:= M->C5_CLIENTE
      cLoja   := M->C5_LOJAENT
      cOper   := GDFIELDGET( "C6_OPER", N )
      If Empty( cOper )
         cTES := MaTesInt( 2, '01', cCliente, cLoja, "C", cProduto )
      Else
         cTES := GDFIELDGET( "C6_TES", N )
      Endif
   ElseIf cRotina == "TMKA271"
      If FWIsInCallStack( "U_FB501TMK" )
         nItem   := nLinha := n
         cProduto:= GDFieldGet( "UBPRODUTO" , nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
         nPreco  := GDFieldGet( "UBVRUNIT" , nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
         nQuant  := GDFieldGet( "UBQUANT" , nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
         cOper   := GDFieldGet( "UBOPER"  , nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
         cTES    := GDFieldGet( "UBTES"  , nLinha, .F., _oGdSUB:aHeader, _oGdSUB:aCols )
         dData   := dDataBase
         cCliente:= M->UA_CLIENTE
         cLoja   := M->UA_LOJA
      Else
         nItem := n
         cProduto := GDFIELDGET( "UB_PRODUTO", n )
         nPreco := GDFIELDGET( "UB_VRUNIT", n )
         nQuant := GDFIELDGET( "UB_QUANT", n )
         dData := dDataBase
         cCliente := M->UA_CLIENTE
         cLoja := M->UA_LOJA
         cOper := GDFIELDGET( "UB_OPER", n )
         If Empty( cOper )
            cTES := MaTesInt( 2, '01', cCliente, cLoja, "C", cProduto )
         Else
            cTES := GDFIELDGET( "UB_TES", n )
         Endif
      Endif
   ElseIf cRotina == "CNTA121" // machado 18/02/22 ch 59527 mudou de cnta120 para cnta121
      // COMO ERA EM ADVPL
      //      nItem  := N
      //      cProduto := GDFIELDGET( "CNE_PRODUT", N )
      //      nPreco := GDFIELDGET( "CNE_VLUNIT", N )
      //      nQuant := GDFIELDGET( "CNE_QUANT", N )
      //      cTES := GDFIELDGET( "CNE_TS", N )
      //      dData := dDataBase
      //      cCliente := M->CND_CLIENTE
      //      cLoja := M->CND_LOJACL
      // NOVO TRECHO EM MVC
      oModel    := FWModelActive()
      nItem     := 1
      xcitem:=oModel:GetValue('CNEDETAIL', "CNE_ITEM" )
      cProduto  := oModel:GetValue('CNEDETAIL', "CNE_PRODUT" )
      nPreco    := oModel:GetValue('CNEDETAIL', "CNE_VLUNIT" )
      nQuant    := oModel:GetValue('CNEDETAIL', "CNE_QUANT" )
      cTES      := oModel:GetValue('CNEDETAIL', "CNE_TS" )
      dData     := dDataBase
      cCliente  := M->CND_CLIENT
      cLoja     := M->CND_LOJACL
   ElseIf cRotina == "CNTA100"
      // as rotinas de contratos foram unificadas na CNTA300 no protheus 25
      // entao a origem de dados do cliente passa a ser um oModel,
      // e tbm não se pode considerar que já esteja gravado pois nao inclusão nao está.
      cProduto := FWFldGet( "CNB_PRODUT")
      nPreco   := FWFldGet( "CNB_VLUNIT")
      nQuant   := FWFldGet( "CNB_QUANT")
      cTES     := FWFldGet( "CNB_TS")
      dData    := dDataBase
      aAreaCNA := CNA->(GetArea())
      //CNA->(DbSetOrder(1))
      //CNA->(MsSeek(xFilial("CNA")+ CN9->CN9_NUMERO + CN9->CN9_REVISA )) trecho obsoleto - machado - 040520
      //cCliente := CNA->CNA_CLIENTE
      //cLoja   := CNA->CNA_LOJACL
      cCliente := FWFldGet("CNA_CLIENT")
      cLoja    := FWFldGet("CNA_LOJACL")
      RestArea(aAreaCNA)
   ElseIf cRotina == "FB108FAT" .Or. cRotina == "FA108FAT"
      nItem := N
      cProduto := GDFIELDGET( "Z8_PROD", N )
      nPreco := GDFIELDGET( "Z8_PRCUNIT", N )
      nQuant := GDFIELDGET( "Z8_QUANT", N )
      if m->z7_tpclien=="P"
         aCliGen:=u_ppktocli(m->z7_ufcli)  // converte para cliente generico pela UF
         cCliente:=aCligen[1]
         cLoja   :=aCligen[2]
      else
         cCliente:= M->Z7_CLIENTE
         cLoja   := M->Z7_LOJA
      endif
      cTES := MaTesInt( 2, "01", ccliente, cloja, "C", cProduto)
      dData:= dDataBase
   ElseIf cRotina == "FB501TMK"
      cRotina := "TMKA271"
      If Empty( cTES )
         cTES := MaTesInt( 2, '01', cCliente, cLoja, "C", cProduto )
      Endif
   Endif
   Default nItem := 1
   Default dData := dDataBase
   Default cTES := MaTesInt( 2, '01', cCliente, cLoja, "C", cProduto )
   dbSelectArea( "SB1" )
   SB1->( dbSetOrder( 1 ) )
   dbSelectArea( "SA1" )
   SA1->( dbSetOrder( 1 ) )
   SA1->( MsSeek( xFilial( "SA1" ) + cCliente + cLoja ) )
   If MaFisFound()
      MaFisSave()
      MaFisEnd()
      lMafis := .T.
   Endif
   //If !MaFisFound()
   MaFisIni(;
   cCliente,;  // 1-Codigo Cliente/Fornecedor
   cLoja,;   // 2-Loja do Cliente/Fornecedor
   "C",;   // 3-C:Cliente , F:Fornecedor
   "N",;   // 4-Tipo da NF
   SA1->A1_TIPO,; // 5-Tipo do Cliente/Fornecedor
   Nil,;   // 6-Relacao de Impostos que suportados no arquivo
   Nil,;   // 7-Tipo de complemento
   Nil,;   // 8-Permite Incluir Impostos no Rodape .T./.F.
   Nil,;   // 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   cRotina,;  // 10-Nome da rotina que esta utilizando a funcao
   Nil,;   // 11-Tipo de documento
   Nil,;   // 12-Especie do documento
   "";    // 13- Codigo e Loja do Prospect
   )
   MaFisAdd(;
   cProduto,;       // 1-Codigo do Produto ( Obrigatorio )
   cTES,;     // 2-Codigo do TES ( Opcional )
   nQuant,;      // 3-Quantidade ( Obrigatorio )
   nPreco,;      // 4-Preco Unitario ( Obrigatorio )
   0,;     // 5-Valor do Desconto ( Opcional )
   "",;       // 6-Numero da NF Original ( Devolucao/Benef )
   "",;    // 7-Serie da NF Original ( Devolucao/Benef )
   0,;       // 8-RecNo da NF Original no arq SD1/SD2
   0,;        // 9-Valor do Frete do admin Item ( Opcional )
   0,;        // 10-Valor da Despesa do item ( Opcional )
   0,;        // 11-Valor do Seguro do item ( Opcional )
   0,;        // 12-Valor do Frete Autonomo ( Opcional )
   Round( nQuant * nPreco, 2 ),; // 13-Valor da Mercadoria ( Obrigatorio )
   0;
   )
   //Endif
   //_cTes := cTes  // comentado em 30/04/20 - machado - leef p/renata
   // pois a existencia desta variavel neste ponto provoca redução de base duplicata
   // em FB902EST.
   //
   t11memmrg:={}  // esta variavel é PRIVATE em t11.prw. Mas se não estiver na pilha, inicializa aqui para não dar erro. - machado - 04/05/20
   fb902_1:=U_FB902EST( 1 )
   fb906  :=U_FB906EST()
   icm904:=( Iif( FB902_1 > 0, FB902_1 - FB906, 0 ) ) * nPreco / 100 //ICMS
   pis904:=U_FB902EST( 2 ) * nPreco / 100 //PIS
   cof904:=U_FB902EST( 3 ) * nPreco / 100 //COFINS
   ipi904:=U_FB902EST( 4 ) * nPreco / 100 //IPI
   //
   nImpostos += icm904
   nImpostos += pis904
   nImpostos += cof904
   nImpostos += ipi904
   SB1->( dbSetOrder( 1 ) )
   SB1->( MsSeek( xFilial( "SB1" ) + cProduto ) )
   //alteramos algumas formas de calculo para atender a formula correta de calcular a margem de contribuição
   //conforme solicitação do Christian
   B2CM1:=-999999
   If cTipo == "1"//margem de lucro em valor
      aadd(t11memmrg, "margem de lucro em valor")
      nUltPreco  := FULTCOMPRA( dData, cProduto )
      nCustoUnit := Iif( SB1->B1_MFPRECO == "1" , Iif( nUltPreco > 0, nUltPreco, IIf( SB1->B1_UPRC > 0, SB1->B1_UPRC, SB1->B1_CUSTD ) ), SB1->B1_CUSTD )
      nCustoB1   := Iif( SA1->A1_EST $ GetMV( "FB_901EST " ), SB1->B1_MCUSOP2, Iif( SB1->B1_MPCUSOP <= 0, GetMV( "FB_MPCUSOP" ), SB1->B1_MPCUSOP ) )
      //alterado por Everson da Costa Almeida 12/08/2016
      //nCustoOper := ( nPreco * Iif( SB1->B1_MPCUSOP <= 0, GetMV( "FB_MPCUSOP" ), SB1->B1_MPCUSOP ) ) / 100
      nCustoOper := ( nPreco * nCustoB1 ) / 100
      ncustounit := ncustounit*((sb1->b1_FATOR/100)+1)   //Leef/Machado ML/Renata  09/09/19
      nValMargem := ( nPreco - nImpostos ) - nCustoUnit - nCustoOper - ( nPreco * ( GetMV( "FS_IRPROJE" ) + GetMV( "FS_CSLLPRO") ) / 100 )
      Aadd(t11memmrg, "nUltPreco ="+str(nUltPreco  ,12,4))
      aadd(t11memmrg, "nPreco    ="+str(npreco     ,12,4))
      aadd(t11memmrg, "nImpostos ="+str(nimpostos  ,12,4))
      aadd(t11memmrg, "nCustoOper="+str(ncustooper ,12,4))
      aadd(t11memmrg, "nCustoUnit="+str(ncustounit ,12,4))
      aadd(t11memmrg, "nValMargem="+str(nvalmargem ,12,4))
   ElseIf cTipo == "2"//margem de contribuição social em valor
      aadd(t11memmrg, "margem de contribuição social em valor")
      nUltPreco  := FULTCOMPRA( dData, cProduto )
      nCustoUnit := Iif( nUltPreco > 0, nUltPreco, SB1->B1_UPRC )
      ncustounit := ncustounit*((sb1->b1_FATOR/100)+1)   //Leef/Machado ML/Renata  09/09/19
      nValMargem := ( nPreco - nImpostos ) - nCustoUnit
   elseif ctipo=="4"  // margem para diretoria sem fator Leef/Machado ML/Renata  09/09/19
      aadd(t11memmrg, "margem para diretoria sem fator")
      dbselectarea("SB2")
      dbSetOrder( 1 )
      dbseek(xFilial( "SB2" ) + SB1->B1_COD +cLocal )
      if found()
         //If SB2->( MsSeek( xFilial( "SB2" ) + SB1->B1_COD +SB1->B1_LOCPAD ) )
         nCustoUnit := SB2->B2_CM1
         B2CM1      := SB2->B2_CM1
      Else
         nCustoUnit := 0
      Endif
      nValMargem := ( nPreco - nImpostos ) - nCustoUnit
   Else //margem de contribuição social baseada no custo médio B2_CM1
      aadd(t11memmrg, "margem baseada no custo médio B2_CM1")
      dbselectarea("SB2")
      dbSetOrder( 1 )
      dbseek(xFilial( "SB2" ) + SB1->B1_COD +cLocal )   // Leef-Machado-13/08/19
      if found()
         //If SB2->( MsSeek( xFilial( "SB2" ) + SB1->B1_COD +SB1->B1_LOCPAD ) )
         nCustoUnit := SB2->B2_CM1
         B2CM1      := SB2->B2_CM1
      Else
         nCustoUnit := 0
      Endif
      ncustounit :=ncustounit*((sb1->b1_FATOR/100)+1)   //Leef/Machado ML/Renata  09/09/19
      nValMargem := ( nPreco - nImpostos ) - nCustoUnit
   Endif
   nMargem := ( nValMargem / nPreco ) * 100//Margem em %
   aadd(t11memmrg, "nMargem"+str( nmargem ,12,4))
   nRet := Val( Str( Round( nMargem, 4 ), 11, 4 ) )
   If lMafis
      If cRotina == "MATA410"
         MaFisEnd()
      Else
         MaFisRestore()
      Endif
   Endif
Return nRet
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : CallCenter
// Fonte    : FB904TMK
// Função   : fUltCompra
// Data     | 19/01/2016
// Autor    | Everson da Costa Almeida
// Descrição| Margem de Lucro - algoritmo para buscar o ultimo custo da ultima nota de entrada
// Params   |
//    1     | Data de emissão
//    2     | codigo do produto
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function FULTCOMPRA( dEmissao, cProduto )
   /*
   Local cQuery := ""
   Local aDados := {}
   Local nRecno := 0
   Local nAux := 0
   Local nI := 0
   Local nUltPrc := 0
   //  query abaixo ajustada por Machado - Leef - 15/05/19
   //  anteriormente pegava apenas as 100 primeiras notas, despresando as subsequentes.
   //  alterado para pegar a mais recente em ordem decrescente de recno.
   cQuery := " SELECT " + CRLF
   cQuery += "  TOP 1 SD1.R_E_C_N_O_ AS RECNO " + CRLF
   cQuery += " FROM SD1010 SD1 " + CRLF
   cQuery += " WHERE  " + CRLF
   cQuery += "  SD1.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SD1.D1_FILIAL = '" + xFilial( "SD1" ) + "' " + CRLF
   cQuery += "  AND SD1.D1_DTDIGIT <= '"+ DTOS( dEmissao ) +"' " + CRLF
   cQuery += "  AND SD1.D1_COD = '" + cProduto + "' " + CRLF
   cQuery += "  AND SD1.D1_LOCAL='01'" + CRLF
   cQuery += "  AND SD1.D1_TIPO<>'D'" + CRLF
   cQuery += " ORDER BY SD1.R_E_C_N_O_ DESC" + CRLF
   aDados := U_QRY2ARRAY( cQuery )
   nRecno := 0                                                                       machado ch 55937 26/08/21
   If Len( aDados ) > 0
      nRecno := aDados[Len( aDados )][1]
   Endif
   If nRecno > 0
      nAux := nRecno
      dbSelectArea( "SD1" )
      While .T.
         SD1->( dbGoTo( nRecno ) )
         If SD1->D1_TIPO == "D"
            nI++
            If nI >= Len( aDados )
               SD1->( dbGoTo( nAux ) )
               Exit
            Endif
            nRecno := aDados[Len( aDados ) - nI ][1]
         Else
            Exit
         Endif
      End
      SB1->(msSeek(xFilial('SB1') + SD1->D1_COD))
      nUltPrc := U_MT103UPC()
   Endif
   */
   local uparea :=getarea()
   local nUltPrc:=0
   dbselectarea("SB1")
   dbSetOrder(1)
   dbseek(xFilial("SB1")+ cProduto )
   if sb1->b1_mfpreco=='1' 
      nUltPrc:=sb1->B1_UPRC
   elseif sb1->b1_mfpreco=='2'
      nUltPrc:=sb1->B1_CUSTD
   endif    
   RestArea(uparea)  
Return nUltPrc
user Function qualuc  // informa ultima compra para conferencia
   Local aPergs := {}
   Local cCodRec := space(15)
   Local aRet := {}
   local enter:=chr(13)+chr(10)
   local nultprc:=0
   AADD( aPergs ,{1,"Data Base", dDataBase, "", "", "", "", 50, .F. } )
   aAdd( aPergs ,{1,"Produto  ",cCodRec   ,"@!",'.T.',,'.T.',40,.F.})
   if !ParamBox(aPergs ,"Parametros ",aRet)
      return .t.
   Endif
   dEmissao:=aRet[1]
   cProduto:=aRet[2]
   //  query abaixo ajustada por Machado - Leef - 15/05/19
   //  anteriormente pegava apenas as 100 primeiras notas, despresando as subsequentes.
   //  alterado para pegar a mais recente em ordem decrescente de recno.
   cQuery := " SELECT " + CRLF
   cQuery += "  TOP 1 SD1.R_E_C_N_O_ AS RECNO " + CRLF
   cQuery += " FROM SD1010 SD1 " + CRLF
   cQuery += " WHERE  " + CRLF
   cQuery += "  SD1.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SD1.D1_FILIAL = '" + xFilial( "SD1" ) + "' " + CRLF
   cQuery += "  AND SD1.D1_DTDIGIT <= '"+ DTOS( dEmissao ) +"' " + CRLF
   cQuery += "  AND SD1.D1_COD = '" + cProduto + "' " + CRLF
   cQuery += "  AND SD1.D1_LOCAL='01'" + CRLF
   cQuery += "  AND SD1.D1_TIPO<>'D'" + CRLF
   cQuery += " ORDER BY SD1.R_E_C_N_O_ DESC" + CRLF
   aDados := U_QRY2ARRAY( cQuery )
   nRecno := 0
   If Len( aDados ) > 0
      nRecno := aDados[Len( aDados )][1]
   Endif
   If nRecno > 0
      nAux := nRecno
      dbSelectArea( "SD1" )
      While .T.
         SD1->( dbGoTo( nRecno ) )
         If SD1->D1_TIPO == "D"
            nI++
            If nI >= Len( aDados )
               SD1->( dbGoTo( nAux ) )
               Exit
            Endif
            nRecno := aDados[Len( aDados ) - nI ][1]
         Else
            Exit
         Endif
      End
      SB1->(msSeek(xFilial('SB1') + SD1->D1_COD))
      nUltPrc := U_MT103UPC()
      alert(sd1->d1_doc+enter+dtoc(sd2->d2_emissao)+enter+transform(nUltPrc,"@E 999,999.9999"))
   Endif
   if nultprc<=0
      alert("Não achou ultimo custo")
   endif
Return
//*********************************************
User Function MEMCALC   // relata memoria de calculo gerada em FB904TMK
   alert("funcao desativada em 04/05/20 - tabela SZM")
Return
//*********************************************
