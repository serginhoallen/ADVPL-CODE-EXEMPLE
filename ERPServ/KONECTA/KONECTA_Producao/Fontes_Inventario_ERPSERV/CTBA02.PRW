#include "Protheus.ch"       

/*/ Cria a Classe de Valor - CTBA02

Author 	Charbel
Data	22/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------  
                                                               
USER FUNCTION CTBA02(aParam)         
Private nOpAuto := aParam[3]
Private cCod	:= aParam[4]
Private cDesc	:= aParam[5]

ProcLogIni( {},"CTBA02")
ProcLogAtu("MENSAGEM",OemToAnsi("*** INICIO ***  Atualizacao das Classes de Valor") ,"","CTBA02")
ProcLogAtu("MENSAGEM",OemToAnsi("Codigo da Classe de Valor: "+cCod)				 	,"","CTBA02") 
ProcLogAtu("MENSAGEM",OemToAnsi("Descrição: "+cDesc)							 	,"","CTBA02") 

IF nOpAuto <> 9
	AtuItem()
ENDIF

ProcLogAtu("MENSAGEM",OemToAnsi("Fim do processo.")	 	,"","CTBA02") 

RETURN   

/*/ Gera a Classe de Valor do CLiente/Fornecedor atual

Author 	Charbel
Data	22/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------  

STATIC FUNCTION AtuItem
Local aAuto 	:= {}
//Local cEmp		:= ""
//Local nX		:= 0
Local nOpAuto	:= 3

PRIVATE lMsErroAuto := .F.

SM0->(DBGOTOP())
WHILE SM0->(!EOF())
	cFilAnt := SM0->M0_CODFIL
	DBSELECTAREA("CTD")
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
	
	IF nOpAuto <> 9 

		ProcLogAtu("MENSAGEM",OemToAnsi("Execauto de atualização da Classe de Valor."),"","CTBA02") 	
	
		aAuto := {{"CTD_ITEM"	, cCod		, NIL},;
				{"CTD_DESC01" 	, cDesc		, NIL},;
				{"CTD_CLASSE"	, "2"		, NIL},;
				{"CTD_BLOQ"		, "2"   	, NIL},;     
				{"CTD_NORMAL"	, "0"   	, NIL},;
				{"CTD_DTEXIS"	, CTOD("01/01/80"), NIL}}
			
		MSExecAuto({|x,y| CTBA040(x,y)},aAuto,nOpAuto)
	
		IF lMsErroAuto
		    MostraErro()
			ProcLogAtu("MENSAGEM",OemToAnsi("Falha no cadastro de Classe de Valor."),cMensagem,"CTBA02") 
		ELSE  
			ProcLogAtu("MENSAGEM",OemToAnsi("Classe de Valor incluido com sucesso."),"","CTBA02") 			
		ENDIF
	ENDIF
	SM0->(DBSKIP())
END
RETURN
