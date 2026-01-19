#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FB103PCP ºAutor ³Claudio H. Ferreira	   ³Data ³  28/10/15  º±±
±±³Unidade   ³ TRS              ³ Contato ³claudio.henrique@totvs.com.br  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apontamento de ordem de producao                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FB103PCP(aOPsFeitas)
	Local cDB	  := ""
	Local aLog    := {}
	Local aLogTxt := {}
	Local aVetor  := {}
	Local nErro   := 0
	Local aVetMcd := {}
	Local _nRecno := nil
	Local cQuery2 := ""
	Local aArea := GetArea()
	Local _cDatabase := ""
	Local _cFilBk := cFilAnt
	Local _aCab1 := {}
	Local _atotitem := {}
	Local lFlagEr := .T.
	Local cCfOp  := ""
	Local cDocOp := ""
	Local cOpContr := ""
	Local lEntrou  := .F.
	Local aOPsFeitas := aOPsFeitas
	Local nI := 0
	Local nTotal:=0

	Private cMailLog := Alltrim(GetMv("MV_MAILPCP"))
	Private cDir:=""
	Private cNome:="FB103PCP"
	Private cDirLoc:=""
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
	ErrorBlock(oLastError)

	//-------------------------------
	Private _cServInt
	Private _cLog		:= ""
	Private _cErrof		:= ""
	Private _cGravaErr	:= ""
	Private nHdl := 0

	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	BEGIN SEQUENCE
		ConOut("## Iniciando processo de apontamento de ordem de producao - FB103PCP - " + DTOC(Date()) + ' ' + Time())
		_cLogInt +="## Iniciando processo de apontamento de ordem de producao - FB103PCP - " + DTOC(Date()) + ' ' + Time() +_cCRLF
		If GetMV("MV_BASEINT") == "P"
			_cDatabase := "IntegracaoServer.dbo."
		Else
			_cDatabase := "IntegracaoServer_Prototipo.dbo."
		EndIf

		ConOut(_cDatabase)
		_cLogInt +=_cDatabase
		If Len(aOPsFeitas) == 0
			_cLogInt +="## Nunhuma OP encontrada para apontamento - FB103PCP" +_cCRLF
			ConOut("## Nunhuma OP encontrada para apontamento - FB103PCP")
			//RESET ENVIRONMENT
			Return
		EndIf

		//U_ShowArray(aOPsFeitas)

		cQuery2 := "SELECT  * FROM "+ _cDatabase + "MOVEST SD3 " + CRLF
		cQuery2 += " WHERE SD3.D_E_L_E_T_ <> '*' "
		cQuery2 += " AND ("
		For nI := 1 to Len(aOPsFeitas)
			If nI == Len(aOPsFeitas)
				cQuery2 += " (SD3.D3_FILIAL = '" + AllTrim(aOPsFeitas[nI,1]) + "' AND SD3.D3_OP = '" + AllTrim(aOPsFeitas[nI,2]) + "') "
			Else
				cQuery2 += " (SD3.D3_FILIAL = '" + AllTrim(aOPsFeitas[nI,1]) + "' AND SD3.D3_OP = '" + AllTrim(aOPsFeitas[nI,2]) + "') OR "
			EndIf
		Next nI
		cQuery2 += " ) AND SD3.IMPORT = 'N' "
		cQuery2 += " AND SD3.D3_TM <> '010' "
		cQuery2 += " ORDER BY SD3.D3_FILIAL,SD3.D3_OP "
		_cLogInt +=cQuery2 +_cCRLF


		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery2), "MTRB", .F., .T.)

		//MemoWrite("C:\temp\FB103PCP.txt", cQuery2)

		ConOut("## Query SD3 - FB103PCP - " + DTOC(Date()) + ' ' + Time())
		ConOut(cQuery2)

		MTRB->(dbGoTop())
		_cLogInt +="ANTES While"+_cCRLF
		ConOut('1º While')
		Do While !MTRB->(EoF())
		//Sleep(0100)
			_cLogInt +="entrou While"+_cCRLF
			ConOut('entrou While')
			cFilOpCt := MTRB->D3_FILIAL
			cOpContr := MTRB->D3_OP
			ConOut("## Processando OP "+ MTRB->D3_OP +" - FB103PCP - " + DTOC(Date()) + ' ' + Time())
			_cLogInt +="## Processando OP "+ MTRB->D3_OP + _cCRLF
			//MsgRun("Lendo tabela SD3....", "Título", {|| MTRB->(DbEval({|x| nTotal++})) })
			BEGIN TRANSACTION
				// Tratamento para se, der erro em uma movimentação da OP, não fazer nenhuma movimentação da mesma.
				While cFilOpCt == MTRB->D3_FILIAL .AND. cOpContr == MTRB->D3_OP
					ConOut('passo 1 While')
					cFilAnt := MTRB->D3_FILIAL
					// OPs filhas
					_cLogInt +="## Processando OP LINHA 121"+_cCRLF
					//	MsgRun("Lendo tabela SD3..", "Título", {|| MTRB->(DbEval({|x| nTotal++})) })
					If  lFlagEr .AND. Right(Alltrim(MTRB->D3_OP),3) != "001" .AND. Empty(MTRB->D3_DTLANC) .AND. MTRB->IMPORT == 'N'//(MTRB->DATRF)
						_cLogInt +="## Processando OP LINHA 124"+_cCRLF
						ConOut('passo 2 While')
						nErro := 0
						lEntrou := .T.

						//Cria armazem se não existir
						If !SB2->(MsSeek( MTRB->D3_FILIAL + PADR(MTRB->D3_COD,15,' ') + MTRB->D3_LOCAL ))
							CriaSB2(PADR(MTRB->D3_COD,15,' '), MTRB->D3_LOCAL)
						Endif
						aVetor := {}
						aCampos := {}
						_atotitem := {}
						_aCab1 := { {"D3_DOC"	  , MTRB->D3_DOC         , '.T.'},;
						{"D3_TM" ,MTRB->D3_TM , NIL},;
						{"D3_EMISSAO" ,StoD(MTRB->D3_EMISSAO), NIL}}


						AADD(aVetor, {"D3_FILIAL" , MTRB->D3_FILIAL   		   , NIL})
						AADD(aVetor, {"D3_COD"    , Alltrim(MTRB->D3_COD)      , NIL})
						AADD(aVetor, {"D3_QUANT"  , MTRB->D3_QUANT-MTRB->D3_PERDA, NIL})
						AADD(aVetor, {"D3_CF"     , MTRB->D3_CF           	   , NIL})
						aADD(aVetor, {"D3_UM", 	 	fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(MTRB->D3_COD), "B1_UM")  	,NIL})
						AADD(aVetor, {"D3_OP"     , MTRB->D3_OP	   , NIL})
						AADD(aVetor, {"D3_LOCAL"  , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(MTRB->D3_COD), "B1_LOCPAD")    		   , NIL})
						AADD(aVetor, {"D3_EMISSAO", StoD(MTRB->D3_EMISSAO)	   , NIL})
						AADD(aVetor, {"D3_CC"     , MTRB->D3_CC       	       , NIL})
						AADD(aVetor, {"D3_GRUPO"  , MTRB->D3_GRUPO             , NIL})
						AADD(aVetor, {"D3_PERDA"  , MTRB->D3_PERDA             , NIL})

						lMsErroAuto:= .F.
						dbSelectArea("SD3")

						aadd(_atotitem,U_OrdAuto(aVetor))
						//U_ShowArray(_aCab1)
						//U_ShowArray(_atotitem)
						// Execauto para consumo de matéria prima/materiais intermediários dessa OP
						_cLogInt +="Execauto para consumo de matéria prima/materiais intermediários dessa OP"+_cCRLF
						MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3)

						If lMsErroAuto
							_cLogInt +="se der erro, atualizo todas movimentações para ERRO e disfaço as movimentações dessa OP"+_cCRLF
							//se der erro, atualizo todas movimentações para ERRO e disfaço as movimentações dessa OP
							DISARMTRANSACTION()
							MostraErro("\LogIntg\","ErroFB103PCP.log")
							_cLogInt +="\LogIntg\ErroFB103PCP.log"
							//ATUALIZAÇÃO DO FLAG DA TABELA DE INTEGRACAO
							aErro := u_LeLogErro(1,"\LogIntg\ErroFB103PCP.log", {"D3_OP", "D3_COD"} )
							cQuery := "UPDATE " + _cDatabase + "MOVEST SET IMPORT = 'E' "
							cQuery += " WHERE D_E_L_E_T_ <> '*' "
							cQuery += "  AND D3_FILIAL = '" + MTRB->D3_FILIAL  + "' "
							cQuery += "  AND D3_OP = '" + MTRB->D3_OP  + "' "
							TCSQLExec (cQuery)

							lFlagEr := .F.

							//u_EnviaWF("Erro no apontamento da Ordem de Produção FB103PCP", aErro,cMailLog )
						Else
							cQuery := "UPDATE " + _cDatabase + "MOVEST SET IMPORT = 'S' "
							cQuery += " WHERE D_E_L_E_T_ <> '*' "
							cQuery += "  AND D3_FILIAL = '" + MTRB->D3_FILIAL  + "' "
							cQuery += "  AND D3_COD = '" + MTRB->D3_COD  + "' "
							TCSQLExec (cQuery)
						Endif

					Endif
					cCfOp   := MTRB->D3_CF
					cDocOp   := MTRB->D3_DOC
					cOpContr := MTRB->D3_OP
					cFilOpCt := MTRB->D3_FILIAL
					MTRB->(DbSkip())
				EndDo
				If lFlagEr .AND. lEntrou
					ConOut('vai finalizar a OP')
					// Se não der erro na OP e entrar na parte de cadastro das movimentações a OP será finalizada.
					_cLogInt +="Se não der erro na OP e entrar na parte de cadastro das movimentações a OP será finalizada."+_cCRLF
					cQuery2 := "SELECT * FROM "+ _cDatabase + "ORDEMPROD SC2 " + CRLF
					cQuery2 += " WHERE SC2.D_E_L_E_T_ <> '*' "
					cQuery2 += " AND SC2.IMPORT = 'S' "
					cQuery2 += " AND SC2.C2_FILIAL = '"+ cFilAnt  +"' "
					cQuery2 += " AND SC2.C2_NUM = '"+ SUBSTR(cOpContr,1,6)  +"' "
					cQuery2 += " AND SC2.C2_ITEM = '"+ SUBSTR(cOpContr,7,2)  +"' "
					cQuery2 += " AND SC2.C2_SEQUEN = '"+ SUBSTR(cOpContr,9,3)  +"' "
					_cLogInt +=cQuery2+_cCRLF
					dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery2), "RTRB", .F., .T.)

					MemoWrite("C:\temp\FB103PCP.txt", cQuery2)

					ConOut("## Query SC2 - FB103PCP - " + DTOC(Date()) + ' ' + Time())
					ConOut(cQuery2)

					RTRB->(dbGoTop())

					aVetor := {}

					AADD(aVetor, {"D3_DOC"	  	 , cDocOp	              , NIL})
					AADD(aVetor, {"D3_TM" 		 ,'010' 				      , NIL})
					AADD(aVetor, {"D3_FILIAL" 	 , cFilAnt	     		  , NIL})
					AADD(aVetor, {"D3_COD"    	 , Alltrim(RTRB->C2_PRODUTO)      , NIL})
					AADD(aVetor, {"D3_QUANT"  	 , RTRB->C2_QUANT-RTRB->C2_PERDA , NIL})
					AADD(aVetor, {"D3_CF"     	 , cCfOp           	  , NIL})
					aADD(aVetor, {"D3_UM"		 , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(RTRB->C2_PRODUTO), "B1_UM")  	,NIL})
					AADD(aVetor, {"D3_OP"     	 , cOpContr        		  , NIL})
					AADD(aVetor, {"D3_LOCAL"  	 , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(RTRB->C2_PRODUTO), "B1_LOCPAD")    		   , NIL})
					AADD(aVetor, {"D3_EMISSAO"	 , StoD(RTRB->C2_EMISSAO) 	  , NIL})
					AADD(aVetor, {"D3_CC"     	 , RTRB->C2_CC       	      , NIL})
					AADD(aVetor, {"D3_GRUPO" 	 , '01'                       , NIL})
					AADD(aVetor, {"D3_PERDA"  	 , RTRB->C2_PERDA             , NIL})
					//MTRB->D3_OP

					aVetMcd := aVetor
					lMsErroAuto:= .F.
					//Finaliza OP

					_cLogInt +="Finaliza OP"+_cCRLF
					MsExecAuto({|x, y|MATA250(x, y)}, aclone(U_OrdAuto(aVetMcd)), 3)

					_cLogInt +="	MsExecAuto({|x, y|MATA250(x, y)}, aclone(U_OrdAuto(aVetMcd)), 3)" +_cCRLF
					If lMsErroAuto
						DISARMTRANSACTION()
						MostraErro("\LogIntg\","ErroFB103PCP.log")
						aErro := u_LeLogErro(1,"\LogIntg\ErroFB103PCP.log", {"D3_OP", "D3_COD"} )
						_cLogInt +=aErro +_cCRLF
						//u_EnviaWF("Erro na Finalização da OP - FB103PCP", aErro,cMailLog )

					Endif
					RTRB->(dbCloseArea())
				EndIf


			END TRANSACTION
			lFlagEr := .T.
			lEntrou  := .F.
		Enddo

		MTRB->(dbGoTop())
		lFlagEr := .T.
		lEntrou  := .F.

		Do While !MTRB->(EoF())
			cOpContr := MTRB->D3_OP
			cFilOpCt := MTRB->D3_FILIAL
			//MsgRun("Lendo tabela SD3..", "Título", {|| MTRB->(DbEval({|x| nTotal++})) })
			BEGIN TRANSACTION
				// Tratamento para se der erro em uma movimentação da OP, não fazer nenhuma movimentação da mesma.
				//MsgRun("Lendo tabela SD3....", "Título", {|| MTRB->(DbEval({|x| nTotal++})) })
				While cFilOpCt == MTRB->D3_FILIAL .AND. cOpContr == MTRB->D3_OP
					cFilAnt := MTRB->D3_FILIAL
					// OP's filhas
					If  lFlagEr .AND. Right(Alltrim(MTRB->D3_OP),3) == "001" .AND. Empty(MTRB->D3_DTLANC) .AND. MTRB->IMPORT == 'N' //DATRF)
						lEntrou  := .T.
						If !SB2->(MsSeek( MTRB->D3_FILIAL + PADR(MTRB->D3_COD,15,' ') + MTRB->D3_LOCAL ))
							CriaSB2(PADR(MTRB->D3_COD,15,' '), MTRB->D3_LOCAL)
						Endif

						aVetor := {}
						aCampos := {}
						_atotitem := {}
						_aCab1 := {{"D3_DOC"	  , MTRB->D3_DOC         , '.T.'},;
						{"D3_TM" ,MTRB->D3_TM , NIL},;
						{"D3_EMISSAO" ,StoD(MTRB->D3_EMISSAO), NIL}}


						AADD(aVetor, {"D3_FILIAL" , MTRB->D3_FILIAL   		   , NIL})
						AADD(aVetor, {"D3_COD"    , Alltrim(MTRB->D3_COD)      , NIL})
						AADD(aVetor, {"D3_QUANT"  , MTRB->D3_QUANT-MTRB->D3_PERDA , NIL})
						AADD(aVetor, {"D3_CF"     , MTRB->D3_CF           	   , NIL})
						aADD(aVetor, {"D3_UM", 	 	fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(MTRB->D3_COD), "B1_UM")  	,NIL})
						AADD(aVetor, {"D3_OP"     , MTRB->D3_OP        		   , NIL})
						AADD(aVetor, {"D3_LOCAL"  , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(MTRB->D3_COD), "B1_LOCPAD")    		   , NIL})
						AADD(aVetor, {"D3_EMISSAO", StoD(MTRB->D3_EMISSAO) 	   , NIL})
						AADD(aVetor, {"D3_CC"     , MTRB->D3_CC       	       , NIL})
						AADD(aVetor, {"D3_GRUPO"  , MTRB->D3_GRUPO             , NIL})
						AADD(aVetor, {"D3_PERDA"  , MTRB->D3_PERDA             , NIL})

						lMsErroAuto:= .F.
						dbSelectArea("SD3")

						aadd(_atotitem,U_OrdAuto(aVetor))
						//U_ShowArray(_aCab1)
						//U_ShowArray(_atotitem)
						// Execauto para consumo de matéria prima/materiais intermediários dessa OP
						ConOut(MTRB->D3_COD)
						MSExecAuto({|x,y,z| MATA241(x,y,z)},_aCab1,_atotitem,3)

						If lMsErroAuto
							ConOut('erro')
							//se der erro, atualizo todas movimentações para ERRO e desfaço as movimentações dessa OP
							DISARMTRANSACTION()
							MostraErro("\LogIntg\","ErroFB103PCP.log")
							aErro := u_LeLogErro(1,"\LogIntg\ErroFB103PCP.log", {"D3_OP", "D3_COD"} )
							cQuery := "UPDATE " + _cDatabase + "MOVEST SET IMPORT = 'E' "
							cQuery += " WHERE D_E_L_E_T_ <> '*' "
							cQuery += "  AND D3_FILIAL = '" + MTRB->D3_FILIAL  + "' "
							cQuery += "  AND D3_OP = '" + MTRB->D3_OP  + "' "
							TCSQLExec (cQuery)

							lFlagEr := .F.
							//u_EnviaWF("Erro no apontamento da Ordem de Produção - FB103PCP", aErro,cMailLog )
						Else
							ConOut('sem erro')
							cQuery := "UPDATE " + _cDatabase + "MOVEST SET IMPORT = 'S', IMPDATA = '"	+ DToC(MsDate()) + "', IMPHORA = '"	+   Time() + "'" "
							cQuery += " WHERE D_E_L_E_T_ <> '*' "
							cQuery += "  AND D3_FILIAL = '" + MTRB->D3_FILIAL  + "' "
							cQuery += "  AND D3_COD = '" + MTRB->D3_COD  + "' "
							cQuery += "  AND D3_OP = '" + MTRB->D3_OP  + "' "

							TCSQLExec (cQuery)

						Endif

					Endif
					cCfOp   := MTRB->D3_CF
					cDocOp   := MTRB->D3_DOC
					cOpContr := MTRB->D3_OP
					cFilOpCt := MTRB->D3_FILIAL
					MTRB->(DbSkip())
				EndDo

				If lEntrou .AND. lFlagEr
					// Se não der erro na OP e entrar na parte de cadastro das movimentações a OP será finalizada.

					cQuery2 := "SELECT * FROM "+ _cDatabase + "ORDEMPROD SC2 " + CRLF
					cQuery2 += " WHERE SC2.D_E_L_E_T_ <> '*' "
					cQuery2 += " AND SC2.IMPORT = 'S' "
					cQuery2 += " AND SC2.C2_FILIAL = '"+ cFilAnt  +"' "
					cQuery2 += " AND SC2.C2_NUM = '"+ SUBSTR(cOpContr,1,6)  +"' "
					cQuery2 += " AND SC2.C2_ITEM = '"+ SUBSTR(cOpContr,7,2)  +"' "
					cQuery2 += " AND SC2.C2_SEQUEN = '"+ SUBSTR(cOpContr,9,3)  +"' "

					dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery2), "RTRB", .F., .T.)

					ConOut("## Query SC2 2 - FB103PCP - "+ DTOC(Date()) + Time())
					ConOut(cQuery2)

					MemoWrite("C:\temp\FB103PCP.txt", cQuery2)
					RTRB->(dbGoTop())

					aVetor := {}

					AADD(aVetor, {"D3_DOC"	  	 , cDocOp	              , NIL})
					AADD(aVetor, {"D3_TM" 		 ,'010' 				      , NIL})
					AADD(aVetor, {"D3_FILIAL" 	 , cFilAnt	     		  , NIL})
					AADD(aVetor, {"D3_COD"    	 , Alltrim(RTRB->C2_PRODUTO)      , NIL})
					AADD(aVetor, {"D3_QUANT"  	 , RTRB->C2_QUANT-RTRB->C2_PERDA , NIL})
					AADD(aVetor, {"D3_CF"     	 , cCfOp           	  , NIL})
					aADD(aVetor, {"D3_UM"		 , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(RTRB->C2_PRODUTO), "B1_UM")  	,NIL})
					AADD(aVetor, {"D3_OP"     	 , cOpContr        		  , NIL})
					AADD(aVetor, {"D3_LOCAL"  	 , fBuscaCpo("SB1", 1, xFilial("SB1")+Alltrim(RTRB->C2_PRODUTO), "B1_LOCPAD")    		   , NIL})
					AADD(aVetor, {"D3_EMISSAO"	 , StoD(RTRB->C2_EMISSAO) 	  , NIL})
					AADD(aVetor, {"D3_CC"     	 , RTRB->C2_CC       	      , NIL})
					AADD(aVetor, {"D3_GRUPO" 	 , '01'                       , NIL})
					AADD(aVetor, {"D3_PERDA"  	 , RTRB->C2_PERDA             , NIL})
					lMsErroAuto:= .F.
					aVetMcd := aVetor

					MsExecAuto({|x, y|MATA250(x, y)}, aclone(U_OrdAuto(aVetMcd)), 3)
					If lMsErroAuto
						ConOut('erro')
						DISARMTRANSACTION()
						MostraErro("\LogIntg\","ErroFB103PCP.log")
						aErro := u_LeLogErro(1,"\LogIntg\ErroFB103PCP.log", {"D3_OP", "D3_COD"} )

						//u_EnviaWF("Erro na Finalização da OP - FB103PCP", aErro,cMailLog )

					Endif
					RTRB->(dbCloseArea())
				EndIf

			END TRANSACTION
			lFlagEr := .T.
			lEntrou  := .F.
		Enddo
		MTRB->(dbCloseArea())

		RestArea(aArea)
		ErrorBlock(oLastError)
		RECOVER


		_cLogInt+=_cGravaErr
		_cLogInt+=cErro
		_cLogInt+=cError
		U_LOGNOVO (cDir,cNome,_cLogInt)
		_cLogInt:=""


		ErrorBlock(oLastError)
	END SEQUENCE

	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return