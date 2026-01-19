#Include "rwmake.ch"
#include "Totvs.ch"
#include "Protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc} User Function VED485
    (Rotina para cadastrar os registros de produtos da ZWM na Sequência de abastecimento (WMSA030) )
    @type  Function
    @author user
    @since 12/09/2023
    @version version
    @param param_name, param_type, param_descr
    @return return_var, return_type, return_description
    @example
    (examples)
    @see (links_or_references)
    /*/

User Function VED485()
	*************************
	Local cPerg:="VED485"
	Local lErro:=.F.
	Local lErroParam:=.F.
	
	lErroParam:=verifiPara()
	If(!lErroParam)
		If Pergunte(cPerg,.T.)

			Processa({|| lErro:=VlContagem(mv_par01,mv_par02,mv_par03,mv_par04)},"Validando quantidade da contagem..")

			If(!lErro)

				lErro:=VlDados(mv_par01,mv_par02,mv_par03,mv_par04)

				If(!lErro)
					If(Aviso("Proc. Imp. Seq. Abastecimento","Os dados coletados não tem divergências. Deseja mesmo importar estes dados para a rotina Sequência de Abastecimento(WMSA030)?",{"Sim","Não"})==1)
						Processa({|| verifiDoca(mv_par01,mv_par02,mv_par03,mv_par04) },"Verificando docas ..")
						Processa({|| fImporta(mv_par01,mv_par02,mv_par03,mv_par04) },"Importando cadastros..")
					Else
						Aviso("Proc. Imp. Seq. Abastecimento","Operação abortada",{"Ok"})
					EndIf
				EndIf

			EndIf

		Else
			Aviso("Proc. Imp. Seq. Abastecimento","Operação abortada",{"Ok"})
		Endif
	Else
		Aviso("Proc. Imp. Seq. Abastecimento","Operação abortada",{"Ok"})
	Endif

Return

/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author user
	@since 29/09/2023
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function verifiPara()
	Local lRetorno:=.F.
	Local aParametr:={}
	Local i:=1

	aadd(aParametr,"VD485PCPUL")
	aadd(aParametr,"VD485PCUNI")
	aadd(aParametr,"VD485PCCAI")
	aadd(aParametr,"VD485REABA")
	aadd(aParametr,"VD485QTMCT")
	aadd(aParametr,"VD485UNIPD")
	aadd(aParametr,"VD485DOCA")
	aadd(aParametr,"VD485NRDOC")

	While(i<=Len(aParametr))

		If(!ExisteSx6(aParametr[i]))
			Aviso("Proc. Imp. Seq. Abastecimento","O Parâmetro '"+aParametr[i]+"' não foi criado. Entre em contato com a equipe de TD/TI solicitando a criação do parâmetro.",{"Ok"})
			lRetorno:=.T.
		EndIF
		i+=1
	EndDo
	

Return lRetorno

/*/{Protheus.doc} VlContagem
	(Função para validar os dados dos registros da tabela ZWM.)
	@type  Static Function
	@author Willian Wamser
	@since 15/09/2023
	@version 1.0.0
	@param dDtInicio, Date, Data de inicio
	@param dDtFinal, Date, Data de fim
	@param cProdInici, String, Produto inicial
	@param cProdFinal, String, Produto final
	@return lRetorno, Lógico
/*/
Static Function VlDados(dDtInicio,dDtFinal,cProdInici,cProdFinal)

	Local cQuery:=""
	Local i:=1
	Local lRetorno:=.F.
	Local aDados:={}
	Local aRetErros:={}

	Private aErroProd:={}

	cQuery+=" SELECT "
	cQuery+=" 	ZWM_COD,ZWM_LOCALI"
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("ZWM") "
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_IMPORT='2'"
	cQuery+=" 	AND "
	cQuery+=" 	ZWM_DTCADA BETWEEN '"+DtoS(dDtInicio)+"' AND '"+DtoS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_COD BETWEEN '"+cProdInici+"' AND '"+cProdFinal+"' "
	cQuery+=" GROUP BY "
	cQuery+=" 	ZWM_LOCALI,ZWM_COD "

	If Select("ZWMDADOS") <> 0
		ZWMDADOS->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "ZWMDADOS"

	If(ZWMDADOS->(!Eof()))
		While ZWMDADOS->(!Eof())

			Processa({|| aDados:=DadoProdut(dDtInicio,dDtFinal,ZWMDADOS->ZWM_COD,ZWMDADOS->ZWM_LOCALI)},"Obtendo dados do produto "+ZWMDADOS->ZWM_COD+" ..")
			Processa({|| aRetErros:=VlCampReg(aDados)},"Validando dados do produto "+ZWMDADOS->ZWM_COD+" ..")

			While(i<=Len(aRetErros))
				aadd(aErroProd,aRetErros[i])
				i+=1
			EndDo
			i:=1
			ZWMDADOS->(DbSkip())

		EndDo
		If(Len(aErroProd)>0)
			lRetorno:=.T.
			Aviso("Proc. Imp. Seq. Abastecimento","Foi encontrado inconsistências nos registros feitos via a rotina 'Sequência de Abastecimento' via coletor. Refaça estes cadastros via coletor com os mesmos usuários.",{"Ok"})
			U_VED486(aErroProd)
		EndIf
	Else
		lRetorno:=.T.
		Aviso("Proc. Imp. Seq. Abastecimento","Não há registros para processar no período escolhido.",{"Ok"})
		U_VED485()
	EndIf

Return lRetorno

/*/{Protheus.doc} DadoProdut
	(Obtém os dados da ZWM010 do produto solicitado)
	@type  Static Function
	@author Willian Wamser
	@since 18/09/2023
	@version 1.0.0
	@param dDtInicio, Data, data inicial
	@param dDtFinal, Data, data final
	@param cProduto, String, código do produto
	@param cLocalizac, String, código localização
	@return aDados, Array, dados dos registros do produto selecionado
	
/*/
Static Function DadoProdut(dDtInicio,dDtFinal,cProduto,cLocalizac)

	Local cQuery:=""
	Local aDados:={}

	cQuery+=" SELECT "
	cQuery+=" 	ZWM_COD, "
	cQuery+=" 	ZWM_LOCALI, "
	cQuery+=" 	ZWM_LASTRO, "
	cQuery+=" 	ZWM_ALTURA, "
	cQuery+=" 	ZWM_QTDCX, "
	cQuery+=" 	ZWM_ESTRUT, "
	cQuery+=" 	ZWM_UM, "
	cQuery+=" 	ZWM_CDUSCA "
	cQuery+=" FROM "+RetSqlTab("ZWM")
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+=" 	AND ZWM_DTCADA BETWEEN '"+DtoS(dDtInicio)+"' AND '"+DtoS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_COD = '"+cProduto+"'
	cQuery+=" 	AND ZWM_IMPORT='2'"
	cQuery+=" 	AND ZWM_LOCALI='"+cLocalizac+"';

	If Select("ZWMDADOS2") <> 0
		ZWMDADOS2->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "ZWMDADOS2"

	While ZWMDADOS2->(!Eof())

		aadd(aDados,{ZWMDADOS2->ZWM_COD,ZWMDADOS2->ZWM_LOCALI,ZWMDADOS2->ZWM_LASTRO,ZWMDADOS2->ZWM_ALTURA,ZWMDADOS2->ZWM_QTDCX,ZWMDADOS2->ZWM_ESTRUT,ZWMDADOS2->ZWM_UM,ZWMDADOS2->ZWM_CDUSCA})

		ZWMDADOS2->(DbSkip())
	EndDo

Return aDados

/*/{Protheus.doc} VlCampReg
	(Valida o campo entre os registros.)
	@type  Static Function
	@author Willian Wamser
	@since 18/09/2023
	@version 1.0.0
	@param aDados, Array, Dados
	@return aProdIncon, Array, Produtos inconsistentes
	
/*/
Static Function VlCampReg(aDados)

	Local aProdIncon:={}
	Local j:=1
	Local i:=2
	Local xConteudo:=nil
	Local nTmSbArray:=0
	Local nPosProdut:=1
	Local nPosLocali:=2
	Local cCampo:=""
	Local lErro:=.F.

	If(Len(aDados)>0)

		nTmSbArray:=Len(aDados[1])-1

		While(i<=nTmSbArray)

			While(j<=Len(aDados))

				If(j=1)
					xConteudo:=aDados[j][i]
					j+=1
					loop
				Endif

				If(aDados[j][i]<>xConteudo)
					lErro:=.T.

					cCampo:=RtNomeCamp(i)

					aadd(aProdIncon,{aDados[j][nPosProdut],aDados[j][nPosLocali],"Campo "+cCampo+" está com o valor diferente entre o cadastro "+cvaltochar(j-1)+"° e "+cvaltochar(j)+"°."})
					Exit
					
				EndIf

				xConteudo:=aDados[j][i]
				j+=1

			EndDo

			If(lErro)
				EXIT
			EndIf

			xConteudo:=nil
			i+=1
			j:=1

		EndDo

	EndIf

	j:=2
	xConteudo:=nil
	i:=1
	aDados:={}

Return aProdIncon

/*/{Protheus.doc} RtNomeCamp
	(Função para retornar o nome dos campos.)
	@type  Static Function
	@author Willian Wamser
	@since 19/09/2023
	@version 1.0.0
	@param nNumCampo, Integer, Numero que correspondo ao campo
	@return cRetorno, String, Nome do campo
	
/*/
Static Function RtNomeCamp(nNumCampo)

	Local cRetorno:=""
	Local nPosProdut:=1
	Local nPosLocali:=2
	Local nPosLastro:=3
	Local nPosAltura:=4
	Local nPosFatCon:=5
	Local nPosEstrut:=6
	Local nPosUnMed:=7
	Local nPosUsuari:=8

	If(nNumCampo=nPosProdut)
		cRetorno:="Produto"
	ElseIf(nNumCampo=nPosLocali)
		cRetorno:="Localização"
	ElseIf(nNumCampo=nPosLastro)
		cRetorno:="Lastro"
	ElseIf(nNumCampo=nPosAltura)
		cRetorno:="Altura"
	ElseIf(nNumCampo=nPosFatCon)
		cRetorno:="Unidade por caixa"
	ElseIf(nNumCampo=nPosEstrut)
		cRetorno:="Tipo de estrutura"
	ElseIf(nNumCampo=nPosUnMed)
		cRetorno:="Unidade de medida"
	ElseIf(nNumCampo=nPosUsuari)
		cRetorno:="Usuário"
	EndIf

Return cRetorno

/*/{Protheus.doc} VlContagem
	(Função para validar a quantidade de contagens para cara registro)
	@type  Static Function
	@author Willian Wamser
	@since 15/09/2023
	@version 1.0.0
	@param param_name, param_type, param_descr
	@return dDtInicio, Date, Data de inicio
	@return dDtFinal, Date, Data de fim
/*/
Static Function VlContagem(dDtInicio,dDtFinal,cProdInici,cProdFinal)

	Local cQuery:=""
	Local nQtdMinCon:=0
	Local lRetorno:=.F.
	Local cDetalhes:=""
	Local lMostrarMsg:=.F.

	nQtdMinCon:=SuperGetMV("VD485QTMCT",.F.,2)

	cQuery+=""

	cQuery+=" SELECT "
	cQuery+=" 	ZWM_COD,ZWM_LOCALI,COUNT(ZWM_LOCALI) QTDE_CONTAGEM "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("ZWM") "
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+=" 	AND ZWM_DTCADA BETWEEN '"+DtoS(dDtInicio)+"' AND '"+DtoS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_COD BETWEEN '"+cProdInici+"' AND '"+cProdFinal+"' "
	cQuery+=" 	AND ZWM_IMPORT='2'"
	cQuery+=" GROUP BY "
	cQuery+=" 	ZWM_LOCALI,ZWM_COD "
	cQuery+=" HAVING "
	cQuery+=" 	COUNT(ZWM_LOCALI)<"+CVALTOCHAR( nQtdMinCon )+" "

	If Select("ZWMQTDCONT") <> 0
		ZWMQTDCONT->(dbCloseArea())
	EndIf

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "ZWMQTDCONT"

	lMostrarMsg:=ZWMQTDCONT->(!Eof())
	lRetorno:=lMostrarMsg

	While ZWMQTDCONT->(!Eof())

		cDetalhes+="Localização: "+AllTrim(ZWMQTDCONT->ZWM_LOCALI)+" | Produto: "+AllTrim(ZWMQTDCONT->ZWM_COD)+" | N° Contagem: "+cValToChar(ZWMQTDCONT->QTDE_CONTAGEM)+Chr(13)+Chr(10)

		ZWMQTDCONT->(DbSkip())

	EndDo

	If(lMostrarMsg)
		Aviso("Proc. Imp. Seq. Abastecimento","Foram encontrados localizações com a quantidade de contagem menor que a necessária que é "+CVALTOCHAR( nQtdMinCon )+". As localizações são: "+Chr(13)+Chr(10)+Chr(13)+Chr(10);
			+cDetalhes+Chr(13)+Chr(10)+Chr(13)+Chr(10);
			+"Realize as contagens necessárias e refaça o processamento.",{"Ok"})
	EndIf

Return lRetorno

Static Function fImporta(dDtInicio,dDtFinal,cProdInici,cProdFinal)
	
	Local cQuery:=""
	Local cEstrPulmao:=SuperGetMV("VD485PCPUL",.F.,"/C/D/") //"000002"
	Local cEstrPicUN:= SuperGetMV("VD485PCUNI",.F.,"/C/D/") //"000004"
	Local cEstrPicCX:= SuperGetMV("VD485PCCAI",.F.,"/C/D/") //"000001"
	Local cReabastec:=SuperGetMV("VD485REABA",.F.,"/C/D/") //"017"
	Local cNorma:=""
	Local aDados:={}
	Local cErWMSA030:=""
	Local aErro:={}

	Private aErros:={}

	cQuery+=" SELECT "
	cQuery+=" 	ZWM_COD, "
	cQuery+=" 	ZWM_LOCALI, "
	cQuery+=" 	ZWM_LASTRO, "
	cQuery+=" 	ZWM_ALTURA, "
	cQuery+=" 	ZWM_QTDCX, "
	cQuery+=" 	ZWM_ESTRUT, "
	cQuery+=" 	ZWM_UM "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("ZWM")
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+=" 	AND ZWM_DTCADA BETWEEN '"+DtoS(dDtInicio)+"' AND '"+DtoS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_COD BETWEEN '"+cProdInici+"' AND '"+cProdFinal+"' "
	cQuery+=" 	AND ZWM_IMPORT='2'"
	cQuery+=" GROUP BY "
	cQuery+=" 	ZWM_COD, "
	cQuery+=" 	ZWM_LOCALI, "
	cQuery+=" 	ZWM_LASTRO, "
	cQuery+=" 	ZWM_ALTURA, "
	cQuery+=" 	ZWM_QTDCX, "
	cQuery+=" 	ZWM_ESTRUT, "
	cQuery+=" 	ZWM_UM "
	cQuery+=" ORDER BY "
	cQuery+=" 	ZWM_COD, "
	cQuery+=" 	ZWM_LOCALI "


	If Select("QRYPRODIMP") != 0
		QRYPRODIMP->(dbCloseArea())
	End

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYPRODIMP",.T.,.T.)

	While QRYPRODIMP->(!Eof())
		/// Cria Picking Avulso
		IncProc("Processando Produto: " + QRYPRODIMP->ZWM_COD )
		
		cNorma:=criaNorma(QRYPRODIMP->ZWM_LASTRO,QRYPRODIMP->ZWM_ALTURA)

		If(cNorma<>'' .AND. !Empty(cNorma))

			If(QRYPRODIMP->ZWM_ESTRUT == cEstrPicUN)
				
				aadd(aDados,"01")//DC3_LOCAL
				aadd(aDados,QRYPRODIMP->ZWM_COD)//DC3_CODPRO
				aadd(aDados,cReabastec)//DC3_REABAS
				aadd(aDados,"1")//DC3_PRIEND
				aadd(aDados,"01")//DC3_ORDEM
				aadd(aDados,1)//DC3_QTDUNI
				aadd(aDados,cEstrPicUN)//DC3_TPESTR
				aadd(aDados,cNorma)//DC3_CODNOR
				aadd(aDados,"Picking Unitário")//DC3_DESPIC
				aadd(aDados,"3")//DC3_TIPSEP
				aadd(aDados,1)//DC3_NUNITI
				aadd(aDados,"1")//DC3_EMBDES
				aadd(aDados,"2")//DC3_TIPEND
				aadd(aDados,"1")//DC3_UMMOV
				aadd(aDados,100)//DC3_PERREP
				aadd(aDados,"2")//DC3_TIPREP

			ElseIf(QRYPRODIMP->ZWM_ESTRUT == cEstrPicCX)

				aadd(aDados,"01")//DC3_LOCAL
				aadd(aDados,QRYPRODIMP->ZWM_COD)//DC3_CODPRO
				aadd(aDados,cReabastec)//DC3_REABAS
				aadd(aDados,"1")//DC3_PRIEND
				aadd(aDados,"02")//DC3_ORDEM
				aadd(aDados,QRYPRODIMP->ZWM_QTDCX)//DC3_QTDUNI
				aadd(aDados,cEstrPicCX)//DC3_TPESTR
				aadd(aDados,cNorma)//DC3_CODNOR
				aadd(aDados,"Picking Caixa")//DC3_DESPIC
				aadd(aDados,"3")//DC3_TIPSEP
				aadd(aDados,1)//DC3_NUNITI
				aadd(aDados,"1")//DC3_EMBDES
				aadd(aDados,"2")//DC3_TIPEND
				aadd(aDados,"2")//DC3_UMMOV
				aadd(aDados,100)//DC3_PERREP
				aadd(aDados,"2")//DC3_TIPREP
							
			ElseIf(QRYPRODIMP->ZWM_ESTRUT == cEstrPulmao)
			
				aadd(aDados,"01")//DC3_LOCAL
				aadd(aDados,QRYPRODIMP->ZWM_COD)//DC3_CODPRO
				aadd(aDados,cReabastec)//DC3_REABAS
				aadd(aDados,"1")//DC3_PRIEND
				aadd(aDados,"03")//DC3_ORDEM
				aadd(aDados,1)//DC3_QTDUNI
				aadd(aDados,cEstrPulmao)//DC3_TPESTR
				aadd(aDados,cNorma)//DC3_CODNOR
				aadd(aDados,"Pulmao")//DC3_DESPIC
				aadd(aDados,"1")//DC3_TIPSEP
				aadd(aDados,1)//DC3_NUNITI
				aadd(aDados,"1")//DC3_EMBDES
				aadd(aDados,"1")//DC3_TIPEND
				aadd(aDados,"2")//DC3_UMMOV
								
			EndIf
		else
			Aviso("Proc. Imp. Seq. Abastecimento","A norma não foi criada e nem encontrada na tabela DC2.",{"Ok"})
		EndIf

		DBSelectArea("DC3")
		DC3->(DbSetOrder(1)) // DC3_FILIAL, DC3_CODPRO, DC3_LOCAL
		
		If(DC3->(DbSeek(xFilial("DC3")+PadR(QRYPRODIMP->ZWM_COD,TamSx3("DC3_CODPRO")[1])+"01")))
			//Alterar registro para inserir nova linha
			cErWMSA030:=U_WMSA030U(aDados)
			If(cErWMSA030<>'' .and. !Empty(cErWMSA030))
				aadd(aErro,{QRYPRODIMP->ZWM_COD,QRYPRODIMP->ZWM_LOCALI,cErWMSA030})
			Else

				ADadImpZWM(dDtInicio,;
				dDtFinal,;
				QRYPRODIMP->ZWM_COD,;
				QRYPRODIMP->ZWM_LOCALI,;
				QRYPRODIMP->ZWM_LASTRO,;
				QRYPRODIMP->ZWM_ALTURA,;
				QRYPRODIMP->ZWM_QTDCX,;
				QRYPRODIMP->ZWM_ESTRUT,;
				QRYPRODIMP->ZWM_UM)

				VinProdSBE(QRYPRODIMP->ZWM_LOCALI,QRYPRODIMP->ZWM_COD)
			EndIF
		Else
			//Inserir
			cErWMSA030:=U_WMSA030I(aDados)
			If(cErWMSA030<>'' .and. !Empty(cErWMSA030))
				aadd(aErro,{QRYPRODIMP->ZWM_COD,QRYPRODIMP->ZWM_LOCALI,cErWMSA030})
			Else

				ADadImpZWM(dDtInicio,;
				dDtFinal,;
				QRYPRODIMP->ZWM_COD,;
				QRYPRODIMP->ZWM_LOCALI,;
				QRYPRODIMP->ZWM_LASTRO,;
				QRYPRODIMP->ZWM_ALTURA,;
				QRYPRODIMP->ZWM_QTDCX,;
				QRYPRODIMP->ZWM_ESTRUT,;
				QRYPRODIMP->ZWM_UM)

				VinProdSBE(QRYPRODIMP->ZWM_LOCALI,QRYPRODIMP->ZWM_COD)
			EndIF
		EndIf		

		aDados:={}
		cNorma:=""

		QRYPRODIMP->(DbSkip())

	EndDo
	
	If(Len(aErro)>0)
		Aviso("Proc. Imp. Seq. Abastecimento","Foi encontrado inconsistências ao tentar efetuar o registro na rotina Sequência de Abastecimento (WMSA030). Gere o relatório a seguir para ver os erros.",{"Ok"})
		U_VED486(aErro)
	else
		Aviso("Proc. Imp. Seq. Abastecimento","Registros importados com sucesso!",{"Ok"})
	EndIF

Return

/*/{Protheus.doc} verifiDoca
	(Função para verificar se os produtos que serão importados tem a estrutura de Doca cadastrada na tabela DC3010.)
	@type  Static Function
	@author Willian Wamser
	@since 28/09/2023
	@version 1.0.0
/*/
Static Function verifiDoca(dDtInicio,dDtFinal,cProdInici,cProdFinal)
	
	Local cQuery:=""
	Local cQuery2:=""
	Local cEstrDoca:=SuperGetMV("VD485DOCA",.F.,"/C/D/") //"000003"

	cQuery+=" SELECT "
	cQuery+=" 	ZWM_COD "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("ZWM")
	cQuery+=" WHERE"
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+="   AND ZWM_DTCADA BETWEEN '"+DTOS(dDtInicio)+"' AND '"+DTOS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_COD BETWEEN '"+cProdInici+"' AND '"+cProdFinal+"' "
	cQuery+=" 	AND ZWM_IMPORT='2' "
	cQuery+=" GROUP BY  "
	cQuery+=" 	ZWM_COD "	

	If Select("QRYDOCAS") != 0
		QRYDOCAS->(dbCloseArea())
	End

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYDOCAS",.T.,.T.)

	While QRYDOCAS->(!Eof())

		cQuery2+=" SELECT "
 		cQuery2+=" 	R_E_C_N_O_ RECNO "
		cQuery2+=" FROM "
 		cQuery2+=" 	"+RetSqlTab("DC3")
		cQuery2+=" WHERE "
 		cQuery2+=" 	"+RetSqlCond("DC3")
 		cQuery2+=" 	AND "
 		cQuery2+=" 	DC3_TPESTR='"+cEstrDoca+"' "
		cQuery2+=" 	AND "
		cQuery2+=" 	DC3_CODPRO='"+QRYDOCAS->ZWM_COD+"'"

		If Select("QRYDC3") != 0
			QRYDC3->(dbCloseArea())
		End

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),"QRYDC3",.T.,.T.)
		
		If QRYDC3->(Eof())

			criaDoca(AllTrim(QRYDOCAS->ZWM_COD))

		EndIf
		
		cQuery2:=""
		QRYDOCAS->(DbSkip())

	EndDo

Return

/*/{Protheus.doc} nomeStaticFunction
	(long_description)
	@type  Static Function
	@author Willian Wamser
	@since 28/09/2023
	@version version
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/
Static Function criaDoca(cProduto)
	
	Local cEstrDoca:=SuperGetMV("VD485DOCA",.F.,"/C/D/") //"000003"
	Local cReabastec:=SuperGetMV("VD485REABA",.F.,"/C/D/") //"017"
	Local cNormaDoca:=SuperGetMV("VD485NRDOC",.F.,"/C/D/")
	Local cErWMSA030:=""
	Local aDados:={}
	
	aadd(aDados,"01")//DC3_LOCAL
	aadd(aDados,cProduto)//DC3_CODPRO
	aadd(aDados,cReabastec)//DC3_REABAS
	aadd(aDados,"1")//DC3_PRIEND
	aadd(aDados,"04")//DC3_ORDEM
	aadd(aDados,1)//DC3_QTDUNI
	aadd(aDados,cEstrDoca)//DC3_TPESTR
	aadd(aDados,cNormaDoca)//DC3_CODNOR
	aadd(aDados,"Doca")//DC3_DESPIC
	aadd(aDados,"3")//DC3_TIPSEP
	aadd(aDados,1)//DC3_NUNITI
	aadd(aDados,"2")//DC3_EMBDES
	aadd(aDados,"1")//DC3_TIPEND
	aadd(aDados,"1")//DC3_UMMOV
	
	//aadd(aDados,0)//DC3_PERREP

	dbSelectArea('SB1')
	SB1->(dbSetOrder(1)) //B1_FILIAL+B1_COD
	SB1->(dbSeek(xFilial('SB1')+cProduto))

	cErWMSA030:=U_WMSA030I(aDados)
	If(cErWMSA030<>'' .and. !Empty(cErWMSA030))
		Aviso("Proc. Imp. Seq. Abastecimento","Erro ao tentar criar a Sequência de Abastecimento do tipo de estrura Doca para o produto de código "+AllTrim(cProduto)+". Erro rotina Sequência de Abastecimento(WMSA030): "+cErWMSA030,{"Ok"})
	EndIf

Return

/*/{Protheus.doc} criaNorma
	(Função que verifica se existe algum registro na tabela DC2 com o lastro e altura iguais aos informados,
	 caso não existir é cadastrado e repassado o código do mesmo.)
	@type  Static Function
	@author Willian Wamser
	@since 14/09/2023
	@version 1.0.0
	@param param_name, param_type, param_descr
	@return return_var, return_type, return_description
	@example
	(examples)
	@see (links_or_references)
/*/

Static Function criaNorma(nLastro,nAltura)

	Local cQuery:=""
	Local cNorma:=""
	Local cUnitizado:=""

	cUnitizado:=SuperGetMV("VD485UNIPD",.F.,"/C/D/")

	If nLastro<>0 .or. nAltura<>0

		cQuery+=" SELECT "
		cQuery+=" 	DC2_CODNOR "
		cQuery+=" FROM "
		cQuery+=" 	"+RetSqlTab("DC2")
		cQuery+=" WHERE "
		cQuery+=" 	"+RetSqlCond("DC2")
		cQuery+="   AND DC2_LASTRO="+STR(nLastro)
		cQuery+="   AND DC2_CAMADA="+STR(nAltura)

		If Select("QRYDC2") != 0
			QRYDC2->(dbCloseArea())
		End

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYDC2",.T.,.T.)

		If QRYDC2->(Eof())

			cNorma:=NxDC2Num()//Soma1(QWMS2->DC2_CODNOR)

			Reclock("DC2",.T.)
			DC2->DC2_FILIAL:=xFilial("DC2")
			DC2->DC2_CODNOR:=cNorma
			DC2->DC2_DESNOR:="NORMA "+Alltrim(STR(nLastro))+" X "+Alltrim(STR(nAltura))
			DC2->DC2_LASTRO:=nLastro
			DC2->DC2_CAMADA:=nAltura
			DC2->DC2_CODUNI:=cUnitizado
			DC2->(MSUnlock())

		else
			cNorma:=QRYDC2->DC2_CODNOR
		Endif

	Endif

Return cNorma

/*/{Protheus.doc} User Function NxDC2Num
	(Função que pega o próximo número da sequencia da do campo DC2_CODNOR e verifica se existe na tabela DC2010.
	Caso existir pega outro número novamamente, até pegar um que não está sendo usado.)
	@type  Function
	@author Willian Wamser
	@since 14/09/2023
	@version 1.0.0
	@return return_var, return_type, return_description
/*/
Static Function NxDC2Num()

	Local cCodNorma:=""

	dbselectarea("DC2")
	DC2->(dbSetOrder(1))
	While (.T.)
		cCodNorma := cValToChar(GetSxeNum("DC2","DC2_CODNOR"))
		If !DC2->(dbSeek(xFilial("DC2") + cCodNorma))
			DC2->(rollbackSx8())
			Exit
		Endif
		DC2->(ConfirmSX8())
	Enddo

Return cCodNorma

/*/{Protheus.doc} ADadImpZWM
	(Função criada para atualizar os campos de dados de importação da ZWM.)
	@type  Static Function
	@author Willian Wamser
	@since 27/09/2023
	@version 1.0.0
	@param nRecno, Integer, Código do recno do registro para atualizar.
/*/
Static Function ADadImpZWM(dDtInicio,dDtFinal,cProduto,cEndereco,nLastro,nAltura,nQtdCaixa,cEstrutura,cUM)
	
	Local lRetorno:=.F.
	Local cQuery:=""
	Local cCodUsuari:=""

	cCodUsuari:=RetCodUsr()

	cQuery+=" SELECT "
	cQuery+=" 	R_E_C_N_O_ RECNO "
	cQuery+=" FROM "
	cQuery+=" 	"+RetSqlTab("ZWM")
	cQuery+=" WHERE "
	cQuery+=" 	"+RetSqlCond("ZWM")
	cQuery+=" 	AND ZWM_DTCADA BETWEEN '"+DtoS(dDtInicio)+"' AND '"+DtoS(dDtFinal)+"' "
	cQuery+=" 	AND ZWM_IMPORT='2' "
	cQuery+=" 	AND ZWM_COD='"+cProduto+"' "
	cQuery+=" 	AND	ZWM_LOCALI = '"+cEndereco+"' "
	cQuery+=" 	AND ZWM_LASTRO="+STR(nLastro)
	cQuery+=" 	AND ZWM_ALTURA="+STR(nAltura)
	cQuery+=" 	AND ZWM_QTDCX="+STR(nQtdCaixa)
	cQuery+=" 	AND ZWM_ESTRUT='"+cEstrutura+"' "
	cQuery+=" 	AND ZWM_UM='"+cUM+"' "

	If Select("QRYZWMIMP") != 0
		QRYZWMIMP->(dbCloseArea())
	End

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYZWMIMP",.T.,.T.)

	While QRYZWMIMP->(!Eof())
	
		DBSelectArea("ZWM")
		DbSetOrder(1)
		DBGOTO(QRYZWMIMP->RECNO)

		lRetorno:=Reclock("ZWM",.F.)
			ZWM->ZWM_CDUSIM:=cCodUsuari
			ZWM->ZWM_DTIMPO:=DDATABASE
			ZWM->ZWM_IMPORT:="1"
		ZWM->(MSUnlock())

		QRYZWMIMP->(DbSkip())

	EndDo

Return lRetorno

/*/{Protheus.doc} VinProdSBE
	(Vincula produto no cadastro de endereço da SBE010)
	@type  Static Function
	@author Willian Wamser
	@since 27/09/2023
	@version 1.0.0
	@param cEndereco, String, Endereço
	@param cProduto, String, Código do Produto
/*/

Static Function VinProdSBE(cEndereco,cProduto)

	Local cRua:=""
	Local cPredio:=""
	Local cNivel:=""
	Local cApartamen:=""

	cRua:=Subs(cEndereco,1,2)
	cPredio:=Subs(cEndereco,3,2)
	cNivel:=Subs(cEndereco,5,2)
	cApartamen:=Subs(cEndereco,7,2)
	
	cCod := Padr(cCod, TamSx3("B1_COD")[1])

	If (cNivel $ "/00/01/") ;
	.or. ((val(cPredio)>=21 .and. val(cPredio)<=42) .and. cNivel $"/02/" .and. cRua $ "/AL/AN/");
	.or. ((val(cPredio)>=22 .and. val(cPredio)<=42) .and. MOD(val(cPredio),2)=0 .and. cNivel $"/02/" .and. cRua $ "/AP/");
	.or. ((val(cPredio)>=2 .and. val(cPredio)<=20) .and. MOD(val(cPredio),2)=0 .and. cNivel $"/02/" .and. cRua $ "/AJ/") //.or. ( cNivel $ "/02/" .and. cRua $ "/AJ/")
		
		DbSelectArea("SBE")
		DBSetOrder(9)
		DBSEEK(xFilial("SBE")+cEndereco)

		Reclock("SBE" , .F.)
			SBE->BE_CODPRO:=cProduto
		SBE->(MsUnlock())

	Endif 

Return
