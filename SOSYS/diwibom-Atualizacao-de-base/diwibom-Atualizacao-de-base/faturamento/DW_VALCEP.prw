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
*** Descrição : Gatilho para validar campo A1_CEP
*****************************************************************************************************  */

User Function DW_VALCEP
     _cCEP := alltrim(M->A1_CEP) 
     
   If Len(_cCEP) < 8
   	MsgAlert("CEP inválido, favor verificar.")
   	_Ret := ''
   Else 
		_Ret := _cCEP
	Endif
	
Return _Ret