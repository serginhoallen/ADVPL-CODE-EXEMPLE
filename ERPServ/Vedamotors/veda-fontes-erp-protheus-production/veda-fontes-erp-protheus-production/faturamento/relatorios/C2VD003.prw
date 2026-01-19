#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

#define DMPAPER_A4 9
#define DMPAPER_A4SMALL 10

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³C2VD003   ³ Autor ³ Crele Cristina        ³ Data ³31.07.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Pedido de Vendas  - TmsPrinter                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Especifico Vedamotors                                       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±\±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function C2VD003(lPergunta,lOffLine)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg := NIL
LOCAL cString	:= "SC5"
PRIVATE titulo 	:= ""
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "C2VD03"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0

Default lPergunta:=.T.
Default lOffLine:=.F.

Private lPerg2:=lPergunta
AjustaSx1()

If lPerg2 .and. !Pergunte(cPerg,.T.)
	Return

ElseIf !lOffLine
	
	If Aviso("Relatorio Residuos","Deseja emitir o relatório de resíduos por cliente?",{"Sim","Nao"})==2
		Return
    Endif


Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		³
//³ mv_par01				// Numero da PT                   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Impressão do Pedido de Venda - Residuo Cliente"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
//Private cPerg := "FATR05"
Private nLastKey := 0
Private nLin := 1650 // Linha de inicio da impressao das clausulas contratuais

oFontT09 := TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
oFontT10 := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont12I := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.,.T.)  //italico
oFont12N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de Entrada de Dados - Parametros                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do lay-out / impressao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPrn := TMSPrinter():New(cTitulo)
oPrn:SetPortrait() //SetLansCape()
oPrn:SetpaperSize( DMPAPER_A4 )

if .not. oPrn:Setup() // MOSTRA JANELA DE CONFIGURAÇÃO DE IMPRESSAO
	msgalert("IMPRESSAO CANCELADA.")
	return nil
endif

MsAguarde({|lEnd| C2INI()},"Aguarde...","Iniciando a impressão do(s) pedido(s)...",.T.)

oPrn:Preview()
oPrn:End()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³C2VD003   ºAutor  ³Microsiga           º Data ³  04/13/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function C2INI()
***********************
cQry := ''
cQry += "SELECT" 
cQry +="    SC5010.C5_FILIAL, SC5010.C5_NUM, SC5010.C5_CLIENTE, SC5010.C5_VEND1, SC5010.C5_FRETE, SC5010.C5_MOEDA, SC5010.D_E_L_E_T_," 
cQry +="    SC6010.C6_ITEM, SC6010.C6_PRODUTO, SC6010.C6_UM, SC6010.C6_QTDVEN, SC6010.C6_PRCVEN, SC6010.C6_QTDENT, SC6010.C6_NOTA, SC6010.C6_NUM, SC6010.C6_BLQ, SC6010.D_E_L_E_T_," 
cQry +="    SA1010.A1_NOME, SA1010.A1_END, SA1010.A1_MUN, SA1010.A1_EST, SA1010.A1_BAIRRO, SA1010.A1_CEP, SA1010.A1_DDD, SA1010.A1_TEL, SA1010.A1_FAX, SA1010.A1_CONTATO, SA1010.A1_CGC, SA1010.A1_INSCR, SA1010.A1_REGIAO, SA1010.A1_EMAIL, SA1010.D_E_L_E_T_," 
cQry +="    SA4010.A4_NREDUZ, SA4010.D_E_L_E_T_," 
cQry +="    SA3010.A3_NREDUZ, SA3010.A3_TEL, SA3010.D_E_L_E_T_," 
cQry +="    SE4010.E4_DESCRI, SE4010.D_E_L_E_T_," 
cQry +="    SB1010.B1_DESC, SB1010.B1_IPI, SB1010.D_E_L_E_T_," 
cQry +="    SF4010.F4_IPI,(SC6010.C6_QTDVEN-SC6010.C6_QTDENT) RESIDUO, SC6010.C6_TES " 
cQry +="FROM" 
cQry +="    SC5010 SC5010 " 
cQry +="	INNER JOIN SA1010 SA1010 ON A1_FILIAL='"+xFilial("SA1")+"' AND " 
cQry +="        SC5010.C5_CLIENTE = SA1010.A1_COD AND SC5010.C5_LOJACLI = SA1010.A1_LOJA" 
cQry +="     INNER JOIN SA4010 SA4010 ON A4_FILIAL='"+xFilial("SA4")+"' AND "  
cQry +="        SC5010.C5_TRANSP = SA4010.A4_COD" 
cQry +="     INNER JOIN SA3010 SA3010 ON  A3_FILIAL='"+xFilial("SA3")+"' AND "
cQry +="        SC5010.C5_VEND1 = SA3010.A3_COD" 
cQry +="     INNER JOIN SE4010 SE4010 ON  E4_FILIAL='"+xFilial("SE4")+"' AND " 
cQry +="        SC5010.C5_CONDPAG = SE4010.E4_CODIGO" 
cQry +="     INNER JOIN SC6010 SC6010 ON" 
cQry +="        SC5010.C5_FILIAL = SC6010.C6_FILIAL AND" 
cQry +="    	SC5010.C5_NUM = SC6010.C6_NUM" 
cQry +="     INNER JOIN SF4010 SF4010 ON F4_FILIAL='"+xFilial("SF4")+"' AND " 
cQry +="        SC6010.C6_TES = SF4010.F4_CODIGO" 
cQry +="     INNER JOIN SB1010 SB1010 ON" 
cQry +="        B1_FILIAL='"+xFilial("SB1")+"' AND" 
cQry +="    SC6010.C6_PRODUTO = SB1010.B1_COD " 
cQry +=" WHERE " 
cQry +="    SC5010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SC6010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SA1010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SB1010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SA3010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SE4010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SA4010.D_E_L_E_T_ <> '*' AND" 
cQry +="    SC5010.C5_FILIAL = '"+xFilial('SC5')+"' AND" 
If lPerg2
	cQry +="    SC5010.C5_NUM BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND " 
	cQry +="    SC5010.C5_CLIENTE = '"+MV_PAR03+"' AND" 
	cQry +="    SC5010.C5_LOJACLI = '"+MV_PAR04+"' AND" 
Else
	cQry +="    SC5010.C5_CLIENTE = '"+SF2->F2_CLIENTE+"' AND" 
	cQry +="    SC5010.C5_LOJACLI = '"+SF2->F2_LOJA+"' AND" 
Endif
cQry +="    SC6010.C6_BLQ <> 'R' AND" 
cQry +="    (SC6010.C6_QTDVEN-SC6010.C6_QTDENT) > 0 " 
cQry +=" ORDER BY" 
cQry +="    SC5010.C5_CLIENTE ASC," 
cQry +="    SC5010.C5_NUM ASC," 
cQry +="    SC6010.C6_PRODUTO ASC," 
cQry +="    SC6010.C6_ITEM ASC"

//"    (SC6010.C6_QTDVEN-SC6010.C6_QTDENT) > 0 AND"+;
//"	SC6010.C6_QTDENT > 0 "+;

//memowrite('creleqry.txt', cqry)

if Select("RES")<>0
   DbSelectArea("RES")
   DbCloseArea("RES")
endif
TCQUERY cQry NEW ALIAS "RES"    

RES->(dbGotop())
if RES->(eof())
	msginfo ("Este cliente nao possui residuos para imprimir!","Impressao de Pedido","STOP") 
else
	impPed06()
endif

/*
	//Adicionado filtro na SC5 conforme parâmetros
	SC5->(DbSetOrder(3))
	SC5->(DbGoTop())
	SC5->(DbSeek(xFilial("SC5")+MV_PAR03+MV_PAR04+MV_PAR01,.T.))
	
	While SC5->(!EoF()) .And. SC5->C5_FILIAL == xFilial("SC5") .And. SC5->C5_CLIENTE+SC5->LOJACLI == MV_PAR03+MV_PAR04 .and. C5_NUM <= MV_PAR02
	
		If C5_NUM >= MV_PAR01
			MsProcTxt("Imprimindo o pedido nr.: "+SC5->C5_NUM)
			ImpSC5()
		EndIf
		
		SC5->(DbSkip())
	EndDo
*/

Return

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ IMPRIMIR  ¦ Autor ¦ J.Marcelino Correa   ¦ Data ¦03.06.2005¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao Pedido de Vendas   					          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Pelkote                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
/*STATIC FUNCTION ImpSC5()

//Definicao dos layouts

impPed06()         

Return*/

// #########################################################################
// ## Teste de Para residos Claudia

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ORCAMENTO ¦ Autor ¦ Thagor Perfoll Meurer¦ Data ¦22.08.2012¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Impressao 										          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso      ¦ LAYOUT RESIDUO CLIENTE                                      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
STATIC FUNCTION impPed06()
/*
//Verificar se pedido escolhido possui residuo
nResiduo := 0
dbSelectArea("SC6");dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)	
While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
	nResiduo += (SC6->C6_QTDVEN - SC6->C6_QTDENT)
	dbSelectArea('SC6')
	DBSKIP()
end
if empty(nResiduo)
	msginfo ("Este pedido nao possui residuos para imprimir!","Impressao de Pedido","STOP") 
	return
endif

dbSelectArea("SC5")
*/	
	//Inicia uma nova pagina
	oPrn:StartPage()
/*	
	dbSelectArea("SA1")
	dbSetOrder(01)
	dbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
	
	dbSelectArea("SA4")
	dbSetOrder(01)
	dbSeek(xFilial("SA4")+SC5->C5_TRANSP)
	
	dbSelectArea("SA3")
	dbSetOrder(01)
	dbSeek(xFilial("SA3")+SC5->C5_VEND1)
	
	dbSelectArea("SE4")
	dbSetOrder(01)
	dbSeek(xFilial("SE4")+SC5->C5_CONDPAG)
*/	
	nlinF := 43
	nlinI := 52
	nPagT := 1
	
	//calcula total dos itens
	/*
	nSubTot := 0
	dbSelectArea("SC6");dbSetOrder(1)
	dbSeek(xFilial("SC6")+SC5->C5_NUM)	
	nContT := 1
	While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
		if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT))
			dbSelectArea('SC6')
			DBSKIP()
			loop
		endif
		nSubTot += SC6->C6_VALOR
		nContT++
		dbSelectArea('SC6')
		DBSKIP()
	ENDDO
	*/
	nSubTot := 0
	RES->(dbGotop())
	nContT := 1
	While RES->(!Eof())
		nSubTot += (RES->RESIDUO * RES->C6_PRCVEN)
		nContT++
		RES->(DBSKIP())
	ENDDO
	if nContT > nLinF .and. nContT == nLinI
		nMax := nLinF
	elseif nContT > nLinF .and. nContT > nLinI
		nMax := nLinI
	else
		nMax := nLinF
	endif

	//Conta as paginas
	/*
	dbSelectArea("SC6");dbSetOrder(1)
	dbSeek(xFilial("SC6")+SC5->C5_NUM)	
	nCont := 1
	While !Eof() .And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM
		if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT))
			dbSelectArea('SC6')
			DBSKIP()
			loop
		endif
		if nCont > nMax
			nPagT ++
			nCont := 1
		endif  
		nCont++
		dbSelectArea('SC6')
		DBSKIP()
	ENDDO
	*/
	RES->(dbGotop())
	nCont := 1
	While RES->(!Eof())
		if nCont > nMax
			nPagT ++
			nCont := 1
		endif  
		nCont++
		RES->(DBSKIP())
	ENDDO
	RES->(dbGotop())
	
	//imprime o cabeçalho
	/*dbSelectArea("SC6")
	dbSetOrder(01)
	dbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)*/
	nPag := 1
	CABVD003('4', nPag, nPagT)


	//dbSelectArea("SC6");dbSetOrder(1)
	//dbSeek(xFilial("SC6")+SC5->C5_NUM)	
	RES->(dbGoTop())
	//nLin    :=1030
	nLin	:=1270
	nIpifre := 	nTotIPI := 	nVlrIPI := 	nICMS := nTotICMS := nTotalGeral := nPesoItem := nTotalItem := nTotalNota := 0
	nCont   := 1
	While RES->(!Eof())   //.And. SC6->C6_FILIAL == xFilial('SC6') .AND. SC6->C6_NUM ==SC5->C5_NUM

		/*if empty((SC6->C6_QTDVEN - SC6->C6_QTDENT))
			dbSelectArea('SC6')
			DBSKIP()
			loop
		endif*/
		
		_qtdimp := _alignvl( RES->RESIDUO )
		_prcimp := _alignvl( RES->C6_PRCVEN )
		_totimp := _alignvl( RES->RESIDUO * RES->C6_PRCVEN )
		
		SB1->(dbSetorder(1))
		SB1->(dbSeek(xFilial('SB1')+RES->C6_PRODUTO))
		_pesimp := _alignvl( SB1->B1_PESO )
		SF4->(dbSetOrder(1))
		SF4->(dbSeek(xFilial("SF4")+RES->C6_TES))

		if nCont > nMax
			oPrn:EndPage()
			//Inicia uma nova pagina
			oPrn:StartPage()
			nPag++
			CABVD003('4', nPag, nPagT)
			//nLin    :=1030
			nLin    :=1270
			nCont   := 1
		endif

		oPrn:Say(nLin,0060,OemToAnsi(RES->C6_ITEM),	   oFontT10)   //oFont08)
		oPrn:Say(nLin,0180,OemToAnsi(RES->C6_PRODUTO), oFontT10)
		//oPrn:Say(nLin,0500,OemToAnsi(SB1->B1_GRTRIB),  oFontT10)
		//oPrn:Say(nLin,0570,OemToAnsi(substr(RES->B1_DESC,1,46)),  oFontT10)
		oPrn:Say(nLin,0500,OemToAnsi(substr(RES->B1_DESC,1,60)),  oFontT10)
		//oPrn:Say(nLin,1535,OemToAnsi(RES->C6_TES),  oFontT10)
		oPrn:Say(nLin,1465,OemToAnsi(RES->C5_NUM),  oFontT10)
		oPrn:Say(nLin,1615,OemToAnsi(RES->C6_UM),  oFontT10)
		//oPrn:Say(nLin,1600,_pesimp,	oFontT10)
		oPrn:Say(nLin,1770,_qtdimp,	oFontT10)
		oPrn:Say(nLin,1970,_prcimp,	oFontT10)
		oPrn:Say(nLin,2170,_totimp,	oFontT10)
		
		nLin+=0040

		nValIPI := iif(RES->F4_IPI == 'S', (RES->RESIDUO * RES->C6_PRCVEN) * (SB1->B1_IPI / 100), 0)
		nTotIPI += nValIPI
		nTotalItem += (RES->RESIDUO * SB1->B1_PESO)
		nIpifre += iif(!empty(RES->C5_FRETE) .and. RES->F4_IPI == 'S', RES->C5_FRETE / (RES->RESIDUO * RES->C6_PRCVEN) * nSubTot * (SB1->B1_IPI / 100), 0)
		nCont++
		
		RES->(DBSKIP())
	ENDDO

nLin+=40
//_totimp := _alignvl( nTotalItem )
//oPrn:Say(nLin,0060,"Peso Liquido:"	,oFont10N)
//oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nSubTot )
oPrn:Say(nLin,1400,"Valor Total dos Produtos:"	,oFont10N)
oPrn:Say(nLin,1850,"R$"	,oFont10N)
//oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
//_totimp := _alignvl( nTotalItem + 1.5 )
//oPrn:Say(nLin,0060,"Peso Bruto:"	,oFont10N)
//oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( nTotIPI + nIpifre)
oPrn:Say(nLin,1400,"Valor Total do IPI:"	,oFont10N)
oPrn:Say(nLin,1850,"R$"	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

nLin+=70
/*_totimp := _alignvl( SC5->C5_FRETE )
oPrn:Say(nLin,0060,"Valor do Frete: R$"	,oFont10N)
oPrn:Say(nLin,0450,_totimp,	oFont10N)
_totimp := _alignvl( SC5->C5_ICMRET )
oPrn:Say(nLin,1400,"Valor Subs. Tributaria:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)*/
_totimp := _alignvl( (nSubTot + nTotIPI + nIpifre) )
oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
oPrn:Say(nLin,1850,"R$"	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)

/*nLin+=70
_redesp := Posicione('SA4',1,xFilial('SA4')+SC5->C5_REDESP,'A4_NOME')
oPrn:Say(nLin,0060,"Redespacho: "+_redesp	,oFont10N)
_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET) )
oPrn:Say(nLin,1400,"Valor Total do Pedido:"	,oFont10N)
oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
oPrn:Say(nLin,2100,_totimp,	oFont10N)*/

/*
if SC5->C5_MOEDA == 1 .and. !empty(SC5->C5_FRETE)
	nLin+=70
	_totimp := _alignvl( (nSubTot + nTotIPI + SC5->C5_ICMRET + SC5->C5_FRETE) )
	oPrn:Say(nLin,1400,"Valor Total mais Frete:"	,oFont10N)
	oPrn:Say(nLin,1850,iif(SC5->C5_MOEDA == 1,"R$","US$ (DOLAR)")	,oFont10N)
	oPrn:Say(nLin,2100,_totimp,	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0060,"Mens.Portal: "	,oFont10N)
elseif SC5->C5_MOEDA == 2
	nLin+=70
	oPrn:Say(nLin,2100,"Ver Msg Abaixo",	oFont10N)
	nLin+=70
	nLinQ := nLin
	oPrn:Say(nLin,0710,"O Valor acima não inclui o frete, que está apresentado ao lado com valor em R$ (Reais)"	,oFont10N)
else
*/
//	nLin+=110
//	nLinQ := nLin
//	oPrn:Say(nLin,100,"Aviso: "	,oFont10N)
//endif

//nLinQ+=50
//oPrn:Box(nLinQ,2400,nLinQ+190,50)
//oPrn:Say(nLinQ+50,120,"Os itens acima relacionados foram excluídos do seu pedido e serão cancelados automaticamente,",	oFont14N)
//oPrn:Say(nLinQ+100,70,"se desejar manter o pedido será necessário confirma através do fone 0800 560 0500.",	oFont14N)


oPrn:EndPage()

Return


/*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  J.Marcelino Correa  ³    03.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()
Local nTam := TamSX3("C5_NUM")[1]
Local nTam2 := TamSX3("A1_COD")[1]
Local nTam3 := TamSX3("A1_LOJA")[1]
PutSx1(cPerg,"01","Pedido de                      :","","","mv_ch1","C",nTam,0,1,"C","","SC5","","","mv_par01","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"02","Pedido ate                     :","","","mv_ch2","C",nTam,0,1,"C","NaoVazio()","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"03","Cliente                        :","","","mv_ch3","C",nTam2,0,1,"C","NaoVazio()","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"04","Loja                           :","","","mv_ch4","C",nTam3,0,1,"C","NaoVazio()","","","","mv_par04","","","","","","","","","","","","","","","","",{""},{""},{""})
RestArea(aArea)
Return


/*
   Alinha campos numericos para impressao a direita 
*/
Static Function _alignvl( nCpoval )

_Cpoimp := alltrim(transf(nCpoval, "@E 9,999,999.99"))
_ntam := 12 - len(_Cpoimp)
if nCpoval > 1000
	_Cpoimp := repli(chr(32),(_ntam*2))+_Cpoimp
else
	_Cpoimp := repli(chr(32),(_ntam*2)-1)+_Cpoimp
endif

return( _Cpoimp )





Static Function CABVD003( _layout, _pagatual, _pagtotal)

	//box do cabecalho
	oPrn:Box(0055,0050,0340,2390)

	//oPrn:StartPage()
	//cBitMap := "\images\vedamotors.bmp"
	cBitMap := "\images\logo.png"
	//oPrn:SayBitmap(0075,0140,cBitMap,1802,131)			// Imprime logo da Empresa: comprimento X altura
	oPrn:SayBitmap(0085,0060,cBitMap,450,130)

	oPrn:Say(0270,0060, "Residuo do Pedido de Venda:",oFont14N)
	//oPrn:Say(0272,0770,OemToAnsi(SC5->C5_NUM),oFont14)
	//oPrn:Say(0290,0940,"Pedido do Cliente:",oFont12N)
	//oPrn:Say(0290,1260,SC6->C6_PEDCLI,oFont12)
	oPrn:Say(0290,1520,"Data:",oFont12N)
	oPrn:Say(0290,1650,Dtoc(dDataBase),oFont12)
	oPrn:Say(0290,1895,"Pag.:",oFont12N)
	oPrn:Say(0290,2015,str(_pagatual,3),oFont12)
	oPrn:Say(0290,2095,"de",oFont12N)
	oPrn:Say(0290,2195,str(_pagtotal,3),oFont12)

	//box dos dados do cliente
	oPrn:Box(0390,0050,0880,2390)
	oPrn:Say(0410,0100,"Cliente:",oFont12N)
	If lPerg2
		oPrn:Say(0410,0295,OemToAnsi(MV_PAR03),oFont12)
	Else
		oPrn:Say(0410,0295,OemToAnsi(SF2->F2_CLIENTE),oFont12)
	Endif	
	oPrn:Say(0410,0495,OemToAnsi(RES->A1_NOME),oFont12)
	oPrn:Say(0410,1650,"Contato:",oFont12N)
	oPrn:Say(0410,1895,OemToAnsi(RES->A1_CONTATO),oFont12)
	oPrn:Say(0460,0100,"Endereco:",oFont12N)
	oPrn:Say(0460,0295,OemToAnsi(RES->A1_END),oFont12)
	oPrn:Say(0460,1650,"Transportadora:",oFont12N)
	oPrn:Say(0460,1930,OemToAnsi(RES->A4_NREDUZ),oFont12)
	oPrn:Say(0510,0100,"Município:",oFont12N)
	oPrn:Say(0510,0295,OemToAnsi(RES->A1_MUN),oFont12)
	oPrn:Say(0510,0950,"Estado:",oFont12N)
	oPrn:Say(0510,1100,OemToAnsi(RES->A1_EST),oFont12)
	//oPrn:Say(0510,1650,"Entrega em:",oFont12N)
	//oPrn:Say(0510,1895,dtoc(SC5->C5_ENTREG),oFont12)
	oPrn:Say(0510,1650,"CNPJ/CPF:",oFont12N)
	oPrn:Say(0510,1895,Alltrim(RES->A1_CGC),oFont12)
	oPrn:Say(0560,0100,"CEP:",oFont12N)
	oPrn:Say(0560,0295,OemToAnsi(RES->A1_CEP),oFont12)
	oPrn:Say(0560,0950,"Bairro:",oFont12N)
	oPrn:Say(0560,1100,OemToAnsi(RES->A1_BAIRRO),oFont12)
	//oPrn:Say(0560,1650,"Marcações:",oFont12N)
	//oPrn:Say(0560,1895,OemToAnsi(substr(SC5->C5_MENPED,1,23)),oFont12)
	oPrn:Say(0560,1650,"INSCR.EST.:",oFont12N)
	oPrn:Say(0560,1895,Alltrim(RES->A1_INSCR),oFont12)
	oPrn:Say(0610,0100,"Telefone:"	,oFont12N)
	oPrn:Say(0610,0295,OemToAnsi(RES->A1_DDD),oFont12)
	oPrn:Say(0610,0395,OemToAnsi(RES->A1_TEL),oFont12)
	oPrn:Say(0610,0950,"Fax:",oFont12N)     
	if !empty(SA1->A1_FAX)
		oPrn:Say(0610,1100,OemToAnsi(RES->A1_DDD),oFont12)
		oPrn:Say(0610,1200,OemToAnsi(RES->A1_FAX),oFont12)
	endif
	oPrn:Say(0610,1650,"Prazo de Pagto:",oFont12N)
	oPrn:Say(0610,1965,OemToAnsi(RES->E4_DESCRI),oFont12)
	//oPrn:Say(0610,1895,OemToAnsi(substr(SC5->C5_MENPED,24,23)),oFont12)
	oPrn:Say(0660,0100,"E-Mail:"	,oFont12N)
	oPrn:Say(0660,0295,OemToAnsi(RES->A1_EMAIL),oFont12)
	//oPrn:Say(0660,1650,"CNPJ/CPF:",oFont12N)
	//oPrn:Say(0660,1895,Alltrim(SA1->A1_CGC),oFont12)
	oPrn:Say(0710,0100,"Desconto:"	,oFont12N)
	/*oPrn:Say(0710,0310,transform(SC5->C5_DESC1,'@E 99.99'),oFont12)
	oPrn:Say(0710,0510,transform(SC5->C5_DESC2,'@E 99.99'),oFont12)
	oPrn:Say(0710,0710,transform(SC5->C5_DESC3,'@E 99.99'),oFont12)
	oPrn:Say(0710,0910,transform(SC5->C5_DESC4,'@E 99.99'),oFont12)
	oPrn:Say(0710,1110,transform(SC5->C5_DESCAV,'@E 99.99'),oFont12)*/
	//oPrn:Say(0710,1650,"INSCR.EST.:",oFont12N)
	//oPrn:Say(0710,1895,Alltrim(SA1->A1_INSCR),oFont12)
	//oPrn:Say(0760,1650,"Prazo de Pagto:",oFont12N)
	//oPrn:Say(0760,1965,OemToAnsi(SE4->E4_DESCRI),oFont12)

	oPrn:Say(0810,0100,"Representante:"	,oFont12N)
	oPrn:Say(0810,0380,OemToAnsi(RES->C5_VEND1),oFont12)
	oPrn:Say(0810,0545,OemToAnsi(RES->A3_NREDUZ),oFont12)
	//oPrn:Say(0810,0980,transform(SC5->C5_COMIS1,'@E 99.99%'),oFont12)
	oPrn:Say(0810,1210,"Região:",oFont12N)
	oPrn:Say(0810,1350,OemToAnsi(RES->A1_REGIAO),oFont12)
	oPrn:Say(0810,1650,"Fone:",oFont12N)
	oPrn:Say(0810,1895,OemToAnsi(RES->A3_TEL),oFont12)

	//box do aviso
	oPrn:Box(0930,2400,1120,50)
	oPrn:Say(1000,850,"ITENS EM FALTA NO MOMENTO!",	oFont16N)
	/*oPrn:Say(1000,120,"Os itens abaixo relacionados foram excluídos do seu pedido e serão cancelados automaticamente.",	oFont16N)
	oPrn:Say(1050,120,"Se desejar manter o pedido, será necessário confirmar através de fax pelo 0800 560 0500.",	oFont16N)*/

	//box dos produtos
	/*
	oPrn:Box(0930,0050,1000,2390)
	oPrn:Say(0940,0060,"Seq"		,oFont12N)
	oPrn:Say(0940,0180,"Codigo"		,oFont12N)
	//oPrn:Say(0940,0500,"GT"		,oFont12N)
	//oPrn:Say(0940,0570,"Descricao"		,oFont12N)
	oPrn:Say(0940,0500,"Descricao"		,oFont12N)
	//oPrn:Say(0940,1515,"TES"	,oFont12N)
	oPrn:Say(0940,1445,"Pedido"	,oFont12N)
	oPrn:Say(0940,1615,"UN"		,oFont12N)
	//oPrn:Say(0940,1710,"Peso"		,oFont12N)
	oPrn:Say(0940,1845,"Quant."	,oFont12N)
	oPrn:Say(0940,2005,"Prc Uni."	,oFont12N)
	oPrn:Say(0940,2205,"Prc Total"	,oFont12N)
	*/
	oPrn:Box(1170,0050,1240,2390)
	oPrn:Say(1180,0060,"Seq"		,oFont12N)
	oPrn:Say(1180,0180,"Codigo"		,oFont12N)
	oPrn:Say(1180,0500,"Descricao"		,oFont12N)
	oPrn:Say(1180,1445,"Pedido"	,oFont12N)
	oPrn:Say(1180,1615,"UN"		,oFont12N)
	oPrn:Say(1180,1845,"Quant."	,oFont12N)
	oPrn:Say(1180,2005,"Prc Uni."	,oFont12N)
	oPrn:Say(1180,2205,"Prc Total"	,oFont12N)

return


