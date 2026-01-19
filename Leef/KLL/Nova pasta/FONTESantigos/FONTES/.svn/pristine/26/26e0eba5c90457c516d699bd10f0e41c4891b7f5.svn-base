#Include 'Totvs.ch'
//#INCLUDE "APVT100.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KLLM060  ³ Autor ³ Joao Mattos           ³ Data ³11/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Apontar Producao PCP mod2                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_KLLM060()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                             		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function KLLM060()

Local aArea			:= GetArea()
Local aAreaSC2		:= SC2->( GetArea() )
Local aAreaSH6		:= SH6->( GetArea() )
Local aAreaSH8		:= SH8->( GetArea() )
Local cQuery		:= ""
Local cAliasSG2		:= GetNextAlias()
Local lLancado		:= .f.
Local cOp			:= SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN
Local nTamH6PROD	:= TamSx3("H6_PRODUTO")[1]
Local nTamH6OP		:= TamSx3("H6_OP")[1]
Local nTamH6OPER	:= TamSx3("H6_OPERAC")[1]

SH6->( DbSetOrder(3) ) // H6_FILIAL + H6_PRODUTO + H6_OP + H6_OPERAC + H6_LOTECTL + H6_NUMLOTE

DbSelectArea("SC2")
DbSetOrder(1) // C2_FILIAL + C2_NUM + C2_ITEM + C2_SEQUEN + C2_ITEMGRD
If DbSeek( xFilial("SC2") + cOp )

	cQuery	:= " SELECT G2_OPERAC, G2_RECURSO, G2_KLAUTOM, R_E_C_N_O_ REG_SG2 "
	cQuery	+= " FROM " + RetSqlName("SG2") + " SG2 (NOLOCK)"
	cQuery	+= " WHERE   SG2.G2_FILIAL  = '" + xFilial("SG2")	+ "' "
	cQuery	+= "     AND SG2.G2_PRODUTO = '" + SC2->C2_PRODUTO	+ "' "
	cQuery	+= "     AND SG2.D_E_L_E_T_ = ' ' "
	cQuery	+= " ORDER BY G2_FILIAL, G2_OPERAC "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cAliasSG2, .F., .T.)
	While !Eof()

		// Verificar se a operacao ja foi digitada nos apontamentos
		lLancado	:= .f.
		If SH6->( DbSeek( xFilial("SH6") + PadR(SC2->C2_PRODUTO, nTamH6PROD) + PadR(cOP, nTamH6OP) + PadR((cAliasSG2)->G2_OPERAC, nTamH6OPER) ) )
			lLancado	:= .t.
		EndIf

		If (cAliasSG2)->G2_KLAUTOM == "S"
			// Se a operacao nao foi digitada nos apontamentos
			If !lLancado
				DbSelectArea("SG2")
				DbGoTo( (cAliasSG2)->REG_SG2 )
				// Producao PCP Mod2
				KM060PROD( cOP, SC2->C2_PRODUTO, (cAliasSG2)->G2_OPERAC, SC2->C2_LOCAL, (cAliasSG2)->G2_RECURSO, SC2->C2_QUANT	)
			EndIf
		Else
			If !lLancado
				// Sair, pois a proxima operacao nao eh automatica e nao estah lancada
				//VTAlert("Operação: " + (cAliasSG2)->G2_OPERAC,"Próxima Operação",.T.,8000)
				Exit
			EndIf
		EndIf

		DbSelectArea(cAliasSG2)
		DbSkip()
	EndDo
	DbSelectArea(cAliasSG2)
	DbCloseArea()
EndIf

RestArea ( aAreaSH8 )
RestArea ( aAreaSH6 )
RestArea ( aAreaSC2 )
RestArea ( aArea )

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KM060PROD³ Autor ³ Joao Mattos           ³ Data ³11/12/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Producao PCP mod2                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KM060PROD()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 - Numero da Ordem de Producao                       ³±±
±±³          ³ Expc02 - Tipo Movimentacao de Producao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                             		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLLM060                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function KM060PROD( _cOP, _cProduto, _cOperacao, _cLocal, _cRecurso, _nQtde )

Local aArea		:= GetArea()
Local nOpc		:= 3 //inclusão
Local aMata680	:= {}
Local nModuloOld:= nModulo // Guarda o modulo em que esta
Local cMsgErro	:= ""
Local aMsg		:= {}

nModulo			:= 4 // Estoque/Custos
lMsHelpAuto		:= .T.
lMSErroAuto		:= .F.
lAutoErrNoFile	:= .T.

aAdd( aMata680, { "H6_FILIAL"   , xFilial("SH6"),NIL})
aAdd( aMata680, { "H6_OP"		, _cOP			,NIL})
aAdd( aMata680, { "H6_PRODUTO"	, _cProduto		,NIL})
aAdd( aMata680, { "H6_OPERAC"	, _cOperacao	,NIL})
aAdd( aMata680, { "H6_RECURSO"	, _cRecurso		,NIL})
aAdd( aMata680, { "H6_DATAINI"	, dDataBase		,NIL})
aAdd( aMata680, { "H6_DATAFIN"	, dDataBase		,NIL})
aAdd( aMata680, { "H6_QTDPROD"	, _nQtde		,NIL})
aAdd( aMata680, { "H6_QTDPERD"	, 0				,NIL})
aAdd( aMata680, { "H6_PT"		, "T"			,NIL})
aAdd( aMata680, { "H6_LOCAL"	, _cLocal		,NIL})
aAdd( aMata680, { "H6_DTAPONT"	, dDataBase		,NIL})

MsExecAuto( {|x,y|MATA681(x,y)}, aMata680, nOpc )
nModulo		:= nModuloOld // Restaura o modulo
lMsHelpAuto	:=	.F.
If lMsErroAuto
	aMsg := GetAutoGRLog()
	aEval(aMsg,{|x| cMsgErro += x + CRLF })
	cMsgErro += "Pressione <ENTER> para sair." + CRLF
	VTAlert(cMsgErro,"Erro no Apontamento Automático",.T.,Nil)
	DisarmTransaction()
	Break
EndIf

RestArea ( aArea )

Return ( Nil )
