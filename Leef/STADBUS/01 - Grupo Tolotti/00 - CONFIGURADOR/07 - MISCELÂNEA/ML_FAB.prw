#INCLUDE "rwmake.ch"


/*/{Protheus.doc} ML_FAB
 Cadastro de Fabricantes - Exclusivo Webasto   
@author Stadtbus
@since 16/11/2005 
@version 1.0
/*/User Function ML_FAB()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ML_FAB    º Autor ³ Jose Vergani       º Data ³  16/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Fabricantes - Exclusivo Webasto                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

//³ Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao.
Local cVldExc := ".T." // Validacao para permitir a exclusao.

Private cString := "SZP"

dbSelectArea("SZP")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Fabricantes",cVldAlt,cVldExc)

Return
