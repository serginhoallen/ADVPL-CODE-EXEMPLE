#Include "Totvs.ch"

/*/{Protheus.doc} F040TRVSA1

O ponto de entrada F040TRVSA1 permite travar ou destravar os 
registros da Tabela de Cliente - SA1, na rotina Clientes - MATA030. 
Essa ação é possível mesmo se os registros estiverem sendo utilizados por uma thread.

@author 	Ronaldo Dantas
@since 		08/11/2021
@version	1.0
@return 	lRet    , logico    , verdadeiro permite a atualização
/*/
User Function F040TRVSA1()

    //Declarando variável
    Local lRet  := SuperGetMv("FS_L010031", .F., .F.)

Return (lRet)    
