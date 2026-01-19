#Include 'Protheus.ch'
/*Chamada da impressão de etiquetas de produtos acabados pelo menu, para reimpressão e etiquetas as caixas*/
User Function HDPPCP01()
	Local nx
	Private cPerg   := PADR("HDPPCP01", LEN(SX1->X1_GRUPO), " ")			
	ValidPerg()
	If !Pergunte(cPerg,.T.)		
		Return 
	EndIf		
	If !Empty(mv_par01)
		// Busca estruturação da familia
		cQry := " SELECT * " 
		cQry += " FROM "+ RetSQLName("CB0") +" CB0 "
		cQry += " WHERE CB0.D_E_L_E_T_ = '' "
		cQry += " AND CB0_FILIAL = '"+ xFilial("CB0") +"' "
		cQry += " AND CB0_OP  = '"+ mv_par01 +"' "
		If !Empty(mv_par02)
			cQry += " AND CB0_CODETI  = '"+ mv_par02 +"' "
		Endif
		cQry += " ORDER BY CB0_CODETI "
			
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "_CB0", .F., .T.)
		dbSelectArea("_CB0")
		_CB0->(dbGoTop())			
		While ! _CB0->(EOF())			
	
			
			//Alert(cCodEti)
			If CB0->(dbSeek(xFilial("CB0") + _CB0->CB0_CODETI))
				aDadEtq := {}
				aAdd(aDadEtq, {Alltrim(CB0->CB0_CODPRO), CB0->CB0_CODETI})
				// Chama rotina de impressão de Etiqueta
				//20170811-parametros para desativar impressao enquanto não está correta
				If fBuscaCpo("SB1", 1, xFilial("SB1")+CB0->CB0_CODPRO, "B1_TIPO") == "PA" //.and. Alltrim(GetMv("HD_IMPETQP")) == "S"
					Processa({ || U_FB101EST(aDadEtq,2,CB0->CB0_CODETI)}, "Aguarde...", "Imprimindo PA" )
					//MemoWrite("\bat\log_Impressao\FB101EST_"+ CB0->CB0_CODETI +"_"+ CB0->CB0_OP +".txt",CB0->CB0_CODETI+"_"+CB0->CB0_OP)
				EndIf
			EndIf
	
			_CB0->(dbSkip())
				
		EndDo
		_CB0->(dbCloseArea())
			
	ElseIf !Empty(mv_par03)	
		
		If mv_par04 == 0
			mv_par04 := 1
		Endif
		
		//Alert(cCodEti)
		For nx := 1 to mv_par04
			aDadEtq := {}
			aAdd(aDadEtq, {Alltrim(mv_par03),"0000000000"}) //código generico 
			
			// Chama rotina de impressão de Etiqueta
			Processa({ || U_FB101EST(aDadEtq,2,"00000000"+Alltrim(str(nx)))}, "Aguarde...", "Imprimindo Produto" )
			
		Next
	Endif
Return





/*/{Protheus.doc} ValidPerg
Funcao que faz a manutenção das perguntas no arquivo SX1.
@type function
@author totvs.servico
@since 18/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Numero OP    " , "" , "",  "mv_ch1", "C", Len(SD3->D3_OP)           ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","SC2"    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Id Especifica" , "" , "",  "mv_ch2", "C", Len(CB0->CB0_CODETI)      ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})		
	AADD (_aRegs, {cPerg, "03"  , "Produto      " , "" , "",  "mv_ch3", "C", Len(SB1->B1_COD)          ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SB1"    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Quantidade   " , "" , "",  "mv_ch4", "N", 2                         ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
			
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Numero da ordem de producao a ser impre " , " ssa.                                   ", "                                        "}})
	AADD(_aHelp, {"02", {"Id da etiqueta gerada para impressao    ", "especifica.                             ", "                                        "}})		

	SX1->(DbSetOrder(1))
	For _i := 1 to Len(_aRegs)		
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()		
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next
	
Return


Return cRet
