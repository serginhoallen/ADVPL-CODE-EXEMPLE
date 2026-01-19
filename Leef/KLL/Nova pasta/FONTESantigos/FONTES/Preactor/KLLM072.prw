#Include 'Totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KLLM072  | Autor ³ Gregory Araujo        ³ Data ³18/11/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa responsável por Gerar view Ordem de Produção      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_KLLM072()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente KLL                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function KLLM072(aParam)

	Local oProcess
	Local cPerg
	Local cCadastro	:= OemToAnsi( "View das Ordens de Produção" )
	Local aTables		:= {"SC2"}
	Local cDescRot	:= ""
	Local lScd			:= (ValType(aParam) = "A")
	Local bProcess	:= {||}
	Local dData		:= Date()
	Local cHora		:= Time()
	Local aInfoCustom	:= {}

	If lScd  // se for por schedule

		If RpcSetEnv( aParam[1], aParam[2],,,"EST","KLLM072",aTables,,,,)

			U_xConout("KLLM072 - Abertura do ambiente automatico : " ,dData , cHora)
			M072Exec(oProcess,lScd)

		Else
			U_xConout("KLLM072 - Não foi possível abrir o ambiente de rotina automática :" , dData , cHora)
		EndIf
		RpcClearEnv()

	Else // se não for por schedule
		
		cDescRot	:= " Esta rotina tem o objetivo de gerar VIEW das Ordens de Produção."
		aAdd( aInfoCustom, { "Cancelar", { |oPanelCenter| oPanelCenter:oWnd:End(), lSair := .F. }, "CANCEL" } )
		bProcess := {|oProcess| M072Exec( oProcess ) }
		oProcess := tNewProcess():New( "KLLM072",cCadastro,bProcess,cDescRot,cPerg,aInfoCustom,.T.,5,"",.T. )

	EndIf
	
Return ( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ M072Exec ³ Autor ³ Gregory Araujo        ³ Data ³11/02/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel pela query de ordem de producao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M072Exec()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oExp01 - Objeto de gravacao de log em tela                 ³±±
±±³          ³ lExp02 - Variavel de verificacao de execucao por schedule  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Importação do arquivo CSV                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KLLM072                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function M072Exec(oProcess, lScd)
	
	Local cQuery		:= ""
	Local cAliasTmp	:= GetNextAlias()
	Local dData		:= Date()
	Local cHora		:= Time()
	
	If !lScd
		oProcess:SaveLog ("Inicio da execução")	
	Else 
		U_xConout("Inicio da excução : ", dData , cHora)
	EndIf

	cQuery := "     SELECT  CONCAT(SC2.C2_NUM, CONCAT(SC2.C2_ITEM, SC2.C2_SEQUEN) ) ORDEM" 
	cQuery += "            ,SC2.C2_STATUS STATUS" 
	cQuery += "            ,SC2.C2_PRODUTO CODIGO" 
	cQuery += "            ,SB1.B1_DESC PRODUTO" 
	cQuery += "            ,SC2.C2_DATPRI  DT_INICIO" 
	cQuery += "            ,SC2.C2_DTUPROG DT_PRAZO_PROG" 
	cQuery += "            ,SC2.C2_QUANT  QUANTIDADE" 
	cQuery += "            ,SG2.G2_OPERAC SEQUENCIA_OPER" 
	cQuery += "            ,SG2.G2_DESCRI DESCRICAO_OPERACAO" 
	cQuery += "            ,SG2.G2_DEPTO  AREA_PROCESS" 
	cQuery += "            ,CONCAT( CONCAT( SC2.C2_NUM, SC2.C2_ITEM ) , CONCAT( SC2.C2_SEQUEN, SG2.G2_OPERAC)  ) GRUPO_RECURSO" 
	cQuery += "            ,SG2.G2_RECURSO RECURSO"
//	cQuery += "            , SIMULTANEO"
	cQuery += "            ,SG2.G2_SETUP  TEMPO_SETUP"
	cQuery += "            ,SG2.G2_LOTPAD LOTE_SETUP"
	cQuery += "            ,SG2.G2_TEMORI TEMPO PROCESSO"	//	CAMPO ESPECIFICO KLL
//	cQuery += "            ,QTDE_TRANSF"		
	cQuery += "            ,SC2.C2_DATPRI INICIO_OPERACAO" 
	cQuery += "            ,SC2.C2_DATAJF FIM_OPERACAO" 
	cQuery += "            ,SC2.C2_QUJE QTDE_FABRICADA" 
	cQuery += "            ,SUBSTR(SBM.BM_DESC, 1,  INSTR(SBM.BM_DESC,'-' ) -1  )  MAT_GRUPO"
	cQuery += "            ,SUBSTR(SBM.BM_DESC,  INSTR(SBM.BM_DESC,'-' )+1 )  MAT_SUBGRUPO" 
//	cQuery += "            , ESPECIF1"
//	cQuery += "            , ESPECIF2"
//	cQuery += "            , ESPECIF3"
	cQuery += "       FROM  " + RetSqlName("SC2") + " SC2"
	cQuery += "            ," + RetSqlName("SG2") + " SG2"
	cQuery += "            ," + RetSqlName("SBM") + " SBM"
	cQuery += "            ," + RetSqlName("SB1") + " SB1"
	
	cQuery += "      WHERE SC2.C2_FILIAL   = '" + xFilial("SC2") + "'"
	cQuery += "        AND SG2.G2_FILIAL   = '" + xFilial("SG2") + "'"
	cQuery += "        AND SBM.BM_FILIAL   = '" + xFilial("SBM") + "'"
	cQuery += "        AND SB1.B1_FILIAL   = '" + xFilial("SB1") + "'"
	
	cQuery += "        AND SC2.C2_PRODUTO = SG2.G2_PRODUTO"
	cQuery += "        AND SC2.C2_PRODUTO = SB1.B1_COD"
	cQuery += "        AND SB1.B1_GRUPO = SBM.BM_GRUPO"
	
	cQuery += "        AND SC2.C2_STATUS = 'N' "
	
	cQuery += "        AND SC2.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SB1.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SG2.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SBM.D_E_L_E_T_ <> '*'"

	U_KLLM070("ORDENS_PRODUCAO",cQuery)
	
	If !lScd
		oProcess:SaveLog ("View ORDENS_PRODUCAO Criada com Sucesso")	
		oProcess:SaveLog ("Fim da Execução")	
	Else 
		U_xConout("View ORDENS_PRODUCAO Criada com Sucesso", dData , cHora)
		U_xConout("Fim da Execução", dData , cHora)
	EndIF
Return
