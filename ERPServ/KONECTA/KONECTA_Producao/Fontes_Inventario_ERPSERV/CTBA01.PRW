#Include "Protheus.ch"
#Include "TopConn.ch"        

/*/ Rotina para Cadastro de Classe de Valor atraves do Codigo do Cliente ou Fornecedor - CTBA01

Author 	Charbel
Data	22/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------  

USER FUNCTION CTBA01(pAlias)
Local aArea := GETAREA()
Local cCod  := SPACE(9)
Local cDesc := SPACE(40)
//Local cQ	:= ""
Local nOpAuto := 3

IF pAlias == "SA1" 
	cCod  := "C" + SA1->A1_COD + SA1->A1_LOJA
	cDesc := SA1->A1_NOME
ELSE
	cCod  := "F" + SA2->A2_COD + SA2->A2_LOJA
	cDesc := SA2->A2_NOME
ENDIF	                    

IF !EMPTY(cCod)     

	CTD->(DBSETORDER(1))        
	IF CTD->(!DBSEEK(XFILIAL("CTD")+cCod))
		nOpAuto := 3
	ELSE
		IF ALLTRIM(CTD->CTD_DESC01)<> ALLTRIM(cDesc)
			nOpAuto := 4
		ELSE
			nOpAuto := 9
		ENDIF
	ENDIF       
	
	U_CTBA02({cEmpAnt,cFilAnt,nOpAuto,cCod,cDesc})
ENDIF	

RestArea(aArea) 
RETURN

/*/ Gera as Classes de Valor a partir dos cadastros de Clientes e Fornecedores CTBX01()

Author 	Charbel
Data	22/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------  

USER FUNCTION CTBX01()
IF MsgYesno("Confirma geração das Classes de Valor a partir dos Clientes e Fornecedores ?")
	IF MsgYesNo("Esta rotina poderá demorar um pouco, confirma geração?")
		Processa({|| ITEMSA2()},"Processando Fornecedores...")
		Processa({|| ITEMSA1()},"Processando Clientes...")
	ENDIF
ENDIF
RETURN
STATIC FUNCTION ITEMSA2
ProcRegua(SA2->(RECCOUNT()))
SA2->(DBGOTOP())
WHILE SA2->(!EOF())
	IncProc("SA2: "+SA2->A2_COD)
	U_CTBA01("SA2")
	SA2->(DBSKIP())
END
RETURN	
STATIC FUNCTION ITEMSA1
ProcRegua(SA1->(RECCOUNT()))
SA1->(DBGOTOP())
WHILE SA1->(!EOF())
	IncProc("SA1: "+SA1->A1_COD)
	U_CTBA01("SA1")
	SA1->(DBSKIP())
END

RETURN
