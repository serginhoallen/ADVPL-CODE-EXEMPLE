#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} MBRWBTN
Valida usuarios para exclusao / alteracao / inclusao / copiar / facilitador

@type		function
@author		Michel Novelo
@since 		25/09/2020

@obs    	Atualização 2022.01.21. Eurai Rapelli - #77096 - Impedir novos cadastros em filial
/*/
User Function MBRWBTN()
Local cIDUser		:=  ""
Local cAlias		:= PARAMIXB[ 1 ]
Local nOption		:= PARAMIXB[ 3 ]
Local cFuncao		:= PARAMIXB[ 4 ]
Local lRet   		:= .T.
Local cMenuC		:= Alltrim(FWGetMnuFile())

// nOption = 2 = Visualizar
// nOption = 3 = Incluir
// nOption = 4 = Alterar
// nOption = 5 = Excluir
// nOption = 6 = Consulta
// nOption = 7 = Copia
// nOption = 8 = facilitador

Begin Sequence

	If "_LEITURA.XNU" $ UPPER(cMenuC)
		If nOption == 3 .OR. nOption == 4 .OR. nOption == 5 .OR. nOption == 7 .OR. nOption == 8
			Help( ,, 'HELP',, '[MBRWBTN] Não é permitido a utilização desta Função!', 1, 0)
			lRet := .F.; Break
		EndIf
	EndIf

	If At(AllTrim(cFilAnt),GetMV('AM_MBRWBTN',.F.,'02046')) > 0 .AND. ( nOption == 3 .OR. nOption == 4 .OR. nOption == 5 )
		Help( ,, 'HELP',, '[MBRWBTN] Não é permitido a utilização desta Função na filial 02046!', 1, 0)
		lRet := .F.; Break
	Endif

End Sequence


Return( lRet )
