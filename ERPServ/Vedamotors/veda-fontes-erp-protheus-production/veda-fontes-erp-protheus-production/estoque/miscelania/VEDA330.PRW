#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TopConn.ch'

/*/{Protheus.doc} VEDB330
//Rotina para produção por inventário
@author Fabricio Cargnin
@since 02/10/2019
@version 1.0
@return ${return}, ${return_description}
@type functionadmin	
/*/ 
User Function VEDA330()
	***********************
	Local cTextoPad := "Este programa tem como objetivo reprocessar as movimentações de requisições dos "+chr(13)+chr(10)+" centros de custos de Apoio "
	oMainWnd:ReadClientCoords()
	oDlgInvent := MSDialog():New(050,100,300,630,OemToAnsi("Reprocessamento MOD de Apoio"),,,.F.,,,,,oMainWnd,.T.,,,.F.)

	oPnlTela := TPanel():New(1,1,cTextoPad,oDlgInvent,,.T.,.F.,,,1,1,,)
	oPnlTela:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlBottom := TPanel():New(1,1,,oPnlTela,,.T.,.T.,,,20,20,,)
	oPnlBottom:Align := CONTROL_ALIGN_BOTTOM

	oPnlClient := TPanel():New(1,1,cTextoPad,oPnlTela,,.T.,.F.,,,1,1,,)
	oPnlClient:Align := CONTROL_ALIGN_ALLCLIENT

	TButton():New(07,115,"Processar"   ,oPnlBottom,{|| fProcReq()},80,12,,,,.T.)
	TButton():New(07,215,"Fechar"   ,oPnlBottom,{|| oDlgInvent:End()},30,12,,,,.T.)

	Activate MSDialog oDlgInvent Centered

return

Static Function fProcReq()
**************************
Local cPerg:="VEDA330"

fAjusSX1(cPerg)

If Pergunte(cPerg,.T.)
	If Aviso("Reprocessamento MOD de Apoio","Tem certeza que quer reprocessar os movimentos de centro de custo de apoio?",{"Sim","Nao"})<>1
		Return
	Endif
	MsgRun("Aguarde, reprocessando movimentos de MOD de apoio...",,{|| fProcessa()})
Endif	



Static Function fProcessa()
***************************

	Local lRet := .T.
	Local i
	Local cPerg   := "VEDA330"
	Local cQuery := ""

	Local cTMReq := "601"
	Local cTMDev := "150"
	Local cLocReq:=""
	Local cLocProp:=GetMV("MV_LOCPROC")
	Local aPropor:={}
	Local dDataFech	:=GETMV("MV_ULMES") 
	Local dDiaInv	:=mv_par01
	Local lGerMov:=.F.
	Local nQuantMov:=0
	Local nQtdMov:=0


		/// Etapa 0 - Deleta todos os registros gerados pela rotina de reprocessamento
		
		
		/*cQueryUPD:= " DELETE "+RetSqlName("SD3")+" WHERE  D3_FILIAL='"+xFilial("SD3")+"'  AND "
		cQueryUPD+=" 	D3_USUARIO='VEDA330' AND D3_EMISSAO BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND D_E_L_E_T_<>'*' AND D3_COD LIKE 'MOD%' "
		cQueryUPD+=" 	AND D3_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"*/

		cQueryUPD:= " UPDATE "+RetSqlName("SD3")+" SET D_E_L_E_T_='*' WHERE  D3_FILIAL='"+xFilial("SD3")+"' "
		cQueryUPD+=" 	AND D3_EMISSAO BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND D_E_L_E_T_<>'*' AND D3_COD LIKE 'MOD%' "
		cQueryUPD+=" 	AND D3_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"' AND D3_UM='HR'"

		nStatus := 	TCSQLExec(cQueryUPD)
		
		If (nStatus < 0)
			Aviso("Reprocessamento MOD de Apoio","Erro ao deletar registros gerados pelo reprocessamento " + TCSQLError(),{"Voltar"})
		    Return
		Endif

		//Etapa 1: Seleciona os registros que podem ter sido gerados e que não existem mais após reprocessamento
		
		cQuery := " SELECT SD3.R_E_C_N_O_ REG  FROM "+RetSqlTab("SD3")
		cQuery += " INNER JOIN "+RetSqlTab("SH6")+" ON H6_FILIAL=D3_FILIAL AND H6_IDENT=D3_IDENT AND H6_OP=D3_OP AND SH6.D_E_L_E_T_<>'*' "
		cQuery += " INNER JOIN "+RetSqlTab("SH1")+" ON H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND SH1.D_E_L_E_T_<>'*'  "
		cQuery += " WHERE "
		cQuery += " 	D3_FILIAL='"+xFilial("SD3")+"' AND " 
		cQuery += " 	H6_DTAPONT BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	D3_EMISSAO BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	D3_COD LIKE	'MOD%' AND "
		cQuery += " 	D3_COD<>'MOD'+H1_CCUSTO AND "
		cQuery += " 	D3_ESTORNO<>'S' AND  "
		cQuery += " 	SD3.D_E_L_E_T_<>'*' AND "
		cQuery += " 	NOT EXISTS ( SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")+"  "
		cQuery += " 				INNER JOIN "+RetSqlTab("SRA")+" ON RA_FILIAL=ZH6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC=SUBSTRING(D3_COD,4,4) AND SRA.D_E_L_E_T_<>'*'  " 
		cQuery += " 				WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_IDENT=H6_IDENT AND ZH6_OP=H6_OP AND ZH6.D_E_L_E_T_<>'*' )  "

		cQuery += " 	AND  " 
		cQuery += " 	NOT EXISTS ( SELECT RA_MAT FROM "+RetSqlTab("SRA")+"  WHERE RA_FILIAL=H6_FILIAL AND RA_MAT=H6_OPERADO AND RA_CC=SUBSTRING(D3_COD,4,4) AND SRA.D_E_L_E_T_<>'*' ) " 
		cQuery += " 	AND " 

		cQuery += " 	NOT EXISTS ( SELECT RA_MAT FROM "+RetSqlTab("SRA")+"  WHERE RA_FILIAL=H6_FILIAL AND RA_MAT=H6_OPERADO AND RA_CC<>'9901' AND SRA.D_E_L_E_T_<>'*'  AND D3_COD<>'MOD9901' ) " 
		cQuery += " 	AND  " 
		cQuery += " 	NOT EXISTS ( SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")
		cQuery += " 					INNER JOIN "+RetSqlTab("SRA")+"  ON RA_FILIAL=ZH6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC<>'9901' AND SRA.D_E_L_E_T_<>'*'  " 
		cQuery += " 					WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_IDENT=H6_IDENT AND ZH6_OP=H6_OP AND ZH6.D_E_L_E_T_<>'*' AND D3_COD<>'MOD9901')  " 
///		cQuery += "    AND H6_OP='47768606007' AND H6_QTDPROD=0 "

		cQuery+=" 		AND D3_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"	
	
		if Select("QRY") <> 0
			QRY->(dbCloseArea())
		Endif

		TCQuery (cQuery) Alias "QRY" New

		While QRY->(!Eof())
			SD3->(DBGoto(QRY->REG))
			Reclock("SD3",.F.)
			SD3->(DBDelete())
			SD3->(MSUnlock())
			QRY->(DBSkip())
		End

		//Etapa 1A: Seleciona os registros gerados na SD3 pelo empenho (SD4) e que no estorno do apontamento não foram deletados
		
		
		cQuery := " SELECT SD3.R_E_C_N_O_ REG FROM  "
		cQuery += " 	"+RetSqlTab("SD3")+","+RetSqlTab("SH6") 
		cQuery += " 	WHERE "
		cQuery += " 	H6_FILIAL='"+xFilial("SD3")+"' AND H6_DTAPONT BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND SH6.D_E_L_E_T_='*' AND "
		cQuery += " 	D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_=' ' AND D3_ESTORNO<>'S' AND D3_COD LIKE 'MOD%' "
		
		if Select("QRY") <> 0
			QRY->(dbCloseArea())
		Endif

		TCQuery (cQuery) Alias "QRY" New

		While QRY->(!Eof())
			SD3->(DBGoto(QRY->REG))
			Reclock("SD3",.F.)
			SD3->(DBDelete())
			SD3->(MSUnlock())
			QRY->(DBSkip())
		End

		//Etapa 2: Seleciona os proutos que não são requisitados indiretamente contra OP e que estão empenhados 

		cQuery := " SELECT H6_PRODUTO, H6_OP, H6_RECURSO, H6_OPERAC , H6_DTAPONT, H6_OPERADO, H1_CCUSTO, H1_ZVDCC, H6_TEMPO, "
		cQuery += " 	(SELECT COUNT(ZH6_OP) FROM "+RetSqlTab("ZH6")+" ,"+RetSqlTab("SRA")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' " //// AND ZH6_TIPO='A' "
		cQuery += " 				AND RA_FILIAL=H6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC<>H1_ZVDCC2 AND SRA.D_E_L_E_T_<>'*') COUNT_ZH6,   
		cQuery += " 	(SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') MOD_MAQUINA,"
		cQuery += " 	ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) MOD_APOIO,"
		cQuery += " 	(SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') REC_MAQUINA,"
		cQuery += " 	ISNULL((SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) REC_APOIO"
		cQuery += " FROM "+RetSqlTab("SH6")+"  , "+RetSqlTab("SH1")+" "
		cQuery += " WHERE "
		cQuery += " 	H6_FILIAL='"+xFilial("SH6")+"' AND  H6_OP<>' ' AND " 
		cQuery += " 	H6_DTAPONT BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
		cQuery += " 	SH6.D_E_L_E_T_<>'*' AND
		cQuery += " 	SH1.D_E_L_E_T_<>'*' AND
		cQuery += " 	H1_ZVDCC<>' ' AND  


		cQuery += " EXISTS(SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")+" ,   "+RetSqlTab("SRA")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' " /// AND ZH6_TIPO='A' "
		cQuery += " 		AND RA_FILIAL=H6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC<>H1_ZVDCC2 AND SRA.D_E_L_E_T_<>'*')  

///		cQuery += "    AND H6_OP='47768606007' AND H6_QTDPROD=0 "

		cQuery+=" 		AND H6_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"	


		cQuery += " UNION ALL "		

		cQuery += " SELECT H6_PRODUTO, H6_OP, H6_RECURSO, H6_OPERAC , H6_DTAPONT, H6_OPERADO, H1_CCUSTO, H1_ZVDCC2, H6_TEMPO, "
		cQuery += " 	(SELECT COUNT(ZH6_OP) FROM "+RetSqlTab("ZH6")+" ,"+RetSqlTab("SRA")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' " //// AND ZH6_TIPO='A' "
		cQuery += " 				AND RA_FILIAL=H6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC=H1_ZVDCC2 AND SRA.D_E_L_E_T_<>'*') COUNT_ZH6,   
		cQuery += " 	(SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') MOD_MAQUINA,"
		cQuery += " 	ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC2),0) MOD_APOIO,"
		cQuery += " 	(SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') REC_MAQUINA,"
		cQuery += " 	ISNULL((SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC2),0) REC_APOIO"
		cQuery += " FROM "+RetSqlTab("SH6")+"  , "+RetSqlTab("SH1")+" "
		cQuery += " WHERE "
		cQuery += " 	H6_FILIAL='"+xFilial("SH6")+"' AND  H6_OP<>' ' AND " 
		cQuery += " 	H6_DTAPONT BETWEEN '"+DTOS(dDataFech)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
		cQuery += " 	SH6.D_E_L_E_T_<>'*' AND
		cQuery += " 	SH1.D_E_L_E_T_<>'*' AND
		cQuery += " 	H1_ZVDCC2<>' ' AND  
		cQuery += " EXISTS(SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")+" ,   "+RetSqlTab("SRA")+" WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' " //// AND ZH6_TIPO='A' "
		cQuery += " 		AND RA_FILIAL=H6_FILIAL AND RA_MAT=ZH6_MAT AND RA_CC=H1_ZVDCC2  AND SRA.D_E_L_E_T_<>'*')  

		cQuery+=" 		AND H6_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"	

///		cQuery += "    AND H6_OP='47768606007' AND H6_QTDPROD=0 "

		cQuery += " UNION ALL "		

		cQuery += " SELECT H6_PRODUTO, H6_OP, H6_RECURSO, H6_OPERAC , H6_DTAPONT, H6_OPERADO, H1_CCUSTO, H1_ZVDCC, H6_TEMPO, "
		cQuery += " 	1 AS COUNT_ZH6,   
		cQuery += " 	(SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') MOD_MAQUINA,"
		cQuery += " 	ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) MOD_APOIO,"
		cQuery += " 	(SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') REC_MAQUINA,"
		cQuery += " 	ISNULL((SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) REC_APOIO"
		cQuery += " FROM "+RetSqlTab("SH6")+"  , "+RetSqlTab("SH1")+" , "+RetSqlTab("SRA")+" "
		cQuery += " WHERE "
		cQuery += " 	H6_FILIAL='"+xFilial("SH6")+"' AND  H6_OP<>' ' AND " 
		cQuery += " 	H6_DTAPONT BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
		cQuery += " 	SH6.D_E_L_E_T_<>'*' AND "
		cQuery += " 	SH1.D_E_L_E_T_<>'*' AND   SRA.D_E_L_E_T_<>'*' AND "
		cQuery += " 	H1_ZVDCC<>' ' AND  "
		cQuery += " 	RA_FILIAL=H6_FILIAL AND RA_MAT=H6_OPERADO AND RA_CC<>H1_ZVDCC2 "  

		cQuery += " 	AND NOT EXISTS(SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")+"  WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' ) " 

		cQuery+=" 		AND H6_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"	

		cQuery += " UNION ALL "		

		cQuery += " SELECT H6_PRODUTO, H6_OP, H6_RECURSO, H6_OPERAC , H6_DTAPONT, H6_OPERADO, H1_CCUSTO, H1_ZVDCC2, H6_TEMPO, "
		cQuery += " 	1 AS COUNT_ZH6,   
		cQuery += " 	(SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') MOD_MAQUINA,"
		cQuery += " 	ISNULL((SELECT SUM(D3_QUANT) FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) MOD_APOIO,"
		cQuery += " 	(SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+"  WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_CCUSTO AND D3_USUARIO<>'Setup.VEDS330') REC_MAQUINA,"
		cQuery += " 	ISNULL((SELECT TOP 1 R_E_C_N_O_ REQ FROM "+RetSqlTab("SD3")+" WHERE D3_FILIAL=H6_FILIAL AND D3_OP=H6_OP AND D3_IDENT=H6_IDENT AND SD3.D_E_L_E_T_<>'*' AND D3_COD='MOD'+SH1.H1_ZVDCC),0) REC_APOIO"
		cQuery += " FROM "+RetSqlTab("SH6")+"  , "+RetSqlTab("SH1")+" , "+RetSqlTab("SRA")+" "
		cQuery += " WHERE "
		cQuery += " 	H6_FILIAL='"+xFilial("SH6")+"' AND  H6_OP<>' ' AND " 
		cQuery += " 	H6_DTAPONT BETWEEN '"+DTOS(dDataFech+1)+"' AND '"+DTOS(mv_par01)+"' AND " 
		cQuery += " 	H1_FILIAL='"+xFilial("SH1")+"' AND H1_CODIGO=H6_RECURSO AND "
		cQuery += " 	SH6.D_E_L_E_T_<>'*' AND
		cQuery += " 	SH1.D_E_L_E_T_<>'*' AND
		cQuery += " 	H1_ZVDCC2<>' ' AND  
		cQuery += " 	RA_FILIAL=H6_FILIAL AND RA_MAT=H6_OPERADO AND RA_CC=H1_ZVDCC2 AND SRA.D_E_L_E_T_<>'*' "  

		cQuery += " 	AND NOT EXISTS(SELECT ZH6_MAT FROM "+RetSqlTab("ZH6")+"  WHERE ZH6_FILIAL=H6_FILIAL AND ZH6_OP=H6_OP AND ZH6_IDENT=H6_IDENT AND ZH6.D_E_L_E_T_<>'*' ) " 

		cQuery+=" 		AND H6_OP BETWEEN '"+mv_par02+"' AND '"+mv_par03+"'"	


		cQuery += " ORDER BY H6_OP, H6_OPERAC 

		if Select("QRY") <> 0
			QRY->(dbCloseArea())
		Endif

		TCQuery (cQuery) Alias "QRY" New

///		MsgRun("Gerando movimentos OP :"+QRY->D3_OP+", identificador :"+QRY->D3_IDENT)


		While QRY->(!Eof())
			nPessoas:=Max(QRY->COUNT_ZH6,1)
			
			If QRY->REC_APOIO==0	
				DBSelectArea('SB1')
				DBSETORDER(1)
				If SB1->(Dbseek(xFilial("SB1")+alltrim('MOD'+alltrim(QRY->H1_ZVDCC))))
					SD3->(DBGoto(QRY->REC_MAQUINA))
					RegToMemory("SD3")
					Reclock('SD3',.T.)
					SD3->D3_FILIAL 	  := xFilial("SD3")
					SD3->D3_TM          := "999"
					SD3->D3_OP          := M->D3_OP
					SD3->D3_COD         := SB1->B1_COD
					SD3->D3_QUANT       := Round(QRY->MOD_MAQUINA*nPessoas,4)
					SD3->D3_UM          := SB1->B1_UM
					SD3->D3_CF          := "RE1"
					SD3->D3_CONTA       := SB1->B1_CONTA
					SD3->D3_EMISSAO     := M->D3_EMISSAO
					SD3->D3_DOC         := M->D3_OP
					SD3->D3_LOCAL       := SB1->B1_LOCPAD
					SD3->D3_GRUPO       := SB1->B1_GRUPO
					SD3->D3_TIPO        := SB1->B1_TIPO
					SD3->D3_IDENT       := M->D3_IDENT
					SD3->D3_USUARIO     := "VEDA330"
					SD3->D3_NUMSEQ      := M->D3_NUMSEQ
					SD3->D3_CHAVE      	:= "E0"
					SD3->(MSUnlock())
				Else
					//Alert("Produto referente a MOD do centro de custo "+QRY->H1_ZVDCC+" não cadastrado ! Favor cadastrar e reprocessar o programa!")
					Aviso("Reprocessamento MOD de Apoio","Produto referente a MOD do centro de custo "+QRY->H1_ZVDCC+" não cadastrado! Por favor, cadastre e reprocesse o programa!",{"Ok"})
				Endif
				
			ElseIf (Round(QRY->MOD_APOIO,4)<>Round(QRY->MOD_MAQUINA*nPessoas,4))
				SD3->(DBGoto(QRY->REC_APOIO))
				Reclock("SD3",.F.)
				SD3->D3_QUANT:=Round(QRY->MOD_MAQUINA*nPessoas,4)
				SD3->(MSUnlock())
			Endif

			QRY->(DBSkip())
		
		End
	
	
		//Alert("Reprocessamento realizado com sucesso!!!!")
		Aviso("Reprocessamento MOD de Apoio","Reprocessamento realizado com sucesso!",{"Ok"})
	
	Return lRet


Return

Static function fAjusSX1(cPerg)
*******************************
Local aArea := GetArea()

U_XPutSx1(cPerg,"01","Dt.Final do Processamento"		,"","","mv_ch1","D",08,0,1,"G","",""	,"","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo médio)"},{""},{""})
U_XPutSx1(cPerg,"02","Ordem de Produção De"				,"","","mv_ch2","C",13,0,1,"G","","SC2"	,"","","mv_par02","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo médio)"},{""},{""})
U_XPutSx1(cPerg,"03","Ordem de Produção Ate"			,"","","mv_ch3","C",13,0,1,"G","","SC2"	,"","","mv_par03","","","","","","","","","","","","","","","","",{"Informe a Data final para processamento (Mesma data final do custo médio)"},{""},{""})


RestArea(aArea)

Return

Static Function fCalSaldo(cProduto,cLocProc,dDtFech)
****************************************************
Local nSaldo:=0
Local cQuery

cQuery:=" SELECT B2_COD, "
cQuery+="  ISNULL((SELECT  B9_QINI  "
cQuery+="  		FROM "+RetSQLTab("SB9")+" WHERE  "
cQuery+="  		B9_FILIAL=B2_FILIAL AND B9_COD=B2_COD AND  B9_LOCAL=B2_LOCAL AND B9_DATA='"+DTOS(dDtFech)+"' AND SB9.D_E_L_E_T_<>'*'),0) B9_QINI, "
cQuery+="  ISNULL((SELECT SUM( CASE WHEN D3_CF='RE3' THEN D3_QUANT WHEN D3_CF='DE3' THEN D3_QUANT*-1 END )  "
cQuery+="  		FROM "+RetSQLTab("SD3")+" WHERE D3_FILIAL=B2_FILIAL AND D3_COD=B2_COD AND D3_CF IN ('RE3','DE3') AND D3_ESTORNO<>'S' AND  "
cQuery+="  		D3_EMISSAO BETWEEN '"+DTOS(dDtFech)+"' AND '"+DTOS(mv_par01)+"' AND SD3.D_E_L_E_T_<>'*' ),0) QTD_IND, "
cQuery+="  ISNULL((SELECT SUM( CASE WHEN D3_CF LIKE 'RE%' THEN D3_QUANT WHEN D3_CF LIKE 'DE%' THEN D3_QUANT*-1 END )  "
cQuery+="   FROM "+RetSQLTab("SD3")+" WHERE D3_FILIAL=B2_FILIAL AND D3_COD=B2_COD AND D3_LOCAL=B2_LOCAL AND D3_ESTORNO<>'S' AND  "
cQuery+="  		D3_EMISSAO BETWEEN '"+DTOS(dDtFech)+"' AND '"+DTOS(mv_par01)+"' AND SD3.D_E_L_E_T_<>'*' ),0) QTD_99 "
cQuery+="  FROM "+RetSQLTab("SB2")
cQuery+="  WHERE "
cQuery+="    B2_FILIAL='"+xFilial("SB2")+"' AND B2_COD='"+cProduto+"' AND SB2.D_E_L_E_T_<>'*' AND B2_LOCAL='"+cLocProc+"'  "

if Select("QRYSB2") <> 0
	QRYSB2->(dbCloseArea())
Endif

TCQuery (cQuery) Alias "QRYSB2" New

If QRYSB2->(!Eof())
	nSaldo:=QRYSB2->(B9_QINI+QTD_IND-QTD_99)
Endif


Return nSaldo
