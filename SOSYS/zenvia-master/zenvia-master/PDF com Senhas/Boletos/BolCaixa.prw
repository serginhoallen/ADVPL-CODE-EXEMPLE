#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BOLCAIXA.PRW   ºAutor  ³SOSYS º Data ³  26/06/20   			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Emissão da boleta de cobrança com codigo de barras, nosso  º±±
±±º          ³ numero e linha digitavel conforme manual Caixa              ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Zenvia        - Banco Caixa                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function BolCaixa(lZenWS100,cNum, cPrefixo, cParcDe)

	SetPrvt("DV_NNUM,DV_BARRA,CBARRA,LINEDIG,NFI,NFF")
	SetPrvt("SERIE,BANCO,NUMBOLETA,NDIGITO,PEDACO,CHAVE,NUMPROX")
	SetPrvt("FATORVCTO,B_CAMPO,CHAVE,NCONT,CCAMPO,I,CNOSSNUM")
	SetPrvt("NVAL,DEZENA,RESTO,NCONT,CPESO,RESULT")
	SetPrvt("ARQ,CGRUPO,PERG")
	SetPrvt("TIT,DESC1,DESC2,DESC3,ORDEM")
	SetPrvt("TAMANHO,FILTIMP,ARETURN,AINFO,NLASTKEY,CSTRING")
	SetPrvt("WNREL,TELA,BANCO,SERIE,NFI,NFF")
	SetPrvt("CSAVSCR1,CSAVCUR1,CSAVROW1,CSAVCOL1,CCAMPO,NDIGITO")
	SetPrvt("NCONT,XI,NVAL,CPESO,RESTO,APERGUNTAS")
	SetPrvt("NXZ,NXY,cgrupo,xrow,Nvia,Nnumero,nDespBanc,nValSE1")
	Private aDados:= {}
	Private lPorOnde := lZenWS100
	Private cArqui := ""

	If lPorOnde == Nil 
		// Variaveis da boleta
		M->DV_NNUM   := SPACE(1)
		M->DV_BARRA  := SPACE(1)
		M->cBARRA    := ""
		M->LineDig   := ""
		M->NumBoleta := ""

		M->nDigito   := ""
		M->Pedaco    := ""

		//Paramentros de Impressao
		M->NFi       := AllTrim(cNum)//Space(9)
		M->NFf       := AllTrim(cNum)//Space(9)
		M->Serie     := AllTrim(cPrefixo)//Space(3)
		M->Parcela   := AllTrim(cParcDe)//Space(2)
		M->Banco     := "104"    //Space(3)
		M->Ag        := "2515-1"   // Space(5)
		M->CC        := "2034-6"   // Space(10)
		
      BoletaOK(3) // Gera boleto sem senha
      /*
		//Cadastro de Clientes
		DbSelectArea("SA1"); DbSetOrder(1)

		@ 00,00 TO 250,450 DIALOG oDlgX TITLE "Impressão dos Boletos de Cobrança"
		@ 05,05 TO 120,205 TITLE " Parametros "

		@ 015,008 SAY "Prefixo do Título"
		@ 030,008 SAY "Título Inicial"
		@ 045,008 SAY "Título Final"
		@ 060,008 Say "Parcela"
		@ 075,008 Say "Código do Banco"
		@ 090,008 SAY "Agencia"
		@ 105,008 SAY "Conta Corrente"

		@ 15,110 SAY "Bancos Homologados"
		@ 30,110 SAY  "104 - Caixa      "

		@ 010,060 GET M->Serie    PICTURE "@!"            //VALID !Empty(M->Serie)
		@ 025,060 GET M->NFi      PICTURE "@!"  VALID !Empty(M->NFi)
		@ 040,060 GET M->NFf      PICTURE "@!"  VALID !Empty(M->NFf)
		@ 055,060 GET M->Parcela  PICTURE "@! 99"  VALID !Empty(M->Parcela)
		@ 070,060 GET M->Banco    SIZE 10,10 when .f.//F3 "SA6"                VALID M->Banco $ "104"
		@ 085,060 GET M->Ag       SIZE 10,10 when .f.
		@ 100,060 GET M->CC       SIZE 10,35 when .f.

		@ 100,120 BMPBUTTON TYPE 01 ACTION BoletaOK()
		@ 100,160 BMPBUTTON TYPE 02 ACTION Close(oDlgX)

		ACTIVATE  DIALOG oDlgX CENTER*/
	Else 
		M->Serie   := AllTrim(cPrefixo)
		M->NFi     := AllTrim(cNum)
		M->NFf     := AllTrim(cNum)
		M->Parcela := AllTrim(cParcDe)
		M->Banco   := "104"
		M->Ag      := "2515-1"
		M->CC      := "2034-6"
		BoletaOK(1)// Gera boelto sem senha 
      cArqui := BoletaOK(2) // Gera boleto com senha 
	EndIf
Return(cArqui)

Static Function BoletaOK(nSenha)

	Local aDadosBanco := {'104','2515','2034','6','14'}
	Local cLocal      := ""
	Local cFilename   := ""
	Local aFaturas    := {}
	Local cQuery      := ""
    Local nJuroDia    := 0
    Local nI          := 0
    Local nRet       := 0
	Local aDadosEmp   := {}
	Local cRetorno := ""
   Local cSenha := ""

    Local oFont6   := TFont():New("Arial"      ,9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)
    Local oFont8c  := TFont():New("Courier New",9,10 ,.T.,.T.,5,.T.,5,.T.,.F.)
    Local oFont09  := TFont():New("Arial"      ,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
    Local oFont09n  := TFont():New("Arial"      ,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
    Local oFont10N := TFont():New("Arial"      ,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
    Local oFont16n := TFont():New("Arial"      ,9,16,.T.,.F.,5,.T.,5,.T.,.F.)
    Local oFont24  := TFont():New("Arial"      ,9,26,.T.,.T.,5,.T.,5,.T.,.F.)

    LOCAL i := 0
    Local nInd := 0
    Local nLinha := 0
    Local nLinha2 :=0
    Local nPagNum := 0

   Private aPaginas := {}
	Private xAgencia  := '2515'
	Private xConta    := '2034'
	Private xBanco    := '104'
	Private xCartCob  := '14'
	Private xCodBenef := '1103298-7'
	Private lAdjustToLegacy := .T.
	Private lDisableSetup := .T.
	Private lPreview := .T.

	If lPorOnde == Nil
		cLocal := "c:\boleto\"
      If !ExistDir( "c:\boleto" )
			
			nRet := MakeDir( "c:\boleto" )
		   
		    If nRet != 0
		         Return(.T.)
		    Endif				
		Endif    
	Else 
		cLocal := "\workflow\wsfatura\boletos\"
	EndIf

// Recebe dados da empresa para impressão
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   aDadosEmp  := {	SM0->M0_NOMECOM,;	                                     // [1]Nome da Empresa
                    SM0->M0_ENDCOB,;						                 // [2]Endereço
                    AllTrim(SM0->M0_BAIRCOB) + ", " + ;
                    AllTrim(SM0->M0_CIDCOB)  + ", " + ;
                    SM0->M0_ESTCOB,;										 // [3]Complemento
                    "CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),; 	 // [4]CEP
                    "PABX/FAX: " + SM0->M0_TEL,; 							 // [5]Telefones
                    Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),; 		 // [6]CNPJ
                    "I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999"),;// [7]Insc Estadual
                    Alltrim(SM0->M0_ENDENT)+" - "+Alltrim(SM0->M0_COMPCOB)+" - "+Alltrim(SM0->M0_BAIRCOB)+" - "+Alltrim(SM0->M0_CIDCOB)+" - "+Alltrim(SM0->M0_ESTCOB)+" CEP:"+Transform(SM0->M0_CEPENT, '@R 99999-999')} //[8]End Completo


//Cadastro de Contas a Receber
//Posicionar no titulo Incial do Paramentro

	IIF( Select('T_SE1')  !=0, T_SE1->(DbCLoseArea()  ), ) // Busca os ítens da SC6
	cQuery := "SELECT * FROM " + RetSqlName("SE1") + " WHERE D_E_L_E_T_ <> '*' AND E1_FILIAL = '"+xFilial("SE1")+"' "
	cQuery += "AND E1_NUM BETWEEN '"+AllTrim(M->NFi)+"' AND '"+AllTrim(M->NFf)+"' AND E1_PREFIXO = '"+AllTrim(M->Serie)+"' AND E1_PARCELA = '"+AllTrim(M->Parcela)+"' AND E1_ZENCTRO <> ''"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_SE1", .F., .T.)
		
	aFaturas := {} 							// Limpa Array
	WHILE T_SE1->(!EOF()) 					// Salva o Índice 1
        Aadd(aFaturas,{T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,T_SE1->E1_TIPO})
        T_SE1->(dbSkip()) 					// Próximo registro
    EndDo
	T_SE1->(dbCloseArea()) 					// Fecha a Temporária

	For nI := 1 to len(aFaturas)
	
		DbSelectArea("SE1")
		DbSetOrder(1)
		//DbGoTop()

		If !DbSeek(xFilial("SE1")+aFaturas[nI][1]+aFaturas[nI][2]+aFaturas[nI][3]+aFaturas[nI][4] )
			MsgBox("Título não encontrado, verifique os paramentros digitados.")
			Return
		Else	
			// If !( SE1->E1_TIPO $ "BO |DP " )
			//If !( SE1->E1_TIPO $ "BO |BOL |DP |NF " )
			//	//SE1->(DbSkip())
			//	Loop
			//Endif

			/*If lPorOnde == Nil // Retirada validação de portador em impressões manuais. Validação feita no Zenws100 ou manual no FA740BRW
				If !Empty( SE1->E1_NUMBCO ) //Se preenchido porque ja foi impresso....
					If M->Banco == SE1->E1_PORTADO		
						If !MsgBox("Já foi emitido o boleto desse título: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + " , no banco: " + SE1->E1_PORTADO +'. Reimprimir boleto?', 'Impressão Boleto', 'YESNO' )
							Loop
						EndIf
					Else
						MsgAlert( "Boleto impresso para o título: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + " , no banco: " + SE1->E1_PORTADO + ". Verifique." )
						Loop
					EndIf
				EndIf
         else 
            If M->Banco <> SE1->E1_PORTADO
               Return "Boleto bancario nao pertence ao banco Caixa"
            EndIf 
			EndIf*/
			//Posicionar no Cliente
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA)

         cSenha := LEFT(SA1->A1_CGC, 6)
		
			If Empty(SE1->E1_NUMBCO)
				/*M->NumBoleta := xCartCob+GetMv("MV_SEQCEF")
				M->NumProx := Soma1( GetMv("MV_SEQCEF") ) //Right("00000000" + AllTrim(Str(Val(M->NumBoleta)+1)) , 8 )
				//Regrava o SX6 com o ultimo numero utilizado
				RecLock("SX6",.F.)
				   SX6->X6_CONTEUD := Alltrim(M->NumProx)
				MsUnlock()
			
				SE1->(RecLock("SE1",.F.))
					SE1->E1_PORTADO := M->Banco
					SE1->E1_NUMBCO := M->NumBoleta
				SE1->(MsUnlock())*/
				M->NumBoleta := xCartCob + GetSxeNum("CAI","CAI010")  
	         ConfirmSx8()

            SE1->(RecLock("SE1",.F.))	
               SE1->E1_PORTADO := M->Banco
               SE1->E1_AGEDEP  := "2515"
               SE1->E1_CONTA   := "2034"
					SE1->E1_NUMBCO := M->NumBoleta
            SE1->(MsUnlock())

			Else //REIMPRESSAO - NOSSO NUMERO
				M->NumBoleta := SubStr(SE1->E1_NUMBCO,1,17)
			Endif
		
			nValImp := (SE1->E1_IRRF + SE1->E1_INSS + SE1->E1_COFINS + SE1->E1_PIS + SE1->E1_CSLL)
			
			//Define o valor do titulo
			nValSE1 := ( SE1->E1_VALOR - nValImp )
			
			//Calcula o Valor dos Juros para todos os Titulos
			nTxJur   := 0.033 //percentual de juros ao dia
			nJuroDia := (( nValSE1 * nTxJur )/ 100 )
			
			//Calcula o Valor das Multa para todos os Titulos
			nTxMulta  := 0.02 //GetMv("MV_MULTA")
			nMultaTit := ( nValSE1 * nTxMulta )
			/*If nJuroDia > 0 // Retirar?
				RecLock("SE1",.F.)
				SE1->E1_Multa  := nMultaTit
				SE1->E1_ValJur := nJuroDia
				MsUnLock()
			EndIF*/


			CB_RN_NN    := Ret_cBarra(aDadosBanco[1],aDadosBanco[2],aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],M->NumBoleta,nValSE1)
		
			//RecLock("SE1",.F.) // Retirado a gravação do DV do NN
			//	SE1->E1_NUMBCO := AllTrim(CB_RN_NN[3])
			//MsUnLock()
         If nSenha == 1
			   cFilename := "boleto_"+AllTrim(SE1->E1_PREFIXO)+"_"+AllTrim(SE1->E1_NUM)+"_"+AllTrim(SE1->E1_PARCELA)+"_portal"
         Else 
            cFilename := "boleto_"+AllTrim(SE1->E1_PREFIXO)+"_"+AllTrim(SE1->E1_NUM)+"_"+AllTrim(SE1->E1_PARCELA)
         EndIf 

         IF FILE('\workflow\wsfatura\boletos\'+StrTran( cFilename, ".rel", "" )+".pdf")
            If FERASE('\workflow\wsfatura\boletos\'+StrTran( cFilename, ".rel", "" )+".pdf") == -1
					conout('arquivo existia mas não conseguiu ser apagado: '+StrTran( cFilename, ".rel", "" )+".pdf")
				Else
				    conout('Arquivo deletado com sucesso: '+StrTran( cFilename, ".rel", "" )+".pdf")
				Endif
			EndIf
         
			lAdjustToLegacy := .T.   
			lDisableSetup  := .T.
			
         If lPorOnde == Nil
            lPreview  := .T.	
         Else 
            lPreview  := .F.	
         EndIf 
			oPrint := FWMSPrinter():New(cFilename, IMP_PDF, lAdjustToLegacy, cLocal, lDisableSetup, , , , ,.F., ,lPreview)
			oPrint:SetResolution(72) //Tamanho estipulado para a Danfe
			oPrint:SetPortrait()
			oPrint:SetPaperSize(DMPAPER_A4)
			oPrint:StartPage()     
			oPrint:cPathPDF := cLocal // Caso seja utilizada impressão em IMP_PDF 
			cDiretorio := oPrint:cPathPDF


			//Calcular o DV do N.Numero (1a. Impressão) ou buscar no arquivo(reimpressão) -> variavel "M->DV_NNUM"
			M->Nome_Bco := "CAIXA   "
			M->Cod_Comp := "|104-0|"
			M->Ag_Conta := "2515/"+xCodBenef
			M->Carteira := "14"
			M->Aceite   := "N"

            nPagNum++

            // #########################
            // Inicia uma nova página ##
            // #########################

            nInd   := 0
            nLinha := 200
            nLinha2 := -20
       
            oPrint:Line (nLinha + nLinha2 + 0000,0100,nLinha + nLinha2 + 0000,2300)
            oPrint:Line (nLinha + nLinha2 + 0000,0550,(nLinha + nLinha2) - 0070,0550)
            oPrint:Line (nLinha + nLinha2 + 0000,0800,(nLinha + nLinha2) - 0070,0800)

            // #########################################
            // Imprime a logomarca do banco Santander ##
            // #########################################
            oPrint:SayBitmap(nLinha - 0105,0097,"104.jpg",400,80)
            oPrint:Say  (nLinha - 060,2000,"Recibo do Pagador",oFont10N)
            oPrint:Say  (nLinha - 030,0567,"104-0",oFont24)	// [1]Numero do Banco
            oPrint:Say  (nLinha - 036,0820,CB_RN_NN[2],oFont16n)	// Linha Digitavel do Codigo de Barras
            oPrint:Line (nLinha +nLinha2+ 0100,0100,nLinha +nLinha2+ 0100,2300)
            oPrint:Line (nLinha +nLinha2+ 0200,0100,nLinha +nLinha2+ 0200,2300)
            oPrint:Line (nLinha +nLinha2+ 0300,0100,nLinha +nLinha2+ 0300,2300)
            oPrint:Line (nLinha +nLinha2+ 0370,0100,nLinha +nLinha2+ 0370,2300)
            oPrint:Line (nLinha +nLinha2+ 0440,0100,nLinha +nLinha2+ 0440,2300)
            oPrint:Line (nLinha +nLinha2+ 0000,1350,nLinha +nLinha2+ 0100,1350)
            oPrint:Line (nLinha +nLinha2+ 0000,1900,nLinha +nLinha2+ 0100,1900)
            
            oPrint:Line (nLinha +nLinha2+ 0300,0500,nLinha +nLinha2+ 0370,0500)
            oPrint:Line (nLinha +nLinha2+ 0370,0850,nLinha +nLinha2+ 0440,0850)
            oPrint:Line (nLinha +nLinha2+ 0370,0550,nLinha +nLinha2+ 0440,0550)
            oPrint:Line (nLinha +nLinha2+ 0300,1100,nLinha +nLinha2+ 0440,1100)
            oPrint:Line (nLinha +nLinha2+ 0300,1350,nLinha +nLinha2+ 0370,1350)
            oPrint:Line (nLinha +nLinha2+ 0300,1550,nLinha +nLinha2+ 0440,1550)  
            
            oPrint:Say  (nLinha + 0000,0100,"Beneficiário"							,oFont8c)
            oPrint:Say  (nLinha + 0000,1000,"CNPJ/CPF"							,oFont8c)
            oPrint:Say  (nLinha + 0000,1355,"Sacador/Avalista:"							,oFont8c)
            
            oPrint:Say  (nLinha + 0000,1905,"Vencimento"									,oFont6)
            oPrint:Say  (nLinha + 0040,1905,DtoC(SE1->E1_VENCREA)                           ,oFont09)
            
            oPrint:Say  (nLinha + 0100,0100,"Endereço Beneficiário/Sacador Avalista"		,oFont6)
            oPrint:Say  (nLinha + 0300,1905,"Agência/Código do Beneficiário"  			    ,oFont6)
            oPrint:Say  (nLinha + 0300,0100,"Data do Documento"							,oFont6)
            oPrint:Say  (nLinha + 0330,0100,DtoC(SE1->E1_EMISSAO)						,oFont09) // Emissao do Titulo (E1_EMISSAO)
            oPrint:Say  (nLinha + 0300,0505,"Nro.Documento"								,oFont6)
            oPrint:Say  (nLinha + 0330,0605,SE1->E1_PREFIXO + " " + SE1->E1_NUM +" "+ SE1->E1_PARCELA					,oFont09) //  +Numero+Parcela
            oPrint:Say  (nLinha + 0300,1105,"Espécie Documento"								,oFont6)
            oPrint:Say  (nLinha + 0330,1155,"DM"											,oFont09) // Tipo do Titulo
            oPrint:Say  (nLinha + 0300,1355,"Aceite"										,oFont6)
            oPrint:Say  (nLinha + 0330,1455,"N"											,oFont09)
            oPrint:Say  (nLinha + 0300,1555,"Data do Processamento"						,oFont6)
            oPrint:Say  (nLinha + 0330,1655,DtoC(Date())							,oFont09) // Data impressao
            //oPrint:Say  (nLinha + 0300,1910,"Nosso Número"								,oFont6)
            
            oPrint:Say  (nLinha + 0200,0100,"Pagador"		,oFont6)
            oPrint:Say  (nLinha + 0200,1300,"CNPJ/CPF:"		,oFont6)

            // ################################
            // Agência / Ident. Beneficiário ##
            // ################################
            oPrint:Say  (nLinha + 0330,1905,M->Ag_Conta,oFont09)
            
            // ################################
            // Imprime dados do Beneficiário ##
            // ################################
            //oPrint:Say  (nLinha + 0140,0100,Alltrim(aDadosEmp[1]) + " - CNPJ/CPF: " + aDadosEmp[6] ,oFont09)                       // Nome + CNPJ   
            oPrint:Say  (nLinha + 0040,0100,Alltrim(aDadosEmp[1]),oFont09) // Abaixo do beneficiário   
            oPrint:Say  (nLinha + 0040,1000,aDadosEmp[6],oFont09) // CNPJ
            oPrint:Say  (nLinha + 0040,1355,aDadosEmp[6],oFont09) // sacador/ avalista
                    
            //ENDERECO 
                //oPrint:Say  (nLinha + 0140,0100,IIf(Empty(SA1->A1_ENDCOB),SA1->A1_END,SA1->A1_ENDCOB)+" "+SA1->A1_BAIRROC + Iif(Empty(SA1->A1_CEPC),SA1->A1_CEP,SA1->A1_CEPC)+" "+Iif(Empty(SA1->A1_MUNC),SA1->A1_MUN,SA1->A1_MUNC)+Iif(Empty(SA1->A1_ESTC),SA1->A1_EST,SA1->A1_ESTC),oFont09)
               oPrint:Say  (nLinha + 0140,0100,aDadosEmp[8],oFont09)
        
                If Len(Trim(SA1->A1_CGC))>=14
                    oPrint:Say  (nLinha + 0240,0100,Trim(SA1->A1_NOME),oFont09)
                    oPrint:Say  (nLinha + 0240,1300,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont09)
                ElseIf Len(Trim(SA1->A1_CGC)) < 14
                    oPrint:Say  (nLinha + 0240,0100,Trim(SA1->A1_NOME),oFont09)
                    oPrint:Say  (nLinha + 0240,1300,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont09)
                EndIf    
                //PAGADOR


            oPrint:Say  (nLinha + 0370,0100,"Nosso Número"	  			    				,oFont6)
            oPrint:Say  (nLinha + 0400,0100,SUBSTRING(CB_RN_NN[3],1,17)+"-"+SUBSTRING(CB_RN_NN[3],18,1),oFont09)
            oPrint:Say  (nLinha + 0370,0555,"Carteira"	  			    				,oFont6)
        
            oPrint:Say  (nLinha + 0400,0605,"RG"  				,oFont09)
            oPrint:Say  (nLinha + 0370,0855,"Espécie"									,oFont6)
            oPrint:Say  (nLinha + 0400,0905,"R$"										,oFont09)
            oPrint:Say  (nLinha + 0370,1105,"Quantidade"									,oFont6)
            oPrint:Say  (nLinha + 0370,1555,"Valor"										,oFont6)
            oPrint:Say  (nLinha + 0370,1905,"Valor do Documento"						,oFont6)
            oPrint:Say  (nLinha + 0400,2010,Space(6)+Transform(nValSE1,"@E 999,999,999.99"),oFont09)//////////////////////                                                            
            oPrint:Line (nLinha +nLinha2+ 0300,1900,nLinha +nLinha2+ 0440,1900)
            

            oPrint:Say  (nLinha + 0490,0100,"SAC CAIXA: 0800 726 0101 (informações, reclamações, sugestões e elogios)."									       ,oFont10N)
            oPrint:Say  (nLinha + 0540,0100,"Para pessoas com deficiência auditiva ou de fala: 0800 726 2492."									       ,oFont10N)
            oPrint:Say  (nLinha + 0590,0100,"Ouvidoria: 0800 725 7474."									       ,oFont10N)
            oPrint:Say  (nLinha + 0640,0100 ,"caixa.gov.br."											       ,oFont10N)

            
            oPrint:Say  (nLinha + 0450,1880,"Autenticação Mecânica",oFont10N)

            //RESPONSAVEL PELO AJUSTE DO POSICIONAMENTO ENTRE AS DUAS VIAS
            nLinha += 800        
            
            oPrint:Line (nLinha +nLinha2+ 0000,0100,nLinha +nLinha2+ 0000,2300)
            oPrint:Line (nLinha +nLinha2+ 0000,0550,(nLinha+nLinha2)  - 0070,0550)
            oPrint:Line (nLinha +nLinha2+ 0000,0800,(nLinha+nLinha2) - 0070,0800)

            // #########################################
            // Imprime a logomarca do banco Santander ##
            // #########################################
            oPrint:SayBitmap(nLinha - 0105,0097,"104.jpg",400,80)
            oPrint:Say  (nLinha - 0033,0567,"104-0",oFont24)	// [1]Numero do Banco
            oPrint:Line (nLinha +nLinha2+ 0100,0100,nLinha+nLinha2 + 0100,2300)
            oPrint:Line (nLinha +nLinha2+ 0200,0100,nLinha+nLinha2 + 0200,2300)
            oPrint:Line (nLinha +nLinha2+ 0270,0100,nLinha+nLinha2 + 0270,2300)
            oPrint:Line (nLinha +nLinha2+ 0340,0100,nLinha+nLinha2 + 0340,2300)
            
            oPrint:Line (nLinha +nLinha2+ 0200,0500,nLinha+nLinha2 + 0270,0500)
            oPrint:Line (nLinha +nLinha2+ 0270,0850,nLinha+nLinha2 + 0340,0850)
            oPrint:Line (nLinha +nLinha2+ 0270,0550,nLinha +nLinha2+ 0340,0550)
            oPrint:Line (nLinha +nLinha2+ 0200,1100,nLinha+nLinha2 + 0340,1100)
            oPrint:Line (nLinha +nLinha2+ 0200,1350,nLinha+nLinha2 + 0270,1350)
            oPrint:Line (nLinha +nLinha2+ 0200,1550,nLinha+nLinha2 + 0340,1550)
            
            
            oPrint:Say  (nLinha + 0000,0100,"Local Pagamento"							,oFont8c)
            oPrint:Say  (nLinha + 0030,0100,"PREFERENCIALMENTE  NAS  CASAS  LOTÉRICAS  ATÉ  O  VALOR LIMITE", oFont09n)
            
            oPrint:Say  (nLinha + 0000,1910,"Vencimento"									,oFont6)
            oPrint:Say  (nLinha + 0040,1910,DtoC(SE1->E1_VENCREA)                          ,oFont09)
            
            oPrint:Say  (nLinha + 0100,0100,"Beneficiário"								,oFont6)
            oPrint:Say  (nLinha + 0100,1910,"Agência/Código do Beneficiário"  			    ,oFont6)
            oPrint:Say  (nLinha + 0200,0100,"Data do Documento"							,oFont6)
            oPrint:Say  (nLinha + 0230,0100,DtoC(SE1->E1_EMISSAO)							,oFont09) // Emissao do Titulo (E1_EMISSAO)
            oPrint:Say  (nLinha + 0200,0505,"Nro.Documento"								,oFont6)
            oPrint:Say  (nLinha + 0230,0605,SE1->E1_PREFIXO + " " +SE1->E1_NUM +" "+ SE1->E1_PARCELA					,oFont09) // Prefixo +Numero+Parcela
            oPrint:Say  (nLinha + 0200,1105,"Espécie Documento"								,oFont6)
            oPrint:Say  (nLinha + 0230,1155,"DM"											,oFont09) // Tipo do Titulo
            oPrint:Say  (nLinha + 0200,1355,"Aceite"										,oFont6)
            oPrint:Say  (nLinha + 0230,1455,"N"											,oFont09)
            oPrint:Say  (nLinha + 0200,1555,"Data do Processamento"						,oFont6)
            oPrint:Say  (nLinha + 0230,1655,DtoC(Date())						,oFont09) // Data impressao
            oPrint:Say  (nLinha + 0200,1910,"Nosso Número"								,oFont6)

            // ###############
            // Nosso Número ##
            // ###############
            oPrint:Say  (nLinha + 0230,1910,SUBSTRING(CB_RN_NN[3],1,17)+"-"+SUBSTRING(CB_RN_NN[3],18,1),oFont09)
            
            // ################################
            // Agência / Ident. Beneficiário ##
            // ################################
            oPrint:Say  (nLinha + 0140,1910,M->Ag_Conta,oFont09)
            
            // ################################
            // Imprime dados do Beneficiário ##
            // ################################
            oPrint:Say  (nLinha + 0140,0100,Alltrim(aDadosEmp[1]),oFont09)                
            oPrint:Say  (nLinha + 0100,1300,"CNPJ/CPF"							,oFont8c)
            oPrint:Say  (nLinha + 0140,1300,aDadosEmp[6] ,oFont09)

            oPrint:Say  (nLinha + 0270,0100,"Uso Banco"	  			    				,oFont6)
            oPrint:Say  (nLinha + 0270,0555,"Carteira"	  			    				,oFont6)
            oPrint:Say  (nLinha + 0300,0605,"RG"  				,oFont09)
            oPrint:Say  (nLinha + 0270,0855,"Espécie"									,oFont6)
            oPrint:Say  (nLinha + 0300,0905,"R$"										,oFont09)
            oPrint:Say  (nLinha + 0270,1105,"Quantidade"									,oFont6)
            oPrint:Say  (nLinha + 0270,1555,"Valor"										,oFont6)
            oPrint:Say  (nLinha + 0270,1910,"(=)Valor do Documento"						,oFont6)
            oPrint:Say  (nLinha + 0300,2010,Space(7)+Transform(nValSE1,"@E 999,999,999.99"),oFont09)//////////////////////
            oPrint:Say  (nLinha + 0350,0100,"Instruções: Texto de Responsabilidade do Beneficiário ou Cedente",oFont09)
            oPrint:Say  (nLinha + 0390,0100,"Após o vencimento cobrar multa de 2%."											       ,oFont10N)
            oPrint:Say  (nLinha + 0440,0100,"Após vencimento cobrar juros diários de "	+ ALLTRIM(Transform(nJuroDia,"@E 999,999.99"))								       ,oFont10N)

                         
            oPrint:Say  (nLinha + 0340,1910,"(-)Descontos"								            ,oFont6)
            oPrint:Say  (nLinha + 0410,1910,"(-)Outras Deduções/Abatimentos"   							,oFont6)
            oPrint:Say  (nLinha + 0480,1910,"(+)Mora/Multa/Juros"    								,oFont6)
            oPrint:Say  (nLinha + 0550,1910,"(+)Outros Acréscimos"						,oFont6)
            oPrint:Say  (nLinha + 0620,1910,"(=)Valor Cobrado"							,oFont6)
            
            oPrint:Say  (nLinha + 0690,0100,"Pagador"									,oFont6)
            oPrint:Say  (nLinha + 0720,0100,SA1->A1_NOME,oFont09)



            
            oPrint:Say  (nLinha + 0690,1555,"CNPJ/CPF"	,oFont6)
            If Len(Trim(SA1->A1_CGC))>=14 
                oPrint:Say  (nLinha + 0720,1555,transform(SA1->A1_CGC,"@R 99.999.999/9999-99") ,oFont09)
            ElseIf Len(Trim(SA1->A1_CGC)) < 14
                oPrint:Say  (nLinha + 0720,1555,transform(SA1->A1_CGC,"@R 999.999.999-99") ,oFont09)
            EndIf 

            oPrint:Say  (nLinha + 0750,0100,"Endereço"									,oFont6)
            oPrint:Say  (nLinha + 0780,0100,AllTrim(SA1->A1_END)+" - "+AllTrim(SA1->A1_BAIRRO)+" - "+AllTrim(SA1->A1_MUN)+"-"+SA1->A1_EST+" CEP:"+Transform(SA1->A1_CEP,"@R 99.999-999"),oFont09)
            
            oPrint:Say  (nLinha + 0808,0100,"Sacador/Avalista"							,oFont6)
            oPrint:Say  (nLinha + 0808,1910,"Código de baixa:"							,oFont6)
            
            oPrint:Line (nLinha +nLinha2+ 0000,1900,nLinha+nLinha2 + 0690,1900)
            oPrint:Line (nLinha +nLinha2+ 0410,1900,nLinha+nLinha2 + 0410,2300)
            
            oPrint:Line (nLinha +nLinha2+ 0480,1900,nLinha+nLinha2 + 0480,2300)
            oPrint:Line (nLinha +nLinha2+ 0550,1900,nLinha+nLinha2 + 0550,2300)
            oPrint:Line (nLinha +nLinha2+ 0620,1900,nLinha+nLinha2 + 0620,2300)
            
            oPrint:Line (nLinha +nLinha2+ 0690,0100,nLinha+nLinha2 + 0690,2300)
            oPrint:Line (nLinha +nLinha2+ 0840,0100,nLinha+nLinha2 + 0840,2300)
            
            For i := 100 to 2300 step 10
                oPrint:Line( (nLinha + nLinha2) - 0100, i, (nLinha+nLinha2) - 0100, i+5)
            Next i
            oPrint:Say  (nLinha - 0036,0820,CB_RN_NN[2],oFont16n)	// Linha Digitavel do Codigo de Barras
            oPrint:Say  (nLinha + 0850,1600,"Autenticação Mecânica/FICHA DE COMPENSAÇÃO",oFont10n)

            oFont 	  := TFont():New('Courier new',,-16,.T.,.T.,5,.T.,5,.T.,.F.)
   
            oPrint:Int25(nLinha + 0850,100,CB_RN_NN[1],0.90,40,.F.,.F., oFont)	
   
            nLinha += 300
      
            // ####################
            // Finaliza a página ##
            // ####################
            oPrint:EndPage()
            oPrint:Preview()

            If nSenha == 1
		         cCmdExec := "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe " + 'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename + ".rel PDF_WITH_PASSWORD " 
		         ShellExecute( "Open", "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe",  'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename +".rel PDF_WITH_PASSWORD " ,"D:\01", 1 )
	         ElseIf nSenha == 2
		         cCmdExec := "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe " + 'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename + ".rel PDF_WITH_PASSWORD " + cSenha 
		         ShellExecute( "Open", "D:\TOTVS\PROD\Protheus12\Bin\Smartclientpdf\myprinter.exe",  'D:\TOTVS\PROD\Protheus12\Protheus_data'+cLocal + cFilename +".rel PDF_WITH_PASSWORD " + cSenha ,"D:\01", 1 )                    
	         EndIf  
        EndIf
    Next nI         
    FreeObj(oPrint)
    cRetorno := cFilename
Return(cRetorno)

//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*
//                              F U N Ç Õ E S                                         *
//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*

Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

	LOCAL bldocnufinal := cNroDoc
	LOCAL blvalorfinal := strzero(nValor*100,10)
	LOCAL dvnn         := 0
	LOCAL dvcb         := 0
	LOCAL NN           := ''
	LOCAL RN           := ''
	LOCAL CB           := ''
	Local dDtBase	   := ctod("07/10/1997")
	Local cFatorVencto := ""

	//Calculo do Fator de Vencimento do Titulo
	cFatorVencto := Str( SE1->E1_VENCREA - dDtBase, 4 )

	// - Montagem do Nosso Numero
	If  xBanco == "104"
		snn  := bldocnufinal   // Nosso Numero
		dvnn := Mod11Cef( snn )  // Digito verificador no Nosso Numero
		NN   := snn + AllTrim(  dvnn  )
		xDvNossoNum := AllTrim(  dvnn  )
	EndIf

	// - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
	If  xBanco == "104"
			snn  := bldocnufinal   // Nosso Numero
			dvnn := Mod11Cef( snn )  // Digito verificador no Nosso Numero
			NN   := snn + AllTrim(  dvnn  )
			xDvNossoNum := AllTrim(  dvnn  )
		EndIf

    // - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
    If  xBanco == "104"
        scb  := cBanco + "9" + cFatorVencto + blvalorfinal + SubStr(xCodBenef,1,7) + SubStr(NN,3,3) + SubStr(NN,1,1) + SubStr(NN,6,3) + SubStr(NN,2,1) + SubStr(NN,9,9)
        dvcl := mod11cl(SubStr(scb,19,24))
        scb := scb + dvcl
        dvcb := mod11CB(scb)	// digito verificador do codigo de barras
        CB   := SubStr(scb,1,4) + AllTrim(dvcb) + SubStr(scb,5,39)
    EndIf

    // - Montagem da Linha Digitavel
    If  xBanco == "104" // CEF
        nDigito := ""
        Pedaco  := ""
        //Primeiro Campo
        //Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
        Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
        cDigito := CefLdDv(Pedaco)
        cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." + Substr(CB,21,4) + cDigito + Space(1)
        //Segundo Campo
        Pedaco  := Substr(CB,25,10)
        nDigito := CefLdDv(Pedaco)
        cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(1)
        //Terceiro Campo
        Pedaco  := Substr(CB,35,10)
        nDigito := CefLdDv(Pedaco)
        cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(1)
        //Quarto Campo
        cCampo4 := AllTrim( dvcb ) + Space(1)
        //Quinto Campo
        cCampo5  := cFatorVencto + blvalorfinal
        RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
    EndIf

Return({CB,RN,NN})

Static Function Mod11Cef (snn) // Dig Ver do Nosso Número
   
   LOCAL L, D, P := 0

   L := LEN(snn)
   D := 0
   P := 1
   
   WHILE L > 0
      P := P + 1
      D := D + (VAL(SUBSTR(snn, L, 1)) * P)
      IF P = 9
         P := 1
      ENDIF
      L := L - 1
   ENDDO

   D := 11 - (mod(D,11))
   
   IF (D > 9)
      D := 0
   ENDIF

Return(AllTrim(Str(D)))


Static Function mod11CB (scb) // Dig Ver do Cod de Barras

    Local nCont  := 0
    Local nResto := 0
    Local D      := 0

    nCont	:= nCont+(Val(Subs(scb,43,1))*2)
    nCont	:= nCont+(Val(Subs(scb,42,1))*3)
    nCont	:= nCont+(Val(Subs(scb,41,1))*4)
    nCont	:= nCont+(Val(Subs(scb,40,1))*5)
    nCont	:= nCont+(Val(Subs(scb,39,1))*6)
    nCont	:= nCont+(Val(Subs(scb,38,1))*7)
    nCont	:= nCont+(Val(Subs(scb,37,1))*8)
    nCont	:= nCont+(Val(Subs(scb,36,1))*9)
    nCont	:= nCont+(Val(Subs(scb,35,1))*2)
    nCont	:= nCont+(Val(Subs(scb,34,1))*3)
    nCont	:= nCont+(Val(Subs(scb,33,1))*4)
    nCont	:= nCont+(Val(Subs(scb,32,1))*5)
    nCont	:= nCont+(Val(Subs(scb,31,1))*6)
    nCont	:= nCont+(Val(Subs(scb,30,1))*7)
    nCont	:= nCont+(Val(Subs(scb,29,1))*8)
    nCont	:= nCont+(Val(Subs(scb,28,1))*9)

    nCont	:= nCont+(Val(Subs(scb,27,1))*2)
    nCont	:= nCont+(Val(Subs(scb,26,1))*3)
    nCont	:= nCont+(Val(Subs(scb,25,1))*4)
    nCont	:= nCont+(Val(Subs(scb,24,1))*5)
    nCont	:= nCont+(Val(Subs(scb,23,1))*6)
    nCont	:= nCont+(Val(Subs(scb,22,1))*7)
    nCont	:= nCont+(Val(Subs(scb,21,1))*8)
    nCont	:= nCont+(Val(Subs(scb,20,1))*9)
    nCont	:= nCont+(Val(Subs(scb,19,1))*2)

    nCont	:= nCont+(Val(Subs(scb,18,1))*3)
    nCont	:= nCont+(Val(Subs(scb,17,1))*4)
    nCont	:= nCont+(Val(Subs(scb,16,1))*5)
    nCont	:= nCont+(Val(Subs(scb,15,1))*6)
    nCont	:= nCont+(Val(Subs(scb,14,1))*7)
    nCont	:= nCont+(Val(Subs(scb,13,1))*8)

    nCont	:= nCont+(Val(Subs(scb,12,1))*9)
    nCont	:= nCont+(Val(Subs(scb,11,1))*2)
    nCont	:= nCont+(Val(Subs(scb,10,1))*3)
    nCont	:= nCont+(Val(Subs(scb,09,1))*4)
    nCont	:= nCont+(Val(Subs(scb,08,1))*5)
    nCont	:= nCont+(Val(Subs(scb,07,1))*6)

    nCont	:= nCont+(Val(Subs(scb,06,1))*7)
    nCont	:= nCont+(Val(Subs(scb,05,1))*8)
    nCont	:= nCont+(Val(Subs(scb,04,1))*9)
    nCont	:= nCont+(Val(Subs(scb,03,1))*2)
    nCont	:= nCont+(Val(Subs(scb,02,1))*3)
    nCont	:= nCont+(Val(Subs(scb,01,1))*4)

    nResto := MOD(ncont,11)
    
    D := 11 - nResto

    If D == 0 .OR. D > 9
        D := 1
    EndIf 

Return(AllTrim(Str(D)))

Static Function CefLdDv (cNumDig10) // Dig Ver da Linha Digitável
    
   Local i := 0

   nCont  	:= 2
   cDigito := "0"
   nSoma  	:= 0
   nAux 	:= 0
   cNum := cNumDig10
   For i:=Len(cNum) to 1 step -1
       
      nAux := Val(Substr(cNum,i,1)) * nCont
      if  nAux > 9
         nSoma += Val(Substr(Strzero(nAux,2),1,1)) + Val(Substr(Strzero(nAux,2),2,1))
      else
         nSoma += nAux
      endif
       
      if nCont == 2
         nCont := 1
      else
         nCont := 2
      endif
   Next i

   if 10-mod(nSoma,10) > 9
      cDigito := "0"
   else
      nDigito := 10-mod(nSoma,10)
      cDigito := Strzero(nDigito,1)
   endif
return(cDigito)

Static Function mod11cl (snn) // Dig Ver do Campo Livre
   LOCAL L, D, P := 0

   L := LEN(snn)
   D := 0
   P := 1
   
   WHILE L > 0
      P := P + 1
      D := D + (VAL(SUBSTR(snn, L, 1)) * P)
      IF P = 9
         P := 1
      ENDIF
      L := L - 1
   ENDDO
   
   If D < 11
      D := 11-D
   Else 
      D := 11 - (mod(D,11))
   Endif
   
   IF (D > 9)
         D := 0
   ENDIF
Return(AllTrim(Str(D)))
