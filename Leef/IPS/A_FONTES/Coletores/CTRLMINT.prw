#INCLUDE 'apvt100.ch'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'Topconn.ch'
#INCLUDE 'protheus.ch'
#INCLUDE 'RwMake.ch'


//////////////////////////////////////////////////////////////////////////
//  CTRLMINT - CONTROLE DO MOVIMENTO INTERNO                            //
//  TELA PRINCIPAL                                                      //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
User Function CTRLMINT()
SET DATE FRENCH

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer
VTSetSize(8,20)   //Define o tamanho da tela do aparelho

VTCLEAR()

//====< VARIAVEIS >=======================================================
Public cDTAlmox     := space(08)
Public cCC          := space(09)
Public cNDOC        := space(15)
Public cLOCAL       := space(2)
Public cLocaLiz 		:= space(12)
Private aProd       := {}
Private aLista      := {}
Private cTpMovCd    := space(1)
PRIVATE lMsErroAuto := .F.
private lMsHelpAuto := .T. // Verificar

Private _Area   := GETAREA()
Private cQEMP 	:= "01"
Private cQFIL 	:= "01"
conout("Primeira tela da Coleta...")
@ 1,0 VTSAY " CONECTANDO ..."

///MONTA AMBIENTE, QUE HE ENVIRONMENT, EMPRESA E FILIAL
PREPARE ENVIRONMENT EMPRESA cQEMP FILIAL cQFIL


//========================================================================

DO WHILE .T.
	cOpcao1  := space(1)
	cDTAlmox := "  /  /  "
	VTCLEAR()
	VTCLEARBUFFER()
	
	           //12345678901234567890
	@ 0,0 VTSAY "** MOVTO INTERNOS **"
	@ 3,0 VTSAY "Iniciar Coleta ..[1]"
	@ 4,0 VTSAY "Sair ..........[ESC]"
	@ 7,0 VTSAY "Opcao:" VTGET cOpcao1 //VALID cOpcao1 $ "1"
	VTREAD
	
	IF VTLASTKEY() == 27
		VTCLEAR()
		VTCLEARBUFFER()
		Exit
	ENDIF
	
	IF cOpcao1=="1"
		COLMINT_1()
	Else
		cOpcao1 := space(1)
		VTCLEARBUFFER()
		Vtclear()
		@ 6,0 VtSay "Opcao Invalida!"
		//		@ 7,0 VtSay "<ESC> Volta Menu"
		VTInkey(5)
	ENDIF
ENDDO
RETURN


//////////////////////////////////////////////////////////////////////////
//  CTRLMINT_1 - CONTROLE DO MOVIMENTO INTERNO                          //
//  COLETA DE DADOS                                                     //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION COLMINT_1()

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer
VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Do While .T.
	cOpcao1   := space(1)
	dDTEMP    := CtoD("")
	cGetArmaz := Space(2)                                
	cGetArmaz := "XX"
	VTClearBuffer()
	VTClear()
	
	If cDTAlmox <> "  /  /  "
		//           01234567890123456789
		conout("Menu principal do Coletor...")
		@ 0,0 VTSay "** MOVTO INTERNOS **"
		@ 2,0 VTSAY "Coletar Dados ...[1]"
		@ 3,0 VTSAY "Info. Coleta ....[2]"
		@ 4,0 VTSAY "Finalizar Coleta [3]"
		@ 5,0 VTSAY "Sair ..........[ESC]"
		@ 7,0 VTSAY "Opcao: " VTGET cOpcao1 VALID cOpcao1 $ "123"
	Else
		conout("Coletando dados iniciais...")
		@ 0,0 VTSay "** MOVTO INTERNOS **"
		@ 1,0 VTSAY "___DADOS INICIAIS___"
		@ 3,0 VTSAY ""
		@ 4,0 VTSAY "Data:" VTGET dDTEMP Picture "99/99/99"		
		@ 5,0 VTSAY "Armazem:" VTGET cGetArmaz Picture "@!"		
		@ 7,0 VTSAY "(Esc) Sair          "
	EndIf
	VTRead
	VTCLEAR()
	If VTLastKey() == 27
		Exit
	Endif
	
	IF DtoC(dDTEMP) <> "  /  /  "
		cDTAlmox := DtoC(dDTEMP)
		cNDOC    := SubStr(cDTAlmox,7,2) +;
		SubStr(cDTAlmox,4,2) +;
		SubStr(cDTAlmox,1,2) +;
		SubStr(time(),1,2) +;
		SubStr(time(),4,2) +;
		SubStr(time(),7,2)
		cLOCAL   := cGetArmaz
	EndIf
	
	IF 		cOpcao1=="1"
		iniCOLETA_1()
	ELSEIF  cOpcao1=="2"
		lstCOLETA_1()
	ELSEIF  cOpcao1=="3"
		finCOLINV_1()
	ENDIF
EndDo
RETURN


//////////////////////////////////////////////////////////////////////////
//   finCOLETA  - Grava lISTA DADOS JÁ COLETADOS                        //
//          Grava LISTA DE DADOS DO ARRAY ALISTA no banco               //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION finCOLINV_1()
conout("Iniciando a gravacao da Coleta...")
VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer
VTSetSize(8,20)   //Define o tamanho da tela do aparelho

Do While .T.
	VTClearBuffer()
	VTClear()
	@ 0,0 VTSay "** MOVTO INTERNOS **"
	@ 4,0 VTSAY "___SALVANDO DADOS___"
	VTINKEY(1)
	VTCLEAR()
	For nI:=1 To Len(aLista)
		addPRD(aLista[nI,1],;
		       aLista[nI,2],;
		       aLista[nI,3],;
		       aLista[nI,4],;
		       aLista[nI,5],;
		       aLista[nI,6],;
		       aLista[nI,7],;
		       aLista[nI,8])
	Next
	VTClearBuffer()
	VTClear()
	@ 0,0 VTSay "** MOVTO INTERNOS **"
	@ 4,0 VTSAY "____DADOS SALVOS____"
	@ 7,0 VTSAY "(Esc) VOLTAR"
	VTINKEY(1)
	VTCLEAR()
	Exit
EndDo
RETURN



//////////////////////////////////////////////////////////////////////////
//   lstCOLETA  - lISTA DADOS JÁ COLETADOS                              //
//          LISTA DE DADOS DO ARRAY ALISTA                              //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION lstCOLETA_1()
conout("Situacao da Coleta...")

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer
VTSetSize(8,20)   //Define o tamanho da tela do aparelho
TDAD:=SPACE(3)

Do While .T.
	VTClearBuffer()
	VTClear()
	TDAD:=	Transform( LEN(aLista), '99999' )
	
	@ 0,0 VTSay "** MOVTO INTERNOS **"
	//	@ 1,0 VTSay "..........0........9"
	@ 2,0 VTSay "Dados coletados"
	@ 3,0 VTSay "Doc: "     + cNDOC
	@ 4,0 VTSay "Data: "    + cDTAlmox
	@ 5,0 VTSAY "Armazem: " + cLOCAL
	@ 6,0 VTSAY "Dados: "   + TDAD
	@ 7,0 VTSAY "(Esc) Voltar"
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
//                                                                      //
//                                                                      //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION iniCOLETA_1()
conout("Iniciando Coleta de dados...")

VTCLEAR()         //Limpa a tela
VTCLEARBUFFER()   //Limpa o buffer
VTSetSize(8,20)  //Define o tamanho da tela do aparelho
cProd   := space(15)
nQTD    := 1.00
cTpMov  := space(1)

Do While .T.
	VTClearBuffer()
	VTClear()
	
	           //12345678901234567890
	@ 0,0 VTSay "** MOVTO INTERNOS **"
	@ 2,0 VTSAY "N.Doc: " + cNDOC
	@ 3,0 VTSAY "Tipo(1-Ent/2-Sai):" VTGET cTpMov PICTURE "@9" VALID cTpMov $ "12"
	@ 4,0 VTSAY "Prd:"          	 VTGET cProd //VALID cProd PICTURE "@!"
	//@ 5,0 VTSAY "Qtd:"          VTGET nQTD PICTURE "99,999,999.99"
	@ 7,0 VTSAY "(ESC) Sair"
	VTRead
	VTCLEAR()
	If VTLastKey() == 27
		Exit
	Endif                             

	If cTpMov == "1" //Tp.Movto->ENTRADA
		cTpMovCd := "006"  // Provavelmente será trocado por parametros depois ...
	Else
		cTpMovCd := "505"  // Provavelmente será trocado por parametros depois ...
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
//   addPRD(cCod,cLocal,cDoc,nQuant,cData,cLocaLiz,cCC)                 //
//   funcao para inserir os dados na base via execauto                  //
//                                                                      //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION addPRD(cCod, cLocal, cDoc, nQuant, cData, cCdMovto,cLocaLiz, cCC)

aProd := {{"D3_FILIAL"       , xFilial("SD3")	  ,NIL},;
			{"D3_TM"           , cCdMovto		  ,NIL},;
			{"D3_COD"          , cCod		      ,NIL},;
			{"D3_QUANT"        , nQuant			  ,NIL},;
			{"D3_LOCAL"        , cLocal			  ,NIL},;
			{"D3_DOC"          , cDoc			  ,NIL},;
			{"D3_EMISSAO"      , CtoD(cData)	  ,NIL},;
			{"D3_CC"           , cCC		      ,NIL},;
			{"D3_LOCALIZ"      , cLocaLiz		  ,NIL}}

			MatA240( aProd, 3 )
	
	RESTAREA(_Area)
	
RETURN



//////////////////////////////////////////////////////////////////////////
//   buscaPROD(cCod)                              						//
//          funcao para buscar e apontar o produto no inventário        //
//////////////////////////////////////////////////////////////////////////
STATIC FUNCTION buscaPROD(pCod)
conout(xFilial("SB1") +pCod+ "Procurando produto...")
dbSelectArea("SB1")
dbSetOrder(1)
dbGoTop()     

//conout(SB1->B1_COD)
Do While .T.
	nQTD  := 1.00
	If dbSeek(xFilial("SB1") + pCod)
		conout("Prod.encontrado...")
		VTCLEAR()
		VTClearBuffer()
		
	               //12345678901234567890
		@ 0,0 VTSay "** MOVTO INTERNOS **"
		//@ 1,0 VTSAY "--------------------"
		@ 1,0 VTSAY "N.Doc: "  + cNDOC
		@ 2,0 VTSAY "Data: "   + cDTAlmox
		@ 3,0 VTSAY "Cod.: "   + pCOD          
		
		@ 4,0 VTSAY "CC..: "    VTGET Ccc PICTURE "@!"
		
		
		//@ 5,0 VTSAY "Prod: "   + SUBSTR(SB1->B1_DESC,1,12)
		If SB1->B1_LOCALIZ == "S"
		    @ 5,0 VTSAY "LOCAL:" VTGET cLocaLiz //VALID VALLOC() PICTURE "@!"						
		EndIf 		

		@ 6,0 VTSAY "Qtd.: " VTGET nQTD PICTURE "@E 999,999.99"
		@ 7,0 VTSAY "(Esc) CANCELAR     "
		
		VTRead
		
		dbSelectArea("SB1")
		//SB1->(dbCloseArea())
		
		VTClearBuffer()
		VTCLEAR()
		conout("Produto inserido...")
		                                                             
		cLocaLiz := U_ConvLoc( cLocaLiz , 2 )
		
		aADD(aLista,{pCod,cLOCAL,cNDOC,nQtd,cDTAlmox, cTpMovCd , cLocaLiz, cCC  })     
		
		cProd   := space(15)
		nQTD    := 1.00
		cTpMov  := space(1)      
		cLocaLiz:= space(12)

		Exit
	Else
		conout( "Prod. n.encontrado-")
		VTCLEAR()
		VTClearBuffer()
		
               	   //12345678901234567890
		@ 0,0 VTSay "** MOVTO INTERNOS **"
		@ 1,0 VTSAY "--------------------"
		@ 2,0 VTSAY "                    "
		@ 3,0 VTSAY "Produto " + pCod
		@ 4,0 VTSAY "Nao encontrado !    "
		@ 5,0 VTSAY "                    "
		@ 7,0 VTSAY "(Esc) SAIR          "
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

                                                                 
STATIC FUNCTION VALLOC()
		cLocaLiz := U_ConvLoc( cLocaLiz , 2 )
	
return(.T.)		

USER FUNCTION convLoc( _cLocaLiz , nTipo )
   	
   	aLetras := {"A","B","C","D","E","F","G","H","I"}

	_cLocaLiz := StrTran( _cLocaLiz, ".",""  )
	cPos1 := SubStr(_cLocaLiz,3,1)
	cPos2 := SubStr(_cLocaLiz,7,1)
	  
	If nTipo = 1    // 'converte as letras para numero                              
	    
		//99.99.99.99
		//99999999
		//12345678
		 
		cPos1 := SubStr(_cLocaLiz,3,1)
		cPos2 := SubStr(_cLocaLiz,7,1)
	   	nPos1 := aScan( aLetras, cPos1)
	   	nPos2 := aScan( aLetras, cPos2)
   
	    cRet := ""
	    If nPos1 > 0                           
		   	cRet := SubStr(_cLocaLiz,1,2)+Str(nPos1,1)                         
		Else
		   	cRet := SubStr(_cLocaLiz,1,3)
		EndIf
		   
		If nPos2>0
		    cRet += SubStr(_cLocaLiz,4,3)+Str(nPos2,1)+SubStr(_cLocaLiz,8,1)                         
		Else
		    cRet += SubStr(_cLocaLiz,4)   
		EndIf
  	              
  	       _cLocaliz := cRet                          
	 EndIf

	 If nTipo == 2   // Devolve o formato com letras
	      
	      conout( "MINT -> LOCALIZACAO ANTES MASCARA: " + _cLocaLiz  )                  
		  _cLocaLiz := Transform(_cLocaLiz,"@R XX.XX.XX.XX")
		  
	      conout( "MINT -> LOCALIZACAO DEPOIS MASCARA: " + _cLocaLiz  ) 
	      
	      cLetra1 := cPos1 
	      If VAL(cPos1) > 0                                             
		      conout( "MINT -> LETRA 1 POS: " + cPos1  ) 
	          cLetra1 := aLetras[VAL(cPos1)]               
	      Else
		      conout( "MINT -> LETRA 1 POS 0(ZERO) "  ) 	          
	      EndIf
	      
	      cLetra2 := cPos2 
	      If VAL(cPos2) > 0                                             
		      conout( "MINT -> LETRA 2 POS: " + cPos2  ) 
	          cLetra2 := aLetras[VAL(cPos2)]               
	      Else
		      conout( "MINT -> LETRA 2 POS 0(ZERO) "  ) 	          
	      EndIf
	      _cLocaLiz := SubStr(_cLocaLiz,1,3)+ cLetra1 + SubStr(_cLocaLiz,5,5)+cLetra2+SubStr(_cLocaLiz,11,1)
	      conout( "MINT -> RET LOCALIZACAO: " + _cLocaLiz   )      
	  EndIf 
   
Return(_cLocaLiz)