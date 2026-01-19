#INCLUDE "rwmake.ch"    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/**
   Ponto de Entrada após a inclusão de Fornecedor utilizado para cadastrar o Item Contábil
*/
User Function M020INC()
   Local _cQuery   := ""
   Local _aArea    := GetArea()         
   Private cString := ""

   _cQuery := " SELECT * "
   _cQuery += "   FROM "+RetSqlName("CTD") +" CTD "
   _cQuery += "   WHERE CTD.D_E_L_E_T_ = ' ' "   
   _cQuery += "   AND CTD.CTD_ITEM = 'F"+ AllTrim(SA2->A2_COD) + "'+'" + AllTrim(SA2->A2_LOJA) + "'"
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRB",.T.,.T.)
  
   dbSelectArea("TRB")    
   	TRB->(DbGoTop())
        
   	If !TRB->(!Eof())
			DbSelectArea("CTD")   
			CTD->(DbSetOrder(1))
         CTD->(DbGoTop())

			RecLock("CTD", .T.)
			CTD->CTD_FILIAL := xFilial("CTD")            
			CTD->CTD_ITEM := "F" + AllTrim(SA2->A2_COD) + AllTrim(SA2->A2_LOJA)
			CTD->CTD_DESC01 := SA2->A2_NOME
			CTD->CTD_CLASSE    := '2'
			CTD->CTD_NORMAL    := '2'
			CTD->CTD_BLOQ    := '2
			MsUnLock() // Confirma e finaliza a operação
			RestArea(_aArea)
           
			TRB->(Dbskip()) 
		EndIf
      TRB->(dbCloseArea())      
      DBCloseArea()
      RestArea(_aArea)
Return
