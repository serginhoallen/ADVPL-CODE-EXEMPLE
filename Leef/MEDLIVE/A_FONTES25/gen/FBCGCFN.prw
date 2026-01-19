#Include 'Protheus.ch'

/*/{Protheus.doc} FBCGCFN
Retorna CGC para Cnab
@type function
@author Claudio H. Ferreira
@since 11/07/2017
/*/User Function FBCGCFN()
Local cRet := ""

cRet := IIF(LEN(alltrim(SA1->A1_CGC))=14,SA1->A1_CGC,PADL(alltrim(SA1->A1_CGC),14,'0')) 


Return cRet

