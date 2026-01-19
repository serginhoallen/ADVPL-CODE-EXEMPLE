#include "rwmake.ch"     
#include "topconn.ch"

User Function fLogBlqBnf()

Local nOpca 	:= 0 
Local aRegs		:={}
Local cPerg 	:= Substr("414QYHYH"+Space(10),1,10)
Local aSays		:= {}
Local aButtons	:= {}

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("GESTAO BENEFICIOS") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par01','1 - Sim    ','','','','','2 - Nao','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("GESTAO BENEFICIOS - Log Bloqueio de Beenficios" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerY__(),"Gerando Arquivo ... "})
Endif

Return Nil

Static Function fGerY__()

Local lCnt__ 	 := mv_par01

If lCnt__ == 2
	Return
ElseIf lCnt__ == 1
	MsAguarde({|lEnd| fProcGTH(@lEnd)},"Executando !","Gerando relatorio - Log Beneficios...",.T.)
EndIf

Return


Static Function fProcGTH(lEnd)

Local cPathArq	:= ""
Local cQuery_ 	:= ""
Local oExcel 	:= FWMSEXCEL():NEW() 

	
cPathArq:= "C:\TEMP\LOG_BLOQ_BENEF.XML"

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

OEXCEL:ADDWORKSHEET	("LOG_BLOQ_BNF") 
OEXCEL:ADDTABLE 	("LOG_BLOQ_BNF", "LOG")   
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'NOME'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'QTD_FALTA'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'QTD_DC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'LOG_INCLUSAO'	 			 			,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'USER_INCLUSAO'	 			 			,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'LOG_EXCLUSAO'					 		,1 ,1) 
OEXCEL:ADDCOLUMN	("LOG_BLOQ_BNF", "LOG",'USER_EXCLUSAO'	 			 			,1 ,1) 

cQuery_ := ""
cQuery_ := "SELECT * FROM " + RETSQLNAME("SZL") + " SZL " 
cQuery_ += " WHERE 1 = 1 "
cQuery_ += " AND SZL.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY ZL_FILIAL, ZL_MAT "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTB") > 0
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTB" 
                                                                     
DBSelectArea("ARQTB") 
dbGoTop()          
While !ARQTB->(EOF()) 
	
	oExcel:ADDROW		("LOG_BLOQ_BNF", "LOG",{ARQTB->ZL_FILIAL,;
												ARQTB->ZL_MAT,;
												ARQTB->ZL_CPF,;
												ARQTB->ZL_NOME,;
												ARQTB->ZL_QTDFAL,;
												ARQTB->ZL_QTDDC,;
												ARQTB->ZL_LOGIN,; 
												 ARQTB->ZL_USERIN,;
												ARQTB->ZL_LOGEX,;
												ARQTB->ZL_USEREX })	

ARQTB->(dbSkip())
EndDo

If Select("ARQTB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTB")
    dbCloseArea()
EndIf 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )
FWAlertSuccess("Arquivo gerado no Diretorio C:\TEMP\", "Concluido")
	
Return

Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
