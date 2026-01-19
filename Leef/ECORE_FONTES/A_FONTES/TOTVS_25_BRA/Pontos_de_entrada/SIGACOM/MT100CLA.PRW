#Include 'Totvs.ch'
#Include 'rwmake.ch'
#Include 'FWMVCDEF.ch'
#INCLUDE "PROTHEUS.CH"
static lRetCla  := .F.

User Function MT100CLA
	lRetCla:=MSGBOX("Deseja usar a preenchimento automático de campo (TES) ?","Atenção","YESNO")
Return


User function A103CLAS()
	//Local cAliasSD1 := PARAMIXB[1]
	Local nTesD1 := aScan(aHeader,{|x|Alltrim(x[2])=="D1_TES"})
	Local nPrdD1 := aScan(aHeader,{|x|Alltrim(x[2])=="D1_COD"})
	// VErificar variaval cNatureza
	if lRetCla
		SB1->(DbSetorder(1))
		if SB1->(Dbseek(Xfilial("SB1")+ACols[Len(ACols),nPrdD1]))
			ACols[Len(ACols),nTesD1] := SB1->B1_TE
		endif
	endif
Return


/*
ProcLogIni( {} , 'LFF811Proc' , , @cIdCV8 )
ProcLogAtu( 'INICIO', , , , .T. )
ProcLogAtu( 'ERRO' , STR0054, SA1->A1_COD + " - " + SA1->A1_LOJA + " | " + SA1->A1_NOME , , .T. )
ProcLogAtu( 'MENSAGEM' , STR0050 + SA1->A1_NOME , cLogMsg , , .T. )
ProcLogAtu( 'ERRO' , STR0051 + SA1->A1_EMAIL , cError , , .T. )
ProcLogAtu( 'ERRO' , STR0052 + cServer , cError , , .T. )
ProcLogAtu( 'ERRO' , STR0075 + cServer , cError , , .T. )
ProcLogAtu( 'FIM' , , , , .T. )
ProcLogView(cFilAnt,'LFF811Proc',,cIdCV8 )
*/
