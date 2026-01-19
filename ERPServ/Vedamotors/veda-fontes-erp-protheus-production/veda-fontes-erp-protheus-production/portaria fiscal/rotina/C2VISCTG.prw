#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'


User Function C2VISCTG()

Local nOpc      := GD_INSERT+GD_DELETE+GD_UPDATE
Local aAlter    := {}
Private aCols := {}
Private aHoBrw1 := {}
Private noBrw1  := 0



SetPrvt("oDlg1","oBrw1")

oDlg1      := MSDialog():New( 112,284,613,979,"oDlg1",,,.F.,,,,,,.T.,	,,.T. )
MHoBrw1()
MCoBrw1()
oBrw1      := MsNewGetDados():New(000,000,240,340,nOpc,'AllwaysTrue()','AllwaysTrue()','',aAlter,0,99,'AllwaysTrue()','','AllwaysTrue()',oDlg1,aHoBrw1,aCols )

oDlg1:Activate(,,,.T.)

Return

Static Function MHoBrw1()

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ZDB")
While !Eof() .and. SX3->X3_ARQUIVO == "ZDB"
if SX3->X3_CAMPO$("ZDB_ITEM|ZDB_PROD|ZDB_CONT1|ZDB_CONT2|ZDB_CONT3")

      noBrw1++
      Aadd(aHoBrw1,{Trim(X3Titulo()),;
           SX3->X3_CAMPO,;
           SX3->X3_PICTURE,;
           SX3->X3_TAMANHO,;
           SX3->X3_DECIMAL,;
           "",;
           "",;
           SX3->X3_TIPO,;
           "",;
           "" } )
EndIf
   DbSkip()
   
End

Return

Static Function MCoBrw1()

Local aAux := {}
Local nI

Aadd(aCols,Array(noBrw1+1))
For nI := 1 To noBrw1
   aCols[1][nI] := CriaVar(aHoBrw1[nI][2])
Next
DbSelectArea("ZDB")
DbSetOrder(1)
DbSeek(xFilial("ZDB")+DB1->DB1_NRAVRC, .T.) 
While ("ZDB")->(!EOF()) .and. ZDB->ZDB_NRAVRC == DB1->DB1_NRAVRC
Aadd(aCols, {ZDB_ITEM , ZDB_PROD ,ZDB_CONT1,ZDB_CONT2,ZDB_CONT3,.F.})
aCols[1][noBrw1+1] := .F.
("ZDB")->(DbSkip())
EndDo

Return
