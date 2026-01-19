#include "PROTHEUS.CH"
//
User function insertable()
	local aVend := {}
	local aRota := {}

	local cVend := ""
	local cRota := ""
	local ll := 1
	local oFile

//Definindo o arquivo a ser lido
	oFile := FWFileReader():New("C:\SOSYS\serginho\rotas.txt")
//Se o arquivo pode ser aberto
	If (oFile:Open())

		//Se não for fim do arquivo
		If ! (oFile:EoF())
			//Enquanto houver linhas a serem lidas
			While (oFile:HasLine())

				//Buscando o texto da linha atual
				cRota := oFile:GetLine()

				aadd(aRota,cRota )

				//Mostrando a linha no console.log
				ConOut("Rota: " + cRota)
			EndDo
		EndIf

		//Fecha o arquivo e finaliza o processamento
		oFile:Close()
	EndIf

	oFile := FWFileReader():New("C:\SOSYS\serginho\vendedor.txt")
	If (oFile:Open())

		If ! (oFile:EoF())
			While (oFile:HasLine())
				cVend := oFile:GetLine()
				aadd(aVend,cVend )
				ConOut("Rota: " + cVend)
			EndDo
		EndIf

		oFile:Close()

	EndIf

	For ll:=1 to len(aRota)
		cRota:=aRota[ll]
		cVend:=aVend[ll]
		DbSelectarea("ZRU")
		dbsetorder(2)
		dbseek(xfilial("ZRU")+cVend)
		RecLock("ZRU", .F.)
		ZRU->ZRU_ROTA := Alltrim(cRota)
		MsUnlock()
	Next

	alert("Confere a tabela")
Return



user function vtnc()

	local cDiaSem := ""
	local cMarca  := oMarkBrowse:Mark()
	local nOk     := .F.
	local nX      := 1

	nOk := FWAlertYesNo("Deseja alterar as rotas nos dias para os vendedores selecionados?", "Liberação de dias")

	if nOk

		if lCDia1
			cDiaSem := "1" + ";"
		endif
		if lCDia2
			cDiaSem += "2" +";"
		endif
		if lCDia3
			cDiaSem += "3" + ";"
		endif
		if lCDia4
			cDiaSem += "4" + ";"
		endif
		if lCDia5
			cDiaSem += "5" + ";"
		endif
		if lCDia6
			cDiaSem += "6" + ";"
		endif

		if lCDia7
			cDiaSem += "7" + ";"
		endif

		cDiaSem := SubStr(cDiaSem , 1, len(cDiaSem)-1)

		DbSelectArea(cAliasTmp)
		(cAliasTmp)->(DbGoTop())
		While ! (cAliasTmp)->(EoF())
			If oMarkBrowse:IsMark(cMarca) //verifica quantos registros estão marcados
				nTotMarc++
				aadd(aVend ,(cAliasTmp)->A3_VEND)
			EndIf
			(cAliasTmp)->(DbSkip())
		EndDo

		For nX := 1 to Len(aVend)
			nAtual++
			IncProc('Analisando registro ' + cValToChar(nAtual) + ' de ' + cValToChar(nTotMarc) + '...')

			DbSelectArea("ZRU")
			DbSetOrder(2)
			if dbseek(xfilial("ZRU")+aVend[nX])
				RecLock("ZRU", .F.)
				ZRU->ZRU_DIAROT := cDiaSem
				MsUnlock()
			endif

		Next

		FWAlertSuccess("Operação conluida!", "Aviso!")

	elseif !nOk
		FWAlertError("Operação cancelada!", "Aviso!")
		oDlg1:End()
		return .F.
	endif


return




return .t.

return
