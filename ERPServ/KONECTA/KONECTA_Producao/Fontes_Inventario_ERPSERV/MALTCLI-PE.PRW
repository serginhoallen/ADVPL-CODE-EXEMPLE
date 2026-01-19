#Include "Protheus.ch"
/*/ Ponto de entrada na ALTERACAO de Clientes - M030CLI()    
    Altera no Cadastro de Classe de Valor a Descricao do Cliente    
    
    EXCLUIDO ESSE PONTO DE ENTRADA POIS NA ALTERACAO DO CLIENTE COM A RAZAO SOCIAL DIFERENTE APRESENTA ERROR.LOG
    variable does not exist A1_CODMARC on AXALTERA(MATXATU.PRX) 26/02/2019 15:04:21
    Segundo a Totvs esse PE acessa fonte escrito em MVC
	https://centraldeatendimento.totvs.com/hc/pt-br/articles/360000146128-MP-ADVPL-Pontos-de-Entrada-MVC-MATA030-na-P12?source=search

Author 	Charbel
Data	22/06/2021
Versao	1.0
Projeto CAE
/*/
//-----------------------------------------------------------------------
User Function MALTCLI()

Local lRet := .T. 
 
U_CTBA01("SA1") 

Return lRet
