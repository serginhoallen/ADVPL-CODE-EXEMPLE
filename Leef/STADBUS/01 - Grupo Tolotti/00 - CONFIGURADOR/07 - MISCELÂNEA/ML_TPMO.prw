#INCLUDE "rwmake.ch"


/*/{Protheus.doc} ML_TPMO
Cadastro de Tipos de Motor    
@author Stadtbus
@since 16/11/2005 
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function ML_TPMO()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ML_TPMO   º Autor ³ Jose Vergani       º Data ³  16/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Tipos de Motor                                 º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

// Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao.
Local cVldExc := ".T." // Validacao para permitir a exclusao.

Private cString := "SZR"

dbSelectArea("SZR")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Tipos de Motor",cVldAlt,cVldExc)

Return
