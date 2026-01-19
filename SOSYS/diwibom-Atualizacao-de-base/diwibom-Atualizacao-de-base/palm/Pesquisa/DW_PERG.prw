#include "rwmake.ch"
#include 'topconn.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH" 

//+--------------------------------------------------------------------+
//| Pesquisa Diwibom - Tela para cadastro de pergutas | Data | 04.09.2014 |
//+--------------------------------------------------------------------+
USER FUNCTION DW_PERG()
Local cCadastro  := "Cadastro de Perguntas"
Local aRotina     := {} 
Local VldExc := "U_VldPergExc(ZZF->ZZF_COD)"   
AxCadastro("ZZF",cCadastro,".T.",VldExc)  
Return Nil  

// Validação Exclusão -  Cadastro de Perguntas
User Function VldPergExc (_cCodPerg)
Local := _cQuery := ""
Local := _lRet := .T. 
Local := _cMen := ""              
Local cCadastro  := "Cadastro de Perguntas"
_cQuery := " SELECT * FROM "+RetSQLName("ZZG")+" ZZG WHERE D_E_L_E_T_= '' AND ZZG_FILIAL = '"+xFilial("ZZG")+"'"
_cQuery += " AND ZZG_CODPER = '"+_cCodPerg+"' "   
_cQuery += " ORDER BY ZZG_CODPES "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"TRA",.F.,.F.)
TRA->(DbGoTop())    
While ! EOF()    
	_cMen += TRA->ZZG_CODPES+", "
	_lRet :=  .F.
	TRA->(DbSkip())	
EndDo
TRA->(DbCloseArea())
If ! _lRet
	MsgALert("Não é possível excluir esta pergunta pois ela já está associada a uma ou mais pesquisas: "+Substr(_cMen,1,Len(_cMen)-1),cCadastro)
EndIf
Return _lRet
  


//+-------------------------------------------------------------------------+
//| Pesquisa Diwibom - Tela para cadastro de Respostas" | Data | 04.09.2014 |
//+-------------------------------------------------------------------------+
USER FUNCTION DW_RESP() 
Local cCadastro  := "Cadastro de Respostas"
Local aRotina     := {} 
Local VldExc := "U_VldRespExc()"  
AxCadastro("ZZH",cCadastro, VldExc, ".T." )        

Return Nil 

// Validação Exclusão -  Cadastro de Resposta
User Function VldRespExc ()
Local := _cQuery := ""
Local := _lRet := .T.
Local := _cMen := ""              
Local cCadastro  := "Cadastro de Respostas"
_cQuery := " SELECT * FROM "+RetSQLName("ZZI")+" ZZI WHERE D_E_L_E_T_= '' AND ZZI_FILIAL = '"+xFilial("ZZI")+"'"
_cQuery += " AND ZZI_CDRESP = '"+ZZH->ZZH_COD+"' "
_cQuery += " ORDER BY ZZI_CDRESP "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"TRA",.F.,.F.)
TRA->(dbGoTop())      
While ! EOF()    
	_cMen += TRA->ZZI_CDPERG+", "
	_lRet :=  .F.
	TRA->(dbSkip())		
EndDo
TRA->(DbCloseArea())	
If ! _lRet
	MsgALert("Não é possível excluir esta resposta pois ela já está associada a uma ou mais perguntas: "+Substr(_cMen,1,Len(_cMen)-2)+".",cCadastro)
EndIf
Return _lRet
       
   







//+--------------------------------------------------------------------+
//| Pesquisa Diwibom - Tela Pesquisa x Cliente | Data | 04.09.2014 |
//+--------------------------------------------------------------------+
USER FUNCTION DW_PESQCLI() 

Private cCadastro:= OemToAnsi("Pesquisa x Cliente")
Private cZIPOT	:= "" //20181018

//Monta o aRotina
Private aRotina := { {"Pesquisar"  , "AxPesqui", 0, 1},;
             			{"Visualizar" , "AxVisual", 0, 2},;
		             	{"Incluir"    , "AxInclui", 0, 3},;
		             	{"Alterar"    , "AxAltera", 0, 4},;
		             	{"Excluir"    , "AxDeleta", 0, 5}  }

Private cDelFunc := ".T."

Private cString := "ZZE"

dbSelectArea("ZZE")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse(6,1,22,75,cString)


Return(.T.)

















Return Nil   




/*
//+--------------------------------------------------------------------+
//| Pesquisa Diwibom - Tela Pesquisa x Cliente | Data | 16.10.2014     |
//| MODELO 2														   |
//+--------------------------------------------------------------------+
User Function DW_CLXPQM2()
Local _cQuery := "" 
Static oDlg
cPerg   := "DW_CLXPQM2"
_ValidPerg()
If ! Pergunte(cPerg,.T.)
	Return
EndIf

_cQuery := " SELECT * FROM "+RetSQLName("SA1")+" SA1 "
_cQuery += " WHERE SA1.D_E_L_E_T_ = '' "
_cQuery += " AND A1_KPOTEN1 LIKE '%VIP%' "
_cQuery += " ORDER BY A1_COD "

//DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"CLI",.F.,.F.) 
//dbSelectArea("CLI") 
//dbGoTop()     

cIndexName := Criatrab(Nil,.F.)
	cIndexKey  := "A1_COD"
	cFilter    := "A1_COD >= '"+MV_PAR03+"' .AND. A1_COD <= '"+MV_PAR04+"' .AND. A1_KPOTEN1 $ 'A'"
	
	IndRegua("SA1", cIndexName, cIndexKey,, cFilter, "Aguarde, selecionando registros....")
	DbSelectArea("SA1")
	#IFNDEF TOP
		DbSetIndex(cIndexName + OrdBagExt())
	#ENDIF
	dbGoTop()   

@ 001,001 TO 400,700 DIALOG oDlg TITLE "Selecao de Clientes"
@ 001,001 TO 170,350 BROWSE "SA1" MARK "E1_OK"
@ 180,310 BMPBUTTON TYPE 01 ACTION (Exec := .T.,oDlg:End())
@ 180,280 BMPBUTTON TYPE 02 ACTION (Exec := .F.,oDlg:End())
ACTIVATE DIALOG oDlg CENTERED   

If Exec

	// SELECT DAS PESQUISAS
	_cQuery := " SELECT ZZD_COD FROM "+RetSQLName("ZZD")+" ZZD "
	_cQuery += " WHERE ZZD.D_E_L_E_T_ = '' "
	_cQuery += " AND ZZD_COD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
	_cQuery += " ORDER BY ZZD_COD " 
	aPesq := U_Qry2Array(_cQuery) 
	If Len(aPesq) > 0
		For _nI := 1 to Len(aPesq)
	  		dbSelectArea("SA1") 
			Do While !Eof()
				If Marked("E1_OK")
					ALert(SA1->A1_COD + "Vai")
					
					Reclock("ZZE",.F.)   
					ZZG->ZZG_CODPES :=
   				  	ZZG->ZZG_CODPER :=
				 	ZZG->ZZG_DSCPER :=
				 	ZZG->ZZG_ORDEM  :=
				
					MsUnlock()
										
					//AADD(aMarked,.T.)
				Else
					ALert(SA1->A1_COD + "Nao Vai")
					//AADD(aMarked,.F.)
				EndIf   
				dbSelectArea("SA1") 
				dbSkip()
			EndDo 	
			
		Next
	EndIf
	
EndIf	

Return
*/

//---------------------- PERGUNTAS
Static Function _ValidPerg ()
local _aRegsPerg := {}
//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help  

AADD(_aRegsPerg,{01,"Pesquisa de ?           ",	"S", 3, 0, "",    	"ZZD", {},                           ""})
AADD(_aRegsPerg,{02,"Pesquisa ate ?          ",	"S", 3, 0, "",    	"ZZD", {},                           ""})

AADD(_aRegsPerg,{03,"Cliente de ?      	 ",	"C", 06, 0, "",   	"SA1", {},                           ""})
AADD(_aRegsPerg,{04,"Cliente ate ?       ",	"C", 06, 0, "",   	"SA1", {},                           ""})

AADD(_aRegsPerg,{05,"Potencial ?          ",	"S", 30, 0, "",    	"   " , {},                           "Inclua os tipos separados por vírgula."})
//AADD(_aRegsPerg,{06,"Potencial ate?         ",	"S", 1, 0, "",    	"ZZF" , {},                           ""})

U_ValPerg (cPerg, _aRegsPerg)                                
Return
//----------------------------------------------------------------------------------
