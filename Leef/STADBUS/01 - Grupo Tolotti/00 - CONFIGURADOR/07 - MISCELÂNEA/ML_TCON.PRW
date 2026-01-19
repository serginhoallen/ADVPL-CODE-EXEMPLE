#INCLUDE "rwmake.ch"


/*/{Protheus.doc} ML_TCON
Cadastro de Tipos de Construcao 
@author Stadtbus
@since 16/11/2005 
@version 1.0
/*/User Function ML_TCON()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ML_TCON   º Autor ³ Jose Vergani       º Data ³  16/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Tipos de Construcao                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

// Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao.
Local cVldExc := ".T." // Validacao para permitir a exclusao.

Private cString := "SZS"

dbSelectArea("SZS")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Tipos de Construção",cVldAlt,cVldExc)

Return
