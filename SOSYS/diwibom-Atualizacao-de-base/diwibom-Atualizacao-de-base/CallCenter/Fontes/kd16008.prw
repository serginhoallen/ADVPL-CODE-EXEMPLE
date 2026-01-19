#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16008  ³ Autor ³ Leandro               ³ Data ³ 12.08.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ AxCadastro Metas p/ Vendedor                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KD16008()

//Declaracao de Variaveis
Private cCadastro := "Metas por Vendedor"

//Monta o aRotina proprio
Private aRotina := { {"Pesquisar" ,"AxPesqui" ,0, 1} ,;
			            {"Visualizar","AxVisual" ,0, 2} ,;
			            {"Incluir"   ,"AxInclui" ,0, 3} ,;
			            {"Alterar"   ,"AxAltera" ,0, 4} ,;
			            {"Excluir"   ,"AxDeleta" ,0, 5} ,;
			            {"Copiar"    ,"U_CpMtV(SZN->(RECNO()))" ,0, 3} }

Private cDelFunc := ".T."
Private cString := "SZN"

DbSelectArea("SZN")
DbSetOrder(1)

DbSelectArea(cString)
mBrowse(6,1,22,75,cString)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KD16008   ºAutor  ³Microsiga           º Data ³  01/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CpMtV(nReg)

   Local aArea     := GetArea()
   Local cTmpAlias := ""
   Local nOk       := 0
	
	// Variaveis Locais da Funcao
	Local oEdit1
	Local oEdit2
	Local oEdit3
	Local oEdit4
	Local oEdit5
	
	// Variaveis Private da Funcao
	Private cEdit1	 := Space(06)
	Private cEdit2	 := Space(30)
	Private cEdit3	 := Space(06)
	Private cEdit4	 := Space(06)
	Private nEdit5	 := 0.00
	
	Private _oDlg				// Dialog Principal
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.                        
	Private INCLUI := .F.                        
	Private ALTERA := .F.                        
	Private DELETA := .F.
	
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery += " SELECT SZN.ZN_VENDE, "
	_sQuery += "        SZN.ZN_NOMVEND, "
	_sQuery += "        SZN.ZN_GRUPO, "
	_sQuery += "        SZN.ZN_TOTAL "
	_sQuery += "   FROM "+RetSqlName("SZN")+" SZN "
	_sQuery += "  WHERE SZN.D_E_L_E_T_ = '' "
	_sQuery += "    AND SZN.ZN_FILIAL  = '"+xFilial("SZN")+"' "
	_sQuery += "    AND SZN.R_E_C_N_O_ = "+cValToChar(nReg)
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cTmpAlias,.F.,.T.)
	If !(cTmpAlias)->(Eof())
	   cEdit1 := (cTmpAlias)->ZN_VENDE
		cEdit2 := (cTmpAlias)->ZN_NOMVEND
		cEdit3 := (cTmpAlias)->ZN_GRUPO
		cEdit5 := (cTmpAlias)->ZN_TOTAL
	EndIf
	(cTmpAlias)->(DbCloseArea())
	
	DEFINE MSDIALOG _oDlg TITLE "Copia de Meta" FROM 227,282 TO 400,752 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 004,014 Say "Mes/Ano" 						 Size 024,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 025,014 Say "Vendedor" 						 Size 025,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 046,014 Say "Grupo de Produto" 			 Size 044,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 046,083 Say "Total"    					    Size 014,008 COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ 013,014 MsGet oEdit4 Var cEdit4 			 Size 060,009 Picture "@!" COLOR CLR_BLACK PIXEL OF _oDlg
	@ 033,014 MsGet oEdit1 Var cEdit1 F3 "SA3" Size 060,009 Picture "@!" Valid( ExistCpo("SA3") ) COLOR CLR_BLACK PIXEL OF _oDlg
	@ 033,083 MsGet oEdit2 Var cEdit2          Size 151,009 Picture "@!" COLOR CLR_BLACK PIXEL OF _oDlg
	@ 056,014 MsGet oEdit3 Var cEdit3 		    Size 060,009 Picture "@!" Valid( ExistCpo("SBM") .And. ExistChav("SZN",cEdit4+cEdit1+cEdit3) ) COLOR CLR_BLACK PIXEL OF _oDlg
	@ 056,084 MsGet oEdit5 Var nEdit5 			 Size 060,009 Picture "@E 999,999,999.99" COLOR CLR_BLACK PIXEL OF _oDlg
	
	@ 072,014 Button "Ok" 					 		 Size 037,012 PIXEL OF _oDlg Action(nOk := 1, _oDlg:End())
	@ 072,059 Button "Cancelar" 					 Size 037,012 PIXEL OF _oDlg Action(_oDlg:End())

	ACTIVATE MSDIALOG _oDlg CENTERED
	
	//Grava a cópia do registro
	If nOk == 1
	
	   DbSelectArea("SZN")
	   DbSetOrder(1)
	   If !(DbSeek(xFilial("SZN")+cEdit4+cEdit1+cEdit3)) //ZN_FILIAL+ZN_MESANO+ZN_VENDE+ZN_GRUPO
	   	RecLock("SZN",.T.)
	   	ZN_FILIAL  := xFilial("SZN")
	   	ZN_MESANO  := cEdit4
	   	ZN_VENDE   := cEdit1
	   	ZN_NOMVEND := cEdit2
	   	ZN_GRUPO   := cEdit3
	   	ZN_TOTAL   := nEdit5
	   	MsUnlock("SZN")
	   EndIf
	   
	EndIf
	
   RestArea(aArea)
   
Return