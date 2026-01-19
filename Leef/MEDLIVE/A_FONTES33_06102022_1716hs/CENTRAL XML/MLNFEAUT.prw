#include 'totvs.ch'
#include 'topconn.ch'
#define STR0001  "Central XML - 4.2020G-10A" // Define a versão da rotina para validação

/*/{Protheus.doc} MLNFEAUT
Rotina para criar agendamento de Classifição automática de documentos 
@type function
@version 
@author Marcelo Alberto Lauschner
@since 26/10/2020
@return return_type, return_description
/*/
User function MLNFEAUT()

	Local	cEmpLog		:= "01"
	Local	cFilLog		:= "0101"
	Local	cUsrLog		:= "spark"
	Local	cPswLog		:= "spark#77"
	Local	cModLog		:= "COM"
	Local	iX,nX 
	Local	aVetor		:= {}
	Local 	aVetDev		:= {}
	Local	aEmpFilOk	:= {}
	Local	aAllFil

	Aadd(aEmpFilOk,{"010101"}) // 

	RpcSetType(3)

	//RpcSetEnv - Abertura do ambiente em rotinas automáticas ( [ cRpcEmp ] [ cRpcFil ] [ cEnvUser ] [ cEnvPass ] [ cEnvMod ] [ cFunName ] [ aTables ] [ lShowFinal ] [ lAbend ] [ lOpenSX ] [ lConnect ] ) --> lRet
	// Efetua abertura do ambiente na Empresa/Filial 01-01001001 só para iniciar as conexões 
	RPCSetEnv(cEmpLog,cFilLog,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SM0"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,.T./*lOpenSX*/)
	Sleep(5 * 1000) // Tempo para abertura

	// Obtém a listagem de empresas/Filiais do CFG para conseguir as informações de CNPJ
	aAllFil	 	:= FWLoadSM0()
	
	// Percorre as empresas/filiais
	For nX := 1 To Len(aAllFil)

		// Para cada filial percorre o vetor aEmpFilOk para validar se está manualmente ativo no Job
		For iX := 1 To Len(aEmpFilOk)
			If (Alltrim(aAllFil[nX][1]) + Alltrim(aAllFil[nX][2])) == aEmpFilOk[iX,1]
				// Verifica quais empresas/filiais tem notas na fila mesmo para rodar o Job
				If sfVerEmpFil(aAllFil[nX][18],aAllFil[nX][2])
					Aadd(aVetor,{aAllFil[nX][1],aAllFil[nX][2],aAllFil[nX][18]})
				Endif
			Endif
		Next iX
	Next nX
	cId_Log	:= RetCodUsr()

	RpcClearEnv()
	
	// Executa a chamada por filial 
	For iX := 1 To Len(aVetor)
		sfNfeAutoJob(aVetor[iX,1],aVetor[iX,2],aVetor[iX,3],cId_Log,cUsrLog,cPswLog,cModLog)
	Next ix 

Return

/*/{Protheus.doc} sfNfeAutoJob
//TODO Descrição auto-gerada.
@author marce
@since 17/09/2019
@version 1.0
@return ${return}, ${return_description}
@param cInEmp, characters, descricao
@param cInFil, characters, descricao
@param cCgcDest, characters, descricao
@param cIdLog, characters, descricao
@param cUsrLog, characters, descricao
@param cPswLog, characters, descricao
@param cModLog, characters, descricao
@type function
/*/
Static Function sfNfeAutoJob(cInEmp,cInFil,cCgcDest,cIdLog,cUsrLog,cPswLog,cModLog)

	Local	cQry
	Local	nCont		:= 0
	Local	cLogInicio	:= Time()
	Private lAutoExec	:= .T.

	RPCSetEnv(cInEmp,cInFil,cUsrLog,cPswLog ,cModLog/*cEnvMod*/,/*cFunName*/,{"SX2","SX6","SM0","SF1","SA2","SE2","SD1","SD2","SD3"}/*aTables*/,/*lShowFinal*/,/*lAbend*/,.T./*lOpenSX*/)
	Sleep(5 * 1000) // Tempo para abertura

	// Efetua verificação padrão da Central XML para checar se precisa validar notas e abrir as tabelas
	


	//ConOut("+"+Replicate("-",98)+"+")
	//ConOut(Padr("|Iniciando CTES ENTRADA AUTOMATICA Inicio: " + DTOC(Date()) + " " + Time() + " Usuario: " + cUserName  ,99) + "|" )
	//ConOut(Padr("| Empresa " + cInEmp + "  / Filial " + cInFil ,99) + "|")

	cQry := "SELECT A2_COD, A2_CGC, A2_LOJA ,XML_EMISSA,XML_CHAVE,XML_OK,COUNT(*) AS NRECSA2 "
	cQry += "  FROM CONDORXML CXML "
	cQry += " INNER JOIN " + RetSqlName("SA2") + "  SA2  "
	cQry += "    ON SA2.D_E_L_E_T_ = ' ' "
	cQry += "   AND SA2.A2_MSBLQL <> '1' "
	cQry += "   AND SA2.A2_FILIAL = '" + xFilial("SA2") + "'"
	cQry += "	AND SA2.A2_CGC <> ' ' "
	cQry += "	AND SA2.A2_CGC = CXML.XML_EMIT "
	cQry += " WHERE CXML.D_E_L_E_T_ = ' ' "
	cQry += "   AND CXML.XML_LANCAD = ' ' "
	cQry += "   AND NOT EXISTS(SELECT F1_CHVNFE "
	cQry += "                    FROM "+ RetSqlName("SF1") + " F1 "
	cQry += "                 WHERE D_E_L_E_T_ =' ' "
	cQry += "                   AND F1_CHVNFE = XML_CHAVE "
	cQry += "                   AND F1_FILIAL = '" + xFilial("SF1")+ "' )"
	cQry += "   AND CXML.XML_TIPODC = 'T' "
	cQry += "   AND CXML.XML_REJEIT = ' ' "
	cQry += "   AND CXML.XML_OK IN('  ','RV' ) " // Evita de tentar lançar notas que tenham tido algum erro ou apenas revalidação da Sefaz. 
	cQry += "   AND CXML.XML_EMISSA > '" +DTOS(Date()-180)+ "' "
	cQry += "   AND CXML.XML_DEST = '" + cCgcDest + "' "
	cQry += "   AND  CXML.XML_DEST <> CXML.XML_EMIT "
	cQry += " GROUP BY A2_COD, A2_CGC, A2_LOJA , XML_EMISSA,XML_CHAVE,XML_OK"
	cQry += " ORDER BY XML_CHAVE"

	If Select("QRYNFE") > 0
		DbSelectArea("QRYNFE")
		QRYNFE->(dbCloseArea())
	Endif

	////ConOut(cQry)

	TCQUERY cQry NEW ALIAS "QRYNFE"

	If Eof() 
		QRYNFE->(dbCloseArea())
		Return 
	Endif 

	While !QRYNFE->(EOF())

		// Atualiza a flag da chave para não travar no lançamento
		U_MLDBSLCT("CONDORXML",.F.,1)
		If DbSeek(QRYNFE->XML_CHAVE)
			RecLock("CONDORXML",.F.)
			CONDORXML->XML_OK := IIf(CONDORXML->XML_OK=="NN","N1",Iif(CONDORXML->XML_OK=="N1","N2",Iif(CONDORXML->XML_OK=="N2","N3",Iif(CONDORXML->XML_OK=="N3","N4","N1"))))
			MsUnlock()
		Endif
		QRYNFE->(dbSkip())
	Enddo
	QRYNFE->(dbCloseArea())

	cQry := "SELECT A2_COD, A2_CGC, A2_LOJA ,XML_EMISSA,XML_CHAVE,XML_OK,COUNT(*) AS NRECSA2 "
	cQry += "  FROM CONDORXML CXML "
	cQry += " INNER JOIN " + RetSqlName("SA2") + "  SA2  "
	cQry += "    ON SA2.D_E_L_E_T_ = ' ' "
	cQry += "   AND SA2.A2_MSBLQL <> '1' "
	cQry += "   AND SA2.A2_FILIAL = '" + xFilial("SA2") + "'"
	cQry += "	AND SA2.A2_CGC <> ' ' "
	cQry += "	AND SA2.A2_CGC = CXML.XML_EMIT "
	cQry += " WHERE CXML.D_E_L_E_T_ = ' ' "
	cQry += "   AND CXML.XML_LANCAD = ' ' "
	cQry += "   AND NOT EXISTS(SELECT F1_CHVNFE "
	cQry += "                    FROM "+ RetSqlName("SF1") + " F1 "
	cQry += "                 WHERE D_E_L_E_T_ =' ' "
	cQry += "                   AND F1_CHVNFE = XML_CHAVE "
	cQry += "                   AND F1_FILIAL = '" + xFilial("SF1")+ "' )"
	cQry += "   AND CXML.XML_TIPODC = 'T' "
	cQry += "   AND CXML.XML_REJEIT = ' ' "
	cQry += "   AND CXML.XML_OK IN('N1','N2','N3','N4','N5') " // Evita de tentar lançar notas que tenham tido algum erro
	cQry += "   AND CXML.XML_EMISSA > '" +DTOS(Date()-120)+ "' "
	cQry += "   AND CXML.XML_DEST = '" + cCgcDest + "' "
	cQry += "   AND  CXML.XML_DEST <> CXML.XML_EMIT "
	cQry += " GROUP BY A2_COD, A2_CGC, A2_LOJA , XML_EMISSA,XML_CHAVE,XML_OK"
	cQry += " ORDER BY XML_CHAVE"
	
	TCQUERY cQry NEW ALIAS "QRYNFE"

	While !QRYNFE->(Eof())

		U_MLDBSLCT("CONDORXML",.F.,1)
		Set Filter To 
		If DbSeek(QRYNFE->XML_CHAVE)
		
			RecLock("CONDORXML",.F.)
			CONDORXML->XML_OK := "NN"
			MsUnlock()
		
			//ConOut(Padr("|Fornecedor: " +  QRYNFE->A2_COD + " - " + QRYNFE->A2_CGC + " " +QRYNFE->XML_EMISSA,99) + "|")
			//ConOut(Padr("|Empresa   : " +  SM0->M0_CGC + " SPEDURL " + GetNewPar("MV_SPEDURL",GetNewPar("XM_SPEDURL","ERRO SPEDURL")),99) + "|")
			//ConOut(Padr("|Chave " + QRYNFE->XML_CHAVE,99) + "|")
			
			U_GravaSX1("XMLDCONDOR","01"	,1											)	// 01-Apenas NF-e Empresa
			U_GravaSX1("XMLDCONDOR","02"	,Space(TamSX3("A2_COD")[1])					)	// 02-Fornecedor de
			U_GravaSX1("XMLDCONDOR","03"	,Space(TamSX3("A2_LOJA")[1])				)	// 03-Loja
			U_GravaSX1("XMLDCONDOR","04"	,Replicate("Z",TamSX3("A2_COD")[1])			)	// 04-Fornecedor Até
			U_GravaSX1("XMLDCONDOR","05"	,Replicate("Z",TamSX3("A2_LOJA")[1])		)	// 05-Loja
			U_GravaSX1("XMLDCONDOR","06" 	,dDataBase-120								)	// 06-Emissão De
			U_GravaSX1("XMLDCONDOR","07"	,dDataBase									)	// 07-Emissão até
			U_GravaSX1("XMLDCONDOR","08" 	,5 											)	// 08-Status da Nota
			U_GravaSX1("XMLDCONDOR","09"  	,"  "										)	// 09-CNPJ Fornecedor De
			U_GravaSX1("XMLDCONDOR","10"  	,"zzzzzzzzzzzzzz"							)	// 10-CNPJ Fornecedor Até
			U_GravaSX1("XMLDCONDOR","11"  	,2											)	// 11-Conf.Sefaz Manual?
			U_GravaSX1("XMLDCONDOR","12" 	,5											)	// 12-Total Impostos XML?
			U_GravaSX1("XMLDCONDOR","13" 	,1											)	// 13-Opção Cadastro Produto
			U_GravaSX1("XMLDCONDOR","14"  	,2											)	// 14-Exibir Vinculo PC/NF?
			U_GravaSX1("XMLDCONDOR","15"  	,1											)	// 15-Filtro de Notas 1-Todas 4-SPED
			U_GravaSX1("XMLDCONDOR","16"  	,1											)	// 16-Doc.Lançado
			U_GravaSX1("XMLDCONDOR","17"  	," "										)	// 17-Somente Número Fatura CTe?
			U_GravaSX1("XMLDCONDOR","18"  	," "										)	// 18-Somente Número Fatura CTe?
			U_GravaSX1("XMLDCONDOR","19"  	,CTOD("")			 						)	// 19-Se lançado/Digitação de
			U_GravaSX1("XMLDCONDOR","20"  	,dDataBase									)	// 20-Se lançado/Digitação Até
			U_GravaSX1("XMLDCONDOR","21"  	,CTOD("") 									)	// 21-Data de Recebimento De
			U_GravaSX1("XMLDCONDOR","22"  	,dDataBase									)	// 22-Data de Recebimento Até 
			U_GravaSX1("XMLDCONDOR","23"  	,CTOD("")									)	// 21-Data de Vencimento De
			U_GravaSX1("XMLDCONDOR","24"  	,dDataBase+720								)	// 22-Data de Vencimento Até 


			// Efetiva entrada da nota
			//			(xCodEmp,xCodFil,cInIdUser	,lInExeAuto	,cInChave			,lSetEnv,lIsFranqUsr)
			U_XmlDcondor(cInEmp	,cInFil	,cIdLog		,.T.		,QRYNFE->XML_CHAVE	,		,.F.		) 
		Endif

		nCont++
		DbSelectArea("QRYNFE")
		QRYNFE->(dbSkip())
	Enddo

	QRYNFE->(dbCloseArea())



	//Zero Flag de registros que não tenham sido processados pela query acima - pois podem não ter se enquadrado no Select
	cQry := "UPDATE CONDORXML "
	cQry += "   SET XML_OK = ' '  "
	cQry += " WHERE XML_LANCAD = ' ' "
	cQry += "   AND XML_TIPODC = 'T' "
	cQry += "   AND D_E_L_E_T_= ' ' "
	cQry += "   AND XML_REJEIT =' ' "
	cQry += "   AND XML_KEYF1 = '  ' "
	cQry += "   AND XML_OK IN('NN','N1','N2','N3','N4') " // Evita de tentar lançar notas que tenham tido algum erro
	cQry += "   AND XML_EMISSA >  '" +DTOS(Date()-120)+ "' "
	cQry += "   AND XML_DEST = '" + cCgcDest + "' "

	TcSqlExec(cQry)

	//ConOut(Padr("|Final CTE Automatico " + DTOC(Date()) + " Inicio:" + cLogInicio + " Final: " + Time() + " "  + cValToChar(nCont) + " registros " ,99)+"|")
	//ConOut("+"+Replicate("-",98)+"+")

	If !U_MLCRTBLX(STR0001)
		Return
	Endif

	RpcClearEnv()

Return



/*/{Protheus.doc} sfVerEmpFil
// Função que verifica quais empresas/filiais devem ser executado o Job de Fila de processamento
@author Marcelo Alberto Lauschner
@since 17/09/2019
@version 1.0
@return ${return}, ${return_description}
@type function
/*/
Static Function sfVerEmpFil(cInCnpj,cInFil)

	Local	cQry
	Local	lRet		:= .F.
	Local	aAreaOld	:= GetArea()

	cQry := "SELECT COUNT(*) AS NRECSA2 "
	cQry += "  FROM CONDORXML CXML "
	cQry += " WHERE CXML.D_E_L_E_T_ = ' ' "
	cQry += "   AND CXML.XML_LANCAD = ' ' "
	cQry += "   AND CXML.XML_TIPODC = 'T' "
	cQry += "   AND CXML.XML_OK IN('  ') " // Evita de tentar lançar notas que tenham tido algum erro
	cQry += "   AND CXML.XML_REJEIT = ' ' "
	cQry += "   AND XML_DEST = '" +cInCnpj + "'"
	cQry += "   AND CXML.XML_DEST <> CXML.XML_EMIT "
	cQry += "   AND CXML.XML_EMISSA >  '" +DTOS(Date()-120)+ "' "
	cQry += "   AND NOT EXISTS(SELECT F1_CHVNFE "
	cQry += "                    FROM "+ RetSqlName("SF1") + " F1 "
	cQry += "                 WHERE D_E_L_E_T_ =' ' "
	cQry += "                   AND F1_CHVNFE = XML_CHAVE "
	cQry += "                   AND F1_FILIAL = '" +  cInFil + "' )"

	If Select("QRYNFE") > 0
		DbSelectArea("QRYNFE")
		QRYNFE->(dbCloseArea())
	Endif
	//MemoWrite("c:\edi\mlnfeauto_verempfil.txt",cQry )
	////ConOut(cQry)

	TCQUERY cQry NEW ALIAS "QRYNFE"

	If !Eof()
		If QRYNFE->NRECSA2 > 0
			lRet	:= .T.
		Endif
	Endif
	QRYNFE->(DbCloseArea())

	RestArea(aAreaOld)

Return lRet



