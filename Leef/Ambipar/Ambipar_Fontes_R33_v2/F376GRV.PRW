#Include 'Protheus.ch'

/*
* Funcao				: F376GRV 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 18/07/2016
* Descrição			: O ponto de entrada F376GRV será executado após a gravação de títulos de impostos já apurados na aglutinação de PIS/COFINS/CSLL.
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/                                                                                
USER FUNCTION F376GRV()     
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgCha  	:= NIL
	Local oTButton1 := NIL
	Local oFont		:= NIL
	Local cValor 	:= Space(13)
	Local nOp		:= 0  
    
	Define Dialog oDlgCha Title "Chamado" From 000,000 To 080,360 Pixel
		oSay1		:= 	TSay():Create(oDlgCha,{ || "Número do Chamado :" },08,05,,oFont,,,,.t.,Nil,)
		oTGet1 		:= 	TGet():New(05,60,bSetGet(cValor),oDlgCha,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
		oTButton1	:= 	TButton():New(25,135,"Ok",oDlgCha,{ || nOp := 1 , oDlgCha:End() },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgCha Centered
	
	If nOp == 1
		Reclock("SE2",.F.)		
			SE2->E2_ZZCHAMA := cValor 	  
		MsUnLock("SE2")
	EndIf         
RETURN()    