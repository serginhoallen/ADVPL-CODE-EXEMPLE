#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/* *************************************************************************************************
********************************** BAIXA CONTA A RECEBER POR CSV ***********************************
****** DATA: 30/01/2020 ****************************************************************************
**************************************************************************************************** */


User Function DW_IMPC()
	
	private _caminho := ""
	private _banco   := "001"
	private _agencia := "34126"
	private _conta   := "45489     "
	cPerg := "DW_IMPC"

	//_ValidPerg()
	//If !Pergunte(cPerg, .T.)
	//	Return
	//Endif

	//Pergunte(cPerg, .T.)
		
	_nNum := 0
	
/*	DEFINE DIALOG oDlg TITLE "Títulos a baixar (.CSV)" FROM 180,180 TO 370,640 PIXEL
	@ 005, 005 To 090, 228
	@ 025, 025 Say "Caminho:"
	@ 025, 055 Get _caminho  SIZE 140,20
	oTButton1 := TButton():New(025,195,"...",oDlg,{||diretorio()},10,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	
	oTButton4 := TButton():New(070,088,"Confirmar",oDlg,{||Processa({ |lEnd|importar(_caminho),OemToAnsi('Localizando dados...')}, OemToAnsi('Aguarde...'))},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton3 := TButton():New(070,138,"Sair",oDlg,{||Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	ACTIVATE DIALOG oDlg CENTERED*/
	
	DEFINE MSDIALOG oDlg TITLE "Títulos a baixar (.CSV)" FROM 180,180 TO 370,640 PIXEL
	@ 005, 005 To 090, 228
	@ 015, 025 Say "Caminho:"
	@ 015, 055 MSGet _caminho  SIZE 140,10 OF oDlg PIXEL Picture "@!"
//	@ 030, 030 Say "Banco:"
//	@ 045, 030 Say "Agencia:"
//	@ 060, 030 Say "Conta:"
//	@ 030, 055 MSGet _Banco   SIZE 20,10 OF oDlg PIXEL Picture "@!" F3 "SA6"
//	@ 045, 055 MSGet _Agencia SIZE 40,10 OF oDlg PIXEL Picture "@!"
//	@ 060, 055 MSGet _Conta   SIZE 60,10 OF oDlg PIXEL Picture "@!"  
	//@ 04,40 MSGet _nProd SIZE 53,10 OF oDlg1 PIXEL Picture "@!" F3 "SB1" //VALID !Vazio()
	oTButton1 := TButton():New(015,195,"...",oDlg,{||diretorio()},10,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton4 := TButton():New(075,088,"Confirmar",oDlg,{||Processa({ |lEnd|importar(_caminho),OemToAnsi('Localizando dados...')}, OemToAnsi('Aguarde...'))},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton3 := TButton():New(075,138,"Sair",oDlg,{||Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	ACTIVATE MSDIALOG oDlg CENTERED	

	DEFINE MSDIALOG oDlg TITLE "E115" FROM 434,480 TO 559,873 PIXEL
	
		
Return

Static Function ValBanco()
_Banco=GetAdvFVal("SA6","A6_COD",XFilial("SA6")+_Banco,1,"")

Return 	ExistCpo("SA6")

Static Function diretorio()
	
	_caminho := cGetFile('.csv|*.csv|','Arquivos (.CSV)',1,,.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE)
	
Return

Static Function importar()	
	private _nRecno  := "" //numeros dos recnos dos titulos
	private aTit :={}
	
	If _caminho == ""
		msgalert("Nenhum Arquivo Selecionado!","Aviso")
		Return
	EndIf
	
	If UPPER(right(_caminho,4)) <> ".CSV"
		msgalert("Arquivo Inválido!","AVISO")
		Return
	EndIf
	Close(oDlg)
	
	
/*	_ValidPerg()
	If !Pergunte(cPerg, .T.)
		Return
	Endif
*/	
	//Verifica se o arquivo está dentro da pasta protheus _data. Senão copia para lá.
	If !substr(_caminho,1,1) == '\'
		//transfere o arquivo
		_cDestino := "\imp_recebimentos\Importados\"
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
	
	If len(_nRecno) > 0 


		/*aTitulos  :=  Array(8)
			
		aTitulos[1] :=  _nRecno
		
		aTitulos[2] :=  PAD("001",TAMSX3('A6_COD')[1])
		
		aTitulos[3] :=  PAD("34126",TAMSX3('A6_AGENCIA')[1])
		
		aTitulos[4] :=  PAD("45489",TAMSX3('A6_NUMCON')[1])
		
		aTitulos[5] :=  PAD("100",TAMSX3('EF_NUM')[1])
		
		aTitulos[6] :=  PAD("8851",TAMSX3('E1_LOTE')[1])
		
		aTitulos[7] :=  PAD("10201",TAMSX3('ED_CODIGO')[1])
		
		aTitulos[8] := dDataBase
		
		aadd(aTit,{_nRecno, "001","34126", "45489", ""  , "", "10201", dDataBase })

	*/
 		lMsErroAuto := .F.
 		
 		//aadd(aTit,{ SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_TIPO, "NOR"  , "001", "34126", "45489", dDataBase, dDataBase, "BAIXA POR PLANILHA", 0, SE1->E1_SALDO })

 		//MSExecAuto({|x,y| Fina110(x,y)},3,aTit)

		//If (lMsErroAuto)
		//	MostraErro()
		//EndIf
	
	Endif */
	
	//FT_FUSE()
	
	//CursorArrow()
	
/*	// CHAMA IMPRESSÃO DO RELATÓRIO
	oReport := ReportDef()
	oReport:PrintDialog()
*/	

Return

Static Function IncProd(aLinha)
	
	Local aSA1Auto := {}
	Local aAI0Auto := {}
	Local nOpcAuto := 3//MODEL_OPERATION_INSERT

	//ORIGEM   CONTATO	QTD  VALOR
	
	vazio:=Empty(aLinha)
	
	if vazio==.T.
		Return
	endif
	
	nQntCol:=len(aLinha)
	
	if nQntCol >= 1
		
		_sNumOri  := aLinha[1]
			
		_Cod := aLinha[1]
		_Loja := "01"
		_Nome := aLinha[2]
		_Fant := aLinha[3]
		_End  := aLinha[4]
		_Cid  := aLinha[5]
		_Bai  := aLinha[6]
		_Cep  := aLinha[15] //'99999999'
		_Seg  := aLinha[7]
		_DDD  := aLinha[8]
		_Fone := aLinha[9]
		_Cont := aLinha[10]
		_Vend := aLinha[11]
		_CGC  := aLinha[12]
		_IE   := aLinha[13]
		_Old   := aLinha[14]
		_email := ""
		_email := aLinha[16]
		
		_CGC := STRTRAN(_CGC,'.','')
		_CGC := STRTRAN(_CGC,'/','')
		_CGC := STRTRAN(_CGC,'-','')
		
		_Cep := STRTRAN(_Cep,'.','')
		_Cep := STRTRAN(_Cep,'/','')
		_Cep := STRTRAN(_Cep,'-','')
				
		_Fone := STRTRAN(_Fone,'.','')
		_Fone := STRTRAN(_Fone,'(','')
		_Fone := STRTRAN(_Fone,')','')
		_Fone := STRTRAN(_Fone,'-','')

		If _IE = "ESTADUAL"
		  _IE := "ISENTO"	
		EndIF
		
		_IE := STRTRAN(_IE,'.','')
		_IE := STRTRAN(_IE,'/','')
		_IE := STRTRAN(_IE,'-','')
			
		//_Codmun := Posicione("CC2",1,"" +"RS"+"09100","CC2_CODMUN")
		
		_sCont := GetNextAlias()
		
		cQuery := " select CC2_CODMUN "
		cQuery += " FROM " + RetSqlName("CC2") + " CC2 "
		cQuery += " where CC2.D_E_L_E_T_ = ' ' "
		cQuery += " and RTRIM(CC2_MUN) = '" + ALLTRIM(_CID) + "'"
		cQuery += " and CC2_EST = 'RS' "
		
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), _sCont,.F.,.F.)
		DBGOTOP()
		_Codmun:= ""

		If	(_sCont)->CC2_CODMUN <> 'NIL'
		  _Codmun := (_sCont)->CC2_CODMUN
		EndIf

		If empty(_Codmun)
			_Codmun := "05108"
		Endif 

		(_sCont) -> (dbclosearea ())	
				
		Incproc("Analisando... "+_sNumOri)

	    //----------------------------------
	    // Dados do Cliente
	    //----------------------------------
	    
	    aAdd(aSA1Auto,{"A1_COD"     ,_Cod 		            ,Nil})
	    aAdd(aSA1Auto,{"A1_LOJA"    ,_Loja                  ,Nil})
	    aAdd(aSA1Auto,{"A1_NOME"    ,_Nome		  		    ,Nil})
	    aAdd(aSA1Auto,{"A1_NREDUZ"  ,_Fant                  ,Nil}) 
	    aAdd(aSA1Auto,{"A1_PESSOA"  ,iif(len(alltrim(_CGC))>=14,"J","F")                    ,Nil})
	    aAdd(aSA1Auto,{"A1_END"     ,_End           ,Nil}) 
	    aAdd(aSA1Auto,{"A1_BAIRRO"  ,_Bai           ,Nil}) 
	    aAdd(aSA1Auto,{"A1_EST"     ,"RS"                   ,Nil})
	    aAdd(aSA1Auto,{"A1_MUN"     ,_Cid            ,Nil})
	    aAdd(aSA1Auto,{"A1_CEP"     ,_cEP            ,Nil})
	    aAdd(aSA1Auto,{"A1_DDD"     ,_DDD            ,Nil})
	    aAdd(aSA1Auto,{"A1_TEL"    ,_Fone            ,Nil})
	    aAdd(aSA1Auto,{"A1_TIPO"    ,"R"                   ,Nil})
	    aAdd(aSA1Auto,{"A1_CGC"     ,_CGC            ,Nil})
	    aAdd(aSA1Auto,{"A1_SOCIO1"  ,_Vend            ,Nil})
	    aAdd(aSA1Auto,{"A1_INSCR"   ,_IE            ,Nil})
	    aAdd(aSA1Auto,{"A1_CONTATO"   ,_Cont            ,Nil})
	    aAdd(aSA1Auto,{"A1_NATUREZ"  ,"10201     "            ,Nil})
	    aAdd(aSA1Auto,{"A1_NOMEANT"  ,_Old            ,Nil})
	    aAdd(aSA1Auto,{"A1_COD_MUN"  ,_Codmun            ,Nil})
	    aAdd(aSA1Auto,{"A1_EMAIL"  ,iif(empty(_email),"diwibom@diwibom.com.br",_email)            ,Nil})
	    aAdd(aSA1Auto,{"A1_VEND"   ,"001"            ,Nil})
	    aAdd(aSA1Auto,{"A1_COND"   ,"001"            ,Nil})
	    aAdd(aSA1Auto,{"A1_TABELA" ,"001"            ,Nil})
	   	    
	    aAdd(aSA1Auto,{"A1_LC"  , 1000            ,Nil})
	    aAdd(aSA1Auto,{"A1_VENCLC"  ,STOD("20211231")            ,Nil})
	  
	    //------------------------------------
	    // Chamada para cadastrar o cliente.
	    //------------------------------------
	    
	    lMsErroAuto := .F.
	    
	    //MSExecAuto({|a,b,c| CRMA980(a,b,c)}, aSA1Auto, nOpcAuto, aAI0Auto)

	    MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,3)
		//MSExecAuto({|x,y| CRMA980(x,y)},aSA1Auto,3)
		
	      
	    If lMsErroAuto  
	        MostraErro()
	    EndIf		
		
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
	local _aRegs := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Banco?",   "C", 03 , 0,  "",   "   ", {}, ""})
	aadd (_aRegsPerg, {02, "Agencia?", "C", 05,  0,  "",   "   ", {}, ""})
	aadd (_aRegsPerg, {03, "Conta?",   "C", 10,  0,  "",   "   ", {}, ""})
	
	//AADD(_aRegs,{cPerg, "01", "Banco ?", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",   "mv_par01", "",			"",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA6", ""})
	//AADD(_aRegs,{cPerg, "02", "Agencia ?", "",    "",  "mv_ch2", "C", 05, 0,  0,     "G", "",   "mv_par02", "",      	"",           "",           "",   "",   "",     		"",           "",           "",   "",   "",         	"",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	//AADD(_aRegs,{cPerg, "03", "Conta ?", "",    "",    "mv_ch3", "C", 10, 0,  0,     "G", "",   "mv_par03", "",			"",           "",           "",   "",   "",             "",           "",           "",   "",   "",             "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})

	U_ValPerg (cPerg, _aRegs)
	
Return
