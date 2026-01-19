#include 'totvs.ch'

/*/{Protheus.doc} FB101PCP
Rotina que replica um grupo de operações de um determinado produto
para um intervalo de produtos definidos no parâmetros.
@type function
@author Bruno Silva
@since 24/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB101PCP()
	Local lClose := .F.
	Private cPerg   := PADR("FB101PCP", Len(SX1->X1_GRUPO), " ")
	Private cTitulo := "Replicar Roteiro de Operação"
	
	ValidPerg()
	
	dbSelectArea("SG2")
	SG2->(dbSetOrder(1)) // G2_PRODUTO + G2_CODIGO + G2_OPERAC
		
	While !lClose .And. Pergunte(cPerg, .T., cTitulo)
		If SG2->(dbSeek(xFilial("SG2") + MV_PAR02 + MV_PAR01))
			lClose := Processa( {|| fReplica() }, cTitulo , "Processando aguarde...", .F.)
		Else
			MsgAlert("Operação não encontrada, revise os parâmentros informados.","Atenção")
		EndIf	
	EndDo
	
	If lClose
		MsgInfo("Processo finalizado com sucesso!",cTitulo)
	EndIf	

Return


/*/{Protheus.doc} fReplica
Funcão que replica as operações.
@type function
@author totvs.servico2
@since 24/10/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fReplica()
	Local cQry
	Local nRecAlias
	Local lRec
	Local nCont
	Local lRet := .T.
	Local aOper := {}
	Local lFirst := .T.
	
	If ! MsgYesNO("Confirmar o processo de replicar o roteio do "+ Alltrim(MV_PAR01) +" do produto "+ Alltrim(MV_PAR02) +" ? ",cTitulo)
		lRet := .F.
		Return
	EndIf
	
	dbSelectArea("SG2")
	SG2->(dbSetOrder(1)) // G2_PRODUTO + G2_CODIGO + G2_OPERAC

	// Select do roteiro de origem
	//cQry := " SELECT * " //20180416
	cQry := " SELECT G2_FILIAL, G2_CODIGO, G2_PRODUTO, G2_OPERAC, G2_RECURSO, G2_FERRAM, G2_LINHAPR, G2_TPALOCF, G2_TPLINHA, G2_DESCRI, G2_MAOOBRA, G2_DEPTO, " 
	cQry += " G2_SETUP, G2_FORMSTP, G2_LOTEPAD, G2_TEMPAD, G2_TPOPER, G2_TPSOBRE, G2_TEMPSOB, G2_TPDESD, G2_TEMPDES, G2_DESPROP, G2_CTRAB, G2_OPE_OBR, "
	cQry += " G2_SEQ_OBR, G2_LAU_OBR, G2_REVIPRD, G2_CHAVE, G2_ROTALT, G2_OPERGRP, G2_GRSETUP, G2_GRUPREC, G2_NIVMONT, G2_CHAVMON, G2_TMAXPRO, "
	cQry += " G2_TPINTER, G2_MAXINCR, G2_FOLMIN, G2_HOROTIM, G2_TEMPEND, G2_REFGRD, G2_DTINI, G2_DTFIM, D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_  "
	cQry += " FROM "+ RetSQLName("SG2") +" SG2 "
	cQry += " WHERE SG2.D_E_L_E_T_ = '' "
	cQry += " AND G2_FILIAL = '"+ xFilial("SG2") +"' "
	cQry += " AND G2_CODIGO = '"+ MV_PAR01 +"' "
	cQry += " AND G2_PRODUTO = '"+ MV_PAR02 +"' "
	cQry += " ORDER BY G2_CODIGO, G2_PRODUTO, G2_OPERAC "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "OPER", .F., .T.)
			
	// Select dos produtos que serão replicados
	cQry := " SELECT B1_COD "
	cQry += " FROM "+ RetSQLName("SB1") +" SB1 "
	cQry += " WHERE SB1.D_E_L_E_T_ = '' "
	cQry += " AND B1_FILIAL = '"+ xFilial("SB1") +"' "
	cQry += " AND B1_COD BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"' "	
	cQry += " AND B1_GRUPO BETWEEN '"+ MV_PAR05 +"' AND '"+ MV_PAR06 +"' "
	cQry += " ORDER BY B1_COD "	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "PROD", .F., .T.)
	
	dbSelectArea("PROD")	
	Count To nRecAlias
	ProcRegua( nRecAlias * 2)	
	PROD->(dbGoTop())
	OPER->(dbGoTop())
	
	Begin Transaction
	
	If PROD->(Eof())
		MsgAlert("Nenhum produto encontrado, verifique os parâmetros informados.","Atenção")
		lRet := .F.
		Return
	EndIf
	
	While ! PROD->(Eof())
		IncProc("Processando produto "+ Alltrim(PROD->B1_COD) + ".")	
		OPER->(dbGoTop())
		While ! OPER->(Eof())
			If lFirst
				aAdd(aOper , OPER->G2_OPERAC )
			EndIf
			lRec := SG2->(dbSeek(xFilial("SG2") + PROD->B1_COD + OPER->(G2_CODIGO + G2_OPERAC))) // G2_PRODUTO + G2_CODIGO + G2_OPERAC						
			If lRec .Or. OPER->R_E_C_N_O_ != SG2->(RecNo())
				RecLock("SG2", !lRec)
				For nCont := 1 To SG2->(FCount())
					If Field(nCont) == "G2_PRODUTO"
						SG2->G2_PRODUTO := PROD->B1_COD
					ElseIf Field(nCont) $ "G2_DTINI/G2_DTFIM"
		          		SG2->&(Field(nCont)) := SToD(OPER->&(Field(nCont)))		
					Else
		          		SG2->&(Field(nCont)) := OPER->&(Field(nCont))		          	
					EndIf
				Next nCont
				MsUnlock()
			EndIf
			OPER->(dbSkip())
		EndDo
		lFirst := .F.
		PROD->(dbSkip())
	EndDo
	
	fAjustaSG2(aOper) // Exclui os item restantes da SG2
	
	OPER->(dbCloseArea())
	PROD->(dbCloseArea())
	
	End Transaction

Return lRet

/*/{Protheus.doc} fAjustaSG2
Faz a revisao dos roteiros replicados e exclui os itens
que não fazem parte do roteiro de origem.
@type function
@author Bruno Silva
@since 24/10/2016
@version 1.0
@param aOper, array, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Static Function fAjustaSG2(aOper)

	PROD->(dbGoTop())
	
	dbSelectArea("SG2")
	SG2->(dbSetOrder(1)) // G2_PRODUTO + G2_CODIGO + G2_OPERAC

	While ! PROD->(Eof())
		IncProc("Processando produto "+ Alltrim(PROD->B1_COD) + ".")	
		If SG2->(dbSeek(xFilial("SG2") + PROD->B1_COD + MV_PAR01 ))
			While ! SG2->(Eof()) .And. SG2->(G2_FILIAL + G2_PRODUTO + G2_CODIGO)  == xFilial("SG2") + PROD->B1_COD + MV_PAR01				
				If aScan(aOper,SG2->G2_OPERAC) == 0
					RecLock("SG2" ,.F.)
					dbDelete()
				EndIf
				SG2->(dbSkip())
			EndDo 
		EndIf		
	
		PROD->(dbSkip())
	EndDo
		
Return 

/*/{Protheus.doc} ValidPerg
Manutencao do grupo de Perguntas (SX1).
@type function
@author Bruno iIlva
@since 24/10/2016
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
	AADD (_aRegs, {cPerg, "01"  , "Roteiro Origem "  , "" , "",  "mv_ch1", "C", Len(CriaVar("G2_CODIGO")) ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SG2PRD"    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Produto Origem "  , "" , "",  "mv_ch2", "C", Len(CriaVar("G2_PRODUTO")),  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SB1"    , ""})		
	AADD (_aRegs, {cPerg, "03"  , "Produto de "      , "" , "",  "mv_ch3", "C", Len(CriaVar("B1_COD"))    ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SB1"    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Produto ate "     , "" , "",  "mv_ch4", "C", Len(CriaVar("B1_COD"))    ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SB1"    , ""})	
	AADD (_aRegs, {cPerg, "05"  , "Grupo de "        , "" , "",  "mv_ch3", "C", Len(CriaVar("B1_GRUPO"))  ,  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SBM"    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Grupo ate "       , "" , "",  "mv_ch4", "C", Len(CriaVar("B1_GRUPO"))  ,  0,    0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SBM"    , ""})
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Selecione o Roteiro de origem.          ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Selecione o Produto de origem.          ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Selecione o Produto inicial.            ", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Selecione o Produto final.              ", "                                        ", "                                        "}})	
	AADD(_aHelp, {"05", {"Selecione o Grupo inicial.              ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Selecione o Grupo final.                ", "                                        ", "                                        "}})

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
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return