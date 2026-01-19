#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"                            
#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
////////////////////////////////////////////////////////////////////
// Data: 	 20170906
// Descrição: Realzia a importação das tabelas de preço
////////////////////////////////////////////////////////////////////

User Function HDPFAT01()
 
	Private _nTTAlt := 0
	Private _nTTInc := 0
	Private cProdNEnc := ""
	
	_caminho := ""
	cPerg := "HDPFAT01"
	_nNum := 0
	
	ValidPerg()
	//FechaBatch()
	Pergunte(cPerg, .F.)
	DEFINE DIALOG oDlg TITLE "Importar Arquivo Tabela de Preço(.CSV/.xls/.xlsx)" FROM 180,180 TO 370,640 PIXEL
	@ 005, 005 To 090, 228 
	@ 025, 025 Say "Caminho:"
	@ 025, 055 Get _caminho  SIZE 140,20
	oTButton1 := TButton():New(025,195,"...",oDlg,{||diretorio()},10,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	
	oTButton2 := TButton():New(070,038,"Parametros",oDlg,{||Pergunte(cPerg,.T.)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton4 := TButton():New(070,088,"Importar",oDlg,{||Processa({ |lEnd|importar(_caminho),OemToAnsi('Alterando preços')}, OemToAnsi('Aguarde...'))},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	oTButton3 := TButton():New(070,138,"Sair",oDlg,{||Close(oDlg)},35,10,,,.F.,.T.,.F.,,.F.,,,.F.)
	ACTIVATE DIALOG oDlg CENTERED

Return

Static Function diretorio()

	_caminho := cGetFile('.csv|*.csv|.xls|*.xls|.xlsx|*.xlsx|','Arquivos (.CSV/.xls/.xlsx)',1,,.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE)

Return

Static Function importar()

	If _caminho == ""
		msgalert("Nenhum Arquivo Selecionado!","Aviso")
		Return
	EndIf
	
	If UPPER(right(_caminho,4)) <> ".CSV" .AND. UPPER(right(_caminho,4)) <> ".XLS" .AND. UPPER(right(_caminho,5)) <> ".XLSX"
		msgalert("Arquivo Inválido!","AVISO")
		Return
	EndIf
	Close(oDlg)
	
	
	//Verifica se o arquivo está dentro da pasta protheus _data. Senão copia para lá.
	If !substr(_caminho,1,1) == '\'
		//transfere o arquivo
		_cDestino := "\tabela_preco\importada\"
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
	While !FT_FEOF()
		
		IncProc()
		cLinha := FT_FReadLN()
		
		If !Empty(cLinha) .AND. Alltrim(cLinha) <> 'cod;descricao;preco'
			_Ret := IncProd(STRTOKARR(cLinha, ';'))
			If !Empty(_Ret)
				_cErros += _Ret + _cFim
			Endif
			
		Endif
		FT_FSKIP()
	End
	FT_FUSE()
	
	CursorArrow()
	
	if !Empty(cProdNEnc)
		AVISO( "Produtos não encontrados: ", cProdNEnc,  { "OK" }, 3 )
	Endif
	If _nTTAlt > 0
		msgalert("Foram atualizados " + cValToChar(_nTTAlt) + " Registros!","Aviso")
	Endif
	if _nTTInc > 0
		msgalert("Foram incluídos " + cValToChar(_nTTInc) + " Registros!","Aviso")
	EndIf
	if _nTTAlt==0 .AND. _nTTInc ==0
		msgalert("Nenhum produto foi cadastrado!","Aviso")
	Endif
Return


Static Function IncProd(aLinha)

	Local _cCodProd := aLinha[1]
	Local _cDescri  := NoAcento(aLinha[2])               
	Local _cPreco   := Alltrim(aLinha[3])
	Local _nPreco   := 0
	Local _cCodTab   := mv_par01
	
	
	_cPreco := StrTran(_cPreco,".")
	_cPreco := StrTran(_cPreco,",",".")
	_nPreco := Val(_cPreco)
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+ _cCodProd)
	if found()
		DbSelectArea("DA1")
		DbSetOrder(1)
		If DbSeek(xFilial("DA1") + _cCodTab + _cCodProd) //se não encontrou o produto na tabela, cadastra preço
			Reclock("DA1",.F.)
				DA1->DA1_PRCVEN	 :=  _nPreco//atualiza preço de venda
				_nTTAlt ++
			MsUnlock()    
		Else
			//grava linha na tabela de preço
			Reclock("DA1",.T.)
			
			DA1->DA1_FILIAL  :=  "  "
			DA1->DA1_ITEM	 :=  UltNumIt(_cCodTab)
			DA1->DA1_CODTAB	 :=  _cCodTab
			DA1->DA1_CODPRO	 :=  _cCodProd
			DA1->DA1_PRCVEN	 :=  _nPreco
			DA1->DA1_GRUPO	 :=  CriaVar("DA1_GRUPO",.T.)
			DA1->DA1_REFGRD	 :=  CriaVar("DA1_REFGRD",.T.)
			DA1->DA1_VLRDES	 :=  CriaVar("DA1_VLRDES",.T.)
			DA1->DA1_PERDES	 :=  CriaVar("DA1_PERDES",.T.)
			DA1->DA1_ATIVO	 :=  CriaVar("DA1_ATIVO",.T.)
			DA1->DA1_FRETE	 :=  CriaVar("DA1_FRETE",.T.)
			DA1->DA1_ESTADO	 :=  CriaVar("DA1_ESTADO",.T.)
			DA1->DA1_TPOPER	 :=  CriaVar("DA1_TPOPER",.T.)
			DA1->DA1_QTDLOT	 :=  CriaVar("DA1_QTDLOT",.T.)
			DA1->DA1_INDLOT	 :=  CriaVar("DA1_INDLOT",.T.)
			DA1->DA1_MOEDA	 :=  CriaVar("DA1_MOEDA",.T.)
			DA1->DA1_DATVIG	 :=  CriaVar("DA1_DATVIG",.T.)
			DA1->DA1_ITEMGR  :=  CriaVar("DA1_ITEMGR",.T.)
			DA1->DA1_PRCMAX  :=  CriaVar("DA1_PRCMAX",.T.)
			_nTTInc++
			MsUnlock()
		Endif
	else
		cProdNEnc += "Produto não encontrado: "+CValtochar(_cCodProd)+CHR(13)+CHR(10) 	
	Endif

Return



Static Function ValidPerg()
	local _aRegsPerg := {}

	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	aadd (_aRegsPerg, {01, "Tabela de Preço                ?", "C", 03, 0,  "",   "", {},"Código da tabela de preco "})
	U_ValPerg (cPerg, _aRegsPerg)
Return


static function UltNumIt(_cTabela)

	Local _cItem    := ""
	Local _cMaxItem := ""

	_cQuery := "select MAX(DA1_ITEM) as ITEM "
	_cQuery += "	from " + RetSqlName("DA1")
	_cQuery += "	where"
	_cQuery += "	D_E_L_E_T_ = ''  "
	_cQuery += "	and DA1_CODTAB = '" +_cTabela + "'"
	
	TCQuery _cQuery NEW ALIAS "_ITEM"
	
	DbSelectArea( "_ITEM" )
	If !Eof() .and. !Empty(_ITEM->ITEM)
		_cItem := _ITEM->ITEM
	Else
		_cItem := ""
	Endif
	
	If !Empty(_cItem)
		_cMaxItem := Soma1(Alltrim(_cItem))
	Endif
	
	_ITEM->( DbCloseArea() )
Return _cMaxItem


static FUNCTION NoAcento(cString)
	Local cChar  := ""
	Local nX     := 0 
	Local nY     := 0
	Local cVogal := "aeiouAEIOU"
	Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
	Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
	Local cTrema := "äëïöü"+"ÄËÏÖÜ"
	Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
	Local cTio   := "ãõ"
	Local cCecid := "çÇ"
	
	For nX:= 1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
			nY:= At(cChar,cAgudo)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf		
			nY:= At(cChar,cTio)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("ao",nY,1))
			EndIf		
			nY:= At(cChar,cCecid)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("cC",nY,1))
			EndIf
		Endif
	Next
	For nX:=1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		If Asc(cChar) < 32 .Or. Asc(cChar) > 123
			cString:=StrTran(cString,cChar,".")
		Endif
	Next nX
Return cString
