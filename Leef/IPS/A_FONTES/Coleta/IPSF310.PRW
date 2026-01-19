//#INCLUDE "RWMAKE.CH"
//#include "TbiConn.ch"
//#include "TbiCode.ch"
//#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
//#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IPS   	³ Autor ³ Ulisses               ³ Data ³23.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de Recibo					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Especifico IPS                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IPSF310( _cAdiant , _cAdiant2 , _nTipo )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg := NIL
LOCAL cString	:= "SE2"
PRIVATE titulo 	:= "Recibo de pagamento"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= PADR("IPSF30M",10)
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0

//AjustaSx1()
ValidPerg()	                        

If _cAdiant == Nil 
	If ! Pergunte(cPerg,.T.)
		Return
	Endif
Else
	Pergunte(cPerg,.f.)	
    Mv_Par01 := _cAdiant
    Mv_Par02 := _cAdiant2
    Mv_Par03 := _nTipo                          
    Mv_Par04 := CtoD("01/01/2005")
    Mv_Par05 := CtoD("31/12/2049")
    

EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					  		³
//³ mv_par01				// Numero da PT                   		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Impressão de recibo de pagamento"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private nLin := 0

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

ReciboI()

//oPrn:EndPage()
//oPrn:End()
 

Return



STATIC FUNCTION ReciboI()

cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno
cTotal:= 0 // Total do relatorio

oPrn:StartPage()
//oPrn:Box( 005,2000,010,4000)     // BORDA GERAL DO FORMULARIO


//primeira via

nLin := 110

cBitMap := "ipsLogo.Bmp"
//oPrn:SAYBITMAP(0110,0110,cBITMAP,0450,0190)


//dbSelectArea("SE2")
//dbSetOrder(1)
//dataHora:=Time()                    
//oPrn:Say(110,0800,DtoC( dDataBase),oFont08)
//oPrn:Say(160,0800,dataHora        ,oFont08)

//oPrn:Say(350,0100,"RECIBO DE PAGAMENTO"           ,oFont08)
//nLin:=0450

nCont := 0
    
/*
dbSelectArea("ZF8")
dbSetOrder(1)
DbSeek(xFilial("ZF8") + mv_par01 ) //+mv_par02)
While !Eof() .And. ZF8->ZF8_NUM	>= mv_par01 .And. ZF8->ZF8_NUM	<= mv_par02

	If ZF8->ZF8_DtEmis < mv_par04 .Or. ZF8->ZF8_DtEmis > mv_par05
	     DbSkip()
	     Loop
	EndIf
*/

cQuery := " SELECT R_E_C_N_O_ FROM " + RetSqlName("ZF8") 
cQuery += " WHERE ZF8_FILIAL = '" + xFilial("ZF8") + "'"
cQuery += "   AND ZF8_NUM    >= '" + Mv_Par01       + "'" 
cQuery += "   AND ZF8_NUM    <= '" + Mv_Par02       + "'"
cQuery += "   AND ZF8_DTEMIS >= '" + DtoS(Mv_Par04) + "'"	
cQuery += "   AND ZF8_DTEMIS <= '" + DtoS(Mv_Par05) + "'"	
cQuery += "   AND D_E_L_E_T_ = ''"   
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TEMP",.F.,.T.)  
DbGoTop()
While !Eof()                              
                                                                                           
	DbSelectArea("ZF8")
	DbGoto( TEMP->R_E_C_N_O_ )	          
          
	If nCont > 0
		oPrn:EndPage()
		oPrn:StartPage()
		nLin := 110
	EndIf
    
    nCont += 1
    
	For nI := 1 to 2 	

		oPrn:SAYBITMAP(nLin,0110,cBITMAP,0450,0190)
		
		dataHora:=Time()
		oPrn:Say(nLin,0800,DtoC( dDataBase),oFont12)
		nLin += 50
		oPrn:Say(nLin,0800,dataHora,oFont12)
		
		nLin += 200
		
		oPrn:Say(nLin,0100,"RECIBO DE PAGAMENTO"           ,oFont10N)
		nLin += 100
		

		nValor := ZF8->ZF8_VLRTIT

		cNomeEmp := AllTrim( sm0->m0_nomecom )
		If MV_PAR03 = 1
			cDesc := "Recebi(emos) de " + cNomeEmp + ", referente a adiantamento p/coleta de oleos usados, nesta data e " 
		ElseIf MV_PAR03 = 2
			cDesc:= " Recebi(emos) de " +cNomeEmp + ", referente a adiantamento p/ quitação de aluguel do Veículo , nesta data e " 
		Else
			cDesc:= " Recebi(emos) de " +cNomeEmp + ", referente a adiantamento p/ quitação do Recibo de pagamento de carga , nesta data e " 
		Endif                                                                   
		
		cDesc2:= " valor de R$: " + Transform( nValor  ,"@E 9,999,999.99")
		cDesc2 += " ( " + Extenso( nValor) + " )"
		
		
		oPrn:Say(nLin,1200," NR.: " + OemToAnsi(ZF8->ZF8_Num)               ,		   oFont14N )
		nLin+=050
		oPrn:Say(nLin,1200," R$" + Transform(  nVALOR  ,"@E 9,999,999.99")  ,   		oFont14N )
		nLin+=150
		oPrn:Say(nLin,0100,OemToAnsi(cDesc),									        oFont08 )
		nLin+=050
		oPrn:Say(nLin,0100,OemToAnsi(cDesc2),									        oFont08 )    
		nLin+=100 
		If !Empty( ZF8->ZF8_BancoD ) .And. Val( ZF8->ZF8_BancoD ) > 0                            
			cDeposito := "Deposito Banco: " + ZF8->ZF8_BancoD + " , Agencia: " + ZF8->ZF8_AgencD + ZF8->ZF8_DvAgeD + " , Conta: " + Trim(ZF8->ZF8_NumCoD) +"-" +ZF8->ZF8_DvConD
			oPrn:Say(nLin,0100,cDeposito                                            ,	   oFont10 )		
		EndIf 
		
		nLin+=100 
		If !Empty( ZF8->ZF8_Hist ) 
			oPrn:Say(nLin,0100,Upper(ZF8->ZF8_Hist)       ,	   oFont10 )		
		EndIf 
		
		nLin+=150
		oPrn:Say(nLin,1000,replicate("-" ,70),	        						         oFont08)
		nLin+=050
		oPrn:Say(nLin,1050,"Assinatura do Coletor",                                      oFont08)
		nLin+=050
	
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+ZF8->ZF8_CODFor+ZF8->ZF8_LOJA)
        cNomeFor := SA2->A2_Nome 
        cNomeMot := SA2->A2_Nome                          
        
	    //Verifica o Tipo do Fornecedor/Motorista
	    If SA2->A2_IdFor == "2" //2=Terceiro 
	    
		    If !Empty( SA2->A2_Transp )// Encontrou a Transportadora do Fornecedor
		     	
			    DbSelectarea("SA4")
				DbSetOrder(1)
			    DbSeek( xFilial("SA4") + SA2->A2_Transp )
				If !Empty( SA4->A4_FORNECE ) .And. !Empty( SA4->A4_LOJA )
					cForPA := SA4->A4_FORNECE
					cLjPa  := SA4->A4_LOJA
					cNomeFor := Posicione("SA2",1, xFilial("SA2") + cForPA + cLjPA  , "A2_NOME" )
				EndIf
		    EndIf
	    EndIf
			
		oPrn:Say(nLin,1000,cNomeFor ,                            oFont08)
	    nLin+=050
		oPrn:Say(nLin,1000,cNomeMot ,                         oFont08)
		
		nLin+=050
		oPrn:Say(nLin,1000,"Alvorada " + cDataImpressao,oFont08)
		
        If nI == 1
			nLin+= 300
			oPrn:Say(nLin,050,replicate("_" ,110), 						         oFont08)
			nLin+=150
		Else
			nLin+= 100
			oPrn:Say(nLin,200, " << COPIA >>" , 						         oFont22N)
			
		EndIf	
    Next
		             
		
	//DbSelectArea("ZF8")
	DbSelectArea("TEMP")
	DbSkip()
EndDo
TEMP->( DbCloseArea() )

oPrn:EndPage()
oPrn:Preview()
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg º Autor ³ Fernando Mazzarolo  º Data ³  11/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas Dicionario SX1		                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
	aAdd( aPerg , { "01", "Do Adiantamento ...?"   , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"ZF8", "       "  ,"          " ,"       " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ate o Adiantamento ?"   , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"ZF8", "       "  ,"          " ,"   	 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Coleta\Quitacao\Carga ?", "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C" ,""   , "Coleta"  ,"Quitacao   " ," Carga " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Da Dt Emissao  ....?"   , "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,""   , "       "  ,"          " ,"       " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Ate Dt Emissao ....?"   , "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,""   , "       "  ,"          " ,"   	 " ,"   	   " ," ", " " ,""   ,""   })

	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
					X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()
		End
	Next
	
Return
