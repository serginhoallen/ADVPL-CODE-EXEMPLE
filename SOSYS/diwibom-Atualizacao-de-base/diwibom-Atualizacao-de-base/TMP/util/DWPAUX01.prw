#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function DWPAUX01()
	
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"	
        //Bloqueia alterações no Dicionário
        __SetX31Mode(.F.)
         
        //Se a tabela tiver aberta nessa seção, fecha
        ("SA1")->(DbCloseArea())
             
        //Atualiza o Dicionário
        X31UpdTable("SA1")
         
        //Se houve Erro na Rotina
        If __GetX31Error()
            cMsgAux := __GetX31Trace()
        EndIf                                                        
         
        //Abrindo a tabela para criar dados no sql
        DbSelectArea("SA1")
         
        //Desbloqueando alterações no dicionário
        __SetX31Mode(.T.)
	
	RESET ENVIRONMENT
	
Return 