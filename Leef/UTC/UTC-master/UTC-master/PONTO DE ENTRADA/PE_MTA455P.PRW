#Include 'Protheus.ch'
#Include 'RwMake.ch'

//----- Leef - Douglas - 26/05/2022 - CH 60936

User Function MTA455P()
//Após carregar tela de liberação de estoque

   Local cCodUser          := RetCodUsr() //Pega usuário logado
   Local cNomeusr          := UsrFullName(cCodUser)
   Local lRet              := .F.
   Local cParam            := GETMV("LF_USRBLOQ") //Somente Usuários contidos no parâmetro podem realizar liberação no MATA455
   Local nSaldo            := SaldoSB2()
   Local nQtdlib           := SC9->C9_QTDLIB
   Local nTotal            := nSaldo - nQtdlib
   Local cSubject          := "Liberação de Estoque realizada"
   Local _cMensagem        := ""
   Local cPara             
   Local cCc               := ""  
   Local lHtml             := .F.
   Local cRastro           := GETMV("MV_RASTRO")
   Local cB1rastro         := Alltrim(Posicione('SB1',1,xFilial('SB1')+SC9->C9_PRODUTO,'B1_RASTRO'))
   
  
   IF cCodUser $ cParam //Verifica se usuário logado consta no parâmetro
      lRet := .T.  
   else
      Alert("Usuário sem permissão para liberação de estoque.") 
   Endif
   If cRastro = "S" .and. cB1rastro <> "N"
      lRet := .F.
      Alert("Produto com controle de rastro não pode ter liberação manual.")
   Endif
   If lRet=.T.  .and. nTotal < 0
      _cMensagem := "Liberação de Estoque do item " + SC9->C9_PRODUTO + " realizada, essa liberação deixará o item com saldo negativo. Pedido " + SC9->C9_PEDIDO + ". Liberado pelo usuário: " + cCodUser+ " - "+cNomeusr+"."
      cPara := AllTrim(GetMv("MV_MAILEST"))
	   cBCC := "joel.pereira@utcleaf.com.br"
	   U_ENVIAEMAIL(cPara,cCC,cBCC,cSubject,_cMensagem,lHtml)  
   endif
      
Return lRet
