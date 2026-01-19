#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GrvInfPed  ³ Autor ³ Vagner Azanha ³ Data ³ 20/08/2020      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava Informações no Pedido de Vendas. Chamada pelo PEs     ±±³
±±³CN121PED, CNT260GRV                                                     ±±³
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Modulo - Gestao de Contratos
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function GrvInfPed(_cTipo,PARAMIXB)
  Local _aRet
  Local _cNumContra := CND->CND_CONTRA
  Local _cNumMed    := CND->CND_NUMMED
  Local _cCmpPers   := ALLTRIM(CND->CND_ZZMNOT) 
  Local _cQry 
  Local _nIndex
  Local _cMsg
  Local _cFilPar := SuperGetMV("MV_ZZFILCN",.f.,"24240")
  Local _cNumPed

  SC5->(dbsetorder(1))
  SC6->(dbsetorder(1))

  _cMsg := ALLTRIM(CN9->CN9_DESCRI) +chr(10)+chr(13)
  _cMsg+=" CONTRATO N."+CN9->CN9_NUMERO+chr(10)+chr(13)

  if _cTipo <> "AUT"
     _cMsg+=" "+_cCmpPers+" "+chr(10)+chr(13)
  else
     _cMsg+=" MENSALIDADE REFERENTE AO MES DE "+CND->CND_COMPET+chr(10)+chr(13)
  endif   

   _aRet := aClone(PARAMIXB)
  _cQry:="SELECT * FROM "+RetSqlName("CNE")+" CNE "
  _cQry+="WHERE CNE.CNE_FILIAL='"+xFilial("CNE")+"' "  
  _cQry+="AND CNE.CNE_NUMMED='"+_cNumMed+"' "
  _cQry+="AND CNE.CNE_CONTRA='"+_cNumContra+"' "
  _cQry+="AND CNE.D_E_L_E_T_=' ' "
  _cQry+="ORDER BY CNE.CNE_ITEM,CNE.CNE_PRODUT "

  TcQuery _cQry New Alias "TMPCNE"

  TMPCNE->(dbgotop())

  do while TMPCNE->(!eof())
     
     if _cTipo <> "AUT"
        for _nIndex := 1 to len(_aRet[2][1])
            if _aRet[2][1][_nIndex][1] == "C6_PRODUTO"
               if alltrim(_aRet[2][1][_nIndex][2]) == alltrim(TMPCNE->CNE_PRODUTO)
                  aadd(_aRet[2][1],{"C6_XCC"    ,TMPCNE->CNE_CC   ,Nil})
                  aadd(_aRet[2][1],{"C6_XITCTA" ,TMPCNE->CNE_ITEMCT,Nil })
                  aadd(_aRet[2][1],{"C6_XCLVL"  ,TMPCNE->CNE_CLVL ,Nil })
               endif
            endif   
        next
     else
        _cNumPed := TMPCNE->CNE_PEDIDO
        if SC5->(dbseek(xFilial("SC5")+_cNumPed))
          SC5->(reclock("SC5",.F.))
 //         SC5->C5_INCISS  := "S"
 //         SC5->C5_RECISS  := iif(cFilAnt $ _cFilPar,"2","1")
          If EMPTY(CN9->CN9_ZZIISS)
             SC5->C5_INCISS  := "S" 
          Else
             SC5->C5_INCISS  := CN9->CN9_ZZIISS   // EOB - Considera como está configurado no contrato
          EndIf
          If EMPTY(CN9->CN9_ZZRISS)
             SC5->C5_RECISS  := iif(cFilAnt $ _cFilPar,"2","1")
          Else
             SC5->C5_RECISS  := CN9->CN9_ZZRISS  // EOB - Considera como está configurado no contrato
          EndIf
          If !EMPTY(CN9->CN9_ZZESTP)
             SC5->C5_ESTPRES := CN9->CN9_ZZESTP  // EOB - Considera como está configurado no contrato
          EndIf
          If !EMPTY(CN9->CN9_ZZMPRE)
             SC5->C5_MUNPRES := CN9->CN9_ZZMPRE  // EOB - Considera como está configurado no contrato
          EndIf
          If !Empty(CN9->CN9_ZZMPAD) 
             SC5->C5_MENPAD := CN9->CN9_ZZMPAD  // EOB - Considera como está configurado no contrato
          EndIf
          SC5->C5_MENNOT2 := _cMsg
          SC5->C5_MENNOTA := _cMsg
          SC5->(MsUnlock())

          if SC6->(dbseek(xFilial("SC6")+_cNumPed))
             do while SC6->(!eof()) .and. SC6->C6_NUM == _cNumPed
                if alltrim(SC6->C6_PRODUTO) == alltrim(TMPCNE->CNE_PRODUTO)
                   SC6->(RecLock("SC6",.F.))
                   SC6->C6_XCC     := TMPCNE->CNE_CC
                   SC6->C6_XITCTA  := TMPCNE->CNE_ITEMCT
                   SC6->C6_XCLVL   := TMPCNE->CNE_CLVL
                   SC6->(MsUnlock())
                endif
                SC6->(dbskip())
             enddo

          endif

        endif

     endif    
   
     TMPCNE->(dbskip())
  enddo

  TMPCNE->(dbclosearea())

  if _cTipo <> "AUT"
     // Adicionado no Cabecalho do Pedido
     If EMPTY(CN9->CN9_ZZIISS)    
         aadd(_aRet[1],{"C5_INCISS", "S", Nil})
     Else
         aadd(_aRet[1],{"C5_INCISS", CN9->CN9_ZZIISS, Nil})  // EOB - Considera como está configurado no contrato
     EndIf 
     If EMPTY(CN9->CN9_ZZRISS)
         aadd(_aRet[1],{"C5_RECISS", iif(cFilAnt $ _cFilPar,"2","1"), Nil})  
     Else
         aadd(_aRet[1],{"C5_RECISS", CN9->CN9_ZZRISS, Nil})  // EOB - Considera como está configurado no contrato
     EndIf
     If !EMPTY(CN9->CN9_ZZESTP)
         aadd(_aRet[1],{"C5_ESTPRES", CN9->CN9_ZZESTP, Nil})  // EOB - Considera como está configurado no contrato
     EndIf
     If !EMPTY(CN9->CN9_ZZMPRE)
         aadd(_aRet[1],{"C5_MUNPRES", CN9->CN9_ZZMPRE, Nil})  // EOB - Considera como está configurado no contrato
     EndIf
     If !EMPTY(CN9->CN9_ZZMPAD)
         aadd(_aRet[1],{"C5_MENPAD", CN9->CN9_ZZMPAD, Nil})  // EOB - Considera como está configurado no contrato
     EndIf
     aadd(_aRet[1],{"C5_MENNOTA" ,_cMsg ,Nil}) 
     aadd(_aRet[1],{"C5_MENNOT2" ,_cMsg ,Nil}) 
  endif 


return(_aRet) 
