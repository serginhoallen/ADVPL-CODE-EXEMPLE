#Include 'Protheus.ch'

User Function GPM19INTEG()

Local aAreaRGB := RGB->( GetArea("RGB") )
Local cPd := ""
Local nValor := 0
Local cPerFol := aRotMark[1,3] // Periodo
Local cSemFol := aRotMark[1,5] // Semana
Local cProc := aRotMark[1,1] // Processo
Local cRoteiro := aRotMark[1,2] // Roteiro
Local cRGBSeek := ""
Local nIndice := RetOrder( "RGB", "RGB_FILIAL+RGB_MAT+RGB_PD+RGB_PERIOD+RGB_SEMANA+RGB_SEQ" )

DbSelectArea("SRC")
dbSetOrder(1)
//DbGoTop()

While SRC->( !Eof() )
 
 DbSelectArea("SRA")
 DbSetOrder(1)
 DbSeek(xFilial()+SRC->RC_MAT)
 
 IF SRC->RC_ROTEIR == "131" .and. SRA->RA_SITFOLH = " " .and. SRC->RC_FILIAL == "01"


DbSelectArea("RGB")
RGB->( DbSetOrder( nIndice ) )
If !( RGB->( DbSeek( xFilial("RGB") + SRC->RC_MAT + SRC->RC_PD + cPerFol + "01", .F. ) ) )
RGB->( RecLock( "RGB" , .T. ) )
RGB->RGB_FILIAL := SRC->RC_FILIAL
RGB->RGB_MAT := SRC->RC_MAT
RGB->RGB_CC := SRC->RC_CC
RGB->RGB_PD := SRC->RC_PD
RGB->RGB_HORAS := 0
RGB->RGB_VALOR := SRC->RC_VALOR
RGB->RGB_PARCEL := 0
RGB->RGB_PROCES := cProc
RGB->RGB_PERIOD := cPerFol
RGB->RGB_ROTEIR := "FOL"
RGB->RGB_SEMANA := "01"
RGB->RGB_ROTORI := cRoteiro
RGB->( MsUnlock() )
EndIf
  
  RGB->( DbCloseArea() )
 ENDIF
 
 SRC->( DbSkip() )
EndDo

SRC->( DbCloseArea() )

RestArea( aAreaRGB )
Return(.T.)