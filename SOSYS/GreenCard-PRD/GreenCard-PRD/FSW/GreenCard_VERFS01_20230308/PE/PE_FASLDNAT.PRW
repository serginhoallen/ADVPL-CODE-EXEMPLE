#Include "Totvs.ch"

/*/{Protheus.doc} FASLDNAT

Ponto de entrada para intervir sobre os movimentos que irão 
atualizar o fluxo de caixa por natureza financeira.

@author 	Ronaldo Dantas
@since 		08/11/2021
@version	1.0
@return 	lRet    , logico    , verdadeiro permite a atualização
/*/
User Function FASLDNAT()

    //Declarando variáveis
    Local lRet  := SuperGetMv("FS_L010031", .F., .F.)

Return(lRet)
