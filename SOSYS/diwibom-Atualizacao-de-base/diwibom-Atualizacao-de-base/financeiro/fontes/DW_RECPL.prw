#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/* *************************************************************************************************
********************************** BAIXA CONTA A RECEBER POR CSV ***********************************
****** DATA: 30/01/2020 ****************************************************************************
**************************************************************************************************** */


User Function DW_RECPL()
	
	private _caminho := ""
	private _banco   := "001"
	private _agencia := "34126"
	private _conta   := "45489     "
	cPerg := "DW_RECPL"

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
	@ 030, 030 Say "Banco:"
	@ 045, 030 Say "Agencia:"
	@ 060, 030 Say "Conta:"
	@ 030, 055 MSGet _Banco   SIZE 20,10 OF oDlg PIXEL Picture "@!" F3 "SA6"
	@ 045, 055 MSGet _Agencia SIZE 40,10 OF oDlg PIXEL Picture "@!"
	@ 060, 055 MSGet _Conta   SIZE 60,10 OF oDlg PIXEL Picture "@!"  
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
	
	//ORIGEM   CONTATO	QTD  VALOR
	
	vazio:=Empty(aLinha)
	
	if vazio==.T.
		Return
	endif
	
	nQntCol:=len(aLinha)
	
	if nQntCol >= 1
		
		_sNumOri  := aLinha[1]
			
		_sTit := aLinha[1]
		_sTit := strzero(val(_sTit),9)

		If len(aLinha) < 3
		  
		  msgalert("Quantidade de colunas insufiecientes: " + _sTit)
		  return 
		  
		Endif 
		
		_sPar := "" //aLinha[2]
		_sPar := iif(empty(alltrim(_sPar)),"",_sPar)
		_sCli := strzero(val(aLinha[2]),6)
		_sVal := val(strtran(aLinha[3],',','.'))
		
		//_nValor   := StrTran(aLinha[3],",",".")
		//_nValor   := StrTran(_nValor,"R$"," ")
		//_nValor   := StrTran(_nValor,"-"," ")
		//_nValor   := iif(Empty(_nValor),0,val(_nValor))
		
		Incproc("Analisando... "+_sNumOri)
		
		//lFind := .F.
		
		dbSelectArea("SE1")
		dbSetOrder(1)
		If dbSeek(xFilial("SE1")+"0  "+_sTit+_sPar) //serie 0 fixa conforme solicitado pela diwibom
			
			If _sCli = '000000' .OR. _sCli = ''
				_sCli := SE1->E1_CLIENTE
			Endif 
			
			If SE1->E1_SALDO = _sVal .AND. ALLTRIM(SE1->E1_CLIENTE) = ALLTRIM(_sCli)
			
				If SE1->E1_SALDO > 0
					//lFind := .T.
					// Apenas um titulo por vez.
					aBaixa := {}
				
					aBaixa := {{"E1_PREFIXO"  ,SE1->E1_PREFIXO ,Nil    },;
			           {"E1_NUM"      ,SE1->E1_NUM             ,Nil    },;
			           {"EI_PARCELA"   ,SE1->E1_PARCELA             ,Nil    },;
			           {"E1_TIPO"     ,SE1->E1_TIPO            ,Nil    },;
			           {"E1_CLIENTE"     ,SE1->E1_CLIENTE            ,Nil    },;
			           {"E1_LOJA"     ,SE1->E1_LOJA            ,Nil    },;
			           {"AUTMOTBX"    ,"NOR"                   ,Nil    },;
			           {"AUTBANCO"    ,_Banco                   ,Nil    },;
			           {"AUTAGENCIA"  ,_Agencia                 ,Nil    },;
			           {"AUTCONTA"    ,_Conta                 ,Nil    },;
			           {"AUTDTBAIXA"  ,dDataBase               ,Nil    },;
			           {"AUTDTCREDITO",dDataBase               ,Nil    },;
			           {"AUTHIST"     ,"BAIXA POR PLANILHA"    ,Nil    },;
			           {"AUTJUROS"    ,0                       ,Nil,.T.},;
			           {"AUTMULTA"    ,0                       ,Nil,.T.},;
			           {"AUTVALREC"   ,SE1->E1_SALDO           ,Nil    }}
	          
	                  //-----------------------------------------------------------
	                  
			        lMsErroAuto := .F.
			        
			        //MSEXECAUTO({|x,y| Fina070(x,y)},aBaixa,3) 
			        MSExecAuto({|x,y,b,a| Fina070(x,y,b,a)},aBaixa,3) //3 - Baixa de Título, 5 - Cancelamento de baixa, 6 - Exclusão de Baixa.
			        //MSExecAuto({|a,b| fina070(a,b)},aBaixa,3) //3-Inclusao				
					If (lMsErroAuto)
						MostraErro()
					EndIf					
	
				Else
					msgalert("Título não está em aberto: " + _sTit)
				EndIf
			Else
				msgalert("Coluna '2' Cliente e/ou Coluna '3' Valor não confere para o título: " + _sTit)
			Endif
		Else
			msgalert("Título não encontrao: " + _sTit)
		Endif	
		
/*		if lFind == .T.  //encontrou no sistema	
			_nRecno := IIf(empty(_nRecno),cvaltochar(SE1->(Recno())),alltrim(_nRecno)+";"+cvaltochar(SE1->(Recno())))
			
			
			_a2 := 	PAD("001",TAMSX3('A6_COD')[1])
		
			_a3 :=  PAD("34126",TAMSX3('A6_AGENCIA')[1])
		
			_a4 :=  PAD("45489",TAMSX3('A6_NUMCON')[1])
		
			_a5 :=  PAD("",TAMSX3('EF_NUM')[1])
		
			_a6 := PAD("",TAMSX3('E1_LOTE')[1])
		
			_a7 :=  PAD("10201",TAMSX3('ED_CODIGO')[1])
			
			aadd(aTit,{SE1->(Recno()), _a2,_a3, _a4, _a5  , _a6, _a7, dDataBase })		
			
			//aadd(aTit,{ SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_TIPO, "NOR"  , "001", "34126", "45489", dDataBase, dDataBase, "BAIXA POR PLANILHA", 0, SE1->E1_SALDO })
		endif
	*/
		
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
