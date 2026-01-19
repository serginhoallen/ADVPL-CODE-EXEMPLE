#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'
#DEFINE ENTER chr(13)+chr(10)

User Function CNVC2NEW
	Local nAtual := 0
	local nY  := 0
	local nYY := 0
	ElmCVNCT2()
	cQuery := "SELECT CT2.* FROM "+ RetSqlName("CT2") +" CT2 WHERE CT2_DATA BETWEEN '20240101' AND '20240131' AND CT2_DC IN ('1','2','3') AND CT2_MOEDLC = '01' AND D_E_L_E_T_ <> '*' AND CT2_FILIAL = '" + xFilial("CT2") + "'"
	IF Select("TRB") <> 0
		DbSelectArea("TRB")
		DbCloseArea()
	ENDIF
	aCampos:= AlmCampos()
	aChave := {"CT2_DC","CT2_DEBITO","CT2_CREDIT","CT2_CCD","CT2_CCC","CT2_ITEMD","CT2_ITEMC","CT2_CLVLDB","CT2_CLVLCR","CT2_TPSALD"}
	_oCTBA105 := FWTemporaryTable():New( "TMP" )
	_oCTBA105:SetFields(aCampos)
	_oCTBA105:AddIndex("1", aChave )
	// _oCTBA105:AddIndex("2", {"CT2_LINHA"})
	_oCTBA105:Create()
	//crio o novo alias
	cQuery  :=  ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
	for nYY:=1 to len(aCampos)
		if aCampos[nYY,2] == "N" .or. aCampos[nYY,2] == "D"
			TCSetField("TRB",aCampos[nYY,1],aCampos[nYY,2],aCampos[nYY,3],aCampos[nYY,4])
		endif
	next nYY
	DbselectArea("TRB")
	TRB->(dbGoTop())
	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	ProcRegua(nTotal)
	TRB->(dbGoTop())
	nLen := Len(aCampos)
	While !(TRB->(Eof()))
		//Incrementa a mensagem na régua
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		DbselectArea("CT2")
		Dbsetorder(1)
		Dbgotop()
		If !(Dbseek(TRB->CT2_FILIAL+DTOS(TRB->CT2_DATA)+TRB->CT2_LOTE+TRB->CT2_SBLOTE+TRB->CT2_DOC+TRB->CT2_LINHA+TRB->CT2_TPSALD+TRB->CT2_EMPORI+TRB->CT2_FILORI+"05"))
			cMoeda      := "05"
			nValor      := xMoeda(TRB->CT2_VALOR,1,5,DTOS(TRB->CT2_DATA))
			if Reclock("TMP",.T.)
				For nY := 1 To nLen
					// conout("Campo ")
					TMP->( FieldPut( FieldPos( aCampos[nY][1] ) , TRB->( FieldGet( FieldPos( aCampos[nY][1] ) ) ) ) )
				Next
				TMP->CT2_MOEDLC			:= cMoeda
				TMP->CT2_VALOR			:= Abs(nValor)
				TMP->CT2_ROTINA			:= "CONVCT2"
				TMP->(MsUnlock())
			endif
		Endif
		DbselectArea("TRB")
		Dbskip()
	Enddo
	DbselectArea("TMP")
	TMP->(dbGoTop())
	//Conta quantos registros existem, e seta no tamanho da régua
	Count To nTotal
	ProcRegua(nTotal)
	TMP->(dbGoTop())
		nAtual:= 1 
	While !(TMP->(Eof()))
		//Incrementa a mensagem na régua
		nAtual++
		IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		DbselectArea("CT2")
		Dbsetorder(1)
		Dbgotop()
		If !(Dbseek(TMP->CT2_FILIAL+DTOS(TMP->CT2_DATA)+TMP->CT2_LOTE+TMP->CT2_SBLOTE+TMP->CT2_DOC+TMP->CT2_LINHA+TMP->CT2_TPSALD+TMP->CT2_EMPORI+TMP->CT2_FILORI+"05"))
			aTravas := {}
			        cDebito     := TRB->CT2_DEBITO 
        cCredito    := TRB->CT2_CREDIT 
			IF !Empty(cDebito)
				AADD(aTravas,cDebito)
			Endif
			IF !Empty(cCredito)
				AADD(aTravas,cCredito)
			Endif
			If CtbCanGrv(aTravas,.T.)
				dbSelectArea("CT2")
				dbSetOrder(1)
				RecLock("CT2",.T.)
				For nY := 1 To nLen
					CT2->( FieldPut( FieldPos( aCampos[nY][1] ) , TMP->( FieldGet( FieldPos( aCampos[nY][1] ) ) ) ) )
				Next
				CT2->(MsUnlock())
				nValor      := CT2->CT2_VALOR
				If CT2->CT2_VALOR	<> 	0
					CtbGravSaldo(   CT2->CT2_LOTE,;
						CT2->CT2_SBLOTE,;
						CT2->CT2_DOC,;
						CT2->CT2_DATA,;
						CT2->CT2_DC,;
						CT2->CT2_MOEDLC,;
						CT2->CT2_DEBITO,;
						CT2->CT2_CREDIT,;
						,;
						,;
						,;
						,;
						,;
						,;
						Abs(CT2->CT2_VALOR),;
						CT2->CT2_TPSALD,;
						3,;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						0,;
						" ",;
						" ",;
						"  ",;
						.F.,;
						.F.,;
						.F.,;
						0.00,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						,;
						"+"/*cOperacao*/,;
						,;
						,;
						CT2->CT2_HIST)
				EndIf
			endif
		endif
		DbselectArea("TMP")
		Dbskip()
	Enddo
	If _oCTBA105 <> Nil
		_oCTBA105:Delete()
		_oCTBA105 := Nil
	Endif

Return

Static Function almCampos
	Local aSaveArea := getarea()
	local aCampos := {}
	dbSelectArea("SX3")
	dbSetOrder(1)
	MsSeek("CT2")
	While !EOF() .And. (x3_arquivo == "CT2")
		if alltrim(SX3->X3_CAMPO) ==  "CT2_ROTINA"
			aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,SX3->X3_DECIMAL } )
			dbSkip()
			loop
		endif
//		if !(X3USO( X3_USADO )) .or. SX3->X3_CONTEXT == "V"
		if  SX3->X3_CONTEXT == "V" .or. SX3->X3_TIPO == "M"
			dbSkip()
			loop
		endif
		aAdd( aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,SX3->X3_DECIMAL } )
		dbSkip()
	EndDO
	// Aadd(aCampos,{"CT2_RECNO","N",9,0})
	RestArea(aSaveArea)
Return aCampos

static function ElmCVNCT2
	local cQuery := "SELECT CT2.R_E_C_N_O_ CT2RECNO, CT2.* FROM "+ RetSqlName("CT2") +" CT2 WHERE CT2_DATA BETWEEN '20240101' AND '20240131' AND CT2_DC IN ('1','2','3') AND CT2_MOEDLC = '05' AND D_E_L_E_T_ <> '*' AND CT2_ROTINA = 'CONVCT2'"
	local aSaveArea := getarea()
	IF Select("TRB") <> 0
		DbSelectArea("TRB")
		DbCloseArea()
	ENDIF
	cQuery  :=  ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)
	DbselectArea("TRB")
	TRB->(dbGoTop())
	Count To nTotal
	nAtual:=0
	ProcRegua(nTotal)
	TRB->(dbGoTop())
	While !(TRB->(Eof()))
		nAtual++
		IncProc("Eliminando os CONVCT2- Moeda 5 " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
		nRgMoed5:=TRB->CT2RECNO
		CT2->(Dbgoto(nRgMoed5))
		if RecLock("CT2",.F.)
			CT2->(DbDelete())
		endif
		CT2->(MsUnlock())
		TRB->(Dbskip())
	enddo
	IF Select("TRB") <> 0
		DbSelectArea("TRB")
		DbCloseArea()
	ENDIF
	restarea(aSaveArea)
return
