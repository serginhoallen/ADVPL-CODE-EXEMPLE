/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa ³ A010TOK  ³ Autor ³ Paulo            ³ Data ³ 28/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada chamado apos inclusao/alteracao de produto³±±
±±³          ³ Verifica se os campos B1_TIPO, B1_CONTA estao preenchidos  ³±±
±±³          ³ com conteudos validos, nao permite usar contas contabeis   ³±±
±±³          ³ bloqueadas ou invalidas e envia email caso o tipo nao este-³±±
±±³          ³ ja cadastrado na tabela PA0.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³           Descricao da Alteracao      ³  Data   ³ Autor    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                  ³         ³Rogerio/HF³±±
±±³                                                  ³         ³          ³±±
±±³                                                  ³         ³          ³±±
±±³                                                  ³         ³          ³±±
±±³                                                  ³         ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TELEMATICA                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function A010TOK()

	Local _aArea := GetArea()
	Local lHtml        := .F.
	_lB1_CONTA := .T.
	_cUserNome := AllTrim(UsrRetName(RetCodUsr()))
	_cMensagem=""
	cSubject=""
	cCC := AllTrim(UsrRetMail(RetCodUsr()))
	If Altera
		cSubject="ALTERAÇÃO DE PRODUTO"
		_cMensagem += "ALERTA DE ALTERAÇÃO :Produto" + AllTrim(M->B1_DESC) + " (" + AllTrim(M->B1_COD) + ") sofreu alterações pelo usuário "+ _cUserNome  + ". <br>"
	Endif
	If INCLUI
		cSubject="INCLUSÃO DE PRODUTO"
		_cMensagem += "ALERTA DE INCLUSÃO :Produto" + M->B1_DESC + " (" + M->B1_COD + ") sofreu alterações pelo usuário"+ _cUserNome  + ". <br>"




	Endif

	RestArea(_aArea)

	//If !Empty(_cMensagem) .And. !(_cUserEmail $ AllTrim(GetMv("MV_MAILCTB")))
	//	MsgAlert(_cMensagem+_cProblemas,"ALERTA -->> "+ProcName())
	cPara := AllTrim(GetMv("MV_MAILCTB"))
	cBCC := "joel.pereira@utcleaf.com.br"
	U_ENVIAEMAIL(cPara,cCC,cBCC,cSubject,_cMensagem,lHtml)
	// cMailTo,cSubject,cMensagem,cTitulo
	//	Endif
Return(.T.)
