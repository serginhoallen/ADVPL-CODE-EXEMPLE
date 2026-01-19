#include 'apvt100.ch'
#INCLUDE 'TBICONN.CH'
//#include "Topconn.ch"
#include 'protheus.ch'
//#include 'RwMake.ch'   


//////////////////////////////////////////////////////////////////////////
//  CTRLINV - CONTROLE DE INVENTARIO                                    //
//     TELA INICIAL                                                     //
//////////////////////////////////////////////////////////////////////////
User Function CTRLINV()            
VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer 

//SET DATE FRENCH 

VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Public cDTAlmox:= space(8)  
Public cNDOC 	:= space(9)       
Public cLOCAL 	:= space(2)
Private aProd 	:= {}   
Private aLista	:= {} 
Private cQEMP 	:= "01"
Private cQFIL 	:= "01"      

conout("Primeira tela da Coleta...") 

DO WHILE .T.                            

  VTCLEAR()         //Limpa a tela 
  VTCLEARBUFFER()   //Limpa o buffer 
  cOpcao1  := space(1)        
  cDTAlmox := "  /  /  "        
	
            //   12345678901234567890
	@ 0,0 VTSAY "CTRL DE INVENTARIO "   
	@ 1,0 VTSAY "-------------------"	
	@ 2,0 VTSAY "(1) INICIAR COLETA "
	@ 5,0 VTSAY "(Esc) SAIR  		"	
	@ 7,0 VTSAY "Opcao:" VTGET cOpcao1 VALID cOpcao1 $ "1"
	
	VTREAD
	
	IF VTLASTKEY() == 27
	    VTCLEAR()
	    VTCLEARBUFFER()
	    EXIT
	ENDIF
	
	VTCLEAR()
	
	IF cOpcao1=="1"
		COLINV()
	Else
        Vtclear()
        @ 0,0 VtSay "Opcao invalida!"
        VTInkey(1000)
	ENDIF
ENDDO

RETURN
//////////////////////////////////////////////////////////////////////////
//   COLINV - TELA CONFIGURACAO DA COLETA                               //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION COLINV()     

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer 
VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Do While .T.	
  
  cOpcao1 := space(1)
  dDTEMP  := CtoD("")
  cGetLocal := Space(2) 
  cGetLocal := "XX"
  VTClearBuffer()
  VTClear()	
 
  If cDTAlmox <> "  /  /  "	
            //   12345678901234567890   
    conout("Menu principal do Coletor...")        
	@ 0,0 VTSay "-------------------"
	@ 1,0 VTSay "CTRL DE INVENTARIO "
	@ 2,0 VTSAY "-------------------"
	@ 3,0 VTSAY "(1)COLETAR DADOS   "
	@ 4,0 VTSAY "(2)INFO. COLETA    "
	@ 5,0 VTSAY "(3)FINALIZAR COLETA"
	@ 6,0 VTSAY "(Esc) SAIR         "	
	@ 7,0 VTSAY "Opcao:" VTGET cOpcao1 VALID cOpcao1 $ "123" 
  Else	                          
    	conout("Coletando dados iniciais...")
	@ 0,0 VTSay "-------------------"
	@ 1,0 VTSay "CTRL DE INVENTARIO "
	@ 2,0 VTSAY "DADOS INICIAIS     "
	@ 3,0 VTSAY "-------------------"
	@ 4,0 VTSAY "DATA:"
	@ 4,7 VTGET dDTEMP  	Pict "99/99/99" Valid ValidData(dDTEMP)  
	//@ 5,0 VTSAY "" 
	@ 5,0 VTSAY "ALMOX:" VTGET cGetLocal Picture "@!"
	@ 7,0 VTSAY "(Esc) SAIR         "
	
  EndIf	
  		
	VTRead
	VTCLEAR()		
	If VTLastKey() == 27
		Exit
	Endif   
        IF DtoC(dDTEMP) <> "  /  /  "
        	cDTAlmox := DtoC(dDTEMP)
        	cNDOC    := SubStr(cDTAlmox,7,2) + SubStr(cDTAlmox,4,2) + SubStr(cDTAlmox,1,2) + SubStr(time(),1,2) + SubStr(time(),5,1)
        	cLOCAL   := cGetLocal  
        EndIf

		IF     cOpcao1=="1"
		    iniCOLETA()
		ELSEIF cOpcao1=="2"
			lstCOLETA()
		ELSEIF cOpcao1=="3"
			finCOLINV()
		ENDIF	
 EndDo	
RETURN    
//////////////////////////////////////////////////////////////////////////
//   finCOLETA  - Grava lISTA DADOS JÁ COLETADOS                                                        //
//          Grava LISTA DE DADOS DO ARRAY ALISTA no banco                                                            //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION finCOLINV()
	conout("Iniciando a gravacao da Coleta...")
	VTCLEAR()         //Limpa a tela
	VTCLEARBUFFER()   //Limpa o buffer 
	VTSetSize(8,20)   //Define o tamanho da tela do aparelho 
	
 Do While .T.
	VTClearBuffer()
	VTClear()  
	@ 0,0 VTSay "-------------------"
	@ 1,0 VTSay "CTRL DE INVENTARIO "
	@ 2,0 VTSAY "-------------------" 
	@ 4,0 VTSAY "SALVANDO DADOS...  "	
	@ 7,0 VTSAY "(Esc) SAIR         "	
    VTINKEY(2)		
	VTRead
	//VTCLEAR() 
	If VTLastKey() == 27
		Exit
	Endif    
    For nI:=1 To Len(aLista)    
        addPRD(aLista[nI,1],aLista[nI,2],aLista[nI,3],aLista[nI,4],aLista[nI,5],aLista[nI,6])  
        	@ 4,0 VTSAY "SALVANDO..." + aLista[nI,1]
    Next	
	VTClearBuffer()
	VTClear()  
	@ 0,0 VTSay "-------------------"
	@ 1,0 VTSay "CTRL DE INVENTARIO "
	@ 2,0 VTSAY "-------------------" 
	@ 4,0 VTSAY "DADOS GRAVADOS...  "	
	@ 7,0 VTSAY "(Esc) VOLTAR       "	
    VTINKEY(0)            	
	VTRead
	VTCLEAR()
	aLista:= {} 
	Exit
	If VTLastKey() == 27
		Exit
	Endif   
 EndDo

RETURN    
//////////////////////////////////////////////////////////////////////////
//   lstCOLETA  - lISTA DADOS JÁ COLETADOS                              //
//          LISTA DE DADOS DO ARRAY ALISTA                              //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION lstCOLETA()                                        
	conout("Situacao da Coleta...")
	VTCLEAR()         //Limpa a tela
	VTCLEARBUFFER()   //Limpa o buffer 
	VTSetSize(8,20)   //Define o tamanho da tela do aparelho 
	TDAD:=SPACE(3) 
	
 Do While .T.
	VTClearBuffer()
	VTClear()   
	TDAD:=	Transform( LEN(ALISTA), '99999' )

	@ 0,0 VTSay "CTRL DE INVENTARIO "
	@ 1,0 VTSAY "-------------------" 
    @ 2,0 VTSay "DADOS COLETADOS"
    @ 3,0 VTSay "DOC. : " + cNDOC
	@ 4,0 VTSay "DATA : " + cDTAlmox
	@ 5,0 VTSAY "LOCAL: " + cLOCAL
	@ 6,0 VTSAY "DADOS: " + TDAD
	@ 7,0 VTSAY "(Esc) VOLTAR     "	
    
    VTINKEY(0)
	VTRead
	VTCLEAR() 
	If VTLastKey() == 27     
		Exit
	Endif    
 EndDo

RETURN    
//////////////////////////////////////////////////////////////////////////
//   iniCOLETA                                                          //
//        inicia coleta de dados                                        //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION iniCOLETA()
	conout("Iniciando Coleta de dados...")
	VTCLEAR()         //Limpa a tela
	VTCLEARBUFFER()   //Limpa o buffer 
	VTSetSize(8,20)  //Define o tamanho da tela do aparelho 
	
	
 Do While .T.
	
	VTClear() 
	VTClearBuffer()              
	
    cProd 	:= space(15)
	
               //12345678901234567890                        	
	@ 0,0 VTSay "CTRL DE INVENTARIO"
	@ 1,0 VTSAY "-------------------"	
	@ 2,0 VTSAY "PROD :" VTGET cProd //VALID cProd PICTURE "@!"
	@ 7,0 VTSAY "(Esc) SAIR         "	

	VTRead
	VTCLEAR()

	If VTLastKey() == 27
		Exit
	Endif                       

	If alltrim(cProd) <> ""	    
        buscaPROD( SubStr( cProd , 2 ) )	    
	    VTBEEP(4)
	endif 
	VTClearBuffer()
	VTCLEAR()		
 EndDo
 
RETURN    
//////////////////////////////////////////////////////////////////////////
//   buscaPROD(cCod)                              						//
//          funcao para buscar e apontar o produto no inventário        //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION buscaPROD(pCod)

  conout(xFilial("SB1")+pCod+"Procurando produto...")
  dbSelectArea("SB1")
  dbSetOrder(1)
  dbGoTop()    
  //conout(SB1->B1_COD)
  Do While .T.   
    nQTD  	:= 1.00
    cLoc	:= space(15)
    
    If dbSeek(xFilial("SB1")+pCod)   
        conout("Produto encontrado...")
    	VTCLEAR()    
    	VTClearBuffer()
  
	               //12345678901234567890                        	
		@ 0,0 VTSay "CTRL DE INVENTARIO "
		@ 1,0 VTSAY "-------------------"	
		@ 2,0 VTSAY "COD  : "  + pCOD
		@ 3,0 VTSAY SUBSTR(SB1->B1_DESC,1,20)	
		@ 4,0 VTSAY "QTD:" VTGET nQTD PICTURE "@E 999,999.99" 
		If SB1->B1_LOCALIZ == "S"
		    @ 5,0 VTSAY "LOCAL:" VTGET cLoc //VALID cProd PICTURE "@!"						
		EndIf    
		@ 7,0 VTSAY "(Esc) CANCELAR     "
		
		VTRead	   
		dbSelectArea("SB1")
		SB1->(dbCloseArea())			
		VTClearBuffer()
		VTCLEAR()       
        conout("Produto inserido...")             
        
  		cLoc := U_ConvLoc( cLoc , 2 )
        
        aADD(aLista,{pCod,cLOCAL,cNDOC,nQtd,cDTAlmox,cLoc})
        
        
        Exit 
    Else                        
        conout("Produto nao encontrado...")
    	VTCLEAR() 
    	VTClearBuffer()
     
	               //12345678901234567890                        	
		@ 0,0 VTSay "CTRL DE INVENTARIO "
		@ 1,0 VTSAY "-------------------"	
		@ 2,0 VTSAY "                   "
		@ 3,0 VTSAY "PRODUTO " + pCod  
		@ 4,0 VTSAY "   NAO ENCONTRADO! "
		@ 5,0 VTSAY "                   "
		@ 7,0 VTSAY "(Esc) SAIR         "	        
        VTINKEY(2)
    	VTCLEAR() 
			VTClearBuffer()
        Exit    
    EndIf
	If VTLastKey() == 27
		Exit
	Endif    
  EndDo
RETURN
//////////////////////////////////////////////////////////////////////////
//   addPRD(cCod,cLocal,cDoc,nQuant,cData)                              //
//          funcao para inserir os dados na base via execauto           //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION addPRD(cCod,cLocal,cDoc,nQuant,cData,cLocaliz)
     aProd := {;
	    	{"B7_FILIAL"	,xFilial("SB7")	,NIL},;
	    	{"B7_COD"		,cCod			,NIL},;
	    	{"B7_LOCAL"		,cLocal			,NIL},;
	    	{"B7_TIPO"		,Posicione("SB1",1,xFilial("SB1")+cCod,"B1_TIPO"),NIL},;
	    	{"B7_DOC"		,cDoc			,NIL},;
	    	{"B7_QUANT"		,nQuant			,NIL},;
	    	{"B7_QTSEGUM"	,0				,NIL},;
	    	{"B7_DATA"		,CtoD(cData)	,NIL},;
	    	{"B7_DESC"		,""				,NIL},;
	    	{"B7_LOTECL"	,""				,NIL},;
	    	{"B7_NUMLOTE"	,""				,NIL},;
	    	{"B7_DTVALID"	,CtoD(cData)	,NIL},;
	    	{"B7_LOCALIZ"	,cLocaliz		,NIL},;
	    	{"B7_NUMSERI"	,""				,NIL},;
	    	{"B7_CODGRP"	,""				,NIL},;
	    	{"B7_CODITE"	,""				,NIL},;
	    	{"B7_TPESTR"	,""				,NIL},;
	    	{"B7_OK"		,""				,NIL},;
	    	{"B7_ESCOLHA"	,""				,NIL},;
	    	{"B7_CONTAGE"	,""				,NIL},;
	    	{"B7_NUMDOC"	,""				,NIL},;
	    	{"B7_SERIE"		,""				,NIL},;
	    	{"B7_FORNECE"	,""				,NIL},;
	    	{"B7_LOJA"		,""				,NIL}}
	    //MSExecAuto( { |x,y| MatA270( x, y )}, aProd, 3 ) 	// Inventário   
	    conout("Executando MATA270...")
	    MatA270( aProd, 3 )	    	
RETURN 
	                
	
	
	
Static Function ValidData(dData)
Local lRet := .T.
     If Empty(dData) 
        lRet     := .F.
        VTAlert("Data Invalida", "Atencao",.T.,2000)
     EndIf
Return lRet
	