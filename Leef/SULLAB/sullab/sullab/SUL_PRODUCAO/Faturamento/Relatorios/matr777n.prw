#INCLUDE "MATR777.ch" 
#INCLUDE "FIVEWIN.Ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR777  ³ Autor ³ Flavio Luiz Vicco     ³ Data ³ 30.06.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pick-List (Expedicao)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MATR777(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                 - 
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MATR777N()
Local aSC5     := SC5->(getArea())
Local aSC6     := SC6->(getArea())
PRIVATE _NomeImp   := "Tela"
PRIVATE lSaida := .T.
Private cPerg   := "MTR777    "
PRIVATE cDescLogo		:= ""
PRIVATE cGrpCompany	:= ""
PRIVATE cCodEmpGrp	:= ""
PRIVATE cUnitGrp		:= ""
PRIVATE cFilGrp		:= ""
PRIVATE lMv_Logod     := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )
PRIVATE cLogo      	:= FisxLogo("1")
PRIVATE cLogoD	    := ""
PRIVATE nLastKey,nVolume := 0
PRIVATE aLinha   := {}
PRIVATE li       := 0
PRIVATE limite   := 80
PRIVATE m_pag    := 1
PRIVATE _PrgChm  := FunName() 
Private cUsrAux := ""
Private cPswAux := ""
Private cabec1  := "Codigo          Desc. do Material                                         Qtd  Amz  Endereco    Lote/N.Ser       Validade     Unitario     SubTotal"
PRIVATE cTitulo := "Impressão do Pedido de Vendas"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
PRIVATE oBrush1  := NIL 
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais
PRIVATE wPEDIDO   := ""
PRIVATE wTRANSP   := ""
PRIVATE wVEND     := ""
PRIVATE wCOND     := ""
PRIVATE wCLIENTE  := ""
PRIVATE wDATA     := ""
PRIVATE WOBS_NOT:=WOBS_NOT1:=WOBS_NOT2:=WOBS_NOT3:=""
PRIVATE WOBS_INT:=WOBS_INT1:=WOBS_INT2:=WOBS_INT3:=""
PRIVATE wSaldoPed := 0
PRIVATE _pPedidoAtual := ""
DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,20 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Times New Roman" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD
oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
oBrush1  := TBrush():New( , RGB(222,222,222) )  

Do While lSaida
	mv_par01 := ""
	mv_par02 := ""
	mv_par03 := 3
	&("pergunte(cPerg,.f.)")

	if _PrgChm = "MATA455"
		mv_par01 := SC9->C9_PEDIDO
		mv_par02 := SC9->C9_PEDIDO
	elseIf _PrgChm = "MATA410"
		mv_par01 := SC5->C5_NUM
		mv_par02 := SC5->C5_NUM
	endif
	nLastKey  := IIf(LastKey() == 27,27,nLastKey)

	If nLastKey == 27
		lSaida :=.F.
		Return
	Endif

	_NomeImp := "Tela"
	cPerg   := "MTR777    "
	nLastKey := 0
	aLinha   := {}
	nVolume  := 0
	li       := 0
	limite   := 80
	lRodape  := .F.
	m_pag    := 1
	cUsrAux := ""
	cPswAux := ""

	if _PrgChm $ "MATA455/MATA410"
	else
		if !&("pergunte(cPerg,.T.)")
			lSaida :=.F.
			loop
		endif
	endif

	If nLastKey == 27 .or. lastkey()=27
		lSaida :=.F.
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                      ³
	//³ mv_par01  De Pedido                                       ³
	//³ mv_par02  Ate Pedido                                      ³
	//³ mv_par03  Imprime pedidos ? 1 - Estoque                   ³
	//³                             2 - Credito                   ³
	//³                             3 - Estoque/Credito           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_pPedidoAtual:=mv_par01
	while	val(_pPedidoAtual)<= val(mv_par02)
	    if retcodusr()<>'000264'   // pm
		   if !Testa_ped(_pPedidoAtual)
			   _pPedidoAtual:=strzero(val(_pPedidoAtual)+1,6)
		      loop
      	   endif   
		endif	 

	if _PrgChm $ "MATA455/MATA410"
	else
		DEFINE MSDIALOG oDlg FROM 264,182 TO 450,613 TITLE "Informar Volume" OF oDlg PIXEL
		@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL
		@ 015,017 SAY "Volumes do Pedido :"+_pPedidoAtual	  OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
		@ 030,017 SAY "Numero de Volumes "	              OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
		@ 045,017 MSGET nVolume PICTURE "@E 999" OF oDlg PIXEL SIZE 100,010
		@ 049,167 BUTTON "O&k"  SIZE 036,012 ACTION oDlg:End() OF oDlg PIXEL
		ACTIVATE MSDIALOG oDlg CENTERED
	endif
	oPrn := TMSPrinter():New(cTitulo)
	oPrn:setPaperSize(9)
	If oPrn:Setup()
		oPrn:SetPortrait() //SetPortrait() //SetLansCape()
		oPrn:StartPage()
		SPImprimir(_pPedidoAtual)
		oPrn:EndPage()
		oPrn:End()
		oPrn:Preview()
		_NomeImp := oPrn:PrinterName()     //GetPrtSelected()
		if len(alltrim(_NomeImp))=0
			_NomeImp := "Tela"
		endif
		// oPrint:IsPrinterActive()
		// oPrint:PrinterName()   
		
		if retcodusr()<>'000264'   // pm
		   aArea := GetArea()
      	   DbSelectArea("SZ4")
		   RecLock("SZ4",.T.)
   		   SZ4->Z4_FILIAL := xFilial("SZ4")
		   SZ4->Z4_USUARIO := &("UsrRetName( RetCodUsr ())")
		   SZ4->Z4_DATA := date()
		   SZ4->Z4_HORA := time()
		   SZ4->Z4_PEDIDO := _pPedidoAtual
		   SZ4->Z4_IMPRESS :=  _NomeImp
		   MsUnlock()
		   RestArea(aArea)
		endif   
		_pPedidoAtual:=strzero(val(_pPedidoAtual)+1,6)
	else
		oPrn:cancel()
		FreeObj(oPrn)
		exit	
	endIf
	Enddo
	if 	_PrgChm  $ "MATA455/MATA410"
		lSaida := .F.
	endif
EndDo

RestArea(aSC5)
RestArea(aSC6)

if 	_PrgChm  == "MATA410"
	getDRefresh()
endIf

Return .T.


STATIC FUNCTION SPImprimir(_pPedidoAtual)
SPIMPRESSAO(_pPedidoAtual)
Ms_Flush()
Return

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pelkote                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION SPIMPRESSAO(_wPedido)
Local lUsaLocal  := (SuperGetMV("MV_LOCALIZ") == "S")
Local cbtxt      := SPACE(10)
Local cbcont	 := 0
Local lQuery     := .F.
Local lRet       := .F.
Local cEndereco  := ""
Local nQtde      := 0
Local nItemPed   := 0
Local cAliasNew  := "SC9"
Local cName      := ""
Local nX,kk         := 0
Local ODIGITO 	 := ""
Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
Local cNamUser := UsrRetName( cCodUser )//Retorna o nome do usuario 
Local aSC5     := SC5->(getArea())
Local aSC6     := SC6->(getArea())

lUsaLocal  := (SuperGetMV("MV_LOCALIZ") == "S")
cbtxt      := SPACE(10)  
_NomeImp := GetPrtSelected()
cbcont	 := 0
lQuery     := .F.
lRet       := .F.
cEndereco  := ""
nQtde      := 0
cAliasNew  := "SC9"
cName      := ""
nX         := 0
// "Codigo          Desc. do Material              UM Quantidade  Amz Endereco       Lote      SubLote  Dat.de Validade Potencia"
//            1         2         3         4         5         6         7         8         9        10        11        12        13
//  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cAliasNew:= GetNextAlias()
lQuery := .T.
cQuery := "SELECT SC9.R_E_C_N_O_ SC9REC,SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_CLIENTE,SC9.C9_LOJA,SC9.C9_PRODUTO,SC9.C9_LOTECTL,SC9.C9_NUMLOTE,SC9.C9_DTVALID,SC9.C9_LOCAL,"
cQuery += "SC9.C9_NFISCAL,SC9.C9_QTDLIB,SC9.C9_ITEM,C9_PRCVEN, "
cQuery += "SC9.C9_POTENCI"
If lUsaLocal
	cQuery += ",SDC.DC_LOCALIZ,SDC.DC_QUANT,SDC.DC_QTDORIG,SDC.DC_SEQ,SDC.DC_NUMSERI"
EndIf
cQuery += " FROM "
cQuery += RetSqlName("SC9") + " SC9 "
If lUsaLocal
	cQuery += "LEFT JOIN "+RetSqlName("SDC") + " SDC "
	cQuery += "ON SDC.DC_PEDIDO=SC9.C9_PEDIDO AND SDC.DC_ITEM=SC9.C9_ITEM AND SDC.DC_SEQ=SC9.C9_SEQUEN AND SDC.D_E_L_E_T_ = ' '"
EndIf
cQuery += "WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
cQuery += " AND  SC9.C9_PEDIDO = '"+_wPedido+"'"
//cQuery += " AND  SC9.C9_PEDIDO <= '"+mv_par02+"'"
cQuery += " AND SC9.C9_BLEST  = '  '"
cQuery += " AND SC9.C9_BLCRED = '  '"
cQuery += " AND SC9.D_E_L_E_T_ = ' '"
cQuery += "ORDER BY SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_CLIENTE,SC9.C9_LOJA,SC9.C9_PRODUTO,SC9.C9_LOTECTL,SC9.C9_NUMLOTE,SC9.C9_DTVALID"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)

// For nX := 1 To Len(aStruSC9)
// 	If aStruSC9[nX][2] <> "C" .and.  FieldPos(aStruSC9[nX][1]) > 0
// 		TcSetField(cAliasNew,aStruSC9[nX][1],aStruSC9[nX][2],aStruSC9[nX][3],aStruSC9[nX][4])
// 	EndIf
// Next nX

cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno
cPercICMS := GetMv("MV_ESTICM")

////////////////////////////////////////////////////////////
//  CABEÇALHO DO PEDIDO 
////////////////////////////////////////////////////////////

wPEDIDO := transform((cAliasNew)->C9_PEDIDO,"@!")
XSALDO  := 0
XTOTPED := 0
lSAIC6  := .F.
SC5->(dbSeek(xFilial("SC5")+(cAliasNew)->C9_PEDIDO))
if retcodusr()<>'000264'   // pm
   RECLOCK("SC5",.F.)
   SC5->C5_VOLUME1= nVolume
   MSUNLOCK()
endif   
SA1->(dbSeek(xFilial("SA1")+SC5->C5_CLIENTE))
SA4->(dbSeek(xFilial("SA4")+SC5->C5_TRANSP))
SA3->(dbSeek(xFilial("SA3")+SC5->C5_VEND1))
SE4->(dbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
c5filial:=left(sc5->c5_filial,2)
if c5filial$"01/03/04"  // Sullab/Diex/Genetica
   wDATA     := "DATA ENT : " + dtoc(SC5->C5_FECENT) +"   DATA PD : " + dtoc(SC5->C5_EMISSAO) 
else       
   wDATA     := space(21)+"   DATA PD : " + dtoc(SC5->C5_EMISSAO) 
endif   
wTRANSP   := "TRANSP. : " + SC5->C5_TRANSP  + " " + Alltrim(SA4->A4_NOME) + " - TEL: "+OemToAnsi(SA4->A4_TEL)
wVEND     := "VENDEDOR: " + SC5->C5_VEND1 + " " + SA3->A3_NOME  
wCOND     := "C.PAGTO : " + SE4->E4_CODIGO + " " + SE4->E4_DESCRI 
wCLIENTE  := "CLIENTE : " + SA1->A1_COD + " " + alltrim(SA1->A1_NREDUZ)+ " CID: " + alltrim(SA1->A1_MUN) + " / " +SA1->A1_EST
SC6->(dbSetOrder(1))
SC6->(dbGoTop())
SC6->(dbSeek(xFilial("SC6")+wPEDIDO))
While SC6->(!Eof()) .and. !(lSAIC6)
	If SC6->C6_NUM<>wPEDIDO
		SC6->(dbSkip())
		lSAIC6 := .T.
		Loop
	EndIf
	if SC6->C6_BLQ="R"
		SC6->(dbSkip())
		Loop
	EndIf
	XSALDO:=XSALDO + (SC6->C6_PRCVEN *  (SC6->C6_QTDVEN - SC6->C6_QTDENT))
	XTOTPED:=XTOTPED + ( SC6->C6_PRCVEN *  SC6->C6_QTDVEN) 
	SC6->(dbSkip())
EndDo
wDATA     := wDATA + "  TOTAL PEDIDO R$ " + transform(XTOTPED,"@E 999,999.99") + "    ** SALDO ** " + transform(XSALDO,"@E 999,999.99") 
WOBS_INX:=SC5->C5_OBSINT
WOBS_INT:=WOBS_INT1:=WOBS_INT2:=WOBS_INT3:=""
for kk:=1 to len(WOBS_INX)
	ODIGITO:=subs(WOBS_INX,kk,1)
	if asc(ODIGITO)=141 .or. asc(ODIGITO)=13 .or. asc(ODIGITO)=10
	else
	   WOBS_INT:=WOBS_INT+ODIGITO
	endif
next kk
XTAMOBS:=LEN(WOBS_INT)
if XTAMOBS<=130
   WOBS_INT1:=WOBS_INT
else
   WOBS_INT1:=left(WOBS_INT,130)
   WOBS_INT2:=subs(WOBS_INT,131,130)
   WOBS_INT3:=subs(WOBS_INT,261,130)
endif
WOBS_INX:=SC5->C5_MENNOTA
WOBS_NOT:=WOBS_NOT1:=WOBS_NOT2:=WOBS_NOT3:=""
for kk:=1 to len(WOBS_INX)
	ODIGITO:=subs(WOBS_INX,kk,1)
	if asc(ODIGITO)=141 .or. asc(ODIGITO)=13 .or. asc(ODIGITO)=10
	else                                    
	   WOBS_NOT:=WOBS_NOT+ODIGITO
	endif
next kk
XTAMOBS:=LEN(WOBS_NOT)
if XTAMOBS<=130
   WOBS_NOT1:=WOBS_NOT
   li++
else
   WOBS_NOT1:=left(WOBS_NOT,130)
   WOBS_NOT2:=subs(WOBS_NOT,131,130)
   WOBS_NOT3:=subs(WOBS_NOT,261,130)
endif
oPrn:StartPage()
////////////////////////////////
// IMPRESSAO CABECALHO
/////////////////////////////////    
M777KBC()
(cAliasNew)->(dbGoTop())
nSubTot := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nPesoItem := nTotalItem := nTotalNota := 0
wSaldoPed := 0
nLin    :=0930
wZEBRA  := .T.
nItemPed := 0
While (cAliasNew)->(!Eof())
	//	If!Empty(cFilterUser) .AND. !(&cFilterUser)
	//		dbSelectArea(cAliasNew)
	//		dbSkip()
	//		Loop
	//	EndIf
	if nLin > 3000
		M777ROD()
		oPrn:EndPage()
		oPrn:StartPage()
		M777KBC()
		nLin    :=0930
		wZEBRA  := .T.
	endif
	If lUsaLocal
		cEndereco := (cAliasNew)->DC_LOCALIZ
		nQtde     := Iif((cAliasNew)->DC_QUANT>0,(cAliasNew)->DC_QUANT,(cAliasNew)->C9_QTDLIB)
	Else
		cEndereco := ""
		nQtde     := (cAliasNew)->C9_QTDLIB
	EndIf
	SB1->(dbSeek(xFilial("SB1")+(cAliasNew)->C9_PRODUTO))
	SC6->(dbSetOrder(2))
	SC6->(dbGotop())
    SC6->(dbSeek(xFilial("SC6")+(cAliasNew)->C9_PRODUTO+(cAliasNew)->C9_PEDIDO+(cAliasNew)->C9_ITEM))
	cFabricante:=Posicione("SB1",1,xFilial("SB1")+(cAliasNew)->C9_PRODUTO,"B1_GRUPO")
	nIPI      := Posicione("SF4",1,xFilial("SF4")+SC6->C6_TES,"F4_IPI")
	nICMS     := Posicione("SF4",1,xFilial("SF4")+SC6->C6_TES,"F4_ICM")
	nPesoItem := Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_PESO")
	nPercIPI  := Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_IPI")
	cClassific:= Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_POSIPI")
	// nPercICMS := Iif(Empty(nPercICMS),Posicione("SB1",1,xFilial("SB1")+SC6->C6_PRODUTO,"B1_PICM"),nPercICMS)
	nVlrIPI   := Iif(nIPI=="S",(SC6->C6_VALOR*nPercIPI)/100,0)
	nTotalItem:= (SC6->C6_QTDVEN*nPesoItem)
	nSubTot   := nSubTot + SC6->C6_VALOR
	nTotIPI   := nTotIPI + nVlrIPI
	nTotalNota:= nTotalNota + nTotalItem
	wSaldoPed := wSaldoPed + (nQtde * (cAliasNew)->C9_PRCVEN)
	nItemPed++
	if wZEBRA 
	   oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush1 ) 
	endif   
	
	if len(alltrim((cAliasNew)->C9_PRODUTO))> 11
		oPrn:Say(nLin,0050,OemToAnsi((cAliasNew)->C9_PRODUTO),		   				  	oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	else
		oPrn:Say(nLin,0050,OemToAnsi((cAliasNew)->C9_PRODUTO),		   				  	oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	endif
	if len(alltrim(SB1->B1_DESC))> 27
  		oPrn:Say(nLin,0280,OemToAnsi(Subs(SB1->B1_DESC,1,40)),		   				oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	else
		oPrn:Say(nLin,0280,OemToAnsi(Subs(SB1->B1_DESC,1,40)),		   				oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	endif
	oPrn:Say(nLin,0970,transform(nQtde,"@E 99,999"), 								oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1080,(cAliasNew)->C9_LOCAL,										oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1180,cEndereco,													oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	if len(alltrim((cAliasNew)->C9_LOTECTL))>0				
		oPrn:Say(nLin,1370,(cAliasNew)->C9_LOTECTL,									oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	else				
		oPrn:Say(nLin,1370,(cAliasNew)->DC_NUMSERI,									oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	endif                                				
	oPrn:Say(nLin,1610,dtoc(stod((cAliasNew)->C9_DTVALID)),							oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1810,transform((cAliasNew)->C9_PRCVEN,"@E 999,999.99"),			oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,2010,transform((nQtde * (cAliasNew)->C9_PRCVEN),"@E 999,999.99"),	oFont10,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	
	iif(wZEBRA,wZEBRA:=.F.,wZEBRA:=.T.)

	/*	IF nIPI=="S"
			oPrn:Say(nLin,2550,Transform(nPercIpi,"@E 9,999,999.99"),			oFont08)
			oPrn:Say(nLin,2750,Transform(nVlrIPI,"@E 9,999,999.99"),			oFont08)
		else
			nPerIPI:=0
			nVlrIpi:=0
			oPrn:Say(nLin,2550,Transform(nPercIpi,"@E 9,999,999.99"),			oFont08)
			oPrn:Say(nLin,2750,Transform(nVlrIPI,"@E 9,999,999.99"),			oFont08)
		endif
		oPrn:Say(nLin,2900,Transform(nTotalItem,"@E 9,999,999.99"),       oFont10N)
		oPrn:Say(nLin,3170,OemToAnsi(cClassific),                         oFont10)
	*/	
	
	nLin+=0050
	dbSelectArea(cAliasNew)
	(cAliasNew)->(DBSKIP())
ENDDO
// nLin+=0050
cTEXTO:=transform(nItemPed,"@E 999")+" Itens         -        Peso :" + Transform(nTotalNota,"@E 999.999") + "   #   IPI :" + Transform(nTotIPI,"@E 99,999.99") + "   #   Frete :" + Transform(SC5->C5_FRETE,"@E 99,999.99") + "   #   Sub-Total :" + Transform(wSaldoPed,"@E 999,999.99") + "   #      Total Geral: " + Transform((wSaldoPed+nTotIPI+SC5->C5_FRETE),"@E 9,999,999.99")
oPrn:Box(nLin,0050,nLin+75,2300)
oPrn:Say(nLin+20,0080,cTEXTO         	            	,oFont10N) 
// oPrn:DataMatrix(nLin+70,300,"DataMatrix gerado com sucesso", 100)
// oQrCode := FwQrCode():New({nLin+70,25,100,100},oPrn,"QR Code gerado com sucesso")
// oPrn:QRCode(nLin+70,150,"QR Code gerado com sucesso", 70)
M777ROD()
oPrn:EndPage()
(cAliasNew)->(dbCloseArea())
RestArea(aSC5)
RestArea(aSC6)
Return


Static Function M777KBC()
oPrn:Box(0030,0050,0120,2300)
oPrn:Say(0050,080,"Pedido : " + wPEDIDO,oFont14N)
oPrn:Say(0050,0800,wDATA,oFont12N)
oPrn:Box(0130,0050,0800,2300)
oPrn:Say(0150,0080,wCLIENTE,oFont12)
oPrn:Say(0150,1900,"VOLUMES",oFont12)
oPrn:Say(0200,0080,wTRANSP,oFont12)
oPrn:Say(0200,2000,transform(nVolume,"@E 999"),oFont12N)
oPrn:Say(0250,0080,wCOND,oFont12)
oPrn:Say(0300,0080,wVEND,oFont12)
// MSBAR("EAN13"  , 7  ,  1 ,wPEDIDO,oPrn,NIL,NIL,.F.,NIL,NIL,.T.,NIL,NIL)
msBar3( 'CODE128', 2 , 13, wPEDIDO, oPrn, .F., , .T., 0.025, 0.8, .F., 'TAHOMA', 'B', .F. )
if len(alltrim(WOBS_INT1))>0
	oPrn:Say(0400,0080, "_________________________________********** OBSERVACAO INTERNA **********_________________________________" ,oFont10N)
	oPrn:Say(0450,0080, WOBS_INT1 ,oFont08)
endif
if len(alltrim(WOBS_INT2))>0
	oPrn:Say(0500,0080, WOBS_INT2 ,oFont08)
endif
if len(alltrim(WOBS_INT3))>0
	oPrn:Say(0550,0080, WOBS_INT3 ,oFont08)
endif
if len(alltrim(WOBS_NOT1))>0
	oPrn:Say(0600,0080, "_________________________________********** OBSERVACAO NOTA FISCAL **********_________________________________" ,oFont10N)
	oPrn:Say(0650,0080, WOBS_NOT1 ,oFont08)
endif
if len(alltrim(WOBS_NOT2))>0
	oPrn:Say(0700,0080, WOBS_NOT2 ,oFont08)
endif
if len(alltrim(WOBS_NOT3))>0
	oPrn:Say(0750,0080, WOBS_NOT3 ,oFont08)
endif
oPrn:Box(0820,0050,0900,2300)
oPrn:Say(0840,0051, cabec1 ,oFont12N)
Return Nil
 
Static Function M777ROD()
oPrn:Say(3050,1800,OemToAnsi("Imprs: " + dtoc(date())+" - " + time() ),oFont10N)
oPrn:Line(3100, 50,3100,2300)
oPrn:Say(3105,0050,OemToAnsi("SEPARAÇÃO"),oFont10N)
oPrn:Say(3105,1370,OemToAnsi("CONFERENCIA"),oFont10N)
oPrn:Say(3170,0050,OemToAnsi("Nome....:_____________________________"),oFont10)
oPrn:Say(3170,1370,OemToAnsi("Nome....:_____________________________"),oFont10)
oPrn:Say(3230,0050,OemToAnsi("Data....:_____________________________"),oFont10)
oPrn:Say(3230,1370,OemToAnsi("Data....:_____________________________"),oFont10)
oPrn:Say(3290,0050,OemToAnsi("Hora....:_____________________________"),oFont10)
oPrn:Say(3290,1370,OemToAnsi("Hora....:_____________________________"),oFont10)


Return Nil


Static Function Testa_ped(_wlPedido)
Local lVolta :=.T.
cAreaAnt:=alias()
cAliasNew:= GetNextAlias()
cQuery := "SELECT SC9.R_E_C_N_O_ SC9REC,SC9.C9_FILIAL,SC9.C9_PEDIDO,SC9.C9_CLIENTE,SC9.C9_LOJA,SC9.C9_PRODUTO,SC9.C9_LOTECTL,SC9.C9_NUMLOTE,SC9.C9_DTVALID,SC9.C9_LOCAL,"
cQuery += "SC9.C9_NFISCAL,SC9.C9_QTDLIB,SC9.C9_ITEM,C9_PRCVEN, "
cQuery += "SC9.C9_POTENCI,SDC.DC_LOCALIZ,SDC.DC_QUANT,SDC.DC_QTDORIG,SDC.DC_SEQ,SDC.DC_NUMSERI"
cQuery += " FROM "
cQuery += RetSqlName("SC9") + " SC9 "
cQuery += "LEFT JOIN "+RetSqlName("SDC") + " SDC "
cQuery += "ON SDC.DC_PEDIDO=SC9.C9_PEDIDO AND SDC.DC_ITEM=SC9.C9_ITEM AND SDC.DC_SEQ=SC9.C9_SEQUEN AND SDC.D_E_L_E_T_ = ' '"
cQuery += "WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
cQuery += " AND  SC9.C9_PEDIDO = '"+_wlPedido+"'"
//cQuery += " AND  SC9.C9_PEDIDO <= '"+mv_par02+"'"
cQuery += " AND SC9.C9_BLEST  = '  '"
cQuery += " AND SC9.C9_BLCRED = '  '"
cQuery += " AND SC9.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)
if (cAliasNew)->(EOF())
   lVolta:=.F.
endif   
(cAliasNew)->(dbCloseArea())
dbSelectArea(cAreaAnt)
Return(lVolta)


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦MSBAR       ¦ Autor ¦ ALEX SANDRO VALARIO ¦ Data ¦  06/99   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Imprime codigo de barras                                   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ 01 cTypeBar String com o tipo do codigo de barras          ¦¦¦ 
¦¦¦          ¦ 				"EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"     ¦¦¦
¦¦¦          ¦ 				"INT25","MAT25,"IND25","CODABAR","CODE3_9"     ¦¦¦
¦¦¦          ¦ 02 nRow		Numero da Linha em centimentros                ¦¦¦
¦¦¦          ¦ 03 nCol		Numero da coluna em centimentros			   ¦¦¦
¦¦¦          ¦ 04 cCode		String com o conteudo do codigo                ¦¦¦
¦¦¦          ¦ 05 oPr		Objecto Printer                                ¦¦¦
¦¦¦          ¦ 06 lcheck	Se calcula o digito de controle                ¦¦¦
¦¦¦          ¦ 07 Cor 		Numero  da Cor, utilize a "common.ch"          ¦¦¦
¦¦¦          ¦ 08 lHort		Se imprime na Horizontal                       ¦¦¦
¦¦¦          ¦ 09 nWidth	Numero do Tamanho da barra em centimetros      ¦¦¦
¦¦¦          ¦ 10 nHeigth	Numero da Altura da barra em milimetros        ¦¦¦
¦¦¦          ¦ 11 lBanner	Se imprime o linha em baixo do codigo          ¦¦¦
¦¦¦          ¦ 12 cFont		String com o tipo de fonte                     ¦¦¦
¦¦¦          ¦ 13 cMode		String com o modo do codigo de barras CODE128  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Impress¦o de etiquetas código de Barras para HP e Laser    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

USer  Function IMPBARRA(cPEDIDO)
ccodigo1 := cPEDIDO
*MSBAR("INT25",300, 1800,cPEDIDO,oprn,.F.,,.T.,0.025,1.3,NIL,NIL,NIL,.F.) 
*MSBAR("EAN13"  , 7  ,  1 ,"123456789012",oPrn,NIL,NIL,.F.,NIL,NIL,.T.,NIL,NIL)
*MSBAR("CODE128",  3  ,  1 ,"12345678901" ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,"A")
*MSBAR("CODE128", 10  ,  1 ,"123456789011010" ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("CODE128",  5  ,  1 ,"12345678901" ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,"B")
*MSBAR("EAN8"   , 5   ,  10 ,"1234567"     ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("CODE3_9",  7.5,  1 ,"12345678901" ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("CODABAR",  8  ,  7 ,"A12-34T"     ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("SUP5"   , 12  ,  1 ,"100441"      ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("UPCA"   , 15  ,  1 ,"07000002198" ,oPrn,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)
*MSBAR("INT25"  , 21  ,  3 ,"123456789012",oPrn,,,.t.)
*MSBAR("MAT25"  , 23  ,  3 ,"123456789012",oPrn,,,.t.)
*MSBAR("IND25"  , 23  , 15 ,"123456789012",oPrn,,,.t.)
Return
