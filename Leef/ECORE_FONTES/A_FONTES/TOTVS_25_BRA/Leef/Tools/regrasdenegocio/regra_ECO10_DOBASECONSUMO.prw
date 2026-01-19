Static Function WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole,cCliente )

	Local nX			:= 0
	Local nY			:= 0
	// Local cProdCNB		:= ""
	Local cQuery		:= ""
	Local cAliasCNB		:= GetNextAlias()
	Local aRet			:= {}
	Local aCampos		:= {}
	Local aQuery		:= {}
	Local lAchou		:= .F.
	Local cProdMed		:=""

// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
	aAdd(aCampos,{"CNB_CC"     ,"CNB_CLVL"       ,"CNB_ITEMCT"     ,"CNB_EC05DB"     ,"CNB_EC06DB"     ,"CNB_EC07DB"     ,"CNB_EC08DB"    ,"CNB_EC09DB"		,"CNB_CLORCD" 	,"CNB_CLORCC"	 ,"CNB_OPERC"	 ,"CNB_OPERC"    } )
	aAdd(aCampos,{"SZ3->Z3_CC" ,"SZ3->Z3_CLVL"   ,"SZ3->Z3_ITEMCT" ,"SZ3->Z3_EC05DB" ,"SZ3->Z3_EC06DB" ,"SZ3->Z3_EC07DB" ,"SZ3->Z3_EC08DB","SZ3->Z3_EC09DB" ,"SZ3->Z3_CLORCD" ,"SZ3->Z3_CLORCC","SZ3->Z3_OPERC","SZ3->Z3_OPERD"} )
	aAdd(aCampos,{"SB1->B1_CC" ,"SB1->B1_CLORCAM","SB1->B1_ITEMCC" ,"SB1->B1_EC05DB" ,"SB1->B1_EC06DB" ,"SB1->B1_EC07DB" ,"SB1->B1_EC08DB","SB1->B1_EC09DB" ,"SB1->B1_CLORCD" ,"SB1->B1_CLORCC","SB1->B1_OPERC","SB1->B1_OPERD"} )

	For nX := 1 to Len( aCampos[1] )

		lAchou := .F.

		//1o nivel  - CONTRATO
		If !Empty( cContrato ) // Caso haja contrato

			aAdd( aQuery,cProduto )
			aAdd( aQuery,cRole )

			For nY := 1 to 2

				If !lAchou

					// Faz a busca pelo Role ou pelo Produto
					cQuery := " SELECT CNB_CC,"
					cQuery += "        CNB_CLVL,"
					cQuery += "        CNB_ITEMCT,"
					cQuery += "        CNB_EC05DB,"
					cQuery += "        CNB_EC06DB,"
					cQuery += "        CNB_EC07DB,"
					cQuery += "        CNB_EC08DB,"
					cQuery += "        CNB_EC09DB,"
					cQuery += "        CNB_CLORCD,"
					cQuery += "        CNB_CLORCC,"
					cQuery += "        CNB_OPERC,"
					cQuery += "        CNB_PRODUT,"
					cQuery += "        CNB_OPERD"
					cQuery += "  FROM " + RetSQLName("CNB")
					cQuery += " WHERE CNB_FILIAL  = '" + xFilial("CNB") + "'"
					cQuery += "   AND CNB_CONTRA  = '" + cContrato + "'"
					cQuery += "   AND CNB_REVISA  = '" + cRevisao + "'"
					cQuery += "   AND CNB_PRODUT  = '" + aQuery[nY] + "'"
					cQuery += "   AND D_E_L_E_T_ <> '*'"
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )

					IF !EOF()
						cProdMed:= (cAliasCNB )-> CNB_PRODUT
					END

					If !Empty( ( cAliasCNB )->&( aCampos[CNB,nX] ) ) // CNB->CNB_CC
						aAdd( aRet,( cAliasCNB )->&( aCampos[CNB,nX] ) )
						lAchou	:= .T.
					EndIf

					( cAliasCNB )->( dbCloseArea() )

				EndIf

			Next nY

			//2o nivel - ACCOUNT ID
			If !lAchou // Se nao encontrou na CNB, procura na SZ3

				dbSelectArea("SZ3")
				dbSetOrder(1)
				If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )

					If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
						aAdd( aRet,&(aCampos[SZ3,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf

			//3o nivel
			If !lAchou .and.!empty(cProdMed) // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO

				dbSelectArea("SB1")
				dbSetOrder(1)

				If dbSeek( xFilial("SB1") + PadR( cProdMed,TamSX3("B1_COD")[1] ) )

					If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
						aAdd( aRet,&(aCampos[SB1,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf
			//--------------------------------------------------------
			//4o nivel
			//--------------------------------------------------------
			If !lAchou // Se nao encontrou na SZ3, procura na SB1

				dbSelectArea("SB1")
				dbSetOrder(1)

				If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )

					If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
						aAdd( aRet,&(aCampos[SB1,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf

		Else // NAO TEM CONTRATO INFORMADO

			//--------------------------------------------------------
			//2o nivel --ACCOUNT ID
			//--------------------------------------------------------
			dbSelectArea("SZ3")
			dbSetOrder(1)
			If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )

				If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
					aAdd( aRet,&(aCampos[SZ3,nX]) )
					lAchou	:= .T.
				EndIf

			EndIf

		EndIf

		//--------------------------------------------------------
		//3o nivel -- PRODUTO (PESSOA - PROTHEUSITEMID)
		//--------------------------------------------------------
		If !lAchou // Se nao achou, procura na SB1

			dbSelectArea("SB1")
			dbSetOrder(1)

			If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )

				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf

			EndIf

		EndIf

		If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
			aAdd( aRet,"" )
		EndIf

	Next nX

	Aadd(aRet,"") //unid orcamentaria
	cUnidOrc:=Posicione("SA1",1,xFilial("SA1")+cCliente+"01","A1_UNIORC")
	If Empty(cUnidOrc)

		dbSelectArea("SZ3")
		dbSetOrder(1)
		If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
			If !Empty(Z3_UNIDORC)
				cUnidOrc:=Z3_UNIDORC
			End
		EndIf
	End
	If Empty(cUnidOrc)
		cUnidOrc:=cCliente
	End
	aRet[UNIDORC]:=cUnidOrc   //pos 13

Return( aRet )






974293;10800
974391;16200
981234;3600
981472;18000
976759;10800
981235;14400
980977;21600
974341;14400
974897;25200
974687;21600
975181;7200
981236;19800
981237;3600
981238;6000
981473;21600
976760;3600
980988;18000
975190;10800
974938;14400
981474;18000
981239;4500
981240;10800
975289;17100
980990;3600
980992;14400
981241;2100
975192;28800
974945;21600
976761;3600
975288;9000
978068;10800
977943;10800
981475;18000
976436;28800
976780;7200
977370;10800
981008;14400
978072;10800
981476;18000
976438;14400
977326;10800
981010;14400
981477;3600
977964;7200
978081;25200
976440;28800
977322;18000
981015;7200
976994;25200
978083;7200
977969;3600
981478;21600
976442;28800
977305;18000
981017;3600
981029;10800
976995;28800
978086;14400
977977;14400
980431;9000
981479;14400
976444;28800
977284;21000
981039;25200
979375;10800
984402;7200
980442;3600
981481;18000
982234;28800
981043;7200
978379;19800
979376;7200
981482;21600
984401;3600
982235;28800
981049;7200
981050;7200
978664;5400
979378;7200
981483;21600
984400;3600
980459;9000
982236;28800
979538;14400
981054;18000
979380;3600
981484;25200
984399;7200
982237;28800
979532;11700
981057;7200
979383;3600
981485;25200
982239;28800
979530;3600
981059;14400
981060;7200
980009;6000
982334;28800
982147;28800
984412;5400
984495;7200
981068;10800
981069;14400
981496;21600
982335;28800
982149;21600
987244;7200
984496;7200
984640;7200
984668;3600
981073;7200
981074;3600
981075;10800
981498;15900
982338;28800
986825;18000
982154;28800
984497;10800
981501;10800
982344;28800
985223;7200
986832;18000
986834;7200
982155;7200
987246;14400
987248;7200
982371;6600
982343;28800
986837;14400
982156;28800
984498;7200
982517;10800
986665;28800
986842;7200
986844;7200
986845;14400
987221;21600
987255;7200
986106;16200
986252;7200
986254;9000
986667;28800
986846;21600
986847;3600
987222;25200
987265;3600
986094;18000
986257;7200
986258;3600
986670;28800
986851;21600
986852;3600
986853;3600
987223;14400
987266;7200
987273;7200
986085;23400
986262;14400
986263;3600
986264;3600
987224;21600
987249;7200
987477;19800




	 SELECT '01' EMPRESA,SZ2.Z2_FILIAL,SZ2.Z2_MEDICAO,SZ2.R_E_C_N_O_ RECSZ,SZ2.Z2_PRODUTO,SZ2.Z2_ROLE,SZ2.Z2_ONCALL,SZ2.Z2_HORAS,SZ2.Z2_DATA,SZ2.Z2_CLIENTE,SZ2.Z2_LOJA,SZ2.Z2_CONTRAT,SZ2.Z2_REVISA,SZ2.Z2_CATCODE,SZ2.Z2_GERAME,SZ2.Z2_USERID,SZ2.Z2_DTENV,SZ2.Z2_DTREC,SZ2.Z2_PROMED,SZ2.Z2_DTINI,SZ2.Z2_DTFIM,SZ2.Z2_MASTER
	 FROM  SZ2010  SZ2  
	 WHERE  SZ2.D_E_L_E_T_<>'*'
	 AND SZ2.Z2_DATA BETWEEN '20230501' AND '20230601' 
	 AND (SZ2.Z2_EC10 = '000579-0019' OR SZ2.Z2_MASTER = '000579-0019')
	 Union all 
 	 SELECT '02' EMPRESA,SZ2.Z2_FILIAL,SZ2.Z2_MEDICAO,SZ2.R_E_C_N_O_ RECSZ,SZ2.Z2_PRODUTO,SZ2.Z2_ROLE,SZ2.Z2_ONCALL,SZ2.Z2_HORAS,SZ2.Z2_DATA,SZ2.Z2_CLIENTE,SZ2.Z2_LOJA,SZ2.Z2_CONTRAT,SZ2.Z2_REVISA,SZ2.Z2_CATCODE,SZ2.Z2_GERAME,SZ2.Z2_USERID,SZ2.Z2_DTENV,SZ2.Z2_DTREC,SZ2.Z2_PROMED,SZ2.Z2_DTINI,SZ2.Z2_DTFIM,SZ2.Z2_MASTER
	 FROM  SZ2020 SZ2  
	 WHERE  SZ2.D_E_L_E_T_<>'*' 
	 AND SZ2.Z2_DATA BETWEEN '20230501' AND '20230601' 
	 AND (SZ2.Z2_EC10 = '000579-0019' OR SZ2.Z2_MASTER = '000579-0019')
	 Union all
 	 SELECT '03' EMPRESA,SZ2.Z2_FILIAL,SZ2.Z2_MEDICAO,SZ2.R_E_C_N_O_ RECSZ,SZ2.Z2_PRODUTO,SZ2.Z2_ROLE,SZ2.Z2_ONCALL,SZ2.Z2_HORAS,SZ2.Z2_DATA,SZ2.Z2_CLIENTE,SZ2.Z2_LOJA,SZ2.Z2_CONTRAT,SZ2.Z2_REVISA,SZ2.Z2_CATCODE,SZ2.Z2_GERAME,SZ2.Z2_USERID,SZ2.Z2_DTENV,SZ2.Z2_DTREC,SZ2.Z2_PROMED,SZ2.Z2_DTINI,SZ2.Z2_DTFIM,SZ2.Z2_MASTER
	 FROM  SZ2030 SZ2  
	 WHERE  SZ2.D_E_L_E_T_<>'*' 
	 AND SZ2.Z2_DATA BETWEEN '20230501' AND '20230601' 
	 AND (SZ2.Z2_EC10 = '000579-0019' OR SZ2.Z2_MASTER = '000579-0019')
	 Union all
	 SELECT '05' EMPRESA,SZ2.Z2_FILIAL,SZ2.Z2_MEDICAO,SZ2.R_E_C_N_O_ RECSZ,SZ2.Z2_PRODUTO,SZ2.Z2_ROLE,SZ2.Z2_ONCALL,SZ2.Z2_HORAS,SZ2.Z2_DATA,SZ2.Z2_CLIENTE,SZ2.Z2_LOJA,SZ2.Z2_CONTRAT,SZ2.Z2_REVISA,SZ2.Z2_CATCODE,SZ2.Z2_GERAME,SZ2.Z2_USERID,SZ2.Z2_DTENV,SZ2.Z2_DTREC,SZ2.Z2_PROMED,SZ2.Z2_DTINI,SZ2.Z2_DTFIM,SZ2.Z2_MASTER
	 FROM  SZ2050 SZ2  
	 WHERE  SZ2.D_E_L_E_T_<>'*' 
	 AND SZ2.Z2_DATA BETWEEN '20230501' AND '20230601' 
	 AND (SZ2.Z2_EC10 = '000579-0019' OR SZ2.Z2_MASTER = '000579-0019')
