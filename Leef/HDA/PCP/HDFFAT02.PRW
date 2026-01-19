#INCLUDE "TOTVS.CH" 
#Include "Fileio.ch"
#Include "RWMAKE.ch"     
#INCLUDE "TBICONN.CH"
#include "topconn.ch"

USER FUNCTION HDFFAT02()
              
	
	If Alltrim(FunName()) == "MATA200"
		cPasta		:= 	ALLTRIM(SG1->G1_COD)
	Else
		cPasta		:= 	ALLTRIM(SC5->C5_NUM)
	endif
	//msgalert(cpasta)
	//cEmpenho 	:= 	cPasta +"\"+ALLTRIM(SCJ->CJ_EMPENHO)
	
	Winexec("NET USE Y: \\192.168.10.20\ERP_Client persistent:yes")
	
	IF EMPTY(cPasta)
		ALERT("Não será possível a criação da pasta pois o nome não está definido!")
	ELSE
		/*IF cEmpAnt == '01'
			cServi	:= "Y:\Licitacoes\TOTVS\Perfil\"
		ELSE
			cServi	:= "Y:\Licitacoes\TOTVS\FVR\"
		ENDIF                                            
			*/		
			cServi	:= "Y:\"
		MakeDir(cServi+cPasta)
		//MakeDir(cServi+cEmpenho)//pasta interna de empenho
	   //	Winexec("explorer " + servi + pasta +"\") - 20150401 - Abre pasta de empenho
	   Winexec('explorer "' + cServi + cPasta +'\"')
		
	ENDIF


RETURN  