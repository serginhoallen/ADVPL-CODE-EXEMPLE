#include 'topconn.ch'
#INCLUDE 'TOTVS.CH'

/*/{Protheus.doc} MTA010MNU
Ponto de entrada para adicionar botões na Tela de Cadastro de Produtos
@type function
@version 
@author Marcelo Alberto Lauschner
@since 26/07/2020
@return return_type, return_description
/*/
User Function MTA010MNU()

    Local 	aArea 		:= GetArea()
    Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	
    // Verifica integração WMS - Spark 
	If lIntSpark .And. cFilAnt $ cFilExeWms

		// Customização WMS Spark - Integração de dados 
		If RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
			Aadd(aRotina, { OemtoAnsi("Posição Spark") ,"U_AGWMSA05(SB1->B1_COD)"	, 0 , 2, 1, nil} )
		Endif

		If GetNewPar("MVSPARKIFC",.T.) .And. RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
			Aadd(aRotina, { OemtoAnsi("Atualizar Prd Spark") ,"U_AGWMSA02()"	, 0 , 2, 1, nil} )
		EndIf

		If GetNewPar("MVSPARKIFC",.T.) .And. RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
			Aadd(aRotina, { OemtoAnsi("Carga Novos Prd Spark") ,"U_AGWMSMPR()"	, 0 , 2, 1, nil} )
		EndIf

		// If RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
		// 	Aadd(aRotina, { OemtoAnsi("Imp.Inventário Spark") ,"U_AGWMSA13()"	, 0 , 2, 1, nil} )
		// Endif


	Endif
	Aadd(aRotina, { OemtoAnsi("Replica Cadastro") ,"U_FBEST004()"	, 0 , 2, 1, nil} )
	RestArea(aArea)

Return


/*/{Protheus.doc} AGWMSMPR
//Rotina para fazer uma Carga completa de todos os Produtos para o WMS que ainda não estão cadastrados 
@author Marcelo Alberto Lauschner 
@since 07/02/2019
@version 1.0
@return Nil
@type User Function002511

/*/
User Function AGWMSMPR()
	
	If MsgYesNo("Deseja executar a rotina de integração de Produtos com Spark? ")
		Processa({|| sfExec() },"Aguarde! Enviando dados para o WMS ..")
	Endif
		
Return 


/*/{Protheus.doc} sfExec
//Executa a consulta de produtos que ainda não estão integrados e roda a função de integração para cada produto
@author Marcelo Alberto Lauschner 
@since 07/02/2019
@version 1.0
@return Nil 
@type Static Function
/*/
Static Function sfExec()

	Local	aAreaSB1		:= SB1->(GetArea())
	Local	cQry	
	Local	cTpPrdInt		:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	nCont			:= 0
	Local	nTot			:= 0
	Local	cTime			:= "Hora Inicio " + DTOC(Date()) + " - " + Time() + CRLF 

	cQry := "SELECT B1.R_E_C_N_O_ B1RECNO "
	cQry += "  FROM " + RetSqlName("SB1") + " B1 "
	cQry += " WHERE D_E_L_E_T_ = ' ' " 
	cQry += "   AND B1_FILIAL = '" + xFilial("SB1")+ "'"
	cQry += "   AND B1_TIPO IN " + FormatIn(cTpPrdInt,"#")
	//cQry += "   AND B1_MSBLQL <> '1' "
	//cQry += "   AND NOT EXISTS (SELECT B1_COD FROM T_SPARK_SB1_" + cEmpAnt + " A WHERE A.B1_COD = B1.B1_COD )"
	If MsgYesNo("Enviar somente produtos novos, ainda não integrados no WMS?")
		cQry += "   AND  NOT EXISTS (SELECT A.B1_COD FROM T_SPARK_SB1_" + cEmpAnt + " A WHERE A.B1_COD = B1.B1_COD AND A.D_E_L_E_T_ = ' ' AND A.B1_FILIAL = '"+cFilAnt+"' )"
	Endif 
	cQry += " ORDER BY B1_COD "

	TcQuery cQry New Alias "QSB1"
	
	Count To nTot 
	
	ProcRegua(nTot)
	
	DbSelectArea("QSB1")
	DbGotop()
	While !Eof()
		nCont++
		DbSelectArea("SB1")
		DbGoto(QSB1->B1RECNO)
	
		IncProc(cValToChar(nCont) + "/" + cValToChar(nTot) +  " - Processando produto " + SB1->B1_COD)
		
		U_AGWMSA02(.T./*lExecAuto*/,.F. /*lIsNewPrd*/)
		
		//If Mod(nCont,100) == 0
		// 	If MsgYesNo("Deseja parar neste limite de 100 registros?")
		// 		Exit
		// 	Endif
		//Endif
		
		DbSelectArea("QSB1")
		DbSkip()
	Enddo
	QSB1->(DbCloseArea())
	cTime  	+= "Quantidade registros processados " + cValToChar(nCont) + CRLF 
	cTime	+= "Hora Final " + DTOC(Date()) + " - " + Time() 
	MsgInfo(cTime,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
	RestArea(aAreaSB1)

Return 


