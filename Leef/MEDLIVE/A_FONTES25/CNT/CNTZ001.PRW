//{IX} ================================================================================
//{IX} 000014 = User Function FB901CNT()
//{IX} 000078 = Static Function MarkCod ()
//{IX} 000198 = Static Function _MudaOrd(oObj)
//{IX} 000228 = Static Function Troca(nIt, aArray)
//{IX} 000247 = Static Function _buscProd(oObj)
//{IX} 000274 = Static Function _Visual(_cProd)
//{IX} 000295 = Static Function _FiltProd(oObj)
//{IX} 000364 = Static Function FBRESETA()
//{IX} ================================================================================
#Include 'Protheus.ch'
#INCLUDE "topconn.ch"

User Function CNTZ001()

	Local cQuery:=" "
	Local cQuery2:=" "
	Local cQry:=" "
	Local aCliente :={}
    Local nPos:=0

	if SELECT("_SE1")>0
		dbselectarea("_SE1")
		SE1->(DbCloseArea())
	endif
	cQuery2:="SELECT   top 1000 A1_COD,'N/RECEB.REF '+RTRIM(E1_TIPO)+' NR. '+RTRIM(E1_NUM)+' DE '+RTRIM(A1_NOME) AS CHAVE FROM SA1010, SE1010 WHERE"
	cQuery2 +=" A1_FILIAL='01' "
	cQuery2 +=" AND SE1010.D_E_L_E_T_=' '"
	cQuery2 +=" AND SA1010.D_E_L_E_T_=' '"
	cQuery2 +=" AND  A1_COD=E1_CLIENTE  AND A1_LOJA=E1_LOJA GROUP BY "
	cQuery2 +=" A1_COD,E1_TIPO,E1_NUM,A1_NOME"
	TCQUERY cQuery2 NEW ALIAS "_SE1"
	while _SE1->(! eof())
	MsAguarde({|| .T. }, "Executando Rotina ", "Aguarde, pedido " +  _SE1->A1_COD)
		aadd(aCliente,{_SE1->A1_COD ,_SE1->CHAVE})
			_SE1->(dbSkip())
	endDo



	if SELECT("_CT2")>0
		dbselectarea("_CT2")
		_CT2->(DbCloseArea())
	endif
	cQuery:= "SELECT  TOP 1000 CT2010.R_E_C_N_O_  AS RCT2 ,*"
	cQuery+=" FROM CT2010 WHERE  CT2_ITEMD=' ' "
	cQuery+=" AND CT2_DEBITO = '110201001'"
	cQuery+="  AND CT2_LP='521'"
	cQuery+="  AND D_E_L_E_T_=' '"
	TCQUERY cQuery NEW ALIAS "_CT2"
	while _CT2->(! eof())
		
		nPos:=aScan(aCliente,{|x| _CT2->CT2_HIST == x[02] })
		If nPos>0
			cqry:=" UPDATE "+retsqlname("CT2")+" SET "
			cqry+=" CT2_ITEMD='" + aCliente[npos][1]  +"'"
			cqry+=" WHERE R_E_C_N_O_ =" + CValToChar(_CT2 -> RCT2)
			TCSQLExec(cQry)
		EndIf
		MsAguarde({|| Sleep(1) }, "Executando Rotina ", "Aguarde, pedido " +  CValToChar(_CT2 -> RCT2))

		_CT2->(dbSkip())
	endDo
	if SELECT("_CT2")>0
		dbselectarea("_CT2")
		_CT2->(DbCloseArea())
	endif
	cQuery:= "SELECT TOP 1000 CT2010.R_E_C_N_O_  AS RCT2 ,*"
	cQuery+=" FROM CT2010 WHERE  CT2_ITEMC=' ' "
	cQuery+=" AND CT2_CREDIT = '110201001'"
	cQuery+="  AND CT2_LP='521'"
	cQuery+="  AND D_E_L_E_T_=' '"
	TCQUERY cQuery NEW ALIAS "_CT2"
	while _CT2->(! eof())
		nPos:=aScan(aCliente,{|x| _CT2->CT2_HIST == x[02] })
		If nPos>0

			cqry:=" UPDATE "+retsqlname("CT2")+" SET "
			cqry+=" CT2_ITEMC='" + aCliente[npos][1]  +"'"
			cqry+=" WHERE R_E_C_N_O_ =" + CValToChar(_CT2 -> RCT2)
			TCSQLExec(cQry)
		EndIf
		MsAguarde({|| Sleep(1) }, "Executando Rotina ", "Aguarde, pedido " +  CValToChar(_CT2 -> RCT2))

		_CT2->(dbSkip())
	endDo

	FWAlertSuccess("Mensagem de sucesso", "Sucesso")


















	/*iF Pergunte("CNTZ001",.T.)

		if SELECT("_CT2")>0
			dbselectarea("_CT2")
			_CT2->(DbCloseArea())
		endif

		cQuery :=" SELECT   * FROM CT2010 WHERE"
		cQuery+=" CT2_ORIGEM='"+ MV_PAR01 + "'"
		cQuery+=" AND CT2_DEBITO='"+  MV_PAR02 + "'"
		cQuery+=" AND CT2_FILIAL='"+ xFilial("CT2")+ "'"
		TCQUERY cQuery NEW ALIAS "_CT2"
		while _CT2->(! eof())
			cqry:=" UPDATE "+retsqlname("CT2")+" SET "
			cqry+=" CT2_ITEMD='" + MV_PAR03 +"'"
			cqry+=" WHERE R_E_C_N_O_ =" + CValToChar(_CT2 -> R_E_C_N_O_)
			TCSQLExec(cQry)
			MsAguarde({|| Sleep(1) }, "Executando Rotina DEBITO", "Aguarde, pedido " + CValToChar(_CT2 -> R_E_C_N_O_))
			_CT2->(dbSkip())
		endDo


		if SELECT("_CT2")>0
			dbselectarea("_CT2")
			_CT2->(DbCloseArea())
		endif
		cQuery :=" SELECT * FROM CT2010 WHERE"
		cQuery+=" CT2_ORIGEM='"+ MV_PAR01 + "'"
		cQuery+=" AND CT2_CREDIT='"+  MV_PAR02 + "'"
		cQuery+=" AND CT2_FILIAL='"+ xFilial("CT2")+ "'"
		TCQUERY cQuery NEW ALIAS "_CT2"
		while _CT2->(! eof())
			cqry:=" UPDATE "+retsqlname("CT2")+" SET "
			cqry+=" CT2_ITEMC='" + MV_PAR03 +"'"
			cqry+=" WHERE R_E_C_N_O_ =" + CValToChar(_CT2 -> R_E_C_N_O_)
			TCSQLExec(cQry)
			MsAguarde({|| Sleep(1) }, "Executando Rotina CREDITO", "Aguarde, pedido " + CValToChar(_CT2 -> R_E_C_N_O_))
			_CT2->(dbSkip())
		endDo
		FWAlertSuccess("Mensagem de sucesso", "Sucesso")
	EndIf*/

RETURN NIL
