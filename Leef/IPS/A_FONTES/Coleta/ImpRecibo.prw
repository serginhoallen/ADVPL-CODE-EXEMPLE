/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MTroca    ³ Autor ³ Joao Mattos           ³ Data ³12/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±³Descricao ³ Marca/Desmarca list e atualiza valores.                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MTroca( nItem, aVetor, oValComp )                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Item                                              ³±±
±±³          ³ ExpA01 = Array do List                                     ³±±
±±³          ³ ExpO01 = objeto do campo valor para ser atualizado refresh ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp01 - Logico -                                          ³±±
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
User Function ImpRecibo( _aRecibo )

Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE titulo 	 := "Recibo"
PRIVATE nLastKey := 0
Private nTotal	 := 0
Private nSubTot	 := 0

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
//oPrn:setPaperSize()
oPrn:Setup()
//oPrn:SetLandscape() //Paisagem
oPrn:SetPortrait() //Retrato
//oPrn:StartPage()

cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt        := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

oPrn:StartPage()

//primeira via

nLin := 110

cBitMap := "ipsLogo.Bmp"
nCont   := 0

For nJM := 1 to Len(_aRecibo)

	If nCont > 0
		oPrn:EndPage()
		oPrn:StartPage()
		nLin := 110
	EndIf
    
    nCont += 1
    
	For nI := 1 to 2 	

		oPrn:SAYBITMAP(nLin,0110,cBITMAP,0450,0190)
		
		dataHora := Time()

		oPrn:Say(nLin,0800,DtoC( dDataBase),oFont12)
		nLin += 50

		oPrn:Say(nLin,0800,dataHora,oFont12)
		nLin += 200
		
		oPrn:Say(nLin,0100,"RECIBO No. " + GetMv("IP_RECIBSD")            ,oFont10N)
		nLin += 100
		


		nValor := _aRecibo[nJM][1]

		cNomeEmp := AllTrim( sm0->m0_nomecom )
		cDesc    := "Recebemos de " + cNomeEmp + ", o valor liquido de " 
		cDesc2   := "( " + Extenso( nValor) + " ) referente "
		cDesc3   := "SALDO DEVEDOR, cfe. Acerto RC " + _aRecibo[nJM][4] + "."
		
//		oPrn:Say(nLin,1200," NR.: " + OemToAnsi(ZF8->ZF8_Num)               ,		   oFont14N )
//		nLin+=050

		oPrn:Say(nLin,1200," R$" + Transform(  nVALOR  ,"@E 9,999,999.99")  ,   		oFont14N )
		nLin+=150

		oPrn:Say(nLin,0100,OemToAnsi(cDesc),									        oFont08 )
		nLin+=050

		oPrn:Say(nLin,0100,OemToAnsi(cDesc2),									        oFont08 )    
		nLin+=100 

		oPrn:Say(nLin,0100,OemToAnsi(cDesc3),									        oFont10N )    
		nLin+=100 

		oPrn:Say(nLin,1000,"Alvorada " + cDataImpressao,oFont08)
		nLin+=100 
		
		oPrn:Say(nLin,0100,"ESCRITÓRIO - " + AllTrim(_aRecibo[nJM][2]) + "-" + AllTrim(_aRecibo[nJM][3]), oFont10N )    
		nLin+=100 

		oPrn:Say(nLin,0100,"AD. " + AllTrim(_aRecibo[nJM][5]) + " / " + AllTrim(Transform(_aRecibo[nJM][6],"@E 999,999,999.99") ), oFont10N )    
		nLin+=100 

        If nI == 1
			nLin+= 300
			oPrn:Say(nLin,050,replicate("_" ,110), 						         oFont08)
			nLin+=150
		Else
			nLin+= 100
			oPrn:Say(nLin,200, " << CÓPIA >>" , 						         oFont22N)
			
		EndIf	

//		If !Empty( ZF8->ZF8_BancoD ) .And. Val( ZF8->ZF8_BancoD ) > 0                            
//			cDeposito := "Deposito Banco: " + ZF8->ZF8_BancoD + " , Agencia: " + ZF8->ZF8_AgencD + ZF8->ZF8_DvAgeD + " , Conta: " + Trim(ZF8->ZF8_NumCoD) +"-" +ZF8->ZF8_DvConD
//			oPrn:Say(nLin,0100,cDeposito                                            ,	   oFont10 )		
//		EndIf 
		
//		nLin+=100 
//		If !Empty( ZF8->ZF8_Hist ) 
//			oPrn:Say(nLin,0100,Upper(ZF8->ZF8_Hist)       ,	   oFont10 )		
//		EndIf 
		
//		nLin+=150
//		oPrn:Say(nLin,1000,replicate("-" ,70),	        						         oFont08)
//		nLin+=050
//		oPrn:Say(nLin,1050,"Assinatura do Coletor",                                      oFont08)
//		nLin+=050
	
//		dbSelectArea("SA2")
//		dbSetOrder(1)
//		dbSeek(xFilial("SA2")+ZF8->ZF8_CODFor+ZF8->ZF8_LOJA)
//        cNomeFor := SA2->A2_Nome 
//        cNomeMot := SA2->A2_Nome                          
        
	    //Verifica o Tipo do Fornecedor/Motorista
//	    If SA2->A2_IdFor == "2" //2=Terceiro 
	    
//		    If !Empty( SA2->A2_Transp )// Encontrou a Transportadora do Fornecedor
		     	
//			    DbSelectarea("SA4")
//				DbSetOrder(1)
//			    DbSeek( xFilial("SA4") + SA2->A2_Transp )
//				If !Empty( SA4->A4_FORNECE ) .And. !Empty( SA4->A4_LOJA )
//					cForPA := SA4->A4_FORNECE
//					cLjPa  := SA4->A4_LOJA
//					cNomeFor := Posicione("SA2",1, xFilial("SA2") + cForPA + cLjPA  , "A2_NOME" )
//				EndIf
//		    EndIf
//	    EndIf
			
//		oPrn:Say(nLin,1000,cNomeFor ,                            oFont08)
//	    nLin+=050
//		oPrn:Say(nLin,1000,cNomeMot ,                         oFont08)
//		nLin+=050


    Next
		
Next nJM

oPrn:EndPage()
oPrn:Preview()

RestArea( aArea )

Return Nil
