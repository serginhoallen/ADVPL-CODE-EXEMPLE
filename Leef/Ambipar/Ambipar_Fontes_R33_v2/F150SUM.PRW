#include "totvs.ch"

/*/{Protheus.doc} F150SUM
Descricao ³O ponto de entrada F150SUM sera utilizado para agregar 
valores especificos nas variaveis nSomaValor e nSomaVlLote. Necessita
de um valor como retorno(nValor). 
	
@author 	Cleverson Moraes 
@since 		06/09/2021

@param 		oBolObj, BoletosProtheus, Objeto de Geração de Boletos
@param 		cDirPdf, String, Diretório para geração dos PDFs

@return		Valor específico 
/*/

User Function F150SUM
	Local aArea := GetARea()
	Local aSE1  := SE1->(GetArea())
	Local cChave := SE1->(xFilial("SE1")+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
    Local nSaldo  := 0

	While SE1->(!Eof().and.SE1->(xFilial("SE1")+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)==cChave)
        nSaldo :=  SE1->E1_SALDO - (SE1->E1_IRRF + SE1->E1_INSS)

		SE1->(DbSkip())
	End
	SE1->(RestArea(aSE1))
	RestArea(aArea)
Return nSaldo
