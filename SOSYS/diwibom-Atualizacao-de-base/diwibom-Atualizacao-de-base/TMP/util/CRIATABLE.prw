#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

User Function CRIATABLE()

AxCadastro( "Z01","CRIA TABELA ", "U_TESTE", "U_TESTE2")

Return 


//Criar tabela, só trocar nome no fonte abaixo
user function APPAUX01()
	
	PREPARE ENVIRONMENT EMPRESA "03" FILIAL "00"	
        //Bloqueia alterações no Dicionário
        __SetX31Mode(.F.)
         
        //Se a tabela tiver aberta nessa seção, fecha
        ("C70")->(DbCloseArea())
             
        //Atualiza o Dicionário
        X31UpdTable("C70")
         
        //Se houve Erro na Rotina
        If __GetX31Error()
            cMsgAux := __GetX31Trace()
        EndIf                                                        
         
        //Abrindo a tabela para criar dados no sql
        DbSelectArea("C70")
         
        //Desbloqueando alterações no dicionário
        __SetX31Mode(.T.)
	
	RESET ENVIRONMENT
	
Return 

//AxCadastro( "Z01","CRIA TABELA ", "U_TESTE", "U_TESTE2")

//Return 
