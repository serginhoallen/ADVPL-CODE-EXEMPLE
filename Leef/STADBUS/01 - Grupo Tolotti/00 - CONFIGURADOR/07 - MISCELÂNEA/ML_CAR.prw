#INCLUDE "rwmake.ch"

/*/{Protheus.doc} ML_CAR
Cadastro de Carrocerias - Especifico para Webasto      
@author Stadtbus
@since 18/11/2005 
@version 1.0
/*/User Function ML_CAR()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ML_CAR    º Autor ³ Jose Vergani       º Data ³  18/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Carrocerias - Especifico para Webasto          º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

// Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao
Local cVldExc := ".T." // Validacao para permitir a exclusao

Private cString := "SZT"

dbSelectArea("SZT")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Carrocerias",cVldAlt,cVldExc)

Return
