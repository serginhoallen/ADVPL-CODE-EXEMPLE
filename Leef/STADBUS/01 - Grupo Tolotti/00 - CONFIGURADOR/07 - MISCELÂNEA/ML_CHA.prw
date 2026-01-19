#INCLUDE "rwmake.ch"

User Function ML_CHA
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPrograma  ³ML_CHA    º Autor ³ Jose Vergani       º Data ³  18/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Chassi - Exclusivo para Webasto                º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

// Declaracao de Variaveis
Local cVldAlt := ".T." // Validacao para permitir a alteracao
Local cVldExc := ".T." // Validacao para permitir a exclusao

Private cString := "SZU"

dbSelectArea("SZU")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Chassi",cVldAlt,cVldExc)

Return
