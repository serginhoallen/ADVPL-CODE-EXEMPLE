#include 'TOTVS.CH'
#Include 'Protheus.ch'
User Function CNT121BT()
	If Type('aRotina') == 'A'
		aAdd(aRotina,{"Estorno e-Core(AnalisePV)","U_BtnPonto(CND->CND_NUMMED)",0,1,0,NIL,NIL,NIL})
	Endif
Return

User Function BtnPonto(cNumMD)
	Local aRrSC5 := U_C5TemMD(cNumMD)

	if aRrSC5[1]
		if (lRet:=PV410EST(aRrSC5[2]))
			CN121Menu(6)
		endif
	endif
Return




static function PV410EST(cNumPV)
	local lRet           := .t.
	local aNaoEstornados := {}
	local aArea          := getArea()
	local aAreaSC6       := SC6->(getArea())
	local aAreaSC9       := SC9->(getArea())
	local nX
	dbSelectArea('SC6')
	SC6->(dbSetOrder(1))
	//-- Posiciono nos Itens do Pedido
	if	SC6->(DbSeek(xFilial('SC6')+cNumPV) )
		while	(!(SC6->(Eof())) .and. SC6->C6_FILIAL == xFilial('SC6') .and.SC6->C6_NUM  == cNumPV)
			lC6NoNF:=.T.
			dbSelectArea('SC9')
			SC9->(dbSetOrder(1))
			if	SC9->(DbSeek(xFilial('SC9')+SC6->C6_NUM+SC6->C6_ITEM))
				while	SC9->((!Eof()) .and. SC9->C9_FILIAL == xFilial('SC9') .and. SC9->C9_PEDIDO == SC6->C6_NUM .and. SC9->C9_ITEM   == SC6->C6_ITEM )
					lC6NoNF:=!(SC9->(C9_BLEST+C9_BLCRED) == '1010')
					if	SC9->(C9_BLEST+C9_BLCRED) <> '1010'
						if !(A460Estorna())
							aAdd( aNaoEstornados, {SC6->C6_ITEM, SC6->C6_PRODUTO } )
						endIf
					endIf
					dbSelectArea("SC9")
					SC9->(dbSetOrder(1))
					SC9->(dbSkip())
				endDo
			endIf
			if lC6NoNF
				if reclock("SC6",.F.)
					SC6->C6_QTDEMP := 0
					SC6->(MSUNLOCK())
				endif
			endif
			SC6->(dbSkip())
		endDo
	endIf
	if	len(aNaoEstornados) > 0
		cMsg := 'Problema:' + CRLF
		cMsg += 'Os seguintes itens não tiveram suas liberações estornadas:  ' + CRLF
		for nX := 1 to len(aNaoEstornados)
			cMsg += aNaoEstornados[nX,1] + '-' + aNaoEstornados[nX,2]+ CRLF
		next nX
		cMsg +=  CRLF + 'Solução:' + CRLF
		cMsg += 'Estorne as Liberações previamente ou contate o Apoio Comercial ' + CRLF
		cMsg += CRLF + 'Após Execute novamente a rotina.' + CRLF
		aviso( 'PE_CN121EST', cMsg, {"  Ok  "}, 3)
		lRet := .f.
	endIf
	restArea(aAreaSC6)
	restArea(aAreaSC9)
	restArea(aArea)
return(lRet)
