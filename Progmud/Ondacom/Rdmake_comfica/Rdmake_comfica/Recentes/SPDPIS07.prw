#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH" 
 

/*
/////////////////////////////////////////////////////////////////////////////
//Programa  |SPDPIS07  |Autor  |CLARICE|TRIYO        | Data |  29/05/2024  //
/////////////////////////////////////////////////////////////////////////////
//Desc.     | LEVAR CONTA CONTABIL PARA EFD CONTRIBUIÇÕES		           // 
/////////////////////////////////////////////////////////////////////////////
*/


User Function SPDPIS07()
ccFilial	:=	PARAMIXB[1]	//FT_FILIALLocal	
cTpMov		:=	PARAMIXB[2]	//FT_TIPOMOVLocal	
cSerie		:=	PARAMIXB[3]	//FT_SERIELocal	
cDoc		:=	PARAMIXB[4]	//FT_NFISCALLocal	
cClieFor	:=	PARAMIXB[5]	//FT_CLIEFORLocal	
cLoja		:=	PARAMIXB[6]	//FT_LOJALocal	
cItem		:=	PARAMIXB[7]	//FT_ITEMLocal	
cProd		:=	PARAMIXB[8]	//FT_PRODUTO	 	
cConta		:=	""
cConta	    :=	GetAdvFval("SFT","FT_CONTA",ccFilial+cTpMov+cSerie+cDoc+cClieFor+cLoja+cItem+cProd,1)

If EMPTY(cConta)
	cConta	:= GetAdvFval("SB1","B1_CONTA",xFilial("SB1")+cProd,1)
EndIf

Return cConta
