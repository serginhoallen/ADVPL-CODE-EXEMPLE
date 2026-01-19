#include "Protheus.ch" 
#include "RwMake.ch"

/*
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPrograma  ³BOLETO  ºAtualizado ³Filipe Bertol   º Data ³  04/09/12     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß±±
±±ºDesc.     ³ Emissão da boleta de cobrança com codigo de barras, nosso  º±±
±±º          ³ numero e linha digitavel conforme manual dos Bancos        º±±
±±º          ³ Este rdmake foi desenvolvido de modo a ser generico e servir±±
±±º          ³ para impressão do boleto de todos os bancos, bastando apenas±±
±±º          ³ que inclus-se os calculos que forem espeficios a cada banco.±±
±±º          ³ Para isto existem estruturas case de para se tratar o banco ±±
±±º          ³ em uso no momento.                       				   ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ - ARGOS - Banco do Brasil, Bradesco e Itaú                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/

User Function BOLETO()

SetPrvt("DV_NNUM,DV_BARRA,CBARRA,LINEDIG,NFI,NFF")
SetPrvt("SERIE,BANCO,NUMBOLETA,NDIGITO,PEDACO,CHAVE")
SetPrvt("FATORVCTO,B_CAMPO,CHAVE,NCONT,CCAMPO,I")
SetPrvt("NVAL,DEZENA,RESTO,NCONT,CPESO,RESULT")
SetPrvt("ARQ,CGRUPO,PERG")
SetPrvt("TIT,DESC1,DESC2,DESC3,ORDEM")
SetPrvt("TAMANHO,FILTIMP,ARETURN,AINFO,NLASTKEY,CSTRING")
SetPrvt("WNREL,TELA,BANCO,SERIE,NFI,NFF")
SetPrvt("CSAVSCR1,CSAVCUR1,CSAVROW1,CSAVCOL1,CCAMPO,NDIGITO")
SetPrvt("NCONT,XI,NVAL,CPESO,RESTO,APERGUNTAS")
SetPrvt("NXZ,NXY,cgrupo,xrow,Nvia,Nnumero,nDespBanc,nValSE1")

Private aDados := {}

// Variaveis da boleta
Private M->DV_NNUM   := SPACE(1)
Private M->DV_BARRA  := SPACE(1)
Private M->cBARRA    := ""
Private M->LineDig   := ""
Private M->NumBoleta := ""
Private M->nDigito   := ""
Private M->Pedaco    := ""
Private M->Nome_Bco  := ""
Private M->Ag_Conta  := ""
Private M->FatorVcto := ""
Private M->Cod_Comp  := ""
Private M->Carteira  := ""
Private M->Aceite    := ""
Private LineDig      := ""
Private cLocPgto     := ""
Private cDtVenc      := ""
Private cDtEmis      := ""
Private cDtVenc      := ""
Private cNosNume     := ""
Private nMultatit    := 0
Private cEspDoc      := ""
Private cImpress     := ""

//Paramentros de Impressao
Private M->NFi       := Space(9)
Private M->NFf       := Space(9)
Private M->Serie     := Space(3)
Private M->Banco     := Space(3)
Private M->BancoAux  := Space(3)
Private M->Ag        := Space(5)
Private M->CC        := Space(10)

//Cadastro de Clientes
DbSelectArea("SA1")
DbSetOrder(1)

aPerg := {}
cPerg := "BOLETO"

//..  Grupo    Ordem    Perguntas            Variavel  Tipo Tam Dec  Variavel  GSC   F3      Def01    Def02  Def03 Def04  Def05
aAdd( aPerg , { "01", "Da NF .........?" , "mv_ch1", "C", 09 , 0 ,"MV_PAR01","G" ,"   ", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "02", "Ate a NF ......?" , "mv_ch2", "C", 09 , 0 ,"MV_PAR02","G" ,"   ", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "03", "Serie  ........?" , "mv_ch3", "C", 03 , 0 ,"MV_PAR03","G" ,"   ", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "04", "Banco .........?" , "mv_ch4", "C", 03 , 0 ,"MV_PAR04","G" ,"SEE", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "05", "Agencia........?" , "mv_ch5", "C", 05 , 0 ,"MV_PAR05","G" ,"   ", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "06", "Conta .........?" , "mv_ch6", "C", 10 , 0 ,"MV_PAR06","G" ,"   ", "       ","     ","   ","   ","    "} )
aAdd( aPerg , { "07", "SubConta ......?" , "mv_ch7", "C", 03 , 0 ,"MV_PAR07","G" ,"   ", "       ","     ","   ","   ","    "} )

DbSelectArea("SX1")
DbSetOrder(1)

//Compatibilidade de versoes: 7, 8.11 e 10
cPerg := Pad(cPerg,Len(SX1->X1_GRUPO))

For NN := 1 To Len( aPerg )
	IF !DbSeek(cPerg + aPerg[nn,01] )
		RecLock("SX1",.T.)
		Replace X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14]
		MsUnLock()
	EndIF
Next

IF !Pergunte("BOLETO",.T.)
	Return
Else
	M->NFi       := mv_Par01
	M->NFf       := mv_Par02
	M->Serie     := mv_Par03
	M->Banco     := mv_Par04

	Processa( {|| BoletaOK() },"Gerando Boleto !" )

EndIF

Return() 

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BoletaOK    ºAutor  ³         º Data ³  08/17/12            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BoletaOK()

Local lfimpage  :=.f.

Private cTxtPro   := ""
Private cBanco    := ""
Private cAg       := ""
Private cCta      := ""
Private cConvenio := ""
Private cSubCta   := ""
Private cCarteira := ""

// ***** Variáveis cridas para a query na tabela de bancos *****
Private cNumBco  := ""

Pergunte("BOLETO",.F.)

cBanco  := MV_PAR04
cAg     := MV_PAR05
cCta    := MV_PAR06
cSubCta := MV_PAR07

oFont1     := TFont():New("Arial"           	  ,09,08,,.F.,,,,,.F.)  //Titulos dos Campos
oFont2     := TFont():New("Arial"           	  ,09,10,,.T.,,,,,.F.)  //Conteudo dos Campos
oFont3     := TFont():New("Arial"           	  ,09,09,,.T.,,,,,.F.)  //Criado para o Nosso Numero
oFont3Bold := TFont():New("Arial Black"		      ,09,14,,.T.,,,,,.F.)  //Nome do Banco
oFont4     := TFont():New("Arial"      	          ,09,12,,.T.,,,,,.F.)  //Dados do Recibo de Entrega
oFont5     := TFont():New("Arial"      	  		  ,09,18,,.T.,,,,,.F.)	//Codigo de Compensação do Banco
oFont6     := TFont():New("Arial"      			  ,09,14,,.T.,,,,,.F.)	//Codigo de Compensação do Banco
oFont7     := TFont():New("Arial" 		          ,09,10,,.T.,,,,,.F.)  //Conteudo dos Campos em Negrito
oFont8     := TFont():New("Arial"   		      ,09,09,,.T.,,,,,.F.)	//Dados do Cliente
oFont9     := TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)	//Linha Digitavel
oFont10    := TFont():New("Arial"                 ,09,08,,.T.,,,,,.F.)	//Linha Digitavel

cImpress := ""
oPrn := TMSPrinter():New()
oprn:Setup()   
cImpress := oPrn:PrinterName()

DbSelectArea("SE1")

cQuery := " SELECT * "
cQuery += " FROM "  + RetSqlName("SE1")               	
cQuery += " WHERE E1_FILIAL    =   '"     + xFilial('SE1') + "' AND "
cQuery += "       E1_PREFIXO   =   '"     + M->Serie       + "' AND "
cQuery += "       E1_NUM       >=  '"     + M->NFi         + "' AND "
cQuery += "       E1_NUM       <=  '"     + M->NFf          + "' AND "
cQuery += "       E1_TIPO    IN ( 'NF','DP','FT') AND "
cQuery += "	      D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TEMP",.T.,.T.)

TcSetField( "TEMP", "E1_Emissao" , "D", 8, 0 )
TcSetField( "TEMP", "E1_VencRea" , "D", 8, 0 )

DbSelectArea("TEMP")  //NF de Entrada //E1_VencRea
DbGoTop()
If !Eof()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o código do convênio para os bancos BB e Banrisul.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SEE")
	SEE->( DbSetOrder(1) ) // EE_FILIAL + EE_CODIGO + EE_AGENCIA + EE_CONTA + EE_SUBCONTA
	DbGoTop()
	If !SEE->( DbSeek(xFilial("SEE") + PadR(cBanco, TamSx3("EE_CODIGO")[1]) + PadR(cAg, TamSx3("EE_AGENCIA")[1]) + PadR(cCta, TamSx3("EE_CONTA")[1]) + PadR(cSubCta, TamSx3("EE_SUBCTA")[1])))
		
		MsgAlert( "Atencao: O código do convênio não Cadastrado, favor verificar." )
		Return Nil
	
	Else
		
		If M->Banco == "001"
		
			cConvenio := StrZero(Val(Substr(SEE->EE_CODEMP, 1, 8)), 8)
		
		ElseIf M->Banco == "237"
		
			cConvenio := StrZero(Val(Substr(SEE->EE_CODEMP, 1, 7)), 7)
		
		EndIf    
	
	EndIf
	
	If Empty(TEMP->E1_NUMBCO)
		
		If M->BANCO == "341" //Itaú
			
			M->NumBoleta := GetMv("MV_SEQITAU") // ***** Parametro criado para guardar o Numero do Boleto do Banco Itau *****
			
			If Len(alltrim(M->NumBoleta)) == 8  // ***** Verifica se o sequencial possui 8 caracteres *****
				
				M->NumBoleta := Soma1( M->NumBoleta )
				RecLock("SX6",.F.) // ***** Regrava o SX6 com o ultimo numero utilizado *****
				SX6->X6_CONTEUD := Alltrim(M->NumBoleta)
				MsUnlock()
		   
		    Else
		    	
		    	MsgAlert( "O número do boleto do banco Itaú deve possuir 8 digitos, favor corrigir para poder imprimir." )
		    	Return Nil
		   
		    EndIf
		
		ElseIf M->BANCO == "001" //Banco do Brasil
			
		  		M->NumBoleta := alltrim(GetMv("MV_SEQBB"))// ***** Parametro criado para guardar o Numero do Boleto do Banco do Brasil *****
						
				If Len(alltrim(M->NumBoleta)) == 9 // ***** Verifica se o sequencial possui 10 caracteres *****
					
					M->NumBoleta := Soma1( M->NumBoleta )
					RecLock("SX6",.F.)// ***** Regrava o SX6 com o ultimo numero utilizado *****
					SX6->X6_CONTEUD := Alltrim(M->NumBoleta)
					MsUnlock()
					
					M->NumBoleta :=  Alltrim(cConvenio) + Alltrim(M->NumBoleta) // **** Nosso numero -> convenio + sequencial *****
				
				Else  
			    
			    	MsgAlert( "O número do boleto do banco do Brasil deve possuir 9 digitos, favor corrigir para poder imprimir." )
			    	Return Nil
			    
			    EndIf

		ElseIf M->BANCO == "237" //Bradesco
			
		  		M->NumBoleta := alltrim(GetMv("MV_SEQBRAD"))// ***** Parametro criado para guardar o Numero do Boleto do Bradesco *****
						
				If Len(alltrim(M->NumBoleta)) == 11 // ***** Verifica se o sequencial possui 11 caracteres *****
					
					M->NumBoleta := Soma1( M->NumBoleta )
					RecLock("SX6",.F.)// ***** Regrava o SX6 com o ultimo numero utilizado *****
					SX6->X6_CONTEUD := Alltrim(M->NumBoleta)
					MsUnlock()
					
					M->NumBoleta := Alltrim(M->NumBoleta) // **** Nosso numero -> sequencial *****
				
				Else  
			    
			    	MsgAlert( "O número do boleto do banco Bradesco deve possuir 11 digitos, favor corrigir para poder imprimir." )
			    	Return Nil
			    
			    EndIf
		
		EndIf

	Else
		
		// ***** REIMPRESSAO - NOSSO NUMERO *****
		M->NumBoleta := AllTrim(TEMP->E1_NUMBCO)

	Endif

	If M->Banco $ "001/341/237"
	
		SEE->( DbSetOrder(1) ) // EE_FILIAL + EE_CODIGO + EE_AGENCIA + EE_CONTA + EE_SUBCONTA
		If !SEE->( DbSeek(xFilial("SEE") + PadR(cBanco, TamSx3("EE_CODIGO")[1]) + PadR(cAg, TamSx3("EE_AGENCIA")[1]) + PadR(cCta, TamSx3("EE_CONTA")[1]) + PadR(cSubCta, TamSx3("EE_SUBCTA")[1]))) //If !SEE->( DbSeek(xFilial("SEE") + cBanco + cAg + cCta + cSubCta ))
			
			MsgAlert( "Atencao: Carteira não Cadastrada no sistema, favor verificar nos parâmetros de banco." )
			Return Nil
		
		Else
		
			cCarteira := AllTrim(SEE->EE_CARTEIR)
		
		EndIf 
	
	EndIf
	

	//Cadastro de Contas a Receber
	//Posicionar no titulo Incial do Paramentro
	ProcRegua( Val( M->NFf) -  Val( M->NFi) )
	
	While !Eof()

		IncProc()
		
		If !Empty( TEMP->E1_PORTADO ) //Se preenchido porque ja foi impresso....
		
			If M->Banco <> TEMP->E1_PORTADO
		
				MsgAlert( "Ja foi emitido o boleto desse titulo: " + TEMP->E1_Prefixo +"/"+TEMP->E1_Num + " , no banco: " + TEMP->E1_PORTADO )
				DbSkip()
				Loop
		
			EndIf
		
		EndIf
		
		DadosBol()
		
		oprn:StartPage()
		
		// ***** Texto Local de Pagamento *****
		If M->Banco == "341" // 341 - Itau

			cLocPgto := Upper("Até o vencimento, preferencialmente no Itaú. Após o vencimento, somente no Itaú.")

		ElseIf M->Banco == "001" // 001 - Branco do Brasil

			cLocPgto := Upper("Pagavél em qualquer banco até o vencimento.")

		ElseIf M->Banco == "237" // 237 - Bradesco

			cLocPgto := Upper("Pagavél preferencialmente nas agências Bradesco.")

		EndIf 
		
		//......................1 parte.......................................		
		If M->Banco == "001"
			oprn:SayBitmap(030, 0100, "logoBB.bmp", 0300, 0070)
		ElseIf M->Banco == "237"
			oprn:SayBitmap(030, 0100, "Bradesc.bmp", 0300, 0070)
		ElseIf M->Banco == "341"
			oPrn:Say(030, 0100, M->Nome_Bco, oFont3Bold , 100)  //nome banco	
		EndIf
		
		oprn:say(010,1170,"Vencimento"                   ,oFont1     , 100)  //vencimento
		oprn:say(0010,1570,"Autenticação Mecânica"       ,oFont1     , 100)
		oprn:say(0010,1920,"Recibo do Sacado"            ,oFont1     , 100)
		oprn:say(0040,1170,cDtVenc                       ,oFont8     , 100)  //data vencimento
		
		oPrn:Line(0009, 1500, 0009, 2200) //linha
		oPrn:Box(0009 , 1150, 0100, 1500) //box vencimento
		oPrn:Box(0100 , 0100, 0350, 1500) //box inicio e fim
		oPrn:Box(0180 , 0100, 0270, 0500) //box agencia
		oPrn:Box(0180 , 0500, 0270, 0830) //box nosso numero
		oPrn:Box(0180 , 0830, 0270, 1150) //box numero dodocuemento
		oPrn:Box(0180 , 1150, 0270, 1500) //box valor do documento
		
		oprn:say(0100,0120,"Cedente"                        ,oFont1,100) //cedente
		oprn:say(0130,0120,SM0->M0_NomeCom                  ,oFont2,100) //nome do cedente
		oprn:say(0190,0120,"Agência/Código Cedente"         ,oFont1,100)
		oprn:say(0190,0520,"Nosso Número"                   ,oFont1,100)
		oprn:say(0190,0850,"Número do Documento"            ,oFont1,100)
		oprn:say(0190,1170,"Valor do Documento (R$)"        ,oFont1,100)
		oprn:say(00220,0120,M->Ag_Conta                     ,oFont7,100) //AGENCIA/COIDGO CEDENTE
		
		If M->Banco == "001"
			oprn:say(00220, 0500, cNosNume, oFont3, 100) //nosso numero
		Else
			oprn:say(00220, 0520, cNosNume, oFont2, 100) //nosso numero
		EndIf
		
		oprn:say(00220,0850,alltrim(TEMP->E1_NUM) + " - " + alltrim(TEMP->E1_PARCELA),oFont2,100) //NUMERO DO DOCUMENTO //oprn:say(00220,0850,TEMP->E1_PREFIXO + " " + TEMP->E1_NUM + " " + TEMP->E1_PARCELA,oFont2,100) //NUMERO DO DOCUMENTO
		oprn:say(00220,1170,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100) //VALOR
		oprn:say(0280,0120,"Sacado"                         ,oFont1,100) //SACADO
		oprn:say(0310,0120,SA1->A1_NOME                     ,oFont8,100) //NOME
		oprn:say(00370,0010,Replicate("-",1800)             ,oFont1,100)
		
		//..................fim da 1 parte..................................
	   
		//Calculo do Digito do Codigo de Barras
		BarraDV()
		
		// Compor a barra com o Digito verificador
		If M->Banco $ "001/341/237" // Banco do Brasil/Itaú
			M->CodBarras := SubStr( M->B_Campo, 1, 4 ) + M->DV_BARRA + SubStr( M->B_Campo, 5 )
		EndIf	
		
		// Montar a Linha Digitavel da Boleta
		If M->Banco $ "001/341/237" // Banco do Brasil/Itaú
			MontaLinha()
		EndIf	
	                                  
		//...............2 parte do boleto.................................
		
		If M->Banco == "001"
			oprn:SayBitmap(00400, 0100, "logoBB.bmp", 0300, 0070)
		ElseIf M->Banco == "237"
			oprn:SayBitmap(00400, 0100, "Bradesc.bmp", 0300, 0070)	
		ElseIf M->Banco == "341"
			oPrn:Say(00400, 0100, M->Nome_Bco, oFont3Bold, 100)  //nome banco	
		EndIf
	
		oprn:say(00400,0600,M->Cod_Comp     ,oFont5    ,100)
		oPrn:Say(00405,0900,M->LineDig      ,oFont9    ,100)//barra de digitavel
		
		oPrn:Box(00480,0100,0560,1500)
		oPrn:Box(00480,1500,0560,2200)
		oprn:box(00560,0100,0640,1500)
		oprn:box(00560,1500,0640,2200)
		
		oprn:box(0640,0100,0720,0350)
		oprn:box(0640,0350,0720,0700)
		oprn:box(0640,0700,0720,0850)
		oprn:box(0640,0850,0720,1060)
		oprn:box(0640,1060,0720,1500)
		oprn:box(0640,1500,0720,2200)
		
		oprn:box(0720,0100,0800,0350)
		oprn:box(0720,0350,0800,0500)
		oprn:box(0720,0500,0800,0650)
		oprn:box(0720,0650,0800,1060)
		oprn:box(0720,1060,0800,1500)
		oprn:box(0720,1500,0800,2200)
		
		oprn:box(0800,1500,0880,2200)
		oprn:box(0800,0100,1320,1500)
		oprn:box(0880,1500,0960,2200)
		oprn:box(0960,1500,1040,2200)
		oprn:box(1040,1500,1120,2200)
		oprn:box(1120,1500,1320,2200)
		oprn:box(1200,0100,1380,2200)
		
		oprn:say(00480,0120,"Local de Pagamento"     ,oFont1,100)
		oprn:say(00480,1520,"Vencimento"             ,oFont1,100)
		
		If M->Banco == "341"
			oprn:say(00510, 0120, cLocPgto, oFont10, 100)
		Else
			oprn:say(00510, 0120, cLocPgto, oFont8, 100)
		EndIf

		oprn:say(00510,1950, cDtVenc                 ,oFont7,100) //DATA VENCIMENTO
		oprn:say(00560,0120,"Cedente"                ,oFont1,100)
		oprn:say(00560,1520,"Agência/Código Cedente" ,oFont1,100)
		oprn:say(00590,0120,SM0->M0_NomeCom          ,oFont2,100)
		
		if M->Banco == "001"
			oprn:say(00590, 1880, M->Ag_Conta, oFont7, 100) //AGENCIA/COIDGO CEDENTE
		else
			oprn:say(00590, 1900, M->Ag_Conta, oFont7, 100) //AGENCIA/COIDGO CEDENTE
		endif
				
		oprn:say(00640,0120,"Dt Documento"           ,oFont1,100)
		oprn:say(00640,0370,"Número do Documento"    ,oFont1,100)
		oprn:say(00640,0720,"Esp.Doc."               ,oFont1,100)
		oprn:say(00640,0870,"Aceite"                 ,oFont1,100)
		oprn:say(00640,1080,"Data Processamento"     ,oFont1,100)
		oprn:say(00640,1520,"Nosso Número"           ,oFont1,100)
		oprn:say(00670,0120,cDtEmis                  ,oFont2,100)
		oprn:say(00670,0370,alltrim(TEMP->E1_NUM) + " - " + alltrim(TEMP->E1_PARCELA),oFont2,100) //oprn:say(00670,0370,TEMP->E1_PREFIXO + " " + TEMP->E1_NUM + " " + TEMP->E1_PARCELA,oFont2,100)
		oprn:say(00670,0720,cEspDoc                  ,oFont2,100)
		oprn:say(00670,0870,M->Aceite                ,oFont2,100)
		oprn:say(00670,1090,cDtEmis                  ,oFont2,100)

		If M->Banco == "001"
			oprn:say(00670,1820,cNosNume,oFont7,100) //NOSSO NUMERO
		ElseIf M->Banco == "237"
			oprn:say(00670,1880,cNosNume,oFont7,100) //NOSSO NUMERO	    
	    Else
			oprn:say(00670,1900,cNosNume,oFont7,100) //NOSSO NUMERO
		EndIf
		
		oprn:say(00720,0120,"Uso do Banco"           ,oFont1,100)
		oprn:say(00720,0370,"Carteira"               ,oFont1,100)
		oprn:say(00720,0520,"Espécie"                ,oFont1,100)
		oprn:say(00720,0670,"Quantidade"             ,oFont1,100)
		oprn:say(00720,1090,"Valor"                  ,oFont1,100)
		oprn:say(00720,1520,"(=) Valor do Documento" ,oFont1,100)
		oprn:say(00750,370,M->Carteira               ,oFont2,100)
		oprn:say(00750,520,"R$"                      ,oFont2,100)
		
		oprn:say(00750,1950,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100) //VALOR
		
		oprn:say(00800,0120,"Instruções(Todas as informações deste bloqueto são de exclusiva responsabilidade do cedente)" ,oFont1,100)
		oprn:say(00800,1520,"(-) Desconto/Abatimento" ,oFont1,100)
		oprn:say(00880,1520,"(-) Outras Deduções"     ,oFont1,100)
		oprn:say(00970,1520,"(+) Mora/Multa"          ,oFont1,100)
		oprn:say(001040,1520,"(+) Outros Acréscimos"  ,oFont1,100)
		oprn:say(001120,1520,"(=) Valor Cobrado"      ,oFont1,100)
				
		//Atenção: Caso queira imprimir observações na boleta, utilizar as linhas abaixo
		//oprn:say(01500,0120,"Protestar em 15 dias apos o vencimento.",oFont2,100)
		//oprn:say(01540,0120,"Apos o Vencimento cobrar Multa de R$ " + Transform(SE1->E1_Multa,"@E 999,999.99"),oFont2,100)
		oprn:say(00880,0120,"Apos o Vencimento cobrar Multa de R$:" + Transform(nMultaTit,"@E 999,999.99"),oFont2,100)
		oprn:say(00940,0120,"Apos o Vencimento cobrar Juros/Mora de R$:" + Transform(TEMP->E1_ValJur,"@E 999,999.99") + "  por dia de atraso.",oFont2,100)

		oprn:say(001050,0120, "DEPOSITO BANCARIO NÃO QUITA ESTE BOELTO", oFont2, 100)
				
		oprn:say(001200,0120,"Sacado"               ,oFont1,100)  //SACADO
		oprn:say(001200,0250,SA1->A1_NOME           ,oFont8,100)  //NOME
		
		IF Len(Trim(SA1->A1_CGC)) < 14
			oprn:say(001200,1200,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont8,100)   //CGC
		Else
			oprn:say(001200,1200,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
		EndIF
		
		oprn:say(001240,0250,SA1->A1_END + " " + SA1->A1_BAIRRO                 ,oFont8,100)
		oprn:say(001280,0250,SA1->A1_CEP + " " + SA1->A1_MUN + " " + SA1->A1_EST,oFont8,100)
		
		oprn:say(001340,0120,"Sacador/Avalista"     ,oFont1,100)
		oprn:say(001340,1520,"Cód.Baixa"            ,oFont1,100)
		oprn:say(001340,1720,"Autenticação Mecânica",oFont1,100)
		
		If Alltrim(cImpress) == "PDFCreator"//pdf
	        MSBAR("INT25",11.8,1.3,a,oprn,.F.,,.T.,0.025,1.2,NIL,NIL,NIL,.F.)     //codigo de barra
	        nPosi:=0
		Else //lazer
		   MSBAR("INT25",12.2,1.3,M->CodBarras,oprn,.F.,,.T.,0.025,1.2,NIL,NIL,NIL,.F.)     //codigo de barras
		   nPosi:=0
		EndIf
		oprn:say(001560+nPosi,0010,Replicate("-",1800)    ,oFont1,100)
		
		//...............................fim da 2 parte do boleto

		DbSelectArea("TEMP")
		dbskip()
		
		If Empty(TEMP->E1_NUM)
			Loop
		EndIf
	
		If !Empty( TEMP->E1_PORTADO ) // Se preenchido porque ja foi impresso....
			If M->Banco <> TEMP->E1_PORTADO
				MsgAlert( "Ja foi emitido o boleto desse titulo: " + TEMP->E1_Prefixo +"/"+TEMP->E1_Num + " , no banco: " + TEMP->E1_PORTADO )
				DbSkip()
			EndIf
		EndIf
		
		DadosBol()
		
		//..........Inicio da terceira parte do boleto......................///
		oPrn:Line(1621+nPosi,1500,1621+nPosi,2200)//linha
		
		oPrn:Box(1621+nPosi,1150,1720+nPosi,1500)//box do vencimento
		oPrn:Box(1720+nPosi,0100,1980+nPosi,1500)//box do cedente ate passando nome do cliente
		oPrn:Box(1810+nPosi,0100,1890+nPosi,0500)//box agencia
		oPrn:Box(1810+nPosi,0500,1890+nPosi,0830)//box nosso numero
		oPrn:Box(1810+nPosi,0830,1890+nPosi,1150)//box numero do documento
		oPrn:Box(1810+nPosi,1150,1890+nPosi,1500)//box valor do documento
		
//		oPrn:SayBitmap(1630+nPosi,0100,"logoBB.bmp"                    ,oFont3Bold,100) //nome banco //oPrn:Say(1630+nPosi,0100,M->Nome_Bco                    ,oFont3Bold,100) //nome banco

		oprn:say(1620+nPosi,1170,"Vencimento"                   ,oFont1    ,100) //vencimento
		oprn:say(1620+nPosi,1570,"Autenticação Mecânica"        ,oFont1    ,100)
		oprn:say(1620+nPosi,1920,"Recibo do Sacado"             ,oFont1    ,100)
		oprn:say(1660+nPosi,1170,cDtVenc                        ,oFont8    ,100) //data vencimento
		oprn:say(1720+nPosi,0120,"Cedente"                      ,oFont1    ,100) //cedente
		oprn:say(1750+nPosi,0120,SM0->M0_NomeCom                ,oFont2    ,100) //nome do cedente
		
		oprn:say(1810+nPosi,0120,"Agência/Código Cedente"       ,oFont1    ,100)
		oprn:say(1810+nPosi,0520,"Nosso Número"                 ,oFont1    ,100)
		oprn:say(1810+nPosi,0850,"Número do Documento"          ,oFont1    ,100)
		oprn:say(1810+nPosi,1170,"Valor do Documento (R$)"      ,oFont1    ,100)
		oprn:say(1840+nPosi,0120,M->Ag_Conta                    ,oFont7    ,100) //AGENCIA/COIDGO CEDENTE
		oprn:say(1840+nPosi,0520,cNosNume                       ,oFont2    ,100) //nosso numero
		
		oprn:say(00220,0850,TEMP->E1_NUM + " - " + TEMP->E1_PREFIXO,oFont2,100) // oprn:say(1840+nPosi,0850,TEMP->E1_PREFIXO + " " + TEMP->E1_NUM + " " + TEMP->E1_PARCELA,oFont2,100) //NUMERO DO DOCUMENTO
		oprn:say(1840+nPosi,1170,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100) //VALOR
		
		oprn:say(1900+nPosi,0120,"Sacado"                       ,oFont1    ,100)  //SACADO
		oprn:say(1930+nPosi,0120,SA1->A1_NOME                   ,oFont8    ,100)  //NOME
		oprn:say(2000+nPosi,0010,Replicate("-",1800)            ,oFont1,    100)
		
		//.............Fim da tecera parte do boleto
		
		//Calculo do Digito do Codigo de Barras
		BarraDV()
		
		//Compor a barra com o Digito verificador
		If M->Banco $ "001/341/237" //Banco do Brasil / Itaú / Bradesco
			M->CodBarras := SubStr( M->B_Campo, 1, 4 ) + M->DV_BARRA + SubStr( M->B_Campo, 5 )
		EndIf	
		
		//Montar a Linha Digitavel da Boleta
		If M->Banco $ "001/341/237" //Banco do Brasil / Itaú / Bradesco
			MontaLinha()
		EndIf
		
		//.......................inicio da 4 parte do boleto.................................................
		//oPrn:SayBitmap(002070+nPosi,0100,"logoBB.bmp",oFont3Bold,100) //oPrn:Say(002070+nPosi,0100,M->Nome_Bco,oFont3Bold,100)
		oprn:say(002072+nPosi,0600,M->Cod_Comp,oFont5    ,100)
		
		//Impressão da Linha Digitavel
		oPrn:Say(002075+nPosi,0900,M->LineDig,oFont9,100)
		
		oPrn:Box(002130+nPosi,0100,2210+nPosi,1500)
		oPrn:Box(002130+nPosi,1500,2210+nPosi,2200)
		oprn:box(002210+nPosi,0100,2290+nPosi,1500)
		oprn:box(002210+nPosi,1500,2290+nPosi,2200)
		
		oprn:box(002290+nPosi,0100,2370+nPosi,0350)
		oprn:box(002290+nPosi,0350,2370+nPosi,0700)
		oprn:box(002290+nPosi,0700,2370+nPosi,0850)
		oprn:box(002290+nPosi,0850,2370+nPosi,1060)
		oprn:box(002290+nPosi,1060,2370+nPosi,1500)
		oprn:box(002290+nPosi,1500,2370+nPosi,2200)
		
		oprn:box(002370+nPosi,0100,2450+nPosi,0350)
		oprn:box(002370+nPosi,0350,2450+nPosi,0500)
		oprn:box(002370+nPosi,0500,2450+nPosi,0650)
		oprn:box(002370+nPosi,0650,2450+nPosi,1060)
		oprn:box(002370+nPosi,1060,2450+nPosi,1500)
		oprn:box(002370+nPosi,1500,2450+nPosi,2200)
		
		oprn:box(002450+nPosi,1500,2530+nPosi,2200)
		oprn:box(002450+nPosi,0100,2970+nPosi,1500)
		oprn:box(002530+nPosi,1500,2610+nPosi,2200)
		oprn:box(002610+nPosi,1500,2690+nPosi,2200)
		oprn:box(002690+nPosi,1500,2770+nPosi,2200)
		oprn:box(002770+nPosi,1500,2970+nPosi,2200)
		oprn:box(002850+nPosi,0100,3035+nPosi,2200)
		
		oprn:say(002130+nPosi,0120,"Local de Pagamento"     ,oFont1,100)
		oprn:say(002130+nPosi,1520,"Vencimento"             ,oFont1,100)

 		If M->Banco == "341"
			oprn:say(002160+nPosi, 0120, cLocPgto, oFont10, 100)
		Else
			oprn:say(002160+nPosi, 0120, cLocPgto, oFont8, 100)
		EndIf
	
		oprn:say(002160+nPosi,1950,cDtVenc                  ,oFont7,100)
		oprn:say(002210+nPosi,0120,"Cedente"                ,oFont1,100)
		oprn:say(002210+nPosi,1520,"Agência/Código Cedente" ,oFont1,100)
		oprn:say(002240+nPosi,0120,SM0->M0_NomeCom          ,oFont2,100)
		oprn:say(002240+nPosi,1900,M->Ag_Conta              ,oFont7,100)
		oprn:say(002290+nPosi,0120,"Dt Documento"           ,oFont1,100)
		oprn:say(002290+nPosi,0370,"Número do Documento"    ,oFont1,100)
		oprn:say(002290+nPosi,0720,"Esp.Doc."               ,oFont1,100)
		oprn:say(002290+nPosi,0870,"Aceite"                 ,oFont1,100)
		oprn:say(002290+nPosi,1080,"Data Processamento"     ,oFont1,100)
		oprn:say(002290+nPosi,1520,"Nosso Número"           ,oFont1,100)
		oprn:say(002320+nPosi,0120,cDtEmis                  ,oFont2,100)
		
		oprn:say(002320+nPosi,0370,Alltrim(TEMP->E1_PREFIXO +" "+ TEMP->E1_NUM +" "+TEMP->E1_PARCELA),oFont2,100)
		
		oprn:say(002320+nPosi,0720,cEspDoc                  ,oFont2,100)
		oprn:say(002320+nPosi,0870,M->Aceite                ,oFont2,100)
		oprn:say(002320+nPosi,1090,cDtEmis                  ,oFont2,100)

		oPrn:say(002320+nPosi,1900,cNosNume,oFont7,100) //NOSSO NUMERO
		
		oprn:say(002370+nPosi,0120,"Uso do Banco"           ,oFont1,100)
		oprn:say(002370+nPosi,0370,"Carteira"               ,oFont1,100)
		oprn:say(002370+nPosi,0520,"Espécie"                ,oFont1,100)
		oprn:say(002370+nPosi,0670,"Quantidade"             ,oFont1,100)
		oprn:say(002370+nPosi,1090,"Valor"                  ,oFont1,100)
		oprn:say(002370+nPosi,1520,"(=) Valor do Documento" ,oFont1,100)
		oprn:say(002400+nPosi,0370,M->Carteira              ,oFont2,100)
		oprn:say(002400+nPosi,0520,"R$"                     ,oFont2,100)
		
		oprn:say(02400+nPosi,1950,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100)
		
		oprn:say(002450+nPosi,0120,"Instruções(Todas as informações deste bloqueto são de exclusiva responsabilidade do cedente)" ,oFont1,100)
		oprn:say(002450+nPosi,1520,"(-) Desconto/Abatimento",oFont1,100)
		oprn:say(002530+nPosi,1520,"(-) Outras Deduções"    ,oFont1,100)
		oprn:say(002610+nPosi,1520,"(+) Mora/Multa"         ,oFont1,100)
		oprn:say(002690+nPosi,1520,"(+) Outros Acréscimos"  ,oFont1,100)
		oprn:say(002770+nPosi,1520,"(=) Valor Cobrado"      ,oFont1,100)
		
		//Atenção: Caso queira imprimir observações na boleta, utilizar as linhas abaixo
		//Atenção: Coloque aqui o codigo dos demais Bancos
		//oprn:say(02540,0120,"Protestar em 15 dias apos o vencimento.",oFont2,100)
		//oprn:say(02580,0120,"Apos o Vencimento cobrar Multa de R$ " + Transform(SE1->E1_Multa,"@E 999,999.99"),oFont2,100)
		
		oprn:say(02530+nPosi,0120,"Apos o Vencimento cobrar Multa de R$:" + Transform(nMultaTit,"@E 999,999.99"),oFont2,100)
		oprn:say(02580+nPosi,0120,"Apos o Vencimento cobrar Juros/Mora de R$:" + Transform(TEMP->E1_ValJur,"@E 999,999.99") + "  por dia de atraso.",oFont2,100)
		
		//oprn:say(02720+nPosi,0120, "DEPOSITO BANCARIO NÃO QUITA ESTE BOELTO", oFont2, 100)
		
		oprn:say(002850+nPosi,0120,"Sacado"    ,oFont1,100)
		oprn:say(002850+nPosi,0250,SA1->A1_NOME,oFont8,100)
		
		IF Len(Trim(SA1->A1_CGC)) < 14
			oprn:say(002850+nPosi,1200,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont8,100)
		Else
			oprn:say(002850+nPosi,1200,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
		EndIF
		
		oprn:say(002890+nPosi,0250,SA1->A1_END + ' ' + SA1->A1_BAIRRO              ,oFont8,100)
		oprn:say(002930+nPosi,0250,SA1->A1_CEP + ' ' + SA1->A1_MUN + ' ' + SA1->A1_EST,oFont8,100)
		
		oprn:say(002990+nPosi,0120,"Sacador/Avalista"     ,oFont1,100)
		oprn:say(002990+nPosi,1100,"Cód.Baixa"            ,oFont1,100)
		oprn:say(002990+nPosi,1300,"Autenticação Mecânica",oFont1,100)
		oprn:say(002990+nPosi,1650,"FICHA DE COMPENSAÇÃO" ,oFont1,100)
		
		 IF cImpress == "PDFCreator" // pdf 
	     	MSBAR("INT25",25.8,1.3,M->CodBarras,oprn,.F.,,.T.,0.025,1.2,NIL,NIL,NIL,.F.)
		Else  //lazer
		  MSBAR("INT25",26.2,1.3,M->CodBarras,oprn,.F.,,.T.,0.025,1.2,NIL,NIL,NIL,.F.)
		EndIf
		
		//..............fim da 4 parte do boleto................................/////////
		/*/Documentação da Função de Código de Barras
		//+-----------+------------+-------+---------------------+------+----------+
		//| Função    |MSBAR       | Autor |                     | Data |  04/03   |
		//|-----------+------------+-------+---------------------+------+----------|
		//|Descrição  | Imprime codigo de barras                                   |
		//|-----------+------------------------------------------------------------|
		//|Parametros | 01 cTypeBar String com o tipo do codigo de barras          |
		//|           | "EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"                 |
		//|           | "INT25","MAT25,"IND25","CODABAR" ,"CODE3_9"                |
		//|           | 02 nRow	   Numero da Linha em centimentros                 |
		//|           | 03 nCol	   Numero da coluna em centimentros	               |
		//|           | 04 cCode   String com o conteudo do codigo             |
		//|           | 05 oPr	   Objeto Printer                                  |
		//|           | 06 lcheck  Se calcula o digito de controle                |
		//|           | 07 Cor 	   Numero  da Cor, utilize a "common.ch"           |
		//|           | 08 lHort   Se imprime na Horizontal                    |
		//|           | 09 nWidth   Numero do Tamanho da barra em centimetros      |
		//|           | 10 nHeigth  Numero da Altura da barra em milimetros        |
		//|           | 11 lBanner  Se imprime o linha em baixo do codigo          |
		//|           | 12 cFont	 String com o tipo de fonte                    |
		//|           | 13 cMode	 String com o modo do codigo de barras CODE128 |
		//|-----------+------------------------------------------------------------|
		//| Uso      | Impressão de etiquetas c¢digo de Barras para HP e Laser     |
		//+----------+-------------------------------------------------------------+
		*/

		DbSelectArea("TEMP")
		DbSkip()
		oprn:endpage()
		//lfimpage := .t.
		
	EndDo
	TEMP->(DbCloseArea())

Else

	TEMP->(DbCloseArea())
	MsgBox("Titulo não Encontrado, verifique os paramentros digitados!!")
	Return Nil

EndIF

//Para Obter um preview da impressão, desabilite a linha abaixo
oprn:PREVIEW()

//oPrn:Print()

oprn:end()

Ms_Flush()

Return()

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³dadosBol    ºAutor  ³                  º Data ³  08/17/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dados do Boleto.                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DadosBol()

Local nVal := 0 

Private cBco      := ""
Private cCodBar1  := ""
Private cCodBar2  := ""
Private dDtBase	  := ctod("07/10/1997") 
Private cCodBco   := ""
Private	cAgencia  := ""
Private	cDvAge    := ""
Private	cNumCon   := ""
Private	cDvCta    := ""
Private cNumBco   := ""

//Posicionar no Cliente
DbSelectArea("SA1")
DbSetOrder(1)
DbGoTop()
DbSeek(xFilial("SA1") + TEMP->E1_CLIENTE + TEMP->E1_LOJA)

nValImp := 0

cQuery  := " SELECT SUM( E1_VALOR ) VALTOTIMP "
cQuery  += " FROM "  + RetSqlName("SE1")
cQuery  += " WHERE E1_FILIAL    = '" + xFilial('SE1')    	+ "' AND "
cQuery  += "       E1_PREFIXO   = '" + TEMP->E1_Prefixo   	+ "' AND "
cQuery  += "       E1_NUM       = '" + TEMP->E1_Num       	+ "' AND "
cQuery  += "       E1_PARCELA   = '" + TEMP->E1_Parcela     + "' AND "
cQuery  += "       E1_CLIENTE   = '" + TEMP->E1_Cliente   	+ "' AND "
cQuery  += "       E1_LOJA      = '" + TEMP->E1_Loja      	+ "' AND "
cQuery  += "       E1_EMISSAO   = '" + Dtos(TEMP->E1_Emissao) + "' AND "
cQuery  += "       E1_TIPO    IN ( 'IN-','IR-','PI-','CF-','CS-', 'IS-' ) AND " // irrf ,pis, cofins, csll, ISS
cQuery  += "	      D_E_L_E_T_ <> '*' "
cQuery  := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"VALIMP",.T.,.T.)

If !Eof()
	nValImp := VALIMP->VALTOTIMP
EndIf

VALIMP->( DbCloseArea() )

// ***** Define o valor do titulo *****
nValSE1 := ( TEMP->E1_VALOR - TEMP->E1_DECRESC - nValImp )

// ***** Calcula o Valor dos Juros para todos os Titulos *****
nTxJur   := GetMv("MV_TXPER") // ***** percentual de juros ao dia *****
nJuroDia := (( nValSE1 * nTxJur ) / 100 )

// ***** Calcula o Valor das Multa para todos os Titulos *****
//nTxMulta  := GetMv("MV_MULTA")
//nMultaTit := ( ( nValSE1 * nTxMulta ) / 100 )

DbSelectArea("SE1")
DbGoTo( TEMP->r_e_c_n_O_)
RecLock("SE1",.F.)
SE1->E1_ValJur := nJuroDia
MsUnLock()

// ***** Calcular o DV do N.Numero (1a. Impressão) ou buscar no arquivo(reimpressão) -> variavel "M->DV_NNUM" *****
NNumDV()

If Empty(TEMP->E1_NUMBCO)

	// ****** Grava o Numero Bancario no Titulo *****
	DbSelectArea("SE1")
	DbGoTo( TEMP->r_e_c_n_O_)
	RecLock("SE1",.F.)
	SE1->E1_NUMBCO  := AllTrim(M->NumBoleta)
	SE1->E1_PORTADO := M->Banco
	MsUnlock()

EndIf 

cQuery := " SELECT EE_CODIGO, EE_AGENCIA, EE_DVAGE, EE_CONTA, EE_DVCTA, EE_SUBCTA FROM " + RetSqlName("SEE")
cQuery += " WHERE EE_FILIAL = '" + xFilial('SEE')    	+ "' AND "
cQuery += "     EE_CODIGO   = '" + alltrim(cBanco)    	+ "' AND " 
cQuery += "	    D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)

If !Eof()

	cCodBco  := TRB->EE_CODIGO
	cAgencia := TRB->EE_AGENCIA
	cDvAge   := TRB->EE_DVAGE
	cNumCon  := TRB->EE_CONTA
	cDvCta   := TRB->EE_DVCTA
	
	if cCodBco == "001"
	
		cNumBco := Upper("Banco do Brasil")
	
	Elseif cCodBco == "341"
	
		cNumBco := "Banco Itaú S.A"
	
	Elseif cCodBco == "237"
	
		cNumBco := Upper("Bradesco")
	
	endif

EndIf

TRB->(DbCloseArea())

//Atenção: Acrescentar aqui os codigos dos demais bancos
If M->Banco == "001" // Banco do Brasil
		
		M->Nome_Bco := AllTrim(cNumBco)
		M->Cod_Comp := "|" + alltrim(cCodBco) + "-9|"
		M->Ag_Conta := alltrim(cAgencia) + alltrim(cDvAge) + " / " + cConvenio
		M->Carteira := cCarteira
		M->Aceite   := "N"

ElseIf M->Banco == "341" // Itau
		
		M->Nome_Bco := AllTrim(cNumBco)
		M->Cod_Comp := "|" + alltrim(cCodBco) + "-7|"

		if Empty(alltrim(cDvAge)) .And. Empty(alltrim(cDvCta))
			
			M->Ag_Conta := alltrim(cAgencia) + alltrim(cDvAge) + "/" + alltrim(cNumCon) + alltrim(cDvCta)
		
		elseif Empty(alltrim(cDvAge))
		
			M->Ag_Conta := alltrim(cAgencia) + alltrim(cDvAge)  + "/" + alltrim(cNumCon) + "-" + alltrim(cDvCta)
		
		elseif Empty(alltrim(cDvCta))
		
			M->Ag_Conta := alltrim(cAgencia) + "-" + alltrim(cDvAge) + "/" + alltrim(cNumCon) + alltrim(cDvCta)
		
		else
		
			M->Ag_Conta := alltrim(cAgencia) + "-" + alltrim(cDvAge) + "/" + alltrim(cNumCon) + "-" + alltrim(cDvCta)		
		
		endif
		
		M->Carteira := cCarteira
		M->Aceite   := ""

ElseIf M->Banco == "237" //Bradesco
		
		M->Nome_Bco := AllTrim(cNumBco)
		M->Cod_Comp := "|" + alltrim(cCodBco) + "-2|"

		if Empty(alltrim(cDvAge)) .And. Empty(alltrim(cDvCta))
		
			M->Ag_Conta := alltrim(cAgencia) + alltrim(cDvAge) + "/" + alltrim(cNumCon) + alltrim(cDvCta)
		
		elseif Empty(alltrim(cDvAge))
		
			M->Ag_Conta := alltrim(cAgencia) + alltrim(cDvAge)  + "/" + alltrim(cNumCon) + "-" + alltrim(cDvCta)
		
		elseif Empty(alltrim(cDvCta))
		
			M->Ag_Conta := alltrim(cAgencia) + "-" + alltrim(cDvAge) + "/" + alltrim(cNumCon) + alltrim(cDvCta)
		
		else
		
			M->Ag_Conta := alltrim(cAgencia) + "-" + alltrim(cDvAge) + "/" + alltrim(cNumCon) + "-" + alltrim(cDvCta)		
		
		endif
		
		M->Carteira := cCarteira
		M->Aceite   := "N"
		
EndIf

cDtVenc := DtoC(TEMP->E1_VencRea)
cDtEmis := DtoC(TEMP->E1_EMISSAO)

If Len( AllTrim( cDtVenc ) ) ==  8 //dd/mm/aa
	cDtVenc := SubStr(cDtVenc,1,6) + "20" + SubStr(cDtVenc,7,2)
EndIf

If Len( AllTrim( cDtEmis ) ) ==  8 //dd/mm/aa
	cDtEmis := SubStr(cDtEmis,1,6) + "20" + SubStr(cDtEmis,7,2)
EndIf

cNosNume := ""

//Coloque aqui os demais bancos
If M->Banco == "001" //Banco do Brasil
	cNosNume := M->NumBoleta + M->DV_NNUM
ElseIf M->Banco == "341" //Banco Itau
	cNosNume := M->Carteira + "/" + M->NumBoleta + "-" + M->DV_NNUM
ElseIf M->Banco == "237" //Bradesco
	cNosNume := M->Carteira + "/" + M->NumBoleta + "-" + M->DV_NNUM
EndIf

//Esp.Doc
cEspDoc := ""
If TEMP->E1_PREFIXO == "DES"	
	cEspDoc := "ND"
Else
	cEspDoc := "DS"
EndIf

//Terceira parte do Boleto
M->FatorVcto := Str( ( TEMP->E1_VencRea - Ctod("07/10/1997") ),4 )

cBco := ""

//Montagem do Codigo de Barras da Boleta
//Atenção: Coloque aqui os codigos dos demais bancos
If M->BANCO == "001" // Banco do Brasil

	cBco := "BB"    
	//CODIGO DE BARRAS COM CONVENIO -> Modelo de Formatação de Código de Barras para Convênios acima de 1.000.000
	M->B_Campo := alltrim(cBanco) + "9" + M->FatorVcto
	M->B_Campo += StrZero(nValSE1 * 100, 10) + "000000" + M->Numboleta + cCarteira

ElseIf M->BANCO == "341" // Banco Itau
	
	cBco       := "ITAU"
	M->B_Campo := alltrim(cBanco) + "9" + M->FatorVcto
	M->B_Campo += StrZero(nValSE1 * 100, 10)
	M->B_Campo += cCarteira
	M->B_Campo += Alltrim(Substr(M->NumBoleta, 1, 8)) + M->DV_NNUM
	M->B_Campo += Alltrim(cAgencia) + Alltrim(cDvAge) + Alltrim(cNumCon) + Alltrim(cDvCta)
	M->B_Campo += "000"
	
ElseIf M->BANCO == "237" // Bradesco
	
	cBco       := "BRADESCO"
	M->B_Campo := alltrim(cBanco) + "9" + M->FatorVcto
	M->B_Campo += StrZero(nValSE1 * 100, 10)
	M->B_Campo += StrZero(Val(cAgencia), 4) + cCarteira 
	M->B_Campo += M->Numboleta + StrZero(Val(Substr(cConvenio, 1, 7)), 7) + "0"

EndIf

Return()

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/
//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*
//                              F U N Ç Õ E S                         			    *               
//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*

//Montagem da Linha Digitavel                                  |
Static Function MontaLinha()

M->LineDig := ""
M->nDigito := ""
M->Pedaco  := ""

//Atenção: Acrescentar aqui os codigos dos demais bancos
If M->Banco $ "001|341|237" // Banco do Brasil / ITAU 
	
	M->LineDig := ""
	M->nDigito := ""
	M->Pedaco  := ""
	
	//Primeiro Campo
	//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
	M->Pedaco := Substr(M->CodBarras,01,03) + Substr(M->CodBarras,04,01) + Substr(M->CodBarras,20,5)
	DV_LINHA()                       `
	
	M->LineDig := Substr(M->CodBarras,1,4)+Substr(M->CodBarras,20,1)+"."+Substr(M->CodBarras,21,4) + M->nDigito + Space(2)
	
	//Segundo Campo
	M->Pedaco  := Substr(M->CodBarras,25,10)
	DV_LINHA()
	M->LineDig += Substr(M->Pedaco,1,5)+"."+Substr(M->Pedaco,6,5)+ M->nDigito+Space(2)
	
	//Terceiro Campo
	M->Pedaco  := Substr(M->CodBarras,35,10)
	DV_LINHA()
	M->LineDig += Substr(M->Pedaco,1,5)+"."+Substr(M->Pedaco,6,5) + M->nDigito + Space(2)
	
	//Quarto Campo
	M->LineDig +=  M->DV_BARRA + Space(2)
	
	//Quinto Campo
	M->LineDig  += M->FatorVcto + StrZero(nValSE1*100,10)

EndIf
	
Return 

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

//Calculo do Digito da Linha Digitavel
Static Function DV_LINHA()

//Atenção: Acrescentar aqui os codigos dos demais bancos

If M->Banco $ "001/341/237" //Banco do Brasil / Itaú / Bradesco
	
	nCont  := 0
	Peso   := 2
	
	For i := Len(M->Pedaco) to 1 Step -1
		
		If M->Peso == 3
			M->Peso := 1
		Endif
		
		If Val(SUBSTR(M->Pedaco,i,1))*M->Peso >= 10
			nVal  := Val(SUBSTR(M->Pedaco,i,1)) * M->Peso
			nCont := nCont+(Val(SUBSTR(Str(nVal,2),1,1))+Val(SUBSTR(Str(nVal,2),2,1)))
		Else
			nCont:=nCont+(Val(SUBSTR(M->Pedaco,i,1))* M->Peso)
		Endif
		
		M->Peso := M->Peso + 1
	Next
	
	M->Dezena  := Substr(Str(nCont,2),1,1)
	M->Resto   := ( (Val(Dezena)+1) * 10) - nCont
   
	If M->Resto   == 10
		M->nDigito := "0"
	Else
		M->nDigito := Str(M->Resto,1)
	Endif
		
EndIf

Return()        

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

//Calculo do Digito Verificador do Nosso Numero
Static Function NNumDV()

//Atenção: Acrescentar aqui os codigos dos demais bancos

// Banco do Brasil
If M->BANCO $ "001/237"
	
	M->nCont := 0
	M->cPeso := 9
	
	For i := 11 To 1 Step -1
		M->nCont := M->nCont + (Val(SUBSTR(M->NumBoleta,i,1))) * M->cPeso
		M->cPeso := M->cPeso - 1
		If M->cPeso == 1
			M->cPeso := 9
		Endif
	Next
	M->Resto := ( M->nCont % 11 )
	If M->Resto < 10
		M->DV_NNUM := Str(Resto,1)
	Else
		M->DV_NNUM := "X"
	EndIf
	
ElseIf M->BANCO == "341" //Itau
	
	cNossNum :=   '020782928109' + Alltrim(M->NumBoleta) //agencia/conta(s/dac)/carteira/nosso num
	
	cMult    := '1212121212121212121212121212121212121212121212121212121'
	nSoma    := 0
	nSubSoma := 0
	
	For nJ:=1 To Len(cNossNum)
		nSubSoma:=(Val(Substr(cNossNum,nJ,1)) * Val(Substr(cMult,nJ,1)))
		If nSubSoma >=10
			
			cSubSoma:=Alltrim(Str(nSubSoma,3))
			nSubSoma:=0
			For nS:=1 to Len(cSubSoma)
				nSubSoma+=Val(Substr(cSubSoma,Ns,1))
			Next
		EndIf
		nSoma += nSubSoma
	Next
	
	nResto:=nSoma%10
	
	IF nResto==10
		M->DV_NNUM := '1'
	Elseif nResto==0
		M->DV_NNUM := '0'
	Else
		M->DV_NNUM := Str(10-nResto,1)
	EndIf
	
EndIf

Return()

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

//Calculo do Digito do Codigo de Barras
Static Function BarraDV()

//Atenção: Coloque aqui o codigo dos demais bancos

If M->BANCO $ "001|356|237" // Banco do Brasil / Banco Real
	
	M->nCont := 0
	M->cPeso := 2
	For i := 43 To 1 Step -1
		M->nCont := M->nCont + ( Val( SUBSTR( M->B_Campo,i,1 )) * M->cPeso )
		M->cPeso := M->cPeso + 1
		If M->cPeso >  9
			M->cPeso := 2
		Endif
	Next
	M->Resto  := ( M->nCont % 11 )
	M->Result := ( 11 - M->Resto )
	If M->Result == 10 .or. M->Result == 11
		M->DV_BARRA := "1"
	Else
		M->DV_BARRA := Str(M->Result,1)
	EndIf
	
ElseIf M->BANCO == "341" // ITAU
	
	M->nCont := 0
	cMult    := "4329876543298765432987654329876543298765432"
	For i := 1 to Len(M->B_Campo) // deve ser 43
		M->nCont += (Val( SubStr( M->B_Campo, i, 1 ) ) * Val(Substr(cMult,i,1)))
	Next
	M->Resto := ( M->nCont % 11 )
	M->Result := ( 11 - M->Resto )
	If M->Result == 0 .or. M->Result == 1 .or. M->Result > 9
		M->DV_BARRA := "1"
	Else
		M->DV_BARRA := Str( M->Result, 1 )
	EndIf
	
EndIf

Return()

/*
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/
