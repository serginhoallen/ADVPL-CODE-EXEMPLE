#Include 'Totvs.ch'

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������Ŀ��
���Funcao    � KLLM077  | Autor � Gregory Araujo        � Data �15/02/2016���
�������������������������������������������������������������������������Ĵ��
���Descricao � Programa responsavel por Gerar view Roteiros               ���
�������������������������������������������������������������������������Ĵ��
���Sintaxe   � U_KLLM077()                                                ���
�������������������������������������������������������������������������Ĵ��
���Parametros�                                                            ���
�������������������������������������������������������������������������Ĵ��
���Retorno   �                                                            ���
�������������������������������������������������������������������������Ĵ��
��� Uso      � Especifico Cliente KLL                                     ���
�������������������������������������������������������������������������Ĵ��
���                          ULTIMAS ALTERACOES                           ���
�������������������������������������������������������������������������Ĵ��
���Programador � Data   � Motivo da Alteracao                             ���
�������������������������������������������������������������������������Ĵ��
���            �        �                                                 ���
��������������������������������������������������������������������������ٱ�
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������*/
User Function KLLM077(aParam)

	Local oProcess
	Local cPerg
	Local cCadastro	:= OemToAnsi( "View de Roteiros" )
	Local aTables	:= {"SG2, SB1, SBM"}
	Local cDescRot	:= ""
	Local lScd		:= (ValType(aParam) = "A")
	Local bProcess	:= {||}
	Local dData		:= Date()
	Local cHora		:= Time()
	Local aInfoCustom	:= {}

	If lScd  // se for por schedule

		If RpcSetEnv( aParam[1], aParam[2],,,"PCP","KLLM077",aTables,,,,)

			U_xConout("KLLM077 - Abertura do ambiente automatico : " ,dData , cHora)
			M077Exec(oProcess,lScd)

		Else
			U_xConout("KLLM077 - N�o foi poss�vel abrir o ambiente de rotina autom�tica :" , dData , cHora)
		EndIf
		RpcClearEnv()

	Else // se n�o for por schedule
		
		cDescRot	:= "Esta rotina tem o objetivo de gerar VIEW de Roteiros."
		aAdd( aInfoCustom, { "Cancelar", { |oPanelCenter| oPanelCenter:oWnd:End(), lSair := .F. }, "CANCEL" } )
		bProcess := {|oProcess| M077Exec( oProcess ) }
		oProcess := tNewProcess():New( "KLLM077",cCadastro,bProcess,cDescRot,cPerg,aInfoCustom,.T.,5,"",.T. )

	EndIf
	
Return ( Nil )
/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������Ŀ��
���Funcao    � M077Exec � Autor � Gregory Araujo	   		� Data �11/02/2016���
�������������������������������������������������������������������������Ĵ��
���Descricao � Funcao responsavel pela query de Roteiros                  ���
�������������������������������������������������������������������������Ĵ��
���Sintaxe   � M075Exec()                                                 ���
�������������������������������������������������������������������������Ĵ��
���Parametros� Arquivo selecionado                                        ���
�������������������������������������������������������������������������Ĵ��
���Retorno   � Importa��o do arquivo CSV                                  ���
�������������������������������������������������������������������������Ĵ��
��� Uso      � KLLM077                                                    ���
��������������������������������������������������������������������������ٱ�
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������*/
Static Function M077Exec(oProcess, lScd)
	
	Local cQuery		:= ""
	Local cAliasTmp	:= GetNextAlias()
	Local dData		:= Date()
	Local cHora		:= Time()
	
	If !lScd
		oProcess:SaveLog ("Inicio da execu��o")	
	Else 
		U_xConout("Inicio da excu��o : ", dData , cHora)
	EndIf
	cQuery := "     SELECT  SG2.G2_PRODUTO CODIGO_PRODUTO " 
	cQuery += "            ,SB1.B1_DESC    DESCRICAO_PRODUTO "
	cQuery += "            ,SG2.G2_OPERAC  SEQUENCIA_OPER"
	cQuery += "            ,SG2.G2_DESCRI  DESCRICAO_OPERACAO" 
	cQuery += "            ,SG2.G2_DEPTO   AREA_TRABALHO" 
	cQuery += "            ,SG2.G2_RECURSO RECURSO"
	cQuery += "            ,'' SIMULTANEO"		//	CAMPO ESPECIFICO KLL 
	cQuery += "            ,SG2.G2_SETUP   TEMPO_SETUP"
	cQuery += "            ,SG2.G2_LOTPAD  LOTE_SETUP"
	cQuery += "            ,SG2.G2_TEMPCRO TEMPO PROCESSO"	//	CAMPO ESPECIFICO KLL
	cQuery += "            ,'' QTDE_TRANSF"	
	cQuery += "            ,SUBSTRING_INDEX(BM_DESC, '-', 1 ) MAT_GRUPO"
	cQuery += "            ,SUBSTRING_INDEX(BM_DESC, '-', -1) MAT_SUBGRUPO" 
	cQuery += "            ,'' ESPECIF1"
	cQuery += "            ,'' ESPECIF2"
	cQuery += "            ,'' ESPECIF3"
	
	cQuery += "       FROM  " + RetSqlName("SC2") + " SC2"
	cQuery += "            ," + RetSqlName("SG2") + " SG2"
	cQuery += "            ," + RetSqlName("SBM") + " SBM"
	cQuery += "            ," + RetSqlName("SB1") + " SB1"
	cQuery += "      WHERE SG2.G2_FILIAL   = '" + xFilial("SG2") + "'"
	cQuery += "        AND SBM.BM_FILIAL   = '" + xFilial("SBM") + "'"
	cQuery += "        AND SB1.B1_FILIAL   = '" + xFilial("SB1") + "'"
	
	cQuery += "        AND SG2.G2_PRODUTO = SB1_B1_COD"
	cQuery += "        AND SB1.B1_GRUPO = SBM_BM_GRUPO"
	
	cQuery += "        AND SG2.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SB1.D_E_L_E_T_ <> '*'"
	cQuery += "        AND SBM.D_E_L_E_T_ <> '*'"
	cQuery += "   ORDER BY SC2.C2_SEQUEN"
		
	U_KLLM070("ROTEIROS",cQuery)
	
	If !lScd
		oProcess:SaveLog ("View ROTEIROS Criada com Sucesso")	
		oProcess:SaveLog ("Fim da Execu��o")	
	Else 
		U_xConout("View ROTEIROS Criada com Sucesso", dData , cHora)
		U_xConout("Fim da Execu��o", dData , cHora)
	EndIf

Return
