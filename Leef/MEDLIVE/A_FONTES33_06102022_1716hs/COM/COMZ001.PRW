
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

/*/{Protheus.doc} COMA001
Realiza Copia do Produto
@type function
@version  
@author Paulo Soares
@since 05/11/2021
@return variant, return_description
/*/
//COMZ001('SB1','B1_COD',xFilial("SB1"),SB1->B1_COD,'0105',SB1->B1_COD)
User Function COMZ001(cTabelaAux ,cChaveAux,cFilAtuAux,cCodAtuAux,cFilNovAux,cCodNovAux)
	Local aArea     := GetArea()
	Local aEstru    := {}
	Local aConteu   := {}
	Local nPosFil   := 0
	Local cCampoFil := ""
	Local cQryAux   := ""
	Local nAtual    := 0
	Local cAlias_:=cTabelaAux
	Local nAtual1 := 0
	Local nTotal := 0
	Local bBlock := ErrorBlock()

	//A função ErrorBlock define a atuação de um manipulador (handler)
	//de erros sempre que ocorrer um erro em tempo de execução.
	//Para isso, o manipulador de erro, é especificado com um bloco de código
	DbSelectArea(cTabelaAux)

	//Pega a estrutura da tabela
	aEstru := (cTabelaAux)->(DbStruct())

	nTotal:=Len(aEstru)*2
	SetRegua(nTotal)

	//Encontra o campo filial
	nPosFil   := aScan(aEstru, {|x| "FILIAL" $ AllTrim(Upper(x[1]))})
	cCampoFil := aEstru[nPosFil][1]

	if SELECT("QRY_AUX1")>0
		dbselectarea("QRY_AUX1")
		QRY_AUX1->(DbCloseArea())
	endif
	//Faz uma consulta sql trazendo o RECNO verifica se existe
	cQryAux := " SELECT "
	cQryAux += "     R_E_C_N_O_ AS DADREC "
	cQryAux += " FROM "
	cQryAux += "     "+RetSQLName(cTabelaAux)+" "
	cQryAux += " WHERE "
	cQryAux += "     "+cCampoFil+" = '"+cFilNovAux+"' "
	cQryAux += "     AND "+cChaveAux+" = '"+cCodAtuAux+"' "
	cQryAux += "     AND D_E_L_E_T_ = ' ' "
	TCQuery cQryAux New Alias "QRY_AUX1"

	If  QRY_AUX1->(EoF())
//Caso não exista registro
		if SELECT("QRY_AUX")>0
			dbselectarea("QRY_AUX")
			QRY_AUX->(DbCloseArea())
		endif
		//Faz uma consulta sql trazendo o RECNO
		cQryAux := " SELECT "
		cQryAux += "     R_E_C_N_O_ AS DADREC "
		cQryAux += " FROM "
		cQryAux += "     "+RetSQLName(cTabelaAux)+" "
		cQryAux += " WHERE "
		cQryAux += "     "+cCampoFil+" = '"+cFilAtuAux+"' "
		cQryAux += "     AND "+cChaveAux+" = '"+cCodAtuAux+"' "
		cQryAux += "     AND D_E_L_E_T_ = ' ' "
		TCQuery cQryAux New Alias "QRY_AUX"

		//Caso exista registro
		If ! QRY_AUX->(EoF())
			//Posiciona nesse recno
			(cTabelaAux)->(DbGoTo(QRY_AUX->DADREC))

			//Percorre a estrutura

			For nAtual := 1 To Len(aEstru)
				nAtual1++
				IncRegua()
				//Se for campo filial
				If Alltrim(aEstru[nAtual][1]) == Alltrim(cCampoFil)
					aAdd(aConteu, cFilNovAux)

					//Se for o campo de código
				ElseIf Alltrim(aEstru[nAtual][1]) == Alltrim(cChaveAux)
					aAdd(aConteu, cCodNovAux)

					//Se não, adiciona
				Else
					aAdd(aConteu, &(cTabelaAux+"->"+aEstru[nAtual][1]))
				EndIf
			Next

			ErrorBlock( {|e| ChecErro(e)})

			//A função ChecErro é padrão do sistema, era se encarrega
			//de receber o erro e exibir um alerta na tela para o usuario
			//Você pode criar sua propria tela de aviso, no final deste
			//fonte mostro a sintaxe desta funcao

			Begin Transaction
				BEGIN SEQUENCE
			//Faz um RecLock
			RecLock(cTabelaAux, .T.)
			//Percorre a estrutura
			For nAtual := 1 To Len(aEstru)
				nAtual1++
				IncRegua()
				//Grava o novo valor
				&(aEstru[nAtual][1]) := aConteu[nAtual]
			Next
			(cTabelaAux)->(MsUnlock())
					ErrorBlock(bBlock)
					RECOVER
					//RECOVER - Define um ponto de recuperação,
					//dentro do bloco de sequência, para o qual o
					//fluxo de execução será desviado após a
					//execução de um comando BREAK.

					ErrorBlock(bBlock)
				END SEQUENCE
			End Transaction
		EndIf
	EndIf
	RestArea(aArea)
Return nil
