#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PRSP   º Autor ³ Jose Vergani       º Data ³  03/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa que apresenta tela para a selecao de outros for-  º±±
±±º          ³ necedores no cadastro de prospect                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ML_PRSP()

// Variaveis Locais da Funcao
Local cEdit1	 := Space(25)
Local lCheckBox1	 := .T.
Local lCheckBox2	 := .T.
Local lCheckBox3	 := .T.
Local lCheckBox4	 := .T.
Local lCheckBox5	 := .T.
Local lCheckBox6	 := .T.
Local lCheckBox7	 := .T.
Local lCheckBox8	 := .T.
Local oCheckBox1
Local oCheckBox2
Local oCheckBox3
Local oCheckBox4
Local oCheckBox5
Local oCheckBox6
Local oCheckBox7
Local oCheckBox8
Local oEdit1

Private cString := ""
// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.                        
Private INCLUI := .F.                        
Private ALTERA := .F.                        
Private DELETA := .F.                        

DEFINE MSDIALOG _oDlg TITLE "Outros Fornecedores" FROM 239,309 TO 397,545 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 004,006 CheckBox oCheckBox1 Var lCheckBox1 Prompt "Coca-Cola"  Size 048,008 PIXEL OF _oDlg
	@ 017,006 CheckBox oCheckBox2 Var lCheckBox2 Prompt "Pepsi"      Size 048,008 PIXEL OF _oDlg
	@ 031,006 CheckBox oCheckBox3 Var lCheckBox3 Prompt "Ambev"      Size 048,008 PIXEL OF _oDlg
	@ 004,066 CheckBox oCheckBox4 Var lCheckBox4 Prompt "Elma-Chips" Size 048,008 PIXEL OF _oDlg
	@ 017,066 CheckBox oCheckBox5 Var lCheckBox5 Prompt "Souza Cruz" Size 048,008 PIXEL OF _oDlg
	@ 031,066 CheckBox oCheckBox6 Var lCheckBox6 Prompt "Danone"     Size 048,008 PIXEL OF _oDlg
	@ 042,006 CheckBox oCheckBox7 Var lCheckBox7 Prompt "Atacados"   Size 048,008 PIXEL OF _oDlg
	@ 042,066 CheckBox oCheckBox8 Var lCheckBox8 Prompt "Outros"     Size 048,008 PIXEL OF _oDlg
	@ 053,002 MsGet oEdit1 Var cEdit1 Size 114,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 067,078 Button "Ok" Size 037,012 ACTION _oDlg:End() PIXEL OF _oDlg

ACTIVATE MSDIALOG _oDlg CENTERED

//MONTA A STRING DE OUTROS FORNECEDORES
If lCheckBox1
   cString += "Coca-Cola;"
EndIf

If lCheckBox2
   cString += "Pepsi;"
EndIf

If lCheckBox3
   cString += "Ambev;"
EndIf

If lCheckBox4
   cString += "Elma-Chips;"
EndIf

If lCheckBox5
   cString += "Souza Cruz;"
EndIf     

If lCheckBox6
   cString += "Danone;"
EndIf

If lCheckBox7
   cString += "Atacados;"
EndIf

If lCheckBox8
   cString += Alltrim(cEdit1)+";"
EndIf

M->US_OUTRFOR := cString

Return(.T.)