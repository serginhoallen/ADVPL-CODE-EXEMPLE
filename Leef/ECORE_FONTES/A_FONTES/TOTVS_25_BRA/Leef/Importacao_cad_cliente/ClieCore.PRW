#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'Protheus.ch'
#INCLUDE 'FWMVCDef.ch'

User Function CLIECORE()
	Local oButton1
	Local oButton2
	Local oButton3
	Local oFontArial10 := TFont():New("Arial",,018,,.F.,,,,,.F.,.F.)
	Local oGet1
	Local cGet1 := ""
	Local oSay1
	Local cMascara := "Comma Separated Values *.csv|*.csv"
	Local cTitulo  := "Busca diretorio"
	Local nOpcoes  := GETF_LOCALHARD
	private cCombo1
	Static oDlg

	if MsgYesNO("import supplier/customer records?","import supplier/customer records?")

		DEFINE MSDIALOG oDlg TITLE "Importater suppliers/customers " FROM 000, 000  TO 250, 500 COLORS 0, 16777215 PIXEL
		aSelClFr:={"Customer","Supplier"}
		cCombo1:= aSelClFr[1]
		@ 004, 014 SAY oSay1 PROMPT "Supplier/Customer? " SIZE 100, 013 OF oDlg FONT oFontArial10 COLORS 0, 16777215 PIXEL
		oCombo1 := TComboBox():New(02,85,{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aSelClFr,100,20,oDlg,,{||},,,,.T.,,,,,,,,,'cCombo1')
		@ 045, 014 SAY oSay1 PROMPT "Local do arquivo" SIZE 100, 013 OF oDlg FONT oFontArial10 COLORS 0, 16777215 PIXEL
		@ 042, 069 MSGET oGet1 VAR cGet1 SIZE 131, 012 OF oDlg COLORS 0, 16777215 PIXEL
		@ 100, 135 BUTTON oButton1 PROMPT "&Importer" SIZE 037, 012 OF oDlg ACTION Processa({ || RunProce(cGet1,cCombo1),oDlg:End() },"Importation "+ cCombo1 ,"Please Wait ! Importings records ...",.F.) PIXEL
		@ 100, 180 BUTTON oButton2 PROMPT "C&ancel" SIZE 037, 012 OF oDlg ACTION oDlg:End() PIXEL
		@ 042, 204 BUTTON oButton3 PROMPT "..." SIZE 012, 012 OF oDlg ACTION cGet1 := cGetFile(cMascara,cTitulo,/*nMascpadrao*/,/*cDirinicial*/,.T.,nOpcoes,.T.,.T.)  PIXEL
		ACTIVATE MSDIALOG oDlg CENTERED
		MsgInfo(" End of importation " +cCombo1 + "!", "Importater")
	endif

return

//---------------------------------------------------------------------------//
/*/{Protheus.doc} RunProc
description : Processamento do arquivo
@type function
@version  
@author Patini
/*/
//----------------------------------------------------------------------------//
Static Function RunProce(cPath,cCliFor)
	Private nContador:=0
	Private  nHdl      := FT_FUse(cPath)
	Private  nHdl2
	Private  cNewPath
	Private  nTamFile  := 0
	Private  aReg      := {}
	Private  cAux   := ""
	Private  i
	Private  cErro    := ""
	Private  cMemoPath := Left(cPath, RAt("\", cPath))+"error"+FWTimeStamp(1)+".txt"
//Private  cCodClie  := PegCodClie()
	Private  aSA1Auto  := {}
	Private  aAI0Auto  := {}
//Private  nOpcAuto  := nOpc //MODEL_OPERATION_INSERT
	Private  lRet      := .T.
	Private  aLog      := {}
	Private  nX
	Private  lParam    := GetMV("MV_MVCSA1")  //Parametro para identificar se esta usando rotina em mvc CRMA980 = .T. OU MATA030 = .F.
	Private lMsErroAuto     := .F.
	Private lMsHelpAuto	    := .T.
	Private lAutoErrNoFile  := .T.
	Private aArEDI			:= {}
	Private lA1A2 			:= upper(cCliFor) == 'CUSTOMER'

	If nHdl == -1
		MsgInfo("O arquivo informado não pode ser aberto!","Atencao!")
		return(.F.)
	Endif
	aArEDI:=lfEdCAD(IIF(lA1A2,'edisa1.txt','edisa2.txt'),IIF(lA1A2,'SA1','SA2'))
// log file
	cNewPath := substr( cPath,1,len(alltrim(cPath))-4 )
	cNewPath := cNewPath+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".log"
	nHdl2 := FCREATE(cNewPath)
	If nHdl2 = -1
		MsgInfo("Erro ao criar arquivo - error " + Str(Ferror()),"Atenção!")
		Return(.F.)
	endif

	nTamFile 	:= FT_FLastRec()

	FT_FGoTop()

	ProcRegua(nTamFile)

	cBuffer := FT_FReadLn()
	aCabec:= separa(cBuffer,";",.F.)
	nZZ:= 0
	aEval(aCabec,{|x|,nZZ++,aCabec[nZZ]:=NoAcento(x),aCabec[nZZ]:=strtran(aCabec[nZZ],'-',''),aCabec[nZZ]:=strtran(aCabec[nZZ],'/',''),aCabec[nZZ]:=lower(strtran(aCabec[nZZ],' ','')),aCabec[nZZ]:=lower(strtran(aCabec[nZZ],'(','')),aCabec[nZZ]:=lower(strtran(aCabec[nZZ],')','')) })
	nZZ:= 0
	FT_FSkip() // pula a primeira linha do cabeçalho
	nLina:=1
	while !FT_FEOF()
		nLina++
		cBuffer := FT_FReadLn()
		aReg    := separa(cBuffer,";",.T.)
		if len(aReg) >1
			aSize(aReg, len(aCabec))
			nZZ:= 0
			aEval(aReg,{|x|,nZZ++,aReg[nZZ]:=NoAcento(x),aReg[nZZ]:=strtran(aReg[nZZ],'&','e')})
			jExcel := iif(lA1A2,JLinhaSA1(aCabec,aReg,@aArEDI),JLinhaSA2(aCabec,aReg,@aArEDI))
			nZZ:= 0
			if lA1A2
				SA1NEW(jExcel,nLina,@cErro)
			else
				SA2NEW(jExcel,nLina,@cErro)
			endif 
			IncProc()
			FT_FSkip()
		endif
	EndDo
	//Alert(cErro)
return

Static Function SA1NEW(jExcel,nLinha,cErro)
	Local cQuery:= ""
	Local cCodigo := ""
	Local aNames := jExcel:GetNames()
	Local nXi
	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.

	//controle de numeracao

	cQuery:=" SELECT MAX(A1_COD) CodSA1 "
	cQuery+=" FROM "+RetSqlName("SA1")+ ' SA1 '
	cQuery+=" WHERE D_E_L_E_T_='' "
	cQuery+=" GROUP BY A1_COD  "
	cQuery+=" ORDER BY A1_COD DESC "
	If Select("TPSA1") > 0
		dbSelectArea("TPSA1")
		("TPSA1")->(dbCloseArea())
	EndIf
	MEMOWRITE('C:\postnew.sql',cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TPSA1",.T.,.T.)
	cCodigo :=SOMA1(ALLTRIM(TPSA1->CodSA1))
	aSA1Auto:={}
	aAdd(aSA1Auto,{"A1_FILIAL"  , alltrim(xFilial('SA1'))                                  , Nil})
	aAdd(aSA1Auto,{"A1_COD"     , cCodigo                                                 , Nil}) //GETSXENUM('SA1','A1_COD')
	aAdd(aSA1Auto,{"A1_LOJA"    , "01"                                                     , Nil})
	for nXi := 1 to len(aNames)
		if !empty(jExcel[aNames[nXi]])
			aAdd(aSA1Auto,{aNames[nXi],jExcel[aNames[nXi]] , Nil})
		endif
	next nXi

	Begin Transaction
		If lParam == .T.
			MSExecAuto({|x, y| CRMA980(x, y)}, aSA1Auto, 3)
		Else
			MSExecAuto({|x, y| MATA030(x, y)}, aSA1Auto, 3)
		Endif
		if lMsErroAuto
			Alert("Erro ao tentar gravar, Linha do Arquivo CSV/TXT -> "+str(nlinha,4))
			// Disarm Transaction
			nContador++
			aMsg:={}
			aMsg := getAutoGRLog()
			conout(Varinfo("SA2 - ERRO",aMsg))
			cErro+= "CSV/TXT - Linha-> "+str(nlinha,4)
			aEval(aMsg,{|x| iif("< --"$x,cErro+=x+ CRLF,NIL)  })
		ENDIF
	End Transaction
Return 

Static Function SA2NEW(jExcel,nLinha,cErro)
	Local cQuery:= ""
	Local cCodigo := ""
	Local aNames := jExcel:GetNames()
	Local nXi
	Private lMsHelpAuto := .F.
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .T.

	//controle de numeracao

	cQuery:=" SELECT MAX(A2_COD) CodSA2 "
	cQuery+=" FROM "+RetSqlName("SA2")+ ' SA2 '
	cQuery+=" WHERE D_E_L_E_T_='' "
	cQuery+=" GROUP BY A2_COD  "
	cQuery+=" ORDER BY A2_COD DESC "
	If Select("TPSA2") > 0
		dbSelectArea("TPSA2")
		("TPSA2")->(dbCloseArea())
	EndIf
	MEMOWRITE('C:\postnew.sql',cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TPSA2",.T.,.T.)
	cCodigo :=SOMA1(ALLTRIM(TPSA2->CodSA2))
	aSA2Auto:={}
	aAdd(aSA2Auto,{"A2_FILIAL"  , alltrim(xFilial('SA2'))                                  , Nil})
	aAdd(aSA2Auto,{"A2_COD"     , cCodigo                                                 , Nil}) //GETSXENUM('SA2','A2_COD')
	aAdd(aSA2Auto,{"A2_LOJA"    , "01"                                                     , Nil})
	for nXi := 1 to len(aNames)
		if !empty(jExcel[aNames[nXi]])
			aAdd(aSA2Auto,{aNames[nXi],jExcel[aNames[nXi]] , Nil})
		endif
	next nXi

	Begin Transaction
		MSExecAuto({|x, y| MATA020(x, y)}, aSA2Auto, 3)
		if lMsErroAuto
			//Alert("Erro ao tentar gravar, Linha do Arquivo CSV/TXT -> "+str(nlinha,4))
			// Disarm Transaction
			nContador++
			aMsg:={}
			aMsg := getAutoGRLog()
			conout(Varinfo("SA2 - ERRO",aMsg))
			cErro+= "CSV/TXT - Linha-> "+str(nlinha,4)
			aEval(aMsg,{|x| iif("< --"$x,cErro+=x+ CRLF,NIL)  })
		ENDIF
	End Transaction
Return 



Static Function JLinhaSA1(aCabec,aReg,aArEDI)
	LOCAL Nkk := 0
	lOCAL nXX := 0
	Local jSA1REG := JsonObject():New()
	default aReg := {}
	default aArEDI := {}
	For nkk:=1 to len(aArEDI)
		jSA1REG[aArEDI[nkk,3]] :='' //  aReg[nKK]
		cCmpAcu:=''
		if valtype(aArEDI[nkk,2]) == 'A'
			aArCmp:= aArEDI[nkk,2]
			For nXX:=1 to len(aArCmp)
				cCmpArr:= aArCmp[nXX]
				nPsCmp:=ASCAN(aCabec, { |x| AllTrim(x) == cCmpArr })
				if nPsCmp >0
					cCmpAcu+= alltrim(aReg[nPsCmp])+' '
				endif
			Next

		else
			nPsCmp:=ASCAN(aCabec, { |x| AllTrim(x) == aArEDI[nkk,2] })
			if nPsCmp >0
				cCmpAcu+= aReg[nPsCmp]
			endif
		ENDIF
		jSA1REG[aArEDI[nkk,3]] := cCmpAcu
	Next
	// VALIDAÇOES CAMPOS
	For nkk:=1 to len(aArEDI)
		if aArEDI[nkk,3] == 'A1_CGC'
			jSA1REG['A1_CGC']:= alltrim(cvaltochar(U_onlyNb(jSA1REG['A1_CGC'])))
			if len(jSA1REG['A1_CGC']) >= 14
				jSA1REG['A1_PESSOA'] :='J'      //A1_PESSOA
			endif
			if len(jSA1REG['A1_CGC']) == 11
				jSA1REG['A1_PESSOA'] :='F'      //A1_PESSOA
			endif
		endif
		if aArEDI[nkk,3] == 'A1_CEP'
			jSA1REG['A1_CEP']:=alltrim(cvaltochar(U_onlyNb(jSA1REG['A1_CEP'])))
		endif
//Tipo de Cliente : Opcoes Brasil (L,F,R,S,X): 
//  L - Produtor Rural
//  F - Cons.Final 
//  R - Revendedor
//  S - ICMS Solidario sem IPI na base 
//  X - Exportacao. Outros Paises 

		if aArEDI[nkk,3] == 'A1_EST'
			jSA1REG['A1_PAIS']	:="105"
			jSA1REG['A1_TIPO'] 	:= "F"
			if jSA1REG['A1_EST'] == "EX"
				jSA1REG['A1_BAIRRO'] 	:="EXTERIOR"
				jSA1REG['A1_MUN'] 	 	:= "EXTERIOR"
				jSA1REG['A1_COD_MUN'] 	:='999999'
				jSA1REG['A1_TIPO'] 		:= "X"
			else
				jSA1REG['A1_COD_MUN'] 	:= Posicione("CC2",4,upper(xFilial("CC2")+ upper(alltrim(jSA1REG['A1_EST'])+alltrim(jSA1REG['A1_MUN']))),"CC2_CODMUN")
			endif
			if jSA1REG:HasProperty('A1_CODPAIS')
				SYA->(DbSetORder(1))
				if SYA->(Dbseek(xfilial("SYA")+jSA1REG['A1_PAIS']) )
					jSA1REG['A1_CODPAIS']:= YA_SISEXP
				endif
			endif
		ENDIF
		if aArEDI[nkk,3] == 'A1_INSCR'
			jSA1REG['A1_INSCR']:= alltrim(cvaltochar(U_onlyNb(jSA1REG['A1_INSCR'])))

			if Upper(alltrim(jSA1REG['A1_INSCR'])) <> ''
				jSA1REG['A1_INSCR']:= upper(alltrim(jSA1REG['A1_INSCR']))
			else
				jSA1REG['A1_INSCR']:= "ISENTO"
			endif
		endif
		if aArEDI[nkk,3] == 'A1_INSCRM'
			jSA1REG['A1_INSCRM']:= alltrim(cvaltochar(U_onlyNb(jSA1REG['A1_INSCRM'])))
			if Upper(alltrim(jSA1REG['A1_INSCRM'])) <> ''
				jSA1REG['A1_INSCRM']:= upper(alltrim(jSA1REG['A1_INSCRM']))
			else
				jSA1REG['A1_INSCRM']:= "ISENTO"
			endif
		endif
		if aArEDI[nkk,3] == 'A1_TEL'
			if Upper(alltrim(jSA1REG['A1_TEL'])) <> ''
				aKK		:= jSA1REG['A1_TEL']
				nPosSpc	:= AT(" ",aKK)
				_ddd	:= alltrim(left(akk,4))
				jSA1REG['A1_DDD'] := _ddd
				jSA1REG['A1_TEL']:=  SubStr(aKK,nPosSpc)
			endif
		endif
	Next
return(jSA1REG)


Static Function JLinhaSA2(aCabec,aReg,aArEDI)
	LOCAL Nkk := 0
	lOCAL nXX := 0
	Local jSA2REG := JsonObject():New()
	default aReg := {}
	default aArEDI := {}
	For nkk:=1 to len(aArEDI)
		jSA2REG[aArEDI[nkk,3]] :='' //  aReg[nKK]
		cCmpAcu:=''
		if valtype(aArEDI[nkk,2]) == 'A'
			aArCmp:= aArEDI[nkk,2]
			For nXX:=1 to len(aArCmp)
				cCmpArr:= aArCmp[nXX]
				nPsCmp:=ASCAN(aCabec, { |x| AllTrim(x) == cCmpArr })
				if nPsCmp >0
					cCmpAcu+= alltrim(aReg[nPsCmp])+' '
				endif
			Next

		else
			nPsCmp:=ASCAN(aCabec, { |x| AllTrim(x) == aArEDI[nkk,2] })
			if nPsCmp >0
				cCmpAcu+= aReg[nPsCmp]
			endif
		ENDIF
		jSA2REG[aArEDI[nkk,3]] := cCmpAcu
	Next
	// VALIDAÇOES CAMPOS
	For nkk:=1 to len(aArEDI)
		if aArEDI[nkk,3] == 'A2_CGC'
			jSA2REG['A2_CGC']:= alltrim(cvaltochar(U_onlyNb(jSA2REG['A2_CGC'])))
			if len(jSA2REG['A2_CGC']) >= 14
				jSA2REG['A2_TIPO'] :='J'      //A2_PESSOA
			endif
			if len(jSA2REG['A2_CGC']) == 11
				jSA2REG['A2_TIPO'] :='F'      //A2_PESSOA
			endif
		endif
		if aArEDI[nkk,3] == 'A2_CEP'
			jSA2REG['A2_CEP']:=alltrim(cvaltochar(U_onlyNb(jSA2REG['A2_CEP'])))
		endif
//Tipo de Cliente : Opcoes Brasil (L,F,R,S,X): 
//  L - Produtor Rural
//  F - Cons.Final 
//  R - Revendedor
//  S - ICMS Solidario sem IPI na base 
//  X - Exportacao. Outros Paises 

		if aArEDI[nkk,3] == 'A2_EST'
			jSA2REG['A2_PAIS']	:="105"
			if jSA2REG['A2_EST'] == "EX"
				jSA2REG['A2_BAIRRO'] 	:="EXTERIOR"
				jSA2REG['A2_MUN'] 	 	:= "EXTERIOR"
				jSA2REG['A2_COD_MUN'] 	:='999999'
				jSA2REG['A2_TIPO'] 		:= "X"
			else
				jSA2REG['A2_COD_MUN'] 	:= Posicione("CC2",4,upper(xFilial("CC2")+ upper(alltrim(jSA2REG['A2_EST'])+alltrim(jSA2REG['A2_MUN']))),"CC2_CODMUN")
			endif
			if jSA2REG:HasProperty('A2_CODPAIS')
				SYA->(DbSetORder(1))
				if SYA->(Dbseek(xfilial("SYA")+jSA2REG['A2_PAIS']) )
					jSA2REG['A2_CODPAIS']:= YA_SISEXP
				endif
			endif
		ENDIF
		if aArEDI[nkk,3] == 'A2_INSCR'
			jSA2REG['A2_INSCR']:= alltrim(cvaltochar(U_onlyNb(jSA2REG['A2_INSCR'])))

			if Upper(alltrim(jSA2REG['A2_INSCR'])) <> ''
				jSA2REG['A2_INSCR']:= upper(alltrim(jSA2REG['A2_INSCR']))
			else
				jSA2REG['A2_INSCR']:= "ISENTO"
			endif
		endif
		if aArEDI[nkk,3] == 'A2_INSCRM'
			jSA2REG['A2_INSCRM']:= alltrim(cvaltochar(U_onlyNb(jSA2REG['A2_INSCRM'])))
			if Upper(alltrim(jSA2REG['A2_INSCRM'])) <> ''
				jSA2REG['A2_INSCRM']:= upper(alltrim(jSA2REG['A2_INSCRM']))
			else
				jSA2REG['A2_INSCRM']:= "ISENTO"
			endif
		endif
		if aArEDI[nkk,3] == 'A2_TEL'
			if Upper(alltrim(jSA2REG['A2_TEL'])) <> ''
				aKK		:= jSA2REG['A2_TEL']
				nPosSpc	:= AT(" ",aKK)
				_ddd	:= alltrim(left(akk,4))
				jSA2REG['A2_DDD'] := _ddd
				jSA2REG['A2_TEL']:=  SubStr(aKK,nPosSpc)
			endif
		endif
	Next
return(jSA2REG)



static function lfEdCAD(cNmFlEDI,cAlias)
	local cPathEDI 	:= '\leefedi'
	local cArqLer  	:= cPathEDI+'\'+cNmFlEDI
	Local cTxtEdi	:= ''
	Local aStrSA1	:= {}
	default cAlias := "SA1"
	if !(file(cPathEDI + "."))
		makeDir(cPathEDI)
	endIf
	if file(cArqLer)
		oFile := FWFileReader():New(cArqLer)
		if (oFile:Open())
			while (oFile:hasLine())
				cTxtTemp:=''
				cTxtTemp:=oFile:GetLine()
				cTxtEdi+=cTxtTemp
				aToArr :=separa(cTxtTemp,";",.F.)
				if len(aToArr) >0
					if left(aToArr[2],1) == '{'
						aKK:= strtran(aToArr[2],'{','')
						aKK:= strtran(akk,'}','')
						aToArr[2] := separa(akk,",",.F.)
					endif
					aadd(aStrSA1,aToArr)
				endif
			end
			oFile:Close()
		endif
	else
		//  Posições na array :
		//  1 - Numero da Coluna do Arquivo CSV
		//  2 - Nome do  Cabeçalho da Coluna do Arquivo CSV
		//      Podendo ser uma Array que soma as colunas , caso do Endereço,numero. complemento
		//  3 - Nome do Campo na Tabela SA1/SA2
		if cAlias == "SA1"
			aadd(aStrSA1,{01,{'cnpj','cnpjcpf'},'A1_CGC'})
			aadd(aStrSA1,{02,'razaosocial','A1_NOME'})
			aadd(aStrSA1,{03,{'nomefantasia','nomecliente'},'A1_NREDUZ'})
			aadd(aStrSA1,{04,'inscricaomunicipal','A1_INSCRM'})
			aadd(aStrSA1,{05,'inscricaoestadual','A1_INSCR'})
			aadd(aStrSA1,{06,'exigenciaissnafonte','A1_RECISS'})
			aadd(aStrSA1,{07,{'endereco','enderecocompleto','numero,complemento'},'A1_END'})
			aadd(aStrSA1,{08,'bairro','A1_BAIRRO'})
			aadd(aStrSA1,{09,'cidade','A1_MUN'})
			aadd(aStrSA1,{10,'estado','A1_EST'})
			aadd(aStrSA1,{11,'cep','A1_CEP'})
			aadd(aStrSA1,{12,{'email','emailenviofatura'},'A1_EMAIL'})
			aadd(aStrSA1,{13,{'telefone','telefoneresponsavelfinanceiro'},'A1_TEL'})
		else
			aadd(aStrSA1,{01,{'cnpj','cnpjcpf'},'A2_CGC'})
			aadd(aStrSA1,{02,'razaosocial','A2_NOME'})
			aadd(aStrSA1,{03,'nomefantasia','A2_NREDUZ'})
			aadd(aStrSA1,{04,{'endereco','numero'},'A2_END'})
			aadd(aStrSA1,{05,'bairro','A2_BAIRRO'})
			aadd(aStrSA1,{06,'cidade','A2_MUN'})
			aadd(aStrSA1,{07,'estado','A2_EST'})
			aadd(aStrSA1,{08,'cep','A2_CEP'})
			aadd(aStrSA1,{09,{'email','emailenviofatura'},'A2_EMAIL'})
			aadd(aStrSA1,{10,{'telefone','telefoneresponsavelfinanceiro'},'A2_TEL'})
			aadd(aStrSA1,{11,'inscricaoestadual','A2_INSCR'})
			aadd(aStrSA1,{12,'inscricaomunicipal','A2_INSCRM'})
			aadd(aStrSA1,{13,'exigenciaissnafonte','A2_RECISS'})
		endif
	endif
return(aStrSA1)
