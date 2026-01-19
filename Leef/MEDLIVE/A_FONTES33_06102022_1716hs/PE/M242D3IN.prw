#include 'protheus.ch'
#include 'parmtype.ch'
////³ Ponto de Entrada criado para possibilitar a alteração do registro de origem na D3 - Cabecalho da desmontagem ³

/*/{Protheus.doc} M242D3IN
// Ponto de Entrada no cabeçalho da gravação da SD3 da requisição
@author Marcelo Alberto Lauschner
@since 10/03/2019
@version 1.0
@return ${return}, ${return_description}
@type function
/*/
User function M242D3IN()
	
	Local	cInAdvice	:= ""
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	aCB8ITENS	:= {}
	Local	lRet		:= .T. 
	Local	cDadosEtiq	:= ""
	Local	cEstrategia	:= ""
	Local	cPriorWMS	:= "100"
	

	// Variáveis private da rotina mata242
	//cProduto,cLocOrig,nQtdOrig,nQtdOrigSe,cDocumento,cNumLote,cLoteDigi,dDtValid,dEmis260,cSeq,nPotencia,dDtValid2
	//MsgInfo(IIf(lIntSpark,"Integração Spark ativa","erro integração") + " armazém origem: " + cLocOrig + " Tipo produto: " + SD3->D3_TIPO + " Num Seq: " + SD3->D3_NUMSEQ)
	If lIntSpark .And. cFilAnt $ cFilExeWms
		 		
		// Se o armazém de Origem estiver no WMS e o tipo de Produto estiver integrado ao WMS Spark
		// Gera ordem de Separação para o Produto que será desmontado  
		If cLocOrig	$ cArmIntSpk .And. SD3->D3_TIPO $ cTpPrdInt

			Aadd(aCB8ITENS,{;
			SD3->D3_COD,;
			SD3->D3_QUANT,;
			SD3->D3_NUMSEQ,;
			SD3->D3_LOTECTL})	

			DbSelectArea("NNR")
			DbSetOrder(1)
			If NNR->(FieldPos("NNR_XWMSES")) <> 0 
				DbSeek(xFilial("NNR")+SD3->D3_LOCAL)
				cEstrategia	:=	Alltrim(NNR->NNR_XWMSES)
			Endif 

			lRet := U_AGWMSA07((cFilAnt+SD3->D3_DOC+SD3->D3_NUMSEQ),;
			aCB8ITENS,;
			cDadosEtiq	/*cInComent*/,;
			cPriorWMS	/*cInPrio*/,;
			cEstrategia	/*cInStrategyName*/,;
			/*cInDeliveryDate*/,;
			/*lInStartPicking*/,;
			/*lInCompleteOnly*/,;
			/*lInSepByCluster*/,;
			/*lInIsVAS*/ ,;
			/*cDestination*/,;
			SD3->D3_DOC)

		Endif		
	Endif

Return



/*/{Protheus.doc} sfCheckSB1
//Função que verifica se o produto já está integrado ao WMS ou não
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfCheckSB1(cInCod)

	Local	aAreaOld	:= GetArea()
	Local	nInOpcX		:= 4		// 2=Visual 3=Inclui 4=Altera 5=Exclui
	Local	cKeySD1		:= ""
	Local	cQry	
	Local	lMarcou		:= .F. 
	Local	nCont
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 
	Local	cB1Tbl		:= GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
	Local 	cRDD 		:= "TOPCONN"

	// Efetua abertura da tabela 
	DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
	(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
	dbSetIndex(cB1Tbl+"1")

	// Verifica se o produto da Nota fiscal já está integrado ao WMS 
	DbSelectArea(cIdTbl)
	If DbSeek(xFilial("SB2")+cInCod)

	Else

		// Posiciono na SB1 para garantir o funcionamento correto da função AGWMSA02 
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+cInCod)
		// Efetua chamada para cadastrar o produto no WMS 
		U_AGWMSA02()
	Endif

	(cIdTbl)->(DbCloseArea())
	RestArea(aAreaOld)

Return 

