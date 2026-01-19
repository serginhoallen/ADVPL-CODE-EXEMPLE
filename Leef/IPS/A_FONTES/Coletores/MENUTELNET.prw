#include 'apvt100.ch'
#INCLUDE 'TBICONN.CH'
#include "Topconn.ch"
#include 'protheus.ch'


//////////////////////////////////////////////////////////////////////////
//  CTRLINV - MENU PRINCIPAL DO TELNET PARA USO DO COLETOR              //
//     TELA INICIAL                                                     //
//////////////////////////////////////////////////////////////////////////
User Function MenuTelnet() 
 
  VTCLEAR()         //Limpa a tela
  VTCLEARBUFFER()   //Limpa o buffer 
  
  //SET DATE FRENCH 
  
  VTSetSize(8,20)   //Define o tamanho da tela do aparelho
  
  Private cQEMP 	:= "01"
  Private cQFIL 	:= "01"
  
  cOpcao1 := space(1)        
 	    
   	conout("Conectando/Preparando Ambiente...") 
   	//@ 0,0 VTSAY "  CONECTANDO ..." 
   	//VTINKEY(4)
    PREPARE ENVIRONMENT EMPRESA cQEMP FILIAL cQFIL 
    //conout("MENU PRINCIPAL tela de Coleta...")
    
  WHILE .T.
	
	VTCLEAR()         //Limpa a tela
	VTCLEARBUFFER()   //Limpa o buffer 
	@ 0,0 VTSAY "MICROSIGA PROTHEUS "   
	@ 1,0 VTSAY "-------------------"	
	@ 2,0 VTSAY "(1)CTRL. INVENTARIO"
	@ 3,0 VTSAY "(2)MOVIM. ESTOQUE  "
	@ 4,0 VTSAY "(3)TRANSFERENCIAS  "    
	//@ 5,0 VTSAY "(4)VALIDA PRODUTO  "    
	@ 6,0 VTSAY "(Esc) SAIR         "	
	@ 7,0 VTSAY "Opcao:" VTGET cOpcao1 VALID cOpcao1 $ "1234"
	
	VTREAD
	 
	If VTLASTKEY() == 27
	    VTCLEAR()
	    VTCLEARBUFFER()
	    EXIT
	EndIf
	
	VTCLEAR()
	
	If cOpcao1=="1"
		U_CTRLINV()
	ElseIf cOpcao1=="2"
	    U_CTRLMINT()
	ElseIf cOpcao1=="3"
	    U_TRANSFINT()		
	ElseIf cOpcao1=="4"
	    U_BUSCAPRD()		
	Else
        Vtclear()
        @ 0,0 VtSay "Opcao invalida!"
        VTInkey(1000)
	EndIf		 
  ENDDO
Return