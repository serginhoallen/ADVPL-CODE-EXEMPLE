#INCLUDE "Protheus.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ IPSR040  ³ Autor ³ FABIO BRIDDI          ³ Data ³ 22/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Nota de Debito Cliente                                     ³±±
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

User Function IPSR040()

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
titulo   := "Impressao de Nota de Debito"
cDesc1   := "Este programa destina-se a impressao da Fatura Gráfica."
cDesc2   := ""
cDesc3   := ""
cString  := "SE1"
wnrel    := "IPSR040"
lEnd     := .F.
cPerg    := PADR("IPS040",10)
aReturn  := {"Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
nLastKey := 0


// - Verifica se Existem as Perguntas da Rotina, Se não existirem serao criadas
//     cGpo ,cOrd,cPergunt               ,  ,  ,cVa     ,cTp,nT,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02   ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Do Prefixo ?        " ,"","","mv_ch1","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR01",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"02","Do Título ?         " ,"","","mv_ch2","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"03","Da parcela ?        " ,"","","mv_ch3","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR03",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"04","Até Prefixo ?       " ,"","","mv_ch4","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR04",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"05","Até Título ?        " ,"","","mv_ch5","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR05",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"06","Até parcela ?       " ,"","","mv_ch6","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR06",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"07","Banco Pagamento ?   " ,"","","mv_ch7","C",03,00,00,"G" ,""  ,"SA6",""     ,""   ,"MV_PAR07",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"08","Agencia ?           " ,"","","mv_ch8","C",05,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR08",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"09","Conta ?             " ,"","","mv_ch9","C",10,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR09",""    ,""      ,""      ,""    ,""       ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")

If !Pergunte("IPS040",.T.)
	Return
Endif

DbSelectArea("SA6")
DbSetOrder(1)
If !DbSeek(xFilial("SA6")+MV_PAR07+MV_PAR08+MV_PAR09)
	Alert("Banco Para Pagamento Não Cadastrado!")
	Return
EndIf

cLogo   := "LOGO_IPS.BMP"

cQuery := " SELECT E1_TIPO, E1_VALOR, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_CLIENTE, E1_LOJA, E1_EMISSAO, E1_VENCTO "
cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
cQuery += " AND   E1_PREFIXO BETWEEN ('" + MV_PAR01 + "') "
cQuery += " AND                      ('" + MV_PAR04 + "') "
cQuery += " AND   E1_NUM     BETWEEN ('" + MV_PAR02 + "') "
cQuery += " AND                      ('" + MV_PAR05 + "') "
cQuery += " AND   E1_PARCELA BETWEEN ('" + MV_PAR03 + "') "
cQuery += " AND                      ('" + MV_PAR06 + "') "
cQuery += " AND   E1_TIPO    =       ('NDC') "
cQuery += " AND SE1.D_E_L_E_T_ = ''  "
cQuery += " ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)
TCSetField("T_SE1","E1_EMISSAO","D",8,0)
TCSetField("T_SE1","E1_VENCTO","D",8,0)

oPrint:=TMSPrinter():New( "Nota de Debito" )

DbSelectArea("T_SE1")
DbGoTop()
If !Eof()
	Do While !EOF()
		If lPrimVez
			lPrimVez := .F.
			oPrint:SetPortrait() // ou SetLandscape()
		EndIf
		If l1Dupl
			nLin := 0
			Impress()
			oPrint:Say  (1550,0050,"#",oFontW)
			For i := 050 to 2300 step 10
				oPrint:Line( 1600, i, 1600, i+5)
			Next i
			l1Dupl := .T.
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
	oPrint:Preview() // Visualiza antes de imprimir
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
Local oFont10c := TFont():New("Courier New"   ,9, 10,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont12c := TFont():New("Courier New"   ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont10lc:= TFont():New("Lucida Console",9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10  := TFont():New("Arial"         ,9, 10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10n := TFont():New("Arial"         ,9, 10,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont12n := TFont():New("Arial"         ,9, 12,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont21  := TFont():New("Arial"         ,9, 21,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont14n := TFont():New("Arial"         ,9, 14,.T.,.F.,5,.T.,5,.T.,.F.)

oPrint:StartPage()   // Inicia uma nova página

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA))

If !Empty(SA1->A1_VEND)
	SA3->(DbSetOrder(1))
	If SA3->(DbSeek(xFilial("SA3") + SA1->A1_VEND))
		cCodVendedor := SA3->A3_COD
		cVendedor := SA3->A3_NOME
	Else
		cCodVendedor := ""
		cVendedor := "Sem Representante"
	EndIf
Else
	cCodVendedor := ""
	cVendedor := "Sem Representante"
EndIf

SE1->(DbSetOrder(1))
SE1->(DbSeek(xFilial("SE1")+T_SE1->E1_PREFIXO+T_SE1->E1_NUM+T_SE1->E1_PARCELA+"NF "))

oPrint:StartPage()   // Inicia uma nova página

oPrint:Box  (nLin + 0050,0020,nLin + 1480,2300) // Box Geral
oPrint:Line (nLin + 0500,1250,nLin + 0050,1250) // Linha Horizontal
oPrint:Line (nLin + 0500,0020,nLin + 0500,2300) // Linha Vertical

oPrint:Line (nLin + 0310,1250,nLin + 0310,2300) // Linha Horizontal
oPrint:Line (nLin + 0410,1250,nLin + 0410,2300) // Linha Horizontal

oPrint:SayBitmap (nLin + 0110,0030,cLogo,0410,0260)

oPrint:Say (nLin + 0100,0450,"Indústria Petroquímica do Sul Ltda "                ,oFont14n)
oPrint:Say (nLin + 0170,0550,"Óleos e Graxas Lubrificantes"                       ,oFont12n)
oPrint:Say (nLin + 0240,0650,"CNPJ: 92.678.432/0001-74"                           ,oFont10)
oPrint:Say (nLin + 0290,0450,"Av. Arno da Silva Feijó, 2777 - Distrito Industrial",oFont10)
oPrint:Say (nLin + 0340,0480,"Fone: (51) 3201-6050  Fax: (51) 3201-6100"          ,oFont10)
oPrint:Say (nLin + 0390,0725,"www.ips.ind.br"                         ,oFont10)
//oPrint:Say (nLin + 0440,0530,"petroquimica@petroquimicasul.com.br"                ,oFont10)

oPrint:Say (nLin + 0100,1270,"N° Nota de Débito: "   ,oFont12n)
oPrint:Say (nLin + 0160,1270,"Data de Emissão: "     ,oFont12n)
oPrint:Say (nLin + 0220,1270,"Representante: "       ,oFont12n)
oPrint:Say (nLin + 0340,1270,"Valor Nota de Débito: ",oFont12n)
oPrint:Say (nLin + 0440,1270,"Vencimento:"           ,oFont12n)

nVlrTotal := T_SE1->E1_VALOR

oPrint:Say (nLin + 0100,1800,+ T_SE1->E1_PREFIXO + " " + T_SE1->E1_NUM + " " +T_SE1->E1_PARCELA,oFont12c)
oPrint:Say (nLin + 0160,1800,DTOC(T_SE1->E1_EMISSAO)                 ,oFont12c)
If Empty(cCodVendedor)
	oPrint:Say (nLin + 0225,1600,cVendedor,oFont10c)
Else
	oPrint:Say (nLin + 0220,1600,cCodVendedor,oFont10c)
	oPrint:Say (nLin + 0250,1600,cVendedor,oFont10c)
EndIf
oPrint:Say (nLin + 0340,1800,Transform(nVlrTotal,"@E 99,999,999.99" ),oFont12c)
oPrint:Say (nLin + 0440,1800,DTOC(T_SE1->E1_VENCTO)                  ,oFont12c)

//oPrint:Box  (nLin + 0050,0020,nLin + 1480,2300) // Box Geral

oPrint:Box  (nLin + 0530,0040,nLin + 0670,2280) // Box Obs
oPrint:Box  (nLin + 0700,0040,nLin + 1000,2280) // Box Sacado
oPrint:Box  (nLin + 1030,0040,nLin + 1190,2280) // Box Extenso
oPrint:Line (nLin + 1030,0380,nLin + 1190,0380) // Linha Vertical
oPrint:Box  (nLin + 1220,0040,nLin + 1450,2280) // Box Texto e Dados Duplicata
oPrint:Line (nLin + 1320,0040,nLin + 1320,2280) // Linha Horizontal


oPrint:Say (nLin + 0560,0100,"Obs.: " ,oFont10)
oPrint:Say (nLin + 0560,0190,"Pague-se diretamente por depósito no " + AllTrim(SA6->A6_NOME),oFont10)
oPrint:Say (nLin + 0610,0190,"Agência: " + Left(SA6->A6_AGENCIA,Len(AllTrim(SA6->A6_AGENCIA))-1) + "-" + Right(AllTrim(SA6->A6_AGENCIA),1) + "    Conta: " + AllTrim(SA6->A6_NUMCON) + "-" + SA6->A6_DIGCTA,oFont10)

cEndCobr := IF (!EMPTY(SA1->A1_ENDCOB) ,      ALLTRIM(SA1->A1_ENDCOB) ,"")+;
			IF (!EMPTY(SA1->A1_BAIRROC)," - "+ALLTRIM(SA1->A1_BAIRROC),"")+;
			IF (!EMPTY(SA1->A1_MUNC)   ," - "+ALLTRIM(SA1->A1_MUNC)   ,+" - "+ALLTRIM(SA1->A1_MUN))+;
			IF (!EMPTY(SA1->A1_ESTC)   ," - "+ALLTRIM(SA1->A1_ESTC)   , " - "+ALLTRIM(SA1->A1_EST))
			IF (!EMPTY(SA1->A1_CEPC)   ," - "+TRANSFORM( SA1->A1_CEPC ,"@R 99999-999" ),"")

oPrint:Say (nLin + 0750,0100,"NOME DO CLIENTE:"                                          ,oFont8)
oPrint:Say (nLin + 0745,0410,AllTrim(SA1->A1_NOME) + " (" + SA1->A1_COD + "-" + SA1->A1_LOJA + ")",oFont10)
oPrint:Say (nLin + 0800,0100,"E N D E R E Ç O:"                                          ,oFont8)
oPrint:Say (nLin + 0795,0410,SA1->A1_END                                                 ,oFont10)
oPrint:Say (nLin + 0850,0100,"M U N I C Í P I O:"                                        ,oFont8)
oPrint:Say (nLin + 0845,0410,SA1->A1_MUN                                                 ,oFont10)
oPrint:Say (nLin + 0850,1700,"ESTADO:"                                                   ,oFont8)
oPrint:Say (nLin + 0845,1835,SA1->A1_EST                                                 ,oFont10)
oPrint:Say (nLin + 0900,0100,"PRAÇA PAGAMENTO:"                                          ,oFont8)
oPrint:Say (nLin + 0895,0430,cEndCobr                                                    ,oFont10)
oPrint:Say (nLin + 0950,0100,"INSC. C.N.P.J. Nº:"                                        ,oFont8)
oPrint:Say (nLin + 0945,0410,Transform(SA1->A1_CGC,"@R 99.999.999/9999-99")              ,oFont10)
oPrint:Say (nLin + 0950,1500,"INSCRIÇÃO ESTADUAL:"                                       ,oFont8)
oPrint:Say (nLin + 0945,1835,SA1->A1_INSCR                                               ,oFont10)

cExtenso := PADR(ALLTRIM(EXTENSO(nVlrTotal)),228,"*")

oPrint:Say (nLin + 1040,0120,"VALOR",oFont12n)
oPrint:Say (nLin + 1090,0145,"POR",oFont12n)
oPrint:Say (nLin + 1140,0100,"EXTENSO",oFont12n)

oPrint:Say (nLin + 1050,0410,SUBSTR(cExtenso,001,076),oFont10lc)
oPrint:Say (nLin + 1100,0410,SUBSTR(cExtenso,077,076),oFont10lc)
oPrint:Say (nLin + 1150,0410,SUBSTR(cExtenso,153,076),oFont10lc)

oPrint:Say (nLin + 1235,0100,"Impotância devida INDÚSTRIA PETROQUÍMICA DO SUL LTDA, referente a juros impagos e despesas bancárias a ela debitadas",oFont10)
oPrint:Say (nLin + 1265,0100,"por ocasião do pagamento em CARTÓRIO da duplicata abaixo:",oFont10)

oPrint:Say (nLin + 1335,0100,"N° Duplicata: "             ,oFont10n)
oPrint:Say (nLin + 1370,0100,"Valor R$: "                 ,oFont10n)
oPrint:Say (nLin + 1405,0100,"Data Pagamento no Cartório: ",oFont10n)

oPrint:Say (nLin + 1335,0600,SE1->E1_PREFIXO + " " + SE1->E1_NUM + " " + SE1->E1_PARCELA + SE1->E1_TIPO,oFont10c)
oPrint:Say (nLin + 1370,0600,Transform(SE1->E1_VALOR,"@E 99,999,999.99" ),oFont10c)
oPrint:Say (nLin + 1405,0600,DTOC(SE1->E1_BAIXA)                  ,oFont10c)

Return Nil
