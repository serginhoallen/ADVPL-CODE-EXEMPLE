
#INCLUDE "TOPCONN.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ fEnvAno	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao para realizar o envio em grupo dos balancetes finais ¦¦¦ 
¦¦¦do ano selecionado													  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fEnvAno(gdAlias,gdRecno)
	local aArea := getArea()

	Private cPerg := "fEnvAno"

	DbSelectArea("ZZM")
	ZZM->(DbGoTo(gdRecno))

	if ZZM->ZZM_STATUS == '0'
		restArea(aArea)
		return
	endif

	cAno := alltrim(ZZM->ZZM_ANO)

	ValidPerg()
	if !Pergunte(cPerg,.t.)
		return
	endif

	lZerado := iif(MV_PAR02 == 1,.T.,.F.)
	nEnvio := MV_PAR01

	Processa({|| xfEnvia(cAno,lZerado,nEnvio)}, "Processando...")

	restArea(aArea)
return


static function xfEnvia(cAno,lZerado,nEnvio)
	local cQuery := ""
	Local cEoL   := chr(13)+chr(10)
	local nAtual := 0
	local nTotal := 0

	cQuery := "SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA,ZZN.ZZN_VERSAO,ZZN.ZZN_DESC,ZZN.ZZN_SLDANT,ZZN.ZZN_DEBITO,ZZN.ZZN_CREDIT,ZZN.ZZN_NATOP, ZZN.ZZN_TIPO,ZZN.ZZN_STATUS,ZZN.R_E_C_N_O_ "+ cEoL
	cQuery += "FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
	cQuery += "INNER JOIN ("+ cEoL
	cQuery += "     SELECT ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA, MAX(ZZN.ZZN_VERSAO) ZZN_VERSAO,"+ cEoL
	cQuery += "     	(SELECT  MAX(CQ0_CONTA) CQ0_CONTA FROM CQ0010"+ cEoL
	cQuery += "     	WHERE  SUBSTRING(CQ0_DATA,1,4) <=  ZZN.ZZN_ANO  AND  SUBSTRING(CQ0_CONTA,1,LEN(ZZN.ZZN_CONTA)) = ZZN.ZZN_CONTA)" + cEoL
	cQuery += "     AS CQ0_CONTA" + cEoL
	cQuery += "     FROM "+RetSqlName("ZZN")+" ZZN" + cEoL
	cQuery += "     WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "     AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
	cQuery += "     AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL
	cQuery += "     GROUP BY ZZN.ZZN_FILIAL,ZZN.ZZN_ANO,ZZN.ZZN_CONTA"+ cEoL
	cQuery += "     ) MAX ON ZZN.ZZN_FILIAL = MAX.ZZN_FILIAL AND ZZN.ZZN_ANO = MAX.ZZN_ANO AND ZZN.ZZN_CONTA = MAX.ZZN_CONTA AND ZZN.ZZN_VERSAO = MAX.ZZN_VERSAO"+ cEoL
	cQuery += "WHERE ZZN.D_E_L_E_T_ <> '*'"+ cEoL
	cQuery += "AND ZZN.ZZN_FILIAL = '"+xFilial("ZZN")+"'"+ cEoL
	cQuery += "AND ZZN.ZZN_ANO = '"+cAno+"'"+ cEoL

	//Verificar se envia contas sem movimento
	cQuery += iif(lZerado,"","AND (ZZN.ZZN_DEBITO <> 0 OR ZZN.ZZN_CREDIT <> 0 OR ZZN.ZZN_SLDANT <> 0 OR CQ0_CONTA IS NOT NULL )"+cEoL)
	//Verificar o tipo de envio 1. Todos, 2. Já Enviados, 3. Não Enviados
	if nEnvio == 2
		cQuery += "AND ZZN.ZZN_STATUS = 0"+cEol
	endif
	if nEnvio = 3
		cQuery += "AND ZZN.ZZN_STATUS = 1"+cEol
	endif

	cQuery += "ORDER BY ZZN.ZZN_CONTA"+ cEoL

	MemoWrite("C:\temp\fEnvAno.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XZZN") > 0
		XZZN->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XZZN"


	Count To nTotal
	ProcRegua(nTotal)


	XZZN->(DbGoTop())


	WHILE !XZZN->(EoF())

		nAtual++
		IncProc("Enviando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

		U_SIREF03("",XZZN->R_E_C_N_O_)
		XZZN->(DbSkip())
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
