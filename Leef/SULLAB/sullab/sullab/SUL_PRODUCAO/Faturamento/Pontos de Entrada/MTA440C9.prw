 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"
 #define ENTER Chr(13)+Chr(10)

User Function MTA440C9()
//**********************************************************************
//*  PROGRAMAS: MATA440 - LIBERACAO DE PEDIDOS  
//*             MATA455 - LIBERACAO ESTOQUE - EMBARQUE
//*             MATA410 - MANUTENCAO DO PEDIDO
//*
//*
//***********************************************************************
 Local _PrgChm := FunName() 
 Local aAreaSC9 := SC9->(GetArea())
 Local _parcial := .F.
 Local x := 0
 Local _ListPrcnm := ""
 _carea := Getarea()

  //For x := 1 to Len(ProcName())
  //      _ListPrcnm+="procname "+ str(x,2) + ProcName(x) + chr(13)+chr(10)  
  //Next x  
  //MsgInfo("PONTO ENTRADA MTA440C9 - CHAMADO POR " + _PrgChm + chr(13)+chr(10) + "Rotinas : " + chr(13)+chr(10)+ _ListPrcnm ,"MTA440C9 - C5/C6/C9") 
 _NUM := SC9->C9_PEDIDO
 _BLQEST := SC9->C9_BLEST
 _BLQCRE := SC9->C9_BLCRED
 if SC9->C9_BLEST == '  '
    _parcial := .T.
 endif 
 DbSelectArea("SC6")
 DbSetOrder(1)
 If DbSeek(xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM + SC9->C9_PRODUTO)
      RECLOCK("SC9",.F.)
      C9_PRIORI := SC6->C6_PRIORI
      if _PrgChm = "MATA440" 
  //      MsgInfo("PONTO ENTRADA MTA440C9 C9 - MATA440 - LIB.PED ","MTA440C9 - C5/C6/C9") 
        C9_USRLIB := U_UsuDtHr()
      endif
      if _PrgChm = "MATA455" 
    //    MsgInfo("PONTO ENTRADA MTA440C9 C9 - MATA455 - LIB.EST ","MTA440C9 - C5/C6/C9") 
        C9_USRLIB := SC6->C6_USRLIB
        C9_USRFIN := SC6->C6_USRFIN
        C9_USREMB := U_UsuDtHr()
      endif
      MSUNLOCK()
      if _PrgChm = "MATA440" 
 //         MsgInfo("PONTO ENTRADA MTA440C9 C5 OK=' ' e C6 usuario  - MATA440 - LIB.PED ","MTA440C9 - C5/C6/C9") 
          RECLOCK("SC5",.F.)
          //MsgInfo("TROCANDO C5_OK  para ' ' VIA MATA455","MTA440C9 - C5") 
          C5_OK := "  "
          MSUNLOCK()
          RECLOCK("SC6",.F.)     
          C6_USRLIB := U_UsuDtHr()
          MSUNLOCK()
      endif
      if _PrgChm = "MATA455" 
    //     MsgInfo("FASE1 - _BLQEST - MTA440C9 - Chamada por :" + _PrgChm  + chr(13) + chr(10) + " GRV C5_OK num = "+SC5->C5_NUM,"MTA440C9 - C5")
        if _BLQEST == '  '   // ESTOQUE
//           MsgInfo("BLQEST = ' ' MTA440C9 - Chamada por :" + _PrgChm  + chr(13) + chr(10) + " GRV C5_OK num="+SC5->C5_NUM,"MTA440C9 - C5") 
//           DbSelectArea("SC5")
//           DbSetOrder(1)           
//           DbSeek(xFilial("SC5") + _NUM)
           if RECLOCK("SC5",.F.)
//              MsgInfo("TROCANDO C5_OK para 'P ' VIA MATA455","MTA440C9 - C5") 
              SC5->C5_OK := "P "
              MSUNLOCK()
           else
//              MsgInfo("ERRO NO RLOCK","C5")
           endif
 //          DbSelectArea("SC6")
        endif   
      endif  
 endif                                 
 
 if _BLQCRE == '01' .or. _BLQCRE == '04'  // ESTOQUE
   RECLOCK("SC5",.F.)
   SC5->C5_OK := "F "
   MSUNLOCK()
 endif 

Return
