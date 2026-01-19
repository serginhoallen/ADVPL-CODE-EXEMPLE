#INCLUDE "rwmake.ch"    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

// ################################################################################################################################//
// AUTOR 		|	Vanessa Limana																						 											 //
// DATA 		   |  12.09.2019																							  										   //
// FUNCAO		|	M030INC																																			//
// DESCRICAO	|	Ponto de entrada na inclusão do cadastro de clientes que irá incluir um novo item contabil automaticamente (CTD)//
//		  Chamado - 43541																												  								//
// ALTERACOES																											  												//
// data	|					//																																			//														                //
// ######################################################################################################################## 	   //

User Function M030INC()
   Local _cQuery   := ""
   Local _aArea    := GetArea()         
   Private cString := ""

   
   
  // RETURN

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Declaracao de Variaveis                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   //--SQL possivel de utilização para conversão de clientes atuais em ITEM

   _cQuery := " SELECT * "
   _cQuery += "   FROM "+RetSqlName("CTD") +" CTD "
   _cQuery += "   WHERE CTD.D_E_L_E_T_ = ' ' "   
   _cQuery += "   AND CTD.CTD_ITEM = '"+SA1->A1_COD+"'+'"+SA1->A1_LOJA+"'"
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRB",.T.,.T.)
  
   dbSelectArea("TRB")    
   	TRB->(DbGoTop())
        
   		If !TRB->(!Eof())
			DbSelectArea("CTD")   
			CTD->(DbSetOrder(1))
         CTD->(DbGoTop())

				   RecLock("CTD", .T.)
				   CTD->CTD_FILIAL := xFilial("CTD")            
				   CTD->CTD_ITEM := SA1->A1_COD + SA1->A1_LOJA	
				   CTD->CTD_DESC01 := SA1->A1_NOME
				   CTD->CTD_CLASSE    := '2'
				   CTD->CTD_NORMAL    := '2'
				   CTD->CTD_BLOQ    := '2
				   MsUnLock() // Confirma e finaliza a operação
				   RestArea(_aArea)
           
				   TRB->(Dbskip())
       
			EndIf
   
     
     TRB->(dbCloseArea())      
   DBCLOSEAREA()
   RESTAREA(_AAREA)

Return
