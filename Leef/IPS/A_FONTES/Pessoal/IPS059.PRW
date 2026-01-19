#INCLUDE "protheus.ch"

/*/
Jean Rehermann - 20/03/2008
Manutencao do cadastro de faixas para Plano de Saude
/*/

User Function IPS059

Local cVldAlt := ".T." // Validacao para permitir a alteracao.
Local cVldExc := ".T." // Validacao para permitir a exclusao.

Private cString := "ZZF"

dbSelectArea("ZZF")
dbSetOrder(1)

AxCadastro( cString, "Faixas para plano de Saude", cVldExc, cVldAlt )

Return( .T. )