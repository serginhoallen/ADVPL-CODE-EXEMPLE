
//Ponto de entrada para adicionar opções no menu de cadastro de ordens de produção (MATA650)
user function MA650BUT()

//	Local aMenu := {} //parâmetro passado no execblock da rotina padrão
/*	//// Retirado em 26/05/2021 por Fabricio Cargnin - Rotina a ser usada para reatrabalho de materiais = VED789
	If paramixb != Nil .And. ValType(paramixb) == "A"
	
		//Verifica se já não está no menu
		If aScan(paramixb, {|arr| Upper(arr[1]) == "RETRABALHO" }) == 0
		
			AADD(aMenu, {"Retrabalho"		, "U_VED10A01", 0, 1})
			AADD(aMenu, {"Relatório"		, "U_VED10R01", 0, 2})
			//AADD(aMenu, {"Fechamento"		, "U_VED10A03", 0, 3})
			//AADD(aMenu, {"Estorno"			, "U_VED10A04", 0, 4})
			
			AADD(paramixb, {"Retrabalho", aMenu, 0,2})   
		
		EndIf                                            
		
		If aScan(paramixb, {|arr| Upper(arr[1]) == "REPROCESSO" }) == 0
			//Menu do reprocesso
						
			AADD(paramixb, {"Reprocesso", {{"Estorno", "U_VED10A04", 0, 1}}, 0,2})
		EndIf
		
	EndIf
*/ 

   aadd(paramIXB, {"Integrar O.P. Syneco", "U_650BUT01()", 0, 4})
Return paramixb

//Revisão 001 - FABRICIO E. RECHE 'Tirado estorno do retrabalho e ajustado o de reprocesso'


/*/{Protheus.doc} 650BUT01
Chamada da função para integrar com Syneco
@type function
@version  1.0
@author william.campana
@since 12/12/2024
/*/
user function 650BUT01()
   U_EPCP0004(SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN)
return

