#include "rwmake.ch"
#include "topconn.ch"
#include "protheus.ch"
#Include "FwPrintSetup.ch"
#INCLUDE "RPTDEF.CH"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB601COM 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Rotina que efetua a impressão de etiquetas ( Térmica e Laser)
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  17/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

/*/{Protheus.doc} FB601COM
Rotina que efetua a impressão de etiquetas ( Térmica e Laser).
@author TOTVSRS - Nícolas Vartha Chinellato 
@since 17/02/2016
@version 1.0
@param aDados, array, Informações para impressão
/*/
User Function FB601COM(aDados)
	Local aCombo	:= {"Laser", "Térmica"}
	Local aPergs	:= {}
	Local aTemp		:= {}
	Local aLinha	:= {}
	
	Local nI		:= 0
	Local nJ		:= 0
	
	Local cQuery    := ""
	Local cEnter	:= CHR(13) + CHR(10)
	
	// Utilizado apenas para testes de layout
	/*
	Default aDados := { {"0000123100123123" ,"DESCRIÇÃO 1 TESTE CORTE DE DESCRIÇÃO", "10/12/2015", 1} ,;
						{"0000123100123Q55" ,"DESCRIÇÃO ", "15/01/2016", 3} ,;
						{"00001231SDWE3QWE" ,"DESCRIÇÃO 1 TESTE CORTE DE DESCRIÇÃO", "03/02/2016", 1} }   
	*/
	Private _aRet 	:= {}
	Default aDados := {}
	// Ajusta o vetor com as etiquetas por linha
	aTemp := aClone(aDados)
	aDados:= {}
	
	For nI :=  1 to Len(aTemp)
		// Quantidade do produto
		For nJ := 1 to aTemp[nI,4]
					
			aAdd( aLinha, { aTemp[nI,1], aTemp[nI,2], aTemp[nI,3]} )
			
			// Se fechou a linha ou é a ultima linha do vetor
			If Len(aLinha) == 3 .Or. (nI == Len(aTemp) .And. nJ == aTemp[nI,4] )
				aAdd( aDados, aLinha)
				aLinha := {}
			EndIf
			
		Next nJ
	Next nI
	// ---------

	aAdd(aPergs,{ 2, "Modo de Impressão Da Etiqueta", "1", aCombo, 50, ".T.", .T. })
	
	If ParamBox(aPergs , "Parametros ", _aRet, , , , , , , , .F. , )
		If AllTrim(_aRet[1]) == "Laser" 
			EtiqLaser(aDados)
		Else
			EtiqTermica(aDados)
		EndIf
	EndIf
Return

Static Function EtiqTermica(aDados)	
	Local cPrinter  := AllTrim(GetMv("PM_ETQZBR")) 
	
	Local nI		:= 0
	Local nJ		:= 0
	
	Private _sPl 	:= Chr(13)+Chr(10)
	Private _cCmd   := ""      
	
	For nI := 1 to Len(aDados)
			_cCmd += 'I8,A,001'+_sPl			
			_cCmd += 'Q184,024'+_sPl
			_cCmd += 'q831'+_sPl
			_cCmd += 'rN'+_sPl
			_cCmd += 'S4'+_sPl
			_cCmd += 'D7'+_sPl
			_cCmd += 'ZT'+_sPl
			_cCmd += 'JF'+_sPl
			_cCmd += 'OD'+_sPl
			_cCmd += 'R283,0'+_sPl
			_cCmd += 'f100'+_sPl
			_cCmd += 'N'+_sPl
	
			TermicLin(aDados[nI])
			
			_cCmd += 'P1'+_sPl			
	Next	
		
	If !Empty(_cCmd)

		Memowrite("\Etiquetas\etq601com.tmp",_cCmd) 
		
		
		cComando := "Z:\etq601com.bat "+ AllTrim(cPrinter)
  		MemoWrite("C:\TEMP\cComando.txt", cComando)
  		
  		WinExec(cComando)
		sleep(1000)
 	
	EndIf

Return

Static Function TermicLin(aDados)
	Local i := 0
	
	Local cDesc1 := ""
	Local cDesc2 := ""
	
	For i := 1 to Len(aDados)
		cDesc1 := ""
		cDesc2 := ""
		
		If Len(AllTrim(aDados[i][2])) >	16
			cDesc1 := SubStr(aDados[i][2], 1, 16)
			
			If Len(AllTrim(aDados[i][2])) >	32
				cDesc2 := SubStr(aDados[i][2], 17, 16)
			Else
				cDesc2 := SubStr(aDados[i][2], 17, 16)
			EndIf
		Else
			cDesc1 := AllTrim(aDados[i][2])
			
		EndIf
		
		If i == 1
			_cCmd += 'A830,171,2,3,1,1,N,"'    + 		 cDesc1 	  +'"' + _sPl
			_cCmd += 'A830,143,2,3,1,1,N,"'    + 		 cDesc2 	  +'"' + _sPl
			_cCmd += 'B787,115,2,1,1,3,69,N,"' + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A808,37,2,2,1,1,N,"'     + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A602,22,1,2,1,1,N,"'     + AllTrim(aDados[i,3]) +'"' + _sPl
		ElseIf i == 2 
			_cCmd += 'A541,171,2,3,1,1,N,"'    + 		 cDesc1 	  +'"' + _sPl
			_cCmd += 'A541,143,2,3,1,1,N,"'    + 		 cDesc2 	  +'"' + _sPl
			_cCmd += 'B496,113,2,1,1,3,69,N,"' + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A519,37,2,2,1,1,N,"'     + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A313,22,1,2,1,1,N,"'     + AllTrim(aDados[i,3]) +'"' + _sPl
		
		ElseIf i == 3
			_cCmd += 'A251,171,2,3,1,1,N,"'    + 		 cDesc1 	  +'"' + _sPl
			_cCmd += 'A251,143,2,3,1,1,N,"'    + 		 cDesc2 	  +'"' + _sPl
			_cCmd += 'B211,114,2,1,1,3,69,N,"' + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A230,37,2,2,1,1,N,"'     + AllTrim(aDados[i,1]) +'"' + _sPl
			_cCmd += 'A23,22,1,2,1,1,N,"'      + AllTrim(aDados[i,3]) +'"' + _sPl
		EndIf
			
	Next i
	
Return          

Static Function EtiqLaser(aDados)
	Local lAdjustToLegacy	:= .F.
	Local lDisableSetup  	:= .T.
	
	Local i		 := 0
	Local nFlags := 0
	
	Local cCodUser := RetCodUsr()
	
	// Código de barras
	Local cTypeBar := "CODE128"  // Tipo do código
	Local lCheck   := .T.	     // Calcula digito de controle
	
	Private oPrinter
	Private oSetup
	
	Private oFont07   
	Private oFont07N   
	Private oFont08    
	Private oFont08N  
	Private oFont09   
	Private oFont09N  
	Private oFont10    
	Private oFont10N   
	Private oFont11    
	Private oFont11N  
	Private oFont12   
	Private oFont12N   
	
	Private nLeft	:= 0
	Private nTop	:= 0
	Private nFoot	:= 0
	Private nRight	:= 0
	
	Private nAltLin	:= 074
	Private nLin	:= 045
	Private nColMarg:= 012
	
	Private cLocalImp := GetSrvProfString("ROOTPATH","") + "\SPOOL"
	// 1 - Letter   216mm x 279mm  637 x 823
	
	If !File("C:\Temp")
		MakeDir("C:\Temp")
	EndIf
	
	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEDESTINATION + PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE // + PD_DISABLEPREVIEW + 32 
	oSetup := FWPrintSetup():New(nFlags, "Separação de Pedidos")
	
	oSetup:SetPropert(PD_PRINTTYPE   , 2)  //SPOOL
	oSetup:SetPropert(PD_ORIENTATION , 1)  //SETPORTRAIT
	oSetup:SetPropert(PD_DESTINATION , 2)  //LOCAL
	
	oPrinter := FWMSPrinter():New("Etiquetas_" + cCodUser + ".rel" , 2 , lAdjustToLegacy, , lDisableSetup, , @oSetup, ,.F. , ,)// Ordem obrigátoria de configuração do relatório

	oFont07    := TFontEx():New(oPrinter,"Arial",07,07,.F.,.T.,.F.)
	oFont07N   := TFontEx():New(oPrinter,"Arial",07,07,.T.,.T.,.F.)
	oFont08    := TFontEx():New(oPrinter,"Arial",08,08,.F.,.T.,.F.)
	oFont08N   := TFontEx():New(oPrinter,"Arial",08,08,.T.,.T.,.F.)
	oFont09    := TFontEx():New(oPrinter,"Arial",09,09,.F.,.T.,.F.)
	oFont09N   := TFontEx():New(oPrinter,"Arial",09,09,.T.,.T.,.F.)
	oFont10    := TFontEx():New(oPrinter,"Arial",10,10,.F.,.T.,.F.)
	oFont10N   := TFontEx():New(oPrinter,"Arial",10,10,.T.,.T.,.F.)
	oFont11    := TFontEx():New(oPrinter,"Arial",11,11,.F.,.T.,.F.)
	oFont11N   := TFontEx():New(oPrinter,"Arial",11,11,.T.,.T.,.F.)
	oFont12    := TFontEx():New(oPrinter,"Arial",12,12,.F.,.T.,.F.)
	oFont12N   := TFontEx():New(oPrinter,"Arial",12,12,.T.,.T.,.F.)
	
	oSetup:Activate()
	
	oPrinter:SetResolution(72)
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize( 1 )
	
	oPrinter:StartPage()
	
	For nI := 1 to Len(aDados)
		
		If ((nI - 1) % 10 == 0) .And. nI <> 1
			oPrinter:EndPage()
			oPrinter:StartPage()
			
			nLin := 045
		EndIf
		
		For i := 1 to Len(aDados[nI])
		
			If i == 1
				oPrinter:Say( 	   nLin	+ 000, nColMarg + 005, SubStr(aDados[nI][i][2], 01, 32) , oFont11N:oFont, 180, CLR_BLACK, 0 )
				oPrinter:Code128C( nLin + 032, nColMarg + 035,AllTrim(aDados[nI][i][1]), 032 )
				//oPrinter:FWMsBar(cTypeBar, nLin + 020, 005, AllTrim(aDados[nI][i][1]), oPrinter,lCheck, CLR_BLACK, .T., 2.5, 1,.F., , , .T., 1, 1, .T.)
				oPrinter:Say( 	   nLin + 040, nColMarg + 058,        AllTrim(aDados[nI][i][1]) , oFont11N:oFont, 180, CLR_BLACK, 0 )
				
				oPrinter:Say( 	   nLin + 040, nColMarg + 180,        aDados[nI][i][3], 		   oFont08N:oFont, 080, CLR_BLACK,270)
			ElseIf i == 2
				oPrinter:Say( 	   nLin	+ 000, nColMarg + 205, SubStr(aDados[nI][i][2], 01, 32) , oFont11N:oFont, 180, CLR_BLACK, 0 )
				oPrinter:Code128C( nLin + 032, nColMarg + 235, AllTrim(aDados[nI][i][1]), 032 )
				oPrinter:Say(	   nLin + 040, nColMarg + 258,        AllTrim(aDados[nI][i][1]) ,  oFont11N:oFont, 180, CLR_BLACK, 0 )
				
				oPrinter:Say( 	   nLin + 040, nColMarg + 378,        aDados[nI][i][3], 		   oFont08N:oFont, 080, CLR_BLACK,270)
			ElseIf i == 3			
				oPrinter:Say(	   nLin	+ 000, nColMarg + 402, SubStr(aDados[nI][i][2], 01, 32) , oFont11N:oFont, 180, CLR_BLACK, 0 )
				oPrinter:Code128C( nLin + 032, nColMarg + 432, AllTrim(aDados[nI][i][1]), 032 )
				oPrinter:Say(	   nLin + 040, nColMarg + 455,        AllTrim(aDados[nI][i][1]) , oFont11N:oFont, 180, CLR_BLACK, 0 )
				
				oPrinter:Say( 	   nLin + 040, nColMarg + 568,        aDados[nI][i][3], 		   oFont08N:oFont, 080, CLR_BLACK,270)
			EndIf

		Next i
		
		nLin += nAltLin
		
	Next nI
	
	oPrinter:EndPage()

	oPrinter:Print()
	MS_FLUSH()
	
	oPrinter:ResetPrinter()
Return 