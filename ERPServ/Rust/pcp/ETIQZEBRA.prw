#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณETIQZEBRA บAutor  ณCesar Chena/ Paulo  บ Data ณ  01/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Etiquetas ZEBRA, tamanhos Pequeno e Grande                 บฑฑ
ฑฑบ          ณ para produtos Gail e Resinar                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rust Engenharia e Resinar Materiais Compostos              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
User Function ETIQZEBRA(_CTIPO,_NOPINI,_NOPFIM,_CPRODINI,_CPRODFIM,_CREIMP,_CQUANTREIMP)

Local aEmp := {}

Set Century on

If ! Pergunte("ETQZEB",.T.)
   	Return
Endif
 
_CTIPO       := MV_PAR01
_NOPINI      := MV_PAR02 
_NOPFIM      := MV_PAR03 
_CPRODINI    := MV_PAR04
_CPRODFIM    := MV_PAR05
_CREIMP      := MV_PAR06
_CQUANTREIMP := MV_PAR07
    
aadd(aEmp,"GAIL GUARULHOS INDUSTRIA E COMERCIO LTDA")
aadd(aEmp,"Rua Cavadas, 988 | Guarulhos | Sao Paulo | Brasil")
aadd(aEmp,"Fone (+55)11 2423-2600 | Fax (+55)11 2423-2669")
aadd(aEmp,"SAC (+55)11 2423-2645 | Industria Brasileira")
aadd(aEmp,"CNPJ: 62.708.862/0001-20")
aadd(aEmp,"Fabricado por: CNPJ: 68.271.717/0001-01")
aadd(aEmp,"Quimico Responsavel do Fabricante")
aadd(aEmp,"CRQ 01103757 1a Regiao")
aadd(aEmp,"WWW.GAIL.COM.BR")

dbselectarea("SZ9")
DBSETORDER(1)	
DBSEEK(XFILIAL("SZ9")+_NOPINI,.t.) 

While !EOF() .and. SZ9->Z9_NUM <= _NOPFIM	      
   
	If SZ9->Z9_PRODUTO < _CPRODINI .or. SZ9->Z9_PRODUTO > _CPRODFIM
   		Exit
	Endif
  
	dbselectarea("SC2")
	DBSETORDER(1)	
	If SZ9->Z9_TPEMB<>"KT"
		If !DBSEEK(XFILIAL("SC2")+SZ9->Z9_NUMOP,.f.) 
   			msgstop(oemtoansi("O.P. nใo encontrada!"))
		Endif
	Else
		If !DBSEEK(XFILIAL("SC2")+SZ9->Z9_NUM+"01001",.f.) 
   			msgstop(oemtoansi("O.P. nใo encontrada!"))
		Endif
	Endif
	
	dbselectarea("SB1")
	DBSETORDER(1)
	If SZ9->Z9_TPEMB<>"KT"
		If !DBSEEK(XFILIAL("SB1")+SZ9->Z9_PRODUTO,.f.)
	         msgstop(oemtoansi("Produto nใo encontrado!"))
	    Endif
    Else
		If !DBSEEK(XFILIAL("SB1")+SC2->C2_PRODUTO,.f.)
	         msgstop(oemtoansi("Produto nใo encontrado!"))
	    Endif
	Endif
   
	dbselectarea("SAH")
	DBSETORDER(1)	                       
	If !DBSEEK(XFILIAL("SAH")+SZ9->Z9_TPEMB,.f.)
        msgstop(oemtoansi("Unid.Medida nใo encontrada!"))
	Endif

	dbselectarea("SZ2")
	DBSETORDER(1)	
	If SZ9->Z9_TPEMB<>"KT"
		_chave := SZ9->Z9_NUMOP+SZ9->Z9_PRODUTO
	Else
	    _chave := SZ9->Z9_NUM+"01001"+SC2->C2_PRODUTO
	Endif
	If DBSEEK(XFILIAL("SZ2")+_chave,.f.) 
		_lote  := SZ2->Z2_LOTE
	    if !empty(SZ2->Z2_VALIDAD)
	    	_valid := dtoc(SZ2->Z2_VALIDAD)  
	    else 
	    	_valid := "SEM VALIDADE"
	    endif		
	Else
		_lote  := "SEM LOTE"
		_valid := "SEM VALIDADE"
    Endif                                  
    
	IF  _CTIPO=1 .and. SAH->AH_TAMETIQ="P" 	////////////////////// ETIQUETA PEQUENA  //////////////////////////////////////////////////////////
				 		
 		cPorta:="LPT2"
  		MSCBPRINTER("ZEBRA","LPT2", , ,.F., , , , , ,.T.)
  		MSCBBEGIN(1,6,)    
 	                           	
  		MSCBSAY(53,05,aEmp[1],"N","0","016,019")
		MSCBSAY(57,07,aEmp[2],"N","0","016,016")
		MSCBSAY(55,09,aEmp[3],"N","0","016,016")
	    MSCBSAY(59,11,aEmp[4],"N","0","016,016")
		MSCBSAY(66,13,aEmp[5],"N","0","016,016")
		MSCBSAY(61,15,aEmp[6],"N","0","016,016")
		MSCBSAY(64,17,aEmp[7],"N","0","016,016")
		MSCBSAY(68,19,aEmp[8],"N","0","016,016")
		MSCBSAY(67,24,aEmp[9],"N","0","016,020") 

//		MSCBSAY(20,31,SC2->C2_XDESCRI,"N","0","024,033") 
		MSCBSAY(20,(55-len(RTRIM(SC2->C2_XDESCRI))/2),SC2->C2_XDESCRI,"N","0","024,033") 
        
    	MSCBSAY(06,37,"Codigo:","N","0","021,025")  
    	MSCBSAY(16,37,SC2->C2_PRODUTO,"N","0","020,019")
    
    	MSCBSAY(06,41,"Quantidade:","N","0","021,025")  
		MSCBSAY(22,41,STR(round(SZ9->Z9_CAPEMB,3))+" "+SC2->C2_UM,"N","0","020,019")
        
        MSCBSAY(06,45,"Grupo Embalagem:","N","0","021,025")  
   		MSCBSAY(32,45,SB1->B1_XGREMB,"N","0","020,019")
	
		MSCBSAY(40,37,"Fabricacao:","N","0","021,025")
		MSCBSAY(55,37,dtoc(SC2->C2_EMISSAO),"N","0","020,019")
		
		MSCBSAY(40,41,"Validade:","N","0","021,025")
		MSCBSAY(53,41,_valid,"N","0","020,019")
		 		
		MSCBSAY(40,45,"Classe de Risco:","N","0","021,025")  
   		MSCBSAY(60,45,SB1->B1_CLARISC,"N","0","020,019")  	  
		                                                      
		If " KT "$SC2->C2_XDESCRI .or. "COMP.A"$SC2->C2_XDESCRI
			MSCBSAY(73,37,"Lote Comp. A:","N","0","021,025")  
	    	MSCBSAY(90,37,_lote,"N","0","020,019")
 		Endif
   		
		If " KT "$SC2->C2_XDESCRI .or. "COMP.B"$SC2->C2_XDESCRI		
   			MSCBSAY(73,41,"Lote Comp. B:","N","0","021,025")  
    		MSCBSAY(90,41,_lote,"N","0","020,019")   
      Endif
        
 		If " KT "$SC2->C2_XDESCRI .or. "COMP.C"$SC2->C2_XDESCRI
   		   	MSCBSAY(73,45,"Lote Comp. C:","N","0","021,025")  
    		MSCBSAY(90,45,_lote,"N","0","020,019")
 		Endif        
   	
		MSCBSAY(17,51,"NAO TRANSPORTAR JUNTO A ALIMENTO E OU BEBIDAS","N","0","021,025")
		MSCBSAY(12,54,SB1->B1_XNEMB +"   "+ SB1->B1_XDCLASS +"   "+ SB1->B1_ONU,"N","0","019,023")
	
   		MSCBSAY(06,58,"Composicao:","N","0","019,023")  
   		MSCBSAY(45,58,SB1->B1_COMPOSI,"N","0","020,019")
	
    	MSCBSAY(06,63,"Relacao de Mistura,","N","0","019,023")      
    	MSCBSAY(06,66,"Preparacao, Indicacao e Uso:","N","0","019,023") 
		MSCBSAY(45,64,"Conforme descrito na embalagem do componente A","N","0","020,019") 
    
    	MSCBBOX(04,50,101,69) 
    	MSCBLineH(03,56,101,3) 
    	MSCBLineH(03,61,101,3)
    	MSCBLineV(42,56,69,3)     
    	
    	MSCBEND()
   		MSCBCLOSEPRINTER()
 
 	ELSEIF _CTIPO=2 .and. SAH->AH_TAMETIQ="G"    ////////////////////// ETIQUETA GRANDE  /////////////////////////////////////////////////////////////////
 	
 		cPorta:="LPT2"                         
  		MSCBPRINTER("ZEBRA","LPT2", , ,.F., , , , , ,.T.)
  		MSCBBEGIN(1,6,)         
  		  		                       	
  		MSCBSAY(130,095,aEmp[1],"R","0","028,029")
		MSCBSAY(127,106,aEmp[2],"R","0","019,019")
		MSCBSAY(124,105,aEmp[3],"R","0","019,019")
	    MSCBSAY(121,109,aEmp[4],"R","0","019,019")
		MSCBSAY(118,119,aEmp[5],"R","0","019,019")
		MSCBSAY(115,112,aEmp[6],"R","0","019,019")
		MSCBSAY(112,116,aEmp[7],"R","0","019,019")
		MSCBSAY(109,122,aEmp[8],"R","0","019,019")
		MSCBSAY(105,122,aEmp[9],"R","0","022,022") 
      
//    	MSCBSAY(93,60,SC2->C2_XDESCRI,"R","0","034,045") 
    	MSCBSAY(93,(75-len(RTRIM(SC2->C2_XDESCRI))/2),SC2->C2_XDESCRI,"R","0","034,045") 
          
    	MSCBSAY(86,15,"Codigo:","R","0","023,027")  
    	MSCBSAY(86,28,SC2->C2_PRODUTO,"R","0","021,024")
    
    	MSCBSAY(80,15,"Quantidade:","R","0","023,027")  
		MSCBSAY(80,37,STR(round(SZ9->Z9_CAPEMB,3))+" "+SC2->C2_UM,"R","0","021,024")
      
       	MSCBSAY(74,15,"Grupo Embalagem:","R","0","023,027")
   		MSCBSAY(74,42,SB1->B1_XGREMB,"R","0","021,024")
    
		MSCBSAY(86,71,"Fabricacao:","R","0","023,027")
		MSCBSAY(86,91,dtoc(SC2->C2_EMISSAO),"R","0","021,024")
	    	
   		MSCBSAY(80,71,"Validade:","R","0","023,027") 
   		MSCBSAY(80,91,_valid,"R","0","021,024")
	
 		MSCBSAY(74,71,"Classe de Risco:","R","0","023,027")  
   		MSCBSAY(74,94,SB1->B1_CLARISC,"R","0","021,024")

		If " KT "$SC2->C2_XDESCRI .or. "COMP.A"$SC2->C2_XDESCRI	   
			MSCBSAY(86,132,"Lote Comp. A:","R","0","023,027")  
	    	MSCBSAY(86,154,_lote,"R","0","021,024") 
    	Endif
    	
    	If " KT "$SC2->C2_XDESCRI .or. "COMP.B"$SC2->C2_XDESCRI	
	   		MSCBSAY(80,132,"Lote Comp. B:","R","0","023,027")  
	    	MSCBSAY(80,154,_lote,"R","0","021,024")   
		Endif
		    	
 		If " KT "$SC2->C2_XDESCRI .or. "COMP.C"$SC2->C2_XDESCRI
	   		MSCBSAY(74,132,"Lote Comp. C:","R","0","023,027")  
	   		MSCBSAY(74,154,_lote,"R","0","021,024")   
 		Endif
   			
		MSCBSAY(65,53,"NAO TRANSPORTAR JUNTO A ALIMENTO E OU BEBIDAS","R","0","030,030") 
		
		MSCBSAY(60,50,SB1->B1_XNEMB+"    "+ SB1->B1_XDCLASS+"    "+SB1->B1_ONU,"R","0","027,026")
		
		MSCBSAY(53,13,"Relacao de Mistura:","R","0","027,031")  
   	    
		MSCBSAY(53,47,SB1->B1_RELMIST,"R","0","021,026") 

		/*
		If " KT "$SC2->C2_XDESCRI .or. "COMP.A"$SC2->C2_XDESCRI
   			MSCBSAY(53,52,"Parte A:","R","0","021,026") 
   	    	MSCBSAY(53,64,"xxx gramas","R","0","021,020")
   	    Endif
   	    
   		If " KT "$SC2->C2_XDESCRI .or. "COMP.B"$SC2->C2_XDESCRI
	   		MSCBSAY(53,94,"Parte B:","R","0","021,026")
	   	    MSCBSAY(53,106,"xxx gramas","R","0","021,020")
   		Endif
   		
   		If " KT "$SC2->C2_XDESCRI .or. "COMP.C"$SC2->C2_XDESCRI                                              
	   	    MSCBSAY(53,134,"Parte C:","R","0","021,026")
	   		MSCBSAY(53,146,"xxx gramas","R","0","021,020")  	   		
		Endif
		*/		   		    		   	  		

   		MSCBSAY(46,13,"Composicao:","R","0","027,031")  
   		MSCBSAY(46,47,SB1->B1_COMPOSI,"R","0","021,026")
	    
   		MSCBSAY(29,13,"Preparacao:","R","0","027,031") 
   
   		cMemo     := SB1->B1_MODOPRE
   		nMemCount := MlCount(cMemo,90)
		If nMemCount > 0 
			Li:=39
			For nLoop := 1 To 5
				cLinha := MemoLine( OEMTOANSI(cMemo), 90,nLoop,,.T.)
				// retira acentos e cedilha do texto
				cLinha := STRTRAN(cLinha,"ใ","a")
				cLinha := STRTRAN(cLinha,"๕","o")
				cLinha := STRTRAN(cLinha,"็","c")
				cLinha := STRTRAN(cLinha,"แ","a")
				cLinha := STRTRAN(cLinha,"้","e")
				cLinha := STRTRAN(cLinha,"ํ","i")
				cLinha := STRTRAN(cLinha,"๓","o")
				cLinha := STRTRAN(cLinha,"๚","u")  
				// ----------------------------------
				//For i:=1 to len(cLinha)
				//	cLinha2 := SubStr(cLinha,1,(At("ใ",cLinha)-1))+
				//Next i
				MSCBSAY(Li,47,cLinha,"R","0","021,025") 
				Li:=Li-5
			Next nLoop
		EndIf  
    	
		MSCBSAY(12,13,"Indicacao e uso:","R","0","027,031")       
		MSCBSAY(14,47,"Conforme boletim tecnico, FISPQ, ficha de emergencia do produto ou consulte o departamento tecnico","R","0","021,024") 
  		MSCBSAY(10,47," e ou comercial da Gail Arquitetura em Ceramica Ltda. para esclarecimento de duvidas.","R","0","021,024")    
         
    	MSCBBOX(08,12,71,180)
 		MSCBLineH(08,45,59,3)    // y x y   
    	MSCBLineV(59,12,180,3)  	 
    	MSCBLineV(50,12,180,3)   
 		MSCBLineV(44,12,180,3)
 		MSCBLineV(18,12,180,3)   // y x x
 		 	 
 		MSCBEND()
   		MSCBCLOSEPRINTER()
 			
 	ENDIF	      
       
	// IMPRIME AS ETIQS DOS COMPONENTES DO KIT
//	Estrutura(SZ9->Z9_PRODUTO)
	
    dbselectarea("SZ9")
    dbskip()
  
END
      
Set Century Off

dbselectarea("SZ9")
dbclosearea()
  
dbselectarea("SB1")
dbclosearea()
    
dbselectarea("SAH")
dbclosearea()

dbselectarea("SC2")
dbclosearea()
   	
dbselectarea("SZ2")
dbclosearea()

Return                                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEstrutura บAutor  ณMicrosiga           บ Data ณ  04/29/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega a estrutura do produto                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function Estrutura(cProd)

Local acomp    := {} 
Local nestru   := 0 
Local cnomearq := ""

//DbSelectArea("SB1")
//DbSetOrder(1)
//DbGoTop()
//DbSeek(xfilial()+cProd)

cNomearq := Estrut2(cProd,1,,,.T.) 

DbSelectArea("ESTRUT")
DbGoTop()
While!Eof()
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xfilial()+COMP)
    If SB1->B1_TIPO="PA"
		aadd( aComp, { NIVEL, CODIGO, COMP, QUANT, TRT, GROPC, OPC } )
	Endif
	DbSelectArea("ESTRUT")
	DbSkip()
Enddo

FimEstrut2(Nil,cNomeArq) 

Return(acomp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  CARVAR  บAutor  ณMicrosiga           บ Data ณ  04/29/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Chama a funcao                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CARVAR(_cProcesso, _cProduto, _cOP, _cCodRec, _cQuantidade, _cDataF, _cHoraFin, _cOper, _cEquip, _cLoteCTL, _cOpera)
	U_ETIPRO(_cProcesso, _cProduto, _cOP, _cCodRec, _cQuantidade, _cDataF, _cHoraFin, _cOper, _cEquip, _cLoteCTL, _cOpera) 
Return
