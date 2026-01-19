//{IX} ================================================================================
//{IX} 000035 = User Function MT121BRW()
//{IX} 000065 = User Function ReenvSC7()
//{IX} 000097 = User Function LFPRINT_PC()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³MT121BRW     º Autor ³            º Data ³  29/06/16º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Ponto de entrada para inclusão de opção no pedido de comprasº±±
//±±?                                                      º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³                                          º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±ºAnalista  ³ Data    ³Manutencao Efetuada                               º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ ±±
//±±ºDario Jr  ³19/01/2019³ Adequação para o Protheus 12                º±±
//±±º    ³   ³               º±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
///*/{Protheus.doc} MT121BRW
//Ponto de Entrada para inserir opções no menu da função.
//Utilizado aqui para incluir a opção de eenviar/reenviar e-mail.
//@type function
//@author totvs
//@since 29/06/2016
//@version 1.0
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///*/
User Function MT121BRW()
   Local aTRB := GetArea()
   // ----------- Elementos contidos por dimensao ------------
   // 1. Nome a aparecer no cabecalho
   // 2. Nome da Rotina associada
   // 3. Usado pela rotina
   // 4. Tipo de Transação a ser efetuada
   //    1 - Pesquisa e Posiciona em um Banco de Dados
   //    2 - Simplesmente Mostra os Campos
   //    3 - Inclui registros no Bancos de Dados
   //    4 - Altera o registro corrente
   //    5 - Remove o registro corrente do Banco de Dados
   //    6 - Altera determinados campos sem incluir novos Regs

   //aADD( aRotina, { 'Reenviar e-mail', 'U_FB901COM()', 0, 3 } )

   //Leef tecnologia - Katieli de Oliveira 16/05/2019
   //chamado 35722 - adicionada opção para envio do email para aprovação do pedido selecionado.
   //------------------------------------------------------------------------------------------------------
   aADD( aRotina, { 'Solicitar_Aprovacao', 'U_WfPedApr()', 0, 3 } )
   //fim chamado 35722
   //-------------------------------------------------------------------------------------------------------

   aADD( aRotina, { 'Reenviar e-mail'     , 'U_ReenvSC7()'                         , 0, 3 } )
   aADD( aRotina, { 'Imprime P.Compra'    , 'U_LFPRINT_PC()'                       , 0, 3 } )
   aADD( aRotina, { 'Pedidos Nao Enviados', 'U_PCNAOENV()'                         , 0, 2 } )
   RestArea(aTRB)
Return



User Function ReenvSC7()

   ///* Incluído em 19/01/2019 por Dario Jr. Objetivo: Adequação Protheus versão 12*/
   Local cFilDoc := ""
   Local cFornece:= ""
   Local cLoja := ""
   Local cDocto := ""
   PUTMV("MV_SPEDCOM","")
   cFilDoc := SC7->C7_FILIAL
   cFornece:= SC7->C7_FORNECE
   cLoja   := SC7->C7_LOJA
   cDocto  := SC7->C7_NUM
   // Tratamento de Pedidos já enviados por e-mail
   If !empty(sc7->c7_lgenvio)  // Já foi enviado e-mail
      If MSGYESNO("Já foi enviado e-mail deste pedido de compras para o Fornecedor. Confirma o reenvio do e-mail?","!!! ATENCAO !!!")
         U_FB901COM(.T.,cFilDoc,cFornece,cLoja,cDocto) // se é ou não um Reenvio
      EndIF
   Else
      U_FB901COM(.T.,cFilDoc,cFornece,cLoja,cDocto) // se é ou não um Reenvio
   EndIf
   ///* 19/01/2019 */
Return

User Function LFPRINT_PC()
   Local cFilDoc := ""
   Local cFornece:= ""
   Local cLoja := ""
   Local cDocto := ""
   cFilDoc := SC7->C7_FILIAL
   cFornece:= SC7->C7_FORNECE
   cLoja   := SC7->C7_LOJA
   cDocto  := SC7->C7_NUM
   U_FB901COM(.T.,cFilDoc,cFornece,cLoja,cDocto,.T.)
Return
