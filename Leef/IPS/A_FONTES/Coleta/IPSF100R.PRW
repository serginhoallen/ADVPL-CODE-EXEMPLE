#Include "Protheus.Ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSF100R  ³ Autor ³ Joao Mattos           ³ Data ³02/08/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±³Descricao ³ Impressao de Recibo.                                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ u_IPSF100R( _aRecibo )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA01 = Array                                             ³±±
±±³          ³          Elemento 01 = Valor Saldo Devedor                 ³±±
±±³          ³          Elemento 02 = Código do Fornecedor                ³±±
±±³          ³          Elemento 03 = Nome do Fornecedor                  ³±±
±±³          ³          Elemento 04 = Número da Coleta                    ³±±
±±³          ³          Elemento 05 = Número do Adiantamento              ³±±
±±³          ³          Elemento 06 = Valor do Adiantamento               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSF100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function IPSF100R( _aRecibo )

Local aArea          := GetArea()
Local cDia           := SubStr(DtoS(dDataBase),7,2)
Local cMes           := SubStr(DtoS(dDataBase),5,2)
Local cAno           := SubStr(DtoS(dDataBase),1,4)
Local cMesExt        := MesExtenso(Month(dDataBase))
Local cDataImpressao := cDia+" de "+cMesExt+" de "+cAno
Local cBitMap        := "ipsLogo.Bmp"
Local nCont          := 0
Local nJM            := 0
Local nI             := 0
Local dataHora       := Time()
Local nValor         := 0
Local cNomeEmp       := AllTrim( sm0->m0_nomecom )
Local cDesc          := "" 
Local cDesc2         := ""
Local cDesc3         := ""
Local cNumRecibo     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE titulo 	 := "Recibo"

PRIVATE cTitulo  := "Impressão de recibo de pagamento"
PRIVATE oPrn     := NIL
PRIVATE oFont1   := NIL
PRIVATE oFont2   := NIL
PRIVATE oFont3   := NIL
PRIVATE oFont4   := NIL
PRIVATE oFont5   := NIL
PRIVATE oFont6   := NIL
Private nLastKey := 0
Private nLin     := 0

// _aRecibo
// Elemento 01 = Valor Saldo Devedor
// Elemento 02 = Código do Fornecedor
// Elemento 03 = Nome do Fornecedor
// Elemento 04 = Número da Coleta
// Elemento 05 = Número do Adiantamento
// Elemento 06 = Valor do Adiantamento

// Teste de impressao
//Default _aRecibo := { { 97.76, "02030406", "FORNECEDOR 001", "002929", "830101", 2000.00 }, { 999.99, "72030407", "FORNECEDOR x002", "003030", "840202", 4000.00 } }
// Fim Teste de impressao

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,12 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,05 OF oPrn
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
oFont22N := TFont():New("Arial",22,22,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.F.,.T.)
oFont06N := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do lay-out / impressao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetPortrait() //Retrato

oPrn:StartPage()

nLin  := 110
nCont := 0

For nJM := 1 to Len( _aRecibo )

	If nCont > 0
		oPrn:EndPage()
		oPrn:StartPage()
		nLin := 110
	EndIf
    
    nCont      += 1
    cNumRecibo := Soma1 ( GetMv("IP_RECIBSD") )
    PutMV ( "IP_RECIBSD", cNumRecibo )
    
	For nI := 1 to 2 	

		oPrn:SAYBITMAP(nLin,0110,cBITMAP,0450,0190)

		oPrn:Say(nLin,0880, cNomeEmp,oFont12)
		nLin += 50

		oPrn:Say(nLin,0700, AllTrim(SM0->M0_ENDCOB) + " - " + ALLTRIM(SM0->M0_BAIRCOB) + " - " + ALLTRIM(SM0->M0_CIDCOB) + " - " + ALLTRIM(SM0->M0_ESTCOB) + " - Brasil"  ,oFont12)
		nLin += 50

		oPrn:Say(nLin,0800, "Caixa Postal 69 - CEP " + TRANSFORM(SM0->M0_CEPCOB,"@R 99999-999") + " - Fone: (51) 3201-6050"   ,oFont12)
		nLin += 50

		oPrn:Say(nLin,0880, "Fax: (51) 3201-6100 - www.ips.ind.br"  ,oFont12)

		nLin += 200
		
		oPrn:Say(nLin,0100,"RECIBO No. " + cNumRecibo             ,oFont10N)
		nLin += 100

		nValor := _aRecibo[nJM][1]
		
		cDesc    := "Recebemos de " + cNomeEmp + ", o valor liquido de " 
		cDesc2   := "( " + Extenso( nValor) + " ) referente " 
		cDesc3   := "SALDO DEVEDOR, cfe. Acerto RC " + _aRecibo[nJM][4] + "."
		
		oPrn:Say(nLin,1200," R$" + Transform(  nVALOR  ,"@E 9,999,999.99")  ,   		oFont14N )
		nLin+=150

		oPrn:Say(nLin,0100,OemToAnsi(cDesc),									        oFont08 )
		nLin+=050

		oPrn:Say(nLin,0100,OemToAnsi(cDesc2),									        oFont08 )    
		nLin+=050 

		oPrn:Say(nLin,0100,OemToAnsi(cDesc3),									        oFont10N )    
		nLin+=100 

		oPrn:Say(nLin,1000,"Alvorada " + cDataImpressao + ".",oFont08)
		nLin+=100 
		                    
		oPrn:Say(nLin,0800, SUBSTR(_aRecibo[nJM][2],1,6) + "/" + RIGHT(_aRecibo[nJM][2],2) + "-" + AllTrim(_aRecibo[nJM][3]), oFont10N )    
		nLin+=100 

		oPrn:Say(nLin,0900,"AD. " + AllTrim(_aRecibo[nJM][5]) + " / " + AllTrim(Transform(_aRecibo[nJM][6],"@E 999,999,999.99") ), oFont10N )    
		nLin+=100 

        If nI == 1

			nLin+= 300
			oPrn:Say(nLin,050,replicate("_" ,160), 						         oFont08)
			nLin+=150
		Else

			nLin+= 100
			oPrn:Say(nLin,200, " << CÓPIA >>" , 						         oFont22N)
		EndIf	
    Next
Next nJM

oPrn:EndPage()
oPrn:Preview()

RestArea( aArea )

Return Nil
