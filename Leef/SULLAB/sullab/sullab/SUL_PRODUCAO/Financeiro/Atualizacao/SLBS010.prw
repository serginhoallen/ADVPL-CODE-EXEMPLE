#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "FILEIO.CH"
#include 'parmtype.ch'

/*/{Protheus.doc} SLBS010
Efetua o cálculo de Rating para envio de e-mails
@type function
@author Rafael Scheibler
@since 21/09/2018
@version P12.1.17

@return nil
/*/

User Function SLBS010()
 
	Private lViaSchedule
	Private cRotina   := "SLBS010"

	IF Type("aParam") == "U"
		aParam := {"01","0101"} // caso nao receba nenhum parametro
	ENDIF
	
	IF Type("dDatabase") == "U" // Se rodado via workflow a variável dDatabase estara disponivel somente apos o Prepare Environment
		lViaSchedule := .T.
	ELSE
		lViaSchedule := .F.
	ENDIF

	CONOUT(cRotina + " - Variével lViaSchedule :")
	CONOUT(lViaSchedule)


	IF lViaSchedule
		cEmp := aParam[01]
		cFil := aParam[02]
		//cUser:= aParam[03]

		conout( cRotina + " -  VIA Schedule - Preparando Environment")
		WFPrepEnv(cEmp,cFil,cRotina)	
	ELSE
		Conout( cRotina + " -  VIA MENU    - Preparando Environment ")
	ENDIF

	Executa() //Chama a função para execução

	IF lViaSchedule
		Conout( cRotina + " -  VIA SCHEDULE    -  Job executado com sucesso.. FINALIZANDO ENVIRONMENT ")
		Reset Environment
	ELSE
		Conout( cRotina + " -  VIA MENU -  Job executado com sucesso.. FINALIZANDO ENVIRONMENT ")
	ENDIF



return


//Rotina que faz a gravação do rating do cliente
Static Function Executa()

	Local cquery 	:= ""
	Local dDataIni  := dDatabase - 365
	Local dDataFim  := dDatabase 

	If Type("lViaSchedule") == "U"
		Private lViaSchedule := .F.
	EndIf

	if Select("TMP") <> 0
		TMP->(DbCloseArea())
	endif

	// Regra: Não deve ser considerada baixa por compensação do título original, pois a RA já é considrada.
	cquery := "SELECT SA1.A1_FILIAL,SA1.A1_COD,SA1.A1_LOJA,SA1.A1_RATING,SA1.A1_MSBLQL,SE5.E5_NATUREZ, "
	cquery += "       SE1.E1_VALOR,SE1.E1_VENCREA,SE1.E1_SALDO,SE1.E1_BAIXA,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO,SE5.E5_MOTBX,SE5.E5_DTDISPO "
	cquery += "FROM "+RetSqlName("SA1")+" SA1 INNER JOIN "+RetSqlName("SE1")+" SE1 ON SA1.A1_COD = SE1.E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA "
	cquery += "                               INNER JOIN "+RetSqlName("SE5")+" SE5 ON SE5.E5_NUMERO = SE1.E1_NUM AND SE5.E5_TIPO = SE1.E1_TIPO AND SE5.E5_PARCELA = SE1.E1_PARCELA "
	cquery += "                                                                   AND SE5.E5_CLIENTE = SA1.A1_COD AND SE5.E5_LOJA = SA1.A1_LOJA "
	cquery += "WHERE SA1.D_E_L_E_T_ <> '*' "
	cquery += "  AND SE1.D_E_L_E_T_ <> '*' "
	cquery += "  AND SE5.D_E_L_E_T_ <> '*' "
	cquery += "  AND SA1.A1_MSBLQL = '2' "
	//cquery += "  AND SE5.E5_DTDISPO BETWEEN  '20171123' AND '20181123' "
	cquery += "  AND SE5.E5_DTDISPO BETWEEN  '" + DTOS(dDataIni) + "' AND '" + DTOS(dDataFim) + "' "
	cquery += "  AND (SE1.E1_TIPO = 'NF' OR SE1.E1_TIPO = 'BOL' OR SE1.E1_TIPO = 'DP' OR SE1.E1_TIPO = 'RA') " 
	cquery += "  AND (SE5.E5_MOTBX = 'NOR') "
	cquery += "  AND E5_TIPODOC IN( 'VL', 'RA')"
	cquery += "  AND E5_RECPAG = 'R' "
	//cquery += "  AND SA1.A1_COD IN (  '000100','002315','001842' ) "
	//cquery += "  AND SA1.A1_COD IN (  '001144') "
	cquery += "ORDER BY SA1.A1_COD "

	//DbUseArea( .T., 'TOPCONN', TCGenQry(,,cquery), 'TMP', .F., .T. )
	MyQuery(cQuery,"TMP")

	TCSetField("TMP","E1_VENCREA","D",08,0)
	TCSetField("TMP","E1_BAIXA","D",08,0)
	TCSetField("TMP","E5_DTDISPO","D",08,0)
	
	TMP->(DbGoTop())


	//Executa a alteração no cadastro do cliente
	if lViaSchedule
		u_AtuRat()
		Conout("ATUALIZACAO DE RATING -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME())
	else
		Processa( {|| U_AtuRat() },"Atualizando rating de cliente ")
		Alert("Processo finalizado")
		//MsgInfo("ATUALIZACAO DE RATING -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME(),"|| F  I  M ||")
		Conout("ATUALIZACAO DE RATING -- Processo finalizado: " + dtoc(dDataBase) + " - " + TIME())
	endif

Return

//Atualiza o Rating do Cliente
User Function AtuRat()

	Local nSumRat := 0 // Totalizador de Valor para Rating
	Local nSumVal := 0 // Totalizador de Valor total dos títulos considerados
	Local nDias	  //Soma n Dias ao Vencimento para considerar como não atrasado.
	Local nRating := 100
	Local cNatOrgPub	:= SuperGetMV("MV_YNATOPU",,"101005#1010051#1010052") // Natureza utilizada para Órgãos Públicos
	Local dDtAjustVenc  // Data Ajustada de Vencimento
	
	DBSelectArea("TMP")
	TMP->(DbGoTop())

	While TMP->(!EOF())

		_cCliente := TMP->A1_COD
		_cLoja    := TMP->A1_LOJA
		
		//Acumuladores
		nSumRat := 0 //Soma Rating
		nSumVal := 0 //Soma Valor 
		
		nRating := 100

		While TMP->A1_COD == _cCliente .and. TMP->A1_LOJA == _cLoja
			
			//----- Para natureza de órgãos publicos, soma mais 30 dias 
			nDias	:= 3 //Todos tem 3 dias de tolerância
			if AllTrim(TMP->E5_NATUREZ)  $  cNatOrgPub 
				nDias += 30
			endif

			dDtAjustVenc := TMP->E1_VENCREA + nDias

			//Acumula Valores se pagou em dia 
			nSumVal 	:= nSumVal + TMP->E1_VALOR
			If  TMP->E5_DTDISPO <= dDtAjustVenc  
				nSumRat += TMP->E1_VALOR
			Endif
			
			TMP->(DBSkip())

		EndDo

		nRating :=  (nSumRat/nSumVal) * 100

		DBSelectArea("SA1")
		DBSetOrder(1)
		DBSeek(xFilial("SA1")+_cCliente+_cLoja)

		IF FOUND()

			if !lViaSchedule
				IncProc("Atualizando Rating do cliente " + alltrim(SA1->A1_NREDUZ))
			endif

			RecLock("SA1",.f.)
			SA1->A1_RATING := nRating
			MsUnlock()
		ENDIF

	EndDo

	DBSelectArea("TMP")
	TMP->(DBCloseArea())

Return



//####################################
//## Consulta SQL ao banco de dados ##
//####################################
Static Function MyQuery( cQuery , cursor )

	IF SELECT( cursor ) <> 0
		dbSelectArea(cursor)
		DbCloseArea(cursor)
	Endif

	TCQUERY cQuery NEW ALIAS (cursor)

Return
