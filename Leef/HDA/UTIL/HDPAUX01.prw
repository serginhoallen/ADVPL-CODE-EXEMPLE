#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function HDPAUX01()
	
/*	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "0101"	
        //Bloqueia alterações no Dicionário
        __SetX31Mode(.F.)
         
        //Se a tabela tiver aberta nessa seção, fecha
        ("CL2")->(DbCloseArea())
             
        //Atualiza o Dicionário
        X31UpdTable("CL2")
         
        //Se houve Erro na Rotina
        If __GetX31Error()
            cMsgAux := __GetX31Trace()
        EndIf                                                        
         
        //Abrindo a tabela para criar dados no sql
        DbSelectArea("CL2")
         
        //Desbloqueando alterações no dicionário
        __SetX31Mode(.T.)
	
	RESET ENVIRONMENT
	*/
Return 