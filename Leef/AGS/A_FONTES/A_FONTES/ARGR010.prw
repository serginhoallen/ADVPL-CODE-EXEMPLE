#Include 'Protheus.ch'
#Define CRLF ( chr(13)+chr(10) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณARGR010   บAutor  ณJeferson Dambros    บ Data ณ Nov/2012    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao das Etiquetas de Produto.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Argos                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ARGR010()

	Local cTitulo 	:= "Impressao Etiqueta"			
	Local cPerg		:= PadR("ARGR010N",Len( SX1->X1_GRUPO ))
	Local aPerg 	:= {}
	Local aSays 	:= {}
	Local aButtons 	:= {}
	Local nn		:= 0
	Local lOK		:= .F.
	
	//      		1        2         			  	   3         4      5   6	   7        8    9   	    10    			11    			12    			 13    	      14    	15      16     
	//..  Grupo    Ordem    Perguntas            	Variavel  	Tipo 	Tam Dec  Variavel   GSC  F3  	   Def01 			Def02 			Def03			Def04		   Def05	 Valid 	Picture
	aAdd( aPerg , { "01", "Ordem de Producao De?"	, "mv_ch1",	"C",	06, 0,	"MV_PAR01"	,"G","ESP001"	,""				,""				,""				,""				,""		,""		,"@!"} )
	aAdd( aPerg , { "02", "Ordem de Producao Ate?"	, "mv_ch2",	"C",	06, 0,	"MV_PAR02"	,"G","ESP001"	,""				,""				,""				,""				,""		,""		,"@!"} )
	aAdd( aPerg , { "03", "Produto De?"				, "mv_ch3",	"C",	30, 0,	"MV_PAR03"	,"G","SB1"		,""				,""				,""				,""				,""		,""		,"@!"} )
	aAdd( aPerg , { "04", "Produto Ate?"			, "mv_ch4",	"C",	30, 0,	"MV_PAR04"	,"G","SB1"		,""				,""				,""				,""				,""		,""		,"@!"} )
	aAdd( aPerg , { "05", "Armazem?"	     		, "mv_ch5",	"C",	02, 0,	"MV_PAR05"	,"G",""			,""			    ,""			    ,""	    		,""	     		,""		,""		,""  } )
	aAdd( aPerg , { "06", "Imprimir?"				, "mv_ch6",	"N",	01, 0,	"MV_PAR06"	,"C",""			,"Quantidade"	,"Volume"		,""				,""				,""		,""		,""  } )
	aAdd( aPerg , { "07", "Porta?"					, "mv_ch7",	"N",	01, 0,	"MV_PAR07"	,"C",""			,"LPT1"			,"LPT2"			,"COM1"			,"COM2"			,""		,""		,""  } )
	aAdd( aPerg , { "08", "Modelo Impressora?"		, "mv_ch8",	"N",	01, 0,	"MV_PAR08"	,"C",""			,"DMX"			,"ZEBRA"		,""				,"" 			,""		,""		,""  } )
	aAdd( aPerg , { "09", "Da UGB?"	            	, "mv_ch9",	"C",	01, 0,	"MV_PAR09"	,"G",""			,""		     	,""	        	,""				,"" 			,""		,""		,""  } )
	aAdd( aPerg , { "10", "At้ UGB?"	         	, "mv_chA",	"C",	01, 0,	"MV_PAR10"	,"G",""			,""		     	,""	        	,""				,"" 			,""		,""		,""  } )

	dbSelectArea("SX1")
	dbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !dbSeek(cPerg + aPerg[nn,01] )
			
			RecLock("SX1",.T.)
				Replace ; 
				X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
				X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
				X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
				X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
				X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
				X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
				X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
				X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
				X1_Picture With aPerg[nn,16]
			MsUnlock()
		End
	Next nn
	
	Pergunte( cPerg, .F. )
	
	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo imprimir Etiqueta de Produto,'))
	aAdd(aSays,OemToAnsi(' conforme os parametros informados. '))
	
	aAdd( aButtons, { 1, .T., { |o| lOk:=.T., FechaBatch() } } )
	aAdd( aButtons, { 2, .T., { |o| lOk:=.F., FechaBatch() } } )
	aAdd( aButtons, { 5, .T., { || Pergunte( cPerg, .T. ) } } )
	
	FormBatch( cTitulo, aSays, aButtons )                                         
	
	If lOk
		Processa({|| MontaTela(cTitulo, cPerg)}, cTitulo )
	EndIf

Return                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaTela บAutor  ณJeferson Dambros    บ Data ณ  Mai/2012   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem da tela de selecao dos produtos a serem impresso   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณEspecifico Argos	                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MontaTela(_cTitulo, _cPerg)                                         

	Local oDlg
	Local oListBox 
	Local oCopia
	Local oVolume
	Local oOk 			:= LoadBitmap( GetResources(), "LBOK" )
	Local oNo 			:= LoadBitmap( GetResources(), "LBNO" )
	Local nAt			:= 0 
	Local nX			:= 0
	Local nZ			:= 0
	Local nY			:= 0
	Local nCopia		:= 1
	Local aListBox		:= {}      
	Local aEtiquetas	:= {}
	Local bLinha 	
	Local lMark			:= .T.	
	Local lImp			:= .F.
	Local lVolume		:= Iif(MV_PAR06==2,.T.,.F.)
	
	//DIALOG para selecionar os Produtos
	DEFINE MSDIALOG oDlg TITLE _cTitulo FROM C(000), C(000) TO C(400), C(600) PIXEL 
	
	@ C(001),C(001) TO C(014),C(080) OF oDlg PIXEL // Retangulo 
	@ C(003),C(005) BUTTON "Marc./Desm. Todos"	SIZE C(040),C(010) ACTION ( MarcaTodos(@lMark, @aListBox),oListBox:Refresh() ) OF oDlg PIXEL
	@ C(003),C(050) BUTTON "Parametros"			SIZE C(025),C(010) ACTION ( IIF( Pergunte(_cPerg, .T.), ( aListBox:={}, oListBox:SetArray(aListBox:=PesqProd()), oListBox:bLine:=@bLinha),Nil), oListBox:Refresh() ) OF oDlg PIXEL
	
	@ C(001),C(085) TO C(014),C(200) OF oDlg PIXEL // Retangulo 
	@ C(003),C(090) SAY "Etiqueta"				SIZE C(015),C(010) OF oDlg PIXEL
	@ C(003),C(110) MSGET "10x5"				WHEN .F.  SIZE C(030),C(007) OF oDlg PIXEL
	//@ C(003),C(145) SAY "Volume"				SIZE C(015),C(010) OF oDlg PIXEL
	//@ C(003),C(165) MSGET oVolume cVolume 	WHEN .F.  SIZE C(030),C(007) OF oDlg PIXEL
	
	@ C(001),C(205) TO C(014),C(300) OF oDlg 	PIXEL // Retangulo Imprimir e Cancelar
	@ C(003),C(210) SAY "Copia"					SIZE C(015),C(010) OF oDlg PIXEL
	@ C(003),C(225) MSGET oCopia VAR nCopia		WHEN .T.  SIZE C(010),C(007) PICTURE "@R 9999" VALID If(nCopia > 0, .T., (Alert("Valor informado invแlido!"), oCopia:SetFocus()) ) OF oDlg PIXEL
	@ C(003),C(240) BUTTON "Imprimir"			SIZE C(025),C(010) ACTION ( IIF( TudoOk(@aListBox),IIF( Iw_MSGBox("Confirma a impressใo?",_cTitulo+" - ATENCAO","YESNO"),(lImp:=.T.,oDlg:End()),Nil ), Alert("Produto nใo selecionado.") ) ) OF oDlg PIXEL
	@ C(003),C(270) BUTTON "Cancelar"			SIZE C(025),C(010) ACTION ( lImp:=.F.,oDlg:End()) OF oDlg PIXEL
	
	@ C(015),C(000)	LISTBOX oListBox;
				FIELDS HEADER "", "Produto", "Descricao", "Qtde", "UM","Cod. Barras",;
									  "OP", "Item", "Seq.", "Final",;
									  "Pedido", "Cliente", "Lj", "Desc. Cliente";
				SIZE C(300),C(185) OF oDlg;       
				FIELDSIZES 	10,25,60,20,10,30,;
								20,15,15,25,;
								25,20,10,60;
				PIXEL ON DbLCLICK ( lMark := Inverte( oListBox:nAt, @aListBox ), oListBox:Refresh() )                               
	
	oListBox:SetArray( aListBox := PesqProd() )	 
						
	bLinha := {|| { Iif( 	aListBox[oListBox:nAt,1], oOk, oNo ),;	//1	.T. 
	                    	aListBox[oListBox:nAt,2],;					//2	Produto 
	                    	aListBox[oListBox:nAt,3],;					//3	Desc. Produto 
	                    	Transform(aListBox[oListBox:nAt,4],"@E 999"),;//4	Qtde  
		                   	aListBox[oListBox:nAt,5],;					//11 Codigo de barras 
		                   	aListBox[oListBox:nAt,11],;					//5	UM 
		                   	aListBox[oListBox:nAt,6],;					//6 OP	
		                   	aListBox[oListBox:nAt,7],;					//7	Item
		                   	aListBox[oListBox:nAt,8],;					//8	Sequencia
		                   	DToC(aListBox[oListBox:nAt,9]),;			//9	Final
		                   	aListBox[oListBox:nAt,10],;					//10 Pedido
		                   	aListBox[oListBox:nAt,12],;					//12 Cliente
		                   	aListBox[oListBox:nAt,13],;					//13 Loja
		                   	aListBox[oListBox:nAt,14] } }				//14 Descricao
	                  
	oListBox:bLine := @bLinha
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	//Se confirmou a impressao
	If lImp
	
		//Gero o array que sera impresso somente com os itens marcados
		For nX := 1 To Len( aListBox )
			If aListBox[nX,1] == .T. //.T. = marcado
			
				//Para cada qtde gero 1 etiqueta, quando o MV_PAR for volume
				If lVolume
				
					For nZ := 1 To aListBox[nX,4]
						                 
						aAdd(aEtiquetas, Array(14))         
						
						For nY := 1 To 14
						
							If nY == 4 //4=Coluna qtde
								aEtiquetas[Len(aEtiquetas),nY] := 1
							Else	
								aEtiquetas[Len(aEtiquetas),nY] := aListBox[nX,nY]
							EndIf
							
						Next nY
					Next nZ
					
				Else
				
					aAdd(aEtiquetas, Array(14))         
						
					For nY := 1 To 14
						aEtiquetas[Len(aEtiquetas),nY] := aListBox[nX,nY] 
					Next nY
				EndIf
			EndIf
		Next nX
		
		Processa({|| Imprimir(_cTitulo,_cPerg,aEtiquetas,nCopia),"Aguarde Imprimindo Etiquetas..."})
	
	EndIf

Return                                                                        


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImprimir  บAutor  ณ Jeferson Dambros   บ Data ณ  Mar/2012   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprimir as Etiquetas                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function Imprimir(_cTitulo, _cPerg, _aEtiquetas, _nCopia)

	Local cPorta	:= Iif(MV_PAR07==1,"LPT1",Iif(MV_PAR07==2,"LPT2",Iif(MV_PAR07==3,"COM1:9600,n,8,1","COM2:9600,n,8,1")))
	Local nZ		:= 0
	Local nLin		:= 0
	Local cCliente	:= ""
	Local cProduto	:= ""
	Local lProduto  := ( Empty(MV_PAR01) .And. Empty(MV_PAR02) )
	Local cModelImp	:= Iif(MV_PAR08==1,"DMX","ZEBRA")

	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTamanho em mm da FONTE  	ณ
	//ณLARGURA                  ณ
	//ณFonte  	Medida(mm)		|
	//ณ	6 		4		    	ณ
	//ณ	5 		3 	        	ณ
	//ณ	4 		3           	ณ
	//ณ	3 		2 	        	ณ
	//ณ	2 		2 	        	ณ
	//ณ	1 		1 	        	ณ
	//ณ-------------------------ณ
	//ณALTURA	      			ณ
	//ณFonte  	Medida(mm)		ณ
	//ณ	  6 		9 	       	ณ
	//ณ	  5 		7 	    	ณ
	//ณ	  4 		5 	       	ณ
	//ณ	  3 		4 	       	ณ
	//ณ	  2 		3 	       	ณ
	//ณ	  1 		2 	       	ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
	
	//MSCBPRINTER(cModelPrt, cPorta, nDensidade, nTamanho, lSrv, nPorta, cServer, cEnv, nMemoria, cFila, lDrvWin, cPathSpool)
	MSCBPRINTER(cModelImp,cPorta,,,.F.,,,,,,,.T.)	

	MSCBCHKSTATUS(.F.) 
	
	ProcRegua(Len(_aEtiquetas))
	
	For nX := 1 To Len(_aEtiquetas)
	
		IncProc()
		
		MSCBBEGIN(_nCopia,1)
		
		If lProduto //Etiqueta Simples
		
			If cModelImp == "DMX" //tarasconi em 07.01.2014 alterado coordenadas, bkp no fonte argr010 antes troca coordenadas
		
				//TARASCONI EM 30.04.2014 
				MSCBWrite("<STX>KcHE20<CR>")
				
				//MSCBSAYBAR(nXmm, nYmm, cConteudo    , cRotacao, cTypePrt, nAltura, lDigVer, lLinha, lLinBaixo, cSubSetIni, nLargura, nRelacao, lCompacta, lSerial, cIncr, lZerosL)
				MSCBSAYBAR(20, 85, _aEtiquetas[nX,11],"N"      ,"MB07"   ,15      ,.F.     ,.T.    ,.F.       ,           ,3       ,1.5    ,          ,      ,      ,     )
	
				//MSCBLineH(nX1mm, nY1mm, nX2mm, nExpessura, cCor)
				MSCBLineH(20, 75, 250, 01)
				
				MSCBSAY(20, 50,"PRODUTO:", "N", "2", "0,0")
				MSCBSAY(56, 50,	AllTrim(_aEtiquetas[nX,2]), "N", "4", "0,0")
				
				nLin := 35
				cProduto := AllTrim(_aEtiquetas[nX,3])
				For nZ := 1 To 3
					MSCBSAY(56, nLin, MemoLine(cProduto,28,nZ,,), "N", "4", "0,0")	 				
					nLin -= 12
				Next nZ
				
			Else
				
				MSCBSAYBAR	(35, 05, _aEtiquetas[nX,11],"N"      ,"MB04"   ,10      ,.F.     ,.T.    ,.F.       ,           ,3       ,0.5    ,          ,      ,      ,     )
	
				MSCBLineH(05, 22, 95, 01)
				
				MSCBSAY(05, 25,	"PRODUTO:", "N", "D", "0,0")
				MSCBSAY(21, 25,	AllTrim(_aEtiquetas[nX,2]), "N", "E", "0,0")
				
				nLin := 29
				cProduto := AllTrim(_aEtiquetas[nX,3])
				For nZ := 1 To 3
					MSCBSAY(21, nLin, MemoLine(cProduto,28,nZ,,), "N", "E", "0,0")	 				
					nLin += 4
				Next nZ
		
			EndIf
		Else          
		           
			If cModelImp == "DMX" //tarasconi em 07.01.2014 alterado coordenadas, bkp no fonte argr010 antes troca coordenadas
			
				//		C	L                                           
				//MSCBSAY(nXmm, nYmm, cTexto, cRotacao, cFonte, cTam, lReverso, lSerial, cIncr, lZerosL, lNoAlltrim)		                                           
				MSCBSAY(20, 105,	"OP:", "N", "2", "0,0",,,,,.T.)															
				MSCBSAY(56, 105,	_aEtiquetas[nX,6]+_aEtiquetas[nX,7]+_aEtiquetas[nX,8], "N", "3", "0,0")	
				 //
				MSCBSAY(20, 095,	"FINAL:", "N", "2", "0,0")	 												
				MSCBSAY(56, 095,	DToC(_aEtiquetas[nX,9]), "N", "3", "0,0")
		
				//MSCBLineV(nX1mm, nY1mm, nY2mm, nExpessura, cCor)
				MSCBLineV(080, 50, 43, 01)
				
				//MSCBSAYBAR(nXmm, nYmm, cConteudo    , cRotacao, cTypePrt, nAltura, lDigVer, lLinha, lLinBaixo, cSubSetIni, nLargura, nRelacao, lCompacta, lSerial, cIncr, lZerosL)
				MSCBSAYBAR	(145, 85, _aEtiquetas[nX,11],"N"      ,"MB07"   ,10      ,.F.     ,.T.    ,.F.       ,           ,3       ,1.35    ,          ,      ,      ,     )
	
				MSCBSAY(20, 85,	"PV:", "N", "2", "0,0")	 						
				MSCBSAY(56, 85,	_aEtiquetas[nX,10], "N", "3", "0,0")	 								
				MSCBSAY(20, 75,	"QTDE:", "N", "2", "0,0")	 												
				MSCBSAY(56, 75,	Transform(_aEtiquetas[nX,4],"@E 9999.99"), "N", "3", "0,0")	 							
				
				//MSCBLineH(nX1mm, nY1mm, nX2mm, nExpessura, cCor)
				MSCBLineH(20, 70, 250, 01)
				
				MSCBSAY(20, 55,	"CLIENTE:", "N", "2", "0,0")
				MSCBSAY(56, 55,	AllTrim(_aEtiquetas[nX,12])+" "+AllTrim(_aEtiquetas[nX,13]), "N", "3", "0,0")	
								
				nLin := 21
				cCliente := AllTrim(_aEtiquetas[nX,14])
				For nZ := 1 To 2
					MSCBSAY(56, nLin, MemoLine(cCliente,28,nZ,,), "N", "3", "0,0")	 				
					nLin -= 4
				Next nZ
				
				//MSCBLineH(nX1mm, nY1mm, nX2mm, nExpessura, cCor)
				MSCBLineH(20, 26, 250, 01)
				
				MSCBSAY(20, 16,	"PRODUTO:", "N", "2", "0,0")
				MSCBSAY(56, 16,	AllTrim(_aEtiquetas[nX,2]), "N", "3", "0,0")
				
				nLin := 06
				cProduto := AllTrim(_aEtiquetas[nX,3])
				For nZ := 1 To 2
					MSCBSAY(56, nLin, MemoLine(cProduto,28,nZ,,), "N", "3", "0,0")	 				
					nLin -= 8
				Next nZ
				
			Else

				MSCBSAY(05, 05,	"OP:", "N", "D", "0,0",,,,,.T.)															
				MSCBSAY(21, 05,	_aEtiquetas[nX,6]+_aEtiquetas[nX,7]+_aEtiquetas[nX,8], "N", "E", "0,0")	
				MSCBSAY(05, 09,	"FINAL:", "N", "D", "0,0")	 												
				MSCBSAY(21, 09,	DToC(_aEtiquetas[nX,9]), "N", "E", "0,0")
		
				MSCBLineV(52, 05, 20, 01)
				
				MSCBSAYBAR	(57, 05, _aEtiquetas[nX,11],"N"      ,"MB04"   ,10      ,.F.     ,.T.    ,.F.       ,           ,3       ,0.5    ,          ,      ,      ,     )
		
				MSCBSAY(05, 13,	"PV:", "N", "D", "0,0")	 						
				MSCBSAY(21, 13,	_aEtiquetas[nX,10], "N", "E", "0,0")	 								
				MSCBSAY(05, 17,	"QTDE:", "N", "D", "0,0")	 												
				MSCBSAY(21, 17,	Transform(_aEtiquetas[nX,4],"@E 9999.99"), "N", "E", "0,0")	 							
				
				MSCBLineH(05, 22, 95, 01)
				
				MSCBSAY(05, 23,	"CLIENTE:", "N", "D", "0,0")
				MSCBSAY(21, 23,	AllTrim(_aEtiquetas[nX,12])+" "+AllTrim(_aEtiquetas[nX,13]), "N", "E", "0,0")	
				
				nLin := 27
				cCliente := AllTrim(_aEtiquetas[nX,14])
				For nZ := 1 To 2
					MSCBSAY(21, nLin, MemoLine(cCliente,28,nZ,,), "N", "E", "0,0")	 				
					nLin += 4
				Next nZ
				
				MSCBLineH(05, 36, 95, 01)
				
				MSCBSAY(05, 37,	"PRODUTO:", "N", "D", "0,0")
				MSCBSAY(21, 37,	AllTrim(_aEtiquetas[nX,2]), "N", "E", "0,0")
				
				nLin := 41
				cProduto := AllTrim(_aEtiquetas[nX,3])
				For nZ := 1 To 2
					MSCBSAY(21, nLin, MemoLine(cProduto,28,nZ,,), "N", "E", "0,0")	 				
					nLin += 4
				Next nZ	
				
	   		EndIf
        EndIf 
        
		MSCBEND()

	Next nX	
	
	MSCBCLOSEPRINTER()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPesqProd  บAutor  ณ Jeferson Dambros   บ Data ณ  Mai/2012   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os produtos informados nos parametros               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function PesqProd()

	Local cQuery 	:= ""
	Local aList	 	:= {}
	Local cCliente:= ""
	Local cLojaCli:= ""
	Local cDescCli:= ""     
	Local cOPDe		:= MV_PAR01
	Local cOPAte	:= MV_PAR02
	Local cProdDe	:= MV_PAR03
	Local cProdAte  := MV_PAR04
	Local cArmazem  := MV_PAR05
	Local cUGBDe    := MV_PAR09
	Local cUGBAte   := MV_PAR10
	
	
	
	If !Empty(cOPDe) .Or. !Empty(cOPAte)
	
		dbSelectArea("SC5")
		dbSetOrder(1)
		
		dbSelectArea("SA1")
		dbSetOrder(1)
		
		cQuery := " SELECT 	C2_NUM,"		+ CRLF
		cQuery += " 		C2_ITEM,"		+ CRLF
		cQuery += " 		C2_SEQUEN,"		+ CRLF
		cQuery += " 		C2_PRODUTO,"	+ CRLF
		cQuery += " 		C2_UM,"			+ CRLF
		cQuery += " 		C2_QUANT," 		+ CRLF
		cQuery += " 		C2_DATPRF,"		+ CRLF
		cQuery += " 		C2_PEDIDO," 	+ CRLF
		cQuery += " 		B1_DESC," 		+ CRLF
		cQuery += " 		B1_CODBAR"		+ CRLF
		cQuery += " FROM		" + RetSQLName("SC2") 	+" SC2"			+ CRLF
		cQuery += " INNER JOIN	" + RetSQLName("SB1") 	+" SB1"			+ CRLF  
		cQuery += " 		ON 	B1_COD	   = C2_PRODUTO"				+ CRLF
		cQuery += " WHERE 	SC2.C2_FILIAL  = '" + xFilial("SC2") +"'"	+ CRLF	 
		cQuery += " 	AND	SB1.B1_FILIAL  = '" + xFilial("SB1") +"'"	+ CRLF	 
		cQuery += " 	AND	SC2.C2_NUM BETWEEN '"+ cOPDe		+"' AND '"+ cOPAte +"'"+ CRLF	 
		cQuery += " 	AND	SB1.B1_COD BETWEEN '"+ cProdDe		+"' AND '"+ cProdAte +"'"+ CRLF	 
		cQuery += " 	AND	SB1.B1_UGB BETWEEN '"+ cUGBDe		+"' AND '"+ cUGBAte +"'"+ CRLF	 
		cQuery += " 	AND	SC2.D_E_L_E_T_ <> '*'" 	+ CRLF  
		cQuery += " 	AND	SB1.D_E_L_E_T_ <> '*'" 	+ CRLF
		cQuery += " ORDER BY C2_NUM, C2_ITEM, C2_SEQUEN"  
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMP", .F., .T.) 
		
		TCSetField("TMP","C2_DATPRF","D",8,0)
		
		TMP->( dbGoTop() )
		While TMP->(!EOF())
		
			cCliente := ""
			cLojaCli := ""
			cDescCli := "" 					
			If SC5->( dbSeek(xFilial("SC5")+TMP->C2_PEDIDO) )
					If SA1->( dbSeek(xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI) )
						cCliente := SA1->A1_COD
						cLojaCli := SA1->A1_LOJA
						cDescCli := SA1->A1_NOME 					
					EndIf
			EndIf                                    
	 
			aAdd( aList, { 	.T. 					,;//1 Uso exclusivo do ListBox
									TMP->C2_PRODUTO	,;//2 
									TMP->B1_DESC 	,;//3 
									TMP->C2_QUANT 	,;//4 
									TMP->C2_UM	 	,;//5 
									TMP->C2_NUM		,;//6 
									TMP->C2_ITEM	,;//7
									TMP->C2_SEQUEN	,;//8
									TMP->C2_DATPRF	,;//9
									TMP->C2_PEDIDO	,;//10
									TMP->B1_CODBAR	,;//11
									cCliente		,;//12
									cLojaCli		,;//13
									cDescCli		;//14
						 		})
					           
			dbSelectArea("TMP")    
			dbSkip()
		EndDo
		TMP->(dbCloseArea())		
	
	ElseIf !Empty(cProdDe) .Or. !Empty(cProdAte)
	
		aList := {}
	
		cQuery := " SELECT 	B1_COD,"	+ CRLF
		cQuery += " 		B1_DESC,"	+ CRLF
		cQuery += " 		B1_UM,"		+ CRLF
		cQuery += " 		B1_CODBAR"	+ CRLF
		cQuery += " FROM		" + RetSQLName("SB1") 	+" SB1"					+ CRLF  
		cQuery += " WHERE 	SB1.B1_FILIAL  = '" + xFilial("SB1") +"'"	+ CRLF	 
		cQuery += " 	AND	SB1.B1_COD BETWEEN '"+ cProdDe		+"' AND '"+ cProdAte +"'"+ CRLF	 
		cQuery += " 	AND	SB1.B1_LOCPAD = '"+ cArmazem		+"' "+ CRLF	 
		cQuery += " 	AND	SB1.B1_UGB BETWEEN '"+ cUGBDe		+"' AND '"+ cUGBAte +"'"+ CRLF	 
		cQuery += " 	AND	SB1.D_E_L_E_T_ <> '*'" 	+ CRLF  
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMP", .F., .T.) 
		TMP->( dbGoTop() )
		While !EOF()                                    
	 
			aAdd( aList, { 	.T. 			,;//1 Uso exclusivo do ListBox
							TMP->B1_COD		,;//2 
							TMP->B1_DESC	,;//3 
							1 				,;//4 
							TMP->B1_UM		,;//5 
							""				,;//6 
							""				,;//7
							""				,;//8
							CToD(" / / ")	,;//9
							""				,;//10
							TMP->B1_CODBAR	,;//11
							""				,;//12
							""				,;//13
							""				; //14
							})	                
						 
			dbSelectArea("TMP")    
			dbSkip()
			
		EndDo
		TMP->(dbCloseArea())		                            
	
	EndIf
	
	If Len(aList)==0// 1  2  3  4 5  6 7  8       9          10 .  .  .  14  
		aAdd( aList, {.T.,"","","",0,"","","",CToD(" / / "),"","","","","" } )								
	EndIf

Return( aList )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณInverte   บAutor  ณ Jeferson Dambros   บ Data ณ  Mai/2012   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInverte a marcacao na listbox                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function Inverte(nMarca, _aListBox)

	_aListBox[nMarca,1] := !_aListBox[nMarca,1]
	
Return( _aListBox[nMarca,1] )               


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMarcaTodosบAutor  ณ Jeferson Dambros   บ Data ณ  Mai/2012   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca e desmarca os itens da listbox                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function MarcaTodos(_lMark, _aListBox)

	Local nX := 0
	
	For nX := 1 To Len(_aListBox)
	    
		_aListBox[nX,1] := !_lMark
	
	Next nX                     
	
	_lMark := !_lMark

Return               


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ TudoOk  ณ Autores ณ Jeferson Dambros       ณ Data ณ Mai/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Verifica se foi selecionado pelo menos um item               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TudoOk(_aListBox)
	Local lRet 	:= .F.
	Local nX	:= 0
	
	For nX := 1 To Len(_aListBox)
		If _aListBox[nX,1] == .T.
		   lRet := .T.
		   Exit
		EndIf
	Next nX
	
Return(lRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ   C()   ณ Autores ณ Jeferson Dambros	   ณ Data ณ Mai/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Funcao responsavel por manter o Layout independente da       ณฑฑ
ฑฑณ           ณ resolucao horizontal do Monitor do Usuario.                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function C(nTam)

	Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
	
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		nTam *= 0.8
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
		nTam *= 1
	Else	// Resolucao 1024x768 e acima
		nTam *= 1.28
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTratamento para tema "Flat"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf
	EndIf
	
Return Int(nTam)