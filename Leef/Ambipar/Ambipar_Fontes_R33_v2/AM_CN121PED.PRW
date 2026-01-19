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

user function CN121PED()
Local _aRet := aClone(PARAMIXB)
Local _nIndex
Local _cMsg
Local _cFilPar := SuperGetMV("MV_ZZFILCN",.f.,"24240")
Local _cCmpPers := ALLTRIM(CND->CND_ZZMNOT)
Local aArea := CNE->(GetArea())

_cMsg := ALLTRIM(CN9->CN9_DESCRI) +chr(10)+chr(13)
_cMsg+=" CONTRATO N."+CN9->CN9_NUMERO+chr(10)+chr(13)
_cMsg+=" "+_cCmpPers+" "+chr(10)+chr(13)
 
_aRet := aClone(PARAMIXB)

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

nPPlani := ASCAN(_aRet[1], {|x| x[1] == "C5_MDPLANI"})
nPItMed := ASCAN(_aRet[2][1], {|x| x[1] == "C6_ITEMED"})
IF nPPlani > 0 .AND. nPItMed > 0 .AND. !EMPTY(_aRet[1][nPPlani][2])
    FOR _nIndex := 1 to len(_aRet[2])
        IF !EMPTY(_aRet[2][_nIndex][nPItMed][2]) .AND. ;
            CNE->(dbSeek(CND->(CND_FILIAL + CND_CONTRA + CND_REVISA) + _aRet[1][nPPlani][2] + CND->CND_NUMMED + _aRet[2][_nIndex][nPItMed][2] ))
            aadd(_aRet[2][_nIndex],{"C6_XCC", CNE->CNE_CC   ,Nil})
            aadd(_aRet[2][_nIndex],{"C6_XITCTA", CNE->CNE_ITEMCT,Nil })
            aadd(_aRet[2][_nIndex],{"C6_XCLVL" , CNE->CNE_CLVL ,Nil })
        ENDIF
    NEXT
ENDIF   
RestArea(aArea)
return(_aRet)
