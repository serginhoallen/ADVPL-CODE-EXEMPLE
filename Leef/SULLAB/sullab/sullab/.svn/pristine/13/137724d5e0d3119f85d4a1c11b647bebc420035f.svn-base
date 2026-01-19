#Include 'Protheus.ch'

/*/{Protheus.doc} AT470GRV
Executado depois da gravação da requisição.Objetivos:Executar processamentos diversos.
@type function
@author Mauro - Solutio
@since 07/02/2019
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function AT470GRV()

	Local cquery := ''

	// Passa conteúdo do campo ABF_OBS (personalizado, mesma configuração do SCP), para o campo CP_OBS.
	cQuery := " UPDATE "+ RETSQLNAME("SCP") +" "
	cQuery += " SET CP_OBS = '"+ Alltrim(ABF->ABF_OBS)  +"' "
	cQuery += " WHERE D_E_L_E_T_ <> '*' "
	cQuery += " AND CP_NUMOS = '"+ (Alltrim(ABF->ABF_NUMOS) + Alltrim(ABF->ABF_ITEMOS))  +"' "
	cQuery += " AND CP_SEQRC = '"+ ABF->ABF_SEQRC +"' "
	TCSQLEXEC(cQuery)

	cquery := ''

Return()