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
User Function FBFAT09()
	Local lAchou:=.F.
	iF Pergunte("FBFAT09",.T.)
		If MV_PAR03=1
			DbSelectArea("SF2")
			SF2->(DbSetOrder(1))
			If SF2->(MsSeek(xFilial("SF2") + MV_PAR01+MV_PAR02))

				While !SF2->(Eof()) .and. SF2->(F2_FILIAL) + SF2->(F2_DOC)+SF2->(F2_SERIE) == xFilial("SF2") + MV_PAR01+MV_PAR02
					Reclock("SF2",.F.)
					SF2-> F2_DTLANC:=STOD("")
					Msunlock()
					lAchou:=.T.
					SF2->(DbSkip())
				Enddo

			EndIf
		else
			DbSelectArea("SF1")
			SF1->(DbSetOrder(1))
			If SF1->(MsSeek(xFilial("SF1") + MV_PAR01+MV_PAR02))

				While !SF1->(Eof()) .and. SF1->(F1_FILIAL) + SF1->(F1_DOC)+SF1->(F1_SERIE) == xFilial("SF1") + MV_PAR01+MV_PAR02
					Reclock("SF1",.F.)
					SF1-> F1_DTLANC:=STOD("")
					lAchou:=.T.
					Msunlock()
					SF1->(DbSkip())
				Enddo

			EndIf
		EndIf
		iF lAchou
			FWAlertSuccess("Mensagem de sucesso", "Sucesso")
		else
			FWAlertInfo("Verifique o filtro informado." , "Aten��o")
		EndIf
	EndIf

Return nil
