//{IX} ================================================================================
//{IX} 000011 = User Function MT260TOK//Validar as informações inseridas pelo Usuário Ponto de Entrada localizado na confirmação da Dialog na função A260TudoOK.
//{IX} ================================================================================
#Include 'TopConn.ch'
#Include 'Protheus.ch'
#INCLUDE "rwmake.ch"

//Diógnes Barazzutti - 2019
//este programa valida o campo de LOCAL da transferencia quando o produto possúi o campo B1_LOCALIZ marcado com 'S'
//Obrigando a digitação de ambas os locais
User Function MT260TOK //Validar as informações inseridas pelo Usuário Ponto de Entrada localizado na confirmação da Dialog na função A260TudoOK.
   Local lRet := .T.
   Local cLocaliz := ''
   Local lOri  := .T.
   Local lDest   := .T.
   Local cJustificativa := ""

   cLocaliz := posicione("SB1",1,xFilial('SB1')+cCodOrig,'B1_LOCALIZ')
   // B1_LOCALIZ = 'S'
   If upper(alltrim(cLocaliz)) == 'S'
      If alltrim(cLoclzOrig) = ''
         lOri := .F.
      EndIf
      If alltrim(cLoclzDest) = ''
         lDest := .F.
      endiF
   EndiF
   If !lOri .and. !lDest
      lRet := .F.
      MsgInfo('Informar local de destino e origem','Atenção!')
   elseIf !lOri
      lret := .F.
      MsgInfo('Informar local de origem','Atenção!')
   ElseIf !lDest
      lRet := .F.
      MsgInfo('Informar local de destino','Atenção!')
   EndIf

Return lRet


