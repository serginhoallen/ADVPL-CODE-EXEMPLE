#INCLUDE "Topconn.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "FIVEWIN.Ch"

User Function XRDESP
PRIVATE _NomeImp   := "Tela"
PRIVATE lSaida := .T.
Private cPerg   := "MIN002"
PRIVATE nLastKey,nVolume := 0
PRIVATE aLinha   := {}
PRIVATE li       := 0
PRIVATE limite   := 80
PRIVATE m_pag    := 1
Private cUsrAux := ""
Private cPswAux := ""
Private cabec1 := "Minuta    Emissão    N.Fiscal/Serie  Volumes N O M E  D O  C L I E N T E                   Valor Municipio             UF   P.BRUTO"
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14
//000000001 99/99/9999 123456789 123     999   1234567890123456789012345678901234567890 999,999.99 santana do livramento RS 9.999,999
PRIVATE cTitulo := "RELATORIO MINUTAS"
private cDataImpressao :=""
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
PRIVATE oBrush1  := NIL 
PRIVATE oBrush2  := NIL 
PRIVATE oBrush3  := NIL 
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais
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
oBrush2  := TBrush():New( , RGB(255,255,153) )  
oBrush3  := TBrush():New( , RGB(255,204,153) )  

While lSaida
	_NomeImp := "Tela"
	nLastKey := 0
	aLinha   := {}
	nVolume  := 0
	li       := 0
	limite   := 80
	lRodape  := .F.
	m_pag    := 1
	cUsrAux := ""
	cPswAux := ""
    if ! &("(pergunte('MIN002'))")
	    lSaida := .F.
		Return()
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01        	// Transportadora                        ³
	//³ mv_par02        	// Da Emissao ³
	//³ mv_par03        	// Ate Emissao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLastKey  := IIf(LastKey() == 27,27,nLastKey)
	If nLastKey == 27
	    lSaida := .F.
		Return()
	Endif
//	_pPedidoAtual:=mv_par01
		oPrn := TMSPrinter():New(cTitulo)
		oPrn:setPaperSize(9)
		oPrn:Setup()
		oPrn:SetPortrait() //SetPortrait() //SetLansCape()
		oPrn:StartPage()
		SPImprimir()
		oPrn:EndPage()
		oPrn:End()
		oPrn:Preview()
		_NomeImp := GetPrtSelected()
//		_pPedidoAtual:=strzero(val(_pPedidoAtual)+1,6)
	    lSaida := .F.
enddo
Return


STATIC FUNCTION SPImprimir()
SPIMPRESSAO()
Ms_Flush()
Return

STATIC FUNCTION SPIMPRESSAO()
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
cbtxt      := SPACE(10)  
_NomeImp := GetPrtSelected()
cbcont	 := 0
lQuery     := .F.
lRet       := .F.
cEndereco  := ""
nQtde      := 0
cAliasNew  := "SZC"
cName      := ""
nX         := 0
cAliasNew:= GetNextAlias()
lQuery := .T.
cQuery := " SELECT SZC.ZC_TRANSP, SZC.ZC_NUMERO, SZC.ZC_EMISSAO,SZD.ZD_TIPO,SZD.ZD_DOC,SZD.ZD_SERIE,"
cQuery += " SZD.ZD_CODCLI,SZD.ZD_VOLUME,SZD.ZD_VALBRUT,SZD.ZD_PBRUTO,SA4.A4_NOME "
cQuery += " FROM " + RetSqlName("SZC") + " SZC  "
cQuery += " LEFT JOIN " + RetSqlName("SZD") + " SZD ON SZD.ZD_NUMERO = SZC.ZC_NUMERO "
cQuery += " LEFT JOIN " + RetSqlName("SA4") + " SA4 ON SA4.A4_COD = SZC.ZC_TRANSP "
cQuery += " WHERE SZC.ZC_EMISSAO >='" + DTOS(mv_par06) + "' AND SZC.ZC_EMISSAO<='" + DTOS(mv_par07)+ "' "
cQuery += " AND SZC.ZC_TRANSP >= '" + mv_par01 + "'  AND SZC.ZC_TRANSP <='" + mv_par02 + "' "
cQuery += " AND SZD.ZD_DOC >= '"+mv_par03+"' AND SZD.ZD_DOC <= '"+mv_par04+"' "
cQuery += " AND SZC.D_E_L_E_T_ = ' ' AND SZD.D_E_L_E_T_ = ' ' AND SA4.D_E_L_E_T_ = ' ' " 
cQuery += " ORDER BY SZC.ZC_TRANSP,SZC.ZC_NUMERO,SZD.ZD_DOC,SZD.ZD_SERIE "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)
cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno
oPrn:StartPage()
M002KBC()
(cAliasNew)->(dbGoTop())
nTvMIN 	:= nTvTRA 	:= nTvGER	:= 0
nVlrMIN := nVlrTRA := nVlrGER	:= 0
nQDMIN 	:= nQDTRA 	:= nQDGER	:= 0
nPBMIN 	:= nPBTRA 	:= nPBGER	:= 0
cMINUTA:=(cAliasNew)->ZC_NUMERO
cTRANSP:=(cAliasNew)->ZC_TRANSP

wSaldoPed := 0
nLin    :=0360
wZEBRA  := .T.
nItemPed := 0
While (cAliasNew)->(!Eof())
	if nLin > 3000
		M002ROD(.F.)
		oPrn:EndPage()
		oPrn:StartPage()
		M002KBC()
		nLin    :=0360
		wZEBRA  := .T.
	endif
	if cMINUTA <> (cAliasNew)->ZC_NUMERO
        oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush2 ) 
		oPrn:Say(nLin,0050,"TOTAL MINUTA "+OemToAnsi(cMINUTA)+"  ("+str(nQDMIN,3)+")",		   				  	oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,0665,transform(nTvMIN,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,1487,transform(nVlrMIN,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,2135,transform(nPBMIN,"@E 999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		nTvMIN 	:= 0
		nVlrMIN := 0
		nQDMIN 	:= 0
		nPBMIN 	:= 0
		cMINUTA:=(cAliasNew)->ZC_NUMERO
		iif(wZEBRA,wZEBRA:=.F.,wZEBRA:=.T.)
		nLin+=0050
	endif
	if cTRANSP <> (cAliasNew)->ZC_TRANSP
        oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush3 ) 
		oPrn:Say(nLin,0050,"TOTAL TRANSP.: "+OemToAnsi(cTRANSP)+" "+left(Posicione("SA4",1,xFilial("SA4")+cTRANSP,"A4_NOME"),15)+"  ("+str(nQDTRA,3)+")",oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,0665,transform(nTvTRA,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,1487,transform(nVlrTRA,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,2135,transform(nPBTRA,"@E 999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		nTvTRA 	:= 0
		nVlrTRA := 0
		nQDTRA 	:= 0
		nPBTRA 	:= 0
		cTRANSP:=(cAliasNew)->ZC_TRANSP
		iif(wZEBRA,wZEBRA:=.F.,wZEBRA:=.T.)
		nLin+=0050
	endif
   	cMunicip:=left(IIF((cAliasNew)->ZD_TIPO $ "NCIP",Posicione("SA1",1,xFilial("SA1")+(cAliasNew)->ZD_CODCLI,"A1_MUN"),Posicione("SA2",1,xFilial("SA2")+(cAliasNew)->ZD_CODCLI,"A2_MUN")),23)
    cUf		:=IIF((cAliasNew)->ZD_TIPO $ "NCIP",Posicione("SA1",1,xFilial("SA1")+(cAliasNew)->ZD_CODCLI,"A1_EST"),Posicione("SA2",1,xFilial("SA2")+(cAliasNew)->ZD_CODCLI,"A2_EST"))
   	cNome	:=IIF((cAliasNew)->ZD_TIPO $ "NCIP",Posicione("SA1",1,xFilial("SA1")+(cAliasNew)->ZD_CODCLI,"A1_NOME"),Posicione("SA2",1,xFilial("SA2")+(cAliasNew)->ZD_CODCLI,"A2_NOME"))
	if wZEBRA 
	   oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush1 ) 
	endif   
	oPrn:Say(nLin,0050,OemToAnsi((cAliasNew)->ZC_NUMERO),		   				  	oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0170,dtoc(stod((cAliasNew)->ZC_EMISSAO)),							oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0367,(cAliasNew)->ZD_DOC,											oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0560,(cAliasNew)->ZD_SERIE,										oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0665,transform((cAliasNew)->ZD_VOLUME,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0788,cNome,														oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1487,transform((cAliasNew)->ZD_VALBRUT,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1697,cMunicip,													oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,2065,cUf,          												oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,2135,transform((cAliasNew)->ZD_PBRUTO,"@E 999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))

	nTvMIN 	+= (cAliasNew)->ZD_VOLUME
	nVlrMIN += (cAliasNew)->ZD_VALBRUT
	nPBMIN  += (cAliasNew)->ZD_PBRUTO
	nQDMIN 	++

	nTvTRA 	+= (cAliasNew)->ZD_VOLUME
	nVlrTRA += (cAliasNew)->ZD_VALBRUT
	nPBTRA  += (cAliasNew)->ZD_PBRUTO
	nQDTRA 	++

	nTvGER 	+= (cAliasNew)->ZD_VOLUME
	nVlrGER += (cAliasNew)->ZD_VALBRUT
	nPBGER  += (cAliasNew)->ZD_PBRUTO
	nQDGER 	++
	iif(wZEBRA,wZEBRA:=.F.,wZEBRA:=.T.)
	nLin+=0050
	dbSelectArea(cAliasNew)
	(cAliasNew)->(DBSKIP())
ENDDO
// nLin+=0050
// cTEXTO:=transform(nItemPed,"@E 999")+" Itens         -        Peso :" + Transform(nTotalNota,"@E 999.999") + "   #   IPI :" + Transform(nTotIPI,"@E 99,999.99") + "   #   Frete :" + Transform(SC5->C5_FRETE,"@E 99,999.99") + "   #   Sub-Total :" + Transform(wSaldoPed,"@E 999,999.99") + "   #      Total Geral: " + Transform((wSaldoPed+nTotIPI+SC5->C5_FRETE),"@E 9,999,999.99")
// oPrn:Box(nLin,0050,nLin+75,2300)
// oPrn:Say(nLin+20,0080,cTEXTO         	            	,oFont10N) 
// oPrn:DataMatrix(nLin+70,300,"DataMatrix gerado com sucesso", 100)
// oQrCode := FwQrCode():New({nLin+70,25,100,100},oPrn,"QR Code gerado com sucesso")
// oPrn:QRCode(nLin+70,150,"QR Code gerado com sucesso", 70)
M002ROD(.T.)

    oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush1 ) 
	nLin+=0050
	oPrn:Say(nLin,0050,"TOTAL GERAL  ("+str(nQDGER,4)+")",		   				  	oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,0665,transform(nTvGER,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,1487,transform(nVlrGER,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
	oPrn:Say(nLin,2110,transform(nPBGER,"@E 9,999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))

oPrn:EndPage()
(cAliasNew)->(dbCloseArea())
Return


Static Function M002KBC()
oPrn:Box(0030,0050,0120,2300)
oPrn:Say(0050,080,"Relatorio de Minutas de Expdição" ,oFont14N)
oPrn:Say(0050,0900,cDataImpressao,oFont12N)

oPrn:Box(0130,0050,0260,2300)
oPrn:Say(0150,0050,"Transportadora: " + mv_par01 + " até " + mv_par02,	 				  	oFont12N)
oPrn:Say(0200,0050,"Emissão de    : " + dtoc(mv_par06) + " até " + dtoc(mv_par07),		  	oFont12N)

	oPrn:Box(0270,0050,0340,2300)
	oPrn:Say(0290,0050,"MINUTA",	 				  	oFont08N)
	oPrn:Say(0290,0170,"EMISSAO",						oFont08N)
	oPrn:Say(0290,0367,"N.FISCAL",						oFont08N)
	oPrn:Say(0290,0560,"SERIE",							oFont08N)
	oPrn:Say(0290,0665,"VOLUMES",	  					oFont08N)
	oPrn:Say(0290,0788,"NOME CLIENTE",					oFont08N)
	oPrn:Say(0290,1487,"VALOR",							oFont08N)
	oPrn:Say(0290,1697,"CIDADE",						oFont08N)
	oPrn:Say(0290,2065,"UF",          					oFont08N)
	oPrn:Say(0290,2135,"P.BRUTO",              			oFont08N)


/*	
Minuta    Emissão    N.Fiscal/Serie  Volumes N O M E  D O  C L I E N T E                   Valor Municipio             UF   P.BRUTO"
Minuta    Emissão    N.Fiscal/Serie  Volumes N O M E  D O  C L I E N T E                   Valor Municipio             UF   P.BRUTO"
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
0         1         2         3         4         5         6         7         8         9        10        11        12        13        14
000000001 99/99/9999 123456789 123     999   1234567890123456789012345678901234567890 999,999.99 santana do livramento RS 9.999,999
*/

Return Nil
 
Static Function M002ROD(lFinal)
    if lFinal
        oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush2 ) 
		oPrn:Say(nLin,0050,"TOTAL MINUTA "+OemToAnsi(cMINUTA)+"  ("+str(nQDMIN,3)+")",		   				  	oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,0665,transform(nTvMIN,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,1487,transform(nVlrMIN,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,2135,transform(nPBMIN,"@E 999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		nLin+=0050
        oPrn:FillRect( {(nLin-5) , 0048, (nLin+45) , 2300}, oBrush3 ) 
		oPrn:Say(nLin,0050,"TOTAL TRANSP.: "+OemToAnsi(cTRANSP)+" "+left(Posicione("SA4",1,xFilial("SA4")+cTRANSP,"A4_NOME"),15)+" ("+str(nQDTRA,3)+")",oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,0665,transform(nTvTRA,"@E 999"),					oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,1487,transform(nVlrTRA,"@E 999,999.99"),			oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		oPrn:Say(nLin,2135,transform(nPBTRA,"@E 999.999"),              oFont08,,iif(wZEBRA,CLR_BLACK,CLR_BLACK))
		nLin+=0050
		iif(wZEBRA,wZEBRA:=.F.,wZEBRA:=.T.)
    endif
oPrn:Say(3200,1800,OemToAnsi("Imprs: " + dtoc(date())+" - " + time() ),oFont10N)
oPrn:Line(3250, 50,3250,2300)
Return Nil

