/*
Funcao		==	ConvCond
Autor		==	Alexandre Antunes de Lima
Data		==	12/12/2003
Descricao	==	Busca a descricao da condicao de pagamento.
*/

User Function ConvCond

Local _cCodCond

dbSelectArea("SE4")
dbSeek(xFilial("SE4")+M->ZD_COND)
_cCodCond:=SE4->E4_DESCRI

Return(_cCodCond)