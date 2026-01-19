
#INCLUDE "TOPCONN.CH"

user function fIncFim()
	local aArea := getArea()
	local cSinal := ""
	Private cPerg := "fIncFim"
	Private cAno := ""
	Private cConta := ""

	ValidPerg()

	if !Pergunte(cPerg,.T.)
		restArea(aArea)
		return
	endif

	cAno := MV_PAR01
	cConta := alltrim(MV_PAR02)

	if cAno < '2013'
		MsgStop("Nao e permitido o envio de anos inferiores a 2013")
		restArea(aArea)
		return
	endif

	lFinalizado := fVerFin(cAno,cConta)

	if lFinalizado
		MsgStop("Conta " +cConta+ " ja finalizada no ano "+cAno+ " por favor verificar")
		restArea(aArea)
		return
	endif

	dbSelectArea("CT1")
	CT1->(dbSetOrder(1))
	if CT1->(DbSeek(xFilial("CT1")+cConta))
		cDesc := CT1->CT1_DESC01
		cClasse := CT1->CT1_CLASSE
		cTipo := CT1->CT1_NORMAL
		cGrupo := ALLTRIM(CT1->CT1_GRUPO) //01 Ativo, 02 Passivo, 03 Receitas, 04 Custos, 05 Despesas

		//cSinal 1 Devedora, 2 Credora
		do case
		case cGrupo == '01' // Ativo
			cSinal := '1' // Devedora
		case cGrupo == '02' // Passivo
			cSinal := '2' //Credora
		case cGrupo == '03' //Receitas
			cSinal := '2' //Credora
		case cGrupo == '04' // Custos
			cSinal := '1' // Devedora
		case cGrupo == '05' // Despesas
			cSinal := '1' // Devedora
		otherwise
			cSinal := cTipo
		EndCase
		u_fBalAno(cAno,cConta,cDesc,cClasse,cTipo,cSinal)
	endif
	restArea(aArea)
return



Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Ano(AAAA)  ?","."     ,"."       ,"mv_CH1","C",04,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Conta Contabil   ?","."     ,"."       ,"mv_CH2","C",20,0,0,"G","","CT1","","","MV_PAR02","","","","","","","","","","","","","","","","")


	dbSelectArea(_sAlias)

Return


static function fVerFin(cAno,cConta)
	local lRet := .F.
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()

	cQuery := "SELECT ZZN_STATUS" +cEoL
	cQuery += "FROM " +RetSqlName("ZZN")+ " ZZN "+cEoL
	cQuery += "WHERE ZZN.D_E_L_E_T_ <> '*'"+cEoL
	cQuery += "AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+cEoL
	cQuery += "AND ZZN.ZZN_Ano = '"+cAno+"'"+cEoL
	cQuery += "AND ZZN.ZZN_CONTA = '"+cConta+"'"+cEoL
	cQuery += "AND ZZN.ZZN_STATUS = '0'"

	MemoWrite("C:\temp\fGetVersao.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZN") > 0
		XZZN->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZN"

	XZZN->(DbGoTop())
	if !XZZN->(EoF())
		lRet := .T.
	endif
	restArea(aArea)
return lRet
