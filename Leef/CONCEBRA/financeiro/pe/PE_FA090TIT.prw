//Bibliotecas
#Include "Protheus.ch"
 
/*---------------------------------------------------------------------*
 | P.E.:  FA090TIT                                                     |
 | Desc:  P.E. que valida dados ao confirmar baixa automática Ct.Pagar |
 | Link:  http://tdn.totvs.com/display/public/mp/F060OK                |
 *---------------------------------------------------------------------*/
 
User Function FA090TIT() 
    Local aArea := GetArea()
    Local aAreaAE := SAE->(GetArea())
    Local lRet := .T.
    Local aAux := aClone(ParamIxb) //{cBco090,cAge090,cCta090,cCheq090}
    Local aDaBco :=  {}      
    Local cBaxbco := aAux[01] +' '+ aAux[02] +' '+ aAux[03]
    Local cBorbco := ''
	if !(Empty(SE2->(E2_NUMBOR)))
		cChave := SE2->(E2_FILIAL+E2_NUMBOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
		SEA->(DbSetorder(1))
		if SEA->(Dbseek(cChave))
			aadd(aDaBco,SEA->(EA_PORTADO))
			aadd(aDaBco,SEA->(EA_AGEDEP ))
			aadd(aDaBco,SEA->(EA_NUMCON ))
            cBorbco := aDaBco[01] +' '+ aDaBco[02] +' '+ aDaBco[03]
            if !(cBaxbco == cBorbco)
                    cBco090:= aDaBco[01]
                    cAge090:= aDaBco[02]
                    cCta090:= aDaBco[03]
                    cBaxbco:= aDaBco[01] +' '+ aDaBco[02] +' '+ aDaBco[03]
            endif
            lRet:=(cBaxbco == cBorbco)
		endif
     endif   
    RestArea(aAreaAE)
    RestArea(aArea)
Return lRet
