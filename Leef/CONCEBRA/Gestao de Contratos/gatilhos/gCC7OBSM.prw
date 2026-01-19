#include "Protheus.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gCC7OBSM  ¦ Autor Eduardo Sousa¦    ¦ Data ¦ 2018/08/08	  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ gatilho do campo C7_OBSM para preencher o campo observação ¦¦¦
¦¦¦durante execucao automatica L120Auto de pedido no           			  ¦¦¦
¦¦¦encerremanto	da medição												  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: C7_OBS														  ¦¦¦
¦¦¦Contra Dominio: C7_OBS										  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function gCC7OBSM()
	local gCC7Obsm := ""
	Local nPosMIt := 0
	Local nPosCtr := 0
	Local nPosRev := 0
	Local nPosMdc := 0
	Local nPosObs := 0
	Local aCNDarea := GetArea("CND")
	Local aArea := GetArea()
	
	if  l120auto
		nPosCtr := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "CONTRA"})
		nPosRev := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "REV"})
		nPosNPl := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "NUMPLA"})
		nPosMdc := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "NUMMED"})
		nPosMIt := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "C7_ITEMED"})
		nPosObs := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "C7_OBSM"})
		
		DbSelectArea("CND")
		CND->(DbSetOrder(1))//CND_FILIAL, CND_CONTRA, CND_REVISA, CND_NUMERO, CND_NUMMED
		
		
		if CND->(DbSeek(xFilial("CND") +aAutoItens[n][nPosCtr][2] + aAutoItens[n][nPosRev][2] + aAutoItens[n][nPosNpl][2] + aAutoItens[n][nPosMdc][2]))
			gObs := CND->CND_OBS
		endif
	endif
	
	restArea(aCNDArea)
	restArea(aArea)
return gObs