#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} F050ROT
Ponto de Entrada para Inclusão de rotinas no Contas a Pagar
@type function
@author  Thabata Leite
@since   12/09/2023
/*/
//-------------------------------------------------------------------
User Function F050ROT() 
	Local aArea	:= GetArea()
    Local aRotina := Paramixb // Array contendo os botoes padrões da rotina.
	
	// Tratamento no array aRotina para adicionar novos botoes e retorno do novo array.
	aAdd( aRotina , { "Copiar Tit. COMFICA", "u_COPYSE2", 0, 3, 0, NIL } )

	RestArea(aArea)

Return aRotina



//-------------------------------------------------------------------
/*/{Protheus.doc} COPYSE2
Função para Copia no Contas a Pagar
@type function
@author  Thabata Leite
@since   12/09/2023
/*/
//-------------------------------------------------------------------
User Function COPYSE2()
Local aArea    := GetArea()
Local aAreaSE2 := SE2->(GetArea())
Local aAreaSED := SED->(GetArea())
Local bExecuta := {|| AxInclui("SE2",SE2->(Recno()),3,/*<aAcho>*/,"u_COPIASE2()",/*<aCpos>*/,"u_COPIAVLD()",.T.,/*<cTransact>*/,/*<aButtons>*/,/*<aParam>*/,/*<aAuto>*/,/*<lVirtual>*/,.F.) }

Private dVencReaAnt := CtoD('')

If Alltrim(SE2->E2_TIPO) $ "PA|AB-|CF-|CH|COF|CS-|CSL|CSS|DDI|FB-|PIS|NDF|NDC|ISS|IRF|FT|I2-|IM-|IN-|INS|IR-|NCF|NCP"
	lRet:= .F.
	MsgAlert("Não é permitido copiar titulos do tipo "+SE2->E2_TIPO)
Else
	FINA050(,,, bExecuta,,,,,,,, )
EndIf


RestArea(aAreaSED)
RestArea(aAreaSE2)
RestArea(aArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} COPIAVLD
Função para Validação na confirmação da cópia no Contas a Pagar
@type function
@author  Thabata Leite
@since   12/09/2023
/*/
//-------------------------------------------------------------------
User Function COPIAVLD()
/*PE para validações especificas na cópia caso necessitar*/

Local lRet:= .T.

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} COPYSE2
Função para Carregar variaveis de memória com os dados da cópia
@type function
@author  Thabata Leite
@since   12/09/2023
/*/
//-------------------------------------------------------------------
User Function COPIASE2()
	Local aSE2Struct := SE2->(DBStruct())
	Local lPENoCopy  := ExistBlock("99162240")
	Local cPENoCopy  := ""
	Local cField     := ""
	Local xValue     := Nil
	Local nStru      := 0
	Local cSE2NoCopy := ""

	cSE2NoCopy += "E2_VENCTO |E2_VENCORI|E2_VENCREA|E2_BAIXA  |E2_NUMBOR |E2_DTBORDE|"
	cSE2NoCopy += "E2_LOTE   |E2_MOVIMEN|E2_VALLIQ |E2_NUMLIQ |E2_BCOCHQ |E2_AGECHQ |"
	cSE2NoCopy += "E2_BAIXA  |E2_BCOPAG |E2_LA     |E2_CTACHQ |E2_STATUS |E2_TITPAI |"
	cSE2NoCopy += "E2_TIPOLIQ|E2_DATALIB|E2_USUALIB|E2_STATLIB|E2_CODAPRO|E2_IDCNAB |"
	cSE2NoCopy += "E2_CODBAR |E2_LINDIG |"

	If lPENoCopy
		cPENoCopy := ExecBlock("J273NCop", .F. ,.F., {cSE2NoCopy})

		If ValType(cPENoCopy) == "C" .And. !Empty(cPENoCopy)
			cSE2NoCopy := cPENoCopy
		EndIf
	EndIf

	For nStru := 1 To Len(aSE2Struct)
		cField := aSE2Struct[nStru][1]
		
		If PADR(cField, 10) $ cSE2NoCopy
			If cField = "E2_STATLIB"
				CriaVar("E2_STATLIB", .T.)
			EndIf
			Loop
		EndIf

		Do Case
			Case cField == "E2_FILIAL"
				xValue := xFilial("SE2")

			Case cField == "E2_NUM"
				xValue := SPACE(09)

			Case cField == "E2_EMISSAO" .Or. cField == "E2_EMIS1"
				xValue := dDataBase

			Case cField == "E2_SALDO"
				xValue := SE2->E2_VALOR

			Case cField == "E2_ORIGEM"
				xValue := "FINA050"

			Case cField == "E2_RATEIO"
				xValue := "N"	

			Case cField == "E2_BAIXA"
				xValue := CTOD("  /  /  ")			

			OtherWise
				xValue := SE2->(FieldGet(FieldPos(cField)))
		End Case
		
		&("M->" + cField) := xValue
	Next nStru

Return Nil
