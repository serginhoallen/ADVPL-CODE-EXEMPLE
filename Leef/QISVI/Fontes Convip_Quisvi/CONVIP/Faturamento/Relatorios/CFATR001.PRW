#Include "PROTHEUS.CH"

/*
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 Ё CFATR001  Ё Autor Ё Alexandre A. Lima  Ё Data Ё 25.09.2012 Ё╠╠                                	
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Relacao de comissao.                                  	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CFATR001(void)											  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Generico 								  			      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
*/

User Function CFATR001()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

LOCAL wnrel
LOCAL cDesc1 := "Este relatorio e utilizado para analisar as comissoes."
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
LOCAL cString:= "SE3"
Local cPerg := 'CFATR001'
Local aRegs := {}

Private cArqTRB := ""
Private cIndTRB := ""
Private aSaldos := {}
PRIVATE titulo
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nomeprog:="CFATR001"
PRIVATE aLinha	:= { }
PRIVATE nLastKey:=0
Private Limite	:= 220

Aadd( aRegs, { cPerg,"01","Da Dt. Emissao  ?","","","mv_ch1","D",08,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
Aadd( aRegs, { cPerg,"02","Ate Dt. Emissao ?","","","mv_ch2","D",08,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
AADD( aRegs, { cPerg,"03","Do Vendedor     ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3"})
AADD( aRegs, { cPerg,"04","Ate Vendedor    ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3"})
Aadd( aRegs, { cPerg,"05","Da Dt. Pagto    ?","","","mv_ch5","D",08,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
Aadd( aRegs, { cPerg,"06","Ate Dt. Pagto   ?","","","mv_ch6","D",08,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
Aadd( aRegs, { cPerg,"07","Local de Gravacao ?","","","mv_ch7","C",40,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })
Aadd( aRegs, { cPerg,"08","Nome do Arquivo   ?","","","mv_ch8","C",20,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","" })

lValidPerg( aRegs )

Tamanho:= "G"

//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддды

wnrel	:= "CFATR001" //Nome Default do relatorio em Disco
titulo	:= OemToAnsi("Relacao das Comissoes")

If nLastKey == 27
	Return
Endif

If Pergunte( cPerg, .T. )
	MSAguarde({|| Geraarq()} ,"Gerando Arquivo em Excell", "Aguarde...", .F.)
EndIf

Return

/*
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 Ё GERAARQ  Ё Autor Ё Alexandre A. Lima   Ё Data Ё 09.05.2011 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Relacao de notas canceladas                          	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CVRFAT01(void)											  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Generico 								  			      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
*/

Static Function GeraArq()

Local nArq 	:= 0
Local cCh   := Chr(13)+Chr(10)
Local cQuery:= ""
Local aSaldoIni:= {}
Local cPatch      := Upper(Alltrim(iif(empty(mv_par07),"C:\",mv_par07)))
Local cArquivo    := Upper(Alltrim(iif(empty(mv_par08),"Comissao",mv_par08)))
Local cArqDest    := ""
Local cDirDocs    := MsDocPath()

cPatch    += If(Right(cPatch,1) <> "\","\","")
cArqDest  := Upper(AllTrim(cPatch)+AllTrim(cArquivo))

//dbclosearea(cAlias)

If !File( cPatch+"*.*" )
	If Aviso( "DiretСrio invАlido", "O diretСrio "+cPatch+" de destino nЦo existe !!"+chr(13)+chr(10)+;
		"Deseja criar o diretorio agora ?", {"Sim","NЦo"} ) == 1
		MakeDir(Trim(cPatch))
	Else
		Return nil
	EndIf
Endif

cPatch := cArqDest+".CSV"

If File(cPatch)
	FErase(cPatch)
Endif

nArq := MSFCreate( Upper(cPatch) )

cQuery := " SELECT E3_SERIE,E3_NUM,E3_PARCELA,E3_CODCLI,E3_LOJA,E3_EMISSAO,E3_DATA,E3_VENCTO,E3_PEDIDO,E3_BAIEMI,E3_BASE,E3_PORC,E3_COMIS,EMISSAO,E3_VEND"
cQuery += " FROM ( "
cQuery += " SELECT E3_SERIE E3_SERIE,E3_NUM E3_NUM,E3_PARCELA E3_PARCELA,E3_CODCLI E3_CODCLI,E3_LOJA E3_LOJA,E3_EMISSAO E3_EMISSAO,E3_DATA E3_DATA,E3_VENCTO E3_VENCTO,E3_PEDIDO E3_PEDIDO,E3_BAIEMI E3_BAIEMI,E3_BASE E3_BASE,E3_PORC E3_PORC,E3_COMIS E3_COMIS,F2_EMISSAO EMISSAO,E3_VEND E3_VEND"
cQuery += " FROM "+RetSqlName("SF2")+" SF2,"+RetSqlName("SE3")+" SE3,"+RetSqlName("SA3")+" SA3 "
cQuery += " WHERE SE3.E3_NUM = SF2.F2_DOC "
cQuery += "  AND SE3.E3_SERIE = SF2.F2_SERIE "
cQuery += "  AND SE3.E3_CODCLI = SF2.F2_CLIENTE "
cQuery += "  AND SE3.E3_LOJA = SF2.F2_LOJA "
cQuery += "  AND SE3.E3_VEND = SA3.A3_COD "
cQuery += "  AND SF2.F2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
cQuery += "  AND SE3.E3_EMISSAO  BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"'"
cQuery += "  AND SE3.E3_VEND  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
cQuery += "  AND SE3.D_E_L_E_T_<>'*' "
cQuery += "  AND SF2.D_E_L_E_T_<>'*' "
cQuery += "  AND SA3.D_E_L_E_T_<>'*' "
cQuery += " ) TMP "
TcSQLExec(cQuery)
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPSE3",.T.,.T.)
dbSelectArea( "TMPSE3")
ProcRegua(LastRec())

FWrite(nArq,"Vendedor;Prefixo;No Titulo;Parcela;Cliente;N.Fantasia;Dt.Faturamento;Dt Comissao;Vencto Origem;Dt. Baixa;Dt. Pgto;Pedido;Vlr Titulo;Vlr Base;%;Comissao;Tipo"+cCh)

While !Eof()

	DBSELECTAREA("TMPSE3")

	_dEmissao := Stod(TMPSE3->EMISSAO)
	_cEmissao := Dtoc(_dEmissao)
	_dDtComis := Stod(TMPSE3->E3_EMISSAO)
	_cDtComis := Dtoc(_dDtComis)
	_dVencto  := Stod(TMPSE3->E3_VENCTO)
	_cVencto  := Dtoc(_dVencto)
	_dData    := Stod(TMPSE3->E3_DATA)
	_cData    := Dtoc(_dData)

	AADD(aSaldoIni,{Posicione("SA3",1,xFilial("SA3")+TMPSE3->E3_VEND,"A3_NREDUZ"),;
		TMPSE3->E3_SERIE,;
		TMPSE3->E3_NUM,;
		TMPSE3->E3_PARCELA,;
		TMPSE3->E3_CODCLI,;
		Posicione("SA1",1,xFilial("SA1")+TMPSE3->E3_CODCLI+TMPSE3->E3_LOJA,"A1_NREDUZ"),;
		_cEmissao,;
		_cDtComis,;
		_cVENCTO,;
		_cDtComis,;
		_cDATA,;
		TMPSE3->E3_PEDIDO,;
		TRANSFORM(TMPSE3->E3_BASE,"@E 999,999,999.99"),;
		TRANSFORM(TMPSE3->E3_BASE,"@E 999,999,999.99"),;
		TRANSFORM(TMPSE3->E3_PORC,"@E 999,999,999.99"),;
		TRANSFORM(TMPSE3->E3_COMIS,"@E 999,999,999.99"),;
		TMPSE3->E3_BAIEMI})
	dbSkip()
	IncProc()

End

dbSelectArea("TMPSE3")
dbCloseArea()

//aSort(aSaldoIni,,,)

For i:= 1 To Len(aSaldoIni)
	cTexto := ""
	For ii := 1 to Len(aSaldoIni[i])
		cTexto += aSaldoIni[i,ii]+";"
	Next
	FWrite(nArq,cTexto+cCh)
Next

Fwrite(nArq,cCh)

FClose(nArq)

oExcelApp := MsExcel():New()
oExcelApp:WorkBooks:Open(Upper(cPatch))
oExcelApp:SetVisible(.T.)

Return
