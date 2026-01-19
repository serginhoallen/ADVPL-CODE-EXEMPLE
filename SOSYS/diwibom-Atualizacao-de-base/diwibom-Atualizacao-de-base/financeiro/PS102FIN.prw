#Include 'topconn.ch'
#Include 'rwmake.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PS102FIN ³ Autor ³ Gustavo Cornelli      ³ Data ³ 25/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validação dos campos EU_TIPO e EU_CAIXA                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function PS102FIN()
Local _lRet := .T.
Local _cQuery := ""
If !Empty(M->EU_CAIXA) .AND. M->EU_TIPO == '01'
	_cQuery := " SELECT 1 FROM "+RetSqlName("SEU")+" SEU WHERE "+RetSqlCond("SEU")
	_cQuery += " AND SEU.EU_CAIXA = '"+M->EU_CAIXA+"' "
	_cQuery += " AND SEU.EU_TIPO = '01' "
	_cQuery += " AND SEU.EU_SLDADIA > 0 "
	TcQuery _cQuery New Alias _VER
	_VER->(DbGoTop())
	If !_VER->(EOF())
		_lRet := .F.
		Alert("Antes de incluir um novo adiantamento para este caixa devem ser fechados os adiantamentos em aberto. Verifique!")
	Endif       
	_VER->(DbCloseArea())            
	If _lRet
		_cQuery := " SELECT TOP 1 SEU.EU_EMISSAO, SEU.EU_DSALDO, SEU.EU_NUM FROM "+RetSqlName("SEU")+" SEU WHERE "+RetSqlCond("SEU")
		_cQuery += " AND SEU.EU_CAIXA = '"+M->EU_CAIXA+"' "
		_cQuery += " AND SEU.EU_TIPO = '01' "
		_cQuery += " ORDER BY SEU.EU_EMISSAO DESC, SEU.EU_NUM DESC "
		TcQuery _cQuery New Alias _VER
		_VER->(DbGoTop())
		If !_VER->(EOF())
			M->EU_DNUMVIN := _VER->EU_NUM
			M->EU_DSALVIN := _VER->EU_DSALDO
		Endif       
		_VER->(DbCloseArea())
	Endif
Endif

Return _lRet