#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GPE10BTN บAutor  ณ                    บ Data ณ  09/10/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  PE para cria็ใo de nova op็ใo no Toobar                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HUAWEI                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function GPE10BTN()

Local bSraRelSZU

/*/
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define o Botao para Efetuar Relacionamentos com o SZU		   ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
bSraRelSZU := { ||	CursorWait(),;
					U_HWGPM09(),,;
					CursorArrow();
			   	  }

//					SetKey( VK_F8 , bSraRelSZU ),;
			   	  
aAdd(aGpea010Btn,{"MSGFORWD",bSraRelSZU, OemToAnsi("Anota็๕es Susp/Adv"), OemToAnsi("Anota็๕es Susp/Adv")})

Return()
                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HWGPM09  บAutor  ณ	                 บ Data ณ  09/11/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri…o ณAbre tela para digitacao das Anotacoes de Advertencia ou    ณฑฑ
ฑฑณ          ณSuspensao.												  ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HUAWEI                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function HWGPM09()

Local aAltD1    := {"ZU_SEQANOT","ZU_DTANOTA","ZU_TPANOTA","ZU_NRANOTA","ZU_DESANOT","ZU_COD","ZU_XPED" } // campos que podem ser alterados 
Local aTitles	:= {"Anotacoes"}
Local aPages	:= {"HEADER 1"}
Local _lOk      := .f.
Local aSimD1    := {"ZU_SEQANOT","ZU_DTANOTA","ZU_TPANOTA","ZU_NRANOTA","ZU_DESANOT","ZU_COD","ZU_XPED"}

Private _aArea  := GetArea()
Private bOk     := {|| IIF(_f103TudOk(),_lOk := .t.,),IIF(_lOk,oDlg:End(),) }
Private aHeadDI := aColsDI := aHeadADI := aColsADI := {}
Private _oGetADI,_oGetDI                                                             
Private cUpd__ := ""

DbSelectArea("SZU")
DbSetOrder(1)
IF !SZU->(dbSeek(SRA->RA_FILIAL+SRA->RA_MAT))
	MsgAlert(OemtoAnsi("Funcionแrio nใo possui Anota็๕es de Advert๊ncia ou Suspensใo"))
//	Return() 
EndIf	
	
DEFINE MSDIALOG oDlg TITLE "Anota็๕es Suspensใo/Advert๊ncia" From 8,8 To 30,120 OF oMainWnd

oFolder := TFolder():New(52,1,aTitles,aPages,oDlg,,,, .T., .F.,430,140,)
oFolder:Align := CONTROL_ALIGN_ALLCLIENT

cSeek  	  := SRA->RA_FILIAL+SRA->RA_MAT
cWhile 	  := "SZU->(ZU_FILIAL+ZU_MAT)"
FillGetDados(4,"SZU",1,cSeek,{|| &cWhile },{|| .T. },,aSimD1,,,,,aHeadDI,aColsDI)

//_oGetDI := MsNewGetDados():New(0,0,0,0,3,,,,,,1,,,,oFolder:aDialogs[1],aHeadDI,aColsDI)
_oGetDI := MsNewGetDados():New(0,0,0,0, GD_INSERT + GD_UPDATE + GD_DELETE,,,,,,,,,,oFolder:aDialogs[1],aHeadDI,aColsDI)
_oGetDI	:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT //:= CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,bOk,{||oDlg:End()})

IF _lOk

	For x:= 1 to LEN(_oGetDI:ACOLS)
	
		cUpd__ := ""

		If _oGetDI:aCols[x][8]

/*
			cUpd__ := "UPDATE "	+ RETSQLNAME("SZU") + " SET D_E_L_E_T_ = '*' WHERE ZU_FILIAL = '" + SRA->RA_FILIAL + "' AND ZU_MAT = '" + SRA->RA_MAT + "' " 
			cUpd__ += "AND ZU_DTANOTA = '" + DTOS(_oGetDI:aCols[x][GdFieldPos("ZU_DTANOTA",aHeadDI)]) + "' "
			cUpd__ += "AND ZU_TPANOTA = '" + _oGetDI:aCols[x][GdFieldPos("ZU_TPANOTA",aHeadDI)] + "' "
			cUpd__ += "AND D_E_L_E_T_ <> '*' "                                                          
			TcSqlExec(cUpd__)
*/

			SZU->(dbSetOrder(1))
			IF SZU->(dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+DTOS(_oGetDI:aCols[x][GdFieldPos("ZU_DTANOTA",aHeadDI)])))
				RecLock("SZU",.F.,.T.)
				dbDelete()
			EndIf
			
		Else						

			SZU->(dbSetOrder(1))
			IF !SZU->(dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+DTOS(_oGetDI:aCols[x][GdFieldPos("ZU_DTANOTA",aHeadDI)])))
				RecLock("SZU",.T.)
			ELSE
				RecLock("SZU",.F.)
			ENDIF
				SZU->ZU_FILIAL	:= SRA->RA_FILIAL
				SZU->ZU_MAT		:= SRA->RA_MAT
				SZU->ZU_NOME	:= SRA->RA_NOME
				SZU->ZU_DTANOTA := _oGetDI:aCols[x][GdFieldPos("ZU_DTANOTA",aHeadDI)]
				SZU->ZU_TPANOTA := _oGetDI:aCols[x][GdFieldPos("ZU_TPANOTA",aHeadDI)]
				SZU->ZU_NRANOTA	:= _oGetDI:aCols[x][GdFieldPos("ZU_NRANOTA",aHeadDI)]
				SZU->ZU_DESANOT	:= _oGetDI:aCols[x][GdFieldPos("ZU_DESANOT",aHeadDI)]			
				SZU->ZU_COD	    := _oGetDI:aCols[x][GdFieldPos("ZU_COD",aHeadDI)]			
				SZU->ZU_XPED    := _oGetDI:aCols[x][GdFieldPos("ZU_XPED",aHeadDI)]
		EndIf
				
		SZU->(msunlock())

	Next
	
ENDIF

RestArea(_aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_f103TudOkบAutor  ณ                    บ Data ณ  09/11/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao TudoOk                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ HUAWEI                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _f103TudOk()

Local _lRet  := .t.
Local _cMens := ""

IF Ascan(_oGetDI:aCols,{|x| Empty(x[GdFieldPos("ZU_DTANOTA",aHeadDI)])}) <> 0 
	_cMens += "ZU_DTANOTA - Data Anota็ใo"+Chr(13)+Chr(10)
ENDIF
IF Ascan(_oGetDI:aCols,{|x| Empty(x[GdFieldPos("ZU_TPANOTA",aHeadDI)])}) <> 0 
	_cMens += "ZU_TPANOTA - Tipo Anota็ใo"+Chr(13)+Chr(10)
ENDIF
IF Ascan(_oGetDI:aCols,{|x| Empty(x[GdFieldPos("ZU_NRANOTA",aHeadDI)])}) <> 0 
	_cMens += "ZU_NRANOTA - Nr. Anota็ใo"+Chr(13)+Chr(10)
ENDIF
IF Ascan(_oGetDI:aCols,{|x| Empty(x[GdFieldPos("ZU_DESANOT",aHeadDI)])}) <> 0 
	_cMens += "ZU_DESANOT - Motivo"+Chr(13)+Chr(10)
ENDIF

IF !Empty(_cMens)
	Aviso("Campos Obrigat๓rios",_cMens,{"Sair"},3)
	_lRet := .f.
ENDIF

Return(_lRet)
