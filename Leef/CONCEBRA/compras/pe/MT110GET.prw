#INCLUDE "PROTHEUS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110GET  ¦ Autor ¦ 			      ¦ Data ¦ 2018/08/03 	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦Se encontra dentro das rotinas que montam as dialog das    ¦¦¦
¦¦¦solicitações de compras antes  da montagem dos gets da tela. É  		  ¦¦¦
¦¦¦ utilizado para alterar as coordenadas do array aPosObj para 		  ¦¦¦
¦¦¦redimensionar a dialog.												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦MT110GET  ¦  Altera as coordenadas de Array e redimensiona a dialog 	  ¦¦¦
¦¦¦( < PARAMIXB1> , < PARAMIXB2> ) --> aRet 		  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT110GET
	Local aRet:= PARAMIXB[1] //	Array com as coordenadas utilizadas na montagem da dialog da solicitações de compras
	local lSCEme := getmv("MV_XSCEME",,.F.)
	
	if lSCEme
		aRet[1,3] := 77 //Abaixo a linha do cabecalho
		aRet[2,1] := 80 //Abaixo o comeco do browser
	endif
Return(aRet) 