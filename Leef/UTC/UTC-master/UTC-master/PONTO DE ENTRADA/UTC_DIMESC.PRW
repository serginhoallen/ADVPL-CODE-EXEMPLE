#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function LFSCDIME
Private cDimeSC    := Space(TamSX3('A2_MUNSC')[01])
SetPrvt("oDlg1","oSay1","oDimeSC","oBtn1")
oDlg1      := MSDialog():New( 092,232,188,480,"Cod.Munic.DIME SC",,,.F.,,,,,,.T.,,,.T. )
oSay1      := TSay():New( 006,004,{||"C.Munic.SC"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
oDimeSC    := TGet():New( 004,048,{|u| If(PCount()>0,cDimeSC:=u,cDimeSC)},oDlg1,060,008,'',{||NAOVAZIO()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cDimeSC",,)
oBtn1      := TButton():New( 020,070,"Confirma",oDlg1,{||iif(lfnVaz(cDimeSC),oDlg1:End(),.F.)},037,012,,,,.T.,,"",,,,.F. )
oDlg1:Activate(,,,.T.)
Return(cDimeSC)

static function lfnVaz(cCampo)
local lRet:=.T.
if len(alltrim(cCampo))=0
   Alert("Campo Vazio")
   lRet:=.F.
endif
return(lRet)   
