#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
Geração dos produtos, estruturas e operações
FB101PCP
Usa os fontes abaixo:
U_ORDAUTO
//u_EnviaWF
U_LELOGERRO
*/

/*	Observações:
-Se houver problemas na importação das estruturas (componentes que não aparecem), primeiro verificar o nivel dos mesmos
Depois tentar cadastrar a estrutura ao contrário (exemplo na MEPEL)
*/
User Function FB101PCP()
	Private cEnter := CHR(13) + CHR(10)
	Private _cServInt
	Private cMailLog := ""


	//Conout(U_CAB_LOG())
	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		conout("##Iniciando processo de importação de produtos, estruturas, e roteiros - FB101PCP")
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01' USER 'integracao' PASSWORD 'totvs@virtuallis' MODULO 'PCP'  TABLES 'SG2,SB1,SG1'
		cMailLog := Alltrim(GetMv("MV_MAILPCP"))
		Procimp()
	Else
		conout("##Iniciando processo de importação de produtos, estruturas, e roteiros - FB101PCP")
		cMailLog := Alltrim(GetMv("MV_MAILPCP"))
		Processa({|| Procimp() },"Efetuando Importações...")
	EndIf

Return

Static Function Procimp()

	Procregua(3)

	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

    conout("Importação Produtos:  IncProc()")

	IncProc()

	    conout("Processa produtos:  u_ProcProduto()")
	u_ProcProduto() //Processa produtos

	IncProc()
	//20200217 - PAULO
	//  conout("processa estrutura TA FUNFANDO:  u_ProcEstrut()")
	//u_ProcEstrut() //processa estrutura TA FUNFANDO

	IncProc()
	//  conout("processa roteiros TA FUNFANDO  u_ProcRot()")
	//u_ProcRot()	//processa roteiros TA FUNFANDO

return

User Function ProcProduto()

	Local _cQuery := ""
	Local _aArea  := GetArea()
	Local _nI	  := 0

	Local aCampos := {"B1_FILIAL", "B1_COD"}

	Local nCntFor := 0
	Local _cFilAnt := cFilant

	Private lMsErroAuto := .T.
	Private lMsHelpAuto := .F.
	Private l010Auto := .T.


	conout("##Buscando dados ...  - FB101PCP")


	_cQuery += " SELECT * "
	_cQuery += " FROM   [SERVER4]." + _cServInt + "PRODUTOS PROD "
	_cQuery += " WHERE  PROD.IMPORT = 'N' "

	//MemoWrite("C:\Temp\FB101PCPProd.txt", _cQuery)
	TcQuery _cQuery new alias "_TRB"

	//U_ShowTRB("_TRB")

	_TRB->(dbGoTop())

	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))

	If SX3->(dbSeek("SB1"))
		While(SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "SB1")

		If SX3->X3_TIPO == "D"
			TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
		EndIf
		SX3->(dbSkip())

	EndDo
EndIf

_TRB->(dbGoTop())

dbSelectArea("SB1")
SB1->(dbSetOrder(1))

While !_TRB->(EoF())


	_cQuery := " SELECT B1_FILIAL "
	//_cQuery += " FROM [SERVER4].PROTHEUS_PRODUCAO.dbo." + RetSQLName("SB1") + " SB1 "
	_cQuery += " FROM " + RetSQLName("SB1") + " SB1 "
	_cQuery += " WHERE SB1.B1_COD = '" + _TRB->B1_COD +  "'"

	//MemoWrite("C:\Temp\FB101PCPFILIAL.txt", _cQuery)

	TcQuery _cQuery new alias "TRB2"

	// Verifica se o produto ja nao existe
	If !(TRB2->(EoF()))
		_aAuxCab := {}
		//cFilant := _TRB->B1_FILIAL

		// Percorre todos os campos da tabela SB1
		For nCntFor := 1 To SB1->(FCount())
			// Alimenta o campo da SB1 com o respectivo da TRB
			If !( SB1->(FieldName(nCntFor)) == "B1_MOPC") .and. !( SB1->(FieldName(nCntFor)) == "B1_PORCPRL") .and.;
			 !( SB1->(FieldName(nCntFor)) == "B1_GRPCST") .and. !( SB1->(FieldName(nCntFor)) == "B1_CEST")  .and.;
			  !( SB1->(FieldName(nCntFor)) == "B1_AFASEMT") .and. !( SB1->(FieldName(nCntFor)) == "B1_AIMAMT") .and.;
			   !( SB1->(FieldName(nCntFor)) == "B1_AFUNDES") .and. !( SB1->(FieldName(nCntFor)) == "B1_GRPTI") .and.;
			   !( SB1->(FieldName(nCntFor)) == "B1_CODGTIN")
				If !Empty(&("_TRB->" + SB1->(FieldName(nCntFor))))
					aAdd(_aAuxCab,{ SB1->(FieldName(nCntFor)), &("_TRB->" + SB1->(FieldName(nCntFor))) ,Nil})
				EndIf

			EndIf
		Next nCntFor

		_aAutoCab := aClone(U_OrdAuto(_aAuxCab))

		lMsErroAuto := .F.
		lMsHelpAuto := .F.

		conout("##MsExecAuto ...  - FB101PCP - PROD")
		//U_ShowArray(_aAutoCab)
		MsExecAuto({|x,y| MATA010(x,y)}, _aAutoCab, 4)

		If lMsErroAuto

			MostraErro("\LogIntg\", "ErroIncProd.log")
			aErro := u_LeLogErro(1,"\LogIntg\ErroIncProd.log", aCampos )
			//u_EnviaWF("Inclusão de Produtos", aErro , cMailLog )

			_sQuery := ""
			_sQuery += " update  [SERVER4]." + _cServInt + "PRODUTOS " + cEnter
			_sQuery += " set   IMPORT   	= 'E',"
			_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
			_sQuery += " where "
			_sQuery += " IMPORT  = 'N'"
			_sQuery += " and   B1_COD   = '" + _TRB->B1_COD + "'"

			//MemoWrite("C:\Temp\UpdateProd.txt",_sQuery )

			TCSQLExec (_sQuery)
		Else

			_sQuery := ""
			_sQuery += " update  [SERVER4]." + _cServInt + "PRODUTOS " + cEnter
			_sQuery += " set   IMPORT   	= 'K',"
			_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
			_sQuery += " where "
			_sQuery += " IMPORT  = 'N'"
			_sQuery += " and   B1_COD   = '" + _TRB->B1_COD + "'"

			//MemoWrite("C:\Temp\UpdateProd.txt",_sQuery )

			TCSQLExec (_sQuery)
		EndIf

	Else
		_aAuxCab := {}
		//cFilant := _TRB->B1_FILIAL

		// Percorre todos os campos da tabela SB1
		For nCntFor := 1 To SB1->(FCount())

			// Alimenta o campo da SB1 com o respectivo da TRB
			If !( SB1->(FieldName(nCntFor)) == "B1_MOPC") .and. !( SB1->(FieldName(nCntFor)) == "B1_PORCPRL") .and.;
			 !( SB1->(FieldName(nCntFor)) == "B1_GRPCST") .and. !( SB1->(FieldName(nCntFor)) == "B1_CEST") .and.;
			 !( SB1->(FieldName(nCntFor)) == "B1_AFASEMT")  .and. !( SB1->(FieldName(nCntFor)) == "B1_AIMAMT") .and.;
			 !( SB1->(FieldName(nCntFor)) == "B1_AFUNDES") .and. !( SB1->(FieldName(nCntFor)) == "B1_GRPTI") .and.;
			 !( SB1->(FieldName(nCntFor)) == "B1_FILIAL") .and. !( SB1->(FieldName(nCntFor)) == "B1_CODGTIN")

				If ( alltrim(SB1->(FieldName(nCntFor))) == "B1_UM")
					If !Empty(&("_TRB->" + SB1->(FieldName(nCntFor))))
						aAdd(_aAuxCab,{ SB1->(FieldName(nCntFor)), &("_TRB->" + SB1->(FieldName(nCntFor))) ,".T."})
					EndIf
				Else
					If !Empty(&("_TRB->" + SB1->(FieldName(nCntFor))))
						aAdd(_aAuxCab,{ SB1->(FieldName(nCntFor)), &("_TRB->" + SB1->(FieldName(nCntFor))) ,".T."})
					EndIf
				EndIf
			EndIf
		Next nCntFor

		_aAutoCab := aClone(U_OrdAuto(_aAuxCab))
		lMsErroAuto := .F.
		lMsHelpAuto := .F.
		//U_ShowArray(_aAutoCab)
		conout("##MsExecAuto ...  - FB101PCP - PROD")
		MsExecAuto({|x,y| MATA010(x,y)}, _aAutoCab, 3)

		If lMsErroAuto

			MostraErro("\LogIntg\", "ErroIncProd.log")
			aErro := u_LeLogErro(1,"\LogIntg\ErroIncProd.log", aCampos )
			//u_EnviaWF("Inclusão de Produtos", aErro,cMailLog )

			_sQuery := ""
			_sQuery += " update  [SERVER4]." + _cServInt + "PRODUTOS " + cEnter
			_sQuery += " set   IMPORT   	= 'E',"
			_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
			_sQuery += " where "
			_sQuery += " IMPORT  = 'N'"
			_sQuery += " and   B1_COD   = '" + _TRB->B1_COD + "'"

			//MemoWrite("C:\Temp\UpdateProd.txt",_sQuery )

			TCSQLExec (_sQuery)
		Else

			_sQuery := ""
			_sQuery += " update  [SERVER4]." + _cServInt + "PRODUTOS "
			_sQuery += " set   IMPORT   	= 'K',"
			_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
			_sQuery += "       IMPHORA = '"	+   Time() + "'"
			_sQuery += " where "
			_sQuery += " IMPORT  = 'N'"
			_sQuery += " and   B1_COD   = '" + _TRB->B1_COD + "'"

			//MemoWrite("C:\Temp\UpdateProd.txt",_sQuery )

			TCSQLExec (_sQuery)
		EndIf

	EndIf
	TRB2->(dbCloseArea())
	_TRB->(Dbskip())
EndDo

_TRB->(dbCloseArea())

RestArea(_aArea)
cFilAnt := _cFilant
Return

User Function ProcEstrut()
	Local _cCod := _cCodAnt := _cCmpAnt := ""
	Local _cArq := ""
	Local _cQuery := ""
	Local _aArea     := GetArea()
	Local _cOper := 3
	Local nCntFor := 0
	Local aCampos := {"G1_FILIAL", "G1_COD", "G1_COMP"}

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.
	//conout(U_CAB_LOG())
	conout("##Buscando dados ...  - FB101PCP")
	_cQuery += " SELECT * "
	_cQuery += " FROM   [SERVER4]." + _cServInt + "ESTRUTURA EST " + cEnter
	_cQuery += " WHERE  EST.IMPORT = 'N' "  + cEnter
	_cQuery += " GROUP BY G1_FILIAL, G1_COD, G1_COMP, G1_QUANT, G1_PERDA, G1_NIV, G1_NIVINV, IMPORT, "  + cEnter
	_cQuery += "          G1_TRT, G1_INI, G1_FIM, G1_OBSERV, G1_FIXVAR, G1_GROPC, G1_OPC, G1_REVINI, "  + cEnter
	_cQuery += "          G1_REVFIM,G1_POTENCI, G1_OK, G1_VLCOMPE, G1_TIPVEC, G1_VECTOR, "  + cEnter
	_cQuery += "          D_E_L_E_T_, R_E_C_N_O_, R_E_C_D_E_L_, IMPORT, IMPDATA, IMPHORA "  + cEnter
	_cQuery += " ORDER BY G1_NIV,G1_COD, G1_COMP "  + cEnter

	//MemoWrite("C:\Temp\FB101PCPEST.txt", _cQuery)
	conout(_cQuery)
	TcQuery _cQuery new alias "_TRB"

	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))

	If SX3->(dbSeek("SG1"))
		While(SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "SG1")

		If SX3->X3_TIPO == "D"
			TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
		End
		SX3->(dbSkip())

	EndDo
EndIf

_TRB->(dbGoTop())

While !_TRB->(EoF())
	_cCod   := _TRB->G1_COD
	_cCoMP  := _TRB->G1_COMP
	_cFilTs := _TRB->G1_FILIAL

	If 	_cCod <> _cCodAnt

		PARAMIXB1 := {}
		PARAMIXB2 := {}
		_atemp := {}

		dbSelectArea("SG1")
		SG1->(dbSetOrder(1))
		If SG1->( MsSeek(_cFilTs + _cCod ) )
			While SG1->(!EoF()) .And. SG1->G1_COD == _cCod
				RecLock( "SG1", .F.)

				SG1->(dbDelete())

				SG1->(MsUnlock())
				SG1->(dbSkip())
			EndDo
		EndIf

		PARAMIXB1 := {	{"G1_COD"  ,  _cCod,   	Nil},;
			{"G1_QUANT",      1,	Nil},;
			{"NIVALT"  ,    "N",   	Nil}}

		PARAMIXB1 := aClone (U_OrdAuto (PARAMIXB1))
	ENDIF

	_cCodAnt:= _cCod
	_cCmpAnt:= _cComp
	_cNivel := "1"

	aStruct := {}

	dbSelectArea("SB1")
	SB1->(dbsetorder(1))

	If aScan(_atemp, {|x| x[2] ==  Padr( _TRB->G1_COMP,TamSx3('B1_COD')[1])  .and. x[1] ==  Padr( _TRB->G1_COD,TamSx3('B1_COD')[1])}) == 0
		If 	SB1->( MsSeek(xFilial("SB1") + _cCoMP ) )

		 // Percorre todos os campos da tabela SG1
			For nCntFor := 1 To SG1->(FCount())

				// Alimenta o campo da SG1 com o respectivo da TRB
				If ( SG1->(FieldName(nCntFor))!="G1_FILIAL")
					If ( SG1->(FieldName(nCntFor)) == "G1_COD")
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)),  Padr( _TRB->G1_COD,TamSx3('B1_COD')[1])	,Nil})

					ElseIf ( SG1->(FieldName(nCntFor)) == "G1_POTENCI")
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)),  &("_TRB->" + SG1->(FieldName(nCntFor)))	,'.T.'})

					ElseIf ( SG1->(FieldName(nCntFor)) == "G1_COMP")
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)),  Padr( _TRB->G1_COMP,TamSx3('B1_COD')[1])	,Nil})

					ElseIf ( SG1->(FieldName(nCntFor)) == "G1_NIV")
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)), AllTrim(StrZero(Val(_TRB->G1_NIV)))		,Nil})

					ElseIf ValType(&("_TRB->" + SG1->(FieldName(nCntFor)))) == 'N'
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)),  &("_TRB->" + SG1->(FieldName(nCntFor)))	,Nil})
					ElseIf !Empty(&("_TRB->" + SG1->(FieldName(nCntFor))))
						aAdd(aStruct,{ SG1->(FieldName(nCntFor)),  &("_TRB->" + SG1->(FieldName(nCntFor)))	,Nil})
					EndIf
				Else
					aAdd(aStruct,{ SG1->(FieldName(nCntFor)), _cFilTs,Nil})
				EndIf

			Next nCntFor

			aADD(PARAMIXB2, aClone (U_OrdAuto (aStruct)))
			aADD(_atemp,{ Padr( _TRB->G1_COD,TamSx3('B1_COD')[1]),  Padr( _TRB->G1_COMP,TamSx3('B1_COD')[1])})

		Else
			//u_EnviaWF("Inclusão de Estruturas", "Erro na inclusão da Estrutura do item " + _cCod + " E componente " + _cCoMP + "." ,cMailLog)
		EndIf
	EndIf
	_TRB->(dbSkip())

	IF _cCod <> _TRB->G1_COD
		lMsErroAuto := .F.
		lMsHelpAuto := .F.

		Begin TRANSACTION
			lMsHelpAuto := .T.
			cFilbKp := cFilAnt
			cFilAnt := _cFilTs
			MSExecAuto({|x,y,z| MATA200(x,y,z)},PARAMIXB1,PARAMIXB2,3)
			cFilAnt := cFilbKp
			lMsHelpAuto := .F.
			If lMsErroAuto
				MostraErro("\LogIntg\", "ErroIncEstrut.log")
				aErro := u_LeLogErro(1,"\LogIntg\ErroIncEstrut.log", aCampos )

				//u_EnviaWF("Inclusão de estruturas", aErro ,cMailLog)

				DisarmTransaction()
				Begin transaction
					_sQuery := ""
					_sQuery += " update  [SERVER4]." + _cServInt + "ESTRUTURA "
					_sQuery += " set   IMPORT   	= 'E',"
					_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
					_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
					_sQuery += " where "
					_sQuery += " IMPORT  = 'N'"
					_sQuery += " AND G1_COD   = '" + _cCod + "'"
					//_sQuery += " AND G1_COMP   = '" + _cCmpAnt + "'"
					_sQuery += " AND G1_FILIAL   = '" + _cFilTs + "'"

						//MemoWrite("C:\Temp\UpdateEstrutura.txt", _sQuery)

					TCSQLExec (_sQuery)
				End transaction

			Else
			//Begin transaction
				_sQuery := ""
				_sQuery += " update  [SERVER4]." + _cServInt + "ESTRUTURA "
				_sQuery += " set   IMPORT  = 'S',"
				_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
				_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
				_sQuery += " where "
				_sQuery += " IMPORT  = 'N'"
				_sQuery += " and   G1_COD   = '" + _cCod + "'"
				//_sQuery += " and   G1_COMP   = '" + _cCmpAnt + "'"
				_sQuery += " and   G1_FILIAL   = '" + _cFilTs + "'"

				//MemoWrite("C:\Temp\UpdateEstrutura.txt", _sQuery)

				TCSQLExec (_sQuery)

			EndIf

		End TRANSACTION

	EndIf

EndDo
_TRB->(dbCloseArea())

RestArea(_aArea)

Return

User Function ProcRot()
	Local nCntFor := 0
	Local _cQuery := ""
	Local _aArea  := GetArea()
	Local aCampos := {"G2_FILIAL", "G2_CODIGO", "G2_PRODUTO", "G2_OPERAC"}
	Local lErro	  := .T.

	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.

	conout("##Buscando dados ...  - FB101PCP")
	_cQuery += " SELECT * "
	_cQuery += " FROM   [SERVER4]." + _cServInt + "ROTEIROS ROT"
	_cQuery += " WHERE  ROT.IMPORT = 'N' "
	_cQuery += " ORDER BY ROT.G2_CODIGO, ROT.G2_PRODUTO, ROT.G2_OPERAC "

	//MEMOWRITE("C:\Temp\FB101PCPROT.txt", _cQuery)
	conout(_cQuery)
	TcQuery _cQuery new alias "_TRB"

	_TRB->(dbGoTop())


	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))

	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))

	If SX3->(dbSeek("SG2"))
		While(SX3->(!EoF()) .And. SX3->X3_ARQUIVO == "SG2")

		If SX3->X3_TIPO == "D"
			TcSetField("_TRB",SX3->X3_CAMPO,"D",8,0)
		End
		SX3->(dbSkip())

	EndDo
EndIf

_TRB->(dbGoTop())

While !_TRB->(EoF())
	lErro := .T.

	If (SB1->(dbseek(xfilial("SB1") + _TRB->G2_PRODUTO)))

		// Deleta as operações atuais
		If _TRB->G2_OPERAC == '01'
			dbSelectArea("SG2")
			SG2->(dbsetorder(1))
			If SG2->(dbseek(xfilial("SG2") + padr(_TRB->G2_PRODUTO, TAMSX3("G2_PRODUTO")[1]) + padr(_TRB->G2_CODIGO, TAMSX3("G2_CODIGO")[1]) ))
				While !SG2->(Eof()) .and. 	SG2->(G2_FILIAL+G2_PRODUTO+G2_CODIGO) == ;
						xfilial("SG2") + padr(_TRB->G2_PRODUTO, TAMSX3("G2_PRODUTO")[1]) + padr(_TRB->G2_CODIGO, TAMSX3("G2_CODIGO")[1])

					RecLock( "SG2",.F. )
					SG2->( dbDelete() )
					SG2->( MsUnlock() )

					SG2->(DbSkip())
				End
			EndIf

			If (SB1->(dbseek(xfilial("SB1") + _TRB->G2_PRODUTO)))
				RecLock("SB1",.F.)
				SB1->B1_OPERPAD := ""
				MsUnLock()
			EndIf
		EndIf

		If Empty(SB1->B1_OPERPAD)
			RecLock("SB1",.F.)
			SB1->B1_OPERPAD := padr(_TRB->G2_CODIGO, TAMSX3("G2_CODIGO")[1])
			MsUnLock()
		EndIf

		RecLock("SG2",!SG2->(MsSeek(xFilial("SG2") + padr(_TRB->G2_PRODUTO, TAMSX3("G2_PRODUTO")[1]) + padr(_TRB->G2_CODIGO, TAMSX3("G2_CODIGO")[1]) + _TRB->G2_OPERAC )))

		// Percorre todos os campos da tabela SG2
		For nCntFor := 1 To SG2->(FCount())

			// Alimenta o campo da SG2 com o respectivo da TRB
			If ( SG2->(FieldName(nCntFor))!="B1_FILIAL")
				If !Empty(&("_TRB->" + SG2->(FieldName(nCntFor))))
					&("SG2->" + SG2->(FieldName(nCntFor))) := &("_TRB->" + SG2->(FieldName(nCntFor)))
				EndIf
			Else
				&("SG2->" + SG2->(FieldName(nCntFor))) := xFilial("SG2")
			EndIf
		Next nCntFor

		MsUnlock()
	Else
		lErro := .F.
	EndIf

	If lErro
		cImport := "'S'"
	Else
		cImport := "'E'"
		//u_EnviaWF("Erro na Inclusão de Roteiros", "Produto não Existe, Cód:" + _TRB->G2_PRODUTO,cMailLog)
	EndIf

	_sQuery := ""
	_sQuery += " update  [SERVER4]." + _cServInt + "ROTEIROS "
	_sQuery += " set   IMPORT   	= " + cImport + ","
	_sQuery += "       IMPDATA = '"	+ DToC(MsDate()) + "', "
	_sQuery += "       IMPHORA = '"	+   Time() + "'" + cEnter
	_sQuery += " where "
	_sQuery += " IMPORT  = 'N'"
	_sQuery += " and   G2_CODIGO   = '"  + _TRB->G2_CODIGO + "'"
	_sQuery += " and   G2_PRODUTO   = '" + _TRB->G2_PRODUTO + "'"

	//MemoWrite("C:\Temp\UpdateRoteiro.txt", _sQuery)

	TCSQLExec (_sQuery)
	_TRB->(Dbskip())
EndDo
_TRB->(dbCloseArea())

RestArea(_aArea)

Return