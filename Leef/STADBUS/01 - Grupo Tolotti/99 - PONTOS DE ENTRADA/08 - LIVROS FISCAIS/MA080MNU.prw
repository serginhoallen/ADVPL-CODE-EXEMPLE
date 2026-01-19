#INCLUDE  "rwmake.ch"
#INCLUDE  "Topconn.ch"
#INCLUDE  "protheus.ch"
#INCLUDE  "FWMVCDEF.CH"
* ----------------------------------------------------------------- *
* Programa..: MA080MNU.PRW                                          *
* Autora....: Maira                                                 *
* Data......: Janeiro, 2011                                         *
* Nota......: Ponto de Entrada Cópia de TES                         *
* Uso.......: Grupo Tolotti                                         *
* ----------------------------------------------------------------- *

/*/{Protheus.doc} MA080Mnu
Ponto de Entrada Cópia de TES.
@type function
@author totvs
@since xx/01/2011
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User function MA080Mnu ()
	//	Alterado por Dario Jr. Em: 07/02/2020. Motivo: Adequação do Ponto de Entrada ao Protheus 12.1.25
	//	De:	aadd (aRotina, {"Copiar", "U_VACpySF4 (1)",0,6,0,NIL})	. Para:
	Local aRotina := ParamIxb[1]
	ADD OPTION aRotina TITLE "Copiar" ACTION "U_VACpySF4 (1)" OPERATION 4 ACCESS 0
	RETURN(aRotina)
	//	Fim da Alteração por Dario Jr. Em: 07/02/2020. Motivo: Adequação do Ponto de Entrada ao Protheus 12.1.25
return

// --------------------------------------------------------------------------
// Copia registro atual do SF4. Royalties: Jeferson Rech (out/2003)
user function vaCpySF4 (_nQueFazer)
	Local _aAreaAnt := U_ML_SRArea ()
	local _aAmbAnt  := U_SalvaAmb ()
	Local bCampo := { |nCPO| Field(nCPO) }
	PRIVATE INCLUI := .T.

	// Se receber parametro 1, trata-se da chamada via menu.
	if _nQueFazer == 1
		If xFilial("SF4") <> SF4->F4_FILIAL .Or. (SF4->(EOF()) .and. SF4->(BOF()))
			HELP(" ",1,"ARQVAZIO")
			Return .T.
		Endif
		
		_nOpc:=AxInclui( "SF4", sf4 -> (recno ()), 3,,"U_vaCpySF4",,)

	// Se nao receber parametro, trata-se da chamada pelo AxInclui, que nao passa parametros.
	else

		// Gera variaveis 'M->' com os dados do registro atual.
		DbSelectArea("SF4")
		For i := 1 TO FCount()
			M->&(EVAL(bCampo,i)) := FieldGet(i)
		Next i
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deixa o campo do codigo do TES vazio.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->F4_CODIGO  := CriaVar("F4_CODIGO")
		M->F4_TIPO    := CriaVar("F4_TIPO")
	endif
	
	U_SalvaAmb (_aAmbAnt)
	U_ML_SRArea (_aAreaAnt)
Return
