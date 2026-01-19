#INCLUDE 'TOTVS.CH'

user function fBrwAg()
	local aArea := getArea()
	local cToday := ""
	local VencDe  := StoD("")
	local VencAte := StoD("")
	
	Private cPerg := "XAGLUTI"
	
	
	ValidPerg()

	if !Pergunte(cPerg,.T.)
		restArea(aArea)
		return
	endif

	VencDe	:= MV_PAR01
	VencAte := MV_PAR02
	
	cToday := DtoS(VencDe)
	
	while StoD(cToday) <=  VencAte
		u_fAglutina(.F.,cToday)
		cToday := DtoS(DaySum(StoD(cToday),1))
	enddo
	restArea(aArea)
return

Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Dt Venc Real De   ?","."     ,"."       ,"mv_CH1","D",08,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Dt Venc Real Ate  ?","."     ,"."       ,"mv_CH2","D",08,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
	
	dbSelectArea(_sAlias)

Return