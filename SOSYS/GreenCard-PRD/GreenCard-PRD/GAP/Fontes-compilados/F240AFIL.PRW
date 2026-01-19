#Include "Totvs.ch"


User Function F240AFIL()
	Local aAreaAtu  := GetArea()
    Local cFiltro   := ParamIxb[1]
	Local aMV       :={mv_par01, mv_par02}
    Local cPrefixo  := Space( AvSx3("E2_PREFIXO",3) )
	Local aParamBox := {}
    Local aRet

    If !Empty(cPort240)
        cFiltro+=" And E2_PORTADO='"+cPort240+"'"
    EndIf

	aAdd(aParamBox,{1,"Prefixo De" ,cPrefixo ,"","","","",0,.F.}) 	  
	aAdd(aParamBox,{1,"Prefixo Ate",cPrefixo ,"","","","",0,.T.}) 	  
	If ParamBox(aParamBox,"Prefixo",@aRet,,,,,,,,.F.)
        cFiltro+=" And E2_PREFIXO Between '"+aRet[1]+"' And '"+aRet[2]+"'"		
	EndIf

	mv_par01:=aMV[1]
	mv_par02:=aMV[2]
	RestArea(aAreaAtu)

Return cFiltro
