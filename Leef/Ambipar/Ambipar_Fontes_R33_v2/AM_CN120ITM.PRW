#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CN121PED  ³ Autor ³ Vagner Azanha ³ Data ³ 20/08/2020      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ POnto de entrada na geração do pedido de Vendas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Modulo - Gestao de Contratos

±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

user function CN120ITM()
   Local _aRet
   Local aItem := Aclone(PARAMIXB[2])

   if CN9->CN9_ESPCTR == "2" .AND. Len(aItem) > 0// Se for Venda
     _aRet :=  InfPed(PARAMIXB)
   endif  

return(_aRet)


Static Function InfPed(PARAMIXB)
  Local _aRet
  Local _nIndex
  Local _cMsg
  Local _cFilPar := SuperGetMV("MV_ZZFILCN",.f.,"24240")

  _cMsg := CN9->CN9_DESCRI +chr(10)+chr(13)
  _cMsg+=" CONTRATO N."+CN9->CN9_NUMERO+chr(10)+chr(13)
  _cMsg+=" MENSALIDADE REFERENTE AO MES DE "+CND->CND_COMPET+chr(10)+chr(13)
 
  _aRet := aClone(PARAMIXB)

  cTmpCNE := _aRet[3]

   IF SELECT(cTmpCNE) > 0 
      CNE->(dbGoto((cTmpCNE)->RECNO)) 
      nPUlt := LEN(_aRet[2])
      aadd(_aRet[2][nPUlt],{"C6_XCC"    ,CNE->CNE_CC   ,Nil})
      aadd(_aRet[2][nPUlt],{"C6_XITCTA" ,CNE->CNE_ITEMCT,Nil })
      aadd(_aRet[2][nPUlt],{"C6_XCLVL"  ,CNE->CNE_CLVL ,Nil })
   ENDIF
 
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

return(_aRet) 



