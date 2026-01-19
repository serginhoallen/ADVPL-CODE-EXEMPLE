#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} KLLD001
Gatilho que dependendo da TES solicta preenchimento de campos de lote/dt validade/serie
@author Verticais
@since 11/04/2018
@version 1.0
@param
@history 11/04/2018, Thiel, Criação
/*/

User Function KLLD001()
	Local aRet := {}
	Local aParamBox := {}
	Local cTESPARM := ""
	Local cDataVal := ""
	Local cCodProd := ''
	Local cTes := ''
	Local lOK := .F.
	Local lExSerie := .F.
	Local lAltDados := .T.
	Local nPos00 := aScan(aHeader,{ |x| Upper(AllTrim(x[2]))  == "C6_TES" })
	Local nPos01 := 0
	Local nPos02 := 0
	Local nPos03 := 0
	Local nPos04 := 0
	Local dDtNova := CTOD(cDataVal)

	Private dDataVal := CTOD(cDataVal)
	Private cLoteL := ''
	Private cSeriL := ''

	// Jorge Alberto - Solutio - 18/10/2018 - Incluído o tratamento para a rotina automática.
    If ( Type("l410Auto") <> "U" .And. l410Auto )
		cTes := aCols[n,nPos00]
		Return( cTes )
    EndIf

	cTESPARM := GetNewPar("LM_TESLOTE","")
	cDataVal := AllTrim(GetNewPar("LM_VALLOTE","31/12/2049"))
	nPos01 := aScan(aHeader,{ |x| Upper(AllTrim(x[2]))  == "C6_PRODUTO" })
	nPos02 := aScan(aHeader,{ |x| Upper(AllTrim(x[2]))  == "C6_LMLOTE" })
	nPos03 := aScan(aHeader,{ |x| Upper(AllTrim(x[2]))  == "C6_LMVALID" })
	nPos04 := aScan(aHeader,{ |x| Upper(AllTrim(x[2]))  == "C6_LMSERIE" })

//alert(cDataVal + "  "+DTOC(dDataVal))

	//Apaga o arquivo de profile do ParamBox
	verProf()

	cCodProd := aCols[n,nPos01]
	cTes := aCols[n,nPos00]
    if(AllTrim(DTOS(aCols[n,nPos03])) <> '')
		dDataVal := aCols[n,nPos03]
    EndIf
	cLoteL := aCols[n,nPos02]
	cSeriL := aCols[n,nPos04]

    If(!empty(cTESPARM) .AND. !empty(cCodProd))
		//Verifica se controla lote
        if(POSICIONE("SB1",1,xFilial("SB1") + cCodProd,"B1_RASTRO") == 'L' .AND. cTes $ cTESPARM)
		//------------------------------------------------------------------------------------------------------Verifica se existe no SBF ------------------------------
			aRet := {}
			aParamBox := {}
			aAdd(aParamBox,{1,"Nr.Serie"		,cSeriL		,"","","","",80,.T.})
            While .T.
				lOK := .T.
                If ParamBox(aParamBox,"Nr. Serie",@aRet)
					//Verifica se esta serie já não foi utilizada
					lSerie := VerSerie(cCodProd, MV_PAR01, nPos04, n)
                    if( lSerie )
                        If !MsgYesNo("Nr. Serie: "+MV_PAR01+" Produto: "+cCodProd+" já foi utilizado."+char(10)+char(13)+" Continuar mesmo assim?"  )
							lOK := .F.
                        Else

                        Endif
                    EndIf

					//A serie ainda não foi utilizada - continua
                    if(lOK)
						aSerie := GetLote(cCodProd, MV_PAR01)
                        if(Len(aSerie) > 0)
                            if(!empty(aSerie[1]) .AND. !empty(DTOS(aSerie[2])))
								lExSerie := .T.
                            EndIf
                        EndIf
                        if( !lExSerie )
                            If !MsgYesNo("Nr. Série: "+MV_PAR01+" Produto: "+cCodProd+" não encontrado."+char(10)+char(13)+" Continuar mesmo assim?"  )
								lOK := .F.
                            Endif
                        EndIf

                        If lOK
							cSeriL := MV_PAR01
                            if( lExSerie )
								cLoteL := aSerie[1]
								dDtNova := aSerie[2]

								aCols[n,nPos02] := cLoteL
								aCols[n,nPos03] := dDtNova
								dDataVal		:= dDtNova
								aCols[n,nPos04] := MV_PAR01
								lAltDados := .F.
                            EndIf
							EXIT
                        EndIf
                    Else
						Return ''
                    Endif
                EndIf
            EndDo
		//------------------------------------------------------------------------------------------------------Não existe no SBF --------------------------------------
			aRet := {}
			aParamBox := {}
			cAltDados := ".T."
            if(!lAltDados)
				cAltDados := ".F."
            EndIf
			aAdd(aParamBox,{1,"Dt. Validade"	,DTOC(dDataVal)	,"@R 99/99/9999",'LEN(MV_PAR01) >= 8',"" ,cAltDados, 50, .T.})
			aAdd(aParamBox,{1,"Lote"			,cLoteL		,"","","",cAltDados,80,.T.})
			aAdd(aParamBox,{1,"Nr.Serie"		,cSeriL		,"","","",cAltDados,80,.T.})

            While .T.
				lOK := .T.
                If ParamBox(aParamBox,"Informações de Lote/Serie/Validade",@aRet)

					lLote := VerLote(cCodProd, MV_PAR02, MV_PAR03)
                    if( !lLote)
                        If !MsgYesNo("Não existe Lote: "+MV_PAR02+" Nr. Serie: "+MV_PAR03+char(10)+char(13)+" Produto: "+cCodProd+"."+char(10)+char(13)+" Continuar mesmo assim?"  )
							lOK := .F.
                        Endif
                    EndIf
					lSerie := VerSerie(cCodProd, MV_PAR03, nPos04, n)
                    if( lSerie )
                        If !MsgYesNo("Nr. Serie: "+MV_PAR03+" Produto: "+cCodProd+" já foi utilizado."+char(10)+char(13)+" Continuar mesmo assim?"  )
							lOK := .F.
                        Endif
                    EndIf

                    if AT('/', MV_PAR01 ) > 0
						dDtNova := CTOD(SUBSTR(MV_PAR01,1,2) + "/" + SUBSTR(MV_PAR01,4,2) + "/" + SUBSTR(MV_PAR01,7,4))
                    Else
						dDtNova := CTOD(SUBSTR(MV_PAR01,1,2) + "/" + SUBSTR(MV_PAR01,3,2) + "/" + SUBSTR(MV_PAR01,5,4))
                    EndIf

                    if(dDtNova <> dDataVal)
                        If !ApMsgNoYes ("Confirma a alteração na data de validade?")
							lOK := .F.
                        Endif
                    EndIf

                    If lOK
						aCols[n,nPos02] := MV_PAR02
						aCols[n,nPos03] := dDtNova
						aCols[n,nPos04] := MV_PAR03

						EXIT
                    Else
						cLoteL := MV_PAR02
						cSeriL := MV_PAR03
                    EndIf
                Else
					Return ''
                Endif
            EndDo
        EndIf
    EndIf

Return cTes

/*
 * Verifica se existe o Lote e Nr. Serie na SBF
 */
Static Function VerLote(cProd, cLote, cSerie)
	Local aArea := GetArea()
	Local lRet := .F.
	Local cQuery := ''

	cQuery := "	SELECT SBF.*"
	cQuery += " FROM " + RETSQLTAB("SBF")
	cQuery += " WHERE " + RETSQLFIL("SBF")
	cQuery += "   AND " + RETSQLDEL("SBF")
	cQuery += " 	AND SBF.BF_PRODUTO = '" + cProd + "'"
	cQuery += " 	AND SBF.BF_LOTECTL = '" + cLote + "'"
	cQuery += " 	AND SBF.BF_NUMSERI = '" + cSerie + "'"

	cQuery := ChangeQuery( cQuery )
	DbUseArea( .T., 'TOPCONN', TCGenQry(,,cQuery), 'TMP2', .F., .T. )
	DbSelectArea("TMP2")
	DbGoTop()

    While TMP2->(!Eof())
		lRet := .T.
		TMP2->(dbSkip())
    EndDo
	TMP2->(DbCloseArea())
	RestArea(aArea)
Return lRet

/*
 * Verifica se existe o nr. Serie na SBF
 */
Static Function GetLote(cProd, cSerie)
	Local aArea := GetArea()
	Local aRet := {}
	Local cQuery := ''

	cQuery := "	SELECT SBF.*"
	cQuery += " FROM " + RETSQLTAB("SBF")
	cQuery += " WHERE " + RETSQLFIL("SBF")
	cQuery += "   AND " + RETSQLDEL("SBF")
	cQuery += " 	AND SBF.BF_PRODUTO = '" + cProd + "'"
	//cQuery += " 	AND SBF.BF_LOTECTL = '" + cLote + "'"
	cQuery += " 	AND SBF.BF_NUMSERI = '" + cSerie + "'"

	cQuery := ChangeQuery( cQuery )
	DbUseArea( .T., 'TOPCONN', TCGenQry(,,cQuery), 'TMP3', .F., .T. )
	TcSetField( 'TMP3', "BF_DATAVEN", "D", 8, 0 )
	DbSelectArea("TMP3")
	DbGoTop()
    While TMP3->(!Eof())
		aAdd(aRet, TMP3->BF_LOTECTL)
		aAdd(aRet, TMP3->BF_DATAVEN)
		TMP3->(dbSkip())
    EndDo
	TMP3->(DbCloseArea())
    if(Len(aRet) > 0)
        if(empty(DTOS(aRet[2])) .AND. !empty(aRet[1]))
			cQuery := "	SELECT SB8.*"
			cQuery += " FROM " + RETSQLTAB("SB8")
			cQuery += " WHERE " + RETSQLFIL("SB8")
			cQuery += "   AND " + RETSQLDEL("SB8")
			cQuery += " 	AND SB8.B8_PRODUTO = '" + cProd + "'"
			cQuery += " 	AND SB8.B8_LOTECTL = '" + aRet[1] + "'"
			//cQuery += " 	AND SB8.BF_NUMSERI = '" + cSerie + "'"

			cQuery := ChangeQuery( cQuery )
			DbUseArea( .T., 'TOPCONN', TCGenQry(,,cQuery), 'TMP3', .F., .T. )
			TcSetField( 'TMP3', "B8_DTVALID", "D", 8, 0 )
			DbSelectArea("TMP3")
			DbGoTop()

            While TMP3->(!Eof())
				aRet[2] := TMP3->B8_DTVALID
				TMP3->(dbSkip())
            EndDo
			TMP3->(DbCloseArea())
        EndIf
    EndIf
	RestArea(aArea)
Return aRet

Static Function VerSerie(cProd, cSerie, nPos, nLin)
	Local aArea := GetArea()
	Local lRet := .F.
	Local cQuery := ''
	Local nI := 0

    For nI := 1 to Len(aCols)
        If(nI <> nLin .AND. AllTrim(aCols[nI, nPos]) == AllTrim(cSerie))
			lRet := .T.
        EndIf
    Next nI

    if(!lRet)
		cQuery := "	SELECT SC6.*"
		cQuery += " FROM " + RETSQLTAB("SC6")
		cQuery += " WHERE " + RETSQLFIL("SC6")
		cQuery += "   AND " + RETSQLDEL("SC6")
		cQuery += " 	AND SC6.C6_PRODUTO = '" + cProd + "'"
		cQuery += " 	AND SC6.C6_LMSERIE = '" + cSerie + "'"

		cQuery := ChangeQuery( cQuery )
		DbUseArea( .T., 'TOPCONN', TCGenQry(,,cQuery), 'TMP2', .F., .T. )
		DbSelectArea("TMP2")
		DbGoTop()

        While TMP2->(!Eof())
			lRet := .T.
			TMP2->(dbSkip())
        EndDo
		TMP2->(DbCloseArea())
    EndIf

	RestArea(aArea)
Return lRet

Static Function verProf()
	Local cArq := "\PROFILE\u_KLLD001.prb"
    If File(cArq)
		FERASE(cArq)
    EndIf
Return