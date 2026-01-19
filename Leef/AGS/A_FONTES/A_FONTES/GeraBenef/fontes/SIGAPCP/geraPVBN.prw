#include 'protheus.ch'

user function geraPVBN(cProduto, cOp, cItem, cSequen, cOPVomp, aEmpenhos, aDadCab, aDadIte, cFornG2, cLojaG2)

	local aRet       := {.T.,'',''}
	local nPv        := 0
	local nErro      := 0
	local nhdl       := 0
	local aCabec     := {}
	local aLinha     := {}
	local aItens     := {}
	local cPedido := ''

	private lAutoErrNoFile := .T.
	private lMsErroAuto    := .F.

	aCabec := u_loopArqCfg(aDadCab,aEmpenhos)

	for nPv := 1 to len(aEmpenhos)

		aLinha := u_loopArqCfg(aDadIte,aEmpenhos,nPv)

		aAdd(aItens,aLinha)

	next nPv

	lAutoErrNoFile := .T.
	lMsErroAuto    := .F.

	if !(len(aCabec) = 0 .or. len(aItens) = 0)

		msExecAuto({|x,y,z|Mata410(x,y,z)}, aCabec, aItens, 3) //adiciona pedido de vendas

		if lMsErroAuto

			rollBackSX8()

			//makeDir('c:\Temp\')

			nhdl := fCreate(GetTempPath()+'geraPVBN.erro')

			aMsg := getAutoGRLog()

			for nErro := 1 to len(aMsg)

				cErro := aMsg[nErro] + chr(13)
				fWrite(nhdl,cErro)

			next nErro

			fClose(nhdl) // fecha arquivo texto'

			aRet[1] := .F.
			aRet[2] := 'PV'
			aRet[3] := 'Erro na criado do PV. Verifique o arquivo '+GetTempPath()+'geraPVBN.erro'

		else

			confirmSX8()

			cPedido := SC5->C5_NUM

			aRet[1] := .T.
			aRet[2] := 'PV'
			aRet[3] := SC5->C5_NUM

		endif

	else

		aRet[1] := .F.
		aRet[2] := 'PV'
		aRet[3] := 'Não foi possível montar os dados para gerar o PV BN'

	endif

	// if aRet[1]

	// 	aRet[1] := liberaPv(cPedido) /*Libera Pedido de venda*/

	// 	if !aRet[1]

	// 		aRet[1] := .F.
	// 		aRet[2] := 'PV'
	// 		aRet[3] := 'Erro na liberacao do PV. Verifique o status do pedido ' + cPedido

	// 	endif

	// endif

return aRet

// static function liberaPv(cPedido)

// 	local aArea     := getArea()
// 	local aAreaB1   := SB1->(getArea())
// 	local aAreaC5   := SC5->(getArea())
// 	local aAreaC6   := SC6->(getArea())
// 	local aAreaC9   := SC9->(getArea())
// 	local aLocal    := {}
// 	local cBlqCred  := '  '
// 	local cBlqEst   := '  '
// 	local lRet      := .T.

// 	dbSelectArea('SC9')
// 	SC9->(dbSetOrder(1)) /*C9_FILIAL + C9_PEDIDO + C9_ITEM*/

// 	dbSelectArea('SC5')
// 	dbSetOrder(1) /*C5_FILIAL + C5_NUM*/
// 	/*Posiciono no pv*/
// 	if dbSeek(xFilial('SC5') + cPedido)

// 		dbSelectArea('SC6')
// 		dbSetOrder(1) /*C6_FILIAL + C6_NUM + C6_ITEM*/
// 		/*Posiciono nos itens do pv*/
// 		if SC6->(dbSeek(xFilial('SC6') + cPedido))

// 			aAreaAux := SC6->(getArea())

// 			restArea(aAreaAux)
// 			while ! SC6->(EoF()) .and. SC6->C6_FILIAL = xFilial('SC6') .and. SC6->C6_NUM == cPedido

// 				staticCall(FATXFUN,MaGravaSC9,SC6->C6_QTDVEN,cBlqCred,cBlqEst,aLocal)

// 				dbSelectArea('SC6')
// 				recLock('SC6',.F.)

// 				SC6->C6_QTDLIB := 0

// 				SC6->(msUnLock())

// 				dbSelectArea('SC6')
// 				dbSkip()

// 			Enddo

// 			if SC5->(dbSeek(FWxFilial('SC5') + cPedido))

// 				dbSelectArea('SC5')
// 				recLock('SC5',.F.)

// 				SC5->C5_LIBEROK := 'S'

// 				SC5->(msUnLock())

// 			endif

// 		else

// 			lRet := .F.

// 		endif

// 	else

// 		lRet := .F.

// 	endif

// 	restArea(aAreaC9)
// 	restArea(aAreaC6)
// 	restArea(aAreaC5)
// 	restArea(aAreaB1)
// 	restArea(aArea)

// return lRet
