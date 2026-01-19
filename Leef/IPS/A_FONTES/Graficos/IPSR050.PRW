#INCLUDE "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IPSR050  ³ Autor ³ FABIO BRIDDI          ³ Data ³ 22/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao de Recibo em Modo Grafico                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Industria Petroquimica do Sul Ltda         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         Manutencoes                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Motivo                                            ³  Data  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄ´±±
±±³ PAOLA    ³ Inclusao de pergunta para informar dados bco      ³05/04/10³±±
±±³          ³ e de pagto                                        ³        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IPSR050()

LOCAL	aPergs := {} 
LOCAL   lPrimVez := .T.
LOCAL   cPerg    := PADR("IPS050",10)
PRIVATE oPrint
PRIVATE lPrint := .F.
PRIVATE nLin   := 0
PRIVATE l1Dupl := .T.
PRIVATE oFontW := TFont():New("Wingdings",9,14,.T.,.F.,5,.T.,5,.T.,.F.)
PRIVATE aMeses := {"Janeiro","Fevereiro","Março","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}


// - Verifica se Existem as Perguntas da Rotina, Se não existirem serao criadas
//     cGpo ,cOrd,cPergunt               ,  ,  ,cVa     ,cTp,nT,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02   ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Do Prefixo ?        " ,"","","mv_ch1","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR01",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"02","Do Título ?         " ,"","","mv_ch2","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"03","Da parcela ?        " ,"","","mv_ch3","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR03",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"04","Do Tipo ?           " ,"","","mv_ch4","C",02,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR04",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"05","Até Prefixo ?       " ,"","","mv_ch5","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR05",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"06","Até Título ?        " ,"","","mv_ch6","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR06",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"07","Até parcela ?       " ,"","","mv_ch7","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR07",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"08","Até Tipo ?          " ,"","","mv_ch8","C",02,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR08",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"09","INFORMACAO ?        " ,"","","mv_ch9","C",80,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR09",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
If !Pergunte(cPerg,.T.)
	Return
Endif

//If nLastKey == 27
//	Return
//Endif

cLogo   := "LOGO_IPS.BMP"

cQuery := " SELECT E1_TIPO, E1_VALOR, E1_JUROS, E1_DESCONT, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_EMISSAO, E1_VENCTO "
cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
cQuery += " AND   E1_PREFIXO BETWEEN ('" + MV_PAR01 + "') "
cQuery += " AND                      ('" + MV_PAR05 + "') "
cQuery += " AND   E1_NUM     BETWEEN ('" + MV_PAR02 + "') "
cQuery += " AND                      ('" + MV_PAR06 + "') "
cQuery += " AND   E1_PARCELA BETWEEN ('" + MV_PAR03 + "') "
cQuery += " AND                      ('" + MV_PAR07 + "') "
cQuery += " AND   E1_TIPO    BETWEEN ('" + MV_PAR04 + "') "
cQuery += " AND                      ('" + MV_PAR08 + "') "
cQuery += " AND SE1.D_E_L_E_T_ = ''  "
cQuery += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)
TCSetField("T_SE1","E1_EMISSAO","D",8,0)
TCSetField("T_SE1","E1_VENCTO","D",8,0)

DbSelectArea("T_SE1")
DbGoTop()
If !Eof()
	Do While !EOF()
		If lPrimVez
			lPrimVez := .F.
			oPrint:=TMSPrinter():New( "Recibo" )
			oPrint:SetPortrait() // ou SetLandscape()
		EndIf
		If l1Dupl
			nLin := 0
			Impress()
			oPrint:Say  (1550,0050,"#",oFontW)
			For i := 050 to 2300 step 10
				oPrint:Line( 1600, i, 1600, i+5)
			Next i
			l1Dupl := .F.
		Else
			nLin := 1730
			Impress()
			oPrint:EndPage() // Finaliza a página
			l1Dupl := .T.
		EndIf
		DbSkip()
	EndDo
	If !l1Dupl
		oPrint:EndPage() // Finaliza a página
	EndIf
	oPrint:Preview()     // Visualiza antes de imprimir
EndIf

DbSelectArea("T_SE1")
DbCloseArea()

Return Nil

/*
*/

Static Function Impress()

//Parametros de TFont.New()
//1.Nome da Fonte (Windows)
//3.Tamanho em Pixels
//5.Bold (T/F)

Local oFont10lc:= TFont():New("Lucida Console",9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10  := TFont():New("Arial"         ,9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont12n := TFont():New("Arial"         ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont14n := TFont():New("Arial"         ,9, 14,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont24  := TFont():New("Arial"         ,9, 24,.F.,.T.,5,.T.,5,.T.,.F.)
Local oFont40  := TFont():New("Arial"         ,9, 40,.T.,.T.,5,.T.,5,.T.,.F.)

oPrint:StartPage()   // Inicia uma nova página

SA1->(DbSeek(xFilial("SA1") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA))

oPrint:StartPage()   // Inicia uma nova página

oPrint:Box  (nLin + 0050,0020,nLin + 1480,2300)
oPrint:Box  (nLin + 0290,1380,nLin + 0490,2070)
oPrint:Line (nLin + 0500,1250,nLin + 0050,1250)
oPrint:Line (nLin + 0500,0020,nLin + 0500,2300)

oPrint:SayBitmap (nLin + 0110,0030,cLogo,0410,0260)

nVlrTotal := T_SE1->E1_VALOR
cExtenso := PADR(ALLTRIM(EXTENSO(nVlrTotal)),190,"*")
oPrint:Say (nLin + 0075,1460,"RECIBO",oFont40)
oPrint:Say (nLin + 0350,1400,Transform(nVlrTotal,"@E@Z R$ 999,999.99"),oFont24)

oPrint:Say (nLin + 0100,0450,"Indústria Petroquímica do Sul Ltda "                ,oFont14n)
oPrint:Say (nLin + 0170,0550,"Óleos e Graxas Lubrificantes"                       ,oFont12n)
oPrint:Say (nLin + 0240,0650,"CNPJ: 92.678.432/0001-74"                           ,oFont10)
oPrint:Say (nLin + 0290,0450,"Av. Arno da Silva Feijó, 2777 - Distrito Industrial",oFont10)
oPrint:Say (nLin + 0340,0480,"Fone: (51) 3201-6050  Fax: (51) 3201-6100"          ,oFont10)
oPrint:Say (nLin + 0390,0725,"www.ips.ind.br"                         ,oFont10)
//oPrint:Say (nLin + 0440,0530,"petroquimica@petroquimicasul.com.br"                ,oFont10)

oPrint:Box  (nLin + 0550,0100,nLin + 0650,2200)
oPrint:Box  (nLin + 0680,0100,nLin + 0780,2200)
oPrint:Box  (nLin + 0810,0100,nLin + 0910,2200)
oPrint:Box  (nLin + 0940,0100,nLin + 1040,1500)
oPrint:Box  (nLin + 0940,1510,nLin + 1040,2200)
oPrint:Box  (nLin + 1070,0100,nLin + 1170,0795)
oPrint:Box  (nLin + 1070,0805,nLin + 1170,1500)
oPrint:Box  (nLin + 1070,1510,nLin + 1170,2200)
//oPrint:Box  (nLin + 1200,0100,nLin + 1400,1500)

oPrint:Say (nLin + 0585,0110,"Recebemos de " + AllTrim(SA1->A1_NOME) + ", os valores a seguir discriminados",oFont10lc)
oPrint:Say (nLin + 0705,0110,SUBSTR(cExtenso,001,095),oFont10lc)
oPrint:Say (nLin + 0845,0110,SUBSTR(cExtenso,096,095),oFont10lc)
oPrint:Say (nLin + 0975,0110,"Referente ao Pagamento do Título: " + T_SE1->E1_PREFIXO + " " + T_SE1->E1_NUM + If(!EMPTY(T_SE1->E1_PARCELA),"-"+T_SE1->E1_PARCELA,"  ") + "Tipo: " + T_SE1->E1_TIPO,oFont10lc)
oPrint:Say (nLin + 0975,1520,"Vencimento: " + DTOC(T_SE1->E1_VENCTO),oFont10lc)
oPrint:Say (nLin + 1105,0110,"Vlr Principal: " + Transform(nVlrTotal,"@E 99,999,999.99" ),oFont10lc)
oPrint:Say (nLin + 1105,0815,"Juros: " + Transform(T_SE1->E1_JUROS,"@E 99,999,999.99" ),oFont10lc)
oPrint:Say (nLin + 1105,1520,"Desconto: " + Transform(T_SE1->E1_DESCONT,"@E 99,999,999.99" ) ,oFont10lc)
//oPrint:Say (nLin + 1200,0110,"Informacao         : " ,oFont10lc)
oPrint:Say (nLin + 1200,1300,"Alvorada, " + Str(Day(dDataBase),2) + " de " + aMeses[Month(dDataBase)] + " de " +  Str(Year(dDataBase),4),oFont10lc)
//oPrint:Say (nLin + 1330,0110,Substr(MV_PAR09,1,40) ,oFont10lc)
//oPrint:Say (nLin + 1350,0110,Substr(MV_PAR09,40,40) ,oFont10lc)
oPrint:Say (nLin + 1350,1150,"____________________________________________",oFont12n)
oPrint:Say (nLin + 1400,1250,"Indústria Petroquímica do Sul Ltda",oFont12n)

Return Nil
