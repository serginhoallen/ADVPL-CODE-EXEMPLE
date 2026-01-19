#INCLUDE 'protheus.ch'


User Function FA060QRY()

Local aArea := GetArea()
Local cQuery := ""

cEstado := u_c2seluf()

cQuery := " E1_CLIENTE+E1_LOJA IN( "
cQuery += " SELECT A1_COD+A1_LOJA "
cQuery += " FROM "+RetSqlName("SA1")
cQuery += " WHERE A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery += " AND A1_EST IN ("+cESTADO+") "
cQuery += " AND D_E_L_E_T_ = '') "

// restaura area inicial
RestArea(aArea)

Return(cQuery)

User Function C2SELUF()
Local aArea2 := GetArea()
LOCAL cCapital
LOCAL nX
LOCAL oOk := LoadBitmap( GetResources(), "LBOK" )
LOCAL oNo := LoadBitmap( GetResources(), "LBNO" )
LOCAL oQual
LOCAL cVar := "  "
LOCAL nOpca
LOCAL oDlg
LOCAL aUFBack:={}
LOCAL aUFs:={}
LOCAL lRunDblClick := .T.

dbSelectArea("SX5")
dbSeek(xFilial("SX5")+"12")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a tabela de unidades federativas                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While X5_FILIAL+X5_tabela == xFilial("SX5")+"12"

	cCapital := Capital(X5_DESCRI)
		
	Aadd(aUFs,{.T.,SubStr(X5_CHAVE,1,4)+Iif(Len(cCapital)>15,;
		SubStr(cCapital,1,15),;
		cCapital+Space(15-Len(cCapital)))})
	dbSkip( )
End
aUFBack := aClone(aUFs)
nOpca := 0
DEFINE MSDIALOG oDlg TITLE OemToAnsi( 'Seleção de Estados - UF' ) From 9,0 To 35,50 OF oMainWnd

@0.5,  0.3 TO 13.6, 20.0 LABEL OemToAnsi( 'Seleção de Estados - UF' ) OF oDlg
@2.3,3 Say OemToAnsi("  ")
@ 1.0,.7 LISTBOX oQual VAR cVar Fields HEADER "",OemToAnsi("Estados - UF")  SIZE 150,170 ON DBLCLICK (aUFBack:=FA060Troca(oQual:nAt,aUFBack),oQual:Refresh()) NOSCROLL

oQual:SetArray(aUFBack)
oQual:bLine := { || {if(aUFBack[oQual:nAt,1],oOk,oNo),aUFBack[oQual:nAt,2]}}
oQual:bHeaderClick := {|oObj,nCol| If(lRunDblClick .And. nCol==1, aEval(aUFBack, {|e| e[1] := !e[1]}),Nil), lRunDblClick := !lRunDblClick, oQual:Refresh()}

DEFINE SBUTTON FROM 10  ,166  TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 22.5,166  TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

IF nOpca == 1
	aUFs := Aclone(aUFBack)
EndIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a string de tipos para filtrar o arquivo               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cUFs :=""
For nX := 1 To Len(aUFs)
	If aUFs[nX,1]
		if !empty(alltrim(cUFs))
			cUFs += ","
		endif
		cUFs += "'"+ALLTRIM(SubStr(aUFs[nX,2],1,3))+"'"
	End
Next nX


DeleteObject(oOk)
DeleteObject(oNo)
// restaura area inicial
RestArea(aArea2)
Return( cUFs )
                 