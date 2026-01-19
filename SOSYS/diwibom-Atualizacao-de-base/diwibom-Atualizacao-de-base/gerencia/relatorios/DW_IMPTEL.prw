#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/* *************************************************************************************************
********************************** REGISTROS TELEFONICOS *******************************************
****** DATA: 29/04/2015 ****************************************************************************
**************************************************************************************************** */
/* Histórico de modificações
Data     Modificação

*/

User Function DW_IMPTEL()
	
	_caminho := ""
	cPerg := "DW_IMPTEL"
	_nNum := 0
	
	DEFINE DIALOG oDlg TITLE "Registros telefônicos (.CSV)" FROM 180,180 TO 370,640 PIXEL
	@ 005, 005 To 090, 228
	@ 025, 025 Say "Caminho:"
	@ 025, 055 Get _caminho  SIZE 140,20
	oTButton1 := TButton():New(025,195,"...",oDlg,{||diretorio()},10,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	
	oTButton4 := TButton():New(070,088,"Confirmar",oDlg,{||Processa({ |lEnd|importar(_caminho),OemToAnsi('Localizando dados...')}, OemToAnsi('Aguarde...'))},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton3 := TButton():New(070,138,"Sair",oDlg,{||Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	ACTIVATE DIALOG oDlg CENTERED
	
Return

Static Function diretorio()
	
	_caminho := cGetFile('.csv|*.csv|','Arquivos (.CSV)',1,,.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE)
	
Return

Static Function importar()
	aTel		:={} //Array de dados para impressão
	aContag     := {} //Array para analise final, com quantidade de ligações
	
		
	If _caminho == ""
		msgalert("Nenhum Arquivo Selecionado!","Aviso")
		Return
	EndIf
	
	If UPPER(right(_caminho,4)) <> ".CSV"
		msgalert("Arquivo Inválido!","AVISO")
		Return
	EndIf
	Close(oDlg)
	
	
	
	_ValidPerg()
	If !Pergunte(cPerg, .T.)
		Return
	Endif
	
	//Verifica se o arquivo está dentro da pasta protheus _data. Senão copia para lá.
	If !substr(_caminho,1,1) == '\'
		//transfere o arquivo
		_cDestino := "\imp_telefones\importada\"
		CpyT2S(_caminho, _cDestino , .F. )
		
		_aTmp := STRTOKARR(_caminho, '\')
		_cDestino += _aTmp[Len(_aTmp)]
		
	Else
		_cDestino := _caminho
	Endif
	
	
	FT_FUSE(_cDestino)
	CursorWait()
	ProcRegua(FT_FLASTREC())
	
	FT_FGOTOP()
	_cConta := 1
	_nLin := 1
	While !FT_FEOF()
		
		IncProc()
		cLinha := FT_FReadLN()
		
		If !Empty(cLinha)
			if _nLin <> 1 //desconsidera primeira linha
				_Ret := IncProd(STRTOKARR(cLinha, ';'))
				If !Empty(_Ret)
					_cErros += _Ret + _cFim
				Endif
			endif
			_nLin := 2
			
		Endif
		FT_FSKIP()
	End
	FT_FUSE()
	
	CursorArrow()
	
	// CHAMA IMPRESSÃO DO RELATÓRIO
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

Static Function IncProd(aLinha)
	
	//ORIGEM   CONTATO	QTD  VALOR
	
	vazio:=Empty(aLinha)
	
	if vazio==.T.
		Return
	endif
	
	nQntCol:=len(aLinha)
	
	if nQntCol == 4
		
		_sNumOri  := aLinha[1]
		//_sNumCont := StrTran(aLinha[2],"-","")
		_aNumCont := StrTokArr(aLinha[2],"-")
		
		
		_sDDD:= PADL(_aNumCont[1],3,'0') //DDD
		_sDDDRA := _aNumCont[1]
		_sNumIni:= Alltrim(_aNumCont[2])//Inicio Numero
		_sNumFin:= Alltrim(_aNumCont[3])//Final Numero
		
		_sNum1 := _sNumIni+_sNumFin // padrão novo ou antigo
		
		If Len(_sNumIni) > 4
			//_sNum2 := Right(_sNumIni,4)+_sNumFin
			_sNum2 := Right(_sNumIni,5)+_sNumFin
			_sNumCt2 :=_sDDD+"-"+_sNum2 // alterado para ficar com 4 digitos no inicio do numero
		Else
			_sNum2   := ''
			_sNumCt2 := ''
		Endif
		
		_sNumCont:=_sDDD+"-"+_sNum1
		
		
		_nTempo   := Val(StrTran(aLinha[3],",","."))
		_nValor   := StrTran(aLinha[4],",",".")
		_nValor   := StrTran(_nValor,"R$"," ")
		_nValor   := StrTran(_nValor,"-"," ")
		_nValor   := iif(Empty(_nValor),0,val(_nValor))
		
		Incproc("Analisando... "+_sNumOri)
		
		lFind := .F.
		
		
		if lFind == .F.
			
			cQuery4 := " SELECT RA_NOME "
			cQuery4 += " FROM "+RetSqlName("SRA")+" "
			cQuery4 += " WHERE D_E_L_E_T_ ='' "
			cQuery4 += " AND ( "
			cQuery4 += " (RA_TELEFON		='"+ alltrim(_sNum1) +"' and RA_DDDFONE  = '"+alltrim(_sDDDRA)+"') " //_sNumCont:=_sDDD+"-"+_sNum
			cQuery4 += " OR (RA_NUMCELU  ='"+ alltrim(_sNum1) +"' and RA_DDDCELU  = '"+alltrim(_sDDDRA)+"' ) "
			cQuery4 += " OR (RA_TELEFO2  ='"+ alltrim(_sNum1) +"' and RA_DDDFON2  = '"+alltrim(_sDDDRA)+"' ) " // )"
			If !Empty(_sNum2)
				cQuery4 += " OR (RA_TELEFON		='"+ alltrim(_sNum2) +"' and RA_DDDFONE  = '"+alltrim(_sDDDRA)+"') " //_sNumCont:=_sDDD+"-"+_sNum
				cQuery4 += " OR (RA_NUMCELU  ='"+ alltrim(_sNum2) +"' and RA_DDDCELU  = '"+alltrim(_sDDDRA)+"' ) "
				cQuery4 += " OR (RA_TELEFO2  ='"+ alltrim(_sNum2) +"' and RA_DDDFON2  = '"+alltrim(_sDDDRA)+"' ) )"
			Else
				cQuery4 += " )" 
			Endif
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery4), "TRD", .F., .T.)
			
			if !eof()
				_sNome:= "Funcionário: " + TRD->RA_NOME
				lFind := .T.
			endif
			
			DBSelectArea("TRD")
			dbclosearea()
		endif
			
		if lFind == .F.
			cQuery := " SELECT A1_NOME "
			cQuery += " FROM "+RetSqlName("SA1")+" "
			cQuery += " WHERE D_E_L_E_T_ ='' "
			cQuery += " AND ( "
			cQuery += " A1_TEL			='"+ _sNumCont +"'"
			cQuery += " OR A1_CELULAR	='"+ _sNumCont +"'"
			cQuery += " OR A1_TEL1		='"+ _sNumCont +"'"
			cQuery += " OR A1_TEL2		='"+ _sNumCont +"' "//)"	
			
			If !Empty(_sNumCt2)
				cQuery += " OR A1_TEL			='"+ _sNumCt2 +"'"
				cQuery += " OR A1_CELULAR	='"+ _sNumCt2 +"'"
				cQuery += " OR A1_TEL1		='"+ _sNumCt2 +"'"
				cQuery += " OR A1_TEL2		='"+ _sNumCt2 +"' )"
			Else
				cQuery += " )"
			Endif
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRA", .F., .T.)
			
			if !eof()
				_sNome:= "Cliente: " + TRA->A1_NOME
				lFind := .T.
			endif
			
			DBSelectArea("TRA")
			dbclosearea()
		endif
		
		if lFind == .F.
			cQuery2 := " SELECT A2_NOME "
			cQuery2 += " FROM "+RetSqlName("SA2")+" "
			cQuery2 += " WHERE D_E_L_E_T_ ='' "
			cQuery2 += " AND ( "
			cQuery2 += " A2_TEL			='"+ _sNumCont +"'"
			cQuery2 += " OR A2_FAX   	='"+ _sNumCont +"'"
			
			If !Empty(_sNumCt2)
				cQuery2 += " OR A2_TEL			='"+ _sNumCt2 +"'"
				cQuery2 += " OR A2_FAX   	='"+ _sNumCt2 +"' )"
			Else
				cQuery2 += " )"
			Endif
			
			
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery2), "TRB", .F., .T.)
			
			if !eof()
				_sNome:= "Fornecedor: " + TRB->A2_NOME
				lFind := .T.
			endif
			
			DBSelectArea("TRB")
			dbclosearea()
		endif
		
		if lFind == .F.
			
			cQuery3 := " SELECT A3_NOME "
			cQuery3 += " FROM "+RetSqlName("SA3")+" "
			cQuery3 += " WHERE D_E_L_E_T_ ='' "
			cQuery3 += " AND ( "
			cQuery3 += " A3_TEL			='"+ _sNumCont +"'"
			cQuery3 += " OR A3_FAX   	='"+ _sNumCont +"'"
			cQuery3 += " OR A3_CELULAR  ='"+ _sNumCont +"' "
			
			
			If !Empty(_sNumCt2)
				cQuery3 += " OR A3_TEL		='"+ _sNumCt2 +"'"
				cQuery3 += " OR A3_FAX   	='"+ _sNumCt2 +"'"
				cQuery3 += " OR A3_CELULAR  ='"+ _sNumCt2 +"' )"
			Else
				cQuery3 += " )"
			Endif
			
			
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery3), "TRC", .F., .T.)
			
			if !eof()
				_sNome:= "Vendedor: " + TRC->A3_NOME
				lFind := .T.
			endif
			
			DBSelectArea("TRC")
			dbclosearea()
		endif
		
	
	
		if lFind == .F.
		
			cQuery5 := " SELECT U5_CONTAT "
			cQuery5 += " FROM "+RetSqlName("SU5")+" "
			cQuery5 += " WHERE D_E_L_E_T_ ='' "
			cQuery5 += " AND ( "
			cQuery5 += " U5_FONE		='"+ _sNumCont +"'"
			cQuery5 += " OR U5_CELULAR  ='"+ _sNumCont +"' "
			cQuery5 += " OR U5_FCOM1   	='"+ _sNumCont +"'"
			cQuery5 += " OR U5_FCOM2   	='"+ _sNumCont +"'"
			
			If !Empty(_sNumCt2)
				cQuery5 += " OR U5_FONE		='"+ _sNumCt2 +"'"
				cQuery5 += " OR U5_CELULAR  ='"+ _sNumCt2 +"' "
				cQuery5 += " OR U5_FCOM1   	='"+ _sNumCt2 +"'"
				cQuery5 += " OR U5_FCOM2   	='"+ _sNumCt2 +"'"
				cQuery5 += " OR (U5_DDD ='"+ _sDDD +"' AND U5_CELULAR ='" + _sNum2 + "'))" //20181018
			Else
				cQuery5 += " )"
			Endif
			
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery5), "TRE", .F., .T.)
			
			if !eof()
				_sNome:= "Contato: " + Alltrim(TRE->U5_CONTAT)
				lFind := .T.
			endif
			
			DBSelectArea("TRE")
			dbclosearea()
		endif
		
		if lFind == .T.  //encontrou no sistema
			If mv_par01 == 2 // não // parametro que define se deve mostrar apenas não encontrados
				aadd(aTel,{ _sNumOri, _sNumCont, _nTempo, _nValor, _sNome, 0 })
				Acumula( _sNumOri, _sNumCont, _nValor, _sNome)
			Endif
		else
			aadd(aTel,{ _sNumOri, _sNumCont, _nTempo, _nValor, 'Não Encontrado', _nValor })
			Acumula( _sNumOri, _sNumCont, _nValor, 'Não Encontrado')
		endif
		
		
	endif
Return

Static Function Acumula( _sNumOri, _sNumCont, _nValor, _sNome)
	
	//20150507 - acumula ligações para saber quantidade de ligações realizadas
	nPos := aScan(aContag,{|x| x[1]+x[2] == _sNumOri+_sNumCont })
	
	If nPos = 0				//1         2         3      4    5
		aadd(aContag, { _sNumOri, _sNumCont, _nValor, _sNome, 1}) // contador
	Else
		aContag[nPos][3] +=	_nValor
		aContag[nPos][5]++
	Endif
	

Return


// -------------------- função impressão - cabeçalho
Static Function ReportDef()
	
	Local oReport
	Local oSection
	Local oSection2
	Local oBreak
	Local cTitulo:='Relatório de Ligações Realizadas'
	
	oReport := TReport():New("DW_IMPTEL",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório trará informações de ligações telefonicas realizadas")
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	
	oSection := TRSection():New(oReport,"TEL",{""})
	oSection:SetTotalInLine(.F.)
	
	TRCell():New(oSection,"ORIGEM"	,	,"Num.Origem"	,							,20,, {|| aTel[a,1]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection,"DESTINO"	,	,"Num.Destino"	,  							,20,, {|| aTel[a,2]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection,"TEMPO"	,	,"Tempo"		,	"@E 999999.99"			,15,, {|| aTel[a,3]},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection,"VALOR"	,	,"Valor"		,	"@E 999,999,999.99"		,20,, {|| aTel[a,4]},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection,"NOME"	,	,"Nome Destino"	,							,40,, {|| aTel[a,5]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection,"VALOR2"	,	,"Vlr. Cobrado"	,  	"@E 999,999,999.99"		,20,, {|| aTel[a,6]},"RIGHT",,"RIGHT",,,,,,.F.)
	
	oBreak := TRBreak():New(oSection,oSection:Cell("ORIGEM"),"Total:")
	
	TRFunction():New(oSection:Cell("VALOR2"),"Valor R$","SUM",oBreak,"Valor R$",,,.F.,,,,)
	
	
	oSection2 := TRSection():New(oReport,"CONTA",{""})
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"ORIGEM"	        ,	,"Num.Origem"	,							,20,, {|| aContag[a,1]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection2,"DESTINO"	    ,	,"Num.Destino"	,  							,20,, {|| aContag[a,2]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection2,"VALOR_TOTAL"	,	,"Valor Total"	,	"@E 999,999,999.99"		,20,, {|| aContag[a,3]},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection2,"NOME"	        ,	,"Nome Destino"	,							,40,, {|| aContag[a,4]},"LEFT"	,,,,,,,,.F.)
	TRCell():New(oSection2,"LIGACAOES"	    ,	,"Qtd Ligacoes"	,  	"@E 999,999,999.99"		,20,, {|| aContag[a,5]},"RIGHT",,"RIGHT",,,,,,.F.)
	
		
Return oReport

// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	oSection  := oReport:Section(1)
	oSection2  := oReport:Section(2)
	
	oSection:Init()
	oSection:SetHeaderSection(.T.)
		
	For a:=1 to len(aTel)
		oSection:PrintLine()
	Next
	
	oSection:Finish()
	oReport:IncMeter()
	
	oSection2:Init()
	oSection2:SetHeaderSection(.T.)
	
	For a:=1 to len(aContag)
		If aContag[a,5] >= mv_par02
		oSection2:PrintLine()
		Endif
	Next
	
Return


Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Apenas Nao Encontrados?", "C", 1 , 0,  "",   "   ", {"Sim", "Nao"},                           ""})
	aadd (_aRegsPerg, {02, "Quant. de Repetições  ?", "N", 10, 0,  "",   "   ", {}            ,                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
Return