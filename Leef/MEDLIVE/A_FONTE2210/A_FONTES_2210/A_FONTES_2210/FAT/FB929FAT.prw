//{IX} ================================================================================
//{IX} 000013 = User Function FB929FAT(_cCliente,_cLoja,_cProduto,_cTes,_nQuant,_nPreco)
//{IX} ================================================================================
#Include 'Protheus.ch'
///*/{Protheus.doc} FB929FAT
//Função chamada por gatilho para preencher campo de imposto ICMS-ST
//@author Maurício Cemin Dani
//@since 22/03/2018
//@version 1.0
//@param _cCliente,_cLoja,_cProduto,_cTes,_nQuant,_nPreco
//@return _nRet
///*/
User Function FB929FAT(_cCliente,_cLoja,_cProduto,_cTes,_nQuant,_nPreco)
   Local _cEst     := ""
   Local _cTpCli   := ""
   Local _cRotina  := ""
   Local _aArea   := GetArea()
   Local _nRet     := 0
   If IsInCallStack("MATA410") //Pedido de Venda
      If !Empty(M->C5_CLIENTE) .AND. !Empty(M->C5_LOJACLI)
         If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)
            If !Empty(GDFieldGet("C6_PRODUTO")) .AND. !Empty(GDFieldGet("C6_TES")) .AND. !Empty(GDFieldGet("C6_QTDVEN")) .AND. !Empty(GDFieldGet("C6_PRCVEN"))
               _cCliente := M->C5_CLIENTE
               _cLoja  := M->C5_LOJACLI
               _cProduto := GDFieldGet("C6_PRODUTO")
               _cTes  := GDFieldGet("C6_TES")
               _nQuant   := GDFieldGet("C6_QTDVEN")
               _nPreco   := GDFieldGet("C6_PRCVEN")
               _cEst  := SA1->A1_EST
               _cTpCli   := SA1->A1_TIPO
               _cRotina  := "MATA410"
            Else
               Return _nRet
            EndIf
         Else
            Return _nRet
         EndIf
      Else
         Return _nRet
      EndIf
   ElseIf IsInCallStack("TMKA271") //callcenter
      If !Empty(M->UA_CLIENTE) .AND. !Empty(M->UA_LOJA)
         If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)
            If !Empty(GDFieldGet("UB_PRODUTO")) .AND. !Empty(GDFieldGet("UB_TES")) .AND. !Empty(GDFieldGet("UB_QUANT")) .AND. !Empty(GDFieldGet("UB_VRUNIT"))
               _cCliente := M->UA_CLIENTE
               _cLoja   := M->UA_LOJA
               _cProduto := GDFieldGet("UB_PRODUTO")
               _cTes   := GDFieldGet("UB_TES")
               _nQuant   := GDFieldGet("UB_QUANT")
               _nPreco   := GDFieldGet("UB_VRUNIT")
               _cEst   := SA1->A1_EST
               _cTpCli   := SA1->A1_TIPO
               _cRotina  := "TMKA271"
            Else
               Return _nRet
            EndIf
         Else
            Return _nRet
         EndIf
      Else
         Return _nRet
      EndIf
   ElseIf "FB501TMK" == AllTrim(FUNNAME())
      If !Empty(_cCliente) .AND. !Empty(_cLoja)
         SA1->(dbSetOrder(1))
         SA1->(MsSeek(xFilial("SA1")+_cCliente+_cLoja))
         If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)
            If !Empty(_cProduto) .AND. !Empty(_cTes) .AND. !Empty(_nQuant) .AND. !Empty(_nPreco)
               _cCliente := _cCliente
               _cLoja  := _cLoja
               _cProduto := _cProduto
               _cTes  := _cTes
               _nQuant   := _nQuant
               _nPreco   := _nPreco
               _cEst  := SA1->A1_EST
               _cTpCli   := SA1->A1_TIPO
               _cRotina  := "TMKA271"
            Else
               Return _nRet
            EndIf
         Else
            Return _nRet
         EndIf
      Else
         Return _nRet
      EndIf
   EndIf
   //-----------------------------------
   if empty(_cProduto)  // machado 04/08/23
      RestArea(_aArea)
      return 0
   endif   
   //------------------------------------
   // leef - machado - 10/05/2023
   nUItem :=u_CgMaFisI(_cProduto, _cCliente, _cLoja,_nQuant,_nPreco)
   if nUItem>0
      MaFisAlt("IT_VALMERC", Round( _nQuant * _nPreco, 2 ), nUItem)
      MaFisAlt("IT_QUANT"  , _nQuant  , nUItem)
      MaFisAlt("IT_PRCUNI" , _nPreco , nUItem)
      _nRet := MaFisRet(nUItem ,"IT_VALSOL" )
   else
      if !isblind()
         msgalert("Produto : "+_cProduto+CRLF+"Cliente : " +_cCliente+"/"+_cLoja,"Item ou Cadastro Invalido ")
      endif
      _nRet:=0
   endif      
   //------------------------------------
   RestArea(_aArea)
Return _nRet
