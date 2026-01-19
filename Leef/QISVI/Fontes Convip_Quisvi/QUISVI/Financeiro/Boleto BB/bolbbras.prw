#include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BOLBRAS   ºAutor  ³SOSYS º Data ³  04/10/18      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Emissão da boleta de cobrança com codigo de barras, nosso  º±±
±±º          ³ numero e linha digitavel conforme manual dos Bancos        º±±
±±º          ³ Este rdmake foi desenvolvido de modo a ser generico e servir±±
±±º          ³ para impressão do boleto de todos os bancos, bastando apenas±±
±±º          ³ que inclus-se os calculos que forem espeficios a cada banco.±±
±±º          ³ Para isto existem estruturas case de para se tratar o banco ±±
±±º          ³ em uso no momento.                       				     ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QUISVI      - Banco Do Brasil                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function BolBBras()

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

// Variaveis da boleta
M->DV_NNUM   := SPACE(1)
M->DV_BARRA  := SPACE(1)
M->cBARRA    := ""
M->LineDig   := ""
M->NumBoleta := ""

M->nDigito   := ""
M->Pedaco    := ""

//Paramentros de Impressao
M->NFi       := Space(9)
M->NFf       := Space(9)
M->Serie     := Space(3)
M->Banco     := "001"    //Space(3)
M->Ag        := "0423-5"   // Space(5)
M->CC        := "3252-2" // Space(10)

//Cadastro de Clientes
DbSelectArea("SA1"); DbSetOrder(1)

@ 00,00 TO 250,450 DIALOG oDlgX TITLE "Impressão dos Boletos de Cobrança"
@ 05,05 TO 120,205 TITLE " Parametros "

@ 20,008 SAY "Prefixo do Título"
@ 35,008 SAY "Título Inicial"
@ 50,008 SAY "Título Final"
@ 65,008 Say "Código do Banco"
@ 80,008 SAY "Agencia"
@ 95,008 SAY "Conta Corrente"

@ 20,110 SAY "Bancos Homologados"
@ 30,110 SAY  "001 - Banco do Brasil      "

@ 20,060 GET M->Serie    PICTURE "@!"            //VALID !Empty(M->Serie)
@ 35,060 GET M->NFi      PICTURE "@E 999999999"  VALID !Empty(M->NFi)
@ 50,060 GET M->NFf      PICTURE "@E 999999999"  VALID !Empty(M->NFf)
@ 65,060 GET M->Banco    F3 "SA6"                VALID M->Banco $ "001"
@ 80,060 GET M->Ag       SIZE 10,10 when .f.
@ 95,060 GET M->CC       SIZE 10,35 when .f.

@ 100,120 BMPBUTTON TYPE 01 ACTION BoletaOK()
@ 100,160 BMPBUTTON TYPE 02 ACTION Close(oDlgX)

ACTIVATE  DIALOG oDlgX CENTER

Return


Static Function BoletaOK()

Local aDadosBanco := {'001','04235','3252','2','17'}
Private xAgencia  := '04235'
Private xConta    := '3252'
Private xBanco    := '001'
Private xCartCob  := '17'

oFont1 :=     TFont():New("Arial"           	  ,09,08,,.F.,,,,,.F.)  //Titulos dos Campos
oFont2 :=     TFont():New("Arial"           	  ,09,10,,.T.,,,,,.F.)  //Conteudo dos Campos
oFont3Bold := TFont():New("Arial Black"		      ,09,14,,.T.,,,,,.F.)  //Nome do Banco
oFont4 := 	  TFont():New("Arial"      	          ,09,12,,.T.,,,,,.F.)  //Dados do Recibo de Entrega
oFont5 := 	  TFont():New("Arial"      	  		  ,09,18,,.T.,,,,,.F.)	//Codigo de Compensação do Banco
oFont6 := 	  TFont():New("Arial"      			  ,09,14,,.T.,,,,,.F.)	//Codigo de Compensação do Banco
oFont7 := 	  TFont():New("Arial" 		          ,09,10,,.T.,,,,,.F.)  //Conteudo dos Campos em Negrito
oFont8 := 	  TFont():New("Arial"   		      ,09,09,,.T.,,,,,.F.)	//Dados do Cliente
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)	//Linha Digitavel

oPrn:=TMSPrinter():New()
oprn:Setup()

//Cadastro de Contas a Receber
//Posicionar no titulo Incial do Paramentro

DbSelectArea("SE1")
DbSetOrder(1)
DbGoTop()

If !DbSeek(xFilial("SE1")+ pad(M->Serie,3) + pad(M->NFi,9))
	MsgBox("Titulo não Encontrado, verifique os paramentros digitados!!")
	Return
EndIf

While !Eof() .And. SE1->E1_PREFIXO == pad(M->Serie,3) .And. SE1->E1_NUM <=  pad(M->NFf,9)
	
	// If !( SE1->E1_TIPO $ "BO |DP " )
	If !( SE1->E1_TIPO $ "BO |BOL |DP |NF " )
		SE1->(DbSkip())
		Loop
	Endif
	
	If !Empty( SE1->E1_PORTADO ) //Se preenchido porque ja foi impresso....
		If M->Banco == SE1->E1_PORTADO
			
			If !MsgBox("Ja foi emitido o boleto desse titulo: " + Se1->E1_Prefixo + "/" + Se1->E1_Num + " , no banco: " + SE1->E1_PORTADO +' Confirma ?', 'Impressao Boleto', 'YESNO' )
				DbSkip()
				Loop
			Endif
			
			//	MsgAlert( "Ja foi emitido o boleto desse titulo: " + Se1->E1_Prefixo + "/" + Se1->E1_Num + " , no banco: " + SE1->E1_PORTADO )
			//	DbSkip()
			//  Loop
		EndIf
	EndIf
	
	//Posicionar no Cliente
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA)
	
	If Empty(SE1->E1_NUMBCO)
		
		
		M->NumBoleta :=	 "2321243"+GetMv("MV_SEQBRAS")
		M->NumProx := Soma1( GetMv("MV_SEQBRAS") ) //Right("00000000" + AllTrim(Str(Val(M->NumBoleta)+1)) , 8 )
		//Regrava o SX6 com o ultimo numero utilizado
		RecLock("SX6",.F.)
		SX6->X6_CONTEUD := Alltrim(M->NumProx)
		MsUnlock()
		
		SE1->(RecLock("SE1",.F.))
		SE1->E1_NUMBCO := substr(M->NumBoleta,8,17)
		SE1->E1_PORTADO := M->Banco
		SE1->(MsUnlock())
		
		
		
	Else //REIMPRESSAO - NOSSO NUMERO
		
		M->NumBoleta := alltrim("2321243"+SE1->E1_NUMBCO)//GetMv("MV_SEQBRAS")

		

		SE1->(RecLock("SE1",.F.))
			SE1->E1_PORTADO := M->Banco
		SE1->(MsUnlock())

		
	Endif
	
	nValImp := (SE1->E1_IRRF + SE1->E1_INSS + SE1->E1_COFINS + SE1->E1_PIS + SE1->E1_CSLL)
	
	//Define o valor do titulo
	nValSE1 := ( SE1->E1_Valor - nValImp )
	
	//Calcula o Valor dos Juros para todos os Titulos
	nTxJur   := GetMv("MV_TXPER") //percentual de juros ao dia
	nJuroDia := (( nValSE1 * nTxJur ) / 100 )
	
	//Calcula o Valor das Multa para todos os Titulos
	//nTxMulta  := GetMv("MV_MULTA")
	//nMultaTit := ( ( nValSE1 * nTxMulta ) / 100 )
	If nJuroDia > 0
		
		
		RecLock("SE1",.F.)
  		SE1->E1_Multa  := 0 //nMultaTit
		SE1->E1_ValJur := nJuroDia
		MsUnLock()
		
		
	EndIF
	
	CB_RN_NN    := Ret_cBarra(aDadosBanco[1],aDadosBanco[2],aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],M->NumBoleta,nValSE1)
	
	//Calcular o DV do N.Numero (1a. Impressão) ou buscar no arquivo(reimpressão) -> variavel "M->DV_NNUM"
	
	
	M->Nome_Bco := "BANCO DO BRASIL SA"
	M->Cod_Comp := "|001-9|"
	M->Ag_Conta := " 0423-5/3252-2"
	M->Carteira := "17"
	M->Aceite   := "N"
	
	oprn:startpage()
	
	//Primeira Parte do Boleto
	//Primeira Parte - Recibo do Pagador
	oPrn:Say(010,0100,M->Nome_Bco,oFont3Bold,100)
	oprn:say(010,0760,M->Cod_Comp,oFont9,100)
	oPrn:Say(020,1550,"RECIBO DE ENTREGA",oFont4,100)
	
	oPrn:Box(00090,0100,0220,1500)
	oPrn:Box(00090,1500,0220,2200)
	oprn:box(00220,0100,0300,1500)
	oprn:box(00220,1500,0300,2200)
	
	oprn:box(00300,0100,0380,0350)
	oprn:box(00300,0350,0380,0700)
	oprn:box(00300,0700,0380,0850)
	oprn:box(00300,0850,0380,1060)
	oprn:box(00300,1060,0380,1500)
	oprn:box(00300,1500,0380,2200)
	
	oprn:box(00380,0100,0460,0350)
	oprn:box(00380,0350,0460,0500)
	oprn:box(00380,0500,0460,0650)
	oprn:box(00380,0650,0460,1060)
	oprn:box(00380,1060,0460,1500)
	oprn:box(00380,1500,0460,2200)
	
	
	
	
	//oprn:box(00410,1500,0490,2200) // Desconto
	//oprn:box(00410,0100,0930,1500)
	//oprn:box(00490,1500,0570,2200) // Outras Deducoes
	//oprn:box(00570,1500,0650,2200) // Mora/Multa
	//oprn:box(00650,1500,0730,2200) // Outros Acrescimos
	//oprn:box(00730,1500,0930,2200) // Valor Cobrado
	
	oprn:box(00810,0100,1020,2200) // Pagador
	
	
	oprn:say(00090,0120,"Pagável em qualquer banco"     ,oFont1,100)
	oprn:say(00090,1520,"Vencimento"             ,oFont1,100)
	oprn:say(00120,0120,"PAGAVEL EM QUALQUER BANCO ATE A DATA DE VENCIMENTO",oFont2,100)
	oprn:say(00120,2000,DtoC(SE1->E1_VENCREA)     ,oFont7,100)
	oprn:say(00160,0120,"APOS VENCIMENTO PAGAR SOMENTE BANCO BRASIL",oFont2,100)
	
	oprn:say(00220,0120,"Beneficiário"                ,oFont1,100)
	oprn:say(00220,1080,"CNPJ"                   ,oFont1,100)
	oprn:say(00220,1520,"Agência/Código Beneficiário" ,oFont1,100)
	oprn:say(00250,0120,"QUISVI IND. COM. PROD. QUIMICOS LTDA",oFont2,100)
	oprn:say(00250,1080,"94.273.745/0001-78",oFont2,100)
	oprn:say(00250,1700,M->Ag_Conta              ,oFont7,100)
	
	oprn:say(00300,0120,"Dt Documento"           ,oFont1,100)
	oprn:say(00300,0370,"Número do Documento"    ,oFont1,100)
	oprn:say(00300,0720,"Esp.Doc."               ,oFont1,100)
	oprn:say(00300,0870,"Aceite"                 ,oFont1,100)
	oprn:say(00300,1080,"Data Processamento"     ,oFont1,100)
	oprn:say(00300,1520,"Nosso Número"           ,oFont1,100)
	oprn:say(00340,0120,DtoC(SE1->E1_EMISSAO)    ,oFont2,100)
	oprn:say(00340,0370, SE1->E1_NUM +" - "+ SE1->E1_PARCELA ,oFont2,100)
	oprn:say(00340,0720,"DM"                     ,oFont2,100)
	oprn:say(00340,0870,M->Aceite                ,oFont2,100)
	oprn:say(00340,1090,DtoC(SE1->E1_EMISSAO)    ,oFont2,100)
	
	
	oprn:say(00340,1700,SUBSTRING(CB_RN_NN[3],1,17),oFont7,100) //NOSSO NUMERO
	
	
	oprn:say(00380,0120,"Uso do Banco",oFont1,100)
	oprn:say(00380,0370,"Carteira",oFont1,100)
	oprn:say(00380,0520,"Espécie",oFont1,100)
	oprn:say(00380,0670,"Quantidade",oFont1,100)
	oprn:say(00380,1090,"Valor",oFont1,100)
	oprn:say(00380,1520,"(=) Valor do Documento",oFont1,100)
	oprn:say(00410,370,M->Carteira,oFont2,100)
	oprn:say(00410,520,"R$",oFont2,100)
	
	oprn:say(00410,1750,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100)
	
	// trecho editado por alessandro minussi   -----------------------------------
	oprn:say(530,0200,"NOME DO RECEBEDOR (legivel)",oFont4,100)
	oprn:say(530,0900,Repl("_",50),oFont4,100)
	oprn:say(630,0200,"ASSINATURA DO RECEBEDOR",oFont4,100)
	oprn:say(630,0900,Repl("_",50),oFont4,100)
	oprn:say(730,0200,"DATA DO RECEBIMENTO",oFont4,100)
	oprn:say(730,0900,Repl("_",50),oFont4,100)
	
	oprn:say(850,0120,"Pagador",oFont1,100)
	
	If Len(Trim(SA1->A1_CGC))>=14
		//		oprn:say(0870+nPlus,1520,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
		oprn:say(0870,0250,SA1->A1_COD  + Trim(SA1->A1_NOME) + " - " + transform(SA1->A1_CGC,"@R 99.999.999/9999-99") ,oFont8,100)
	ElseIf Len(Trim(SA1->A1_CGC)) < 14
		//		oprn:say(0870+nPlus,1520,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont8,100)
		oprn:say(0870,0250,SA1->A1_COD  + Trim(SA1->A1_NOME) + " - " + transform(SA1->A1_CGC,"@R 999.999.999-99") ,oFont8,100)
	EndIf
	
	oprn:say(0910,0250,IIf(Empty(SA1->A1_ENDCOB),SA1->A1_END,SA1->A1_ENDCOB)+" "+SA1->A1_BAIRROC ,oFont8,100)
	oprn:say(0950,0250,Iif(Empty(SA1->A1_CEPC),SA1->A1_CEP,SA1->A1_CEPC)+" "+Iif(Empty(SA1->A1_MUNC),SA1->A1_MUN,SA1->A1_MUNC)+Iif(Empty(SA1->A1_ESTC),SA1->A1_EST,SA1->A1_ESTC),oFont8,100)
	
	oprn:say(0990,0120,"Pagador/Avalista",oFont1,100)
	oprn:say(1010,0010,Repl("-",1800),oFont1,100)
	//-------------------------------------fim da edição
	
	
	/*
	oprn:say(00410,0120,"Instruções"             ,oFont1,100)
	oprn:say(00410,1520,"(-) Desconto/Abatimento",oFont1,100)
	oprn:say(00490,1520,"(-) Outras Deduções"    ,oFont1,100)
	oprn:say(00570,1520,"(+) Mora/Multa"         ,oFont1,100)
	oprn:say(00650,1520,"(+) Outros Acréscimos"  ,oFont1,100)
	oprn:say(00730,1520,"(=) Valor Cobrado"      ,oFont1,100)
	
	oprn:say(00440,0120,"Protestar em 5 dias apos o vencimento." ,oFont2,100)
	//oprn:say(00480,0120,"Apos o Vencimento cobrar Multa de 5%. " ,oFont2,100)
	oprn:say(00530,0120,"Apos o Vencimento cobrar Juros/Mora 6% ao mês. " ,oFont2,100)
	//If SE1->E1_ValJur > 0
	// oprn:say(00530,0120,"Apos o Vencimento cobrar Juros/Mora de R$ " + Transform(SE1->E1_ValJur,"@E 999,999.99") + "  por dia de atraso.",oFont2,100)
	//EndIf
	//oprn:say(00580,0120,"Caso Impago, sujeito a Protesto a partir de 10(decimo) dia do vencimento."   ,oFont2,100)
	//oprn:say(00630,0120,"ATENCAO, TITULOS VENCIDOS PODERAO OCASIONAR O NAO RECEBIMENTO DE NOVOS PEDIDOS.",oFont2,100)
	//oprn:say(00680,0120,"INCLUIDO DESPESA BANCARIA DE R$: " +Transform(nDespBanc,"@E 999,999.99")+ " ",oFont2,100)
	
	oprn:say(00810,0120,"Pagador",oFont1,100)
	oprn:say(00810,0250,SA1->A1_NOME,oFont8,100)
	IF Len(Trim(SA1->A1_CGC)) < 14
	oprn:say(00810,1200,Transform(SA1->A1_CGC,"@R 999.999.999-99")    ,oFont8,100)
	Else
	oprn:say(00810,1200,Transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
	EndIF
	
	oprn:say(00850,0250,SA1->A1_END + " " + SA1->A1_BAIRRO                 ,oFont8,100)
	oprn:say(00890,0250,SA1->A1_CEP + " " + SA1->A1_MUN + ' ' + SA1->A1_EST,oFont8,100)
	
	oprn:say(00950,0120,"Pagador/Avalista"     ,oFont1,100)
	oprn:say(00950,1520,"Cód.Baixa"            ,oFont1,100)
	oprn:say(00950,1720,"Autenticação Mecânica",oFont1,100)
	oprn:say(01010,0010,Replicate("-",1800)    ,oFont1,100)
	*/
	
	//Segunda Parte da Boleta
	oPrn:Say(001050,0100,M->Nome_Bco     ,oFont3Bold,100)
	oprn:say(001050,0760,M->Cod_Comp     ,oFont9,100)
	oPrn:Say(001070,1550,"RECIBO DO PAGADOR",oFont4,100)
	
	oPrn:Box(001130,0100,1260,1500)
	oPrn:Box(001130,1500,1260,2200)
	oprn:box(001260,0100,1340,1500)
	oprn:box(001260,1500,1340,2200)
	oprn:box(001340,0100,1420,2200)
	
	oprn:box(001420,0100,1500,0350)
	oprn:box(001420,0350,1500,0700)
	oprn:box(001420,0700,1500,0850)
	oprn:box(001420,0850,1500,1060)
	oprn:box(001420,1060,1500,1500)
	oprn:box(001420,1500,1500,2200)
	
	oprn:box(001500,0100,1580,0350)
	oprn:box(001500,0350,1580,0500)
	oprn:box(001500,0500,1580,0650)
	oprn:box(001500,0650,1580,1060)
	oprn:box(001500,1060,1580,1500)
	oprn:box(001500,1500,1580,2200)
	
	
	oprn:box(001580,1500,1660,2200)
	oprn:box(001580,0100,1900,1500)
	oprn:box(001660,1500,1730,2200)
	oprn:box(001730,1500,1790,2200)
	oprn:box(001790,1500,1850,2200)
	oprn:box(001850,1500,1900,2200)
	oprn:box(001900,0100,2020,2200)
	
	oprn:box(002020,0100,2050,2200)
	
	oprn:say(001130,0120,"Pagável em qualquer banco"     ,oFont1,100)
	oprn:say(001130,1520,"Vencimento"             ,oFont1,100)
	oprn:say(001160,0120,"PAGAVEL EM QUALQUER BANCO ATE A DATA DE VENCIMENTO",oFont2,100)
	oprn:say(001160,2000,DtoC(SE1->E1_VENCREA)     ,oFont7,100)
	oprn:say(001200,0120,"APOS VENCIMENTO PAGAR SOMENTE BANCO DO BRASIL",oFont2,100)
	
	
	oprn:say(001260,0120,"Beneficiário"                ,oFont1,100)
	oprn:say(001260,1080,"CNPJ"                   ,oFont1,100)
	oprn:say(001260,1520,"Agência/Código Beneficiário" ,oFont1,100)
	oprn:say(001290,0120,"QUISVI IND. COM. PROD. QUIMICOS LTDA",oFont2,100)
	oprn:say(001290,1080,"94.273.745/0001-78",oFont2,100)
	oprn:say(001290,1700,M->Ag_Conta              ,oFont7,100)
	
	oprn:say(001340,0120,"Endereço Beneficiário"                ,oFont1,100)
	oprn:say(001370,0120,"RUA 21 DE ABRIL,793   CENTRO    ROCA SALES - RS   CEP.:95735-000" ,oFont2,100)
	// oprn:say(001370,0120,RTRIM(SA1->A1_END)+"-"+RTRIM(SA1->A1_MUN)+"-"+RTRIM(SA1->A1_EST)+"-"+RTRIM(SA1->A1_CEP),oFont2,100)
	
	
	oprn:say(001420,0120,"Dt Documento"       ,oFont1,100)
	oprn:say(001420,0370,"Número do Documento",oFont1,100)
	oprn:say(001420,0720,"Esp.Doc."           ,oFont1,100)
	oprn:say(001420,0870,"Aceite"             ,oFont1,100)
	oprn:say(001420,1080,"Data Processamento" ,oFont1,100)
	oprn:say(001420,1520,"Nosso Número"       ,oFont1,100)
	oprn:say(001450,0120,DtoC(SE1->E1_EMISSAO),oFont2,100)
	oprn:say(001450,0370, SE1->E1_NUM +" - "+ SE1->E1_PARCELA ,oFont2,100)
	oprn:say(001450,0720,"DM"                 ,oFont2,100)
	oprn:say(001450,0870,M->Aceite            ,oFont2,100)
	oprn:say(001450,1090,DtoC(SE1->E1_EMISSAO),oFont2,100)
	
	//Coloque aqui os demais bancos
	If M->Banco == "001" //Banco do Brasil
		//oprn:say(01450,1700,M->Carteira +"/"+M->NumBoleta+"-"+M->DV_NNUM,oFont7,100) //NOSSO NUMERO
		oprn:say(01450,1700,SUBSTRING(CB_RN_NN[3],1,17),oFont7,100) //NOSSO NUMERO
	EndIf
	
	oprn:say(001500,0120,"Uso do Banco"           ,oFont1,100)
	oprn:say(001500,0370,"Carteira"               ,oFont1,100)
	oprn:say(001500,0520,"Espécie"                ,oFont1,100)
	oprn:say(001500,0670,"Quantidade"             ,oFont1,100)
	oprn:say(001500,1090,"Valor"                  ,oFont1,100)
	oprn:say(001500,1520,"(=) Valor do Documento" ,oFont1,100)
	oprn:say(001530,370,M->Carteira               ,oFont2,100)
	oprn:say(001530,520,"R$"                      ,oFont2,100)
	
	oprn:say(001530,1750,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100)
	
	oprn:say(001580,0120,"Instruções"             ,oFont1,100)
	oprn:say(001580,1520,"(-) Desconto/Abatimento",oFont1,100)
	
	oprn:say(001660,1520,"(-) Outras Deduções"    ,oFont1,100)
	oprn:say(001730,1520,"(+) Mora/Multa"         ,oFont1,100)
	oprn:say(001790,1520,"(+) Outros Acréscimos"  ,oFont1,100)
	oprn:say(001850,1520,"(=) Valor Cobrado"      ,oFont1,100)
	
	
	//Atenção: Caso queira imprimir observações na boleta, utilizar as linhas abaixo
	oprn:say(01600,0120,"PROTESTO NO 5º DIA ÚTIL APÓS O VENCIMENTO.",oFont2,100)
	oprn:say(01640,0120,"Após o Vencimento cobrar Multa de 2%. " ,oFont2,100)
	
	If (INT(SE1->E1_SALDO*100)*0.02)/20 > 0
		cValJ:= ROUND((INT(SE1->E1_SALDO*100)*0.02)/2000,2)
		oprn:say(01680,0120,"Após vencimento cobrar juros diários de R$."+Transform(cValJ,"@E 999,999.99") ,oFont2,100)
	Else
		oprn:say(01680,0120,"Após vencimento cobrar juros",oFont2,100)
	EndIf
	
	oprn:say(001900,0120,"Pagador"               ,oFont1,100)
	oprn:say(001900,0250,SA1->A1_COD  + SA1->A1_NOME           ,oFont8,100)
	
	IF Len(Trim(SA1->A1_CGC)) < 14
		oprn:say(001900,1200,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont8,100)
	Else
		oprn:say(001900,1200,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
	EndIF
	
	oprn:say(001940,0250,SA1->A1_END + " " + SA1->A1_BAIRRO                 ,oFont8,100)
	oprn:say(001980,0250,SA1->A1_CEP + " " + SA1->A1_MUN + " " + SA1->A1_EST,oFont8,100)
	
	oprn:say(002020,0120,"Pagador/Avalista"     ,oFont1,100)
	oprn:say(002020,1520,"Cód.Baixa"            ,oFont1,100)
	oprn:say(002020,1720,"Autenticação Mecânica",oFont1,100)
	
	oprn:say(002050,0010,Replicate("-",1800)    ,oFont1,100)
	
	
	//Terceira Parte da Boleta
	oPrn:Say(002110,0100,M->Nome_Bco,oFont3Bold,100)
	oprn:say(002110,0730,M->Cod_Comp,oFont9,100)
	//Impressão da Linha Digitavel
	oPrn:Say(002125,0890,CB_RN_NN[2],oFont9,100)
	
	oPrn:Box(002180,0100,2310,1500)
	oPrn:Box(002180,1500,2310,2200)
	oprn:box(002310,0100,2390,1500)
	oprn:box(002310,1500,2390,2200)
	
	oprn:box(002390,0100,2470,0350)
	oprn:box(002390,0350,2470,0700)
	oprn:box(002390,0700,2470,0850)
	oprn:box(002390,0850,2470,1060)
	oprn:box(002390,1060,2470,1500)
	oprn:box(002390,1500,2470,2200)
	
	oprn:box(002470,0100,2550,0350)
	oprn:box(002470,0350,2550,0500)
	oprn:box(002470,0500,2550,0650)
	oprn:box(002470,0650,2550,1060)
	oprn:box(002470,1060,2550,1500)
	oprn:box(002470,1500,2550,2200)
	
	oprn:box(002550,1500,2630,2200)
	oprn:box(002550,0100,2780,1500)
	oprn:box(002630,1500,2710,2200)
	oprn:box(002710,1500,2790,2200)
	oprn:box(002790,1500,2870,2200)
	oprn:box(002870,1500,2950,2200)
	
	//oprn:box(002950,0100,3070,2200)
	//oprn:box(002950,0100,3105,2200)
	oprn:box(002780,0100,2950,1500)
	oprn:box(002950,0100,3020,2200)
	
	
	oprn:say(002190,0120,"Pagável em qualquer banco"     ,oFont1,100)
	oprn:say(002190,1520,"Vencimento"             ,oFont1,100)
	oprn:say(002220,0120,"PAGAVEL EM QUALQUER BANCO ATE A DATA DE VENCIMENTO",oFont2,100)
	oprn:say(002220,2000,DtoC(SE1->E1_VENCREA)     ,oFont7,100)
	oprn:say(002250,0120,"APOS VENCIMENTO PAGAR SOMENTE BANCO DO BRASIL",oFont2,100)
	
	oprn:say(002310,0120,"Beneficiário"                ,oFont1,100)
	oprn:say(002310,1080,"CNPJ"                   ,oFont1,100)
	oprn:say(002310,1520,"Agência/Código Beneficiário" ,oFont1,100)
	oprn:say(002340,0120,"QUISVI IND. COM. PROD. QUIMICOS LTDA",oFont2,100)
	oprn:say(002340,1080,"94.273.745/0001-78"     ,oFont2,100)
	oprn:say(002340,1700,M->Ag_Conta              ,oFont7,100)
	oprn:say(002390,0120,"Dt Documento"           ,oFont1,100)
	oprn:say(002390,0370,"Número do Documento"    ,oFont1,100)
	oprn:say(002390,0720,"Esp.Doc."               ,oFont1,100)
	oprn:say(002390,0870,"Aceite"                 ,oFont1,100)
	oprn:say(002390,1080,"Data Processamento"     ,oFont1,100)
	oprn:say(002390,1520,"Nosso Número"           ,oFont1,100)
	oprn:say(002420,0120,DtoC(SE1->E1_EMISSAO)    ,oFont2,100)
	oprn:say(002420,0370,SE1->E1_NUM +" - "+ SE1->E1_PARCELA ,oFont2,100)
	oprn:say(002420,0720,"DM"                     ,oFont2,100)
	oprn:say(002420,0870,M->Aceite                ,oFont2,100)
	oprn:say(002420,1090,DtoC(SE1->E1_EMISSAO)    ,oFont2,100)
	
	oPrn:say(02420,1700,SUBSTRING(CB_RN_NN[3],1,17),oFont7,100) //NOSSO NUMERO
	
	oprn:say(002470,0120,"Uso do Banco"           ,oFont1,100)
	oprn:say(002470,0370,"Carteira"               ,oFont1,100)
	oprn:say(002470,0520,"Espécie"                ,oFont1,100)
	oprn:say(002470,0670,"Quantidade"             ,oFont1,100)
	oprn:say(002470,1090,"Valor"                  ,oFont1,100)
	oprn:say(002470,1520,"(=) Valor do Documento" ,oFont1,100)
	oprn:say(002500,0370,M->Carteira              ,oFont2,100)
	
	oprn:say(002500,0520,"R$"                     ,oFont2,100)
	
	oprn:say(02500,1750,Transform(nValSE1,"@E 999,999,999.99"),oFont7,100)
	
	oprn:say(002550,0120,"Instruções"             ,oFont1,100)
	oprn:say(002550,1520,"(-) Desconto/Abatimento",oFont1,100)
	oprn:say(002630,1520,"(-) Outras Deduções"    ,oFont1,100)
	oprn:say(002710,1520,"(+) Mora/Multa"         ,oFont1,100)
	oprn:say(002790,1520,"(+) Outros Acréscimos"  ,oFont1,100)
	oprn:say(002870,1520,"(=) Valor Cobrado"      ,oFont1,100)
	
	//Atenção: Caso queira imprimir observações na boleta, utilizar as linhas abaixo
	//Atenção: Coloque aqui o codigo dos demais Bancos
	
	oprn:say(02590,0120,"PROTESTO NO 5º DIA ÚTIL APÓS O VENCIMENTO.",oFont2,100)
	oprn:say(02630,0120,"Após o Vencimento cobrar Multa de 2%. " ,oFont2,100)
	
	If (INT(SE1->E1_SALDO*100)*0.02)/20 > 0
		cValJ:= ROUND((INT(SE1->E1_SALDO*100)*0.02)/2000,2)
		oprn:say(02670,0120,"Após vencimento cobrar juros diários de R$."+ALLTRIM(Transform(cValJ,"@E 999,999.99")) ,oFont2,100)
	Else
		oprn:say(02670,0120,"Após vencimento cobrar juros",oFont2,100)
	EndIf
	
	//oprn:say(002950,0120,"Pagador"    ,oFont1,100)
	//oprn:say(002950,0250,SA1->A1_COD + SA1->A1_NOME,oFont8,100)
	
	oprn:say(002790,0120,"Pagador"    ,oFont1,100)
	oprn:say(002790,0250,SA1->A1_COD + SA1->A1_NOME,oFont8,100)
	
	IF Len(Trim(SA1->A1_CGC)) < 14
		oprn:say(002790,1200,transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont8,100)
	Else
		oprn:say(002790,1200,transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont8,100)
	EndIF
	
	oprn:say(002830,0250,SA1->A1_END +' '+SA1->A1_BAIRRO              ,oFont8,100)
	oprn:say(002880,0250,SA1->A1_CEP +' '+SA1->A1_MUN +' '+SA1->A1_EST,oFont8,100)
	oprn:say(002960,0120,"Pagador/Avalista"     ,oFont1,100)
	oprn:say(002960,1520,"Cód.Baixa"            ,oFont1,100)
	oprn:say(002960,1750,"Autenticação Mecânica",oFont1,100)
	oprn:say(003060,1820,"FICHA DE COMPENSAÇÃO" ,oFont2,100)
	
	//MSBAR("INT25",26.8,1.3,M->CodBarras,oprn,.F.,,.T.,0.025,1.5,NIL,NIL,NIL,.F.)
	MSBAR("INT25",26.0,1.3,CB_RN_NN[1],oprn,.F.,,.T.,0.025,1.5,NIL,NIL,NIL,.F.)
	
	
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
	//|           | 04 cCode   String com o conteudo do codigo                 |
	//|           | 05 oPr	   Objeto Printer                                  |
	//|           | 06 lcheck  Se calcula o digito de controle                 |
	//|           | 07 Cor 	   Numero  da Cor, utilize a "common.ch"           |
	//|           | 08 lHort   Se imprime na Horizontal                        |
	//|           | 09 nWidth   Numero do Tamanho da barra em centimetros      |
	//|           | 10 nHeigth  Numero da Altura da barra em milimetros        |
	//|           | 11 lBanner  Se imprime o linha em baixo do codigo          |
	//|           | 12 cFont	 String com o tipo de fonte                    |
	//|           | 13 cMode	 String com o modo do codigo de barras CODE128 |
	//|-----------+------------------------------------------------------------|
	//| Uso      | Impressão de etiquetas c¢digo de Barras para HP e Laser     |
	//+----------+-------------------------------------------------------------+
	*/
	
	
	DbSelectArea("SE1")
	DbSkip()
	
	oprn:endpage()
	
EndDo

//Para Obter um preview da impressão, desabilite a linha abaixo
oprn:PREVIEW()

//oPrn:Print()

oprn:end()

Ms_Flush()

Return


//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*
//                              F U N Ç Õ E S                                         *
//*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*
//Montagem da Linha Digitavel                                  |
Static Function MontaLinha()

M->LineDig := ""
M->nDigito := ""
M->Pedaco  := ""

//Atenção: Acrescentar aqui os codigos dos demais bancos
If M->Banco $ "001"   // Banco do Brasil/ ITAU/ REAL
	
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


//Calculo do Digito da Linha Digitavel
Static Function DV_LINHA()


If M->Banco == "001"	// Brasil
	
	M->nCont  := 0
	M->nPeso  := 2
	
	For i := Len( M->Pedaco ) to 1 Step -1
		
		If ( Val( SubStr( M->Pedaco, i, 1 ) ) * M->nPeso ) > 9
			
			M->nVal  := Val( SubStr( M->Pedaco, i, 1 ) ) * M->nPeso
			M->nCont += ( Val( SubStr( Str( nVal, 2 ), 1, 1 ) ) + Val( SubStr( Str( nVal, 2 ), 2, 1 ) ) )
		Else
			M->nCont += Val( SubStr( M->Pedaco, i, 1 ) ) * M->nPeso
		EndIf
		
		M->nPeso --
		
		If M->nPeso == 0
			M->nPeso := 2
		EndIf
	Next
	
	M->Resto := ( M->nCont % 10 )
	
	If M->Resto == 0
		
		M->nDigito := "0"
	Else
		M->Resto := 10 - M->Resto
		M->nDigito := Str( M->Resto, 1 )
	EndIf
	
EndIf

Return


//Calculo do Digito Verificador do Nosso Numero
Static Function NNumDV()

lPeso1  := .F.
nCont   := 0
cCampo  := '2321243'+Alltrim(M->NumBoleta)

For i := Len( cCampo ) To 1 Step -1
	If lPeso1
		nVal  := Val( SubStr( cCampo, i, 1 ) )
		nCont += nVal
	Else
		nVal  := Val( SubStr( cCampo, i, 1 ) ) * 2
		If nVal > 9
			nCont += ( nVal - 9 )
		Else
			nCont += nVal
		EndIf
	EndIf
	lPeso1 := !lPeso1
Next

If nCont < 10
	Resto := nCont
Else
	Resto := ( nCont % 10 )
EndIf

If Resto == 0
	M->DV_NNUM := "0"
Else
	Resto := 10 - Resto
	M->DV_NNUM := Str( Resto, 1 )
EndIf

// calcular o segundo digito verificador...
// calculo atraves do modulo 11

Do While .t.
	cCampo	:= xCampo + M->DV_NNUM
	nCont	:= 0
	nPeso	:= 2
	
	For i := Len( cCampo ) to 1 Step -1
		nCont += Val( SubStr( cCampo, i, 1 ) ) * nPeso
		nPeso ++
		If nPeso == 8
			nPeso := 2
		EndIf
	Next
	If nCont < 11
		Resto := nCont
	Else
		Resto := ( nCont % 11 )
	EndIf
	If Resto == 1
		If M->DV_NNUM  == "9"
			M->DV_NNUM := "0"
		Else
			M->DV_NNUM := Str ( Val( M->DV_NNUM ) + 1, 1 )
		EndIf
		Loop
	ElseIf Resto == 0
		M->DV_NNUM += "0"
	Else
		Resto := 11 - Resto
		M->DV_NNUM += Str( Resto, 1 )
	EndIf
	Exit
EndDo

Return ()

//Calculo do Digito do Codigo de Barras

Static Function BarraDV(cCampo)

nCont := 0
nPeso := 2

For I := 43 To 1 Step -1
	nCont := nCont + ( Val( SubStr( cCampo,I,1 )) * nPeso )
	nPeso := nPeso + 1
	If nPeso >  9
		nPeso := 2
	EndIf
Next

Resto  := ( nCont % 11 )

If Resto == 0 .Or. Resto == 1 .Or. Resto == 0
	cDvBarra := "1"
Else
	Result    := ( 11 - Resto )
	cDvBarra := Str(Result,1)
EndIf

Return(cDvBarra)




Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

LOCAL bldocnufinal := cNroDoc
LOCAL blvalorfinal := strzero(nValor*100,10)
LOCAL dvnn         := 0
LOCAL dvcb         := 0
LOCAL dv           := 0
LOCAL NN           := ''
LOCAL RN           := ''
LOCAL CB           := ''
LOCAL s            := ''
Local dDtBase	   := ctod("07/10/1997")
Local cFatorVencto := ""

//Calculo do Fator de Vencimento do Titulo
cFatorVencto := Str( SE1->E1_VENCREA - dDtBase, 4 )

// - Montagem do Nosso Numero
If 	xBanco = "001"
	snn  := bldocnufinal     // Nosso Numero
	dvnn := BbMod10(snn)    // Digito verificador no Nosso Numero
	NN   := BlDocNuFinal + AllTrim(dvnn)
	xDvNossoNum := AllTrim(dvnn)
ElseIf 	xBanco = "041"
	snn  := bldocnufinal     // Nosso Numero
	dvnn := Mod10_041( snn )    // Digito verificador no Nosso Numero
	NN   := Mod11_041( snn + AllTrim( Str( dvnn, 1, 0 ) ) )
	xDvNossoNum := Right( NN, 2 )
ElseIf 	xBanco = "237"
	snn  := bldocnufinal  // Nosso Numero
	dvnn := ModSaf(cCarteira + snn)  // Digito verificador no Nosso Numero
	NN   := cCarteira + BlDocNuFinal + AllTrim(dvnn)
	xDvNossoNum := AllTrim(dvnn)
ElseIf	xBanco = "341"
	snn  := xAgencia + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero
	dvnn := modulo10(snn)    // Digito verificador no Nosso Numero
	NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
	xDvNossoNum := AllTrim(Str(dvnn))
ElseIf  xBanco = "104"
	snn  := bldocnufinal   // Nosso Numero
	dvnn := Mod11Cef( snn )  // Digito verificador no Nosso Numero
	NN   := snn + AllTrim( Str( dvnn ) )
	xDvNossoNum := AllTrim( Str( dvnn ) )
EndIf

// - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
If 	xBanco = "001" // Banco do Brasil
	//Compor a barra sem o Digito verificador
	scb := 	"001"    + ;
	"9"              + ;
	cFatorVencto     + ;
	blvalorfinal     + ;
	"000000"         + ;
	bldocnufinal     + ;
	xCartCob
	//Calculo do Digito do Codigo de Barras
	cDDV := BarraDV(scb)
	//Compor a barra com o Digito verificador
	CB   := "001"    + ;
	"9"              + ;
	cDDV             + ;
	cFatorVencto     + ;
	blvalorfinal     + ;
	"000000"         + ;
	bldocnufinal     + ;
	xCartCob
ElseIf 	xBanco = "041" // Banrisul
	cLivre:="21"                +;
	Left(xAgencia,4)    +;
	Left(xCodCedente,7) +;
	bldocnufinal        +;
	"40"
	nDvCl1 := Mod10_041(cLivre)
	cLivre := Mod11_041(cLivre+AllTrim(Str(nDvCl1)))
	
	//Compor a barra para calcular o DAC
	cb   :=	"041"               +;
	"9"                 +;
	cFatorVencto        +;
	blvalorfinal        +;
	cLivre
	
	//Calculo do Digito do Codigo de Barras
	cDDV := BbBarraDv(cb)
	
	//Compor a barra com o Digito verificador
	cb   :=	"041"               +;
	"9"                 +;
	cDDV                +;
	cFatorVencto        +;
	blvalorfinal        +;
	cLivre
	
ElseIf 	xBanco = "237" // Bradesco
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + cAgencia + cCarteira + _cNossoNum + xCodCedente + "0"
	dvcb := mod11CB(scb)	//digito verificador do codigo de barras
	CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
ElseIf 	xBanco = "341" // Itau
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + cAgencia + cConta + cDacCC + "000"
	dvcb := mod11CB(scb)	//digito verificador do codigo de barras
	CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
ElseIf  xBanco = "104"
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + bldocnufinal + cAgencia + "870" + cConta
	dvcb := mod11CB(scb)	//digito verificador do codigo de barras
	CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
EndIf

// - Montagem da Linha Digitavel

If 	xBanco = "001" // Banco do Brasil
	nDigito := ""
	Pedaco  := ""
	//Primeiro Campo
	//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
	Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
	cDigito := BbLdDv(Pedaco)
	cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." +;
	Substr(CB,21,4) + cDigito + Space(2)
	//Segundo Campo
	Pedaco  := Substr(CB,25,10)
	nDigito := BbLdDv(Pedaco)
	cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
	//Terceiro Campo
	Pedaco  := Substr(CB,35,10)
	nDigito := BbLdDv(Pedaco)
	cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
	//Quarto Campo
	cCampo4 := cDDV + Space(2)
	//Quinto Campo
	cCampo5  := cFatorVencto + blvalorfinal
	RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
	
ElseIf 	xBanco = "041" // Banrisul
	
	srnX := xBanco +"921"+ Left(xAgencia,4) + Left(xCodCedente,7) + Left(xNossoNum,8) + "40" + Right( cb, 2 )
	
	campo1 := Left( srnX, 9 )
	dv1 := AllTrim( Str( mod10_041( campo1 ) ) )
	
	campo2 := SubStr( srnX, 10, 10 )
	dv2 := AllTrim( Str( mod10_041( campo2 ) ) )
	
	campo3 := Right( srnX, 10 )
	dv3 := AllTrim( Str( mod10_041( campo3 ) ) )
	
	Campo1 := Left( Campo1, 5 ) +"."+ SubStr( Campo1, 6, 4 ) + dv1
	Campo2 := Left( Campo2, 5 ) +"."+ SubStr( Campo2, 6, 5 ) + dv2
	Campo3 := Left( Campo3, 5 ) +"."+ SubStr( Campo3, 6, 5 ) + dv3
	Campo4 := cDDV +"  "+ cFatorVencto + StrZero( ( nValor * 100 ), 10 )
	
	RN := Campo1 + " " + Campo2 + " " + Campo3 + "  " + Campo4
	
ElseIf 	xBanco = "237" // Bradesco
	
	srnX := xBanco +"9"+ Left(xAgencia,4) + xCartCob + Left(xNossoNum,11) + Left(xCodCedente,7) + "0"
	
	campo1 := Left( srnX, 9 )
	dv1 := AllTrim( Str( modulo10( campo1 ) ) )
	
	campo2 := SubStr( srnX, 10, 10 )
	dv2 := AllTrim( Str( modulo10( campo2 ) ) )
	
	campo3 := Right( srnX, 10 )
	dv3 := AllTrim( Str( modulo10( campo3 ) ) )
	
	Campo1 := Left( Campo1, 5 ) +"."+ SubStr( Campo1, 6, 4 ) + dv1
	Campo2 := Left( Campo2, 5 ) +"."+ SubStr( Campo2, 6, 5 ) + dv2
	Campo3 := Left( Campo3, 5 ) +"."+ SubStr( Campo3, 6, 5 ) + dv3
	Campo4 := AllTrim( Str( dvcb ) ) +"  "+ cFatorVencto + StrZero( ( nValor * 100 ), 10 )
	
	RN := Campo1 + " " + Campo2 + " " + Campo3 + "  " + Campo4
	/*
	srn := cBanco + "9" + cAgencia + SubStr(cCarteira,1,1)
	dv := modulo10(srn)
	RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
	srn := SubStr(cCarteira,2,1) + SubsTr(bldocnuFinal,1,9) // posicao 6 a 15 do campo livre
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
	srn := SubsTr(bldocnuFinal,10,2) + xCodCedente + "0"         // posicao 16 a 25 do campo livre
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
	RN := RN + AllTrim(Str(dvcb)) + ' '
	RN := RN + cFatorVencto + StrZero((nValor * 100),10)
	*/
ElseIf 	xBanco = "341" // Itau
	srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
	dv := modulo10(srn)
	RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
	srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(cAgencia,1,3) // posicao 6 a 15 do campo livre
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
	srn := SubsTr(cAgencia,4,1) + cConta + cDacCC + "000" // posicao 16 a 25 do campo livre
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
	RN := RN + AllTrim(Str(dvcb)) + ' '
	RN := RN + cFatorVencto + StrZero((nValor * 100),10)
	
ElseIf  xBanco = "104" // CEF
	nDigito := ""
	Pedaco  := ""
	//Primeiro Campo
	//Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
	Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
	cDigito := CefLdDv(Pedaco)
	cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." + Substr(CB,21,4) + cDigito + Space(2)
	//Segundo Campo
	Pedaco  := Substr(CB,25,10)
	nDigito := CefLdDv(Pedaco)
	cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
	//Terceiro Campo
	Pedaco  := Substr(CB,35,10)
	nDigito := CefLdDv(Pedaco)
	cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
	//Quarto Campo
	cCampo4 := AllTrim( Str( dvcb ) ) + Space(2)
	//Quinto Campo
	cCampo5  := cFatorVencto + blvalorfinal
	RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
EndIf

Return({CB,RN,NN})



Static Function BbMod10(cData) // Banco do Brasil

nCont := 0
nPeso := 9

For i := Len(cData) To 1 Step -1
	nCont := nCont + (Val(SUBSTR(cData,i,1))) * nPeso
	nPeso := nPeso - 1
	If nPeso == 1
		nPeso := 9
	Endif
Next

Resto := ( nCont % 11 )

If Resto < 10
	cDv := Str(Resto,1)
Else
	cDv := "X"
EndIf

Return(cDv)



Static Function BbLdDv(cCampo)

// Banco do Brasil
nCont  := 0
Peso   := 2

For i := Len(cCampo) to 1 Step -1
	If Peso == 3
		Peso := 1
	Endif
	If Val(SUBSTR(cCampo,i,1))*Peso >= 10
		nVal  := Val(SUBSTR(Pedaco,i,1)) * Peso
		nCont := nCont+(Val(SUBSTR(Str(nVal,2),1,1))+Val(SUBSTR(Str(nVal,2),2,1)))
	Else
		nCont:=nCont+(Val(SUBSTR(Pedaco,i,1))* Peso)
	Endif
	Peso := Peso + 1
Next

Dezena  := Substr(Str(nCont,2),1,1)
Resto   := ( (Val(Dezena)+1) * 10) - nCont

If Resto   == 10
	cDigito := "0"
Else
	cDigito := Str(Resto,1)
EndIf

Return(cDigito)
