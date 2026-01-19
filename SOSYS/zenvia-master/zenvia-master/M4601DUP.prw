#INCLUDE "TOTVS.CH"

// Luciano Souza - 19/01/17 - 15:45
// Pelo padrão deveria de já funcionar, mas não esta, entao pra resolver por enquanto até porque estamos muito desatualizados
User Function M4601DUP()
Local cParcela := PARAMIXB[1] // Atualiza o E1_PARCELA quando prepara o Documento de Saída
    
	QOut( "Parametro vindo do PE,  que era pra ser o  MV_1DUP : " + cParcela )
	cParcela := GetMV( "MV_1DUP" )              
	QOut( "Parametro buscado via GetMV( MV_1DUP ) : " + cParcela )
	
Return cParcela                  

