#Include 'Protheus.ch'

/*
* Funcao		: MT100GRV
* Autor			: DANIEL TORNISIELO - EXXEMPLO TI
* Data			: 08/04/2016
* Descrição		: Está localizado na função a103Grava responsável pela gravação da Nota Fiscal.  Executado antes de iniciar o processo de gravação / exclusão de Nota de Entrada.
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/ 
User Function MT100GRV()  // inclusão, exclusão e classificação
	Local lRet	:= .T.
	   
	If ( l103Class ) .And. AllTrim(FUNNAME()) != "CLASLOTE"
	
		//lRet := fChamado()

	EndIf
	

			
Return(lRet) 
