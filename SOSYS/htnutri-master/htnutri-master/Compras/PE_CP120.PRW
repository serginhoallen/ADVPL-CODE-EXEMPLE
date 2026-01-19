//{HT} ================================================================================
//{HT} 000011 = User Function MA120BUT()
//{HT} 000027 = User Function MT120ISC()
//{HT} 000051 = User Function MT120OK()
//{HT} 000111 = User Function MT120TEL()
//{HT} 000141 = User Function MTA120E()
//{HT} 000187 = User Function MT120FIM()
//{HT} ================================================================================
#INCLUDE "RWMAKE.CH"
#Define  CRLF    (chr(13)+chr(10))
User Function MA120BUT()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MA120BUT()
   //INICIO: 11/05/2009
   //APL001: Inclui Botoes na Barra de Ferramentas da Autorizacao de Entrega
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local _aMyBtn := {}
   U_ponto("MA120BUT")
   Aadd(_aMyBtn,{"S4WB005N",{|| U_TCK130() },OemToAnsi("TICKET")})
Return( _aMyBtn )
 /*User Function MT120ISC()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MT120ISC()
   //INICIO: 27/05/09
   //APL001: Carrega Campos de Usuario no Pedido de Compra
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nPosContrat := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_CONTRAT"})
   Local nPosItContr := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_ITCONTR"})
   Local nPosTPCC  := aScan(aHeader,{|x| AllTrim(x[2]) == "C7_TPCC"})
   u_ponto("MT120ISC")
   IF alias()=="SC1"
      aCols[n][nPosTPCC   ] := SC1->C1_TPCC
   else
      aCols[n][nPosTPCC   ] := SC3->C3_TPCC
      aCols[n][nPosContrat] := SC3->C3_NUM
      aCols[n][nPosItContr] := SC3->C3_ITEM
   endif
Return */
User Function MT120OK()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MT120OK()
   //INICIO: 00/00/00
   //APL001: O ponto se encontra no final da função e é disparado após
   //        a confirmação dos itens da getdados e antes do rodapé da dialog do PC,
   //        deve ser utilizado para validações especificas do usuario onde será controlada
   //        pelo retorno do ponto de entrada oqual se for .F. o processo será interrompido
   //        e se .T. será validado.
   //CHM001: Function A120TudOk() responsável pela validação de
   //        todos os itens da GetDados do Pedido de Compras / Autorização de Entrega.
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nPosPrd   := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_PRODUTO'})
   Local nQtAlmox  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_QTALMOX'})
   Local nUsuaSol  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_USUASOL'})
   Local nX          := 0
   Local cDescricao  :=""
   Local ListaProds :={}
   Local chkemit:=IF(altera,SC7->C7_EMITIDO,"N")
   u_ponto("MT120OK")
   if CCONDICAO='099'
      ALERT("CONTRATO DE DEPOSITO")
   ENDIF
   solicitante:=''
   For nX :=1 To Len( aCols )
      //if ascan(ListaProds, aCols[nX][nPosPrd])==0
      // aadd(ListaProds,aCols[nX][nPosPrd])
      //else
      // // gilberto 02/03/16 - machado
      // alert("Não Pode haver mais de um item com o mesmo código !")
      // return .f.
      //endif
      if (empty(posicione("SB1",1,xFilial("SB1")+aCols[nX][nPosPrd],"B1_POSIPI")))
         cDescricao := cDescricao +" "+ ALLTRIM(posicione("SB1",1,xFilial("SB1")+aCols[nX][nPosPrd],"B1_COD+B1_ESPECIF"))+CRLF
      EndIf
      if empty(solicitante)
         solicitante:=aCols[nX][nUsuaSol]
      endif
   Next nX
   if !empty(cDescricao)
      alert("Produto(s) sem NCM: "+CRLF + cDescricao)
   endif
   if empty(ctpfrete) // 02/04/2012
      alert("Especifique o tipo de frete !")
      return .f.
   endif
   if chkemit=="S" // 08/08/2017
      alert("Pedido impresso não pode ser alterado !")
      return .f.
   endif
   //if nTipo==1 .and. empty(solicitante)
   // alert("Informe os solicitantes dos itens !")
   // return .f.
   //endif
Return(.t.)
User Function MT120TEL()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MT120TEL()
   //INICIO: 00/00/00
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nQtAlmox := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_QTALMOX'})
   Local nQuje  := aScan(aHeader,{|x| AllTrim(x[2]) == 'C7_QUJE'})
   Local nx:=0
   Local chkemit:=IF(altera,SC7->C7_EMITIDO,"N")
   u_ponto("MT120TEL")
   for nx:=1 to len(acols)
      if nQuje==0
         acols[nx][nQtAlmox]:=0
      else
         if acols[nx][nQuje]==0
            acols[nx][nQtAlmox]:=0
         endif
      endif
   next
   if chkemit=="S" // 08/08/2017
      alert("Pedido impresso não pode ser alterado !")
   endif
Return
User Function MTA120E()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MTA120E()
   //INICIO: 00/00/00
   //APL001: Deve ser utilizado para validar se o PC ou AE será excluído ('retorno .T.') ou não ('retorno .F.') , após a confirmação do sistema.
   //CHM001: Após a montagem da dialog do pedido de compras.
   //        É acionado quando o usuário clicar nos botões OK (Ctrl O) ou CANCELAR (Ctrl X) na exclusão de um PC ou AE.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local lRet    := .T.
   Local aArea   := GetArea()
   Local cFornec := SC7->C7_FORNECE
   Local nTicket := sc7->c7_ticket
   u_ponto("MTA120E")
   if nticket>0
      // LIBERA O TICKET EM SZ9    (DESCONTOS POR ITEM (UMIDA/ARDIDO/QUEBRADO/ETC..)
      cQuery := "UPDATE "+RetSqlName("SZ9")
      cQuery += " SET Z9_PEDIDO = ' ', Z9_ITEMPC = ' ' WHERE Z9_FILIAL = '" + xFilial('SZ9') + "' AND Z9_TCK=" + STR(nTicket,6,0)
      TcSqlExec(cQuery)
      ALERT("Ticket : "+str(nticket,6,0)+" liberado para uso em outra AE.")
   endif
   RestArea(aArea)
Return(lRet)
//User Function MT120GOK()
//=====================================================//
//NOMEAR: PE_CP120.PRW
//NOMEFU: MT120GOK()
//INICIO:
//APL001: Pode ser utilizado para qualquer tratamento que o usuario necessite realizar no PC antes da contabilização do mesmo.
//CHM001: Após a execução da função de gravação A120GRAVA e antes da contabilização do Pedido de compras / AE,
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
//   Local cPedido    :=  PARAMIXB[1] // Numero do Pedido
//   Local lInclui    :=  PARAMIXB[2] // Inclusão
//   Local lAltera    :=  PARAMIXB[3] // Alteração
//   Local lExclusao  :=  PARAMIXB[4] // Exclusão
//   u_ponto("MT120GOK")
//   ALERT(SC7->C7_NUM)
//Codigo do Usuario para tratamento do Pedido de compras antes da Contabilização
//return .t.
User Function MT120FIM()
   //=====================================================//
   //NOMEAR: PE_CP120.PRW
   //NOMEFU: MT120GOK()
   //INICIO:
   //APL001: atualizar campo C1_DTPED HT-Data do pedido de compra, limpoar liberação e verificar filial de entrega.
   //CHM001: Após a restauração do filtro da FilBrowse depois de fechar a operação realizada no pedido de compras, é a ultima instrução da função A120Pedido.
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOpcao := PARAMIXB[1]   // Opção Escolhida pelo usuario
   Local cNumPC := PARAMIXB[2]   // Numero do Pedido de Compras
   Local nOpcA  := PARAMIXB[3]   // Indica se a ação foi Cancelada = 0  ou Confirmada = 1
   u_ponto("MT120FIM")
   //alert("inclui "+if(inclui,"TRUE","FALSE"))
   //alert("altera "+if(altera,"TRUE","FALSE"))
   //alert("copia " +if(lcop  ,"TRUE","FALSE"))
   if altera .or. lcop
      // GARANTE QUE ESTARÁ NO PRIMEIRO ITEM DO PEDIDO.
      dbselectarea("SC7")
      dbsetorder(1) // filial+num
      dbseek(xFilial("SC7")+cNumPc)
      do while !eof() .and. sc7->c7_num==cNumPc
         reclock("SC7",.f.)
         SC7->C7_FILENT :=xfilial("SC7") // corrige bug do campo em branco (druska 26/10/15)
         SC7->C7_LIBHT :=""     // limpa liberação HT (marilaine 26/10/15)
         msunlock()
         dbselectarea("SC7")
         dbskip()
      enddo
   endif
return .t.
