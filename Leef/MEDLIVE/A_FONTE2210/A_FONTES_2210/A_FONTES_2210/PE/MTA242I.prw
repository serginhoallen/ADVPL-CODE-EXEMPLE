#include 'protheus.ch'
#include 'parmtype.ch'


/*/{Protheus.doc} MTA242I
//Ponto de entrada a cada item novo gerado na Desmontagem de produtos 
@author Marcelo Alberto Lauschner
@since 10/03/2019
@version 1.0
@return Nil
@type function
/*/
User function MTA242I()

	Local	iX 			:= ParamIxb[1]	// Recebe a posição do vetor do Acols em cursor
	Local	cInAdvice	:= ""
	Local	lIntSpark	:= GetNewPar("MVSPARKINT",.T.) 			//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS 
	Local	cArmIntSpk	:= GetNewPar("MVSPARKARM","01#40")		//  Criar o Parâmetro por Filial e Alterar conforme necessário, listando os armazéns que serão usados
	Local	cTpPrdInt	:= GetNewPar("MVSPARKTPI","ME#PA")		//  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")   //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS 
	Local	aCB8ITENS	:= {}
	Local	lRet		:= .T. 
	Local	cDadosEtiq	:= ""
	Local	cEstrategia	:= ""
	Local	cPriorWMS	:= "100"
	Local	cC9Carga	:= ""

	//MsgInfo(IIf(lIntSpark,"Integração Spark ativa","erro integração") + " armazém destino: " + SD3->D3_LOCAL + " Tipo produto: " + SD3->D3_TIPO + " Num Seq: " + SD3->D3_NUMSEQ)
	
	// Variáveis private da rotina mata242
	//cProduto,cLocOrig,nQtdOrig,nQtdOrigSe,cDocumento,cNumLote,cLoteDigi,dDtValid,dEmis260,cSeq,nPotencia,dDtValid2
	// Verifica se existe a integração na filial e se a linha do Acols não está deletada
	If lIntSpark .And. !aCols[iX,Len(aCols[iX])] .And. cFilAnt $ cFilExeWms
					
		// Se o armazém e o tipo de Produto estiverem habilitados para integração
		If SD3->D3_LOCAL $ cArmIntSpk .And. SD3->D3_TIPO $ cTpPrdInt

			// Avalia se o Produto já existe no WMS 
			sfCheckSB1(SD3->D3_COD)

			// Efetua chamada de Envio de Ordem de Recebimento
			U_AGWMSA14(3/*nInOpc*/,;
			.T./*lExibeItens*/,;
			SD3->D3_COD,;//SD3->(D3_DOC+D3_CF+D3_LOCAL)/*cInNumOP*/,;// 31/10/2019 - Alterado para enviar só o código de produto como agrupador
			SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF)/*cKeySD3*/,;
			SD3->D3_COD/*cInCodPrd*/,;
			SD3->D3_QUANT/*nInQteRec*/,;
			SD3->D3_LOTECTL/*cD3LOTECTL*/,;
			/*dC7DATPRF*/,;
			/*dD3DTVALID*/,;
			@cInAdvice)

			MsgInfo("Integração WMS com Aviso número " + cInAdvice,ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
			
			If Localiza(SD3->D3_COD)
				If !sfEnder(SD3->D3_NUMSEQ,SD3->D3_LOCAL,SD3->D3_COD,SD3->D3_EMISSAO)
					// Se precisar adicionar uma validação de Erro ao endereçar 
				Endif 
			Endif 	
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

/*/{Protheus.doc} sfEnder
//Função responsável pelo Endereçamento automático 
@author Marcelo Alberto Lauschner
@since 20/04/2018
@version 6
@return Logical
@param cLocalizPd, characters, descricao
@type function
/*/
Static Function sfEnder(cInNumSeq,cInLoc,cInCodPrd,dInData)

	Local		aAreaOld	:= GetArea()
	Local		cQry		:= ""
	Local 		aCabSDA    	:= {}
	Local 		aItSDB    	:= {}
	Local 		_aItensSDB 	:= {}
	Local		cLocalizPd	:= "WMS-SPARK" 	
	Local		lRet		:= .T.

	Private		lMsErroAuto := .F.
	Private 	lMsHelpAuto	:= .F.

	// Verifica se tem o Endereço cadastrado 
	DbSelectArea("SBE")
	DbSetOrder(1)
	If DbSeek(xFilial("SBE")+cInLoc+cLocalizPd)

	Else
		MsgAlert("Não foi encontrado endereço padrão para o armazém "+ cInLoc + " Endereço " + cLocalizPd)
		Return
	Endif


	//Cabeçalho com a informação do item e NumSeq que sera endereçado.
	//DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
	cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ,DA_LOTECTL,DA_QTSEGUM"
	cQry += "  FROM " + RetSqlName("SDA") + " DA "
	cQry += " WHERE D_E_L_E_T_ =' ' "
	cQry += "   AND DA_SALDO > 0 " 
	cQry += "   AND DA_FILIAL = '" + xFilial("SDA") + "'"
	cQry += "   AND DA_NUMSEQ = '" + cInNumSeq+ "'"
	cQry += "   AND DA_LOCAL = '" + cInLoc + "'"
	cQry += "   AND DA_PRODUTO = '" + cInCodPrd +  "'"

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

	While !Eof()

		//If MsgYesNo("Deseja fazer o endereçamento automático para o endereço 'WMS-SPARK'? ",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
		aCabSDA := {;
		{"DA_PRODUTO" ,QSDA->DA_PRODUTO	,Nil},;
		{"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ	,Nil}}

		//Dados do item que será endereçado
		aItSDB := {	;
		{"DB_ITEM"	  	,"0001"				,Nil},;
		{"DB_ESTORNO"  	," "	      		,Nil},;
		{"DB_LOTECTL"	,QSDA->DA_LOTECTL	,Nil},;
		{"DB_LOCAL"  	,cInLoc		   		,Nil},;
		{"DB_LOCALIZ"  	,cLocalizPd		   	,Nil},;
		{"DB_DATA"	   	,dInData			,Nil},;
		{"DB_QUANT"  	,QSDA->DA_SALDO     ,Nil}}

		Aadd(_aItensSDB,aitSDB)
		lMsErroAuto := .F.
		//Executa o endereçamento do item
		Begin Transaction
			MATA265( aCabSDA, _aItensSDB, 3)
		End Transaction

		_aItensSDB	:= {}

		If lMsErroAuto
			lRet	:= .F. 
			DisarmTransaction()
			MostraErro()
		Endif
		//Endif
		DbSelectArea("QSDA")
		DbSkip()
	Enddo
	QSDA->(DbCloseArea())

	RestArea(aAreaOld)

Return lRet	