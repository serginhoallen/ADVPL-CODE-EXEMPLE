#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#include 'parmtype.ch'
#DEFINE CRLF CHR(13)+CHR(10)
/*/{Protheus.doc} EXEC811
description Executavel para enviar carta de cobraçanda toda segunda
@type ADVPL	
@version 12.1.33 
@author sergio.simoes
@since 4/14/2023
@param aParam, array, param_description
@return variant, return_description
/*/
User Function EXFINA811(aParam)

	local a811Param  := {}
	local cLay       := ""      //Layout Carta de cobrança
	local nkk 	     := 0
	local aQryVcto   := {}
	Local cQuery     := ''
	Local aLfTab     := {"SA1","SE1","FWP","FWQ","FWS","FWT","FRV"}
	Local cF811Emp   := alltrim(aParam[1])
	Local cF811Fil   := alltrim(aParam[2])
	Local dRefVct    := date()
	Local lNotSch 	 := ((dow(date()) ==7 .or. dow(date()) == 1 ))
	Local  cAliasNew := GetNextAlias()
	Local  dDTAtu    := DTOC(DATE())
	Private lRet     := .F.
	Private aRetorno := {}
	private lMsErroAuto     := .F.
	private lAutoErrNoFile  := .T.
	if lNotSch
		Return(.T.)
	endif
	RpcClearEnv()
	RPCSETTYPE(3) // para não consumir licenças
	If !(RpcSetEnv(cF811Emp, cF811Fil,,,"FIN","EXEC811",aLfTab,,,,))
		conout(empfil+" - Problemas Ao inicializar ambiente - (RpcSetEnv)")
		RETURN .T.
	EndIf
	nDD:=iif((dow(date()) == 2 .or. dow(date()) == 3 ), 2,0)
//=================================================================================================================================================================================================
	cFiltro := " E1_TIPO = 'NF' "
//===================================================================Tratamento para o Layout 7 dias antes de vencer==============================================================================================================================
	conout(dRefVct)
	// Assis e Sérgio em 21/11/23 - 17:36   tratamento de sabado e domingo
	dmenos2:= DataValida( (dRefVct-(3+nDD)),.F.)
	dmenos5:= DataValida( (dRefVct-(5+nDD)),.F.)
	// Sérgio em 04/01/23 - 17:36   tratamento de feriados
	// ================================================================ Feriado - verificar ===============================================================================================================================================
	dDTAtu := LEFT(dDTAtu,5)

	cQuery += "SELECT X5_TABELA,X5_CHAVE,X5_DESCRI "
	cQuery += " FROM "+RetSqlName('SX5')+" X5 "
//	cQuery += " WHERE X5_TABELA = '63' "  // Era assim antes. 
	cQuery += " WHERE X5_TABELA = '63' AND LEFT(X5_DESCRI,5) = '"+dDTAtu+"'"  // adicionei na query a comparação 
																			  // do dia com algum feriado. 
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query
	(cAliasnew)->(DbGotop())  				// põe no inicio da query gerada 
	lSaida:=(!((cAliasnew)->(eof())))  		// se não (!)  for final de arquivo fica .T. a variavel lSaida
	(cAliasnew)->(dbclosearea())  			// fecha a Query 
	if lSaida  								// estiver verdadeiro .T. irá sair 
		return
	endif
//========================================= Tratamento dos layouts e dos dias ==========================================================================================================================================================================
	aQryVcto:={{'A Vencer 7',dRefVct+7},{'Vencido 3 D',dmenos2},{'Vencido 5 D',dmenos5}}
	For nKK:=1 to len(aQryVcto)
		SSOX    := GetNextAlias()
		cLay :=''
		if cF811Emp == "01"
			if cF811Fil = "0101"
				cLay := "001"
			endif
		endif
		if cF811Emp == "01"
			if  cF811Fil = "0104"
				cLay := "010"
			EndIf
		endif
		if cF811Emp == '02'
			if cF811Fil = "0101"
				cLay := "002"
			EndIf
		EndIf
		if cF811Emp == '03'
			if cF811Fil = "0101"
				cLay := "001"
			EndIf
		EndIf
		if cF811Emp == '05'
			if cF811Fil = "0101"
				cLay := "001"
			EndIf
		EndIf
		IF EMPTY(cLay)
			loop
		endif
		IF NKK>1
			cLay :="002"
			if cF811Emp == '02'
				if cF811Fil = "0101"
					cLay := "001"
				EndIf
			EndIf
			conout(cLay)
		ENDIF
		IF NKK>2
			cLay :="003"
			conout(cLay)
		ENDIF
		cFilSA1:=xFilial("SA1")
		cFilSE1:=xFilial("SE1")
//======================================================================QUERY PARA ACHAR TITULOS====================================================================================================================
		dRefVct:=aQryVcto[nKK,2]
		cQuery := " SELECT E1_FILIAL , E1_NUM, E1_VENCREA , E1_LOJA, E1_CLIENTE,A1_ENVCOB,E1_VALOR, E1_ENVCOB"+CRLF
		cQuery += " FROM "+retsqlname("SE1")+" E1"+CRLF
		CqUERY += " INNER JOIN "+retsqlname("SA1")+" A1 ON (E1_CLIENTE=A1_COD AND E1_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*' AND A1_FILIAL='"+cFilSA1+"')"+CRLF
		cQuery += " WHERE E1_VENCREA = '"+DTOS(dRefVct)+"'"+CRLF
		cQuery += " AND E1_SALDO > 0"+CRLF
		cQuery += " AND E1_FILIAL='"+cFilSE1+"'"+CRLF
		cQuery += " AND E1_TIPO = 'NF'"+CRLF
		cQuery += " AND E1.D_E_L_E_T_<>'*'"+CRLF
		cQuery += " ORDER BY E1_FILIAL, E1_CLIENTE, E1_LOJA, E1_VENCREA"
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SSOX,.T.,.T.)
		conout(cQuery)
//======================================================Verificação do campo A1_Env, se deve enviar cobrança============================================================================================================================
		DBSELECTAREA(SSOX)
		dbgotop()
		cE1CLiente:=""
		cE1Loja   :=""
		cE1Vencrea:=""
		do while !((SSOX)->(eof()))
			//IF (ssox)->E1_CLIENTE=='000043' .or. (ssox)->E1_CLIENTE=='000034'   //teste
			//	conout("Passou")
			//else
			//	DBSELECTAREA( SSOX )
			//	DBSKIP()
			//	LOOP
			//ENDIF
			if cE1CLiente<>(SSOX)->e1_cliente .or. cE1Loja<>(SSOX)->e1_loja .or. cE1Vencrea<>(SSOX)->e1_vencrea
				cE1CLiente:=(SSOX)->e1_cliente
				cE1Loja   :=(SSOX)->e1_loja
				cE1Vencrea:=(SSOX)->e1_vencrea
			else
				DBSELECTAREA(SSOX)
				DBSKIP()
				LOOP
			endif
			If (SSOX)->A1_ENVCOB == "S" .AND.((SSOX)->E1_ENVCOB == "S" .OR. alltrim((SSOX)->E1_ENVCOB)=="")  // Campo A1_ENVCOB = S, e E1_ENVCOB = ele enviará a carta para o cliente
				conout((SSOX)->E1_ENVCOB)
				conout(alltrim((SSOX)->E1_ENVCOB))
				conout(alltrim((SSOX)->E1_NUM))
				FWP->(DbGoTop())                                              //Verificação dos Layouts
				FWP->(DbSetOrder(1))
				if !(FWP->(DbSeek(xFilial("FWP") + cLay)))                    //Validou se encontrou o layout da carta de cobrança
					conout("nao achei")
					(SSOX)->(DbSkip())
					loop
				EndIf
//================================================================Parametros para o uso da FINA811=================================================================================================================================
				DBSELECTAREA(SSOX)
				a811Param:={}
				aAdd( a811Param,  (SSOX)->E1_CLIENTE                        )   //Código do cliente De (tipo caracter)
				aAdd( a811Param,  (SSOX)->E1_LOJA                           )   //Loja do cliente De (tipo caracter)
				aAdd( a811Param,  (SSOX)->E1_CLIENTE                        )   //Código do cliente Até (tipo caracter)
				aAdd( a811Param,  (SSOX)->E1_LOJA                           )   //Loja do cliente Até (tipo caracter)
				aAdd( a811Param,  SToD((SSOX)->E1_VENCREA)                  )   //Data de vencto De (tipo data)
				aAdd( a811Param,  SToD((SSOX)->E1_VENCREA)                  )   //Data de vencto Até (tipo data)
				aAdd( a811Param,  dDataBase                                 )   //Data de referência (tipo data)
				aAdd( a811Param,  0                                         )   //Valor de (tipo numérico)
				aAdd( a811Param,  999999999.99                              )   //Valor Até (tipo numérico)
				aAdd( a811Param,  '2'                                       )   //"2" (tipo caracter) - IMPORTANTE:  SEMPRE 2 PARA NÃO APRESENTAR TELA DE SELEÇÃO DE FILIAIS
				aAdd( a811Param,  '1'                                       )   //Títulos a vencer (tipo caracter  sendo "1" = Sim ou "2" = Não)
				aAdd( a811Param,  '1'                                       )   //Considera valor (tipo caracter sendo "1" = Total ou  "2" = Saldo)
				aAdd( a811Param,  '2'                                       )   //2" (tipo caracter) - IMPORTANTE: SEMPRE 2 PARA NÃO APRESENTAR TELA DE SELEÇÃO DE SITUAÇÃO DE COBRANÇA
				aAdd( a811Param,  {}                                        )   //{} (tipo array) - IMPORTANTE: ENVIAR ARRAY VAZIO
				aAdd( a811Param,  ''                                        )   //"" (tipo caracter) - IMPORTANTE: SEMPRE VAZIO
				aAdd( a811Param,  cLay                                      )   //Código do layout da carta a ser utilizado (tipo caracter)
				aAdd( a811Param,  '2'                                       )   //A1_MSBLQL
//==============================================Executa a rotina FINA811 com os parametros informados acima================================================================================================================================
				conout(cLay)
				conout("vou executar")
				MSExecAuto({|x,y| Fina811(x,y)},0,a811Param)
				if lMsErroAuto
					ConOut("Erro!")
					aLog := GetAutoGRLog()
				EndIf
			endif
			DBSELECTAREA( SSOX )
			(SSOX)->(dbskip())
		End Do
		(SSOX)->(dbclosearea())
	Next nKK

	RESET ENVIRONMENT
Return
