/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ FA750BRW  ¦ Autor ¦ 			      ¦ Data ¦ 2019/06/21	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦O ponto de entrada FA750BRW foi desenvolvido para adicionar ¦¦¦ 
¦¦¦itens no menu da mBrowse. Retorna array com as opções e manda como 	  ¦¦¦
¦¦¦parâmetro o array com as opções padrão.								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"

User function FA750BRW
	local aRet := {}
	aAdd(aRet,{"Excluir Vinculo PA-PC","U_fQbrFIE()",0,4})
return aRet