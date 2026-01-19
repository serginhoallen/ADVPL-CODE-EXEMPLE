#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A103VLEX
//TODO Ponto de entrada para validar a exclusão de notas fiscais caso já tenha sido enviado ordem de recebimento e feita a conferência no WMS
@author Marcelo Alberto Lauschner
@since 24/06/2018
@version 1.0
@return lRet	, boolean	, Retorna .F./.T. se a nota já foi recebida no WMS

@type function
/*/
User function A103VLEX()

	// Variáveis Array
	Local	aAreaOld	:= GetArea()
	// Variáveis Caracteres
	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro 
	Local 	cRDD 		:= "TOPCONN"
	Local	cDesc		:= ""
	Local	cKeySD1
	Local	cInNFiscal	:= cNFiscal
	Local	cInSerie	:= cSerie
	Local	cInA100For	:= cA100For
	Local	cInLoja		:= cLoja
	Local	cInTipo		:= cTipo
	// Variáveis Lógicas
	Local	lRet		:= .T.
	Local	lExistWMS	:= .F.
	// Variáveis Numéricas de Loops
	Local	iZ
	// Variáveis Numéricas 
	Local 	nPosCod   	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_COD"})
	Local 	nItem     	:= aScan(aHeader,{|x| AllTrim(x[2])=="D1_ITEM"})
	Local	nQteConf	:= 0

	// Abre a tabela de controle se existir e verifica se já houve recebimetno da nota para permitir a exclusão do Aviso
	If MsFile(cD1Tbl,, cRDD)

		DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
		(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
		dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta

		For iZ  = 1 to Len(aCols)

			nQteConf	:= 0

			If (cIdTbl)->(DbSeek(xFilial("SD1") + cNFiscal + cSerie + cA100For + cLoja + aCols[iZ,nPosCod] +aCols[iZ,nItem] ) )

				cKeySD1		:= (cIdTbl)->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)

				// Invoca função que verifica no WMS Spark o Status do Aviso	
				lExistWMS	:= !(U_AGWMSA06(cKeySD1,@nQteConf))

				// Se a quantidade do retorno for diferente do que está salvo na tabela de integração, efetua o ajuste 
				If nQteConf <>  (cIdTbl)->D1_QTDCONF
					DbSelectArea(cIdTbl)
					RecLock(cIdTbl,.F.)
					(cIdTbl)->D1_QTDCONF	:= nQteConf
					MsUnlock()
				Endif
				// Se a quantidade conferida for maior que Zero 
				If (cIdTbl)->D1_QTDCONF > 0
					lExistWMS	:= .T.
					cDesc	+=  aCols[iZ,nPosCod] +"/"
				Endif
			Endif
		Next iZ
		
		If lExistWMS
			AVISO("A103VLEX","Produtos já conferidos no WMS: " + cDesc,{"Ok"})
			lRet	:= .F.
		Else
			// Posiciona na SF1 para garantir registro correto
			DbSelectArea("SF1")
			DbSetOrder(1) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
			MsSeek(xFilial("SF1")+cInNFiscal+cInSerie+cInA100For+cInLoja+cInTipo)
			// Percorre os itens 
			DbSelectArea("SD1")
			DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			DbGoTop()
			DbSeek(xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja)
			While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja
				cKeySD1		:= SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
				// Efetua chamada para Exclusão do Aviso 
				U_AGWMSA03(5/*nInOpcX*/,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
				
				DbSelectArea("SD1")
				SD1->(DbSkip())
			Enddo
		Endif
		(cIdTbl)->(DbCloseArea())
	Endif
	RestArea(aAreaOld)

Return lRet