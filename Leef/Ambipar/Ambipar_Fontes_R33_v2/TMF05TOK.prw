#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMF05TOK  บAutor  ณ Experfite          บ Data ณ  29/11/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida confirmacao de gravacao do agendamento              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AMBIPAR                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//usava quando a tabela de frete a para era sobre 60%, hoje com a nova tabela nใo usa mais
User Function TMF05TOK()

Local lRet    := .T.
Local nOpcx   := ParamIXB[1]
Local lObrCot := SuperGetMv('ES_OBRCOT',,.F.) //-- Define se ้ obrigatorio gerar cota็ใo para o agendamento 
Local nCnt    := 0

If lObrCot .And. ( nOpcx == 3 .Or. nOpcx == 4 )                 
	For nCnt := 1 To Len(aCols)
		If !GdDeleted(nCnt) .And. GDFieldGet("DF1_STACOL",nCnt) <> StrZero(9,Len(GDFieldGet("DF1_STACOL",nCnt)))
			If Empty(GDFieldGet("DF1_NUMCOT",nCnt))
				MsgAlert('ษ necessแrio gerar cota็ใo para o item '+GDFieldGet("DF1_ITEAGE",nCnt))
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nCnt
EndIf															

Return lRet
