// Programa:   UTC_PE_GPEM040.PRW
// Autor:      Paulo Roberto Soares	
// Data:       07/10/2019
// Descricao:  Utilitario para salvar e restaurar variaveis de ambiente. Util para casos onde
//             sao abertos um getdados sobre outro, etc.
// Utilizacao: O ponto de entrada deve retornar um valor lógico. Se retornar .T., 
// a rotina prossegue com o cálculo e, se retornar .F., 
// não realiza o cálculo.
// Chamado:ENC: Eliana Pereira Wagner abriu o chamado #6768: Lembrete





#INCLUDE 'PROTHEUS.CH'
User Function GPM040CO()

	Local aArea := GetArea()
	Local lRet 	:= .T.
	If SRA->RA_DTEFRET ='' .OR. SRA->RA_DTEFRNT=''
	
    MSGALERT( "ATENÇÃO O FUNCIONÁRIO " + SRA->RA_NOME + " FOI REINTEGRADO VERIRIFICAR VERBAS JÁ PAGAS ANTERIORMENTE.", "FUNCIONÁRIO REINTREGRADO" )

	EndIf
	RestArea(aArea)
Return (lRet)

