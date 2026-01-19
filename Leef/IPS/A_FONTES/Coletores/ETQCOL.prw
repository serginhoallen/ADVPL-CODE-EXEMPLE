#include "rwmake.ch"

User Function ETQCOL()

cPerg   := PADR("ETQCOLETOR",10)  // Nome da Pergunte

/*
Verifica as perguntas selecionadas
mv_par01 == Codigo do Produto
mv_par02 == Quantidade de etiquetas
mv_par03 == Porta de saida COM1 / COM2 / LPT1 / LPT2
*/
ValidPerg()

IF ! Pergunte(cPerg,.T.)               // Pergunta no SX1
	Return
Endif

Processa({|| _Eti() })

Return

Static Function _Eti()

	If mv_par03 == 1
		_cPorta   := "COM1:9600,E,8,2" //"COM1:9600,e,7,2"  // Default
	ElseIf mv_par03 == 2
		_cPorta    := "COM2:9600,e,7,2"
	ElseIf mv_par03 == 3
		_cPorta    := "LPT1"
	ElseIf mv_par03 == 4
		_cPorta    := "LPT2"
	EndIf
	
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1") + mv_par01 )
	                      
		cProd := "0" + SB1->B1_COD 
	
		MSCBPRINTER("S300",_cPorta,NIL,45,.f.,,,,,,.T.) //Seta tipo de impressora no padrao ZPL
		// 1      2     3   4  5   6    7   8   9   10
		MSCBCHKSTATUS(.F.)
		MSCBBEGIN( Mv_Par02 ,3 , 45 )
	 
		If Mv_Par04 == 1
			MSCBSAY(10,35,SB1->B1_DESC ,"N","C","80,12",.T.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)
				                                                          
			MSCBSAYBAR(17,46,cProd ,"N","C",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)
		ElseIf Mv_Par04 == 2
			
			DbSelectArea("SBE")
			DbSetOrder(10)
			If DbSeek(xFilial("SBE") + mv_par01 )                                     
			                                                                          
				MSCBSAY(10,35,"LOCALIZACAO:  " + SBE->BE_LOCALIZ ,"N","C","80,12",.T.)     
				 
				cLoc := U_ConvLoc( SBE->BE_LOCALIZ , 1 )
				   
			    //MSCBSAYBAR(05,46, cLoc ,"N","MB02",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","C",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","MP07",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//NAO SAIU COD BARRA
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","E",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//SAIU CODIGO TUDO LOCO
				
				MSCBSAYBAR(15,46, cLoc ,"N","C",8.36,.t.,.f.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				
				//aImp :={ { "91" , cLoc } } 
				//MSCBSAYBAR(05,46, aImp ,"N","MB07",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//SAIU CODIGO TUDO LOCO	                                                                                                      
					
								
		    Else
    			MsgAlert("Localizacao do Produto nao encontrado!") 
			EndIf           
		Else
			DbSelectArea("SBE")
			DbSetOrder(10)
			If DbSeek(xFilial("SBE") + mv_par01 )                                     
			    MSCBSAY(10,10,SB1->B1_DESC ,"N","C","80,12",.T.) //Imprime Texto   ALTERADO PELO ULISSES    MSCBSAY(10,10,NOME ,"N","D","080,015",.t.)                                                                       
				MSCBSAY(10,35,"LOCALIZACAO:  " + SBE->BE_LOCALIZ ,"N","C","80,12",.T.)     
				cLoc := U_ConvLoc( SBE->BE_LOCALIZ , 1 )
				   
			    //MSCBSAYBAR(05,46, cLoc ,"N","MB02",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","C",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","MP07",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//NAO SAIU COD BARRA
				//MSCBSAYBAR(17,46, SBE->BE_LOCALIZ ,"N","E",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//SAIU CODIGO TUDO LOCO
			    
				MSCBSAYBAR(17,26,cProd ,"N","C",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)
				MSCBSAYBAR(15,46, cLoc ,"N","C",8.36,.t.,.f.,.f.,,3,5,.t.,.f.,"0",.f.)	                    
				
				//aImp :={ { "91" , cLoc } } 
				//MSCBSAYBAR(05,46, aImp ,"N","MB07",8.36,.t.,.t.,.f.,,3,5,.t.,.f.,"0",.f.)//SAIU CODIGO TUDO LOCO	                                                                                                      
					
								
		    Else
    			MsgAlert("Localizacao do Produto nao encontrado!") 
			EndIf
		
		
		
		
			
		EndIf
				
		MSCBEND() //Fim da Imagem da Etiquet
		MSCBCLOSEPRINTER()
	   
	Else
		MsgAlert("Produto nao encontrado!") 
	EndIF                                                
Return     





    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..            Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03       Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Produto .......? "   , "mv_ch1", "C",  15 , 0 ,"MV_PAR01","G" ,"SB1", "       "  ,"          " ,"         " ,""     ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Quantidade Etq ?"    , "mv_ch2", "N",   2 , 0 ,"MV_PAR02","G" ,""   , "1      "  ,"          " ,"   		 " ,"    " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Porta .........?"    , "mv_ch3", "N",   1 , 0 ,"MV_PAR03","C" ,""   , "COM1"     ,"COM2"       ,"LPT1"      ,"LPT2" ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Produto/Localizacao?", "mv_ch4", "N",   1 , 0 ,"MV_PAR04","C" ,""   , "Produto"  ,"Localizacao","Ambos"          ,""     ," ", " " ,""   ,""   })
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
					X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()
		End
	Next
	
Return


