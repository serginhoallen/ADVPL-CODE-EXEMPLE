#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
User Function PCALTDE()   
    local _aLFArea    := GetArea()
    Local _aLFAreaSC7 := SC7->(GetArea())
    Local nOpc      := GD_UPDATE
    Private aCampos:={"C7_NUM","C7_ITEM","C7_PRODUTO","C7_DESCRI","C7_DTENTCF"}
    Private _xNumPed:= SC7->C7_NUM
    Private aCoBrw1 := {}
    Private aHoBrw1 := {}
    Private noBrw1  := 0
    SetPrvt("oDlg1","oSay1","oMGet1","oBtn1","_C6PRODUTO","_dZ6_ENTREGA")
    AHOBRW1:={}
    aCoBrw1:={}
    MHoBrw1()
    cTxtMot:=""
    oDlg1 := MSDialog():New( 092,232,450,915,"Alteração Data de Ent.Confirmada do PC -> "+ _xNumPed,,,.F.,,,,,,.T.,,,.T. )
    oBtn1 := TButton():New( 152,292,"Gravar",oDlg1,{||GRVDTEC7(_xNumPed),oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
    o1Brw1:= MsNewGetDados():New(004,008,144,345,nOpc,'AllwaysTrue()','AllwaysTrue()','',{"C7_DTENTCF"},0,99,'AllwaysTrue()','','AllwaysFalse()',oDlg1,aHoBrw1,aCoBrw1 )
    o1Brw1:oBrowse:Refresh(.t.)
    oDlg1:Activate(,,,.T.)
    RestArea(_aLFAreaSC7)
    RestArea(_aLFArea)
Return(.T.)



Static Function MHoBrw1()   // cria aheader
   DbSelectArea("SX3")
   DbSetOrder(2)   // campo
   noBrw1 := 0
   FOR i:=1 to len(aCampos)
      DbSeek(aCampos[i])
      noBrw1++
      Aadd(aHoBrw1,{;
      SX3->X3_TITULO ,;
      SX3->X3_CAMPO,;
      SX3->X3_PICTURE ,;
      SX3->X3_TAMANHO ,;
      SX3->X3_DECIMAL ,;
      SX3->X3_VALID  ,;
      SX3->X3_USADO,;
      SX3->X3_TIPO ,;
      SX3->X3_F3,;
      SX3->X3_CBOX})
   next
   dbSelectArea("SC7")	
   dbSetOrder(1)	
   dbSeek(xFilial()+_xNumPed)	
   While !eof().and.C7_NUM==_xNumPed		
		AADD(aCoBrw1,Array(noBrw1+1))		
		For nX:=1 to noBrw1			
			aCoBrw1[Len(aCoBrw1),nX]:=FieldGet(FieldPos(aHoBrw1[nX,2]))		
		Next		
		aCoBrw1[Len(aCoBrw1),noBrw1+1]:=.F.		
		dbSkip()	
   End
Return
 
static function GRVDTEC7(w_xNumPed)
   local filSC7:=xFilial("SC7") 
   local posprd:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="C7_PRODUTO"})
   local posite:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="C7_ITEM"})
   local posdte:=ascan(aHoBrw1,{ |x|Alltrim(x[2])=="C7_DTENTCF"})
   for i:=1 to len(o1Brw1:aCols)
      C7PRODUTO:=o1Brw1:aCols[i][posprd]
      C7ITEM   :=o1Brw1:aCols[i][posite]
      C7DTE    :=o1Brw1:aCols[i][posdte]
      dbselectarea("SC7")
      dbsetorder(4)
      dbseek(filSC7+C7PRODUTO+w_xNumPed+C7ITEM)
      if found()
         reclock("SC7",.f.)
         SC7->C7_DTENTCF := C7DTE
         msunlock()
      endif
   next
return
 