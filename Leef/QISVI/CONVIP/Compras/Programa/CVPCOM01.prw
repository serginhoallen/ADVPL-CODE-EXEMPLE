#Include "PROTHEUS.CH"

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ CVRFAT01  ³ Autor ³ Alexandre A. Lima  ³ Data ³ 09.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relacao das notas canceladas                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CVRFAT01(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico 								  			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

User Function CVPCOM01()

MSAguarde({|| CVPCOM01A()} ,"Gerando Arquivo em Excell", "Aguarde...", .F.)

Return

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ GERAARQ  ³ Autor ³ Alexandre A. Lima   ³ Data ³ 09.05.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relacao de notas canceladas                          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CVRFAT01(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico 								  			      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

Static Function CVPCOM01A()

Local nArq 	    := 0
Local cCh       := Chr(13)+Chr(10)
Local cQuery    := ""
Local aSaldoIni := {}

// Nome do arquivo a Ser Gerado
cArq := "C:\IMPORTACAO.CSV"

If File(cArq)
	FErase(cArq)
Endif

nArq := FCreate(cArq)

cQuery := " SELECT * FROM " + RetSqlName("SC7") + " as C7 "
cQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "' and "
cQuery += " C7_ENCER = ' '"
cQuery += " AND C7.D_E_L_E_T_ <> '*'"
cQuery += " ORDER BY C7_NUM+C7_PRODUTO "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMPSC7', .F., .T.)
dbGoTop()

FWrite(nArq,"PO# PEDIDO;FORNECEDOR;PRODUTO;QUANT. KG;Valor US$;EMBARQUE PREVISAO;EMBARQUE REAL;B/L CONHECIMENTO;CHEGADA PORTO;INVOICE FORNECEDOR;COND. PRAZO;VALOR PAGAR;VENCIMENTO"+cCh)

While !Eof()

	_cEstado := Posicione("SA2",1,XFILIAL("SA2")+TMPSC7->(C7_FORNECE+C7_LOJA),"A2_EST")

	IF _cEstado <> 'EX'
		DBSKIP()
		LOOP
	ENDIF

	AADD(aSaldoIni,{TMPSC7->C7_NUM,Posicione("SA2",1,XFILIAL("SA2")+TMPSC7->(C7_FORNECE+C7_LOJA),"A2_NREDUZ"),;
		TMPSC7->C7_DESCRI,;
		TRANSFORM(TMPSC7->(C7_QUANT),"@E 999,999,999.99"),;
		TRANSFORM(TMPSC7->(C7_TOTAL),"@E 999,999,999.99"),;
		SUBSTR(TMPSC7->C7_CVEMBPR,7,2)+"/"+SUBSTR(TMPSC7->C7_CVEMBPR,5,2)+"/"+SUBSTR(TMPSC7->C7_CVEMBPR,1,4),;
		SUBSTR(TMPSC7->C7_CVEMBRE,7,2)+"/"+SUBSTR(TMPSC7->C7_CVEMBRE,5,2)+"/"+SUBSTR(TMPSC7->C7_CVEMBRE,1,4),;
		TMPSC7->C7_BLCONHE,;
		SUBSTR(TMPSC7->C7_CVCHEGA,7,2)+"/"+SUBSTR(TMPSC7->C7_CVCHEGA,5,2)+"/"+SUBSTR(TMPSC7->C7_CVCHEGA,1,4),;
		TMPSC7->C7_CVINVOI,;
		TMPSC7->C7_CVPRAZO,;
		TRANSFORM(TMPSC7->(C7_TOTAL),"@E 999,999,999.99"),;
		SUBSTR(TMPSC7->C7_CVVENCI,7,2)+"/"+SUBSTR(TMPSC7->C7_CVVENCI,5,2)+"/"+SUBSTR(TMPSC7->C7_CVVENCI,1,4) })
	dbSkip()
End

dbSelectArea("TMPSC7")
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
