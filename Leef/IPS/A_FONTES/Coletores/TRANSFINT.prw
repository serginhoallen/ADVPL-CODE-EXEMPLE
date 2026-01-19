#include 'apvt100.ch'
#INCLUDE 'TBICONN.CH'
#include 'protheus.ch'


//////////////////////////////////////////////////////////////////////////
//  TRANSFINT - estoque/custos[Transferencias]                          //
//     TELA INICIAL  // MATA260                                         //
//////////////////////////////////////////////////////////////////////////
User Function TRANSFINT()            

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer 
//SET DATE FRENCH 
VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Public cDTAlmox := space(8) 
Public cCCORIG  := space(9)
Public cCCDEST  := space(9)

Public cNDOC 	:= space(9)       
Public cLOCAL 	:= space(2)
Private aProd 	:= {}   
Private aLista	:= {} 
Private cQEMP 	:= "01"
Private cQFIL 	:= "01"      
  // 	@ 0,0 VTSAY "  CONECTANDO ..." 
  // 	VTINKEY(4)
//PREPARE ENVIRONMENT EMPRESA cQEMP FILIAL cQFIL
DO WHILE .T.                            

	VTCLEAR()         //Limpa a tela
	VTCLEARBUFFER()   //Limpa o buffer 
	cOpcao1  := space(1)        
	cDTAlmox := "  /  /  "        
	
            //   12345678901234567890
	@ 0,0 VTSAY "   TRANSFERENCIAS  "   
	@ 1,0 VTSAY "-------------------"	
	@ 2,0 VTSAY "(1) INICIAR        "
	@ 5,0 VTSAY "(Esc) SAIR         "	
	@ 7,0 VTSAY "Opcao:" VTGET cOpcao1 VALID cOpcao1 $ "1"
	
	VTREAD
	
	IF VTLASTKEY() == 27
	    VTCLEAR()
	    VTCLEARBUFFER()
	    EXIT
	ENDIF
	
	VTCLEAR()
	
	IF cOpcao1=="1"
		INITRANSF()
	Else
             Vtclear()
             @ 0,0 VtSay "Opcao invalida!"
             VTInkey(1000)
	ENDIF
ENDDO
RETURN
//////////////////////////////////////////////////////////////////////////
//   INITRANSF() TELA INICIAL DE TRANSFERENCIA                            //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION INITRANSF()
	
	conout("Iniciando Coleta de dados...")
	VTCLEAR()        //Limpa a tela
	VTCLEARBUFFER()  //Limpa o buffer 
	VTSetSize(8,20)  //Define o tamanho da tela do aparelho 
	
	
 Do While .T.                 
 
	VTClear() 
	VTClearBuffer()
    cProd 	:= space(15)
	dDTtemp := ctod("")
	
               //12345678901234567890                        	
	@ 0,0 VTSAY "  TRANSFERENCIAS   "
	@ 1,0 VTSAY "-------------------"	
	//@ 2,0 VTSAY "N.Doc: " VTGET cNDOC    //Nro. do documento
	@ 3,0 VTSAY "DATA : " VTGET dDTTemp   //Data da transferencia
	@ 5,0 VTSAY "PROD :"  VTGET cProd    //codigo do produto B1_COD
	@ 7,0 VTSAY "(Esc) SAIR         "	
    //@ 6,0 VTSAY "QTD:" VTGET nQTD PICTURE "@E 99,999,999.99"		
	VTRead
	VTCLEAR()
	If VTLastKey() == 27
		Exit
	Endif              

	cDTAlmox := DtoC(dDtTEMP)
	cNDOC    := SubStr(cDTAlmox,7,2) + SubStr(cDTAlmox,4,2) + SubStr(cDTAlmox,1,2) + SubStr(time(),1,2) + SubStr(time(),5,1)   
	If alltrim(cProd) <> ""	    
        buscaPROD( SubStr( cProd , 2 ) )	    
	    VTBEEP(4)
	endif 
	VTClearBuffer()
	VTCLEAR()		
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

    nQTD  		:= 1.00
    cLoc		:= space(15)              
    cARMORIG	:= "XX" //space(2)
    cARMDEST	:= "XX"// space(2)
    
    If dbSeek(xFilial("SB1")+pCod)   
        conout("Produto encontrado...")
    	VTCLEAR()    
    	VTClearBuffer()
  		cARMORIG	:= SB1->B1_LOCPAD        
  		cLoclzOrig  := Space(12)
  		
	               //12345678901234567890                        	
		@ 0,0 VTSay "- TRANSF. ORIGEM - "
		@ 1,0 VTSAY "PROD:" + pCod 
		@ 2,0 VTSAY SUBSTR(SB1->B1_DESC,1,20)	
		@ 3,0 VTSAY "ARM.: "  VTGET cARMORIG   
		@ 4,0 VTSAY "CC..: "  VTGET cCCORIG     PICTURE "@!"

		If SB1->B1_LOCALIZ == "S"
			@ 5,0 VTSAY "LOCAL: " VTGET cLoclzOrig PICTURE "@!"
		EndIf	
		@ 7,0 VTSAY "(Esc) CANCELAR     "
		VTRead	   
		VTCLEAR()                               
		//VTClearBuffer()
			
		cLoclzOrig := U_ConvLoc( cLoclzOrig , 2)
					
	               //12345678901234567890                        	
		@ 0,0 VTSay "- TRANSF. DESTINO- "
		@ 1,0 VTSAY "PROD :"   + pCod           
		@ 2,0 VTSAY SUBSTR(SB1->B1_DESC,1,20)	
		@ 3,0 VTSAY "ARM.: " VTGET cARMDEST 
		@ 4,0 VTSAY "CC..: "  VTGET cCCDEST PICTURE "@!"
		If SB1->B1_LOCALIZ == "S"
			@ 5,0 VTSAY "LOCAL: " VTGET cLoc PICTURE "@!" 
		EndIf	
		@ 6,0 VTSAY "QTD:" VTGET nQTD PICTURE "@E 99,999,999.99" 	    
		@ 7,0 VTSAY "(Esc) CANCELAR     "		
        VTRead	   
        
        
        cLoc :=  U_ConvLoc( cLoc , 2)

        
		dbSelectArea("SB1")
	    SB1->(dbCloseArea())			
		VTClearBuffer()
	    VTCLEAR()       

        
        
        // retirada do estoque      
          
		DbSelectArea("SB9")
		DBSetorder(1)
		If DbSeek( xFilial( "SB9") + PadR(pCod,15) + cARMORIG )
           
            DBCLOSEAREA("SB9")  
        
        Else
				@ 0,0 VTSay "- TRANSFERENCIAS - "
				@ 1,0 VTSay "-------------------"        
				@ 2,0 VTSay " O PRODUTO NAO     "        
				@ 3,0 VTSay "   POSSUI SALDO    "       
				@ 4,0 VTSay "   ORIGEM          "        
				@ 5,0 VTSay "-------------------"      
				VTINKEY(3)
			    VTCLEAR() 
				VTClearBuffer()  
        Endif  
      
           
        // entrada no estoque    
		DbSelectArea("SB9")
		DBSetorder(1)
		If DbSeek( xFilial( "SB9") + PadR(pCod,15) + upper(cARMDest) )          
        	cSEQ := GetMV('MV_DOCSEQ')
        	cSEQ := SOMA1(cSEQ)  
        	  	         
			         
				CCUSMED     := "0"
				AREGSD3		:= {}     
				cCodOrig	:= pCod
            	cLocOrig	:= cARMORIG 
            	nQuant260	:= nQTD
            	cDocto		:= cNDOC
            	dEmis260	:= CtoD(cDTAlmox)
            	nQuant260D	:= nQTD
            	cNumLote	:= cSEQ
            	cLoteDigi	:= ""
            	dDtValid	:= "  /  /  "
            	cNumSerie	:= ""
            	cLoclzOrig	:= cLoclzOrig
            	cCodDest	:= pCod
            	cLocDest	:= cARMDEST
            	cLocLzDest	:= cLoc    
            	nPotencia	:= 0
            	        
            DBSELECTAREA("SD3")
            // retirada do estoque  ------------------------------------
              if  RecLock("SD3",.T.)      
              cSEQ := ProxNum() 
	        		D3_FILIAL	:= xFilial("SD3")	
          			D3_TM	    := "999"
          			D3_COD	    := pCod
		          	D3_UM	    := SB1->B1_UM
		          	D3_QUANT	:= nQTD
		          	D3_CF		:= "RE4"
		          	D3_CONTA	:= SB1->B1_CONTA
		          	D3_LOCAL	:= SB1->B1_LOCPAD
		          	D3_DOC		:= cNDOC
		          	D3_EMISSAO	:= CtoD(cDTAlmox) //cDTAlmox
		          	D3_GRUPO	:= SB1->B1_GRUPO
		          	D3_CUSTO1	:= nQTD
		           	D3_NUMSEQ	:= cSEQ
				  	D3_TIPO		:= "PA"
				  	D3_CHAVE	:= "E0"    
				  	D3_CC       := cCCORIG
        		MSUnlock()     
              endif
          		
          	// entrada no estoque  -------------------------------------
          	if	RecLock("SD3",.T.)   
          	//cSEQ := ProxNum() 
	        		D3_FILIAL	:= xFilial("SD3")	
          			D3_TM	    := "499"
          			D3_COD	    := pCod
		          	D3_UM	    := SB1->B1_UM
		          	D3_QUANT	:= nQTD
		          	D3_CF		:= "DE4"
		          	D3_CONTA	:= SB1->B1_CONTA
		          	D3_LOCAL	:= cLoc
		          	D3_DOC		:= cNDOC
		          	D3_EMISSAO	:= CtoD(cDTAlmox) //cDTAlmox
		          	D3_GRUPO	:= SB1->B1_GRUPO
		          	D3_CUSTO1	:= nQTD
		           	D3_NUMSEQ	:= cSEQ
				  	D3_TIPO		:= "PA"
				  	D3_CHAVE	:= "E9"
				  	D3_CC       := cCCDEST
        		MSUnlock()                    
        		
            	
            endif
        ELSE
				@ 0,0 VTSay "- TRANSFERENCIAS - "
				@ 1,0 VTSay "-------------------"        
				@ 2,0 VTSay " O PRODUTO NAO     "        
				@ 3,0 VTSay "   POSSUI SALDO    "       
				@ 4,0 VTSay "    DESTINO        "        
				@ 5,0 VTSay "-------------------"
				VTINKEY(3)
       			VTCLEAR() 
				VTClearBuffer()
        ENDIF

        Exit 
    Else                        
        conout("Produto nao encontrado...")
    	VTCLEAR() 
    	VTClearBuffer()
     
	               //12345678901234567890                        	
		@ 0,0 VTSay "- TRANSFERENCIAS - "
		@ 1,0 VTSAY "-------------------"	
		@ 2,0 VTSAY "                   "
		@ 3,0 VTSAY "PRODUTO " + pCod  
		@ 4,0 VTSAY "   NAO ENCONTRADO! "
		@ 5,0 VTSAY "                   "
		@ 7,0 VTSAY "(Esc) SAIR         "	        
        VTINKEY(3)
    	VTCLEAR() 
			VTClearBuffer()
        Exit    
    EndIf
	If VTLastKey() == 27
		Exit
	Endif    
  EndDo
RETURN
	