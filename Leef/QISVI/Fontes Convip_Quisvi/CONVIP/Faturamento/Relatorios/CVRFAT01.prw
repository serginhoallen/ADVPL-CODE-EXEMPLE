#Include "PROTHEUS.CH"

/*
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao	 Ё CVRFAT01  Ё Autor Ё Alexandre A. Lima  Ё Data Ё 09.05.2011 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Relacao das notas canceladas                         	  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CVRFAT01(void)											  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Generico 								  			      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
*/

User Function CVRFAT01()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

LOCAL wnrel
LOCAL cDesc1 := "Este relatorio e utilizado para conciliar NOTAS canceladas"
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
LOCAL cString:= "SF3"

Tamanho:= "G"

PRIVATE titulo
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nomeprog:="CVRFAT01"
PRIVATE aLinha	:= { }
PRIVATE cPerg	:="CVRFAT01"
PRIVATE nLastKey:=0
Private Limite	:= 220

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas				 	  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды

Pergunte(cPerg,.T.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT					 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддды

wnrel	:= "CVRFAT01" //Nome Default do relatorio em Disco
titulo	:= OemToAnsi("Relacao das Notas Canceladas")
wnrel	:= SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

MSAguarde({|| Geraarq()} ,"Gerando Arquivo em Excell", "Aguarde...", .F.)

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

// Nome do arquivo a Ser Gerado
cArq := "C:\PROTHEUS10\NVCANCELADA.CSV"

If File(cArq)
	FErase(cArq)
Endif

nArq := FCreate(cArq)

cQuery := " SELECT * FROM " + RetSqlName("SF3") + " as F3 "
cQuery += " WHERE F3_FILIAL = '" + xFilial("SF3") + "' and "
cQuery += " F3_ENTRADA BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"' "
cQuery += " AND F3.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY F3_SERIE+F3_NFISCAL "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMPSF3', .F., .T.)
dbGoTop()

FWrite(nArq,"Emissao;Serie;Nota Fiscal;CFOP;Valor;Cliente/Fornecedor;Data do Cancelamento"+cCh)

While !Eof()

	IF 	Empty(TMPSF3->F3_DTCANC)
		DBSKIP()
		LOOP
	ENDIF
	IF ALLTRIM(TMPSF3->F3_ESPECIE) <> 'SPED'
		DBSKIP()
		LOOP
	ENDIF

	IF SUBSTR(TMPSF3->F3_CFO,1,1) < "5"
		dbSelectArea("SA2")
		dbSeek(xFilial("SA2")+TMPSF3->F3_CLIEFOR+TMPSF3->F3_LOJA)
		_cNome := SA2->A2_NREDUZ
	ELSE
		dbSelectArea("SA1")
		dbSeek(xFilial("SA1")+TMPSF3->F3_CLIEFOR+TMPSF3->F3_LOJA)
		_cNome := SA1->A1_NREDUZ
	ENDIF	

	DBSELECTAREA("TMPSF3")
	
	AADD(aSaldoIni,{SUBSTR(TMPSF3->F3_ENTRADA,7,2)+"/"+SUBSTR(TMPSF3->F3_ENTRADA,5,2)+"/"+SUBSTR(TMPSF3->F3_ENTRADA,1,4),;
		TMPSF3->F3_SERIE,TMPSF3->F3_NFISCAL,;
		TMPSF3->F3_CFO,TRANSFORM(TMPSF3->F3_VALCONT,"@E 999,999,999.99"),;
		_cNome,;
		SUBSTR(TMPSF3->F3_DTCANC,7,2)+"/"+SUBSTR(TMPSF3->F3_DTCANC,5,2)+"/"+SUBSTR(TMPSF3->F3_DTCANC,1,4) })
	dbSkip()
End

dbSelectArea("TMPSF3")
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
oExcelApp:WorkBooks:Open(cArq)
oExcelApp:SetVisible(.T.)

Return
