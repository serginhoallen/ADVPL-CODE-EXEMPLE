
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ fEnvMes	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para realizar o envio em grupo dos balancetes do	  ¦¦¦ 
¦¦¦periodo selecionado													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fEnvMes(gdAlias,gdRecno)
	local aArea := getArea()

	Private cPerg := "fEnvMes"

	DbSelectArea("ZZJ")
	ZZJ->(DbGoTo(gdRecno))

	if ZZJ->ZZJ_STATUS == '0'
		restArea(aArea)
		return
	endif

	cPeriodo := alltrim(ZZJ->ZZJ_PERIOD)

	ValidPerg()
	if !Pergunte(cPerg,.t.)
		return
	endif

	lZerado := iif(MV_PAR02 == 1,.T.,.F.)
	nEnvio := MV_PAR01

	Processa({|| xfEnvia(cPeriodo,lZerado,nEnvio)}, "Processando...")

	restArea(aArea)
return


static function xfEnvia(cPeriodo,lZerado,nEnvio)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local nAtual := 0
	local nTotal := 0

	cQuery := "SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA,ZZK.ZZK_VERSAO,ZZK.ZZK_DESC,ZZK.ZZK_SLDANT,ZZK.ZZK_DEBITO,ZZK.ZZK_CREDIT,ZZK.ZZK_NATOP, ZZK.ZZK_TIPO,ZZK.ZZK_STATUS,ZZK.R_E_C_N_O_ "+ cEoL
	cQuery += "FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
	cQuery += "INNER JOIN ("+ cEoL
	cQuery += "     SELECT ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA, MAX(ZZK.ZZK_VERSAO) ZZK_VERSAO,"+ cEoL
	cQuery += "     	(SELECT  MAX(CQ0_CONTA) CQ0_CONTA FROM CQ0010"+ cEoL
	cQuery += "     	WHERE  SUBSTRING(CQ0_DATA,1,6) <=  ZZK.ZZK_PERIOD  AND  SUBSTRING(CQ0_CONTA,1,LEN(ZZK.ZZK_CONTA)) = ZZK.ZZK_CONTA)" + cEoL
	cQuery += "     AS CQ0_CONTA" + cEoL
	cQuery += "     FROM "+RetSqlName("ZZK")+" ZZK" + cEoL
	cQuery += "     WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "     AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
	cQuery += "     AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
	cQuery += "     GROUP BY ZZK.ZZK_FILIAL,ZZK.ZZK_PERIOD,ZZK.ZZK_CONTA"+ cEoL
	cQuery += "     ) MAX ON ZZK.ZZK_FILIAL = MAX.ZZK_FILIAL AND ZZK.ZZK_PERIOD = MAX.ZZK_PERIOD AND ZZK.ZZK_CONTA = MAX.ZZK_CONTA AND ZZK.ZZK_VERSAO = MAX.ZZK_VERSAO"+ cEoL
	cQuery += "WHERE ZZK.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZK.ZZK_FILIAL = '"+xFilial("ZZK")+"'"+ cEoL
	cQuery += "AND ZZK.ZZK_PERIOD = '"+cPeriodo+"'"+ cEoL
	//Verificar se envia contas sem movimento
	cQuery += iif(lZerado,"","AND (ZZK.ZZK_DEBITO <> 0 OR ZZK.ZZK_CREDIT <> 0 OR ZZK.ZZK_SLDANT <> 0 OR CQ0_CONTA IS NOT NULL )"+cEoL)
	//Verificar o tipo de envio 1. Todos, 2. Já Enviados, 3. Não Enviados
	if nEnvio == 2
		cQuery += "AND ZZK.ZZK_STATUS = 0"+cEol
	endif
	if nEnvio = 3
		cQuery += "AND ZZK.ZZK_STATUS = 1"+cEol
	endif
	
	cQuery += "ORDER BY ZZK.ZZK_CONTA"+ cEoL

	MemoWrite("C:\temp\fEnvMes.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZK") > 0
		XZZK->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZK"


	Count To nTotal
	ProcRegua(nTotal)


	XZZK->(DbGoTop())


	WHILE !XZZK->(EoF())

		nAtual++
		IncProc("Enviando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

		U_SIREF01("",XZZK->R_E_C_N_O_)
		XZZK->(DbSkip())
	enddo
return

Static Function ValidPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	
	u_xPutSx1(     cPerg,"01","Enviar ?","."     ,"."       ,"mv_CH1","C",01,0,0,"C","","","","","MV_PAR01","Todas as Contas","","","","Já Enviadas","","","Não Enviadas","","","","","","","","")
	u_xPutSx1(     cPerg,"02","Enviar Contas S Movimentação ?","."     ,"."       ,"mv_CH2","C",01,0,0,"C","","","","","MV_PAR02","Sim","","","","Não","","","","","","","","","","","")

	dbSelectArea(_sAlias)

Return
