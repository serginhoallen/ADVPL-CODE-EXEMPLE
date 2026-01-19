#include "protheus.ch"
User Function E4DSPG
Return(alltrim(SE4->E4_DESCPAG))

/*
U_E4DSPG()
*** Para casos com mais de um RPO, caso ão tenhaa função para não gerar erro ***
iif(FindFunction('U_E4DSPG()'),U_E4DSPG(),"Negociacao Futura")
MV_MFATIPR = U_E4DSPG()
MV_TPAGCOM = U_E4DSPG()
*/
