#Include 'Protheus.ch'
/*/{Protheus.doc} A410CONS
Inclui botoes na Enchoice da MATA410
@type function
@author Claudio Henrique Ferreira
@since 31/01/2017
@version 1.0
/*/

User Function A410CONS()
Local aBotao := {}
Local nEmpBn 	:= A410CtEmpBN()
	If (nEmpBn != 0) 
		AADD( aBotao, { "", {|| U_FB908FAT() }, "#Benf. HDA" } )
		aadd(aBotao,{ "", {|| U_HDFFAT02() }, "#Documentos" } )  //20190312
	endif
     
Return( aBotao )