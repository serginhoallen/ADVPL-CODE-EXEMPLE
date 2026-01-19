/*
Funcao		==	ConvClie
Autor		==	Alexandre Antunes de Lima
Data		==	26.08.03
Descricao	==	Tela de cadastramento padrao
*/

User Function ConvClie

Local _cCodClie

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+M->ZC_CLIENTE)
_cCodClie:=SA1->A1_NREDUZ

Return(_cCodClie)