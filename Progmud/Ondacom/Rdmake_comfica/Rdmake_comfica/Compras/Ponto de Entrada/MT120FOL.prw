//Bibliotecas
#Include "Protheus.ch"

/*--------------------------------------------------------------------------------------------------------------*
 | P.E.:  MT120FOL                                                                                              |
 | Desc:  Se encontra dentro da rotina que monta a dialog do pedido de compras após  a criação do objeto        |
 |        oFolder e antes da montagem dos gets nos folders.                                                      |
 |        Esse ponto de entrada deve ser utilizado em conjunto com o ponto de entrada 'MT120TEL', onde deve     |
 |        ser adicionado no array aTitles o título do novo folder                                                  |
 | Link:  https://tdn.totvs.com/display/public/PROT/MT120FOL                                                    |
 *--------------------------------------------------------------------------------------------------------------*/
 

//--------------------------------------------------------------------------------------------
 
User Function MT120FOL( )
 
    Local aArea     := GetArea()
    Local nOpcx    := PARAMIXB[1]
    Local aPosGet := PARAMIXB[2]
    Local lEdit     := IIF(nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx ==  6, .T., .F.) //Somente será editável, na Inclusão, Alteração e Cópia
    Local oXVenc1
	Local oXVenc2
	Local oXVenc3
    Public cXVenc1 := ""
    Public cXVenc2 := ""
    Public cXVenc3 := ""
     
    //Define o conteúdo para os campos
    If nOpcx == 3 .Or. nOpcx == 6
        cXVenc1 := CriaVar("C7_XVENC01",.F.)
        cXVenc2 := CriaVar("C7_XVENC02",.F.)
        cXVenc3 := CriaVar("C7_XVENC03",.F.)
    Else
        cXVenc1 := SC7->C7_XVENC01
        cXVenc2 := SC7->C7_XVENC02
        cXVenc3 := SC7->C7_XVENC03
    EndIf
 /*
    //Criando na janela o campo OBS
    @ 006,aPosGet[3,1] SAY Alltrim(RetTitle("C7_XVENC01")) OF oFolder:aDialogs[7] PIXEL SIZE 070,009 
    oXObsAux := TMultiget():Create(oFolder:aDialogs[7],{|u|if(Pcount()>0,cXVenc1:=u,cXVenc1)},005,aPosGet[3,2]-100,150,050,,,,,,.T.)
    oXObsAux:bHelp := {|| ShowHelpCpo( "C7_XVENC01", {GetHlpSoluc("C7_XVENC01")[1]}, 5  )}
*/
@ 009,aPosGet[09,1] SAY Alltrim(RetTitle("C7_XVENC01")) OF  oFolder:aDialogs[7] PIXEL SIZE 040,009 // "Vencimento 1"
@ 008,aPosGet[09,2] MSGET oXVenc1 VAR cXVenc1 PICTURE PesqPict('SC7','C7_XVENC01') OF oFolder:aDialogs[7] VALID VALIDCPO(1) PIXEL SIZE 060,009 HASBUTTON
@ 009,aPosGet[09,4] SAY Alltrim(RetTitle("C7_XVENC02")) OF  oFolder:aDialogs[7] PIXEL SIZE 036,009 // "Vencimento 2"
@ 008,aPosGet[09,5] MSGET oXVenc2 VAR cXVenc2 PICTURE PesqPict('SC7','C7_XVENC02') OF oFolder:aDialogs[7] VALID VALIDCPO(2) PIXEL SIZE 060,009 HASBUTTON
@ 009,aPosGet[09,7] SAY Alltrim(RetTitle("C7_XVENC03")) OF  oFolder:aDialogs[7] PIXEL SIZE 042,009 // "Vencimento 3"
@ 008,aPosGet[09,8] MSGET oXVenc3 VAR cXVenc3 PICTURE PesqPict('SC7','C7_XVENC03') OF oFolder:aDialogs[7] VALID VALIDCPO(3) PIXEL SIZE 060,009 HASBUTTON

If lEdit
	@ 008,aPosGet[09,9] BUTTON "Calcular" SIZE 035, 010 PIXEL OF oFolder:aDialogs[7] ACTION (calcCond())
EndIf
//Se não houver edição, desabilita os gets
If !lEdit
	oXVenc1:lActive := .F.
	oXVenc2:lActive := .F.
	oXVenc3:lActive := .F.
EndIf

RestArea(aArea)

Return Nil


Static Function VALIDCPO(nOpc)

	Local _cRet := .T.

	If nOpc == 1

		If (cXVenc1 - date()) < 0 .and. !Empty(cXVenc1)
			MsgAlert("Data digítada menor que a data da emissão!!!")
			_cRet := .F.
		EndIf

	ElseIf nOpc == 2

		If (cXVenc2 - date()) < 0 .and. !Empty(cXVenc2)
			MsgAlert("Data digítada menor que a data da emissão!!!")
			_cRet := .F.
		EndIf

	ElseIf nOpc == 3

		If (cXVenc3 - date()) < 0 .and. !Empty(cXVenc3)
			MsgAlert("Data digítada menor que a data da emissão!!!")
			_cRet := .F.
		EndIf

	EndIf

Return(_cRet)


Static Function calcCond()

	Local aVencto := {}
	Local nX := 0

	aVencto := Condicao(aValores[6],cCondicao,0,dDataBase,0)

	If Len(aVencto) > 3

		MsgAlert("Aviso a condição de pagamento possui mais de 3 parcelas!!!")

	EndIf

	cXVenc1 := STOD("")
	cXVenc2 := STOD("")
	cXVenc3 := STOD("")

	For nX := 1 To Len(aVencto)

		If nX > 3
			exit
		EndIf

		If nX == 1
			cXVenc1 := aVencto[nX][1]
		ElseIf nX == 2
			cXVenc2 := aVencto[nX][1]
		ElseIf nX == 3
			cXVenc3 := aVencto[nX][1]
		EndIf

	Next nX
/*
	aVencto := Condicao(nPrcVis,cCondicao,0,dDataBase,0)

	For nX := 1 To Len(aVencto)
		nValFV += MaValPres(aVencto[nX][2],aVencto[nX][1],nTaxaFor,2)
	Next nX
*/
Return
