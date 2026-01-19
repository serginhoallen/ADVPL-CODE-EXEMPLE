#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} TM850BUT
Ponto de entrada para inserir botões na seleção de documentos da fatura manual

@type		function
@author		Experfite
@since 		02/05/14

@obs		Atualização 2021.05.06. Eurai Rapelli - #68932 - #68912 - Ajuste para atualizar campo moeda TMS
/*/
User Function TM850BUT()
Local aBut := PARAMIXB[1]

If DT6->(FieldPos("DT6_TXMOED")) > 0
	AAdd(aBut, {"PESQUISA"	 ,{|| U_AMTMSA01(oLbxDocto) }, "*Alterar " + RetTitle("DT6_TXMOED") , "Alterar " + RetTitle("DT6_TXMOED") } ) 
EndIf

Return( aBut )
