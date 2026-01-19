#INCLUDE "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ML_PRSC   º Autor ³ Jose Vergani       º Data ³  03/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa que apresenta tela para a selecao de linhas co-   º±±
±±º          ³ mercializads no cadastro de cliente                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para Divibom                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ML_PRSC()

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

//20200619 - Marchi - Inserida validação para não executar o gatilho se a inclusão estiver sendo feita pelo B2B (rotina automática)
If alltrim(FunName()) == "RPC"
	Return(.T.)
ENDIF

DEFINE MSDIALOG _oDlg TITLE "Outros Fornecedores" FROM 239,309 TO 397,545 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 004,006 CheckBox oCheckBox1 Var lCheckBox1 Prompt "1 - Impulso"  Size 048,008 PIXEL OF _oDlg
	@ 017,006 CheckBox oCheckBox2 Var lCheckBox2 Prompt "2 - Take Home"      Size 048,008 PIXEL OF _oDlg
	@ 031,006 CheckBox oCheckBox3 Var lCheckBox3 Prompt "3 - Scooping"      Size 048,008 PIXEL OF _oDlg
	@ 004,066 CheckBox oCheckBox4 Var lCheckBox4 Prompt "4 - Soft Ice" Size 048,008 PIXEL OF _oDlg
	@ 067,078 Button "Ok" Size 037,012 ACTION _oDlg:End() PIXEL OF _oDlg

ACTIVATE MSDIALOG _oDlg CENTERED

//MONTA A STRING DE OUTROS FORNECEDORES
If lCheckBox1
   cString += "Impulso;"
EndIf

If lCheckBox2
   cString += "Take Home;"
EndIf

If lCheckBox3
   cString += "Scooping;"
EndIf

If lCheckBox4
   cString += "Soft Ice;"
EndIf

M->A1_DLINCOM := cString

Return(.T.)