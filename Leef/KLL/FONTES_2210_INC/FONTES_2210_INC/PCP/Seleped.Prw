#Include 'Protheus.ch'

User Function SelePed
   local cPerg:=padr("MTR700",10)
   Private
   if !Pergunte(cPerg)
      return
   endif
   dados()
   dbselectarea("QSC5")
   dbgotop()
   if eof()
      alert("Sem dados para exibir")
      DBCLOSEAREA()      
      return
   endif

   //--------------------------
   criatrab()
   //--------------------------
return
//********************************************
static function criatrab
   local aStruct:={}
   aadd(aStruct, {"OK"       ,"C",02,0})
   aadd(aStruct, {"C5NUM"    ,"C",06,0})
   aadd(aStruct, {"C5CLIENTE","C",06,0})
   aadd(aStruct, {"C5LOJACLI","C",02,0})
   aadd(aStruct, {"C5EMISSAO","D",08,0})
   aadd(aStruct, {"C5FECENT" ,"D",08,0})
   



return
//********************************************
static function Dados   
   // 01 do pedido
   // 02 ate o pedido
   // 03 do produto
   // 04 ate o produto
   // 05 Mascara do produto
   // 06 imprime ped vendas
   // 07 somar ipi ao total
   // 08 qual moeda
   // 09 quanto ao TES
   // 10 da data entrega
   // 11 ate data entrega
   // 12 converter valores
   // 13 composicao coluna impostos
   // 14 imprime descricao
   local cQueryAdd := ""
   local cWhere := "%"
   If mv_par06 == 1
      cWhere += "SC9.C9_BLEST = '" + space(TamSx3("C9_BLEST")[1]) + "' AND "
      cWhere += "SC9.C9_BLCRED = '" + space(TamSx3("C9_BLCRED")[1]) + "' AND "
      cWhere += "SC9.C9_QTDLIB > 0 AND "
   ElseIf mv_par06 == 2
      cWhere += "(SC9.C9_BLEST <> '" + space(TamSx3("C9_BLEST")[1]) + "' OR "
      cWhere += "SC9.C9_BLCRED <> '" + space(TamSx3("C9_BLCRED")[1]) + "') AND "
   EndIf
   If mv_par09 == 1
      cWhere += "SF4.F4_DUPLIC = 'S' AND "
   ElseIf mv_par09 == 2
      cWhere += "SF4.F4_DUPLIC <> 'S' AND "
   EndIf
   If ExistBlock("F700QRY")
      cQueryAdd := ExecBlock("F700QRY", .F., .F.)
      If ValType(cQueryAdd) == "C" .AND. !Empty(cQueryAdd)
         cWhere += " ( " + cQueryAdd + ") AND"
      EndIf
   EndIf
   If !Empty(cFilUsuSC5)
      cWhere += " (" + cFilUsuSC5 + ") AND"
   EndIf
   If !Empty(cFilUsuSC6)
      cWhere += " (" + cFilUsuSC6 + ") AND"
   EndIf
   cWhere += "%"
   If nOrdem = 1
      cDescOrdem:= "Pedido"
      cOrder := "%C5_FILIAL,C5_NUM,C6_ITEM%"
   ElseIf nOrdem = 2
      cDescOrdem:= "Produto"
      cOrder :="%C6_FILIAL,C6_PRODUTO,C6_NUM%"
   ELSE
      cDescOrdem:= "Data de Entrega"
      cOrder := "%C6_FILIAL,C6_ENTREG,C5_NUM,C6_ITEM%"
   EndIf
   If mv_par06 == 3
      cWhere2 := "%"
      If mv_par09 == 1
         cWhere2 += "SF4.F4_DUPLIC = 'S' AND "
      ElseIf mv_par09 == 2
         cWhere2 += "SF4.F4_DUPLIC <> 'S' AND "
      EndIf
      If ValType(cQueryAdd) == "C" .AND. !Empty(cQueryAdd)
         cWhere2 += " ( " + cQueryAdd + ") AND"
      EndIf
      If !Empty(cFilUsuSC5)
         cWhere2 += " (" + cFilUsuSC5 + ") AND"
      EndIf
      If !Empty(cFilUsuSC6)
         cWhere2 += " (" + cFilUsuSC6 + ") AND"
      EndIf
      cWhere2 += "%"
   EndIf
   If mv_par06 == 3
      BeginSql Alias "QSC5"
         SELECT
         SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_EMISSAO,
         SC5.C5_CONDPAG,SC5.C5_MOEDA,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
         SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PRODUTO,SC6.C6_DESCRI,SC6.C6_OP,SC6.C6_TES,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
         SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_PRCVEN,SC6.C6_CLI,SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_LOCAL,SC6.C6_QTDENT,SC6.C6_BLQ,
         SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_ITEM,SC9.C9_NFISCAL,SC9.C9_BLEST,SC9.C9_BLCRED,SC9.C9_PRODUTO,
         SUM(SC9.C9_QTDLIB) C9_QTDLIB,SF4.F4_FILIAL,SF4.F4_DUPLIC,SF4.F4_CODIGO,SC5.C5_ACRSFIN
         FROM %Table:SC5% SC5 ,%Table:SC6% SC6 ,%Table:SC9% SC9 ,%Table:SF4% SF4
         WHERE
         SC5.C5_FILIAL = %xFilial:SC5% AND SC5.C5_NUM >= %Exp:mv_par01% AND SC5.C5_NUM <= %Exp:mv_par02% AND
         SC5.%notdel% AND SC6.C6_FILIAL = %xFilial:SC6% AND SC6.C6_NUM   = SC5.C5_NUM AND
         SC6.C6_PRODUTO >= %Exp:mv_par03% AND
         SC6.C6_PRODUTO <= %Exp:mv_par04% AND
         SC6.C6_ENTREG  >= %Exp:dtos(mv_par10)% AND
         SC6.C6_ENTREG  <= %Exp:dtos(mv_par11)% AND
         SC6.C6_QTDVEN-SC6.C6_QTDENT > 0 AND SC6.C6_BLQ <> 'R ' AND SC6.%notdel% AND
         SC9.C9_FILIAL = %xFilial:SC9% AND SC9.C9_PEDIDO = SC6.C6_NUM AND SC6.C6_ITEM = SC9.C9_ITEM AND
         SC6.C6_PRODUTO = SC9.C9_PRODUTO AND SC9.C9_NFISCAL = ' ' AND SC9.%notdel% AND
         SF4.F4_FILIAL = %xFilial:SF4% AND
         SC6.C6_TES = SF4.F4_CODIGO AND
         %Exp:cWhere%
         SF4.%notdel%
         GROUP BY
         SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_EMISSAO,
         SC5.C5_CONDPAG,SC5.C5_MOEDA,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
         SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PRODUTO,SC6.C6_DESCRI,SC6.C6_OP,SC6.C6_TES,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
         SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_PRCVEN,SC6.C6_CLI,SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_LOCAL,SC6.C6_QTDENT,SC6.C6_BLQ,
         SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_ITEM,SC9.C9_NFISCAL,SC9.C9_BLEST,SC9.C9_BLCRED,SC9.C9_PRODUTO,
         SF4.F4_FILIAL,SF4.F4_DUPLIC,SF4.F4_CODIGO,SC5.C5_ACRSFIN
         UNION
         SELECT
         SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_EMISSAO,
         SC5.C5_CONDPAG,SC5.C5_MOEDA,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
         SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PRODUTO,SC6.C6_DESCRI,SC6.C6_OP,SC6.C6_TES,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
         SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_PRCVEN,SC6.C6_CLI,SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_LOCAL,SC6.C6_QTDENT,SC6.C6_BLQ,
         ' ' C9_FILIAL,' ' C9_PEDIDO,' ' C9_ITEM,' ' C9_NFISCAL,' ' C9_BLEST,' ' C9_BLCRED,' ' C9_PRODUTO,0 C9_QTDLIB,
         SF4.F4_FILIAL,SF4.F4_DUPLIC,SF4.F4_CODIGO,SC5.C5_ACRSFIN
         FROM %Table:SC5% SC5 ,%Table:SC6% SC6, %Table:SF4% SF4
         WHERE
         SC5.C5_FILIAL = %xFilial:SC5% AND SC5.C5_NUM >= %Exp:mv_par01% AND SC5.C5_NUM <= %Exp:mv_par02% AND
         SC5.%notdel% AND SC6.C6_FILIAL = %xFilial:SC6% AND SC6.C6_NUM = SC5.C5_NUM AND
         SC6.C6_PRODUTO >= %Exp:mv_par03% AND
         SC6.C6_PRODUTO <= %Exp:mv_par04% AND
         SC6.C6_ENTREG  >= %Exp:dtos(mv_par10)% AND
         SC6.C6_ENTREG  <= %Exp:dtos(mv_par11)% AND
         SC6.C6_QTDVEN-SC6.C6_QTDENT > 0 AND SC6.C6_BLQ <> 'R ' AND SC6.%notdel% AND
         SF4.F4_FILIAL = %xFilial:SF4% AND SC6.C6_TES = SF4.F4_CODIGO AND
         NOT EXISTS (SELECT SC9.C9_PEDIDO FROM %Table:SC9% SC9
         WHERE
         SC9.C9_FILIAL = %xFilial:SC9% AND SC9.C9_PEDIDO = SC6.C6_NUM AND SC6.C6_ITEM = SC9.C9_ITEM AND
         SC9.C9_NFISCAL = ' ' AND
         SC6.C6_PRODUTO = SC9.C9_PRODUTO AND SC9.%notdel%) AND
         %Exp:cWhere2%
         SF4.%notdel%
         ORDER BY %Exp:cOrder%
      EndSql
   Else
      BeginSql Alias "QSC5"
         SELECT
         SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_EMISSAO,
         SC5.C5_CONDPAG,SC5.C5_MOEDA,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
         SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PRODUTO,SC6.C6_DESCRI,SC6.C6_OP,SC6.C6_TES,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
         SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_PRCVEN,SC6.C6_CLI,SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_LOCAL,SC6.C6_QTDENT,SC6.C6_BLQ,
         SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_ITEM,SC9.C9_NFISCAL,SC9.C9_BLEST,SC9.C9_BLCRED,SC9.C9_PRODUTO,
         SUM(SC9.C9_QTDLIB) C9_QTDLIB,SF4.F4_FILIAL,SF4.F4_DUPLIC,SF4.F4_CODIGO,SC5.C5_ACRSFIN
         FROM %Table:SC5% SC5 ,%Table:SC6% SC6 ,%Table:SC9% SC9 ,%Table:SF4% SF4
         WHERE
         SC5.C5_FILIAL = %xFilial:SC5% AND SC5.C5_NUM >= %Exp:mv_par01% AND SC5.C5_NUM <= %Exp:mv_par02% AND
         SC5.%notdel% AND SC6.C6_FILIAL = %xFilial:SC6% AND SC6.C6_NUM = SC5.C5_NUM AND
         SC6.C6_PRODUTO >= %Exp:mv_par03% AND
         SC6.C6_PRODUTO <= %Exp:mv_par04% AND
         SC6.C6_ENTREG  >= %Exp:dtos(mv_par10)% AND
         SC6.C6_ENTREG  <= %Exp:dtos(mv_par11)% AND
         SC6.C6_QTDVEN-SC6.C6_QTDENT > 0 AND SC6.C6_BLQ <> 'R ' AND SC6.%notdel% AND
         SC9.C9_FILIAL = %xFilial:SC9% AND SC9.C9_PEDIDO = SC6.C6_NUM AND SC6.C6_ITEM = SC9.C9_ITEM AND
         SC6.C6_PRODUTO = SC9.C9_PRODUTO AND SC9.C9_NFISCAL = ' ' AND
         SC9.%notdel% AND
         SF4.F4_FILIAL = %xFilial:SF4% AND
         SC6.C6_TES = SF4.F4_CODIGO AND
         %Exp:cWhere%
         SF4.%notdel%
         GROUP BY
         SC5.C5_FILIAL,SC5.C5_NUM,SC5.C5_CLIENTE,SC5.C5_LOJACLI,SC5.C5_TIPO,SC5.C5_TIPOCLI,SC5.C5_TRANSP,SC5.C5_EMISSAO,
         SC5.C5_CONDPAG,SC5.C5_MOEDA,SC5.C5_VEND1,SC5.C5_VEND2,SC5.C5_VEND3,SC5.C5_VEND4,SC5.C5_VEND5,
         SC6.C6_FILIAL,SC6.C6_NUM,SC6.C6_PRODUTO,SC6.C6_DESCRI,SC6.C6_OP,SC6.C6_TES,SC6.C6_QTDVEN,SC6.C6_PRUNIT,SC6.C6_VALDESC,
         SC6.C6_VALOR,SC6.C6_ITEM,SC6.C6_PRCVEN,SC6.C6_CLI,SC6.C6_LOJA,SC6.C6_ENTREG,SC6.C6_LOCAL,SC6.C6_QTDENT,SC6.C6_BLQ,
         SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_ITEM,SC9.C9_NFISCAL,SC9.C9_BLEST,SC9.C9_BLCRED,SC9.C9_PRODUTO,
         SF4.F4_FILIAL,SF4.F4_DUPLIC,SF4.F4_CODIGO,SC5.C5_ACRSFIN
         ORDER BY %Exp:cOrder%
      EndSql
   EndIf










return
