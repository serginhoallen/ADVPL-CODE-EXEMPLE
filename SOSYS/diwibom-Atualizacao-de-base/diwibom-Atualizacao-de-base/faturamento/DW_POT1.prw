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

User Function DW_POT1()
	_cPot1 := alltrim(M->A1_KPOTEN1)
	_cCodCan := alltrim(M->A1_CODCAN)
	_Ret := ' '
	
	If _cPot1 <> ''
		Return _cPot1
	EndIf   
	If _cCodCan = 'B3' .or. _cCodCan =  'B4'
		_Ret := 'CN'
	Elseif _cCodCan = 'B2' .or. _cCodCan =  'B6'
		_Ret := ' '
	Endif
	
Return _Ret