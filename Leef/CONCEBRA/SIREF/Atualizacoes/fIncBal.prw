
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ fIncBal	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para realizar a inclusao do balancete mensal		  ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fIncBal()
	local aArea := getArea()
	local cSinal := ""
	Private cPerg := "fIncBal"
	Private cPeriodo := ""
	Private cConta := ""

	ValidPerg()

	if !Pergunte(cPerg,.T.)
		restArea(aArea)
		return
	endif

	cPeriodo := MV_PAR01
	cConta := alltrim(MV_PAR02)

	if cPeriodo < '201309'
		MsgStop("Nao e permitido o envio de periodos inferiores a 201309")
		restArea(aArea)
		return
	endif

	lFinalizado := fVerFin(cPeriodo,cConta)

	if lFinalizado
		MsgStop("Conta " +cConta+ " ja finalizada no perido "+cPeriodo+ " por favor verificar")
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


		u_fGeraBal(cPeriodo,cConta,cDesc,cClasse,cTipo,cSinal)
	endif
	restArea(aArea)
return



Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xPutSx1(     cPerg,"01","Periodo(AAAAMM)  ?","."     ,"."       ,"mv_CH1","C",06,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Conta Contabil   ?","."     ,"."       ,"mv_CH2","C",20,0,0,"G","","CT1","","","MV_PAR02","","","","","","","","","","","","","","","","")


	dbSelectArea(_sAlias)

Return


static function fVerFin(cPeriodo,cConta)
	local lRet := .F.
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local aArea := GetArea()

	cQuery := "SELECT ZZK_STATUS" +cEoL
	cQuery += "FROM " +RetSqlName("ZZK")+ " ZZK "+cEoL
	cQuery += "WHERE ZZK.D_E_L_E_T_ <> '*'"+cEoL
	cQuery += "AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+cEoL
	cQuery += "AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+cEoL
	cQuery += "AND ZZK.ZZK_CONTA = '"+cConta+"'"+cEoL
	cQuery += "AND ZZK.ZZK_STATUS = '0'"

	MemoWrite("C:\temp\fGetVersao.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZK") > 0
		XZZK->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZK"

	XZZK->(DbGoTop())
	if !XZZK->(EoF())
		lRet := .T.
	endif
	restArea(aArea)
return lRet
