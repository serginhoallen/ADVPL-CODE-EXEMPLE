#include "rwmake.ch"
#include "protheus.ch"
#include "totvs.ch"

User Function ML_ZZU()

AxCadastro("ZZU","Percentual de Estoque por Grupo/Rota.")

Return


User Function ZZU_HIST()

If ZZU->ZZU_PERC <> M->ZZU_PERC 

	M->ZZU_PERCA  := ZZU->ZZU_PERCU
	M->ZZU_DATAM2 := ZZU->ZZU_DATAM1

	M->ZZU_PERCU  := ZZU->ZZU_PERC
	M->ZZU_DATAM1 := dDatabase	

EndIf

Return M->ZZU_PERC 
