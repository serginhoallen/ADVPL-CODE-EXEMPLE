#include "protheus.ch"
/*/{Protheus.doc} FCIPROC001
Calcula o Valor de 
Importação e Media de saida par FCI
@type function
@version  
@author tevez
@since 08/06/2021
@return array, Parcela de importação e custo de saída
/*/
User function UFCIPROC

	Local aRet        as array
	Local cPeriod     as string
	Local cProd       as string
	Local aParam      as array
	Local cD3QryAlias as string
	Local cB9QryAlias as string

	//aParam      := PARAMIXB
	cD3QryAlias := GetNextAlias()
	cB9QryAlias := GetNextAlias()

	if Pergunte("FCIPROC",.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta arquivo com Requisicoes/Devolucoes das Producoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT C2_PRODUTO, D3_COD, SUM(D3_QUANT) AS QUANT, SUM(D3_CUSTO1) D3_CUSTO1  "
		cQuery += " FROM "+RetSqlName("SD3")+" SD3 JOIN "+RetSqlName("SB1")
		cQuery += " SB1 ON D3_FILIAL = '"+xFilial('SD3')+"' AND B1_FILIAL = '"+xFilial('SB1')+"' AND B1_COD = D3_COD "
		cQuery += "JOIN "+RetSqlName("SC2")+" SC2 ON C2_FILIAL = '"+xFilial('SC2')+"' AND C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD = D3_OP "
		cQuery += "LEFT JOIN "+RetSqlName("SA8")+" SA8 ON A8_FILIAL = '"+xFilial('SA8')+"' AND A8_COD = D3_COD AND A8_PERIOD = '"+ MV_PAR03
		cQuery += "' AND SA8.D_E_L_E_T_ = '' WHERE D3_FILIAL = '"+xFilial('SD3')+"' AND D3_OP IN "

		// produções no periodo da competencia
		cQuery += "(SELECT D3_OP FROM "+RetSqlName("SD3")+" WHERE D3_FILIAL = '"+xFilial('SD3')+"' AND D3_COD BETWEEN '"+ MV_PAR01
		cQuery += "' AND '"+ MV_PAR02 + "' AND D3_ESTORNO = '' AND D3_OP <> '' AND SUBSTRING(D3_EMISSAO,5,2)+SUBSTRING(D3_EMISSAO,1,4) = '" + MV_PAR03 +"' AND D3_CF IN ('PR0','PR1') AND D_E_L_E_T_ = '') "

		// requisições das produções
		cQuery += " AND D3_ESTORNO = '' AND "
		cQuery += "D3_CF NOT IN ('PR0','PR1') AND SB1.B1_ORIGEM = '1' AND SB1.D_E_L_E_T_ = '' AND SD3.D_E_L_E_T_ = '' AND SC2.D_E_L_E_T_ = '' "
		cQuery += "GROUP BY C2_PRODUTO, D3_COD " //, D3_OP, D3_CF, C2_PRODUTO, B1_DESC, A8_VLRVI, A8_PROCOM, A8_PERIOD "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cD3QryAlias,.T.,.T.)
		Memowrite("c:\temp\fciproc.sql",cQuery)
		DBSelectArea(cD3QryAlias)
		DBGotop()

		While !eof()

			cOPProd := (cD3QryAlias)->C2_PRODUTO
			nTcusto := 0
			nTquant := 0
			While !eof() .and. (cD3QryAlias)->C2_PRODUTO = cOPProd
				nTcusto += (cD3QryAlias)->D3_CUSTO1
				nTquant += (cD3QryAlias)->QUANT
				DBSkip()
			Enddo

			DBSelectArea("SA8")
			DBSetOrder(1)
			IF DBSeek( xFilial("SA8")+ cOPProd + MV_PAR03)
				Reclock("SA8",.F.)
				SA8->A8_VLRVI := Round(nTCusto / nTQuant,2)
				MsUnlock()
			Endif

			DBSelectArea("CFD")
			DBSetOrder(2)
			IF DBSeek( xFilial("CFD")+ cOPProd + Substr(DTOS(ddatabase),5,2)+Left(DTOS(ddatabase),4)+MV_PAR03)
				Reclock("CFD",.F.)
				CFD->CFD_VPARIM := Round(nTCusto / nTQuant,2)
				CFD->CFD_CONIMP := Round( CFD->CFD_VPARIM / CFD->CFD_VSAIIE,2) * 100
				MsUnlock()
			Endif

			dbSelectArea(cD3QryAlias)
		Enddo


		//Custo de NFs de venda.
		/*
		cQuery := "SELECT B9_COD, B9_VINI1,B9_QINI,B9_CM1  FROM " + RetSQLName("SB9") + " WHERE B9_COD BETWEEN '"+ MV_PAR01
		cQuery += "' AND '" + MV_PAR02 + "' AND SUBSTRING(B9_DATA,5,2)+LEFT(B9_DATA,4) = '"+MV_PAR03 + "' AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cB9QryAlias,.T.,.T.)

		While !eof()

			DBSelectArea("CFD")
			DBSetOrder(2)
			IF DBSeek( xFilial("CFD")+ cOPProd + Substr(DTOS(ddatabase),5,2)+Left(DTOS(ddatabase),4)+MV_PAR03)
				Reclock("CFD",.F.)
				CFD->CFD_VSAIIE := (cB9QryAlias)->B9_CM1 //Round((cB9QryAlias)->B9_VINI1 / (cB9QryAlias)->B9_QINI,2)
				CFD->CFD_CONIMP := Round( CFD->CFD_VPARIM / CFD->CFD_VSAIIE,2) * 100
				MsUnlock()
			Endif

			DBSelectArea(cB9QryAlias)
			DBSkip()
		Enddo
		*/
	Endif
	//aRet := {Round((cD3QryAlias)->D3_CUSTO1/(cD3QryAlias)->QUANT,2),(cB9QryAlias)->VLRSAI}
Return //aRet
