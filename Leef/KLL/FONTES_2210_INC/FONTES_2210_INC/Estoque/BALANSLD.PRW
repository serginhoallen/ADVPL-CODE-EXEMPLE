
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function BalanSLD()

	Private cProd    := Space(15)
	Private cLoc     := Space(2)
	Private cLocaliz := Space(15)
	Private cLote    := Space(10)
	Private aTm      := {}
	Private dDatVal  := STOD("")
	Private nQuant   := 0
	Private lSDB     := .F.
	Private lSD5     := .F.


	SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oGet1","oGet2","oGet3","oGet4")
	SetPrvt("oGet6","oCBox1","oCBox2","oCBox3","oBtn1","oBtn2")


	oDlg1      := MSDialog():New( 092,232,493,694,"Dados para balanceamento",,,.F.,,,,,,.T.,,,.T. )

	oSay2      := TSay():New( 028,024,{||"Produto: "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay3      := TSay():New( 044,024,{||"Local"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay4      := TSay():New( 060,024,{||"Localização:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay5      := TSay():New( 076,024,{||"Lote:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay6      := TSay():New( 092,024,{||"Dt. Valid.:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay7      := TSay():New( 108,024,{||"Quantidade:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSay8      := TSay():New( 124,024,{||"TM:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)

	oGet1      := TGet():New( 028,060,{|u|IF(PCount()>0,cProd:=u,cProd)},oDlg1,076,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cProd",,)//Prod
	oGet2      := TGet():New( 044,060,{|u|IF(PCount()>0,cLoc:=u,cLoc)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLoc",,)//Loc
	oGet3      := TGet():New( 060,060,{|u|IF(PCount()>0,cLocaliz:=u,cLocaliz)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SBF","cLocaliz",,)//Localiz
	oGet4      := TGet():New( 076,060,{|u|IF(PCount()>0,cLote:=u,cLote)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLote",,)//Lote
	oGet5      := TGet():New( 092,060,{|u|IF(PCount()>0,dDatVal:=u,dDatVal)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dDatVal",,)//Data Validade
	oGet6      := TGet():New( 108,060,{|u|IF(PCount()>0,nQuant:=u,nQuant)},oDlg1,060,008,'@E 99,999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nQuant",,)//Quantidade
	oCBox3     := TComboBox():New( 124,060,{|u|IF(PCount()>0,aTm:=u,aTm)},{"499","999"},060,008,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,, )

	oCBox1     := TCheckBox():New( 145,028,"SD5",{|u|IF(PCount()>0,lSD5:=u,lSD5)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCBox2     := TCheckBox():New( 145,084,"SDB",{|u|IF(PCount()>0,lSDB:=u,lSDB)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )

	oBtn1      := TButton():New( 164,060,"OK",oDlg1,{||Confirma()},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 164,132,"CANCELA",oDlg1,{||oDlg1:END()},037,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)

Return

Static Function Confirma()

	If lSD5
		DbSelectArea("SD5")
		RecLock( "SD5", .T. )

		SD5->D5_FILIAL  := xFilial('SD5')
		SD5->D5_PRODUTO := cProd
		SD5->D5_LOCAL   := cLoc
		SD5->D5_DOC     := "AJUSTELF"
		SD5->D5_DATA    := DATE()
		SD5->D5_DTVALID  := dDatvAL
		SD5->D5_LOTECTL := cLote
		SD5->D5_ORIGLAN := aTm
		SD5->D5_QUANT   := nQuant
		MsUnLock()
		ALERT("Inclusão na SD5 finalizada!")
	Endif
	If lSDB
		DbSelectArea("SDB")
		RecLock( "SDB", .T. )

		SDB->DB_FILIAL  := xFilial('SDB')
		SDB->DB_PRODUTO := cProd
		SDB->DB_LOCAL   := cLoc
		SDB->DB_LOCALIZ := cLocaliz
		SDB->DB_DOC     := "AJUSTELF"
		SDB->DB_DATA    := DATE()
		SDB->DB_LOTECTL := cLote
		SDB->DB_TM      := aTm
		SDB->DB_ORIGEM  := "SD3"
		SDB->DB_QUANT   := nQuant
		MsUnLock()
		ALERT("Inclusão na SDB finalizada!")
	Endif

	MATA300()

	cProd    := Space(15)
	cLoc     := Space(2)
	cLocaliz := Space(15)
	cLote    := Space(10)
	aTm      := {}
	dDatVal  := STOD("")
	nQuant   := 0
	lSDB     := .F.
	lSD5     := .F.

	oDlg1:Refresh()
Return

