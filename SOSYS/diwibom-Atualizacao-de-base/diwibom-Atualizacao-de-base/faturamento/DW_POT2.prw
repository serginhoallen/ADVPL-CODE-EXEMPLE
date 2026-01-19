#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH" 
#INCLUDE "TOPCONN.CH"
/* ***************************************************************************************************
*** Modulo :  -
*** FonteBase  : - 
*** Autor FonteBase: -  
*** -------------------------------------------------------------------------------------------------
*** Data : 05/02/2014
*** Autor: Bruno Silva 
*** Descrição : Gatilho para campo A1_CODCAN - Preenche o campo A1_KPOTEN1 conforme escolha
*****************************************************************************************************  */

User Function DW_POT2()
	_cPot2 := alltrim(M->A1_KPOTEN2)
	_cCodCan := alltrim(M->A1_CODCAN)
	_Ret := ' '
	
	If _cPot2 <> ''
		Return _cPot2
	EndIf   
	If _cCodCan = 'B3' .or. _cCodCan =  'B4'
		_Ret := ' '
	Elseif _cCodCan = 'B2' .or. _cCodCan =  'B6'
		_Ret := 'CN'
	Endif
Return _Ret