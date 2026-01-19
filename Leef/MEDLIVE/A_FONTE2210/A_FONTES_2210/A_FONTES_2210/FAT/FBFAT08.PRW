#Include 'Protheus.ch'
//Variáveis Estáticas
/*/{Protheus.doc} FBFAT08
Função para aJUSTA SZAE Z07 solictado por Renata
@author Paulo Soares
@since 25/05/2022
@version 1.0
    @return Nil, Função não tem retorno
    @example
    FBCNT04()
    @obs Os campos chave usado entre cabeçalho e grid são:
/*/
User Function FBFAT08()

	iF Pergunte("FB010FAT",.T.)
		If !FWAlertNoYes("Atenção o EAN "+  MV_PAR01+ ' tera todos os PF alterados ', "Tiulo FBFAT08")
			Return NIL
		EndIf
		DbSelectArea("SZA")
		SZA->(DbSetOrder(1))
		If SZA->(MsSeek(xFilial("SZA") + MV_PAR01))
			While !SZA->(Eof()) .and. SZA->(ZA_FILIAL) + SZA->(ZA_EAN) == xFilial("SZA") + MV_PAR01
				Reclock("SZA",.F.)
				If SZA-> ZA_PERCENT=0
					SZA->ZA_VALPF:=MV_PAR02
				ElseIf SZA-> ZA_PERCENT=12
					SZA->ZA_VALPF:=MV_PAR03
				ElseIf SZA-> ZA_PERCENT=17
					SZA->ZA_VALPF:=MV_PAR04
				ElseIf SZA-> ZA_PERCENT=17.5
					SZA->ZA_VALPF:=MV_PAR05
				ElseIf SZA-> ZA_PERCENT=18
					SZA-> ZA_VALPF:=MV_PAR06
				ElseIf SZA-> ZA_PERCENT=19
					SZA-> ZA_VALPF:=MV_PAR07
				ElseIf SZA-> ZA_PERCENT=20
					SZA-> ZA_VALPF:=MV_PAR08
				ElseIf SZA-> ZA_PERCENT=21
					SZA-> ZA_VALPF:=MV_PAR09
				ElseIf SZA-> ZA_PERCENT=22
					SZA-> ZA_VALPF:=MV_PAR10
				EndIF
				Msunlock()
				SZA->(DbSkip())
			Enddo
		else
			FWAlertInfo("Verifique o filtro informado." , "ATENÇÃO")
			Return nil
		EndIf
		DbSelectArea("Z07") //Z07_FILIAL+Z07_EAN1
		Z07->(DbSetOrder(1))
		If Z07->(MsSeek(xFilial("Z07") + MV_PAR01))


			While !Z07->(Eof()) .and. Z07->(Z07_FILIAL + Z07_EAN1) == xFilial("Z07") + MV_PAR01
				Reclock("Z07",.F.)
				Z07->Z07_PF00:=MV_PAR02
				Z07->Z07_PF12:=MV_PAR03
				Z07->Z07_PF17:=MV_PAR04
				Z07->Z07_PF17A:=MV_PAR04
				Z07->Z07_PF175:=MV_PAR05
				Z07->Z07_PF175A:=MV_PAR05
				Z07-> Z07_PF18:=MV_PAR06
				Z07->  Z07_PF18A:=MV_PAR06
				Z07-> Z07_PF19:=MV_PAR07
				Z07-> Z07_PF20:=MV_PAR08
				Z07-> Z07_PF21:=MV_PAR09
				Z07-> Z07_PF22:=MV_PAR10
				Msunlock()
				Z07->(DbSkip())
			Enddo
			FWAlertSuccess("Alteração concluida", "Sucesso")
		else
			FWAlertInfo("Verifique o filtro informado." , "Aten磯")
			Return nil
		EndIf
	EndIf
Return nil
