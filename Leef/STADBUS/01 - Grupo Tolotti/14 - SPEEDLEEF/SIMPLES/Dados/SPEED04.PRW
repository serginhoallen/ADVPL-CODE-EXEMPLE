#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"

#Define CRLF Chr(13)+Chr(10)

// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF 		                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED04.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 18/12/2019                                                          ##
// Objetivo..: Programa responsavel por reenvio de remessa                         ##
//           : > Chamada via "Outras ações" do Funções contas a Receber            ##
//           : (SPEED > Reenviar Remessa)                                          ##
// ##################################################################################

User function SPEED04()
	Local lOk		  := .F.
	Local aSays 	  := {}
	Local aButtons    := {}

	Private cPerg     := "SPEED04"
	Private cCadastro := "Envio em Lote Speed Leef"
	Private cMark     := GetMark()
	Private oTable
	Private aCamp
	Private aCores
	Private oDlgRem
	Private oMark 
	
	ValidPerg()
	Pergunte(cPerg, .F.)

	aadd(aSays, "Esta rotina permite Enviar Lotes de titulos em cobrança para o Speed Leef,")
	aadd(aSays, "com base nos títulos integrados ")

	aadd(aButtons, {5, .T., {|| Pergunte(cPerg, .T.)}})
	aadd(aButtons, {1, .T., {|| lOk := .T., FechaBatch()}} )
	aadd(aButtons, {2, .T., {|| FechaBatch() }} )

	FormBatch(cCadastro, aSays, aButtons,,, 560)

	If lOk
		Processa( {|| (lOk := SPEED41()) }, "Aguarde...", "Buscando Títulos...", .F. )

		If lOk
			TELAREM()
		EndIF
	EndIf
	
Return

Static Function SPEED41()
	Local cNextTrb   := GetNextAlias()
	Local nreckk := 0
	Local lRet       := .F.

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQLDados()), cNextTrb, .F., .T.)
	(cNextTrb)->(DbGotop())
	count to nreckk

	If nreckk =0 
		MsgBox("Não foram encontrados títulos para o envio em Lote.", cCadastro, "ALERT") 
		(cNextTrb)->(DBCloseArea())
		Return lRet
	EndIf

	ProcRegua((cNextTrb)->(LASTREC()))

	U_SPEEDTFI(@oTable, "TREM")

	(cNextTrb)->(DbGotop())

	While !(cNextTrb)->(EOF())
		IncProc()
/*
		U_SPEEDENV({ (cNextTrb)->YA1_NRDOC }, 51) // ## Pesquisa situação do título

		dbSelectArea("YA1")
		dbSetOrder(3)
		dbSeek(xFilial("YA1")+(cNextTrb)->YA1_NRDOC)

		If AllTrim(YA1->YA1_ITSSIT) <> AllTrim((cNextTrb)->E1_ITSSIT)
			U_SPEEDUPF((cNextTrb)->YA1_NRDOC, .T.) // ## Atualiza SE1 após pesquisa
		EndIf
		If Empty(YA1->YA1_ITSSIT) .Or. AllTrim(YA1->YA1_ITSSIT) $ cCodSitRem
*/
			lRet := .T.
			
			DbSelectArea("TREM")
			RecLock("TREM",.T.)

			TREM->OK      := cMark
			TREM->FILIAL  := (cNextTrb)->E1_FILIAL 
			TREM->PREF    := (cNextTrb)->E1_PREFIXO 
			TREM->TITULO  := (cNextTrb)->E1_NUM
			TREM->PARC    := (cNextTrb)->E1_PARCELA
			TREM->TIPO    := (cNextTrb)->E1_TIPO
			TREM->VALOR   := (cNextTrb)->E1_VALOR
			TREM->EMISSA  := StoD((cNextTrb)->E1_EMISSAO)
			TREM->VENC    := StoD((cNextTrb)->E1_VENCTO)
			TREM->BORDER  := (cNextTrb)->E1_NUMBOR
			TREM->CLIENT  := (cNextTrb)->E1_CLIENTE
			TREM->LOJA    := (cNextTrb)->A1_LOJA
			TREM->NOMEC   := (cNextTrb)->A1_NOME
			MsUnlock()
//		EndIf
	
		(cNextTrb)->(DbSkip())
	EndDo

	If !lRet
		oTable:Delete()
	EndIf

	(cNextTrb)->(DBCloseArea())

Return lRet

Static Function TELAREM()
	Local cAlias    := "TREM"
	Local aBotoes   := {}
	Local aRetorn   := {}
	Local nOpca     := 0
	Local lRet      := .F.
	
	Private oSize   := NIL
	Private a3NDROW := {}
	
	CriaArrays()
	CriaSize()

	// Aadd(aBotoes, {, {|| U_SPEEDLEG()}, "Legenda", "Legenda"})

	DbSelectArea(cAlias)
   	DbGotop()

	oDlgRem := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.T.,,,,,,.T.,,,.T. )
//	oMark   := MsSelect():New(cAlias,"OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,aCores)
	oMark   := MsSelect():New(cAlias,"OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,)
	
	oMark:bAval	:= {|| RegsOK(1)}

	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark    := {|| RegsOK(2)}

	oDlgRem:bInit := {|| EnchoiceBar(oDlgRem, {|| nOpca := 1, oDlgRem:End()}, {|| oDlgRem:End()}, , aBotoes)}
	oDlgRem:Activate(,,,.T.)

	If nOpca == 1
		Processa( {|| lRet := EnvioRem(@aRetorn) }, "Aguarde...", "Enviando em Lote ...", .F. )

		If lRet
			U_SPEEDRRE(aRetorn)
		EndIf
	EndIf

	(cAlias)->(DbCloseArea())
	oTable:Delete()

Return

Static Function EnvioRem(aRetorn)
	Local cAlias    := "TREM"
	Local aLista    := {}
	Local aErro     := {}
	
	DbSelectArea(cAlias)

	ProcRegua((cAlias)->(LASTREC()))

	(cAlias)->(DbGotop())

	Do While !(cAlias)->(Eof())
		IncProc()
			
		If IsMark("OK", cMark)
/*				
			If AllTrim((cAlias)->ITSSIT) $ cDescarte .Or. Empty((cAlias)->ITSSIT)

				If ValType(aRetDesca := Descarte()) == "A"
						
					If Len(aRetDesca) > 0; aadd(aLista, aRetDesca)
					Else; aadd(aErro, {(cAlias)->NRDOC, "Retorno da transmissão do título vazio", "" })
					EndIf
					
				Else
					aadd(aErro, {(cAlias)->NRDOC, aRetDesca, "" })
				EndIf
				
			Else

	aAdd(aCamp, {"FILIAL", , "Filial"      , X3Picture("E1_FILIAL")  })
	aAdd(aCamp, {"PREF"  , , "Pref"        , X3Picture("E1_PREFIXO") })
	aAdd(aCamp, {"TITULO", , "Título"      , X3Picture("E1_NUM")     })
	aAdd(aCamp, {"PARC"  , , "Parc"        , X3Picture("E1_PARCELA") })
	aAdd(aCamp, {"TIPO"  , , "Tipo"        , X3Picture("E1_TIPO")    })
	aAdd(aCamp, {"VALOR" , , "Valor"       , X3Picture("E1_VALOR")   })
	aAdd(aCamp, {"EMISSA", , "Emissao"     , X3Picture("E1_EMISSAO") })
	aAdd(aCamp, {"VENC"  , , "Vencimento"  , X3Picture("E1_VENCTO")  })
	aAdd(aCamp, {"BORDER", , "Bordero"     , X3Picture("E1_NUMBOR")  })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("E1_CLIENTE") })
	aAdd(aCamp, {"LOJA"  , , "Loja"        , X3Picture("A1_LOJA")    })
	aAdd(aCamp, {"NRDOC" , , "Nº Doc"      , X3Picture("YA1_NRDOC")  })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_NOME")    })
*/
				cSEDBseek:=(xfilial("SE1")+(cAlias)->PREF+(cAlias)->TITULO+(cAlias)->PARC+(cAlias)->TIPO)
				MiniSP01(cSEDBseek,@aRetorn,{(cAlias)->TITULO,(cAlias)->PREF,(cAlias)->PARC,(cAlias)->TIPO})
				DbSelectArea(cAlias)
				aadd(aLista, {(cAlias)->TITULO, (cAlias)->IDSPEED})
//			EndIf
		EndIf
		(cAlias)->(dbSkip())
	EndDo
	/*	
	If Len(aLista) > 0
		aRetorn := U_SPEED03(aLista)

		If ValType(aRetorn) != "A" .Or. Len(aRetorn) <= 0
			aErro := {}
		EndIF
	EndIf
	If Len(aErro) > 0
		For nI := 1 to Len(aErro)
			aadd(aRetorn, {aErro[nI][1], aErro[nI][2], aErro[nI][3]})
		Next nI
	EndIf
	*/
Return Iif( (Len(aLista) > 0 .Or. Len(aErro) > 0), .T., .F. )


Static Function MiniSP01(cSEDBseek,aRetorn,aArrTIT)
   	Local aSpeedRet
   	Local aMsg      := {}
   	Local cImprime  := ""
    Local cMVPort   := PadR(AllTrim(SuperGetMV("SL_PORTAUT", .F., "")), TamSX3("A6_COD")[01])
    Local cMVAget   := PadR(AllTrim(SuperGetMV("SL_AGETAUT", .F., "")), TamSX3("A6_AGENCIA")[01])
    Local cMVCont   := PadR(AllTrim(SuperGetMV("SL_CONTAUT", .F., "")), TamSX3("A6_NUMCON")[01])
    dbSelectArea("SE1")
    dbSetOrder(1)
	SE1->(Dbseek(cSEDBseek))
 	aSpeedRet := U_SPEED01(4,cMVPort,cMVAget,cMVCont) // Inclui boleto e imprime
   	memowrit("C:\TEMP\Retcru_assis_SPEED04.txt",varinfo("aSpeedRet",aSpeedRet))
   	If ValType(aSpeedRet) == "A" .And. !Empty(aSpeedRet[1][3])
       	if len(aSpeedRet[1])>=7
        	cImprime := aSpeedRet[1][7]
    	endif
   	EndIf
   	If Len(aMsg) <= 0
    	aMsg := U_SPEEDRET(aSpeedRet)  // Função que trata as MEnsagens de Retorno. OK ou com Erro.
   	EndIf
    // ## Imprime Boleto
    If !Empty(cImprime)
		AADD(aRetorn,{aSpeedRet[1,1],aSpeedRet[1,2],aSpeedRet[1,3]})
        U_SPEEDPDF(cImprime)
    EndIf
	Sleep(1000)
Return


/*
Static Function Descarte()
	Local aAlias    := GetArea()
	Local aRet      := {}
	Local cMestErr  := ""
	Local aSpeedRet

	If !Empty(TREM->IDSPEED)
				
		If !U_SPEEDBAI(TREM->NRDOC, TREM->IDSPEED) //## Descarta título na TecnoSpeed
			cMestErr := "Não Foi possível descartar titulo"
		EndIf

	Else
		
		If !U_SPEEDDEL(TREM->NRDOC) //## Título sem registro na TecnoSpeed. Exclui somente da YA1
			cMestErr := "Não Foi possível descartar titulo"
		EndIf
	EndIf

	If Empty(cMestErr)
		dbSelectArea("SE1")
		dbSetOrder(1)
			
		If DbSeek(TREM->FILIAL+TREM->PREF+TREM->TITULO+TREM->PARC+TREM->TIPO)
			aSpeedRet := U_SPEED01(4, TREM->PORTAD, TREM->AGEDEP, TREM->CONTA)

			If ValType(aSpeedRet) != "A"
			 cMestErr := "Erro Inesperado"
			ElseIf Empty(aSpeedRet[1][3])
			 cMestErr := "Erro: " + aSpeedRet[1][2]
			ElseIf !(AllTrim(aSpeedRet[1][3]) $ "S1|S3")
			 cMestErr := "Título precisa estar com a situação de SALVO ou EMITIDO"
			EndIf

			If Empty(cMestErr)
				aRet := {aSpeedRet[1][1], aSpeedRet[1][2]}
			EndIf
			
		Else
		 cMestErr := "Título não encontrado"
		EndIf
	EndIf
	
	RestArea(aAlias)

Return Iif(Empty(cMestErr), aRet, cMestErr)
*/
Static Function cSQLDados()
	Local cQuery := ''

	// PASS: Fazer filtro para o títulos que serão transmitidos
	//Ex. Titulos já baixados
	cQuery := "Select SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_IDSPEED, " + CRLF
	cQuery += "   SE1.E1_VALOR, SE1.E1_EMISSAO, SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, SE1.E1_ITSSIT, SA1.A1_LOJA, SA1.A1_NOME " + CRLF
	cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
	cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA  And LEFT(SA1.A1_FILIAL,2) = LEFT(SE1.E1_FILIAL,2) "
	cQuery += " Where "
	//SE1.E1_NUMBOR Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
	cQuery += "   SA1.A1_SLGERA='S' " + CRLF
	cQuery += "   And SE1.E1_SALDO > 0.00 " + CRLF
	cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
	cQuery += "   And SE1.E1_PREFIXO Between '" + MV_PAR05 + "' And '" + MV_PAR06 + "' " + CRLF
	cQuery += "   And SE1.E1_NUM Between '" + MV_PAR07 + "' And '" + MV_PAR08 + "' " + CRLF
	cQuery += "   And SE1.E1_TIPO Between '" + MV_PAR09 + "' And '" + MV_PAR10 + "' " + CRLF
	cQuery += "   And SE1.E1_EMISSAO Between '" + DTOS(MV_PAR11) + "' And '" + DTOS(MV_PAR12) + "' " + CRLF
	cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR13) + "' And '" + DTOS(MV_PAR14) + "' " + CRLF
	cQuery += "   And SE1.E1_CLIENTE Between '" + MV_PAR15 + "' And '" + MV_PAR16 + "' " + CRLF
	cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += "   And SE1.E1_ITSSIT = '   ' " + CRLF // ## Pendente/Rejeitado/Emitido/Falha/Salvo
    memowrit("C:\temp\queryenvlote.txt",cQuery)
Return cQuery

Static Function ValidPerg()
	Local aPerg := {}
                                                                                          
	aadd(aPerg, {'01','Do Bordero ?'	,''	,'','mv_ch1','C',6,0,,'G','','MV_PAR01','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'02','Ate o Bordero ?' ,''	,'','mv_ch2','C',6,0,,'G','','MV_PAR02','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'03','Da Filial ?'	    ,''	,'','mv_ch3','C',2,0,,'G','','MV_PAR03','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'04','Ate Filial ?'    ,''	,'','mv_ch4','C',2,0,,'G','','MV_PAR04','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'05','Do Prefixo?'	   ,''	,'','mv_ch05','C',03,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'06','Ate o Prefixo?' ,''	,'','mv_ch06','C',03,0,,'G','','MV_PAR06','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'07','Do Titulo?'	   ,''	,'','mv_ch07','C',09,0,,'G','','MV_PAR07','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'08','Ate o Titulo?'  ,''	,'','mv_ch08','C',09,0,,'G','','MV_PAR08','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'09','Do Tipo?'	   ,''	,'','mv_ch09','C',03,0,,'G','','MV_PAR09','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'10','Ate Tipo?'      ,''	,'','mv_ch10','C',03,0,,'G','','MV_PAR10','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'11','Emissao De?'	   ,''	,'','mv_ch11','D',10,0,,'G','','MV_PAR11','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'12','Emissao Ate?'   ,''	,'','mv_ch12','D',10,0,,'G','','MV_PAR12','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'13','Vencimento De?' ,''	,'','mv_ch13','D',10,0,,'G','','MV_PAR13','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'14','Vencimento Ate?',''	,'','mv_ch14','D',10,0,,'G','','MV_PAR14','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'15','Do Cliente?'    ,''	,'','mv_ch15','C',06,0,,'G','','MV_PAR15','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'16','Ate o Cliente?' ,''	,'','mv_ch16','C',06,0,,'G','','MV_PAR16','','','','','','','','','','','','','','SA1','S','','',''})

	U_SPEEDSX1(aPerg, cPerg)
Return

Static Function CriaArrays()
	aCamp := {}
	aAdd(aCamp, {"OK"    , , ""            ,                         })
	aAdd(aCamp, {"FILIAL", , "Filial"      , X3Picture("E1_FILIAL")  })
	aAdd(aCamp, {"PREF"  , , "Pref"        , X3Picture("E1_PREFIXO") })
	aAdd(aCamp, {"TITULO", , "Título"      , X3Picture("E1_NUM")     })
	aAdd(aCamp, {"PARC"  , , "Parc"        , X3Picture("E1_PARCELA") })
	aAdd(aCamp, {"TIPO"  , , "Tipo"        , X3Picture("E1_TIPO")    })
	aAdd(aCamp, {"VALOR" , , "Valor"       , X3Picture("E1_VALOR")   })
	aAdd(aCamp, {"EMISSA", , "Emissao"     , X3Picture("E1_EMISSAO") })
	aAdd(aCamp, {"VENC"  , , "Vencimento"  , X3Picture("E1_VENCTO")  })
	aAdd(aCamp, {"BORDER", , "Bordero"     , X3Picture("E1_NUMBOR")  })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("E1_CLIENTE") })
	aAdd(aCamp, {"LOJA"  , , "Loja"        , X3Picture("A1_LOJA")    })
	aAdd(aCamp, {"NRDOC" , , "Nº Doc"      , X3Picture("YA1_NRDOC")  })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_NOME")    })

	aCores := {}
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S1'" , "BR_AMARELO" })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S3'" , "BR_AZUL"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S5'" , "BR_VERDE"   })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S9'" , "BR_BRANCO"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S6'" , "BR_PINK"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S8'" , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == ''  " , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S2'" , "BR_VERMELHO"})
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S4'" , "BR_LARANJA" })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S10'", "BR_PRETO"   })
Return

Static Function CriaSize()
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp := .T.
	oSize:AddObject("3NDROW", 100, 50, .T., .T.)
	oSize:Process()

	a3NDROW := {oSize:GetDimension("3NDROW","LININI"),;
				oSize:GetDimension("3NDROW","COLINI"),;
				oSize:GetDimension("3NDROW","LINEND"),;
				oSize:GetDimension("3NDROW","COLEND"),;
				oSize:GetDimension("3NDROW","XSIZE"),;
				oSize:GetDimension("3NDROW","YSIZE")}
Return

Static Function RegsOK(nOpc)
	Local nReg := TREM->(Recno())

	DbSelectArea("TREM")

	If nOpc == 1
		RecLock("TREM",.F.) 
			TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
		MsUnlock()

	ElseIf nOpc == 2
		TREM->(dbGoTop())

		Do While !TREM->(Eof())
			RecLock("TREM", .F.)
				TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")        
			MsUnlock()

			TREM->(dbSkip())
		EndDo
	EndIF

	TREM->(DbGoto(nReg))
	oMark:oBrowse:Refresh(.T.)
Return
