//Bibliotecas
#Include "Totvs.ch"
/*/{Protheus.doc} F470ALLF
Define o filtro de filial no FINR470 (Extrato Bancário)
@author Paulo
@since 11/01/2022
@version 1.0
@return lRet, .T. se for para trazer dados de todas as filiais e .F. se filtrar apenas a filial corrente
@type function
@see https://tdn.totvs.com/pages/releaseview.action?pageId=6071573
/*/
 
User Function F470ALLF()
    Local aArea := GetArea()
    Local lRet  := 	 FWAlertNoYes("Deseja ver lançamento de todas as filiais?", "F470ALLF")
    RestArea(aArea)
Return lRet
