#include 'totvs.ch'

/*/{Protheus.doc} MT010ALT
//TODO Ponto de entrada na rotina de cadastro de Produtos após alteração
@author Marcelo Alberto Lauschner 
@since 24/06/2018
@version 1.0
@return Nil 
@type User Function
/*/
User function MT010ALT()

	Local	aAreaOld	:= GetArea()
	
	// Efetua checagem no WMS - Spark 
	// 13/06/2020 - Marcelo Alberto Lauschner 
	sfMT010ALT()

	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfMT010ALT
Função para replicar dados do Produto para o WMS 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 13/06/2020
@return return_type, return_description
/*/
Static Function sfMT010ALT()


	Local	aAllFil	 	:= FWLoadSM0()
	Local	nX 		
	Local	cEmpBk		:= cEmpAnt
	Local	cFilBk		:= cFilAnt
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	nRecSm0		:= 0

	// Efetua chamada da Integração WMS Spark
	aAreaOld	:= GetArea()
	// Altera filial para replicação tem todas as filiais ativas, já queo cadastro de produtos é compartilhado
	For nX := 1 To Len(aAllFil)
		// MsgAlert(Alltrim(aAllFil[nX][SM0_CODFIL]) ,"sm0_codfil")
		If aAllFil[nX][SM0_EMPRESA] == cEmpAnt .And. Alltrim(aAllFil[nX][SM0_CODFIL])  $ cFilExeWms  
			cFilAnt	:= aAllFil[nX][SM0_CODFIL]
			U_AGWMSA02()		
		Endif
	Next nX 

	// Restaura Filial 
	cFilAnt	:= cFilBk
	
	RestArea(aAreaOld)

Return 
