#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
// Objetivo..: Paramatros Danfe (Chamado 67039)
// Autor.....: LEEF TECNOLOGIA | SÉRGIO SIMÕES
// Data......: 11/08/2023

User Function MENUDOCENT()
// //**************************************************************************************************************************************************
    Private lParam1 := GETMV( "MV_CHVNFE" )
	Private lParam2 := GETMV( "MV_DCHVNFE" )
	Private cResp1 := ""
	Private cResp2 := ""
	Private aResp1 := {"Sim","Nao"}
	Private aResp2 := {"Sim","Nao"}
// //**************************************************************************************************************************************************
	if lParam1 == .T.
		cResp1:= aResp1[1]
	else
		cResp1:= aResp1[2]
	endif

	if lParam2 == .T.
		cResp2:= aResp2[1]
	else
		cResp2:= aResp2[2]
	endif

	SetPrvt("oDlg1","oSay1","oSay2","oCBox1","oCBox2")

	oDlg1      := MSDialog():New( 092,232,240,623,"Parametros",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 012,016,{||"Consulta no SEFAZ?"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
	oSay2      := TSay():New( 040,016,{||"Digita a chave NFE?"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
	oCBox1     := TComboBox():New( 012,092,{|u| If(PCount()>0,cResp1:=u,cResp1)},aResp1,072,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cResp1 )
	oCBox2     := TComboBox():New( 040,092,{|u| If(PCount()>0,cResp2:=u,cResp2)},aResp2,072,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cResp2 )
	oBtn1      := TButton():New( 060,096,"Ok",oDlg1,{||TROCPARAM()},033,008,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 060,140,"Cancelar",oDlg1,{||oDlg1:End()},037,008,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)
Return
//**************************************************************************************************************************************************
STATIC FUNCTION TROCPARAM()

	If cResp1 == "Sim"
		lParam1 := PUTMV("MV_CHVNFE",.T.)
	endif

	If cResp1 == "Nao"
		lParam1 := PUTMV("MV_CHVNFE",.F.)
	endif

	If cResp2 == "Sim"
		lParam2 := PUTMV("MV_DCHVNFE",.T.)
	endif

	If cResp2 == "Nao"
		lParam2 := PUTMV("MV_DCHVNFE",.F.)
	endif

	oDlg1:End()
	Alert("Parametros Alterados")
Return
