#INCLUDE "MATA310.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "dbtree.ch"
#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB101COM ºAutor ³Mauricio C.Dani   a	   ³Data ³  28/10/15  º±±
±±³Unidade   ³ TRS              ³ Contato ³mauricio.dani@totvs.com.br     ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Transferencia entre filiais.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB101COM(aDadosTransf,aDadosOri,aDadosDest,aTeses,cNumPed,cOper2,cPedido,cFilDel,aVlrProd)

	Local aFiliais := {}
	Local _nI := 0
	Local _nMau := 0
	Private aPrdGamb := aVlrProd
	Private _cOper2 := cOper2
	Private _cNmPed := cNumPed
	Private l310PODER3:= .F.
	Private _cAtlPed  := cPedido
	Private _cAltFil  := cFilDel
	Private cDir:=""
	Private cNome:="FB101COM"
	Private cDirLoc:=""
	Private _cServInt
	Private _cLogInt:=""

	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
	ErrorBlock(oLastError)
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE

		If GetMV("MV_BASEINT") == "P"
			_cServInt := "IntegracaoServer.dbo."
		Else
			_cServInt := "IntegracaoServer_Prototipo.dbo."	
		EndIf
		ConOut("##Iniciando processo de transferencia entre filiais - FB101COM")

		// Tive que fazer assim pois utilizando o filtro e varrendo a tabela SM0 dava erro no retorno.
		Aadd(aFiliais,{'0101','01','04551794000132','1080147532    ','Santa Cruz do Sul-RS - Matriz            '})	
		Aadd(aFiliais,{'0102','01','04551794000809','255089430     ','Cunha Pora-SC - Filial 07                '})
		Aadd(aFiliais,{'0103','01','04551794001376','1550091937    ','Venancio Aires-RS - Filial 10            '})
		Aadd(aFiliais,{'0104','01','04551794001104','1550091481    ','Venancio Aires-RS - Filial 02            '})
		Aadd(aFiliais,{'0105','01','04551794001457','1550092410    ','Venancio Aires-RS - Filial 12            '})
		Aadd(aFiliais,{'0107','01','04551794001708','1550104559    ','Venancio Aires-RS - Marjan               '})
		Aadd(aFiliais,{'0108','01','04551794001880','1080205400    ','Santa Cruz do Sul - RS - Filial Varzea   '})


		For _nMau := 1 to Len(aDadosTransf)
			aTesPar := {}		
			lTesOrig   := .T.
			lTesDest   := .T.



			AADD(aTesPar, {aTeses[_nMau,3]} )
			AADD(aTesPar, {aTeses[_nMau,2]} )

			If A310VldTes(aDadosTransf[_nMau,1],aDadosTransf[_nMau,6],.T.,aTesPar,@lTesOrig,@lTesDest)
				lRet := .T.
			Else
				//u_EnviaWF('A310VldTes','Erro na validação da TES no registro: ' + aDadosTransf[_nMau,2] + " - " + aDadosTransf[_nMau,8], Alltrim(GetMv("ML_EMSKA2")))
				lRet := .F.
			EndIf

			If lRet .AND. FindFunction("AvalBlqLoc") .AND. !AvalBlqLoc(aDadosOri[_nMau,6],aDadosOri[_nMau,7],aTesPar[1,1],.T.,aDadosDest[_nMau,6],aDadosDest[_nMau,7],aTesPar[2,1],aDadosTransf[_nMau,1],aDadosTransf[_nMau,6],"")
				lRet := .T.
			ELse
				lRet := .F.	
			EndIf


			aVldTOk := {0,"","",0,""}
			aVldTOk[1] := 2 //lPTerc   // Poder de terceiros - parâmetro?
			aVldTOk[2] := aTeses[_nMau,2]  // codigo TES SAIDA
			aVldTOk[3] := '02'  //cCondPag // Código condição de pagamento.
			aVldTOk[4] := 1 //nValTes  // TES - 1 ou 2 - 1 = saida | 2 = entrada
			aVldTOk[5] := aTeses[_nMau,1]  // código TES entrada

			cCliente 	 := aDadosTransf[_nMau,08]
			cLojaCli 	 := aDadosTransf[_nMau,09]
			cFornece 	 := aDadosTransf[_nMau,10]
			cLojaFornece := aDadosTransf[_nMau,11]

			If lRet .AND. A310TOk(aDadosTransf[_nMau,1],aDadosOri[_nMau,6],aDadosOri[_nMau,7],aDadosTransf[_nMau,7],aDadosDest[_nMau,7],aFiliais,aVldTOk,@cCliente,@cLojaCli,@cFornece,@cLojaFornece, aDadosTransf[_nMau,04], aDadosTransf[_nMau,05] )
				lRet := .T.
			Else
				lRet := .F.
			EndIf


		Next _nMau	


		If lRet
			ConOut("##Passou das validações.")

			aProcOk := {0,"",0,"","",0,""}
			aProcOk[1] := 2//lPTerc
			aProcOk[2] := '02'//cCondPag
			aProcOk[3] := 4//nSugPre
			aProcOk[4] := aTeses[1,3]
			aProcOk[5] := 'SPED'//cEspecie
			aProcOk[6] := 1 //nGeraDoc
			aProcOk[7] := aTeses[1,2]
			If cPaisLoc == "BRA"
				A310Proc(aDadosTransf,aProcOk,aFiliais)
			Else
				A310ProcLoc(aDadosTransf,aProcOk,aFiliais)
			EndIf
		EndIf
		ErrorBlock(oLastError)
		RECOVER
		_cLogInt += oLastError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return


Static Function A310VldTes(cFilOrig,cFilDest,lValida,aTesPar,lTesOrig,lTesDest)
	Local aAreaAnt  := GetArea()
	Local aAreaSF4  := SF4->(GetArea())
	Local lRet      := .T.
	Local cFilBkp   := cFilAnt // Armazena a filial corrente

	Default lValida  := .T.
	Default lTesOrig := .T.
	Default lTesDest := .T.
	Default cFilOrig := ""
	Default cFilDest := ""


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida TES de Transferencia entre Filiais                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF4")
	If lValida
		//Carrega Filial Origem e Destino
		cFilAnt  := cFilOrig
		cFilOrig := xFilial("SF4")
		cFilAnt  := cFilDest
		cFilDest := xFilial("SF4")

		// Restaura a filial corrente
		cFilAnt  := cFilBkp

		// Verifica se a Tes esta cadastrada na Filial Origem
		If lRet .And. !MsSeek(cFilOrig+aTesPar[1,1])
			//u_EnviaWF(STR0037,STR0038 + aTesPar[1,1] + STR0060 + cFilOrig + STR0061, Alltrim(GetMv("ML_EMSKA2")))

			lRet := .F.
		EndIf
		// Verifica se a Tes esta cadastrada na Filial Destino
		If lRet .And. !MsSeek(cFilDest+aTesPar[2,1])

			//u_EnviaWF(STR0037,STR0038 + aTesPar[2,1] + STR0062 + cFilDest + STR0061, Alltrim(GetMv("ML_EMSKA2")))

			lRet := .F.
		EndIf
		// Verifica se o TES pode ser utilizada na operacao
		If lRet .And. !(MAAVALTES("S",aTesPar[1,1]) .And. MAAVALTES("E",aTesPar[2,1]))
			If !MAAVALTES("S",aTesPar[1,1])
				//u_EnviaWF("Tes não pode ser utilizada.",aTesPar[1,1], Alltrim(GetMv("ML_EMSKA2")))
			EndIf

			If !MAAVALTES("S",aTesPar[2,1])
				//u_EnviaWF("Tes não pode ser utilizada.",aTesPar[2,1], Alltrim(GetMv("ML_EMSKA2")))
			EndIf

			lRet := .F.
		EndIf
		// Validacao para o campo F4_PODER3
		If l310PODER3
			If lRet .And. MsSeek(cFilOrig+aTesPar[1]) .And. (SF4->F4_PODER3 == 'N' .Or. SF4->F4_PODER3 == ' ')
				//Aviso(STR0037,STR0038+ aTesPar[1] + " " + STR0070, {STR0069}) // "A TES " ### "de entrada selecionada não possui configuração para controlar PODER DE TERCEIROS, por isso não sera possivel realizar a transferencia !"

				//u_EnviaWF(STR0037,STR0038+ aTesPar[1] + " " + STR0070, Alltrim(GetMv("ML_EMSKA2")))

				lRet := .F.
			EndIf
			If lRet .And. MsSeek(cFilDest+aTesPar[2]) .And. (SF4->F4_PODER3 == 'N' .Or. SF4->F4_PODER3 == ' ')
				//Aviso(STR0037,STR0038+ aTesPar[2] + " " + STR0071, {STR0069}) // "A TES " ### "de saida selecionada não possui configuração para controlar PODER DE TERCEIROS, por isso não sera possivel realizar a transferencia !"

				//u_EnviaWF(STR0037,STR0038+ aTesPar[2] + " " + STR0071, Alltrim(GetMv("ML_EMSKA2")))

				lRet := .F.
			EndIf
			If lRet .And. MsSeek(cFilOrig+aTesPar[1]) .And. SF4->F4_PODER3 <> 'D'
				//Aviso(STR0037,STR0038+ aTesPar[1] + " " + STR0072, {STR0069}) // "A TES " ### "de entrada selecionada nao esta configurada como uma TES de devolucao de poder de terceiros, por isso não sera possivel realizar a transferencia !"

				//u_EnviaWF(STR0037,STR0038+ aTesPar[1] + " " + STR0072, Alltrim(GetMv("ML_EMSKA2")))

				lRet := .F.
			EndIf
			If lRet .And. MsSeek(cFilDest+aTesPar[2]) .And. SF4->F4_PODER3 <> 'R'
				//Aviso(STR0037,STR0038+ aTesPar[2] + " " + STR0073, {STR0069}) // "A TES " ### "de saida selecionada não esta configurada como uma TES de remessa de poder de  terceiros, por isso não sera possivel realizar a transferencia !"

				//u_EnviaWF(STR0037,STR0038+ aTesPar[2] + " " + STR0072, Alltrim(GetMv("ML_EMSKA2")))

				lRet := .F.
			EndIf
		EndIf
	EndIf
	RestArea(aAreaSF4)
	RestArea(aAreaAnt)
Return lRet

Static Function A310TOk(cFilOrig,cProduto1,cLocOrig,cFilDest,cLocDest,aFiliais,aVldTOk,cCliente,cLojaCli,cFornece,cLojaFornece,nQuant,nQuant2UM)
	Local lRet		 := .T.
	Local cFilOri	 := cFilAnt
	Local nAcho 	 := ASCAN(aFiliais,{|x| x[1] == cFilOrig})
	Local nAcho2	 := ASCAN(aFiliais,{|x| x[1] == cFilDest})
	Local lA310Fil   := AllTrim(SuperGetMv("MV_A310FIL",.F.,"N")) == "S"
	Local lRetPE     := .T.
	Local lPoder3    := If(!Empty( SB2->( FieldPos( "B2_TIPO" ))),aVldTOk[1]==1,.F.)
	Local lUsaFilTrf := IIF(FindFunction('UsaFilTrf'), UsaFilTrf(), .F.)
	Local cArqIdx    := ""
	Local nIndex     := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a permissao do armazem. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() >= "R6" .Or. VAL(GetVersao(.F.))  > 11) .And. FindFunction("MaAvalPerm")
		lRet := MaAvalPerm(3,{cLocOrig,cProduto1}) .And. MaAvalPerm(3,{cLocDest,cProduto1})
	EndIf

	If lRet .And. Empty(nQuant)
		lRet:=.F.
		// Não é permitido a confirmação com o campo de quantidade zerado
		//u_EnviaWF("A310QTD","Não é permitido a confirmação com o campo de quantidade zerado.", Alltrim(GetMv("ML_EMSKA2")))
	EndIf

	If lRet .And. lA310Fil
		// Nao permite origem e destino identicos e armazem origem e destino identicos
		If cFilOrig == cFilDest .And. cLocOrig == cLocDest
			// A transferencia entre filiais so deve ser feita para armazens origem e destino diferentes
			//u_EnviaWF("A310AMZ",STR0059, Alltrim(GetMv("ML_EMSKA2")))
			//Aviso("A310AMZ",STR0059,{"Ok"}) //"A transferencia entre filiais so devera ser feita para Armazens origem e destino diferentes"
			lRet:=.F.
		EndIf
	Else
		// Nao permite origem e destino identicos
		If cFilOrig == cFilDest
			// A transferencia entre filiais so deve ser feita para filiais origem e destino diferentes			
			//u_EnviaWF("A310AMZ","A transferencia entre filiais so deve ser feita para filiais origem e destino diferentes", Alltrim(GetMv("ML_EMSKA2")))
			//Help(" ",1,"A310FIL")
			lRet:=.F.
		EndIf
	EndIf
	// Valida dados da filial destino no cadastro da filial origem
	If lRet .And. nAcho > 0 .And. nAcho2 > 0

		cFilAnt:=aFiliais[nAcho,1]
		dbSelectArea("SA1")

		If lUsaFilTrf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta filtro e indice temporario na SA1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqIdx := CriaTrab(,.F.)
			IndRegua("SA1", cArqIdx, "A1_FILIAL+A1_FILTRF",,,STR0076) //"Selecionando Registros ..."
			nIndex := RetIndex("SA1")
			#IFNDEF TOP
			dbSetIndex(cArqIdx+OrdBagExt())
			#ENDIF
			dbSetOrder(nIndex+1) // A1_FILIAL+A1_FILTRF
		Else
			dbSetOrder(3)
		EndIf

		If !lPoder3
			If !dbSeek(xFilial("SA1")+IIF(!lUsaFilTrf, Substr(aFiliais[nAcho2,3],1,Len(SA1->A1_CGC)), Substr(aFiliais[nAcho2,1],1,Len(SA1->A1_FILIAL))))
				// Nao existem dados da filial destino cadastrados como cliente na filial origem. A transferencia nao sera realizada

				//u_EnviaWF("A310DATFL1","Nao existem dados da filial destino cadastrados como cliente na filial origem. A transferencia nao sera realizada.", Alltrim(GetMv("ML_EMSKA2")))
				//Help(" ",1,"A310DATFL1")
				lRet:=.F.
			Else
				If !CliForOrig('SA1', @cCliente, @cLojaCli, lUsaFilTrf)
					// Os registros da filial destino estão bloqueados para uso.
					//u_EnviaWF("A310CLIBLQ","Os registros da filial destino estão bloqueados para uso.", Alltrim(GetMv("ML_EMSKA2")))
					//Help(" ",1,"A310CLIBLQ")
					lRet:=.F.
				EndIf
			EndIf

			// Apagar o indice temporario
			If lUsaFilTrf
				dbSelectArea("SA1")
				RetIndex("SA1")
				Ferase( cArqIdx + OrdBagExt() )
			EndIf
		EndIf

		// Valida TES de saida na filial origem
		If lRet
			SF4->(dbSetOrder(1))
			lRet:=SF4->(MsSeek(xFilial("SF4")+aVldTOk[2]))
			If !lRet
				// Nao existe a TES de saida na filial origem
				//u_EnviaWF("A310TESSAI","Nao existe a TES de saida na filial origem.", Alltrim(GetMv("ML_EMSKA2")))
				//Help(" ",1,"A310TESSAI")
			EndIf
		EndIf
		// Valida condicao de pagamento na filial origem
		If lRet
			SE4->(dbSetOrder(1))
			lRet:=SE4->(MsSeek(xFilial("SE4")+aVldTOk[3]))
			If !lRet
				// Nao existe a condicao de pagamento na filial origem
				//u_EnviaWF("A310CONSAI","Nao existe a condicao de pagamento na filial origem.", Alltrim(GetMv("ML_EMSKA2")))
				//Help(" ",1,"A310CONSAI")
			EndIf
		EndIf
	EndIf
	// Valida dados da filial origem no cadastro da filial destino
	If lRet .And. nAcho > 0 .And. nAcho2 > 0

		cFilAnt:=aFiliais[nAcho2,1]
		dbSelectArea("SA2")

		If lUsaFilTrf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta filtro e indice temporario na SA2 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqIdx := CriaTrab(,.F.)
			IndRegua("SA2", cArqIdx, "A2_FILIAL+A2_FILTRF",,,STR0076) //"Selecionando Registros ..."
			nIndex := RetIndex("SA2")
			#IFNDEF TOP
			dbSetIndex(cArqIdx+OrdBagExt())
			#ENDIF
			dbSetOrder(nIndex+1) // A2_FILIAL+A2_FILTRF
		Else
			dbSetOrder(3)
		EndIf

		If !lPoder3
			If !dbSeek(xFilial("SA2")+IIF(!lUsaFilTrf, Substr(aFiliais[nAcho,3],1,Len(SA2->A2_CGC)), Substr(aFiliais[nAcho,1],1,Len(SA2->A2_FILIAL))))
				// Nao existem dados da filial origem cadastrados como fornecedor na filial destino. A transferencia nao sera realizada

				//u_EnviaWF("A310DATFL2","Nao existem dados da filial origem cadastrados como fornecedor na filial destino. A transferencia nao sera realizada.", Alltrim(GetMv("ML_EMSKA2")))

				//Help(" ",1,"A310DATFL2")
				lRet:=.F.
			Else
				If !CliForOrig('SA2', @cFornece, @cLojaFornece, lUsaFilTrf)
					// Os registros da filial origem estão bloqueados para uso. 

					//u_EnviaWF("A310FORBLQ","Os registros da filial origem estão bloqueados para uso.", Alltrim(GetMv("ML_EMSKA2")))

					//Help(" ",1,"A310FORBLQ")
					lRet:=.F.
				EndIf
			EndIf

			// Apagar o indice temporario
			If lUsaFilTrf
				dbSelectArea("SA2")
				RetIndex("SA2")
				Ferase( cArqIdx + OrdBagExt() )
			EndIf
		EndIf
		// Valida TES de entrada na filial destino
		If aVldTOk[4] == 2
			If lRet
				SF4->(dbSetOrder(1))
				lRet:=SF4->(MsSeek(xFilial("SF4")+aVldTOk[5]))
				If !lRet
					//u_EnviaWF("A310TESENT","Nao existe a TES de entrada na filial destino.", Alltrim(GetMv("ML_EMSKA2")))
					// Nao existe a TES de entrada na filial destino
					//Help(" ",1,"A310TESENT")
				EndIf
			EndIf
		EndIf
		// Valida condicao de pagamento na filial destino
		If lRet
			SE4->(dbSetOrder(1))
			lRet:=SE4->(MsSeek(xFilial("SE4")+aVldTOk[3]))
			If !lRet
				// Nao existe a condicao de pagamento na filial destino
				//u_EnviaWF("A310CONENT","Nao existe a condicao de pagamento na filial destino.", Alltrim(GetMv("ML_EMSKA2")))

				//Help(" ",1,"A310CONENT")
			EndIf
		EndIf
	EndIf
	// Restaura filial original
	cFilAnt:=cFilOri
RETURN lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ A310Proc                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 16/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Processa transferencia                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³aDadosTransf Array com dados para transferencia             ³±±
±±³           ³aParam310    Array com as perguntas selecionadas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ MATA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A310Proc(aDadosTransf,aProcOk,aFiliais)
	// Variavel com a filial origem
	Local cFilOri      := cFilAnt
	// Array com os parametros do programa
	Local aParam460:=Array(30)
	Local cPedido   := ""
	Local cWhile    := ""
	Local cSerie    := ""
	Local cNotaFeita:= ""
	Local cPedidos  := ""
	Local cSeekD1   := ""
	Local aCabec    := {}
	Local aItens    := {}
	Local aPvlNfs   := {}
	Local aBloqueio := {{"","","","","","","",""}}
	Local aNotas    := {}
	Local aDadosAux := {}
	Local nItemNf   := 0
	Local nSaveSX8  := 0
	Local nAchoSerie:= 0
	Local nPrcVen   := 0
	Local nPosLocal := 0
	Local nBloqueio := 0
	Local ni        := 1
	Local nx        := 1
	Local nZ        := 1
	Local aSeries   :={}
	Local nTamSD2	:= TamSX3("D2_DOC")[1]
	Local lContinua := .T.
	Local lPergunte := .T.

	// Array com notas geradas
	Local aNotaFeita:= {}

	// Variaveis para rotina automatica
	Local lMostraErro   := .F.
	Local lReferencia   := .F.
	Local cGrade        := "N"
	Local aColsAux      := { }
	Local nItGrd        := 0
	Local nGrdItem      := 0
	// Verifica se existe ponto para manipulacao de itens
	Local lExecItens:=ExistBlock("M310ITENS")
	Local aBackItens:={}
	Local lExecCabec:=ExistBlock("M310CABEC")
	Local aBackCabec:={}
	Local lM310PERG :=ExistBlock("M310PERG")
	Local uPergunte
	Local lMTA310OK :=ExistBlock("MTA310OK")
	Local cFilSx5		:= xFilial("SX5")
	Local CTAB := "01"
	Local CALITP := "NFF"
	Local CFILEF := ""
	Local nSizeFil  := 2
	Local aSerNF    := {}
	Local _nX := 0
	Local _nZ := 0

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.
	Private cNumero     := ""
	// Variavel utilizada para verificar se o numero da nota foi alterado pelo usuario (notas de saida e entrada
	// com formulario proprio).
	Private lMudouNum := .F.
	// Variavel utilizada para tratamento especifico para poder de terceiros
	Private l310PODER3:= SB2->(FieldPos("B2_TIPO")) > 0 .And. aProcOk[1] == 1
	Private c310FilMov:=""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                               ³
	//³ mv_par01        // De  Produto                                     ³
	//³ mv_par02        // Ate Produto                                     ³
	//³ mv_par03        // De  filial                                      ³
	//³ mv_par04        // Ate filial                                      ³
	//³ mv_par05        // De  Armazem                                     ³
	//³ mv_par06        // Ate Armazem                                     ³
	//³ mv_par07        // De  Tipo                                        ³
	//³ mv_par08        // Ate Tipo                                        ³
	//³ mv_par09        // De  Grupo                                       ³
	//³ mv_par10        // Ate Grupo                                       ³
	//³ mv_par11        // Filtra Categorias  1 Sim  2 Nao                 ³
	//³ mv_par12        // Quebra informacoes 1 Por produto 2 Por Armazem  ³
	//³ mv_par13        // Codigo da TES utilizada nas NFs de saida        ³
	//³ mv_par14        // Indica como deve gerar o documento              ³
	//³ mv_par15        // Codigo da TES utilizada nas NFs de entrada      ³
	//³ mv_par16        // Codigo da condicao de pagamento                 ³
	//³ mv_par17        // Sugere preco 1 Tab 2 Custo STD 3 Ult Pr 4 CM    ³
	//³ mv_par18        // Dados origem - somente filial corrente / todas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	// Ajusta array aDadosTransf para transferencia de armazem de terceiros
	If l310PODER3
		aDadosTransf := A310Terc(aClone(aDadosTransf))
	EndIf

	cFilEF := PadR(xFilial("SF2")+X2PATH("SF2"),45+nSizeFil)

	// Verifica se o array esta vazio
	If Empty(aDadosTransf)
		//u_EnviaWF("SEMDADOS",STR0067, Alltrim(GetMv("ML_EMSKA2")))
		//Aviso("SEMDADOS",STR0067,{"Ok"}) //"Não existe nenhuma tranferencia de materiais pendente a ser executada."
		lContinua := .F.
	EndIf

	// Varre array para efetuar gravacoes
	If lContinua
		For nx :=1 to Len(aDadosTransf)
			If nx == 1 .Or. (aDadosTransf[nx,1] # aDadosTransf[nx-1,1])
				// Atualiza para a filial origem
				cFilant:=aDadosTransf[nx,1]
				// Obtem serie para as notas desta filial
				cSerNF  := "1"
				cNumero := ""

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Trava o parametro do SX6 por seguranca                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVezes := 0
				If ( GetMv("MV_NUMITEN",.T.) )

					While ( lContinua .And. !SX6->(MsRLock()) )
						Inkey(1)
						nVezes++
						If ( nVezes > 200 )
							lContinua := .F.
						EndIf
					EndDo
				Else
					lContinua := .F.
				EndIf

				cNumNF := NxtSX5Nota('1', NIL, '2')

				cSerie  := cSerNF
				cNumero := cNumNF

				// Caso tenha selecionado numero
				If Empty(cNumero)
					// A filial XX nao teve uma serie de nota fiscal de saida selecionada para geracao
					//Help(" ",1,"A310SERERR",,cFilAnt,1,10)
					//u_EnviaWF("A310SERERR","A filial " + cFilAnt + " nao teve uma serie de nota fiscal de saida selecionada para geracao", Alltrim(GetMv("ML_EMSKA2")))
					lContinua :=.F.
					lNSelSerie := .T.
					Exit
				Else
					AADD(aSeries,{cFilAnt,cSerie,cNumero})
				EndIf
			EndIf
		Next nx
	EndIf


	// Processamento das Transferencias
	If lContinua //.And. If(lPergunte,Pergunte("MT460A",.T.),.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta regua de processamento                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcRegua(Len(aDadosTransf)*2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa geracao de documentos de saida                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega parametros do programa                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nx := 1 to 30
			aParam460[nx] := &("mv_par"+StrZero(nx,2))
		Next nx
		// Sorteia array para aglutinar por filial origem e destino
		ASORT(aDadosTransf,,,{|x,y| x[1]+x[6]+x[2]+x[3] < y[1]+y[6]+y[2]+y[3] })
		// Varre array para efetuar gravacoes
		While (ni <= Len(aDadosTransf))

			// Variavel para rotina automatica
			lMsErroAuto := .F.
			// Array auxiliar
			aDadosAux   := {}
			// Atualiza para a filial origem
			cFilant:=aDadosTransf[ni,1]
			// Array para geracao de notas
			aNotas   := {}
			// Arrays com itens e bloqueios
			aPvlNfs  := {}
			aBloqueio:= {}
			// Cabecalho do pedido
			aCabec   := {}
			// Itens do pedido
			aItens   := {}
			// Variavel que controla numeracao
			nSaveSX8 := GetSx8Len()
			// Tratamento para Cliente/Fornecedor que utilizam PODER3
			If l310PODER3
				// Troca Cliente/Fornecedor
				aDadosTransf[ni,08] := aDadosTransf[ni,15]
				// Troca Loja
				aDadosTransf[ni,09] := aDadosTransf[ni,16]
			EndIf
			// Variavel para processamento
			If l310PODER3
				cWhile:=aDadosTransf[ni,1]+aDadosTransf[ni,6]+aDadosTransf[ni,08]+aDadosTransf[ni,09]
			Else
				cWhile:=aDadosTransf[ni,1]+aDadosTransf[ni,6]
			EndIf

			// Obtem serie para as notas desta filial
			nAchoSerie:=ASCAN(aSeries,{|x| x[1] == cFilAnt})
			// Caso tenha selecionado serie para esta filial
			If nAchoSerie > 0
				// Atualiza para a filial destino
				cFilant:=aDadosTransf[ni,6]
				// Verifica se Numero e serie já foram cadastrados
				dbSelectArea("SF1")
				dbSetOrder(1)
				If MsSeek(xFilial("SF1")+aSeries[nAchoSerie,3]+aSeries[nAchoSerie,2]+aDadosTransf[ni,10]+aDadosTransf[ni,11])
					//Aviso(STR0037,STR0042,{"Ok"}) //"A numeração informada para esta transferencia já possui um documento registrado com a mesma numeração, favor informar uma nova numeração. "
					//u_EnviaWF(STR0037,STR0042, Alltrim(GetMv("ML_EMSKA2")))					
					Exit
				EndIf
				// Atualiza para a filial origem
				cFilant:=aDadosTransf[ni,1]
				// Serie para geracao da nota
				cSerie:=aSeries[nAchoSerie,2]
				// Cabecalho do pedido
				//cPedido := GetSxeNum("SC5","C5_NUM")
				RollBAckSx8()

				cPedido := _cNmPed

				aadd(aCabec,{"C5_NUM",cPedido,Nil})
				If l310PODER3
					aadd(aCabec,{"C5_TIPO"	,"B",Nil})
				Else
					aadd(aCabec,{"C5_TIPO"	,"N",Nil})
				EndIf
				aadd(aCabec,{"C5_CLIENTE",aDadosTransf[ni,8],Nil})
				aadd(aCabec,{"C5_LOJACLI",aDadosTransf[ni,9],Nil})
				aadd(aCabec,{"C5_LOJAENT",aDadosTransf[ni,9],Nil})
				aadd(aCabec,{"C5_CONDPAG",aProcOk[2],Nil})

				// Contador dos itens
				cC6_ITEM := Strzero(0, TamSX3("C6_ITEM")[1])
				cC6_ITGR := Strzero(0, TamSX3("C6_ITEMGRD")[1])
				// ATENCAO - VARIAVEL CRIADAS POR CAUSA DA QUEBRA NO FATURAMENTO
				aNotaFeita:={}
				While (ni <= Len(aDadosTransf)) .And. (aDadosTransf[ni,1]+aDadosTransf[ni,6]+aDadosTransf[ni,15]+aDadosTransf[ni,16] == cWhile)
					// Incrementa regua de processamento
					IncProc()
					aLinha := {}
					cGrade :="N"
					// Quando utilizado poder de terceiros obtem preco de venda da nota de remessa 
					If l310PODER3
						SB6->(dbSetOrder(3))
						If SB6->(dbSeek(xFilial("SB6")+aDadosTransf[ni,14]+aDadosTransf[ni,2]+"R"))
							dbSelectArea("SD1")
							dbSetOrder(2)
							If dbSeek(cSeekD1:=xFilial("SD1")+aDadosTransf[ni,2]+SB6->(B6_DOC+B6_SERIE+B6_CLIFOR+B6_LOJA))
								Do While !Eof() .And. cSeekD1 == D1_FILIAL+D1_COD+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
									If aDadosTransf[ni,14] == SD1->D1_IDENTB6
										nPrcVen := SD1->D1_VUNIT
										Exit
									EndIf
									dbSkip()
								EndDo
							EndIf
						EndIf
						// Obtem preco de venda do produto
					Else
						If aProcOk[3] == 1
							SA1->(dbSetOrder(1))
							SA1->(dbSeek(xFilial("SA1")+aDadosTransf[ni,8]+aDadosTransf[ni,9]))
							nPrcVen := MaTabPrVen(SA1->A1_TABELA,aDadosTransf[ni,2],aDadosTransf[ni,4],aDadosTransf[ni,8],aDadosTransf[ni,9],1,dDataBase)
							// Obtem preco - custo standard
						ElseIf aProcOk[3] == 2
							If RetArqProd(aDadosTransf[ni,2])
								nPrcVen := Posicione("SB1",1,xFilial("SB1")+aDadosTransf[ni,2],"B1_CUSTD")
							Else
								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial("SB1")+aDadosTransf[ni,2]))
								nPrcVen := RetFldProd(SB1->B1_COD,"B1_CUSTD")
							EndIf
							// Obtem preco - ultimo preco de compra
						ElseIf aProcOk[3] == 3
							If RetArqProd(aDadosTransf[ni,2])
								nPrcVen := Posicione("SB1",1,xFilial("SB1")+aDadosTransf[ni,2],"B1_UPRC")
							Else
								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial("SB1")+aDadosTransf[ni,2]))
								nPrcVen := RetFldProd(SB1->B1_COD,"B1_UPRC")
							EndIf
							// Obtem preco - custo medio unitario do armazem
						ElseIf aProcOk[3] == 4
							SB2->(dbSetOrder(1))
							If SB2->(dbSeek(xFilial("SB2")+aDadosTransf[ni,2]+aDadosTransf[ni,3]))
								nPrcVen:=SB2->B2_CM1
							EndIf
						EndIf
					EndIf
					// Senao encontrou nenhum valor assume 1
					If QtdComp(nPrcVen,.T.) == QtdComp(0,.T.)
						nPrcVen := 1
					EndIf
					cProdRef   :=aDadosTransf[ni,2]
					lReferencia:=MatGrdPrrf(@cProdRef,.T.)
					If lReferencia
						nAchou:=AScan(aColsAux,{|x|x[1]==cProdRef.and. x[2]==aDadosTransf[ni,3]})
						If nAchou >0
							cC6_ITEM := AcolsAux[nAchou,3]
							cC6_ITGR := Soma1(cC6_ITGR)
						Else
							cC6_ITEM := Soma1(cC6_ITEM)
							cC6_ITGR := Strzero(1, TamSX3("C6_ITEMGRD")[1])
							aadd(aColsAux,{cProdref,aDadosTransf[ni,3],cC6_ITEM,cC6_ITGR})
						Endif
						cGrade:="S"
					Else
						cC6_ITEM := Soma1(cC6_ITEM)
					EndIf

					For _nX := 1 to Len(aPrdGamb)
						If AllTrim(aDadosTransf[ni,2]) == AllTrim(aPrdGamb[_nX,4]) .AND. AllTrim(cValToChar(aDadosTransf[ni,4])) == AllTrim(cValToChar(aPrdGamb[_nX,5]))
							aadd(aLinha,{"C6_ITEM"   	,cC6_ITEM								,Nil})
							aadd(aLinha,{"C6_PRODUTO"	,aDadosTransf[ni,2]						,Nil})
							aadd(aLinha,{"C6_LOCAL"  	,aDadosTransf[ni,3]						,Nil})
							aadd(aLinha,{"C6_QTDVEN" 	,aDadosTransf[ni,4]						,Nil})
							aadd(aLinha,{"C6_PRCVEN"	,aPrdGamb[_nX,1]/*A410Arred(nPrcVen,"C6_PRCVEN")*/			,Nil})
							aadd(aLinha,{"C6_PRUNIT" 	,aPrdGamb[_nX,1]/*A410Arred(nPrcVen,"C6_PRUNIT")*/	,Nil})
							aadd(aLinha,{"C6_VALOR"  	,aPrdGamb[_nX,3]/*A410Arred((aDadosTransf[ni,4]*A410Arred(nPrcVen,"C6_PRUNIT")),"C6_VALOR")*/,Nil})
							aadd(aLinha,{"C6_TES"   	,aProcOk[4]							,Nil})
						EndIf
					Next _nX

					// Checa se utiliza rastreabilidade por lote
					If Rastro(aDadosTransf[ni,2],"L")
						aadd(aLinha,{"C6_LOTECTL",aDadosTransf[ni,17],Nil})
						aadd(aLinha,{"C6_DTVALID",aDadosTransf[ni,19],Nil})
					EndIf
					// Checa se utiliza rastreabilidade por sublote
					If Rastro(aDadosTransf[ni,2],"S")
						aadd(aLinha,{"C6_LOTECTL",aDadosTransf[ni,17],Nil})
						aadd(aLinha,{"C6_NUMLOTE",aDadosTransf[ni,18],Nil})
						aadd(aLinha,{"C6_DTVALID",aDadosTransf[ni,19],Nil})
					EndIf
					// Checa se utiliza localização
					If Localiza(aDadosTransf[ni,2])
						aadd(aLinha,{"C6_NUMSERI",aDadosTransf[ni,21],Nil})
						aadd(aLinha,{"C6_LOCALIZ",aDadosTransf[ni,20],Nil})
					EndIf
					aadd(aLinha,{"C6_GRADE"		,cGrade									,Nil})
					aadd(aLinha,{"C6_ITEMGRD"	,If(cGrade=="S",cC6_ITGR,Criavar("C6_ITEMGRD", .F.)),Nil})
					// Obtem o Documento/Serie/Itens Originais para a devolucao de poder de terceiros
					If l310PODER3
						SB6->(dbSetOrder(3))
						If SB6->(dbSeek(xFilial("SB6")+aDadosTransf[ni,14]+aDadosTransf[ni,2]+"R"))
							dbSelectArea("SD1")
							dbSetOrder(2)
							If dbSeek(cSeekD1:=xFilial("SD1")+aDadosTransf[ni,2]+SB6->(B6_DOC+B6_SERIE+B6_CLIFOR+B6_LOJA))
								Do While !Eof() .And. cSeekD1 == D1_FILIAL+D1_COD+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
									If aDadosTransf[ni,14] == SD1->D1_IDENTB6
										aadd(aLinha,{"C6_NFORI"		,SD1->D1_DOC	,Nil})
										aadd(aLinha,{"C6_SERIORI"	,SD1->D1_SERIE	,Nil})
										aadd(aLinha,{"C6_ITEMORI"	,SD1->D1_ITEM	,Nil})
										aadd(aLinha,{"C6_IDENTB6"	,SD1->D1_IDENTB6,Nil})
										Exit
									EndIf
									dbSkip()
								EndDo
							EndIf
						EndIf
					EndIf
					aadd(aLinha,{"C6_OPER2"	,_cOper2 ,Nil})
					aadd(aItens,aLinha)
					aadd(aDadosAux,{cPedido,cC6_ITEM,aDadosTransf[ni,7]})
					ni++
				End
				ConOut("##Exec auto atualiza pedidos.")

				lMsErroAuto := .F.
				// Inclusao do pedido

				MsExecAuto({|x,y,z| MATA410(x,y,z)},aCabec,aItens,4)
				//lMsHelpAuto := .F.
				ConOut("##Passou Exec auto atualiza pedidos.")

				// Checa erro de rotina automatica
				If lMsErroAuto
					ConOut("##Erro rotina atualiza pedidos.")				
					//MostraErro()				
					lMostraErro	:=.T.
				Else
					// Confirma SX8
					While ( GetSx8Len() > nSaveSX8 )
						ConfirmSX8()
					Enddo
					ConOut("##Sem erro - libera pedidos.")				

					// Liberacao de pedido
					Ma410LbNfs(2,@aPvlNfs,@aBloqueio)

					// Checa itens liberados
					Ma410LbNfs(1,@aPvlNfs,@aBloqueio)

					// Caso tenha itens liberados manda faturar
					If Empty(aBloqueio) .And. !Empty(aPvlNfs)
						nItemNf  := a460NumIt(cSerie)
						aadd(aNotas,{})
						ConOut(cNumero + ' - FB101COM - 1')	
						// Efetua as quebras de acordo com o numero de itens
						For nX := 1 To Len(aPvlNfs)
							If Len(aNotas[Len(aNotas)]) >= nItemNf
								aadd(aNotas,{})
							EndIf
							aadd(aNotas[Len(aNotas)],aClone(aPvlNfs[nX]))
						Next nX

						ConOut(cNumero + ' - FB101COM - 2')	
						// Gera as notas de acordo com a quebra
						For nX := 1 To 1//Len(aNotas) //X,X,.F.,.F.,.F.,.F.,.F.,3,3,.F.,.F.
							cNotaFeita:=MaPvlNfs(aNotas[nX],cSerie,.F.,.F.,.F.,.F.,.F.,3,3,.F.,.F.)
							//ConfirmSX8()
							ConOut(cNotaFeita + ' - FB101COM - nota feita FOR')
							AADD(aNotaFeita,PADR(cNotaFeita,nTamSD2))
							// Alterado para que a nota seja gerada com 6 caracteres - Bruno TRS 03/03/2016
							//aNotaFeita[Len(aNotaFeita)] := SubStr(aNotaFeita[Len(aNotaFeita)], 4, 6)
							ConOut("## FB101COM - " + aNotaFeita[Len(aNotaFeita)] + " "+ Dtoc(Date())+ Time())
						Next nX
						ConOut(cNotaFeita + ' - FB101COM - nota feita1')	
						ConOut(cNumero + ' - FB101COM - 3')	
						// Varre notas fiscais de saida geradas para gerar notas fiscais de entrada
						For nx := 1 to Len(aNotaFeita)
							aColsAux := {}
							nItem	 := 0
							nItGrd	 := 0
							dbSelectArea("SD2")
							dbSetOrder(3)

							//tratamento para ligar a Filial com o cliente referente a essa filial e passar para a nota de entrada.
							_cMdCli := ""
							_cMdLoj := ""
							_cMdLoj := ""
							For _nZ := 1 to Len(aFiliais)
								If aDadosTransf[ni-1,1] == aFiliais[_nZ,1]
									SA2->(dbSetOrder(3))
									SA2->(MsSeek(xFilial("SA2") + aFiliais[_nZ,3]))
									_cMdCli := SA2->A2_COD
									_cMdLoj := SA2->A2_LOJA
									_cMdEst := SA2->A2_EST
								EndIf
							Next
							If dbSeek(xFilial("SD2")+PadR(aNotaFeita[nx],TamSX3("D2_DOC")[1])+SD2->D2_SERIE+aDadosTransf[ni-1,8]+aDadosTransf[ni-1,9])
								// Cabecalho da nota fiscal de entrada
								ConOut("## FB101COM - Gerando NF entrada Nro: "+aNotaFeita[nx] + " - "+ cSerie +' - ' + DtoC(Date()) + Time())   
								aCabec   := {}
								aadd(aCabec,{"F1_TIPO"   	,"N"})
								aadd(aCabec,{"F1_FORMUL" 	,"N"})
								aadd(aCabec,{"F1_DOC"    	,aNotaFeita[nx]})
								aadd(aCabec,{"F1_SERIE"  	,'1'})
								aadd(aCabec,{"F1_EMISSAO"	,dDataBase})
								If l310PODER3
									aadd(aCabec,{"F1_FORNECE"	,_cMdCli})
									aadd(aCabec,{"F1_LOJA"   	,_cMdLoj})
								Else
									aadd(aCabec,{"F1_FORNECE"	,_cMdCli})
									aadd(aCabec,{"F1_LOJA"   	,_cMdLoj})
								EndIf
								aadd(aCabec,{"F1_ESPECIE"	,aProcOk[5] })
								aadd(aCabec,{"F1_COND"		,aProcOk[2] })
								aadd(aCabec,{"F1_EST"		,_cMdEst})
								// Carrega dados do Cliente de Origem da Nota Fiscal - UPDEST09 //							
								If SF1->(FieldPos("F1_FILORIG"))>0 .And. SF1->(FieldPos("F1_CLIORI"))>0 .And. SF1->(FieldPos("F1_LOJAORI"))>0
									aadd(aCabec,{"F1_FILORIG"  ,SD2->D2_FILIAL})
									aadd(aCabec,{"F1_CLIORI"   ,SD2->D2_CLIENTE})
									aadd(aCabec,{"F1_LOJAORI"  ,SD2->D2_LOJA})
								EndIf
								// Itens da nota fiscal de entrada
								aItens   := {}
								While !Eof() .And. xFilial("SD2")+aNotaFeita[nx]+SD2->D2_SERIE+aDadosTransf[ni-1,8]+aDadosTransf[ni-1,9] == D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA
									// Incrementa regua de processamento
									IncProc()
									cGrade   :="N"
									aLinha   := {}
									cProdRef := SD2->D2_COD
									lReferencia:=MatGrdPrrf(@cProdRef,.T.)
									If lReferencia
										nAchou:=AScan(aColsAux,{|x|x[1]==cProdRef.and. x[2]==aDadosTransf[ni-1,7]})
										If nAchou >0
											nItem:=AcolsAux[nAchou,3]
											nItgrd ++
										Else
											nItem++
											nItgrd:=1
											aadd(aColsAux,{cProdRef,aDadosTransf[ni-1,7],nItem,nItGrd})
										Endif
										cGrade:="S"
										If aProcOk[6] == 1
											If nGrdItem == 0
												nGrdItem := nItem
											Else
												nItem  := nGrdItem + 1
												nItgrd := nGrdItem + 1
												nGrdItem := nItem
											EndIf
										EndIf
									Else
										nItem++
									Endif
									aadd(aLinha,{"D1_ITEM"	,Strzero(nItem,4),Nil})
									aadd(aLinha,{"D1_COD"	 ,SD2->D2_COD,Nil})

									aadd(aLinha,{"D1_QUANT"	,SD2->D2_QUANT,Nil})
									aadd(aLinha,{"D1_VUNIT"	,SD2->D2_PRCVEN,Nil})
									aadd(aLinha,{"D1_TOTAL"	,SD2->D2_TOTAL,Nil})

									//-- Pesquisa armazem destino
									nPosLocal := Ascan(aDadosAux,{|x| x[1]+x[2] == SD2->D2_PEDIDO+SD2->D2_ITEMPV})
									If nPosLocal > 0
										aadd(aLinha,{"D1_LOCAL"	,aDadosAux[nPosLocal,3]	,Nil})
									Else
										aadd(aLinha,{"D1_LOCAL"	,aDadosTransf[ni-1,7]	,Nil})
									EndIf
									aadd(aLinha,{"D1_GRADE",cGrade,Nil})
									aadd(aLinha,{"D1_ITEMGRD",If(cGrade=="S",Strzero(nItGrd,2)," "),Nil})
									aadd(aLinha,{"D1_TES",aProcOk[7],Nil})

									// Checa geracao de documento
									cFilAnt:= aDadosTransf[nx,6]
									If aProcOk[6] == 2
										aadd(aLinha,{"D1_TES",aProcOk[7],Nil})
										// Checa se utiliza rastreabilidade
										If Rastro(SD2->D2_COD,"L")
											aadd(aLinha,{"D1_LOTECTL",SD2->D2_LOTECTL,Nil})
											aadd(aLinha,{"D1_DTVALID",SD2->D2_DTVALID,Nil})
										EndIf
										If Rastro(SD2->D2_COD,"S")
											aadd(aLinha,{"D1_LOTECTL",SD2->D2_LOTECTL,Nil})
											aadd(aLinha,{"D1_NUMLOTE",SD2->D2_NUMLOTE,Nil})
											aadd(aLinha,{"D1_DTVALID",SD2->D2_DTVALID,Nil})
										EndIf
									Else
										aadd(aLinha,{"D1_TESACLA",SubStr(aProcOk[7],1,Len("D1_TESACLA")),Nil})
									EndIf
									aadd(aItens,aLinha)
									cFilAnt:= aDadosTransf[nx,1]
									dbSelectArea("SD2")
									dbSkip()
								End

								ConOut("##Pre nota.")				
								ConOut(Len(aItens))
								ConOut(Len(aCabec))
								// Caso tenha itens e cabecalho definidos
								If Len(aItens) > 0 .And. Len(aCabec) > 0
									// Atualiza para a filial destino
									cFilant:=aDadosTransf[ni-1,6]
									// Reinicializa ambiente para o fiscal
									If MaFisFound()
										MaFisEnd()
									EndIf
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Carrega variavel c310FilMov com a filial de origem do movimento      ³
									//³ Eh necessaria para a geracao do documento de entrada qdo usado poder ³
									//³ de terceiro na funcao A103TrfFil() no MATA103.                       ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If l310PODER3
										c310FilMov := aDadosTransf[ni-1,1]
									EndIf
									ConOut("##Doc Entrada.")				

									// Checa geracao de documento
									If aProcOk[6] == 2
										// Inclui nota de entrada									
										MSExecAuto({|x,y,z,w| MATA103(x,y,z,w)},aCabec,aItens,3,.F.) 
									Else
										// Inclui pre-nota										
										MsExecAuto({|x,y,z|Mata140(x,y,z)},aCabec,aItens,3) 
									EndIf
									// Checa erro de rotina automatica
									If lMsErroAuto
										lMostraErro := .T.
									Else
										cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_TNOTAGER = '"+ aNotaFeita[nx] + "' "
										cQuery += " WHERE D_E_L_E_T_ <> '*' "
										cQuery += "  AND C5_FILIAL = '" + _cAltFil  + "' "					
										cQuery += "  AND C5_NUM = '" + _cAtlPed  + "' "	
										TCSQLExec(cQuery)		

										cQuery := "UPDATE " + _cServInt + "PEDVEN SET C5_SERIE = '"+ SD2->D2_SERIE + "' "
										cQuery += " WHERE D_E_L_E_T_ <> '*' "
										cQuery += "  AND C5_FILIAL = '" + _cAltFil  + "' "					
										cQuery += "  AND C5_NUM = '" + _cAtlPed  + "' "	
										TCSQLExec(cQuery)							

									EndIf
									// Atualiza para a filial origem  
									cFilant:=aDadosTransf[ni-1,1]

									// Carrega dados do Fornecedor de Destino da Nota Fiscal - UPDEST09 //
									If SF2->(FieldPos("F2_FILDEST"))>0 .And. SF2->(FieldPos("F2_FORDES"))>0 .And. SF2->(FieldPos("F2_LOJADES"))>0
										dbSelectArea("SF2")
										dbSetOrder(1)
										If dbSeek(xFilial("SF2")+PadR(aNotaFeita[nx],TamSX3("D2_DOC")[1])+cSerie+aDadosTransf[ni-1,8]+aDadosTransf[ni-1,9])
											RecLock("SF2",.F.)
											SF2->F2_FILDEST:=aDadosTransf[ni-1,6]
											SF2->F2_FORDES :=aDadosTransf[ni-1,iif(l310PODER3,08,10)]
											SF2->F2_LOJADES:=aDadosTransf[ni-1,iif(l310PODER3,09,11)]
											SF2->F2_FORMDES:="N"
											MsUnlock()
										EndIf
									EndIf
								EndIf
							EndIf
						Next nx
					Else
						cPedidos := ""
						For nBloqueio := 1 To Len(aBloqueio)	
							If nBloqueio # 1 .And. aBloqueio[nBloqueio,1] == aBloqueio[nBloqueio-1,1]
								Loop
							EndIf
							cPedidos += aBloqueio[nBloqueio,1]+"/"
						Next nBloqueio
						cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'S' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C5_FILIAL = '" + _cAltFil  + "' "					
						cQuery += "  AND C5_NUM = '" + _cAtlPed  + "' "

						cQuery += " "

						cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'S' "
						cQuery += " WHERE D_E_L_E_T_ <> '*' "
						cQuery += "  AND C6_FILIAL = '" + _cAltFil  + "' "
						cQuery += "  AND C6_NUM = '" + _cAtlPed  + "' "

						TCSQLExec(cQuery)

						//Aviso(STR0063,STR0064 + SubStr(cPedidos,1,Len(cPedidos)-1) + " " + STR0065,{"Ok"}) //"PV Bloqueado"###"O(s) Pedido de Venda(s) Nro(s) "###" foram bloqueados, por este motivo o processo de Transferencia de Materiais foi cancelado. Para maiores detalhes verificar os pedidos de vendas bloqueados atraves do modulo de Faturamento."
						//u_EnviaWF(STR0063,STR0064 + SubStr(cPedidos,1,Len(cPedidos)-1) + " " + STR0065, Alltrim(GetMv("ML_EMSKA2")))
					EndIf
				EndIf
			Else
				// A filial XX nao teve uma serie de nota fiscal de saida selecionada para geracao
				//Help(" ",1,"A310SERERR",,cFilAnt,1,10)
				//u_EnviaWF('A310SERERR','A filial '+ cFilAnt + ' nao teve uma serie de nota fiscal de saida selecionada para geracao', Alltrim(GetMv("ML_EMSKA2")))
				// Variavel para processamento
				cWhile:=aDadosTransf[ni,1]
				// Varre todos os itens com esta filial origem
				While (ni <= Len(aDadosTransf)) .And. aDadosTransf[ni,1] == cWhile
					// Incrementa regua de processamento
					IncProc()
					ni++
				End
			EndIf
		End
	EndIf

	// Limpa conteudo da variavel usada no MATA103
	c310FilMov := ""
	// Restaura filial original
	cFilAnt:=cFilOri
	// Mostra erro em rotina automatica
	If lMostraErro
		ConOut("##Com Erro - 101COM.")				

		MostraErro("\LogIntg\","fb101com.txt")
		If GetMV("MV_BASEINT") == "P"
			FT_FUse("\\apptotvs\erp\Protheus12\Protheus_data" + '\LogIntg\fb101com.txt')
		Else
			FT_FUse("\\apptotvs\erp\Protheus12_Prototipo\Protheus_data" + '\LogIntg\fb101com.txt')
		EndIf

		FT_FGOTOP()
		cErro := ""

		/*While !FT_FEOF()
			cLinha := Alltrim(FT_FReadLn())
			If 'Invalido' $ cLinha .OR. 'Erro' $ cLinha .OR. '_DOC' $ cLinha .OR. '_SERIE' $ cLinha .OR. '_FORNE' $ cLinha .OR. '_LOJA' $ cLinha
				cErro += '; ' + cLinha
			EndIf
			FT_FSKIP()  
		EndDo
		//Alert('2.2')
		FT_FUse()	*/			
		//u_EnviaWF('Erro Rotina FB101COM',cErro, Alltrim(GetMv("ML_EMSKA2")))

		cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'E' "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += "  AND C5_FILIAL = '" + _cAltFil  + "' "					
		cQuery += "  AND C5_NUM = '" + _cAtlPed  + "' "

		cQuery += " "

		cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'E' "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += "  AND C6_FILIAL = '" + _cAltFil  + "' "
		cQuery += "  AND C6_NUM = '" + _cAtlPed  + "' "

		TCSQLExec(cQuery)
		lMostraErro := .F.
		lMsErroAuto := .F.
	Else
		ConOut("##Sem Erro - 101COM.")				

		cQuery := "UPDATE " + _cServInt + "PEDVEN SET IMPORT = 'S' "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += "  AND C5_FILIAL = '" + _cAltFil  + "' "					
		cQuery += "  AND C5_NUM = '" + _cAtlPed  + "' "

		cQuery += " "

		cQuery += " UPDATE " + _cServInt + "PEDVENITENS SET IMPORT = 'S' "
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += "  AND C6_FILIAL = '" + _cAltFil  + "' "
		cQuery += "  AND C6_NUM = '" + _cAtlPed  + "' "

		TCSQLExec(cQuery)

	EndIf

RETURN


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A310ValOK  ³ Autor ³Emerson R. Oliveira  ³ Data ³ 27/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao do botao OK da janela principal        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ A310ValOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com dados para transferencia                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A310ValOK(aDadosTransf)
	Local lContinua := .T.

	// Verifica se o array esta vazio
	If Empty(aDadosTransf)
		//Aviso("SEMDADOS",STR0067,{"Ok"}) //"Não existe nenhuma tranferencia de materiais pendente a ser executada."

		//u_EnviaWF('FB101COM',"Sem dados para a transferência.", Alltrim(GetMv("ML_EMSKA2")) )

		lContinua := .F.
	EndIf

Return lContinua









