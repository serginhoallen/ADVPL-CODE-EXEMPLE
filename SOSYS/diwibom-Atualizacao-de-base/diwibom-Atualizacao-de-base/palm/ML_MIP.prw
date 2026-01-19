#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_MIP    บ Autor ณ Jose Vergani       บ Data ณ  21/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Programa com tela para organizar as rotinas de manipulacao บฑฑ
ฑฑบ          ณ das informacoes dos PalmTops                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Divibom                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ML_MIP()

// Variaveis Locais da Funcao
Local _sLabel  := "Usuario Logado: "+Substr(cUsername,0,15)

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.                        
Private INCLUI := .F.                        
Private ALTERA := .F.                        
Private DELETA := .F.                        

DEFINE MSDIALOG _oDlg TITLE "Manipulacao de Informacoes dos Smartfones" FROM 220,270 TO 611,809 PIXEL

	// Cria as Groups do Sistema
	@ 003,002 TO 196,271 LABEL "" PIXEL OF _oDlg
	@ 039,009 TO 092,264 LABEL "" PIXEL OF _oDlg
	@ 119,009 TO 171,264 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 010,007 Say _sLabel                                              Size 092,008 COLOR CLR_BROWN PIXEL OF _oDlg
	
	@ 031,076 Say "..::  Operacoes para Smartfone dos Vendedores   ::.."    Size 119,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 057,036 Button "Importar Informacoes"                            Size 057,016 PIXEL OF _oDlg ACTION Processa({||U_ML_PLM()})
//	20131219 - PARA CHAMAR FUNCAO QUE GERA MAIS DE UM DIA DE ARQUIVOS PARA OS VENDEDORES
@ 057,181 Button "Exportar Informacoes"                            Size 057,016 PIXEL OF _oDlg ACTION Processa({||U_ML_EPV()})
// @ 057,181 Button "Exportar Informacoes"                            Size 057,016 PIXEL OF _oDlg ACTION Processa({||U_ML_EXPN()})
	
	@ 111,076 Say "..:: Operacoes para Smartfone dos Coordenadores ::.." Size 126,008 COLOR CLR_RED PIXEL OF _oDlg
	@ 140,036 Button "Import. Inf. Coordenador"                          Size 057,016 PIXEL OF _oDlg ACTION Processa({||U_ML_IPC()})
	@ 140,181 Button "Export. Inf. Coordenador"                          Size 057,016 PIXEL OF _oDlg ACTION Processa({||U_ML_EPC()})
	
	@ 180,230 Button "Finalizar"                                       Size 037,013 PIXEL OF _oDlg ACTION _oDlg:End()
	@ 188,003 Say "TI Diwibom"                                         Size 027,006 COLOR CLR_BLUE PIXEL OF _oDlg

ACTIVATE MSDIALOG _oDlg CENTERED

Return
