/*
Funcao		==	CpCodCli
Autor		==	Alexandre Antunes de Lima
Data		==	26.08.03
Descricao	==	Tela de cadastramento padrao
*/

User Function ConvProd

Local _cCodProd

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+M->ZD_CODPROD)
_cCodProd:=SB1->B1_DESC

Return(_cCodProd)