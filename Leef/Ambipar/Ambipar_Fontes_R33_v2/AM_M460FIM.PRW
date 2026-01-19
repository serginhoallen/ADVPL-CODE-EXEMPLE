#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"

//******************************************************************************
//+----------------------------------------------------------------------------+
//| Função | M460FIM   | Autor | Vagner Azanha     | Data | 20/08/2020          |
//+----------------------------------------------------------------------------+
//| Descr. | Buscar valor liquido e vencto titulo para preencher na MSG        |
//+----------------------------------------------------------------------------+
//| Uso    |   AMBIPAR                                                   |
//+----------------------------------------------------------------------------+
//*****************************************************************************
User Function M460FIM()
   Local _aArea    := GetArea()
   Local _cQry 
   Local _nValLiq  := 0
   Local cNumDoc   := SF2->F2_DOC
   Local cSerie    := SF2->F2_SERIE
   Local cCli      := SF2->F2_CLIENTE
   Local cLOja     := SF2->F2_LOJA
   Local _cPrefixo := SF2->F2_PREFIXO
   Local _cNumTit  := SF2->F2_DUPL
   Local _cMsgNf   := ""   
   Local _cMsgVal  := ""
   Local _cNumPed 
   Local _nValIss := 0
   
   _cQry:="SELECT *  FROM "+RetSqlName("SD2")+ " SD2 "+chr(10)+chr(13)
   _cQry+="WHERE SD2.D2_DOC='"+cNumDoc+"' AND SD2.D2_SERIE='"+cSerie+"' AND SD2.D2_CLIENTE='"+cCli+"' AND SD2.D2_LOJA='"+cLoja+"' AND SD2.D_E_L_E_T_=' ' "+chr(10)+chr(13)

   TcQuery _cQry New Alias "TMPNF"

   TMPNF->(dbgotop())
   _cNumPed := TMPNF->D2_PEDIDO
  
   TMPNF->(dbclosearea())
   SC5->(dbsetorder(1))
   SC5->(dbseek(xFilial("SC5")+_cNumPed))

   if !empty(SC5->C5_MDCONTR)

      if SC5->C5_INCISS == "S" // ISS incluido no valor
         
         if SC5->C5_RECISS=="1" // recolhe ISS
           _nValIss := SF2->F2_VALISS
         else
          _nValIss := 0
         endif

      endif   
   
      // EOB - inclusão da mensagem padrão
   _cMsgNf := alltrim(STRTRAN(SC5->C5_MENNOT2,CHR(13)+CHR(10), ''))
     
     /* *****************************************************************
       // _cMsgNf := alltrim(STRTRAN(SC5->C5_MENNOTA,CHR(13)+CHR(10), '')) 
         ALTERADO POR EDUARDO DAVID 09/04/2021- OS DADOS ORIUNDOS DOS CONTRATOS
         SÃO GRAVADOS NA C5_MENNOT2 E POSTERIORMENTE REGRAVADOS. 
     ********************************************************************/

      If !EMPTY(SC5->C5_MENPAD) 
      	 _cMenPad := STRTRAN(Formula(SC5->C5_MENPAD),CHR(13)+CHR(10), '')
         _cmsgNf += " "+Alltrim(_cMenPad)
      EndIf

      _nValLiq := SF2->F2_VALBRUT-;
              (SF2->F2_VALIRRF   +;
               SF2->F2_VALPIS    +;
               SF2->F2_VALCOFI   +;
               SF2->F2_VALCSLL   +;
               _nValIss )
          
     _cMsgVal:=" VALOR:R$ "
     _cMsgVal+=transform(_nValLiq,'999,999,999.99')
     _cMsgVal+=" - VENCIMENTO - " 
     
     _cMsgNf+=_cMsgVal

     SE1->(dbsetorder(1))
     if SE1->(dbseek(xFILIAL("SE1")+_cPrefixo+_cNumTit))
        _cMsgNf+=dtoc(SE1->E1_VENCTO)
     endif

     // Grava Msg no Pedido de Vendas
     SC5->(RecLock("SC5",.F.))
     SC5->C5_MENNOTA := _cMsgNf
     SC5->C5_MENNOT2 := _cMsgNf
     SC5->(MsUnlock())

     // Grava Msg na NF
     SF2->(RecLock("SF2",.F.))
     SF2->F2_MENNOTA := _cMsgNf
     SF2->(MsUnlock())

   endif

RestArea(_aArea)

return nil
