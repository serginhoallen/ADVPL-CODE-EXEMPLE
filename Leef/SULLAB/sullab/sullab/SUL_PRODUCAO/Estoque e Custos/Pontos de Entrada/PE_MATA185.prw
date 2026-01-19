#include "rwmake.ch"

// Inclui um novo item na legendaUser 
User Function MT185LEG()
Local qItLeg := ParamIXB[1]
Local aItLeg := {}
Local kk := 1
AADD( aItLeg,{ 'BR_VIOLETA', 'Cobrar'})
for kk:=1 to len(qItLeg)
    AADD(aItLeg ,{ qItLeg[kk,1] , qItLeg[kk,2] })
next kk
Return(aItLeg)

// Neste exemplo, será visualizada a legenda do SA na cor preto quando o   produto tiver uma Solicitação de Compra Gerada.
User Function MT185COR()
Local qCores := ParamIXB[1]
Local aCores := {}
Local cOr_txt := ""
Local kk := 1
AADD(aCores, {"SCP->CP_COBRAR='S'", "BR_VIOLETA" })
for kk:=1 to len(qCores)
    AADD(aCores ,{qCores[kk,1] , qCores[kk,2]})
next kk
kk:=1
cOr_txt := ""
for kk:=1 to len(aCores)
  //  cOr_txt := cOr_txt +  aCores[kk,1] + " , Cor= " + aCores[kk,2] +  chr(13) + chr(10)
next kk
//Alert(cOr_txt)
Return(aCores)

user Function MA185ENC()
Local NU_SA := SCP->CP_NUM
Local PR_SA := SCP->CP_PRODUTO
Local msb_ret := .F.
msb_ret:=Msgbox('Cobrar SA N. ' + NU_SA + ' do Item: ' + PR_SA , 'Encerra Solicitação Armazem.','YESNO')

if msb_ret
 //  Alert('Escolheu Cobrar ')
   RecLock("SCP",.F.)
   SCP->CP_COBRAR := 'S'
   MsUnlock("SCP")
endif
return Nil

user function D3MT185
IF FUNNAME()='MATA185'
   CTM:='620'
endif   
Return(.T.)
