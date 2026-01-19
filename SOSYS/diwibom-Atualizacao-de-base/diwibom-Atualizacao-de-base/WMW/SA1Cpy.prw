#INCLUDE "Protheus.ch"
#INCLUDE "Totvs.ch"
#INCLUDE "Tbiconn.ch"
#INCLUDE "Topconn.CH"

User Function SA1Cpy()
	Local aArea := GetArea()
	Local _aCliOrig := {}

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"

//_sCod := "017548"
//	_sLoja := "01"
	
	_aCliOrig := {{"020476","01"},;
				  {"020331","01"},;
				  {"020045","01"},;
				  {"019380","01"},;
				  {"020252","01"},;
				  {"020249","01"},;
				  {"017967","01"},;
				  {"004161","01"},;
				  {"004163","01"},;
				  {"008645","01"};
				 }
	
	_EmpDest := "03" 
	
	For _nX := 1 to Len (_aCliOrig)
		_sCod := _aCliOrig[_nX][1]
		_sLoja := _aCliOrig[_nX][2]
	 
	
		// Joga todos os dados do Cliente atual na empresa WB Congelados
		aDados := {}
		DbSelectArea("SA1")
		DbSetorder(1)
		If dbSeek(xFilial("SA1")+_sCod+_sLoja)
			For nI := 1 To SA1->(FCount())
				AAdd(aDados, {SA1->(FieldName(nI)),SA1->(FieldGet(nI))} )
			Next
		Else
			Return .t.
		EndIf
		
		
	/*
		If Type("M->A1_COD") <> "U"
			cCodigo := M->A1_COD
			cLoja := M->A1_LOJA
		Else
			
		Endif
	*/
		If cEmpAnt == '01'
			cModo := 'C'
			EmpOpenFile("SA1030","SA1",1,.T.,'03',@cModo)
			//EmpOpenFile("SA103","SA1",1,.T.,'03',@cModo)
			//EmpOpenFile("SA104","SA1",1,.T.,'04',@cModo)
	
			
			If !SA1030->(dbSetOrder(1), dbSeek(xFilial("SA1")+_sCod+_sLoja))
				If RecLock("SA1030",.t.)
					For nI := 1 To Len(aDados)
						If aDados[nI,1]=='A1_FILIAL'
							SA1030->A1_FILIAL := xFilial("SA1030")
						ElseIf aDados[nI,1]=='A1_COD'
							_sCodigo := RetProxCod(_EmpDest)
							SA1030->A1_COD := _sCodigo
						ElseIf aDados[nI,1]=='A1_DESDMS'
							SA1030->A1_DESDMS := "1"
						Else
							nPos := SA1030->(FieldPos(aDados[nI,1]))
							SA1030->(FieldPut(nPos,aDados[nI,2]))
						Endif
					Next
					SA1030->(MsUnlock())
				Endif
			Endif
			
			SA1030->(dbCloseArea())
		Else
			conout("Cliente já existente na WB CONGELADOS ==> "+ SA1030->A1_COD)
		Endif
	Next
	RESET ENVIRONMENT
	RestArea(aArea)
	
Return .t.

Static Function RetProxCod(_sEmpDest)
	Local _aArea := GetArea()
	Local _sNextCod := ""
	
	_sTabDest := "SA1"+_sEmpDest+"0"
	
	_sQuery := "SELECT MAX(A1_COD) COD      "      + CRLF
	_sQuery += "  FROM  "+_sTabDest+" SA1"         + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD < '999980' "         + CRLF	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
    If !CODCLI->(Eof())
       _sNextCod := SOMA1(CODCLI->COD)
    EndIf
    CODCLI->(dbclosearea())
    
Return _sNextCod