#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#Include 'fileio.ch'





/*
Integração Mobile Fornecedores
FB114INT

Funções Utilizadas:
u__sem101fat
u_ordauto
u_LeLogErro
//u_EnviaWF
*/

User Function FB114INT()
	Local aTables :={"SF1","SD1","SA2","SA2","SCQ","SB1","SF4","SB8","SC7","SC5","SC6","SD5","SB2","SF8","SF2","SD2","SE1","SE2","SE3","SE4","SE5","SC1","STJ","CT1","SC2","SED","SEV","SB6","SX5"}

	Private  cServInt := ''
	Private cNome:="FORNECEDORES_FB114INT"
	Private cDir:=""
	Private cDirLoc:=""
	Private _cLogInt:=""
	Private bSCHEDULE:= .T.
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando Processo de MANUTENÇÃO DE FORNECEDORES - FB114INT - " + DTOC(Date()) +' '+ Time() )
		// ADICIONADO PARA NÃO COSUMIR LICENÇAS
		RPCSetType(3) //Nao consome licensas
		RpcSetEnv('01','01',,,,GetEnvServer(),aTables) //Abertura do ambiente em rotinas automáticas
		// ( [ cRpcEmp ] [ cRpcFil ] [ cEnvUser ] [ cEnvPass ] [ cEnvMod ] [ cFunName ] [ aTables ] [ lShowFinal ] [ lAbend ] [ lOpenSX ] [ lConnect ] )
		//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'COM'  TABLES 'SF1,SD1,SA2,SA2,SCQ,SB1,SF4,SB8,SC7,SC5,SC6,SD5,SB2,SF8,SF2,SD2,SE1,SE2,SE3,SE4,SE5,SC1,STJ,CT1,SC2,SED,SEV,SB6,SX5'
		bSCHEDULE:= .F.
	EndIf

	cFilBk := cFilant

	conout("## FB114INT - Carregando parametro MV_BASEINT " + DTOC(Date()) +' '+ Time() )

	If GetMV("MV_BASEINT") == "P"
		cServInt := "IntegracaoServer.dbo."
		nHdl := U__Sem101FAT("Geracao_FORN_PROD")
		If nHdl == 0
			conout("GERACAO FORN - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif

	Else
		cServInt := "IntegracaoServer_Prototipo.dbo."
		nHdl := U__Sem101FAT("Geracao_FORN_PROT")
		If nHdl == 0
			conout("GERACAO FORN - JA ESTA EM USO.")
			RESET ENVIRONMENT
			Return
		Endif
	EndIf
	If bSCHEDULE
		Processa({|| FB114_()}, "Aguarde......")

	Else
		FB114_()
		RpcClearEnv()   //Libera o Ambiente
	EndIf




RETURN


Static Function FB114_()
	Local aCampos := {"A2_FILIAL", "A2_COD"}
	Local aArea := GetArea()
	Local cFilBk := ""
	Local aNotCpo := {}
	Local aAux := {}
	Local nX := 0
	Local aSA2 := {}
	Local nHdl := 0
	Local cEnter := CHR(13) + CHR(10)
	Local cMailLog := ''
	Local cQuery := ''
	Local aErro := {}
	Local nAtual := 0
	Local nAtual2 := 0
	Local bError
	Local oError
	Local nW
	Local nP:=0
	Local cA2_LOJA:=""
	Local nTotal := 100

	PRIVATE lMsErroAuto := .F.

	bError := ErrorBlock( { |oError| U_MyError( oError ) } )

	BEGIN SEQUENCE

		cQuery := " SELECT    "
		cQuery += " A2_NOME,A2_COD,A2_LOJA,A2_NREDUZ,A2_END,A2_BAIRRO,A2_EST,A2_COD_MUN,A2_MUN,A2_CEP,A2_TIPO,A2_CGC,A2_DDI,A2_DDD,A2_TEL,A2_INSCR,A2_INSCRM,"
		cQuery += " A2_PAIS,A2_EMAIL,A2_MSBLQL,A2_COMPLEM,A2_CODPAIS,A2_CONTA,A2_NR_END,A2_PFISICA,A2_IMPORT,A2_METODO," //IMPHORA,IMPDATA, "
		cQuery += " A2_NATUREZ,A2_GRPTRIB,A2_TIDVIRT"
		cQuery += " FROM [SERVER4]." + cServInt + "FORNECEDORES SA2 "
		cQuery += " WHERE   SA2.A2_IMPORT = 'X' ORDER BY A2_METODO DESC"
		conout("cQuery que será executada")
		conout(cQuery)

		_cLogInt+="cQuery que será executada" + cEnter
		_cLogInt+=cQuery+ cEnter


		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "_TRB", .F., .T.)
		dbSelectArea("_TRB")
		nTotal := Contar("_TRB","!Eof()")

		SX3->(dbSetOrder(2))
		For nX := 1 to (_TRB->(FCount()))
			If aScan(aNotCpo,alltrim(_TRB->(FieldName(nX)))) == 0
				If SX3->(DbSeek(_TRB->(FieldName(nX)))) .and. SX3->X3_TIPO == "D"
					TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
				Endif
			Endif
		Next nX

		_TRB->(dbGoTop())

		dbSelectArea("SA2")
		SA2->(dbSetOrder(1))
		conout("TOTAL DE REGISTROS ENCONTRADOS NA CONSULTA:" + cValToChar(nTotal))


		_cLogInt+="TOTAL DE REGISTROS ENCONTRADOS NA CONSULTA:" + cValToChar(nTotal) + cEnter
		nAtual:=0
		ProcRegua(1000)
		While !_TRB->(EoF())

			BEGIN SEQUENCE

				_cLogInt+="While INICIO"+ cEnter
				aAux := {}
				cIdVirtu := ""
				lAlt := .F.
				TCCONTYPE("TCPIP")
				cQuery := " SELECT A2_COD " + cEnter
				cQuery += " FROM " + RetSQLName("SA2") + " SA2 "  + cEnter
				cQuery += " WHERE SA2.A2_COD = '" + _TRB->A2_COD +  "' AND SA2.A2_LOJA = '" + _TRB->A2_LOJA +  "'"
				conout(cQuery)
				IIf(bSCHEDULE = .T.,IncProc("Lendo registros " +  cValToChar(nAtual) + " de " +  cValToChar(nTotal) + ". Atualizando Fornecedor : " + _TRB->A2_COD) ,)
				_cLogInt+=cQuery + cEnter
				dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB2", .F., .T.)
				dbSelectArea("TRB2")
				dbGoTop("TRB2")
				_cLogInt+="TcQuery OK" + cEnter
				_cLogInt+="Verifica se o fornecedor " + TRB2->A2_COD + "ja existe"+ cEnter
				conout("Verifica se o fornecedor " + TRB2->A2_COD + "ja existe" )
				nAtual++
				nAtual2++
				If nAtual>=1000
					nAtual2:=0
					ProcRegua(1000)
				EndIf


				If !(TRB2->(EoF()))
					_cLogInt+="SIM"+ cEnter
					conout("SIM")
					lAlt := .T.
				else
					conout("NÃO")
					_cLogInt+="NÃO"+ cEnter
				Endif
				TRB2->(DbCloseArea())

				For nX :=  1 to _TRB->(FCount())
					If aScan(aNotCpo,alltrim(_TRB->(FieldName(nX)))) == 0
						_cLogInt += "_TRB->" + _TRB->(FieldName(nX))+ cEnter
						If !Empty(&("_TRB->" + _TRB->(FieldName(nX))))
							if alltrim(_TRB->(FieldName(nX))) == 'A2_CODPAIS'
								aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,'.T.'})
								_cLogInt += "_TRB->" + _TRB->(FieldName(nX))+ cEnter
							Elseif alltrim(_TRB->(FieldName(nX))) == 'A2_COD'
								_cLogInt += "cIdVirtu"+ cEnter
								_cLogInt += "_TRB->" + _TRB->(FieldName(nX))+ cEnter
								cIdVirtu:= &(alltrim("_TRB->" + _TRB->(FieldName(nX))))
								If lAlt
									aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,NIL})
								EndIf
							Else
								aAdd(aAux,{ _TRB->(FieldName(nX)), &("_TRB->" + _TRB->(FieldName(nX))) ,NIL})
							Endif
						Endif
					Endif
				Next nX
				_cLogInt+="aClone(U_OrdAuto(aAux))"+ cEnter
				aSA2 := aClone(U_OrdAuto(aAux))
				_cLogInt+="aClone(U_OrdAuto(aAux)) FIM"+ cEnter

				lMsErroAuto := .F.
				lMsHelpAuto := .F.
				conout("##MsExecAuto ...  - FB114INT - FORN")
				If AllTrim(_TRB->A2_METODO) == 'A'
					MsExecAuto({|x,y| mata020(x,y)}, aSA2, 4)
				ElseIf AllTrim(_TRB->A2_METODO) == 'E'
					MsExecAuto({|x,y| mata020(x,y)}, aSA2, 5)
				Elseif AllTrim(_TRB->A2_METODO) == 'I'
					For nP :=  1 to Len(aSA2)

						If aSA2[nP][1]=='A2_LOJA'
							If Empty(Len(Alltrim(aSA2[nP][2])))
								aSA2[nP][2]='01'
							ElseIf Len(Alltrim(aSA2[nP][2]))=1
								aSA2[nP][2]:=StrZero(Val(aSA2[nP][2]),2)
							EndIf
							cA2_LOJA:=aSA2[nP][2]
							Exit
						EndIf
					Next nP
					BEGIN SEQUENCE

						MsExecAuto({|x,y| mata020(x,y)}, aSA2, 3)
					END SEQUENCE
				EndIf

				If lMsErroAuto
					_cLogInt += "******************************************************************************************************************************"
					_cLogInt += "MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)"
					aErro := GetAutoGRLog()
					For nW := 1 To Len(aErro)
						_cLogInt += aErro[nW] +  cEnter
					Next nW
					_cLogInt += "******************************************************************************************************************************"
					_cLogInt +="ERRO MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)"

					MostraErro(cDir, cNome + "_"+ _TRB->A2_COD+"_ERRO.TXT" )

					cQuery := ""
					cQuery += " update  [SERVER4]." + cServInt + "FORNECEDORES " + cEnter
					cQuery += " set   A2_IMPORT   	= 'F' "
					cQuery += " where "
					cQuery += " A2_IMPORT  = 'X'"
					cQuery += " AND    A2_COD = '" + _TRB->A2_COD +  "' AND A2_LOJA = '" + _TRB->A2_LOJA +  "'"

					TCSQLExec (cQuery)


				Else
					if lAlt
						_cLogInt+="FORNECEDOR "+SA2->A2_COD + " JA EXISTE NO TOTVS" +  cEnter
						cQuery := ""
						cQuery += " update  [SERVER4]." + cServInt + "FORNECEDORES " + cEnter
						cQuery += " set   A2_IMPORT   	= 'V' "
						cQuery += " where "
						cQuery += " A2_IMPORT = 'X' "
						cQuery += " AND   A2_COD = '" + _TRB->A2_COD +  "' AND A2_LOJA = '" + _TRB->A2_LOJA +  "'"
					Else

						cQuery := ""
						cQuery += " update  [SERVER4]." + cServInt + "FORNECEDORES " + cEnter
						cQuery += " set   A2_IMPORT   	= 'V', A2_TIDVIRT = '"+ cIdVirtu +"' , A2_COD = '" + SA2->A2_COD +"' "
						cQuery += "  , A2_LOJA = '" + cA2_LOJA +"' "
						cQuery += " where "
						cQuery += " A2_IMPORT  = 'X' "
						cQuery += " AND      A2_COD = '" + _TRB->A2_COD +  "' AND A2_LOJA = '" + _TRB->A2_LOJA +  "'"
					Endif
					_cLogInt+="QUERY EXECUTADA:" +  cEnter
					_cLogInt+=cQuery+  cEnter
					TCSQLExec (cQuery)
				EndIf
				_TRB->(dbSkip())
				_cLogInt += "Erro ocorrido: "
				U_LOGNOVO (cDir,cNome + SUBSTR(TIME(), 1, 2) +SUBSTR(TIME(), 4, 2)+SUBSTR(TIME(), 7, 2)  ,_cLogInt)
				_cLogInt:=""

				RECOVER
				_TRB->(dbSkip())
				_cLogInt += "Erro ocorrido: "
				U_LOGNOVO (cDir,"Erro"+cNome,_cLogInt)
				_cLogInt:=""


			END SEQUENCE

		EndDo

		_TRB->(dbCloseArea())

		RestArea(aArea)
		cFilAnt := cFilBk

		If nHdl > 0
			//conout("LIBEROU")
			U__Sem101FAT(nHdl)
			nHdl := 0
		Endif
		RECOVER
		_cLogInt += "Erro ocorrido: "
		U_LOGNOVO (cDir,"Erro"+cNome,_cLogInt)
		_cLogInt:=""

	END SEQUENCE
	ErrorBlock( bError )
	IF _cLogInt <>""
		U_LOGNOVO (cDir,"Erro"+cNome,_cLogInt)
	EndIf
Return

