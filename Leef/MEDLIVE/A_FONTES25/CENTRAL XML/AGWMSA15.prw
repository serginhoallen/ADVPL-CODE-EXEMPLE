#include 'protheus.ch'
#include 'topconn.ch'

/*/{Protheus.doc} AGWMSA15
// Rotina para leitura dos avisos no WMS e efetuar a atualização do status no ERP
@author Marcelo Alberto Lauschner
@since 13/06/2020
@version 1.0
@return lRet	, boolean	, Retorna .F./.T. se a nota já foi recebida no WMS
@type User Function
/*/
User function AGWMSA15()
	Local	cEmpLog		:= "01"
	Local	cFilLog1	:= "0101"
	Local	cUsrLog		:= "spark"
	Local	cPswLog		:= "spark#77"
	Local	cModLog		:= "COM"

	RpcSetType(3)

	RPCSetEnv(cEmpLog,cFilLog1,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SM0"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,.T./*lOpenSX*/)
	sfExec()
	RpcClearEnv()

	
Return


Static Function sfExec()

	// Variáveis Array
	Local	aAreaOld	:= GetArea()
	// Variáveis Caracteres
	Local	cD1Tbl		:= GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
	Local	cIdTbl		:= GetNextAlias() // Usa outro Id de Tabela para evitar erro
	Local 	cRDD 		:= "TOPCONN"
	Local	cKeySD1
	Local   cQry 		:= ""
	Local   cSD1DocAtu	:= ""

	// Variáveis Lógicas
	Local	lRet		:= .T.
	Local	lExistWMS	:= .F.
	Local  	lFinishWms	:= .F.
Local iW:=0
	// Variáveis Numéricas de Loops
	Local	iZ,iSb
	Local	nQteConf		:= 0
	Local 	cRetAdviceInfo	:= ""

	Local	lIntSpark		:= GetNewPar("MVSPARKINT",.T.) 					//	Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
	Local	cEspNfInt		:= GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
	Local	cFilExeWms		:= GetNewPar("MVSPARKFIL","01001001")  			//  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
	Private lAutoExec		:= .T. // Variável necessária

	// Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
	If !lIntSpark
		RestArea(aAreaOld)
		Return lRet
	Endif

	// Verifica no parâmetro MVSPARKFI se a
	If !(cFilAnt $ cFilExeWms)
		//Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
		RestArea(aAreaOld)
		Return lRet
	Endif



	// Abre a tabela de controle se existir e verifica se já houve recebimetno da nota para permitir a exclusão do Aviso
	If MsFile(cD1Tbl,, cRDD)

		DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
		(cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
		dbSetIndex(cD1Tbl+"1")	 //acrescenta a ordem de indice para a área aberta


		// Valido as pré-notas para liberar o status para classificação

		cQry := "SELECT D1.D1_FILIAL,D1.D1_DOC,D1.D1_SERIE,D1.D1_FORNECE,D1.D1_LOJA,D1.D1_COD,D1.D1_ITEM,D1.D1_QUANT,D1.D1_QTSEGUM,D1.D1_LOTECTL,"
		cQry += "       F1.F1_CHVNFE,"
		cQry += "       SPKD1.ADVICENUMB "
		cQry += "  FROM " + RetSqlName("SD1") + " D1 "
		cQry += " INNER JOIN " + cD1Tbl + " SPKD1 "
		cQry += "    ON SPKD1.D_E_L_E_T_ = ' ' "
		cQry += "   AND SPKD1.FINISHED NOT IN('GOODS_TO_COME','OVERLOAD','FINISHED') " //
		cQry += "   AND SPKD1.D1_QUANT != SPKD1.D1_QTDCONF " // Só itens que não tiveram ajuste ainda
		cQry += "   AND SPKD1.D1_COD = D1.D1_COD "
		cQry += "   AND SPKD1.D1_ITEM = D1.D1_ITEM "
		cQry += "   AND SPKD1.D1_DOC = D1.D1_DOC "
		cQry += "   AND SPKD1.D1_SERIE = D1.D1_SERIE "
		cQry += "   AND SPKD1.D1_FORNECE = D1.D1_FORNECE "
		cQry += "   AND SPKD1.D1_LOJA = D1.D1_LOJA "
		cQry += "   AND SPKD1.D1_FILIAL = '"+xFilial("SD1") + "' "
		cQry += " INNER JOIN " + RetSqlName("SF1") + " F1 "
		cQry += "    ON F1.D_E_L_E_T_ = ' ' "
		cQry += "   AND F1.F1_CHVNFE = SPKD1.F1_CHVNFE "
		cQry += "   AND F1.F1_STATUS = ' ' " // Pre-nota
		cQry += "   AND F1.F1_DOC = D1.D1_DOC "
		cQry += "   AND F1.F1_SERIE = D1.D1_SERIE "
		cQry += "   AND F1.F1_FORNECE = D1.D1_FORNECE "
		cQry += "   AND F1.F1_LOJA = D1.D1_LOJA "
		cQry += "   AND F1.F1_FILIAL = '"+xFilial("SF1") + "' "
		cQry += " WHERE D1.D_E_L_E_T_ = ' ' "
		cQry += "   AND D1.D1_DTDIGIT >= '" + DTOS(dDataBase-60) + "' " // Considera prenotas dos últimos 2 meses
		cQry += "   AND D1.D1_FILIAL = '" + xFilial("SD1") + "' "
		cQry += " ORDER BY F1.F1_CHVNFE,D1.D1_ITEM"

		//MemoWrite("C:\edi\agwmsa15_2.txt",cQry)

		TcQuery cQry New Alias "QSD1"

		lFinishWms	:= .F.

		While QSD1->(!Eof())

			nQteConf		:= 0
			cRetAdviceInfo	:= ""
			
			// Se mudar o Número da nota ou se a nota estiver finalizada executa todos os itens. 
			If cSD1DocAtu <> QSD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) .Or. lFinishWms
			
				cSD1DocAtu	:= QSD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)


				If (cIdTbl)->(DbSeek(QSD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM) ))

					cKeySD1		:= (cIdTbl)->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)

					// Invoca função que verifica no WMS Spark o Status do Aviso
					//							cKeySD1,nQtdConf,lExibeItens,lAtuSD1,lInFinish)
					lFinishWms	:= .F.

					// Efetua chamada do status do Aviso de Recebimento para retornar informar
					U_AGWMSA06(cKeySD1,@nQteConf,.F.,.F.,@lFinishWms,@cRetAdviceInfo)


					// Se a quantidade do retorno for diferente do que está salvo na tabela de integração, efetua o ajuste
					DbSelectArea(cIdTbl)
					RecLock(cIdTbl,.F.)
					(cIdTbl)->D1_QTDCONF	:= nQteConf
					If lFinishWms
						(cIdTbl)->FINISHED	:= cRetAdviceInfo
					Endif
					MsUnlock()
				Endif


			Endif

			DbSelectArea("QSD1")
			DbSkip()
		Enddo
		QSD1->(DbCloseArea())

		cRecebe	:= ""
		cRecebe	:= StrTran(Iif(File("xmusrxmln_"+cEmpAnt+".usr"),MemoRead("xmusrxmln_"+cEmpAnt+".usr"),GetNewPar("XM_USRXMLN","")),"/","#")	// Muda pra #
		cRecebe	:= StrTran(cRecebe,";","#")
		cRecebe	:= StrTran(cRecebe,"|","#")
		cRecebe	:= StrTran(cRecebe," ","#")
		cRecebe	:= StrTran(cRecebe,"-","#")
		cRecebe	:= StrTran(cRecebe,"\","#")
		aOutMails	:= StrTokArr(cRecebe,"#")
		cRecebe	:= ""
		For iW := 1 To Len(aOutMails)
			If iW > 1
				cRecebe += ";"
			Endif
			cRecebe	+= Alltrim(UsrRetMail(aOutMails[iW]))
		Next

		cQry := "SELECT F1.F1_CHVNFE,"
		cQry += "       SUM(CASE WHEN SPKD1.FINISHED IN('GOODS_TO_COME','OVERLOAD','FINISHED') THEN 1 ELSE 0 END) N_GOOD,  "
		cQry += "       SUM(CASE WHEN SPKD1.FINISHED NOT IN('GOODS_TO_COME','OVERLOAD','FINISHED') THEN 1 ELSE 0 END) N_FALTA "
		cQry += "  FROM " + RetSqlName("SD1") + " D1 "
		cQry += " INNER JOIN " + cD1Tbl + " SPKD1 "
		cQry += "    ON SPKD1.D_E_L_E_T_ = ' ' "
		cQry += "   AND SPKD1.D1_COD = D1.D1_COD "
		cQry += "   AND SPKD1.D1_ITEM = D1.D1_ITEM "
		cQry += "   AND SPKD1.D1_DOC = D1.D1_DOC "
		cQry += "   AND SPKD1.D1_SERIE = D1.D1_SERIE "
		cQry += "   AND SPKD1.D1_FORNECE = D1.D1_FORNECE "
		cQry += "   AND SPKD1.D1_LOJA = D1.D1_LOJA "
		cQry += "   AND SPKD1.D1_FILIAL = '"+xFilial("SD1") + "' "
		cQry += " INNER JOIN " + RetSqlName("SF1") + " F1 "
		cQry += "    ON F1.D_E_L_E_T_ = ' ' "
		cQry += "   AND F1.F1_CHVNFE = SPKD1.F1_CHVNFE "
		cQry += "   AND F1.F1_STATUS = ' ' " // Pre-nota
		cQry += "   AND F1.F1_DTDIGIT >= '" + DTOS(dDataBase-60) + "' " // Considera prenotas dos últimos 2 meses
		cQry += "   AND F1.F1_DOC = D1.D1_DOC "
		cQry += "   AND F1.F1_SERIE = D1.D1_SERIE "
		cQry += "   AND F1.F1_FORNECE = D1.D1_FORNECE "
		cQry += "   AND F1.F1_LOJA = D1.D1_LOJA "
		cQry += "   AND F1.F1_FILIAL = '"+xFilial("SF1") + "' "
		cQry += " WHERE D1.D_E_L_E_T_ = ' ' "
		cQry += "   AND D1.D1_DTDIGIT >= '" + DTOS(dDataBase-60) + "' " // Considera prenotas dos últimos 2 meses
		cQry += "   AND D1.D1_FILIAL = '" + xFilial("SD1") + "' "
		cQry += " GROUP BY F1.F1_CHVNFE "
		cQry += " HAVING SUM(CASE WHEN SPKD1.FINISHED NOT IN('GOODS_TO_COME','OVERLOAD','FINISHED') THEN 1 ELSE 0 END) = 0 "
		cQry += "   AND SUM(CASE WHEN SPKD1.FINISHED IN('GOODS_TO_COME','OVERLOAD','FINISHED') THEN 1 ELSE 0 END) > 0 "
		//MemoWrite("C:\edi\agwmsa15_3.txt",cQry)

		TcQuery cQry New Alias "QSD1"

		While QSD1->(!Eof())

			// Se houveram itens conferidos e não houveram itens faltantes atualiza a chave eletronica na Central XML como Recebida
			If QSD1->N_GOOD > 0 .And. QSD1->N_FALTA == 0 .And. GetNewPar("XM_FRNQPOR",.F.)

				U_DbSelArea("CONDORXML",.F.,1)
				If DbSeek(QSD1->F1_CHVNFE)
					If Empty(CONDORXML->XML_DTRCTO)

						StaticCall(XMLDCONDOR,sfAtuXmlOk,"DR",,,/*cMsgAux*/,/*nLinXml*/,QSD1->F1_CHVNFE/*cInChave*/,.F./*lAtuOk*/,,cRecebe)

					Endif
				Endif
			Endif
			DbSelectArea("QSD1")
			DbSkip()
		Enddo
		QSD1->(DbCloseArea())

	Endif

	(cIdTbl)->(DbCloseArea())

	RestArea(aAreaOld)

Return lRet

/*lRetTransf	:= sfTransfArm(QSD1->D1_COD,; /cProd
						QSD1->B1_DESC,; //cDescri
						QSD1->B1_UM,; //cUM
						QSD1->D1_LOCAL,; //cLocOri
						"01",; //cLocDes
						"",; //cLocaliz
						QSD1->D1_LOTECTL,;//cLote
						CTOD(""),;//dDatVal
						(cIdTbl)->D1_QTDCONF,; //nQuant
						0 )//nQte2UM
*/


/*/{Protheus.doc} sfTransfArm
Função para efetuar a transferencia entre armazéns
@type function
@version
@author Marcelo Alberto Lauschner
@since 14/06/2020
@param cProd, character, param_description
@param cDescri, character, param_description
@param cUM, character, param_description
@param cLocOri, character, param_description
@param cLocDes, character, param_description
@param cLocaliz, character, param_description
@param cLote, character, param_description
@param dDatVal, date, param_description
@param nQuant, numeric, param_description
@param nQte2UM, numeric, param_description
@return return_type, return_description
/*/
Static Function sfTransfArm(cProd,cDescri,cUM,cLocOri,cLocDes,cLocaliz,cLote,dDatVal,nQuant,nQte2UM)

	Local 		aAreaOld		:= GetArea()
	Local 		nOpcAuto		:= 3
	Local 		cNextNumSeq		:= ""
	Local   	lRet			:= .F.
	Private 	lMsErroAuto

	Begin Transaction // Teste de Inclusao

		cNDoc	:= GetSXENum("SD3","D3_DOC")
		//Cabecalho a Incluir
		aAuto 	:= {}
		aItem	:= {}
		Aadd(aAuto,{cNDoc,dDataBase}	) 	//Cabecalho
		//
		/*O Campos necessarios sao:
				Titulo     Campo      Tipo Tamanho Decimal
				---------- ---------- ---- ------- -------
				Prod.Orig. D3_COD      C        15       0
				Desc.Orig. D3_DESCRI   C        30       0
				UM Orig.   D3_UM       C         2       0
				Armazem Or D3_LOCAL    C         2       0
				Endereco O D3_LOCALIZ  C        15       0
				Prod.Desti D3_COD      C        15       0
				Desc.Desti D3_DESCRI   C        30       0
				UM Destino D3_UM       C         2       0
				Armazem De D3_LOCAL    C         2       0
				Endereco D D3_LOCALIZ  C        15       0
				Numero Ser D3_NUMSERI  C        20       0
				Lote       D3_LOTECTL  C        10       0
				Sub-Lote   D3_NUMLOTE  C         6       0
				Validade   D3_DTVALID  D         8       0
				Potencia   D3_POTENCI  N         6       2
				Quantidade D3_QUANT    N        12       3
				Qt 2aUM    D3_QTSEGUM  N        12       2
				Estornado  D3_ESTORNO  C         1       0
				Sequencia  D3_NUMSEQ   C         6       0
				Lote Desti D3_LOTECTL  C        10       0
				Validade D D3_DTVALID  D         8       0
				Item Grade D3_ITEMGRD  C         3       0
		Observação D3_OBSERVA  C        30       0*/

		//Itens a Incluir
		Aadd(aItem,cProd								) 	//D3_COD 		(Origem)
		Aadd(aItem,cDescri								)  	//D3_DESCRI 	(Origem)
		Aadd(aItem,cUM									) 	//D3_UM  		(Origem)
		Aadd(aItem,cLocOri								) 	//D3_LOCAL  	(Origem)
		Aadd(aItem,cLocaliz								)   //D3_LOCALIZ    (Origem)
		Aadd(aItem,cProd								) 	//D3_COD  		(Destino)
		Aadd(aItem,cDescri								)  	//D3_DESCRI    	(Destino)
		Aadd(aItem,cUM									)   //D3_UM  		(Destino)
		Aadd(aItem,cLocDes								)   //D3_LOCAL  	(Destino)
		Aadd(aItem,cLocaliz								)   //D3_LOCALIZ    (Destino)
		Aadd(aItem,""									)   //D3_NUMSERI
		Aadd(aItem,cLote								)   //D3_LOTECTL	(Origem)
		Aadd(aItem,""									)   //D3_NUMLOTE
		Aadd(aItem,dDatVal								)   //D3_DTVALID
		Aadd(aItem,0									) 	//D3_POTENCI
		Aadd(aItem,nQuant								)   //D3_QUANT
		Aadd(aItem,nQte2UM								)   //D3_QTSEGUM
		Aadd(aItem,""									)   //D3_ESTORNO
		Aadd(aItem,CriaVar("D3_NUMSEQ")					)   //D3_NUMSEQ
		Aadd(aItem,cLote								)   //D3_LOTECTL	(Destino)
		Aadd(aItem,dDatVal								)   //D3_DTVALID	(Destino)
		Aadd(aItem,""									)   //D3_ITEMGRD	(Item grade)
		Aadd(aitem,Padr("AGWMSA15.WMS-SPARK TRANSF.AUT. DE " + Alltrim(cLocOri) + " P/" + Alltrim(cLocDes),TamSX3("D3_OBSERVA")[1])		)	//D3_OBSERVA

		aadd(aAuto,aItem)


		lMsErroAuto := .F.

		MSExecAuto({|x,y| mata261(x,y)},aAuto,nOpcAuto)

		If !lMsErroAuto
			//ConOut("Incluido com sucesso! " + cNDoc)
			If !lAuto
				MsgInfo("Transferência com sucesso! Número Doc: " +cNDoc)
			Endif
			lRet	:= .T.
		Else
			//ConOut("Erro na inclusao!")
			lRet	:= .F.
			MostraErro()
			DisarmTransaction()
		EndIf
		//ConOut("Fim  : "+Time())
	End Transaction

	RestArea(aAreaOld)

Return lRet
