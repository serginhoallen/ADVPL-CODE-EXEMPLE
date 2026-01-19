#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: FATRESCISAO.PRW                                                           ##
// Tipo......: (X) WS  ( ) Gatilho  ( ) Ponto de Entrada  	                        ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight                           ##
// Data......: 28/01/2020                                                           ##
// Objetivo..: Avaliar aviso ou rescisão de contrato.				                ##
//  									                                            ##
// ###################################################################################

WSRESTFUL RESCISAO DESCRIPTION "Verifica rescisão ou aviso de contratos."

	WSDATA TIPO	AS STRING

	WSMETHOD GET DESCRIPTION "Responde um Json com os contratos e faturas de aviso ou rescisão."  WSSYNTAX "/fatura/rescisao?tipo=aviso"

END WSRESTFUL

	WSMETHOD GET WSRECEIVE TIPO WSSERVICE RESCISAO
	
	Local cQuery  	 := ""
	Local cTipo	  	 := ""
	Local nTotReg 	 := 0
	Local nCount  	 := 0
	Local nTotFat	 := 0
	Private cJson 	 := ""
	Private lOk 	 := .F.

	ConOut ("[RESCISAO]: Iniciado.")
	cTipo := Upper(::TIPO)
	RPCSetType(3)	
	::SetContentType("application/json")
	cJson := '['
	
	If  Empty (cTipo)
		SetRestFault( 1, 'Parametro TIPO vazio. Enviar RESCINDIR ou AVISO.' )
		lOk := .F.
		
	ElseIf cTipo == "RESCINDIR" // Busca as faturas que venceram à 90 dias.
		IIF( Select('RESCI')  !=0, RESCI->(DbCLoseArea()  ), )
		cQuery := "SELECT E1_ZENCTRO, E1_BAIXA, E1_SALDO, E1_VENCTO, E1_NUM "
		cQuery += "FROM SE1010 WHERE D_E_L_E_T_<>'*' AND E1_SALDO>0 AND E1_ZENCTRO <> '' AND (E1_TIPO <> 'BOL' OR E1_PREFIXO <> 'BOL') AND "
		cQuery += "E1_VENCTO = '" + DTOS (DaySub( Date(),90 )) + "' ORDER BY E1_ZENCTRO"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "RESCI", .T., .T. )
		nTotReg := Contar("RESCI","!Eof()")
		RESCI->(Dbgotop())
		
		For nCount=1 to nTotReg
			cQuery := ""
			IIF( Select('TESTE')  !=0, TESTE->(DbCLoseArea()  ), ) // Testa se o contrato tem 3 faturas em aberto dentro de 90 dias.
			cQuery := "SELECT E1_ZENCTRO, E1_VENCTO FROM SE1010 WHERE D_E_L_E_T_<>'*' AND E1_SALDO>0 "
			cQuery += "AND E1_ZENCTRO = '" + RESCI->E1_ZENCTRO + "' AND E1_VENCTO BETWEEN '" + DTOS (DaySub( Date(),90 )) + "' AND '" + DTOS ( Date() ) + "'"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TESTE", .T., .T. )
			nTotFat := Contar("TESTE","!Eof()")
		
			If nTotFat >= 3
				cJson += '{"CONTRATO" : "' + AllTrim(RESCI->E1_ZENCTRO) + '",'
				cJson += '"FATURA" : "' + AllTrim(RESCI->E1_NUM) + '"},'
				ConOut ("[RESCISAO][RESCINDIR]: Contrato " + AllTrim(RESCI->E1_ZENCTRO) + " adicionado ao Json com sucesso.")
			EndIf
			RESCI->( dbskip() )
		Next
		RESCI->( dbCloseArea() )
		TESTE->( dbCloseArea() )
		ConOut ("[RESCISAO][RESCINDIR]: Json montado com sucesso. " + Time())
		lOk := .T.
		
	ElseIf cTipo == "AVISO"
		IIF( Select('AVISO')  !=0, AVISO->(DbCLoseArea()  ), ) // Busca as faturas vencidas dos contratos à 60 dias.
		cQuery := "SELECT E1_ZENCTRO, E1_BAIXA, E1_SALDO, E1_VENCTO, E1_NUM " // Não pegar pré
		cQuery += "FROM SE1010 WHERE D_E_L_E_T_<>'*' AND E1_SALDO>0 AND E1_ZENCTRO <> '' AND (E1_TIPO <> 'BOL' OR E1_PREFIXO <> 'BOL') AND "
		cQuery += "E1_VENCTO = '" + DTOS (DaySub( Date(),60 )) + "' ORDER BY E1_ZENCTRO"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "AVISO", .T., .T. )
		nTotReg := Contar("AVISO","!Eof()")
		AVISO->(Dbgotop())
		
		For nCount=1 to nTotReg
			cQuery := ""
			IIF( Select('TESTE')  !=0, TESTE->(DbCLoseArea()  ), ) // Testa se as faturas do contrato possuem duas faturas em aberto em 90 dias.
			cQuery := "SELECT E1_ZENCTRO, E1_VENCTO FROM SE1010 WHERE D_E_L_E_T_<>'*' AND E1_SALDO>0 "
			cQuery += "AND E1_ZENCTRO = '" + AVISO->E1_ZENCTRO + "' AND E1_VENCTO BETWEEN '" + DTOS (DaySub( Date(),90 )) + "' AND '" + DTOS ( Date() ) + "'"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TESTE", .T., .T. )
			nTotFat := Contar("TESTE","!Eof()")
		
			If nTotFat == 2
				cJson += '{"CONTRATO" : "' + AllTrim(AVISO->E1_ZENCTRO) + '",'
				cJson += '"FATURA" : "' + AllTrim(AVISO->E1_NUM) + '"},'
				ConOut ("[RESCISAO][AVISO]: Contrato " + AllTrim(AVISO->E1_ZENCTRO) + " adicionado ao Json com sucesso.")
			EndIf
			AVISO->( dbskip() )
			TESTE->( dbCloseArea() )
		Next
		AVISO->( dbCloseArea() )
		ConOut ("[RESCISAO][AVISO]: Json montado com sucesso. " + Time())
		lOk := .T.
	EndIf
	
	If lOk == .T. // Se foram encontrado faturas para avisar ou rescindir, corrige o Json e envia a resposta.
		If Rat(",",cJson) == (Len(cJson))
			cJson := SubStr(cJson,01,Len(cJson)-1)
		EndIf
		cJson += ']'
		::SetResponse(cJson)
		ConOut ("[RESCISAO]: Rescisão ou Aviso enviado." + Time())
	EndIf
	ConOut ("[RESCISAO]: Finalizado.")
Return (lOk)
