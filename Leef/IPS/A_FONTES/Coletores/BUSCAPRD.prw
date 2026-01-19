#include 'apvt100.ch'
#INCLUDE 'TBICONN.CH'
#include "Topconn.ch"
#include 'protheus.ch'
#include 'RwMake.ch'   


//////////////////////////////////////////////////////////////////////////
//  PESQUISA DE PRODUTO ATRAVES DO COLETOR                              //
//     TELA INICIAL                                                     //
//////////////////////////////////////////////////////////////////////////
User Function BUSCAPRD()            

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer 

//SET DATE FRENCH  

VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Public cDTAlmox := space(8)  
Public cNDOC 	:= space(9)       
Public cLOCAL 	:= space(2)
Private aProd 	:= {}   
Private aLista	:= {} 
Private cQEMP 	:= "01"
Private cQFIL 	:= "01"      

conout("Primeira tela da Coleta...") 

@ 0,0 VTSAY "  CONECTANDO ..." 

VTINKEY(4)

//PREPARE ENVIRONMENT EMPRESA cQEMP FILIAL cQFIL

	DO WHILE .T.                            

			VTCLEAR()         //Limpa a tela
			VTCLEARBUFFER()   //Limpa o buffer 
			    cProd 	:= space(15)
				
			               //12345678901234567890                        	
				@ 0,0 VTSay "PESQUISA PRODUTO   "
				@ 1,0 VTSAY "-------------------"	
				@ 5,0 VTSAY "PROD :" VTGET cProd //VALID cProd PICTURE "@!"
				@ 7,0 VTSAY "(Esc) SAIR         "		
				 
				VtRead
				If alltrim(cProd) <> ""	    
			        buscaPROD( SubStr( cProd , 2 ) )	    
				    VTBEEP(4)
				EndIf    
				
				VTClearBuffer()
				VTCLEAR()
				
					
				If VTLastKey() == 27
					Exit
				Endif    
	
		
		
	EndDo	
	
Return	
	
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
    
    If dbSeek(xFilial("SB1")+PadR(pCod,15))   
        conout("Produto encontrado...")
    	VTCLEAR()    
    	VTClearBuffer()
  
	               //12345678901234567890                        	
		@ 0,0 VTSay "PESQUISA PRODUTO "
	   //	@ 1,0 VTSAY "N.Doc: "  + cNDOC
		//@ 2,0 VTSAY "DATA : "  + cDTAlmox  
		@ 3,0 VTSAY "COD  : "  + pCOD
		@ 4,0 VTSAY "PROD :" + SUBSTR(SB1->B1_DESC,1,12)	
		//@ 5,0 VTSAY "QTD:" VTGET nQTD PICTURE "@E 99,999,999.99" 
	    //@ 6,0 VTSAY "LOCAL:" VTGET cLoc //VALID cProd PICTURE "@!"						
		@ 7,0 VTSAY "(Esc) CANCELAR     "
		VTRead	   
			dbSelectArea("SB1")
		    SB1->(dbCloseArea())			
			VTClearBuffer()
		    VTCLEAR()       
        conout("Produto inserido...")     
       // aADD(aLista,{pCod,cLOCAL,cNDOC,nQtd,cDTAlmox,cLoc})
        Exit 
    Else                        
        conout("Produto nao encontrado...")
    	VTCLEAR() 
    	VTClearBuffer()
     
	               //12345678901234567890                        	
		@ 0,0 VTSay "PESQUISA PRODUTO   "
		@ 1,0 VTSAY "-------------------"	
		@ 2,0 VTSAY "                   "
		@ 3,0 VTSAY "PRODUTO " + pCod  
		@ 4,0 VTSAY "   NAO ENCONTRADO! "
		@ 5,0 VTSAY "                   "
		@ 7,0 VTSAY "(Esc) SAIR         "	        
        VTINKEY(3)
    	VTRead
    	VTCLEAR() 
			VTClearBuffer()
        Exit    
    EndIf
	If VTLastKey() == 27
		Exit
	Endif    
  EndDo
RETURN	   	
   	
//////////////////////////////////////////////////////   	
/// CORRIGE REPETIÇÃO DE TECLADO//////////////////////   	
//////////////////////////////////////////////////////   	
Static Function KeyBuff(_Tecla)
   _Tecla := substr(_Tecla,1,1)
Return(_Tecla)   	
   	
   	
   	
   	
   	
   	
   	
   	
   	
   	
   	