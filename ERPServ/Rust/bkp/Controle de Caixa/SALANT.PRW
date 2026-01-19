
Static Function _fSALANT()

If _cGrpAnt <> SZD->ZD_GRUPO

   _lFist == .T.
   
EndIf

_cGrpAnt := SZD->ZD_GRUPO
_cCtaAnt := SZD->ZD_CONTA
_cSubAnt := SZD->ZD_SBCONTA
_dAnt    := (mv_par07 - 1)
_nSlAnt  := 0
_nTotGrp := 0

DbSelectArea("SZE")
DbSetOrder(2)
DbGotop()

If _lFist == .T.

   Do While !eof()
   
      _nSlAnt := 0

      If !(Dtos(SZE->ZE_DATA) <= Dtos(_dAnt))
         DbSelectArea("SZE")
         DbSkip()
         Loop
      EndIF

      Do While (SZE->ZE_GRUPO == _cGrpAnt) .and. Dtos(SZE->ZE_DATA) <= Dtos(_dAnt).and.;
                !Eof()
                /*
                .and. SZE->ZE_CONTA == _cCtaAnt .and. ;
                SZE->ZE_SBCONTA == _cSubAnt .and. Dtos(SZE->ZE_DATA) <= Dtos(_dAnt).and.;
                !Eof()
                */
         _nSlAnt := SZE->ZE_SALATU
         DbSelectArea("SZE")
         DbSkip()
         Loop
      EndDo

      If (_lGrupo == .T. .and. _lConta == .F. .and. _lSub == .F.)
          _nTotGrp := _nTotGrp + _nSlAnt
      EndIf

      DbSkip()

   EndDo

   If RecLock("TRB1",.t.)
      TRB1->GRUPO   := SZD->ZD_GRUPO
      TRB1->CONTA   := SZD->ZD_CONTA
      TRB1->SBCONTA := SZD->ZD_SBCONTA
      TRB1->ENTRADA := 0
      TRB1->SAIDA   := 0
      TRB1->SALDO   := _nTotGrp
      TRB1->DTMOV   := _dAnt
      TRB1->HISTORI := "SALDO ANTERIOR"
      MsUnLock()
   EndIF

   _lFirt := .F.
   
Endif

Return















   ElseIf (_lGrupo == .T. .and. _lConta == .T. .and. _lSub == .F.)
      If SZD->ZD_GRUPO == _cGrpAnt .and. SZD->ZD_CONTA == _cCtaAnt 
         _cGrpAnt := SZD->ZD_GRUPO
         _cCtaAnt := SZD->ZD_CONTA
         _vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
         _vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
      Else
         If !(_vEnt == 0 .and. _vSaida == 0)
            _fGrava()
         EndIf
         _vTotEnt := _vTotEnt + _vEnt
         _vTotSai := _vTotSai + _vSaida
         _cGrpAnt := SZD->ZD_GRUPO
         _cCtaAnt := SZD->ZD_CONTA
         _vEnt    := 0
         _vSaida  := 0
         _vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
         _vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
      EndIf
   ElseIf (_lGrupo == .T. .and. _lConta == .T. .and. _lSub == .T.)
      If SZD->ZD_GRUPO == _cGrpAnt .and. SZD->ZD_CONTA == _cCtaAnt .and. SZD->ZD_SBCONTA == _cSubAnt
         _cGrpAnt := SZD->ZD_GRUPO
         _cCtaAnt := SZD->ZD_CONTA
         _cSubAnt := SZD->ZD_SBCONTA
         _vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
         _vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
      Else
         If !(_vEnt == 0 .and. _vSaida == 0)
            _fGrava()
         EndIf
         _vTotEnt := _vTotEnt + _vEnt
         _vTotSai := _vTotSai + _vSaida
         _cGrpAnt := SZD->ZD_GRUPO
         _cCtaAnt := SZD->ZD_CONTA
         _cSubAnt := SZD->ZD_SBCONTA
         _vEnt    := 0
         _vSaida  := 0
         _vEnt    := _vEnt + (iif(SZD->ZD_TIPOMOV == "E",SZD->ZD_VALOR,0))
         _vSaida  := _vSaida + (iif(SZD->ZD_TIPOMOV == "S",SZD->ZD_VALOR,0))
      EndIf

   EndIf
   
   DbSelectArea("SZD")
   DbSkip()
   
EndDo

