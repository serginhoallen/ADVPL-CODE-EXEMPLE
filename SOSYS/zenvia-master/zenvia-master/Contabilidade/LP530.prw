#include 'protheus.ch'
#include 'parmtype.ch'

user function LP530(cLp ,cSeq)

	Local cRet     := ' '
	Local cTitulo  :=' '
	Local cPrefixo :=' '
	Local cParcela :=' '
	Local cTipo    :=' '

	If cLp =='530' .and. cSeq =='019'
	
   	   cPrefixo := SE2->E2_PREFIXO
	   cTitulo  := SE2->E2_NUM
	   cParcela := SE2->E2_PARCELA
	   cTipo	:= "TX "
	   cFornece  := SE2->E2_FORNECE
			
	   dbselectarea("SE2")
	   dbsetorder(1)
	   
	   If SE2->(dbseek(xFilial("SE2") + SE2->E2_PREFIXO +SE2->E2_NUM + SE2->E2_PARCELA +'TX'))
	   
	      While SE2->(!eof())           .AND. SE2->E2_FORNECE == cFornece  .AND. ;
		        SE2->E2_TIPO == cTipo   .AND. SE2->E2_PREFIXO == cPrefixo  .AND. ;
			    SE2->E2_NUM  == ctitulo .AND. SE2->E2_PARCELA == cParcela  .AND. ;
			    SE2->E2_TIPO == cTipo
		
				If AllTrim(SE2->E2_NATUREZ) == 'IRF'
				   	If ALLTRIM(SE2->E2_CODRET) $ "1708"
				   	   cRet := "2010406"
				   	ElseIf  ALLTRIM(SE2->E2_CODRET) $ "8045"
				   	   cRet := "2010407"
				   	ElseIf  ALLTRIM(SE2->E2_CODRET) $ "3280"
				   	   cRet := "2010404"
				   	ElseIf  ALLTRIM(SE2->E2_CODRET) $ "0473"
						cRet := "2010405"  
				   	ElseIf  ALLTRIM(SE2->E2_CODRET) $ '0561'
					    cRet := "2010401"
					ElseIf  ALLTRIM(SE2->E2_CODRET) $ '3562'
					 	cRet := "2010402"
					ElseIf  ALLTRIM(SE2->E2_CODRET) $ '0588'
					 	cRet := "2010403"
					ElseIf  ALLTRIM(SE2->E2_CODRET) $ '9385'
					 	cRet := "2010422"
					ElseIf  ALLTRIM(SE2->E2_CODRET) $ '0422'
					 	cRet := "2010405"
					ElseIf  ALLTRIM(SE2->E2_CODRET) $ '0481'
					 	cRet := "2010405"
			       EndIf
			    Endif
				
				SE2->(dbskip())
		  EndDo
	
	   EndIf
			
	   SE2->( dbclosearea() )

	Endif 
	
return cRet
