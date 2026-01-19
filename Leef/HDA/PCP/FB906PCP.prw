#Include 'Protheus.ch'
#Include 'TopConn.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB906PCP    Autor ³ Felipe Raota        ³ Data ³ 13/04/15         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³ Contato ³ felipe.raota@totvs.com.br 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Filtro de Ordens de Produção.                            	     ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB906PCP()

Local _cFiltro	:= ""
Local oBrowse := GetMBrowse()
Local aParam := {}

Local aFiltros := {}
Local cFil := 0
Local aRet := {}

aADD(aFiltros, "Nenhum")
aADD(aFiltros, "Prevista")
aADD(aFiltros, "Ocioso")
aADD(aFiltros, "Em aberto")
aADD(aFiltros, "Iniciada")
aADD(aFiltros, "Encerrado Parcialmente")
aADD(aFiltros, "Encerrado Totalmente")

aADD( aParam, { 2, "Selecione o Filtro:",, aFiltros, 100,, .T. } )

If !ParamBox(aParam, "Filtros de Ordem de Produção", aRet)
	Return
Endif

cFil := Alltrim(aRet[1])

If cFil == "Nenhum"
	
	_cFiltro := ".T."
	
ElseIf cFil == "Ocioso"
	
	_cFiltro := "@(DATEDIFF(DAY, C2_DATPRI, GetDate()) > C2_DIASOCI OR DATEDIFF(DAY, C2_EMISSAO, GetDate()) > C2_DIASOCI) "
	_cFiltro += " AND C2_TPOP = 'F' "
	_cFiltro += " AND C2_DATRF = '' "
	_cFiltro += " AND ISNULL((SELECT COUNT(*) AS RegSH6 FROM SH6010 WHERE H6_FILIAL = C2_FILIAL AND H6_OP = C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD AND D_E_L_E_T_ = ' '),0) <= 0
	
	// SC2->C2_TPOP == 'F' .And. Empty(SC2->C2_DATRF) .And. (Max((ddatabase - U_retD3Expr(1)),0) > SC2->C2_DIASOCI .Or. Max((ddatabase - SC2->C2_DATPRI),0) > SC2->C2_DIASOCI)"
	
ElseIf cFil == "Encerrado Parcialmente"
	
	_cFiltro := "@ C2_TPOP = 'F' AND C2_DATRF <> '' AND C2_QUJE < C2_QUANT "
	
	// SC2->C2_TPOP == "F" .And. !Empty(SC2->C2_DATRF) .And. SC2->(C2_QUJE < C2_QUANT)  //Enc.Parcialmente

ElseIf cFil == "Encerrado Totalmente"
	
	_cFiltro := "@ C2_TPOP = 'F' AND C2_DATRF <> '' AND C2_QUJE >= C2_QUANT "
	
	//SC2->C2_TPOP == "F" .And. !Empty(SC2->C2_DATRF) .And. SC2->(C2_QUJE >= C2_QUANT) //Enc.Totalmente
	
ElseIf cFil == "Prevista"
	
	_cFiltro := "@ C2_TPOP = 'P' "
	
	//SC2->C2_TPOP == "P" //Prevista
	
ElseIf cFil == "Em aberto"
	
	_cFiltro := "@(DATEDIFF(DAY, C2_DATPRI, GetDate()) < C2_DIASOCI AND DATEDIFF(DAY, C2_EMISSAO, GetDate()) < C2_DIASOCI) "
	_cFiltro += " AND C2_TPOP = 'F' "
	_cFiltro += " AND C2_DATRF = '' "
	_cFiltro += " AND (SELECT Count(*) as QTD FROM SD3010 WHERE D3_FILIAL = C2_FILIAL AND D3_OP = C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD AND D3_ESTORNO <> 'S' AND D_E_L_E_T_ = ' ') < 1
	_cFiltro += " AND (SELECT Count(*) as QTD FROM SH6010 WHERE H6_FILIAL = C2_FILIAL AND H6_OP = C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD AND D_E_L_E_T_ = ' ') < 1
	
	//SC2->C2_TPOP == "F" .And. Empty(SC2->C2_DATRF) .And. (U_retD3Expr(2) < 1 .And. U_retH6Expr() < 1) .And. (Max(dDataBase - SC2->C2_DATPRI,0) < If(SC2->C2_DIASOCI==0,1,SC2->C2_DIASOCI)) //Em aberto
	
ElseIf cFil == "Iniciada"
	
	_cFiltro := " C2_TPOP == 'F' "
	_cFiltro += " .AND. Alltrim(DtoS(C2_DATRF)) == '' "
	_cFiltro += " .AND. C2_QUANT > C2_QUJE "
	_cFiltro += " .AND. C2_QUJE > 0 "
	
	//SC2->C2_TPOP == "F" .And. Empty(SC2->C2_DATRF) .And. (U_retD3Expr(2) > 0 .Or. U_retH6Expr() > 0) .And. (Max((ddatabase - U_retD3Expr(1)),0) > If(SC2->C2_DIASOCI >= 0,-1,SC2->C2_DIASOCI)) //Iniciada

Endif

DbSelectArea("SC2")
Set Filter To
SC2->(dbGoTop())
oBrowse:SetFilterDefault(".T.")
SC2->(dbGoTop())
Set Filter To &(_cFiltro)
SC2->(dbGoTop())

oBrowse:SetFilterDefault(_cFiltro)

Return
