#INCLUDE "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IPSR030  ³ Autor ³ FABIO BRIDDI          ³ Data ³ 22/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao de Faturas em Modo Grafico                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Industria Petroquimica do Sul Ltda         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         Manutencoes                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Motivo                                            ³  Data  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                   ³  /  /  ³±±
±±³          ³                                                   ³        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function IPSR030()

LOCAL	aPergs := {} 
LOCAL   lPrimVez := .T.
PRIVATE aCtc := {}
PRIVATE nDesconto := 0
PRIVATE nDescAbat := 0
PRIVATE oPrint
PRIVATE lPrint := .F.
PRIVATE nLin   := 0
PRIVATE l1Dupl := .T.
PRIVATE oFontW := TFont():New("Wingdings",9,14,.T.,.F.,5,.T.,5,.T.,.F.)

Tamanho  := "M"
titulo   := "Impressao de Fatura Gráfica"
cDesc1   := "Este programa destina-se a impressao da Fatura Gráfica."
cDesc2   := ""
cDesc3   := ""
cString  := "SE1"
wnrel    := "IPSR030"
lEnd     := .F.
cPerg    := PADR("IPS030",10)
aReturn  := {"Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
nLastKey := 0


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

If !Pergunte("IPS030",.T.)
	Return
Endif

If nLastKey == 27
	Return
Endif

cLogo   := "LOGO_IPS.BMP"

*/

cQuery := " SELECT E1_TIPO, E1_VALOR, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_EMISSAO, E1_VENCTO "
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
			oPrint:=TMSPrinter():New( "Duplicata" )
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
		DbSelectArea("T_SE1")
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

Local oFont8   := TFont():New("Arial"         ,9,  8,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10lc:= TFont():New("Lucida Console",9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10  := TFont():New("Arial"         ,9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont12n := TFont():New("Arial"         ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont14n := TFont():New("Arial"         ,9, 14,.T.,.F.,5,.T.,5,.T.,.F.)

oPrint:StartPage()   // Inicia uma nova página

SA1->(DbSeek(xFilial("SA1") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA))

oPrint:StartPage()   // Inicia uma nova página

oPrint:Box  (nLin + 0050,0020,nLin + 1480,2300)
oPrint:Line (nLin + 0500,1250,nLin + 0050,1250)
oPrint:Line (nLin + 0500,0020,nLin + 0500,2300)

oPrint:Line (nLin + 0530,0250,nLin + 1390,0250)

oPrint:SayBitmap (nLin + 0110,0030,cLogo,0410,0260)

oPrint:Say (nLin + 0100,0450,"Indústria Petroquímica do Sul Ltda "      ,oFont14n)
oPrint:Say (nLin + 0170,0550,"Óleos e Graxas Lubrificantes"             ,oFont12n)
oPrint:Say (nLin + 0240,0480,"Fone: (51) 3201-6050  Fax: (51) 3201-6100",oFont10)
oPrint:Say (nLin + 0310,0700,"Caixa postal: 69"                         ,oFont10)
oPrint:Say (nLin + 0370,0710,"www.ips.ind.br"               ,oFont10)
//oPrint:Say (nLin + 0430,0530,"petroquimica@petroquimicasul.com.br"      ,oFont10)

oPrint:Say (nLin + 0100,1270,"E M I T E N T E :",oFont8)
oPrint:Say (nLin + 0096,1510,SM0->M0_NOMECOM,oFont10)
oPrint:Say (nLin + 0150,1270,"E N D E R E Ç O :",oFont8)
oPrint:Say (nLin + 0146,1510,ALLTRIM(SM0->M0_ENDCOB) + IF(!EMPTY(SM0->M0_COMPCOB)," - "+SM0->M0_COMPCOB,""),oFont10)
oPrint:Say (nLin + 0200,1270,"T E L E F O N E :",oFont8)
oPrint:Say (nLin + 0196,1510,SM0->M0_TEL,oFont10)
oPrint:Say (nLin + 0250,1270,"M U N I C I P I O :",oFont8)
oPrint:Say (nLin + 0246,1510,ALLTRIM(SM0->M0_CIDCOB) + "  -  " + SM0->M0_ESTCOB,oFont10)
oPrint:Say (nLin + 0300,1270,"INSCR. C.N.P.J. :",oFont8)
oPrint:Say (nLin + 0296,1510,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99" ),oFont10)
oPrint:Say (nLin + 0350,1270,"INSC. ESTADUAL:",oFont8)
oPrint:Say (nLin + 0346,1525,SM0->M0_INSC,oFont10)
oPrint:Say (nLin + 0450,1270,"DATA DA EMISSÃO.:",oFont8)
oPrint:Say (nLin + 0446,1555,DTOC(T_SE1->E1_EMISSAO),oFont10)

oPrint:Box  (nLin + 0530,1810,nLin + 0890,2280)
oPrint:Say (nLin + 0540,1830,"Para uso da Instituição Financeira",oFont8)

oPrint:Box  (nLin + 0530,0310,nLin + 0780,1790)
oPrint:Line (nLin + 0575,0680,nLin + 0575,1420)
oPrint:Line (nLin + 0620,0310,nLin + 0620,1790)

oPrint:Line (nLin + 0530,0680,nLin + 0780,0680)
oPrint:Line (nLin + 0530,1050,nLin + 0780,1050)
oPrint:Line (nLin + 0530,1420,nLin + 0780,1420)

oPrint:Say (nLin + 0565,0400,"Fatura Nº",oFont8)
oPrint:Say (nLin + 0535,0765,"Fatura/Duplicata",oFont8)
oPrint:Say (nLin + 0580,0790,"Valor R$",oFont8)
oPrint:Say (nLin + 0535,1140,"Duplicata",oFont8)
oPrint:Say (nLin + 0580,1120,"Nº de Ordem",oFont8)
oPrint:Say (nLin + 0565,1500,"Vencimento",oFont8)

nVlrTotal := T_SE1->E1_VALOR
oPrint:Say (nLin + 0700,0311,PADC(T_SE1->E1_NUM,17," "),oFont10lc)
oPrint:Say (nLin + 0700,0685,PADC(AllTrim(Transform(nVlrTotal,"@E 99,999,999.99" )),15," "),oFont10lc)
oPrint:Say (nLin + 0700,1095,PADC(T_SE1->E1_NUM,17," "),oFont10lc)
oPrint:Say (nLin + 0700,1435,PADC(DTOC(T_SE1->E1_VENCTO),17," "),oFont10lc)

oPrint:Say (nLin + 0800,0310,"Desconto de:"        ,oFont8)
oPrint:Say (nLin + 0800,1080,"Para pagamento até:" ,oFont8)
oPrint:Say (nLin + 0850,0310,"Condições Especiais:",oFont8)

oPrint:Box  (nLin + 0900,0310,nLin + 1390,2280)
oPrint:Line (nLin + 1200,0310,nLin + 1200,2280)
oPrint:Line (nLin + 1200,0595,nLin + 1390,0595)

cEndCobr := IF (!EMPTY(SA1->A1_ENDCOB) ,      ALLTRIM(SA1->A1_ENDCOB) ,"")+;
			IF (!EMPTY(SA1->A1_BAIRROC)," - "+ALLTRIM(SA1->A1_BAIRROC),"")+;
			IF (!EMPTY(SA1->A1_MUNC)   ," - "+ALLTRIM(SA1->A1_MUNC)   ,+" - "+ALLTRIM(SA1->A1_MUN))+;
			IF (!EMPTY(SA1->A1_ESTC)   ," - "+ALLTRIM(SA1->A1_ESTC)   , " - "+ALLTRIM(SA1->A1_EST))
			IF (!EMPTY(SA1->A1_CEPC)   ," - "+TRANSFORM( SA1->A1_CEPC ,"@R 99999-999" ),"")

oPrint:Say (nLin + 0950,0325,"NOME DO CLIENTE:"                                          ,oFont8)
oPrint:Say (nLin + 0945,0610,AllTrim(SA1->A1_NOME) + " (" + SA1->A1_COD + "-" + SA1->A1_LOJA + ")",oFont10)
oPrint:Say (nLin + 1000,0325,"E N D E R E Ç O:"                                          ,oFont8)
oPrint:Say (nLin + 0995,0610,SA1->A1_END                                                 ,oFont10)
oPrint:Say (nLin + 1050,0325,"M U N I C Í P I O:"                                        ,oFont8)
oPrint:Say (nLin + 1045,0610,SA1->A1_MUN                                                 ,oFont10)
oPrint:Say (nLin + 1050,1700,"ESTADO:"                                                   ,oFont8)
oPrint:Say (nLin + 1045,1835,SA1->A1_EST                                                 ,oFont10)
oPrint:Say (nLin + 1100,0325,"PRAÇA PAGAMENTO:"                                          ,oFont8)
oPrint:Say (nLin + 1095,0630,cEndCobr                                                    ,oFont8)
oPrint:Say (nLin + 1150,0325,"INSC. C.N.P.J. Nº:"                                        ,oFont8)
oPrint:Say (nLin + 1145,0610,Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")              ,oFont10)
oPrint:Say (nLin + 1150,1500,"INSCRIÇÃO ESTADUAL:"                                       ,oFont8)
oPrint:Say (nLin + 1145,1835,SA1->A1_INSCR                                               ,oFont10)

cExtenso := PADR(ALLTRIM(EXTENSO(nVlrTotal)),228,"*")

oPrint:Say (nLin + 1225,0370,"VALOR",oFont12n)
oPrint:Say (nLin + 1230,0605,SUBSTR(cExtenso,001,076),oFont10lc)
oPrint:Say (nLin + 1280,0605,SUBSTR(cExtenso,077,076),oFont10lc)
oPrint:Say (nLin + 1330,0605,SUBSTR(cExtenso,153,076),oFont10lc)
oPrint:Say (nLin + 1275,0395,"POR",oFont12n)
oPrint:Say (nLin + 1325,0350,"EXTENSO",oFont12n)

oPrint:Say (nLin + 1408,0325,"Reconheço(ecemos) a exatidão desta DUPLICATA DE VENDA MERCANTIL, na importância acima que pagarei(emos) à",oFont8)
oPrint:Say (nLin + 1439,0325,"INDÚSTRIA PETROQUÍMICA DO SUL LTDA., ou a sua ordem de vencimento acima indicada.",oFont8)

Return Nil
