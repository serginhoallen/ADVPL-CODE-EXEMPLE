#Include "Protheus.ch"
#Include "totvs.ch"
#Include "rwmake.ch"
#Include "TopConn.ch"

//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  PROGRAMA: FB902COM 
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// DESCRIÇÃO: Tela de reimpressao de etiquetas.
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//     AUTOR: Nícolas Vartha Chinellato  			DATA:  18/02/2016                            
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

/*/{Protheus.doc} FB902COM
Tela de reimpressao de etiquetas.
@author TOTVSRS - Nícolas Vartha Chinellato
@since 18/02/2016
@version 1.0
@table SB1,SF1,SD1,SX3,SF4,SX1,SA2
/*/
User Function FB902COM()
	Local aCombo	:= {"Produto", "Nota"}
	Local aPergs	:= {}
	
	Private cPerg
	Private cCadastro 	:= "Reimpressão de Etiquetas"
	Private _aRet		:= {}
	
	aAdd(aPergs,{ 2, "Reimpressão de etiquetas por", "1", aCombo, 50, ".T.", .T. })
	
	If ParamBox(aPergs , "Parametros ", _aRet, , , , , , , , .F. , )
		If AllTrim(_aRet[1]) == "Produto"
			EtiqLivre()
		Else
			EtiqNota()
		EndIf
	EndIf
	
Return

Static Function EtiqLivre()
	Local aDados	:= {}
	Local aPergs	:= {}
	
	Private _aRet	:= {}
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	/*
	 1 - MsGet
	  [2] : Descrição
	  [3] : String contendo o inicializador do campo
	  [4] : String contendo a Picture do campo
	  [5] : String contendo a validação
	  [6] : Consulta F3
	  [7] : String contendo a validação When
	  [8] : Tamanho do MsGet
	  [9] : Flag .T./.F. Parâmetro Obrigatório ?
	*/
	aAdd( aPergs, {1,"1º Produto"	, Space( (TamSX3 ("B1_COD")[1])), "@!"		,'.T.', "SB1",'.T.',100,.F.})
	aAdd( aPergs, {1,"1º Qtd"		, Space(4)		 				, "@e 9999"	,'.T.',	     ,'.T.',40,.F.})
	
	aAdd( aPergs, {1,"2º Produto"	, Space((TamSX3 ("B1_COD")[1])), "@!"		,'.T.', "SB1",'.T.',100,.F.})
	aAdd( aPergs, {1,"2º Qtd"		, Space(4)		 				, "@e 9999"	,'.T.',	     ,'.T.',40,.F.})
	
	aAdd( aPergs, {1,"3º Produto"	, Space((TamSX3 ("B1_COD")[1])), "@!"		,'.T.', "SB1",'.T.',100,.F.})
	aAdd( aPergs, {1,"3º Qtd"		, Space(4)		 				, "@e 9999"	,'.T.',	     ,'.T.',40,.F.})
	
	aAdd( aPergs, {1,"4º Produto"	, Space((TamSX3 ("B1_COD")[1])), "@!"		,'.T.', "SB1",'.T.',100,.F.})
	aAdd( aPergs, {1,"4º Qtd"		, Space(4)		 				, "@e 9999"	,'.T.',	     ,'.T.',40,.F.})
	
	aAdd( aPergs, {1,"5º Produto"	, Space((TamSX3 ("B1_COD")[1])), "@!"		,'.T.', "SB1",'.T.',100,.F.})
	aAdd( aPergs, {1,"5º Qtd"		, Space(4)		 				, "@e 9999"	,'.T.',	     ,'.T.',40,.F.})
	
	/*If SB1->(MsSeek(xFilial("SB1") + mv_par01))
		aAdd(aDados, {	mv_par01			,;
						SB1->B1_DESC		,;
						DToC(MsDate())		,;
						mv_par02 			 })	
	EndIf*/
	
	If ParamBox(aPergs , "Impressão por Produto", _aRet)
		aDados	:= {}
		
		If !Empty(_aRet[1]) .And. !Empty(_aRet[2])
			SB1->(dbGoTop())
			If SB1->(MsSeek(xFilial("SB1") + _aRet[1]))
				aAdd(aDados, {	AllTrim(_aRet[1])	,;
								SB1->B1_DESC		,;
								DToC(MsDate())		,;
								Val(_aRet[2])		 })	
			EndIf
		EndIf
		
		If !Empty(_aRet[3]) .And. !Empty(_aRet[4])
			SB1->(dbGoTop())
			If SB1->(MsSeek(xFilial("SB1") + _aRet[3]))
				aAdd(aDados, {	AllTrim(_aRet[3])	,;
								SB1->B1_DESC		,;
								DToC(MsDate())		,;
								Val(_aRet[4])		 })	
			EndIf
		EndIf
		
		If !Empty(_aRet[5]) .And. !Empty(_aRet[6])
			SB1->(dbGoTop())
			If SB1->(MsSeek(xFilial("SB1") + _aRet[5]))
				aAdd(aDados, {	AllTrim(_aRet[5])	,;
								SB1->B1_DESC		,;
								DToC(MsDate())		,;
								Val(_aRet[6])		 })	
			EndIf
		EndIf
		
		If !Empty(_aRet[7]) .And. !Empty(_aRet[8])
			SB1->(dbGoTop())
			If SB1->(MsSeek(xFilial("SB1") + _aRet[7]))
				aAdd(aDados, {	AllTrim(_aRet[7])	,;
								SB1->B1_DESC		,;
								DToC(MsDate())		,;
								Val(_aRet[8])		 })	
			EndIf
		EndIf
		
		If !Empty(_aRet[9]) .And. !Empty(_aRet[10])
			SB1->(dbGoTop())
			If SB1->(MsSeek(xFilial("SB1") + _aRet[9]))
				aAdd(aDados, {	AllTrim(_aRet[9])	,;
								SB1->B1_DESC		,;
								DToC(MsDate())		,;
								Val(_aRet[10])		 })	
			EndIf
		EndIf
		
		
		If Len(aDados) > 0
			U_FB601COM(aDados)
			//U_ShowArray(aDados)
		EndIf
		
	EndIf	

Return

Static Function EtiqNota()
	Local aCpos 	 	:= {}

	Private cTitulo := "Reimpressão de Etiquetas" 
	Private cCRLF 	:= CHR(13) + CHR(10)
	Private _cMark	:= GetMark()
	

	Private _cNtxTmp
	Private _cNtxTmp2
	Private _cNtxTmp1
	
	Private aRotina		:= aRotina   := {	{ "Imprimir"    ,	"U_fImpEtiq()", 0, 4},;
											{ "Desm. Todos" ,	"U_MarcaTd()" , 0, 4},;         //desmarca todos os registros marcados do TRB
											{ "Marcar Todos",	"U_DesmTd()"  ,	0, 4},; 
											{ "Parametros"  ,	"U_ParamF5()" , 0, 4} } 		//marcar todos os registros do TRB
	
	cPerg   := PADR("FB902COM", Len(SX1->X1_GRUPO), " ")
	
	ValidPerg()
	If Pergunte(cPerg, .T., cCadastro)

		// Crio TRB utilizado no MsSelect
		_CriaArqT() 
		// Define quais colunas (campos da MTRB) serao exibidas na MsSelect
		_CriaSelect(@aCpos)

		_CarregaTrb()
	
		MarkBrow("MTRB","OK",,aCpos,, _cMark,"",,,,"U_Marca()",,,,/*aCores*/,,,,.F.)
	EndIf

Return 
// **************************************************************
// * Função utilizada para criar os arquivos da Tabela          *
// **************************************************************
Static Function _CriaArqT()
	Local aCampos		:= {}

	AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELEÇÃO
 
	aTam:= TamSX3("F1_DOC")
	AADD(aCampos,{"DOC", aTam[3],aTam[1],aTam[2]})

	aTam:= TamSX3("F1_SERIE")	
	AADD(aCampos,{"SERIE",  aTam[3],aTam[1],aTam[2]})
	
	aTam:= TamSX3("D1_COD")	
	AADD(aCampos,{"PRODUTO",  aTam[3],aTam[1],aTam[2]})
	
	aTam:= TamSX3("D1_QUANT")
	AADD(aCampos,{"QUANT",  aTam[3],aTam[1],aTam[2]})

	aTam:= TamSX3("B1_DESC")	
	AADD(aCampos,{"DESCRICAO",  aTam[3],aTam[1],aTam[2]})
	
	aTam:= TamSX3("F1_EMISSAO")	
	AADD(aCampos,{"EMISSAO",  aTam[3],aTam[1],aTam[2]})

	cNomeArq    := CriaTrab(aCampos)
	cIndOrdPag := CriaTrab(Nil,.F.)

	If Select("MTRB") <> 0
		DbSelectArea("MTRB")
		MTRB->(DbCloseArea())
	EndIf

	_cNtxTmp2 := CriaTrab(, .F.) + OrdBagExt()
	_cNtxTmp1 := CriaTrab(, .F.) + OrdBagExt()
	_cNtxTmp  := CriaTrab(, .F.) + OrdBagExt()

	dbUseArea( .T., __cRDDNTTS, cNomeArq,"MTRB", .t., .F. )

	IndRegua("MTRB",cNomeArq,"DOC+SERIE",,,OemToAnsi("Selecionando Registros...")) // Índice
Return
// **************************************************************
// * Função utilizada para criar as colunas do Markbrow         *
// **************************************************************
Static Function _CriaSelect(aCpos)

	aCpos := {}
	
	dbSelectArea("SX3")
	_nOrdem := IndexOrd()

	SX3->(dbSetOrder(2))

	SX3->(DbSeek("F1_DOC"))
	AADD(aCpos,{"DOC","",X3Titulo(),SX3->X3_PICTURE})

	SX3->(DbSeek("F1_SERIE"))
	AADD(aCpos,{"SERIE","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("D1_COD"))
	AADD(aCpos,{"PRODUTO","",X3Titulo(),SX3->X3_PICTURE})

	SX3->(DbSeek("D1_QUANT"))
	AADD(aCpos,{"QUANT","",X3Titulo(),SX3->X3_PICTURE})

	SX3->(DbSeek("B1_DESC"))
	AADD(aCpos,{"DESCRICAO","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("F1_EMISSAO"))
	AADD(aCpos,{"EMISSAO","",X3Titulo(),SX3->X3_PICTURE})
	
	dbSetOrder(_nOrdem)
Return
// **************************************************************
// * Função utilizada para alimentar a tabela temporaria        *
// **************************************************************
Static Function _CarregaTrb()
	Local cEnter := CHR(13) + CHR(10)
	
	cAliasTmp := GetNextAlias()

	cQuery := " SELECT SF1.F1_DOC, SF1.F1_SERIE, SD1.D1_COD, SD1.D1_QUANT, SB1.B1_DESC, SF1.F1_EMISSAO " + cEnter
	cQuery += "   FROM " + RetSqlName("SF1") + " SF1 " + cEnter

	cQuery += " INNER JOIN " + RetSqlName("SD1") + " SD1 " + cEnter
	cQuery += "     ON SD1.D1_FILIAL + SD1.D1_DOC + SD1.D1_SERIE = SF1.F1_FILIAL + SF1.F1_DOC + SF1.F1_SERIE " + cEnter
	cQuery += "    AND SD1.D1_FILIAL = '" + xFilial("SD1") + "' " + cEnter

	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 " + cEnter
	cQuery += "     ON SB1.B1_COD    = SD1.D1_COD " + cEnter
	
	cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 " 
	cQuery += "    ON SF4.F4_CODIGO = SD1.D1_TES " + cEnter
	cQuery += "   AND SF4.F4_FILIAL = '" + xFilial("SF4") + "' " + cEnter

	cQuery += " WHERE SF1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SD1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SB1.D_E_L_E_T_ <> '*' " + cEnter
	cQuery += "   AND SF4.D_E_L_E_T_ <> '*' " + cEnter
	
	cQuery += "   AND SF1.F1_FILIAL = '" + xFilial("SF1") + "' " + cEnter 
	cQuery += "   AND SF1.F1_DOC     >= '" + mv_par01 + "' " + cEnter
	cQuery += "   AND SF1.F1_DOC     <= '" + mv_par02 + "' " + cEnter
	cQuery += "   AND SF1.F1_SERIE    = '" + mv_par03 + "' " + cEnter  
	
	cQuery += "   AND SF1.F1_FORNECE >= '" + mv_par04 + "' " + cEnter
	cQuery += "   AND SF1.F1_FORNECE <= '" + mv_par05 + "' " + cEnter
	cQuery += "   AND SF1.F1_LOJA    >= '" + mv_par06 + "' " + cEnter
	cQuery += "   AND SF1.F1_LOJA    <= '" + mv_par07 + "' " + cEnter
	
	cQuery += "   AND SF1.F1_EMISSAO >= '" + DToS(mv_par08) + "' " + cEnter
	cQuery += "   AND SF1.F1_EMISSAO <= '" + DToS(mv_par09) + "' " + cEnter
	
	cQuery += "   AND SF4.F4_ESTOQUE = 'S' " + cEnter	
	
	MemoWrite("C:\Temp\FB902COM.txt", cQuery)
	
	//cQuery := ChangeQuery(cQuery)
	
	//dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )
	
	(cAliasTmp)->(dbGoTop())
	
	dbSelectArea("MTRB")
	
	Do While !(cAliasTmp)->(EoF())
	
		RecLock("MTRB",.T.)
		
		Replace MTRB->OK        With ""
		Replace MTRB->DOC  	 	With (cAliasTmp)->F1_DOC
		Replace MTRB->SERIE 	With (cAliasTmp)->F1_SERIE
		Replace MTRB->PRODUTO   With (cAliasTmp)->D1_COD
		Replace MTRB->QUANT     With (cAliasTmp)->D1_QUANT
		Replace MTRB->DESCRICAO With (cAliasTmp)->B1_DESC
		Replace MTRB->EMISSAO 	With SToD((cAliasTmp)->F1_EMISSAO)

		MTRB->(MsUnlock())
	
		(cAliasTmp)->(dbSkip())
	EndDo

	(cAliasTmp)->(dbCloseArea())

	dbSelectArea("MTRB")
	MTRB->(dbGotop())

Return
// **************************************************************
// * Função utilizada para pegar os dados das etiquetas e chamar*
// * a impressão												*
// **************************************************************
User Function fImpEtiq()
	Local aDados := {}
	
	DbSelectArea("MTRB")

	MTRB->(DbGotop())

	While MTRB->(!Eof())

		IF IsMark( "OK", _cMark )
			
			aAdd(aDados, {	MTRB->PRODUTO		,;
							MTRB->DESCRICAO		,;
							DToC(MTRB->EMISSAO)	,;
							MTRB->QUANT	 		 })
			
		EndIf
		MTRB->(dbSkip())
	EndDo

	// Chama rotina de impressão
	If Len(aDados) > 0
		U_FB601COM(aDados)
	EndIf
	
Return
// **************************************************************
// * Função utilizada para marcar linha no Markbrow         	*
// **************************************************************
User Function Marca()

	If IsMark( "OK", _cMark )
		RecLock( "MTRB", .F. )
		Replace MTRB->OK With Space(2)
		MsUnLock()
	Else
		RecLock( "MTRB", .F. )
		Replace MTRB->OK With _cMark
		MsUnLock()
	EndIf
	
Return
// **************************************************************
// * Função utilizada para marcar todas as linhas do Markbrow   *
// **************************************************************
User Function MarcaTd()

	Local oMark := GetMarkBrow()

	DbSelectArea("MTRB")

	MTRB->(DbGotop())
	While MTRB->(!Eof())

		IF RecLock( "MTRB", .F. )
			MTRB->OK := Space(2)
			MsUnLock()
		EndIf
		MTRB->(dbSkip())
	Enddo

	MarkBRefresh( )	// força o posicionamento do browse no primeiro registro
	oMark:oBrowse:Gotop()
Return 
// **************************************************************
// * Função utilizada para desmarcar todas as linhas do Markbrow*
// **************************************************************
User Function DesmTd()
	Local oMark := GetMarkBrow()

	DbSelectArea("MTRB")
	MTRB->(dbGotop())

	While MTRB->(!Eof())
		IF RecLock( "MTRB", .F. )
			MTRB->OK := _cMark
			MsUnLock()
		EndIf

		MTRB->(dbSkip())
	EndDo

	MarkBRefresh()      // força o posicionamento do browse no primeiro registro
	oMark:oBrowse:Gotop()

Return 

User Function ParamF5()

	ValidPerg()
	If Pergunte(cPerg, .T., cCadastro)

		_CarregaTrb()
	
		MarkBRefresh()      // força o posicionamento do browse no primeiro registro
		oMark:oBrowse:Gotop()
	EndIf

Return

// **************************************************************
// * 					  Aquela Básica							*
// **************************************************************
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	
	If cPerg == PADR("FB902COM", Len(SX1->X1_GRUPO), " ")
	   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3     PYME
		AADD (_aRegs, {cPerg, "01"  , "Pré-Note de "   , "" , "",  "mv_ch1", "C", TamSX3("F1_DOC")[1]	,0,    0,  "G", ""  , "mv_par01",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"SF1" , ""})
		AADD (_aRegs, {cPerg, "02"  , "Pré-Note ate "  , "" , "",  "mv_ch2", "C", TamSX3("F1_DOC")[1]	,0,    0,  "G", ""  , "mv_par02",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"SF1" , ""})	
		AADD (_aRegs, {cPerg, "03"  , "Série "         , "" , "",  "mv_ch3", "C", TamSX3("F1_SERIE")[1] ,0,    0,  "G", ""  , "mv_par03",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"   " , ""})
		
		AADD (_aRegs, {cPerg, "04"  , "Fornecedor de " , "" , "",  "mv_ch4", "C", TamSX3("A2_COD")[1]   ,0,    0,  "G", ""  , "mv_par04",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"SA2" , ""})
		AADD (_aRegs, {cPerg, "05"  , "Fornecedor ate ", "" , "",  "mv_ch5", "C", TamSX3("A2_COD")[1]   ,0,    0,  "G", ""  , "mv_par05",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"SA2" , ""})
		AADD (_aRegs, {cPerg, "06"  , "Loja de "       , "" , "",  "mv_ch6", "C", TamSX3("A2_LOJA")[1]  ,0,    0,  "G", ""  , "mv_par06",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"   " , ""})
		AADD (_aRegs, {cPerg, "07"  , "Loja de "       , "" , "",  "mv_ch7", "C", TamSX3("A2_LOJA")[1]  ,0,    0,  "G", ""  , "mv_par07",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"   " , ""})
		
		AADD (_aRegs, {cPerg, "08"  , "Data de "       , "" , "",  "mv_ch8", "D", 8                     ,0,    0,  "G", ""  , "mv_par08",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"   " , ""})
		AADD (_aRegs, {cPerg, "09"  , "Data ate "      , "" , "",  "mv_ch9", "D", 8                     ,0,    0,  "G", ""  , "mv_par09",  "" ,  ""    ,   ""   ,  ""   ,  ""    , ""   ,  ""     ,   ""    ,  ""    , ""           , ""      ,   ""        ,   ""         ,  ""    ,  ""      ,  ""  ,  ""     , ""     ,  ""   ,  ""      ,   ""     ,   ""           ,  ""    , ""   ,"   " , ""})

		
		// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
		_aHelp = {}
		//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
		AADD(_aHelp, {"01", {"Selecione o numero da pré-nota incial.  ", "                                        ", "                                        "}})
		AADD(_aHelp, {"02", {"Selecione o numero da pré-nota final.   ", "                                        ", "                                        "}})
		AADD(_aHelp, {"03", {"Informe a série das pré-notas.          ", "                                        ", "                                        "}})
		
		AADD(_aHelp, {"04", {"Informe o codigo do fornecedor inicial. ", "                                        ", "                                        "}})
		AADD(_aHelp, {"05", {"Informe o codigo do fornecedor final.   ", "                                        ", "                                        "}})
		AADD(_aHelp, {"06", {"Informe a loja do fornecedor inicial.   ", "                                        ", "                                        "}})
		AADD(_aHelp, {"07", {"Informe a loja do fornecedor final.     ", "                                        ", "                                        "}})
		
		AADD(_aHelp, {"08", {"Selecione a data da inicial de emissão  ", "das pré notas.                          ", "                                        "}})
		AADD(_aHelp, {"09", {"Selecione a data da final de emissão das", "pré notas.                              ", "                                        "}})
	
	EndIf
		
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