 #include "PROTHEUS.CH"
 #include "RWMAKE.CH"
 #include "TOPCONN.CH"
 #Include "AP5Mail.ch"
 #INCLUDE "TBICONN.CH"

User Function MTA450I()
// **** PONTO DE ENTRADA DA LIBERACAO DE CREDITO 
// **** CHAMADO APOS O BOTAO E APOS A GRAVACAO NO C9(itens deliberados do pedido)
//   Local _PrgChm := FunName()
//   Alert ('PE MTA450I - C5  Pedido:' + SC5->C5_NUM + 'C5_OK = ' + SC5->C5_OK + ' Chamado por ' + _PrgChm )   
//   Alert ('PE MTA450I - C5_OK = ' + SC5->C5_OK + ' C9_BLEST= ' +SC9->C9_BLEST + ' e C9_BLCRED= ' + SC9->C9_BLCRED + ' e C9_PEDIDO= ' + SC9->C9_PEDIDO)
//Local _PrgChm := FunName() 
//Local x:= 0
Local _UsrFin:=U_UsuDtHr()    
Local _ListPrcnm := ""
//  For x := 1 to Len(ProcName())
//        _ListPrcnm+="procname "+ str(x,2) + ProcName(x) + chr(13)+chr(10)  
//  Next x  
//MsgInfo("PONTO ENTRADA MTA450I - CHAMADO POR " + _PrgChm + chr(13)+chr(10) + "Rotinas : " + chr(13)+chr(10)+ _ListPrcnm ,"MTA450I") 
   if (!Empty(SC9->C9_BLCRED))    
     RECLOCK("SC5",.F.)
     C5_OK := "F "
     MSUNLOCK()
   elseif SC9->C9_BLCRED ='  '
     RECLOCK("SC5",.F.)
     C5_OK := "  "
     MSUNLOCK()
     RECLOCK("SC9",.F.)
     C9_USRFIN:= _UsrFin
     MSUNLOCK()
     RECLOCK("SC6",.F.)
     C6_USRFIN:=_UsrFin
     MSUNLOCK()
   endif
Return

