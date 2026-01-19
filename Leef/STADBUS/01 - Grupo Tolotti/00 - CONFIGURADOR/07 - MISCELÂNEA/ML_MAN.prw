#INCLUDE "rwmake.ch"

/*/{Protheus.doc} ML_MAN
Cadastro de Manuais - Especifico para Webasto  
@author Stadtbus
@since 16/11/2005 
@version 1.0
/*/User Function ML_MAN()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ml_man    º Autor ³ Jose Vergani       º Data ³  16/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Manuais - Especifico para Webasto              º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/


// Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao.
Local cVldExc := ".T." // Validacao para permitir a exclusao.

Private cString := "SZN"

dbSelectArea("SZN")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Manuais",cVldAlt,cVldExc)

Return
