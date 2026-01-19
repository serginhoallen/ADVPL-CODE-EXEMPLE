#INCLUDE "TOPCONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE "TBICONN.CH"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CBRA026  ¦ Autor ¦ Joao Elso Vieira ¦ Data ¦ 2018/08/23   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Fonte para eliminacao de residuo via job de pedidos de     ¦¦¦
¦¦¦compra com mais de 90 dias. Para nao interferir no fluxo de caixa.	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function CBRA026 (lJob)
	local aArea := getArea()
	Local lMT235AIR := existblock("MT235AIR")
	Local lMT235G2  := existblock("MT235G2")
	local nDias := ""
	local lResAut := ""
	Local lGCTRes   := ""	//Permite a Eliminação de Resíduos no SIGAGCT?      
	Local lVldVige  := ""			//Permite configuração de parcelas e realização de medições fora do período de vigência do contrato ?
	local cQuery := ""
	local cEoL := chr(13)+chr(10)
	local cDataAte := StoD("")
	local AreaCN9
	local lProcessa := .F.

	Default lJob        := .F.

	If ! lJob  .And. Select("SX2") == 0 // Via JOB
		lJob := .T.
	endif

	if lJob	
		RpcSetType(3)	
		PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01" TABLES "SC7" 
	endif


	nDias := getMv("MV_XDIASR",,90)
	lResAut := getMv("MV_XRESAUT",,.F.)
	lGCTRes   := (SuperGetMv("MV_CNRESID",.F.,"N") == "S") 
	lVldVige  := GetNewPar("MV_CNFVIGE","N") == "N" 	


	if !(lResAut)
		if lJob
			conout("Rotina desabilitada verificar parametro MV_XRESAUT","Rotina desabilitada (CBRA026)")
			restArea(aArea)
			RESET ENVIRONMENT
			return
		else
			MsgStop("Rotina desabilitada verificar parametro MV_XRESAUT","Rotina desabilitada (CBRA026)")
			restArea(aArea)
			return
		endif
	endif

	cDataAte := DaySub( date() , nDias ) 

	if lJob
		conout("Inicando rotina de eliminação de residuo. Data: " +DtoC(Date())+" será eliminados pedidos anterior ao dia "+DtoC(cDataAte))
	endif

	cQuery := "SELECT " + cEoL
	cQuery += "SC7.R_E_C_N_O_ SC7RECNO" + cEoL
	cQuery += "FROM "+RetSqlName("SC7")+" SC7" + cEoL
	cQuery += "LEFT JOIN " + cEoL
	cQuery += "(SELECT MAX(SD1.D1_DTDIGIT) D1_DTDIGIT,SD1.D1_FILIAL,SD1.D1_PEDIDO,SD1.D1_ITEMPC,SD1.D_E_L_E_T_ FROM "+ RetSqlName("SD1")+" SD1 GROUP BY SD1.D1_FILIAL,SD1.D1_PEDIDO,SD1.D1_ITEMPC,SD1.D_E_L_E_T_ ) SD1 " + cEoL
	cQuery += "ON SD1.D1_FILIAL = SC7.C7_FILIAL AND SD1.D1_PEDIDO = SC7.C7_NUM AND SD1.D1_ITEMPC = SC7.C7_ITEM AND SD1.D_E_L_E_T_ = SC7.D_E_L_E_T_" + cEoL
	cQuery += "LEFT JOIN "+ cEoL
	cQuery += "(SELECT MAX(SCR.CR_DATALIB) CR_DATALIB,SCR.CR_FILIAL,SCR.CR_TIPO,SCR.CR_NUM,SCR.D_E_L_E_T_ FROM "+RetSqlName("SCR")+" SCR GROUP BY SCR.CR_FILIAL,SCR.CR_TIPO,SCR.CR_NUM,SCR.D_E_L_E_T_ ) SCR"+ cEoL
	cQuery += " ON SCR.CR_FILIAL = SC7.C7_FILIAL AND SCR.CR_TIPO = 'PC' AND SCR.CR_NUM = SC7.C7_NUM AND SCR.D_E_L_E_T_ = SC7.D_E_L_E_T_" + cEoL
	cQuery += "WHERE SC7.D_E_L_E_T_ <> '*'" + cEoL
	cQuery += "AND SC7.C7_ORIGEM <> 'MSGEAI'" + cEoL
	cQuery += "AND SC7.C7_RESIDUO = ' '" + cEoL
	cQuery += "AND C7_QUANT > C7_QUJE" + cEoL
	cQuery += "AND C7_ENCER = ''" + cEoL
	cQuery += "AND SC7.C7_EMISSAO < '"+DtoS(cDataAte)+"'" + cEoL
	cQuery += "AND IIF(SD1.D1_DTDIGIT IS NULL,'19900101',SD1.D1_DTDIGIT) <'"+DtoS(cDataAte)+"'"+ cEoL
	cQuery += "AND IIF(SCR.CR_DATALIB IS NULL,'19900101',SCR.CR_DATALIB) <'"+DtoS(cDataAte)+"'"+ cEoL
	//cQuery += "AND SC7.C7_FILIAL = '02' AND SC7.C7_NUM = '053660'" + cEoL
	cQuery += "ORDER BY SC7.R_E_C_N_O_"+ cEoL

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	MemoWrite("C:\temp\CBRA026.txt",cQuery)

	cQuery := ChangeQuery(cQuery)

	TcQuery cQuery New Alias "TRB"  // cria o arquivo temporario

	while TRB->(!EoF())

		dbSelectArea("SC7")
		SC7->(MsGoto(TRB->SC7RECNO))

		lProcessa := .T.

		AreaCN9	:= GetArea()
		If !Empty(SC7->C7_CONTRA)
			lProcessa := .F.	          
		EndIf        
		RestArea(AreaCN9)  

		If lProcessa
			If !Empty(cQuery)
				dbSelectArea("SC7")
				dbGoto(TRB->(SC7RECNO))
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada de validacao antes de executar a eliminacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lMT235G2
				lRet := ExecBlock("MT235G2",.F.,.F.,{"SC7",1})
				If If( ValType(lRet)="L", !lRet, .F.)
					TRB->(dbSkip())
					Loop
				EndIf
			Endif

			Ma235ElRes(,,{})

			If lMT235AIR .AND. If( ValType(lRet)="L", lRet, .F.)
				ExecBlock("MT235AIR",.F.,.F.,{"SC7",1})
			EndIf

		EndIf

		TRB->(DbSkip())
	enddo

	if lJob
		conout("Eliminacao de residuo finalizado com sucesso!")
		restArea(aArea)
		RESET ENVIRONMENT
		return
	endif

	restArea(aArea)
return