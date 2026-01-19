#Include "Rwmake.ch"

 /*--------------------------------------------------------------------------------------------------------------*
 | P.E.:  MTA120G2                                                                                              |
 | Desenv: Henrique Martins - 17/08/22                                                                          |
 | Desc:  Ponto de Entrada para adicionar campos no cabeçalho do pedido de compra                               |
 | Link:  http://tdn.totvs.com/display/public/mp/MTA120G2                                                       |
 *--------------------------------------------------------------------------------------------------------------*/

User Function MTA120G2()

Local _aArea := GetArea()

cXTel := SC7->C7_XTEL

//Atualiza Nome Fantazia do Fornecedor
 
   While !RecLock("SC7",.F.)
   EndDo
   SC7->C7_XTEL    := cXTel
   SC7->C7_XEMAIL  := cXEmail
   SC7->C7_XENDENT := cXEndEnt
   SC7->C7_XVENC01 := cXVenc1
   SC7->C7_XVENC02 := cXVenc2
   SC7->C7_XVENC03 := cXVenc3 

   IF !EMPTY(SC7->C7_XUSERO)
      SC7->C7_USER    := SC7->C7_XUSERO
      SC7->C7_XNOMEUS := AllTrim(USRRETNAME(SC7->C7_XUSERO))
   Endif

   If INCLUI
      If __CUSERID == "000364"
          SC7->C7_USER    := SC7->C7_XUSERO
          SC7->C7_XNOMEUS := USRRETNAME(SC7->C7_XUSERO)
      Else
         SC7->C7_USER    := __CUSERID 
         SC7->C7_XNOMEUS := USRRETNAME(__CUSERID)
         If EMPTY(SC7->C7_XUSERO)
            SC7->C7_XNOMEUS := AllTrim(USRRETNAME(__CUSERID))
            SC7->C7_XUSERO  := __CUSERID
         EndIf
      EndIf
   Else
       If EMPTY(SC7->C7_XUSERO)
         SC7->C7_XNOMEUS := AllTrim(USRRETNAME(__CUSERID))
         SC7->C7_XUSERO  := __CUSERID
      EndIf
   ENDIF
 
   SC7->(MsUnLock())
 


/////////////////////////////////////

 //////////////////////////////////////////

/*
If ALTERA

    wRec:=SC7->(RECNO())

    Begin Transaction 
      
        //Monta o Update
        cQryUpd = " UPDATE " + RetSqlName("SC7") + " "
        cQryUpd += " SET   " 
        cQryUpd += " C7_XTEL    = '" +  cXTel    + "' , "   
        cQryUpd += " C7_XEMAIL  = '" +  cXEmail  + "' , "  
        cQryUpd += " C7_XENDENT = '" +  cXEndEnt + "' , "  
        cQryUpd += " C7_XVENC01 = '" +  cXVenc1  + "' , "  
        cQryUpd += " C7_XVENC02 = '" +  cXVenc2  + "' , "  
        cQryUpd += " C7_XVENC03 = '" +  cXVenc3  + "' , "  
        cQryUpd += " C7_XNOMEUS = '" +  USRRETNAME(__CUSERID)   + "' "  
	    cQryUpd += " WHERE " 
        cQryUpd += " R_E_C_N_O_ = " + allTrim(str(wRec) ) 

  
        //Tenta executar o update
        nErro := TcSqlExec(cQryUpd)
      
        //Se houve erro, mostra a mensagem e cancela a transa?
        If nErro != 0 
           DisarmTransaction()
        EndIf
    End Transaction

Endif    
*/


////////////////////////////////////

RestArea(_aArea)

Return
