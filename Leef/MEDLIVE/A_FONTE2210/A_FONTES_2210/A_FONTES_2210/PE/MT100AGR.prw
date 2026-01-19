#include 'totvs.ch'

/*/{Protheus.doc} MT100AGR
//Ponto de entrada após Inclusão/Classificação da Nota fiscal de Entrada
@author Marcelo Alberto Lauschner
@since 24/06/2018
@version 1.0
@return Nil
@type User Function
/*/
User Function MT100AGR()

	// Variáveis Array
	Local	aAreaOld	:= GetArea()
	// Variáveis Caractere
	Local	cInNFiscal	:= cNFiscal
	Local	cInSerie	:= cSerie
	Local	cInA100For	:= cA100For
	Local	cInLoja		:= cLoja
	Local	cInTipo		:= cTipo
	Local	cKeySD1		:= ""
	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local	cEspNfInt	:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro
	Local 	cRDD 		:= "TOPCONN"
	// Variáveis Lógicas
	Local	lExistTbl	:= .F.
	Local	lExistWMS	:= .F.
	// Variáveis Numéricas
	Local	nInOpcX		:= IIf(IIf(Type("INCLUI") == "L",INCLUI,.F.),3,IIf(l103Class,4,2)) 	// 2=Visual 3=Inclui 4=Altera 5=Exclui
	Local	nQteConf	:= 0
	// Exclusão é tratado no PE A103VLEX.PRW

	// Não executa a validação se por acaso a chamada vier de um lançamento de nota de CTE
	If Type("CESPECIE") == "C" .And. !(Alltrim(CESPECIE) $ cEspNfInt)
		RestArea(aAreaOld)
		Return
	Endif

	// Abre a tabela de controle se existir e verifica se já houve recebimetno da nota para permitir a exclusão do Aviso
	If MsFile(cD1Tbl,, cRDD)
		DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
		(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
		dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta
		lExistTbl	:= .T.
	Endif
	// Posiciona na SF1 para garantir registro correto
	DbSelectArea("SF1")
	DbSetOrder(1) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
	If MsSeek(xFilial("SF1")+cInNFiscal+cInSerie+cInA100For+cInLoja+cInTipo)

		// Percorre os itens
		DbSelectArea("SD1")
		DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		DbGoTop()
		DbSeek(xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja)
		While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja
			cKeySD1		:= SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
			nQteConf	:= 0
			If lExistTbl

				// Efetua chamada que verifica se o Produto já existe no WMS
				sfCheckSB1()

				DbSelectArea(cIdTbl)
				If DbSeek(cKeySD1)
					// Invoca função que verifica no WMS Spark o Status do Aviso
					lExistWMS	:= !(U_AGWMSA06(cKeySD1,@nQteConf))

					// Se a quantidade do retorno for diferente do que está salvo na tabela de integração, efetua o ajuste
					If nQteConf <>  (cIdTbl)->D1_QTDCONF
						DbSelectArea(cIdTbl)
						RecLock(cIdTbl,.F.)
						(cIdTbl)->D1_QTDCONF	:= nQteConf
						MsUnlock()
					Endif

					If (cIdTbl)->D1_QTDCONF == 0 // Somente se ainda não tiver sido conferido atualiza o Aviso
						U_AGWMSA03(nInOpcX,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
					Endif
				Else
					U_AGWMSA03(nInOpcX,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
				Endif
			Else
				U_AGWMSA03(nInOpcX,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
			Endif

			// Efetua o endereçamento automático para WMS-SPARK
			//If Localiza(SD1->D1_COD)
			//	sfEnder(SD1->D1_NUMSEQ/*cInNumSeq*/,SD1->D1_LOCAL/*cInLoc*/,SD1->D1_COD/*cInCodPrd*/,SD1->D1_DTDIGIT/*dInData*/)
			//Endif

			DbSelectArea("SD1")
			SD1->(DbSkip())
		Enddo

		// Efetua o endereçamento automático para WMS-SPARK
		If (nInOpcX == 3 .Or. nInOpcX == 4) .And. MsgYesNO("Deseja fazer o endereçamento dos produtos desta nota automaticamente agora?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
			sfEndDoc(SF1->F1_FORNECE/*cInCli*/,SF1->F1_LOJA/*cInLoja*/,SF1->F1_SERIE/*cInSerie*/,SF1->F1_DOC/*cInDoc*/,"WMS-SPARK"/*cInLocPad*/)
		Endif

	Endif
	If lExistTbl
		(cIdTbl)->(DbCloseArea())
	Endif



	RestArea(aAreaOld)

Return


/*/{Protheus.doc} sfCheckSB1
//Função que verifica se o produto já está integrado ao WMS ou não
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return Nil
@type Static Function
/*/
Static Function sfCheckSB1()

	Local	aAreaOld	:= GetArea()
	Local	nRecSF1		:= SF1->(Recno())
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
	If DbSeek(xFilial("SD1")+SD1->D1_COD)

	Else

		// Posiciono na SB1 para garantir o funcionamento correto da função AGWMSA02
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+SD1->D1_COD)
		// Efetua chamada para cadastrar o produto no WMS
		U_AGWMSA02()

	Endif

	(cIdTbl)->(DbCloseArea())
	RestArea(aAreaOld)

Return



/*/{Protheus.doc} sfEnder
Função para verificar se deverá fazer o endereçamento do produto
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInNumSeq, character, param_description
@param cInLoc, character, param_description
@param cInCodPrd, character, param_description
@param dInData, date, param_description
@return return_type, return_description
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

/*/{Protheus.doc} sfEndereca
Função para endereçar automaticamente a nota fiscal
@type function
@version
@author Marcelo Alberto Lauschner
@since 01/08/2020
@param cInCli, character, param_description
@param cInLoja, character, param_description
@param cLocalizPd, character, param_description
@return return_type, return_description
/*/
Static Function sfEndDoc(cInCli,cInLoja,cInSerie,cInDoc,cLocalizPd)

	Local	cQry		:= ""
	Local 	aCabSDA    	:= {}
	Local 	aItSDB    	:= {}
	Local 	_aItensSDB 	:= {}

	Private	lMsErroAuto := .F.

	//Cabeçalho com a informação do item e NumSeq que sera endereçado.
	 //mv_par01 - Bloqueia Data Validade Vencida   1 - Sim 2 - Nao  ³
    U_GravaSx1(Padr("MTA265",Len(SX1->X1_GRUPO)),"01",2)
    //mv_par02 - Sugere Localizacoes              1 - Sim 2 - Nao  ³
    U_GravaSx1(Padr("MTA265",Len(SX1->X1_GRUPO)),"02",2)

	cQry := "SELECT DA_PRODUTO,DA_NUMSEQ,DA_DATA,DA_SALDO,DA_NUMSEQ"
	cQry += "  FROM " + RetSqlName("SDA") + " DA "
	cQry += " WHERE D_E_L_E_T_ =' ' "
	cQry += "   AND DA_SALDO > 0 "
	cQry += "   AND DA_FILIAL = '" + xFilial("SDA") + "'"
	cQry += "   AND DA_SERIE = '"+cInSerie+"' "
	cQry += "   AND DA_DOC = '" +cInDoc+"' "
	cQry += "   AND DA_LOJA = '" + cInLoja+ "'"
	cQry += "   AND DA_CLIFOR = '" + cInCli + "' "

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QSDA",.T.,.F.)

	While !Eof()

		aCabSDA := {;
			{"DA_PRODUTO" ,QSDA->DA_PRODUTO		,Nil},;
			{"DA_NUMSEQ"  ,QSDA->DA_NUMSEQ		,Nil}}

		//Dados do item que será endereçado
		aItSDB := {;
			{"DB_ITEM"	  	,"0001"	,Nil},;
			{"DB_ESTORNO"  	," "	      		,Nil},;
			{"DB_LOCALIZ"  	,cLocalizPd		   	,Nil},;
			{"DB_DATA"	   	,STOD(QSDA->DA_DATA),Nil},;
			{"DB_QUANT"  	,QSDA->DA_SALDO     ,Nil}}

		Aadd(_aItensSDB,aitSDB)
		lMsErroAuto := .F.
		//Executa o endereçamento do item
		Begin Transaction
			MATA265( aCabSDA, _aItensSDB, 3)
		End Transaction

		_aItensSDB	:= {}

		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
		Else
			//MsgAlert("Processamento Ok!" + QSDA->DA_PRODUTO + " - " + QSDA->DA_NUMSEQ)
		Endif

		DbSelectArea("QSDA")
		DbSkip()
	Enddo
	QSDA->(DbCloseArea())

	If  MsgNoYes("Deseja fazer a verificação da Data de Validade de Lotes agora?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
        lEnd    := .F. 
        Processa({|lEnd| BloqData(.T.)},OemToAnsi("Verificando Data de Validade dos Lotes"),OemToAnsi("Verificando Lotes com data de validade vencida ..."),.F.)
    Endif 

Return
