#Include "Protheus.Ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} MT103DRF

Ponto de Entrada utilizado para popular campos E2_DIRF e E2_CODRET dos Títulos a Pagar

@author	Waldir Esmerio S. Junior - TOTVS IP Campinas
@since	08.08.2014
@version P11.8 

/*/
//-------------------------------------------------------------------

user function MT103DRF()

	Local aRet 		:= {}
	Local aArea		:= GetArea()
	  
	// inserido para chamado 20180604263968  
	Local aAreaSED 	:= SED->(GetArea())
	Local aAreaSA2	:=	SA2->(GetArea())
	Local cCodIr	:= "1708"
	//Local cNat		:= ""
	
	
	/*if AllTrim(FunName()) != 'MATA103X' // if inserido para correção do erro "variable is not array - Type [U] on MAFISRET(MATXFIS.PRX)" 
		cNat := MaFisRet(,"NF_NATUREZA")
	 	SED->(DbSetOrder(1))
	 	if SED->(dbSeek(xFilial('SED') + cNat))
	 		if AllTrim(SED->ED_CODRET) != ""
	 			cCodIr := AllTrim(SED->ED_CODRET)
	 		endif
	 	endif
	 endif*/
 	//******************************************
 	
 	
 	//Chamado 20190610368215
 	If Type('cA100For') == 'C' .And. Type('cLoja') == 'C'
 	   SA2->(dbSetOrder(1))
 	   if SA2->(dbSeek(xFilial('SA2')+cA100For+cLoja))
		 	SED->(DbSetOrder(1))
		 	if SED->(dbSeek(xFilial('SED') + SA2->A2_NATUREZ))
		 		if AllTrim(SED->ED_CODRET) != ""
		 			cCodIr := AllTrim(SED->ED_CODRET)
		 		endif
		 	endif
 	   endif
 	endif
 	//******************************************
 	
	aAdd(aRet,{"INS", 1, "2631"})
	aAdd(aRet,{"IRR", 1, cCodIr}) // alterado para chamado 20190610368215
	aAdd(aRet,{"PIS", 1, "5952"})
	aAdd(aRet,{"COF", 1, "5952"})
	aAdd(aRet,{"CSL", 1, "5952"})

	RestArea(aAreaSED)  // alterado para chamado 20190610368215
	RestArea(aAreaSA2)  // alterado para chamado 20190610368215
	RestArea(aArea)

return aRet
