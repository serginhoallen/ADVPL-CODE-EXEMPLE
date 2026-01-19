#INCLUDE "Protheus.Ch"                       
#INCLUDE "ap5mail.ch"
#INCLUDE "colors.ch"
#INCLUDE "Totvs.ch"
#INCLUDE "Tbiconn.ch"
#INCLUDE "Topconn.ch"
#INCLUDE "TbiCode.ch"




User Function BOLETORL()

//Local _ParametroBanco := GETMV("MV_DEFBOL")
Local   lPrimVez   := .T.
Local 	aDadosEmp  := {}
Local   nFaixaAtu	:= 0
Private oPrint
Private lGravaNn   := .F.
Private lPrint     := .F.
Private cPerg      := "BOLETORL"
Private nPagNum    := 0
Private nTaxaDia   := 0
Private nTaxaMul   := 0
Private nVlAtraso  := 0
Private xBanco     := ""
Private xNumBanco  := ""
Private xNomeBanco := ""
Private xAgencia   := ""
Private xConta     := ""
Private xDvConta   := ""                                                                         
Private xCartCob   := ""
Private xCodCedente:= ""
Private yNumBanco  := ""
Private yAgencia   := ""
Private yConta     := ""
Private xNossoNum  := ""
Private yNossoNum  := ""
Private _cNossoNum := ""
Private xDvNossoNum:= ""
Private xMsg1      := ""
Private xMsg2      := ""
Private cLoc1      := ""
Private cLoc2      := ""
Private cCartNnDvDv:= ""
Private cCodCli    := ""
Private xEmailTo   := ""
Private cTabParc   := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Private cDMDS := ""
/*
If _ParametroBanco <>"033"
Alert("Utilizar o Boleto Bancário "+_ParametroBanco)
Return()
Endif
*/
// - Verifica se Existem as Perguntas da Rotina, Se n? existirem serao criadas
//     cGpo ,cOrd,cPergunt                ,  ,  ,cVa     ,cTp,nT,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01        ,cDefSpa1,cDefEng1,cCnt01,cDef02        ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
PutSx1(cPerg,"01","Do vencimento ?"			,"","","mv_ch1","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR01",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"02","Até o vencimento ?"		,"","","mv_ch2","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"03","Do prefixo ?"			,"","","mv_ch3","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR03",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"04","Até o prefixo ?"			,"","","mv_ch7","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR07",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"05","Do titulo ?"				,"","","mv_ch4","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR04",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"06","Até o titulo ?"			,"","","mv_ch8","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR08",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"07","Da parcela ?"			,"","","mv_ch5","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR05",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"08","Até a parcela ?"			,"","","mv_ch9","C",02,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR09",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"09","Do tipo ?"				,"","","mv_ch6","C",03,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR06",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"10","Até tipo ?"				,"","","mv_cha","C",03,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR10",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"11","Vencimento ?"			,"","","mv_chd","N",01,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR11","Do Título   ",""      ,""      ,""    ,"Apresentação",""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"12","Carteira ?"				,"","","mv_che","N",01,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR12","101"         ,""      ,""      ,""    ,"201"         ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"13","Banco ?"					,"","","mv_chc","C",03,00,00,"G" ,""  ,"SA6",""     ,""   ,"MV_PAR13",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"14","Agencia ?"				,"","","mv_chc","C",05,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR14",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
PutSx1(cPerg,"15","Conta ?"					,"","","mv_chc","C",10,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR15",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")

If !Pergunte(cPerg,.T.)
	Return
EndIf

SM0->(DbSeek(cEmpAnt+cFilAnt))
aDadosEmp  := {	SM0->M0_NOMECOM,;							//[1]Nome da Empresa
SM0->M0_ENDCOB,; 											//[2]Endereco cobranca
AllTrim(SM0->M0_BAIRCOB) + ", " + ;                     	//[3]Bairro Cobranca
AllTrim(SM0->M0_CIDCOB)  + ", " + ;                     	//[4]Cidade Cobranca
SM0->M0_ESTCOB,; 								        	//[5]UF Cobranca
"CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),; 		//[6]CEP
"PABX/FAX: " + SM0->M0_TEL,; 								//[7]Telefones
Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),; 			//[8]CNPJ
"I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999"),;	//[9]Insc Estadual
SM0->M0_ENDENT,; 											//[10]Endereco
SM0->M0_CIDENT,; 											//[11]Cidade
SM0->M0_ESTENT}  											//[12]Estado


cQuery := "SELECT E1_TIPO, E1_SALDO, E1_ACRESC, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_PARCELA, "
cQuery +=       " E1_EMISSAO, E1_VENCREA, E1_NUMBCO, E1_PORTADO, E1_CONTA, "
cQuery +=       " E1_IRRF, E1_ISS, E1_INSS, E1_PIS, E1_COFINS, E1_CSLL, E1_PORCJUR "
cQuery += "FROM " + RetSqlName("SE1") + " SE1 "
cQuery += "WHERE SE1.E1_FILIAL =        '" + xFilial("SE1") + "' "
cQuery += "AND   SE1.E1_PREFIXO BETWEEN '" +      MV_PAR03  + "' "
cQuery += "AND                      '" +      MV_PAR04  + "' "
cQuery += "AND   SE1.E1_NUM     BETWEEN '" +      MV_PAR05  + "' "
cQuery += "AND                      '" +      MV_PAR06  + "' "
cQuery += "AND   SE1.E1_PARCELA BETWEEN '" +      MV_PAR07  + "' "
cQuery += "AND                      '" +      MV_PAR08  + "' "
cQuery += "AND   SE1.E1_TIPO    BETWEEN '" +      MV_PAR09  + "' "
cQuery += "AND                      '" +      MV_PAR10  + "' "
cQuery += "AND   SE1.E1_VENCREA BETWEEN '" + DtoS(MV_PAR01) + "' "
cQuery += "AND                      '" + DtoS(MV_PAR02) + "' "
cQuery += "AND   SE1.E1_BAIXA = '' "
cQuery += "AND   SE1.D_E_L_E_T_ = ' '  "
cQuery += "ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)

TCSetField("T_SE1","E1_EMISSAO","D",08,00)
TCSetField("T_SE1","E1_VENCREA","D",08,00)
TCSetField("T_SE1","E1_IRRF"   ,"N",14,02)
TCSetField("T_SE1","E1_ISS"    ,"N",14,02)
TCSetField("T_SE1","E1_INSS"   ,"N",14,02)
TCSetField("T_SE1","E1_PIS"    ,"N",14,02)
TCSetField("T_SE1","E1_COFINS" ,"N",14,02)
TCSetField("T_SE1","E1_CSLL"   ,"N",14,02)
TCSetField("T_SE1","E1_SALDO"  ,"N",14,02)
TCSetField("T_SE1","E1_ACRESC" ,"N",14,02)

DbSelectArea("T_SE1")
//Count to nReg
DbGoTop()

Do While !EOF()
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1")+T_SE1->E1_CLIENTE+T_SE1->E1_LOJA)
		DbSelectArea("T_SE1")
		T_SE1->( dbSkip() )
		Loop
	EndIf
	
	//Chamado #4482 - Nao permitir que seja impresso boleto caso a condicao de pagamento seja "pagamento antecipado"
	//Posiciona o SF2 (Cabecalho da NF) para ver se a condicao de pagamento eh 'pagamento antecipado'
	ChkFile('SF2') // Abertura da tabela
	ChkFile('SE4') // Abertura da tabela
	cCond := ""
	cCond := Posicione( "SF2", 2, xFilial("SF2") + T_SE1->E1_CLIENTE + T_SE1->E1_LOJA + T_SE1->E1_NUM + T_SE1->E1_PREFIXO, "F2_COND" )
	cCond := Posicione( "SE4", 1, xFilial("SE4") + cCond, "E4_CTRADT" )
	
	If cCond == "1" //Se for pagamento antecipado, nao imprime o boleto
		Aviso("Atenção", "O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" não será impresso, pois a condição de pagamento é 'Pagamento Antecipado'!", {"OK"}, 3 )
		T_SE1->( dbSkip() )
		Loop
	EndIf
	
	aDatSacado := {}
	cCodCli    := AllTrim(SA1->A1_COD) + AllTrim(SA1->A1_LOJA)
	
	If !Empty(SA1->A1_ENDCOB)
		aDatSacado :=  {AllTrim(SA1->A1_NOME),;						// [1]Razao Social
		AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA,;					// [2]Codigo
		AllTrim(SA1->A1_ENDCOB )+" - "+AllTrim(SA1->A1_BAIRROC),;	// [3]Endereco
		AllTrim(SA1->A1_MUNC ),;									// [4]Cidade
		SA1->A1_ESTC,;												// [5]Estado
		SA1->A1_CEPC,;												// [6]CEP
		SA1->A1_CGC}												// [7]CGC
	Else
		aDatSacado :=  {AllTrim(SA1->A1_NOME),;						// [1]Razao Social
		AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA,;					// [2]Codigo
		AllTrim(SA1->A1_END )+" - "+AllTrim(SA1->A1_BAIRRO),;		// [3]Endereco
		AllTrim(SA1->A1_MUN ),;										// [4]Cidade
		SA1->A1_EST,;												// [5]Estado
		SA1->A1_CEP,;												// [6]CEP
		SA1->A1_CGC}												// [7]CGC
	EndIf
	
	If !Empty( T_SE1->E1_NUMBCO )
		xBanco := T_SE1->E1_PORTADO
		xConta := Substr(T_SE1->E1_CONTA,1,5)
		
		DbSelectArea("SA6")
		DbSetOrder(1)
		
		If DbSeek( xFilial("SA6") + xBanco + MV_PAR14 + MV_PAR15 )
			
			If xBanco == "033"
				xNomeBanco  := SA6->A6_NOME
				xNumBanco   := "0337"
				xCartCob    := IIf(MV_PAR12==1,"101","201")
				xAgencia    := AllTrim( SA6->A6_AGENCIA )
				xDVAgencia  := ""
				xConta      := AllTrim( SA6->A6_NUMCON )
				xDVConta    := SA6->A6_DVCTA
				xCodCedente := ""
			ElseIf	xBanco = "237"
				xNomeBanco  := "BRADESCO"
				xNumBanco   := "2372"
				xCartCob    := "02"
				xAgencia    := subs(sa6->a6_agencia,2,4) //AllTrim( SA6->A6_AGENCIA )
				xDVAgencia  := "7"
				xConta      := "00"+Substr(AllTrim( SA6->A6_NUMCON ),1,5)
				xDVConta    := SA6->A6_DVCTA //Substr(AllTrim( SA6->A6_NUMCON ),7,1)
				xCodCedente := ""
				nTaxaDia    := 0.1
			ElseIf xBanco == "341"
				xNomeBanco  := SA6->A6_NOME
				xNumBanco   := "3417"
				xCartCob    := ""
				xAgencia    := ""
				xDVAgencia  := ""
				xCodCedente := ""
				xConta      := ""
				xDVConta    := ""
			Else
				MsgAlert("Banco "+ xBanco +" não configurado para impressão de boleto!")
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop
			EndIf
		Else
			MsgAlert("Banco "+ xBanco +" não cadastrado!")
			DbSelectArea("T_SE1")
			T_SE1->(DBSKIP())
			Loop
		Endif
		
	Else
		
		If !Empty(MV_PAR13)
			xBanco     := MV_PAR13
			
			If !Empty( xBanco )
				DbSelectArea("SA6")
				DbSetOrder(1)
				
				If DbSeek( xFilial("SA6") + xBanco + MV_PAR14 + MV_PAR15 )
					
					If xBanco == "033"
						xNomeBanco  := SA6->A6_NOME
						xNumBanco   := "0337"
						xCartCob    := IIf(MV_PAR12==1,"101","201")
						xAgencia    := AllTrim( SA6->A6_AGENCIA )
						xDVAgencia  := ""
						xConta      := AllTrim( SA6->A6_NUMCON )
						xDVConta    := SA6->A6_DVCTA
						xCodCedente := ""
					ElseIf	xBanco = "237"
						xNomeBanco  := "BRADESCO"
						xNumBanco   := "2372"
						xCartCob    := "02"
						xAgencia    := subs(sa6->a6_agencia,2,4) //AllTrim( SA6->A6_AGENCIA )
						xDVAgencia  := "7"
						xConta      := "00"+Substr(AllTrim( SA6->A6_NUMCON ),1,5)
						xDVConta    := SA6->A6_DVCTA //Substr(AllTrim( SA6->A6_NUMCON ),7,1)
						xCodCedente := ""
						nTaxaDia    := 0.1
					ElseIf xBanco == "341"
						xNomeBanco  := SA6->A6_NOME
						xNumBanco   := "3417"
						xCartCob    := ""
						xAgencia    := ""
						xDVAgencia  := ""
						xCodCedente := ""
						xConta      := ""
						xDVConta    := ""
					Else
						MsgAlert("Banco "+ xBanco +" não configurado para impressão de boleto!")
						DbSelectArea("T_SE1")
						T_SE1->(DBSKIP())
						Loop
					EndIf
				Else
					MsgAlert("Banco "+ xBanco +" não cadastrado!")
					DbSelectArea("T_SE1")
					T_SE1->(DBSKIP())
					Loop
				Endif
			EndIf
			
		Else
			Alert("Informe Banco de Cobrança!")
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return
		EndIf
	Endif
	
	xEmailTo   := SA1->A1_EMAIL
	yNumBanco  := SA6->A6_COD
	yAgencia   := SA6->A6_AGENCIA
	yConta     := SA6->A6_NUMCON
	
	If xBanco == "341"
		xMsg1		:= "ATÉ  O VENCIMENTO PAGUE PREFERENCIALMENTE NO ITAÚ?
		xMsg2		:= "APOS O VENCIMENTO PAGUE SOMENTE NO ITAÚ?
	ElseIf xBanco == "033"
		xMsg1		:= "PAGAVEL PREFERENCIALMENTE NO BANCO SANTANDER."
		xMsg2		:= ""
	ElseIf xBanco == "237"
		xMsg1		:= "PAGÁVEL PREFERENCIALMENTE NA REDE BRADESCO, "
		xMsg2		:= "OU BRADESCO EXPRESSO."
	Else
		xMsg1		:= "PAGÁVEL EM QUALQUER BANCO ATE O VENCIMENTO"
		xMsg2		:= "APOS O VENCIMENTO, SOMENTE NO " + xNomeBanco
	EndIf
	
	xMensg1    := "TAXA JUROS 2% MES."
	xMensg2    := "TAXA MULTA 2%. SUJEITO A PROTESTO APOS 5 DIAS."
	
	If xBanco == "033"
		DbSelectArea("SEE")
		DbSetOrder(1)
		If !DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta  )
			Alert("Conta Cobrança Sem Parâmetros !")
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return()
		EndIf
		
		nFaixaAtu := AllTrim( SEE->EE_FAXATU )
		xCodCedente := AllTrim( SEE->EE_CODEMP )
		
	Else
		
		DbSelectArea("SEE")
		DbSetOrder(1)
		If !DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )
			Alert("Conta Cobrança Sem Parâmetros !")
			Set Century Off
			DbSelectArea("T_SE1")
			DbCloseArea()
			Return
		EndIf
		nFaixaAtu   := AllTrim( SEE->EE_FAXATU)
		xCodCedente := AllTrim( SEE->EE_CODEMP)
		xCartCob    := SEE->EE_CODCART
	EndIf
	
	aDadosBanco  := {   xNumBanco,;   // [1]Numero do Banco
	xNomeBanco,;  // [2]Nome do Banco
	xAgencia,;    // [3]Ag?cia
	xConta,;      // [4]Conta Corrente
	xDvConta,;    // [5]D?ito da conta corrente
	xCartCob,;    // [6]Codigo da Carteira
	xCodCedente } // [7]Codigo Cedente
	
	// - Verifica se e reimpressao carrega o mesmo conteudo para o Nosso Numero
	lGravaNn := .T.
	
	DbSelectArea("T_SE1")
	
	If Empty( T_SE1->E1_NUMBCO )
		
		xNossoNum := nFaixaAtu
		yNossoNum := _cNossoNum := xNossoNum
		
	Else
		
		If !Empty( T_SE1->E1_PORTADO ) .And. ( T_SE1->E1_PORTADO == xBanco .And. Alltrim(T_SE1->E1_CONTA) == Alltrim(yConta) )
			
			If MsgYesNo("O titulo "+ T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA +" já foi impresso. Deseja reimprimi-lo?")
				
				If xBanco == "033"
					
					xNossoNum := Left( T_SE1->E1_NUMBCO, Iif( xBanco == "033", 12, Len( T_SE1->E1_NUMBCO)))
					
				ElseIf xBanco == "237"
					
					xNossoNum := Subs(T_SE1->E1_NUMBCO,1,11 )
					
				ElseIf xBanco == "341"
					
					xNossoNum := substr(T_SE1->E1_NUMBCO, 4,8)//AllTrim( Right( T_SE1->E1_NUMBCO, Iif( xBanco == "341", 12, Len( T_SE1->E1_NUMBCO))))
					
				EndIf
				
				yNossoNum := _cNossoNum := xNossoNum
				lGravaNn := .F.
				
			Else
				DbSelectArea("T_SE1")
				T_SE1->(DBSKIP())
				Loop
			EndIf
		Else
			Alert("Título já possui cobrança em outro portador ("+ T_SE1->E1_PORTADO +")!")
			DbSelectArea("T_SE1")
			T_SE1->(DBSKIP())
			Loop
		EndIf
	EndIf
	
	If lPrimVez
		lPrimVez := .F.
		oPrint:=TMSPrinter():New( "Boleto Bancario" )
		oPrint:SetPortrait()
	EndIf
	
	DbSelectArea("T_SE1")
	cDMDS := "DM"
	
	_nVlrAbat := SomaAbat(T_SE1->E1_PREFIXO,T_SE1->E1_NUM,T_SE1->E1_PARCELA,"R",1,,T_SE1->E1_CLIENTE,T_SE1->E1_LOJA)
	
	//								Codigo Banco         Agencia	C.Corrente     Digito C/C    Carteira      Nosso Numero   Valor com abatimento e acr?cimo
	CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum, T_SE1->E1_SALDO - _nVlrAbat + T_SE1->E1_ACRESC )
	
	aDadosTit    := {	" " + AllTrim(T_SE1->E1_NUM) + " " + AllTrim(T_SE1->E1_PARCELA),;  // [1] Numero do titulo
	T_SE1->E1_EMISSAO                              	,;  // [2] Data da emiss? do t?ulo
	Date()                                  		,;  // [3] Data da emiss? do boleto
	T_SE1->E1_VENCREA								,;  // [4] Data do vencimento
	T_SE1->E1_SALDO									,;  // [5] Valor do t?ulo
	CB_RN_NN[3]										,;  // [6] Nosso n?ero (Ver f?mula para calculo)
	T_SE1->E1_PREFIXO                              	,;  // [7] Prefixo da NF
	T_SE1->E1_TIPO	                               	,;  // [8] Tipo do Titulo
	T_SE1->E1_IRRF		                           	,;  // [9] IRRF
	T_SE1->E1_ISS	                             	,;  // [10] ISS
	T_SE1->E1_INSS 	                               	,;  // [11] INSS
	T_SE1->E1_PIS                                  	,;  // [12] PIS
	T_SE1->E1_COFINS                               	,;  // [13] COFINS
	T_SE1->E1_CSLL                               	,;  // [14] CSLL
	_nVlrAbat                                       ,;  // [15] Abatimentos
	T_SE1->E1_ACRESC                                 }  // [16] Acrescimos
	
	If xBanco == "033"
		nVlAtraso := ( ( aDadosTit[5] * 0.08 ) / 30 )
	Else
		nVlAtraso := ( ( ( aDadosTit[5] - aDadosTit[15] ) * ( T_SE1->E1_PORCJUR / 100 ) ) )
	EndIf
	
	aBolText  := {;
	xMsg1,;		//[1]
	xMsg2,;		//[2]
	xMensg1,;	//[3]
	xMensg2,;	//[4]
	"",;		//[5]
	"" }		//[6]
	
	
	If lGravaNn
		DbSelectArea("SE1")
		DbSetOrder(1)
		If DbSeek( xFilial("SE1") + T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA + T_SE1->E1_TIPO )
			RecLock("SE1",.F.)
			If xBanco $ "341/033/237"
				SE1->E1_PORTADO	:= xBanco
				SE1->E1_CONTA	:= yConta
				SE1->E1_AGEDEP  := yAgencia
				
				If xBanco == "033"
					SE1->E1_NUMBCO := xNossoNum + xDvNossoNum
				ElseIf xBanco == "341"
					SE1->E1_NUMBCO := xCartCob + xNossoNum + xDvNossoNum
				Else
					SE1->E1_NUMBCO  := xNossoNum + xDvNossoNum
				EndIf
				
				MsUnLock()
				DbSelectArea("SEE")
				DbSetOrder(1)
				If xBanco == "237"
					DbSelectArea("SEE")
					DbSetOrder(1)
					DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta )
					RecLock( "SEE", .F. )
					yNossoNum := SOMA1( yNossoNum )
					SEE->EE_FAXATU := yNossoNum
					MsUnLock()
				Else
					If( DbSeek( xFilial("SEE") + yNumBanco + yAgencia + yConta ))//+ "000") )
						RecLock("SEE",.F.)
						yNossoNum := Soma1( yNossoNum )
						SEE->EE_FAXATU := yNossoNum
						MsUnLock()
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
	Impress( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )
	
	DbSelectArea("T_SE1")
	lPrint := .T.
	T_SE1->(DBSKIP())
EndDo

DbSelectArea("T_SE1")
DbCloseArea()

If lPrint
	
	oPrint:Setup()
	oPrint:Preview()
	
EndIf

Return Nil



Static Function Impress( oPrint, aDadosEmp, aDadosTit, aDadosBanco, aDatSacado, aBolText, CB_RN_NN )

Local oFont4  := TFont():New("Arial"      ,9,4 ,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont6  := TFont():New("Arial"      ,9,6 ,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont6b := TFont():New("Arial"      ,9,8 ,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont8a := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont8c := TFont():New("Courier New",9,8 ,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont18c:= TFont():New("Courier New",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont9  := TFont():New("Arial"      ,9,9 ,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10 := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10N:= TFont():New("Arial"      ,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont16 := TFont():New("Arial"      ,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFont16n:= TFont():New("Arial"      ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont24 := TFont():New("Arial"      ,9,24,.T.,.T.,5,.T.,5,.T.,.F.)
Local oFontW  := TFont():New("Wingdings"  ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont3Bold := TFont():New("Arial Black"		      ,09,14,,.T.,,,,,.F.)  //Nome do Banco
Local i       := 0

nPagNum++

oPrint:StartPage()

//Primeira Parte - Recibo do Sacado
//	oPrint:Say(010,0100,aDadosBanco[2],oFont3Bold,100) //nome do banco
//oPrint:SayBitmap(010,0100,"033.png",380,83)	// Logotipo do Banco
	If xBanco = "341"
		oPrint:SayBitmap(010,0100,"341.bmp",310,80)	// Logotipo do Banco
	ElseIf xBanco = "237"
		oPrint:SayBitmap(010,0100,"237.bmp",380,83)	// Logotipo do Banco
	ElseIf xBanco = "033"
		oPrint:SayBitmap(010,0100,"033.png",380,83)	// Logotipo do Banco
	Else
		oPrint:Say  (nLinha - 0066,0100,aDadosBanco[2],oFont16)	// [2]Nome do Banco
	EndIf
oPrint:say(010,0760,Left( aDadosBanco[1], 3 ) +"-"+ Right( aDadosBanco[1], 1 ),oFont24,100)
oPrint:Say(020,1550,"RECIBO DE ENTREGA",oFont4,100)

oPrint:Box(00090,0100,0220,1500)
oPrint:Box(00090,1500,0220,2000)
oPrint:box(00220,0100,0300,1500)
oPrint:box(00220,1500,0300,2000)

oPrint:box(00300,0100,0380,0350)
oPrint:box(00300,0350,0380,0700)
oPrint:box(00300,0700,0380,0850)
oPrint:box(00300,0850,0380,1060)
oPrint:box(00300,1060,0380,1500)
oPrint:box(00300,1500,0380,2000)

oPrint:box(00380,0100,0460,0350)
oPrint:box(00380,0350,0460,0500)
oPrint:box(00380,0500,0460,0650)
oPrint:box(00380,0650,0460,1060)
oPrint:box(00380,1060,0460,1500)
oPrint:box(00380,1500,0460,2000)

oPrint:box(00810,0100,1020,2000) // Sacado

oPrint:say(00090,0110,"Local de Pagamento"     ,oFont6,100)
oPrint:Say(0120,0120,xMsg1    			   ,oFont8a)
oPrint:Say(0160,0120,xMsg2				   ,oFont8a)
oPrint:say(00090,1520,"Vencimento"             ,oFont6,100)
If MV_PAR11 = 1
	oPrint:Say(0120,1710,PadL(DTOC(aDadosTit[4]),20)  ,oFont8a,50,,,1)
Else
	oPrint:Say(0120,1710,PadL(DTOC(dDataBase + 1),20) ,oFont8a,50,,,1) // N? pode usar o termo "Apresenta?o"
EndIf
oPrint:say(0220,0110,"Beneficiário"                       ,oFont6,100)
oPrint:say(0220,1180,"CNPJ"                               ,oFont6,100)
oPrint:Say(0220,0230,aDadosEmp[1]				          ,oFont6b) //Nome
oPrint:Say(0220,1240,aDadosEmp[6]				          ,oFont6b) //CNPJ
oPrint:Say(0260,0230,RTRIM(aDadosEmp[8]) +SPACE(2)+ "-" +SPACE(2)+ RTRIM(aDadosEmp[9]) +SPACE(2)+ "-" +SPACE(2)+ aDadosEmp[10] ,oFont6b) // Endereco 21/03/12 - adicionado endereco para cumprimento da Lei 12039 - Rodolpho
oPrint:say(0220,1520,"Agência/Código Beneficiário"        ,oFont6,100)
If xBanco <> "237" 
	oPrint:Say(0250,1810,PadL(xAgencia +"/"+ xCodCedente, 20) ,oFont8a,50,,,1)
Else 
	oPrint:Say(0250,1810,PadL(xAgencia+"-"+xDVAgencia +"/00"+ xConta+"-"+xDVConta, 20) ,oFont8a,50,,,1)
Endif

oPrint:say(0310,0110,"Dt Documento"                       ,oFont6,100)
oPrint:Say(0340,0110,DTOC(aDadosTit[2])		              ,oFont8a) // Emissao do Titulo (E1_EMISSAO)
oPrint:say(0310,0445,"Número do Documento"                ,oFont6,100)
oPrint:Say(0340,0435,aDadosTit[7]+aDadosTit[1]			  ,oFont8a) // Prefixo +Numero+Parcela
oPrint:say(0310,0705,"Esp.Doc."                           ,oFont6,100)
oPrint:Say(0340,0720,cDMDS								  ,oFont8a) // Tipo do Titulo
oPrint:say(0310,0855,"Aceite"                             ,oFont6,100)
oPrint:Say(0340,0860,"N"								  ,oFont8a)
oPrint:say(0310,1155,"Data Processamento"                 ,oFont6,100)
oPrint:Say(0340,1155,DTOC(aDadosTit[3])					  ,oFont8a) // Data impressao
oPrint:say(0310,1520,"Nosso Número"                       ,oFont6,100)
oPrint:Say(0340,1810,PadL(xNossoNum +"-"+ xDvNossoNum,20) ,oFont8a,50,,,1)

oPrint:say(0390,0110,"Uso do Banco",oFont6,100)
oPrint:say(0390,0375,"Carteira",oFont6,100)
oPrint:Say(0420,0375,aDadosBanco[6]													,oFont8a)
oPrint:say(0390,0505,"Espécie",oFont6,100)
oPrint:Say(0420,0505,"R$"															,oFont8a)
oPrint:say(0390,0805,"Quantidade",oFont6,100)
oPrint:say(0390,1105,"Valor",oFont6,100)
oPrint:say(0390,1520,"(=) Valor do Documento",oFont6,100)
oPrint:Say(0420,1810,Padl(AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")),20)		,oFont8a,50,,,1)

oPrint:say(0530,0200,"NOME DO RECEBEDOR (legivel):"+Repl("_",070),oFont8a,100)
//	oPrint:say(0530,0900,Repl("_",50),oFont4,100)
oPrint:say(0630,0200,"ASSINATURA DO RECEBEDOR..:"+Repl("_",070),oFont8a,100)
//	oPrint:say(0630,0900,Repl("_",50),oFont4,100)
oPrint:say(0730,0200,"DATA DO RECEBIMENTO........:______/______/__________",oFont8a,100)
//	oPrint:say(0730,0900,Repl("_",50),oFont4,100)

oPrint:say(0850,0120,"Pagador",oFont6,100)

oPrint:Say(0870,0300,aDatSacado[1]+" ("+aDatSacado[2]+") - " + ;
IIf( Len(Alltrim(aDatSacado[7]))==14,TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),TRANSFORM(aDatSacado[7],"@R 999.999.999-99"));
,oFont8a)
oPrint:Say(0910,0300,aDatSacado[3]													,oFont8a)
oPrint:Say(0950,0300,Transform(aDatSacado[6],"@R 99.999-999")+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont8a) // CEP+Cidade+Estado

oPrint:say(0990,0120,"Sacador/Avalista",oFont6,100)
oPrint:say(1010,0010,Repl("-",1800),oFont6,100)

nInd   := 0
nLinha := 1120
nCol   := 45

// For nInd := 1 To 3
For nInd := 1 To 2
	
	oPrint:Line (nLinha + 0000,0100,nLinha + 0000,2300)
	oPrint:Line (nLinha + 0000,0550,nLinha - 0070,0550)
	oPrint:Line (nLinha + 0000,0800,nLinha - 0070,0800)
	
	If xBanco = "341"
		oPrint:SayBitmap(nLinha - 0085,0120,"341.bmp",310,80)	// Logotipo do Banco
	ElseIf xBanco = "237"
		oPrint:SayBitmap(nLinha - 0085,0100,"237.bmp",380,83)	// Logotipo do Banco
	ElseIf xBanco = "033"
		oPrint:SayBitmap(nLinha - 0085,0100,"033.png",380,83)	// Logotipo do Banco
	Else
		oPrint:Say  (nLinha - 0066,0100,aDadosBanco[2],oFont16)	// [2]Nome do Banco
	EndIf
	
	oPrint:Say  (nLinha - 0088,0567,Left( aDadosBanco[1], 3 ) +"-"+ Right( aDadosBanco[1], 1 ), oFont24)	// [1]Numero do Banco
	oPrint:Line (nLinha + 0100,0100,nLinha + 0100,2300)
	oPrint:Line (nLinha + 0200,0100,nLinha + 0200,2300)
	oPrint:Line (nLinha + 0270,0100,nLinha + 0270,2300)
	oPrint:Line (nLinha + 0340,0100,nLinha + 0340,2300)
	
	oPrint:Line (nLinha + 0200,0500,nLinha + 0340,0500)
	oPrint:Line (nLinha + 0270,0750,nLinha + 0340,0750)
	oPrint:Line (nLinha + 0200,1000,nLinha + 0340,1000)
	oPrint:Line (nLinha + 0200,1350,nLinha + 0270,1350)
	oPrint:Line (nLinha + 0200,1550,nLinha + 0340,1550)
	
	oPrint:Say  (nLinha + 0000,0100,"Local Pagamento"												,oFont8c)
	
	oPrint:Say  (nLinha + 0020,0400,xMsg1															,oFont8a)
	oPrint:Say  (nLinha + 0060,0400,xMsg2															,oFont8a)
	
	oPrint:Say  (nLinha + 0000,1910,"Vencimento"													,oFont6)
	// If MV_PAR13 = 1
	If MV_PAR11 = 1
		oPrint:Say  (nLinha + 0040,2280,PadL(DTOC(aDadosTit[4]),20)									,oFont8a,50,,,1)
	Else
		oPrint:Say  (nLinha + 0040,1890,PadL(DTOC(dDataBase + 1),20)								,oFont8a,50,,,1) // N? pode usar o termo "Apresenta?o"
	EndIf
	If xBanco <> "237"
		oPrint:Say  (nLinha + 0100,0100,"Beneficiáio"												,oFont6)
	Else
		oPrint:Say  (nLinha + 0100,0100,"Nome do Beneficiáio/CNPJ/CPF/Endereço"						,oFont6)
	EndIf
	If xBanco <> "237"
		oPrint:Say  (nLinha + 0100,1355,"CNPJ"														,oFont6)
	EndIf
	
	oPrint:Say  (nLinha + 0100,1910,"Agência/Código Beneficiáio"									,oFont6)
	oPrint:Say  (nLinha + 0200,0100,"Data do Documento"												,oFont6)
	oPrint:Say  (nLinha + 0230,0100,DTOC(aDadosTit[2])												,oFont8a) // Emissao do Titulo (E1_EMISSAO)
	oPrint:Say  (nLinha + 0200,0505,"Nro.Documento"													,oFont6)
	oPrint:Say  (nLinha + 0230,0605,aDadosTit[7]+aDadosTit[1]										,oFont8a) // Prefixo +Numero+Parcela
	oPrint:Say  (nLinha + 0200,1005,"Espécie Doc."													,oFont6)
	oPrint:Say  (nLinha + 0230,1050,cDMDS															,oFont8a) // Tipo do Titulo
	oPrint:Say  (nLinha + 0200,1355,"Aceite"														,oFont6)
	oPrint:Say  (nLinha + 0230,1455,"N"																,oFont8a)
	oPrint:Say  (nLinha + 0200,1555,"Data do Processamento"											,oFont6)
	oPrint:Say  (nLinha + 0230,1655,DTOC(aDadosTit[3])												,oFont8a) // Data impressao
	oPrint:Say  (nLinha + 0200,1910,"Nosso Número"													,oFont6)
	
	If xBanco = "033"
		oPrint:Say  (nLinha + 0230,2280,PadL(xNossoNum +"-"+ xDvNossoNum,20)						,oFont8a,50,,,1)
		oPrint:Say  (nLinha + 0140,2280,PadL(xAgencia +"/"+ xCodCedente, 20)						,oFont8a,50,,,1)
		oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
		oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont6b) //CNPJ
	ElseIf xBanco = "237"
		oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + " / " + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
		oPrint:Say  (nLinha + 0140,1960,PadL(xAgencia+"-"+xDvAgencia+"/"+xConta+"-"+xDvConta,20),oFont8a)
		oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
		oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]												,oFont8a) //CNPJ
	ElseIf xBanco = "341"
		oPrint:Say  (nLinha + 0230,1960,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20)		,oFont8a)
		oPrint:Say  (nLinha + 0140,1980,PadL(xAgencia+"/"+xConta+"-"+xDvConta,20)					,oFont8a)
		oPrint:Say  (nLinha + 0120,0100,aDadosEmp[1]												,oFont6b) //Nome
		oPrint:Say  (nLinha + 0120,1380,aDadosEmp[6]												,oFont6b) //CNPJ
	EndIf
	
	oPrint:Say  (nLinha + 0160,0100,RTRIM(aDadosEmp[8]) +SPACE(2)+ "-" +SPACE(2)+ RTRIM(aDadosEmp[9]) +SPACE(2)+ "-" +SPACE(2)+ aDadosEmp[10] ,oFont6b) // Endereco 21/03/12 - adicionado endereco para cumprimento da Lei 12039 - Rodolpho
	oPrint:Say  (nLinha + 0270,0100,"Uso do Banco"													,oFont6)
	oPrint:Say  (nLinha + 0270,0505,"Carteira"														,oFont6)
	oPrint:Say  (nLinha + 0300,0555,aDadosBanco[6]													,oFont8a)
	oPrint:Say  (nLinha + 0270,0755,"Espécie"														,oFont6)
	oPrint:Say  (nLinha + 0300,0805,"R$"															,oFont8a)
	oPrint:Say  (nLinha + 0270,1005,"Quantidade"													,oFont6)
	oPrint:Say  (nLinha + 0270,1555,"Valor"															,oFont6)
	oPrint:Say  (nLinha + 0270,1910,"Valor do Documento"											,oFont6)
	oPrint:Say  (nLinha + 0300,2280,Padl(AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")),20)		,oFont8a,50,,,1)
	oPrint:Say  (nLinha + 0340,0100,"Instruções (Todas informações deste bloqueto são de exclusiva responsabilidade do beneficiáio)"	,oFont6)
	//oPrint:Say  (nLinha + 0390,0100,aBolText[1]														,oFont8a)
	//oPrint:Say  (nLinha + 0440,0100,aBolText[2]														,oFont8a)
	oPrint:Say  (nLinha + 0490,0100,aBolText[3]														,oFont8a)
	oPrint:Say  (nLinha + 0540,0100,aBolText[4]														,oFont8a)
	//oPrint:Say  (nLinha + 0590,0100,aBolText[5]														,oFont8a)
	//oPrint:Say  (nLinha + 0490,1400,aBolText[6]														,oFont8a)
	
	oPrint:Say  (nLinha + 0340,1910,"(-)Desconto/Abatimento"										,oFont6)
	If xBanco <> "237"
		oPrint:Say  (nLinha + 0650,2280,Padl(AllTrim(Transform(aDadosTit[5] - aDadosTit[15] + aDadosTit[16],"@E 999,999,999.99")),20),oFont8a,50,,,1)
	EndIf
	oPrint:Say  (nLinha + 0410,1910,"(-)Outras Deduções"											,oFont6)
	oPrint:Say  (nLinha + 0480,1910,"(+)Mora/Multa"													,oFont6)
	oPrint:Say  (nLinha + 0550,1910,"(+)Outros Acréscimos"											,oFont6)
	oPrint:Say  (nLinha + 0620,1910,"(=)Valor Cobrado"												,oFont6)
	
	oPrint:Say  (nLinha + 0690,0100,"Pagador"														,oFont6)
	oPrint:Say  (nLinha + 0700,0300,aDatSacado[1]+" ("+aDatSacado[2]+") - " + ;
	IIf( Len(Alltrim(aDatSacado[7]))==14,TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),TRANSFORM(aDatSacado[7],"@R 999.999.999-99"));
	,oFont8a)
	oPrint:Say  (nLinha + 0735,0300,aDatSacado[3]													,oFont8a)
	oPrint:Say  (nLinha + 0770,0300,Transform(aDatSacado[6],"@R 99.999-999")+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont8a) // CEP+Cidade+Estado
	
	oPrint:Say  (nLinha + 0818,0100,"Pagador/Avalista"												,oFont6)
	
	oPrint:Line (nLinha + 0000,1900,nLinha + 0690,1900)
	oPrint:Line (nLinha + 0410,1900,nLinha + 0410,2300)
	
	oPrint:Line (nLinha + 0480,1900,nLinha + 0480,2300)
	oPrint:Line (nLinha + 0550,1900,nLinha + 0550,2300)
	oPrint:Line (nLinha + 0620,1900,nLinha + 0620,2300)
	
	oPrint:Line (nLinha + 0690,0100,nLinha + 0690,2300)
	oPrint:Line (nLinha + 0840,0100,nLinha + 0840,2300)
	
	/*
	If nInd = 1
	oPrint:Say  (nLinha - 0070,2000,"Recibo do Pagador"											,oFont10)
	oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica"										,oFont8a)
	nLinha += 1065
	ElseIf nInd = 2
	oPrint:Say  (nLinha - 0070,2030,"Ficha de Caixa"											,oFont10)
	oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica"										,oFont8a)
	oPrint:Say  (nLinha - 0140,0100,"#"															,oFontW)
	For i := 100 to 2300 step 10
	oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
	Next i
	nLinha += 1065
	ElseIf nInd = 3
	oPrint:Say  (nLinha - 0140,0100,"#",oFontW)
	For i := 100 to 2300 step 10
	oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
	Next i
	oPrint:Say  (nLinha - 0066,0820,CB_RN_NN[2]													,oFont16n)	// Linha Digitavel do Codigo de Barras
	oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica - Ficha de Compensação"				,oFont8a)
	EndIf
	*/
	
	If nInd = 1
		oPrint:Say  (nLinha - 0070,2000,"Recibo do Pagador"											,oFont10)
		oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica"										,oFont8a)
		nLinha += 1065
	Else
		oPrint:Say  (nLinha - 0140,0100,"#",oFontW)
		For i := 100 to 2300 step 10
			oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
		Next i
		oPrint:Say  (nLinha - 0066,0820,CB_RN_NN[2]													,oFont16n)	// Linha Digitavel do Codigo de Barras
		oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica - Ficha de Compensação"				,oFont8a)
	EndIf
	
Next

// MSBAR3("INT25",26.4,0.8,CB_RN_NN[1],oPrint,.F.,,,,1.5,,,,.F.)
//	MSBAR3("INT25",17.4,0.8,CB_RN_NN[1],oPrint,.F.,,,,1.5,,,,.F.)
MSBAR3("INT25",26.0,1.3,CB_RN_NN[1],oPrint,.F.,,.T.,0.025,1.5,NIL,NIL,NIL,.F.)

oPrint:EndPage()

Return()


Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

Local bldocnufinal := AllTrim(_cNossoNum)
Local blvalorfinal := StrZero( nValor * 100, 10 )
Local dvnn         := 0
Local dvcb         := 0
Local dv           := 0
Local NN           := ''
Local RN           := ''
Local CB           := ''
Local s            := ''
Local dDtBase	   := ctod("07/10/1997")
Local cFatorVencto := ""

//Calculo do Fator de Vencimento do Titulo
cFatorVencto := Str( T_SE1->E1_VENCREA - dDtBase, 4 )

// - Montagem do Nosso Numero
If	xBanco = "341" // Itau
	snn  := xAgencia + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero
	dvnn := modulo10(snn)    // Digito verificador no Nosso Numero
	NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
	xDvNossoNum := AllTrim(Str(dvnn))
ElseIf	xBanco = "237" // Bradesco
	snn  := bldocnufinal  // Nosso Numero
	dvnn := ModSaf(cCarteira + snn)  // Digito verificador no Nosso Numero
	NN   := cCarteira + BlDocNuFinal + AllTrim(dvnn)
	xDvNossoNum := AllTrim(dvnn)
ElseIf	xBanco = "033" // Santander
	snn  := bldocnufinal     // Nosso Numero
	dvnn := Mod11_033(snn)    // Digito verificador no Nosso Numero
	NN   := BlDocNuFinal + AllTrim( Str( dvnn ) )
	xDvNossoNum := AllTrim( Str( dvnn ) )
EndIf

// - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
If 	xBanco = "341" // Itau
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + cAgencia + cConta + cDacCC + "000"
	dvcb := mod11CB(scb)	//digito verificador do codigo de barras
	CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
ElseIf 	xBanco = "237" // Bradesco
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + Strzero(Val(cAgencia),4) + cCarteira + _cNossoNum + xConta + "0"
	dvcb := mod11CB(scb)	//digito verificador do codigo de barras
	CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
ElseIf 	xBanco = "033" // Santander
	scb  := cBanco + "9" + cFatorVencto + blvalorfinal + "9" + xCodCedente + NN + "0" + cCarteira
	dvcb := Mod11CB_033( scb )	//digito verificador do codigo de barras
	CB   := SubStr( scb, 1, 4 ) + AllTrim( Str( dvcb ) ) + SubStr( scb, 5, 39 )
EndIf

// - Montagem da Linha Digitavel
If 	xBanco = "341" // Itau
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
ElseIf 	xBanco = "237" // Bradesco
	//cCLivre:= xAgencia+xCartCob+Left(xNossoNum,11)+xConta+"0"
	//srnX := xBanco +"9"+ Left(xAgencia,5) + xCartCob + Left(xNossoNum,11) + Left(xCodCedente,7) + "0"
	srnX := xBanco +"9"+ xAgencia + alltrim(xCartCob) + xNossoNum + xConta + "0"	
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
ElseIf 	xBanco = "033" // Santander
	srn := cBanco + "99" + Left( xCodCedente, 4 )
	dv := modulo10(srn)
	RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
	srn := Right( xCodCedente, 3 ) + Left(NN,7)
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
	srn := SubsTr(NN,8) + "0" + xCartCob
	dv := modulo10(srn)
	RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
	RN := RN + AllTrim(Str(dvcb)) + ' '
	RN := RN + cFatorVencto + StrZero((nValor * 100),10)
EndIf

Return({CB,RN,NN})


Static Function Modulo10( cData )

Local L, D, P, N := 0

L := Len( cData )
D := 0
P := 2
N := 0

Do While L > 0
	N := ( Val( SubStr( cData, L, 1 ) ) * P )
	If N > 9
		D := D + ( N - 9 )
	Else
		D := D + N
	Endif
	If P = 2
		P := 1
	Elseif P = 1
		P := 2
	EndIf
	L := L - 1
EndDo

D := Mod( D, 10 )
D := 10 - D

If D == 10
	D := 0
Endif

Return( D )


Static Function ModSaf(cData)

LOCAL L, D, P := 0

L := Len(AllTrim(cdata))
D := 0
P := 1
DV:= " "
nResto := 0

Do While L > 0
	
	P := P + 1
	D := D + (Val(SubStr(cData, L, 1)) * P)
	If P = 7  //Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
		P := 1
	End
	L := L - 1
End

nResto := mod(D,11)  //Resto da Divisao

If 		nResto = 0
	DV := "0"
ElseIf	nResto = 1
	DV := "P"
Else
	DV := (11 - nResto)
	DV := AllTrim(Str(DV))
EndIf

Return(DV)


Static Function Mod11CB_033( cData )

Local nPosStr := Len( cData ) // O tamanho total da string ?a ?tima posi?o dela
Local nSoma   := 0
Local nFator  := 1
Local cDV     := " "
local n11     := 11

Do While nPosStr > 0
	
	nFator++
	
	nSoma := nSoma + ( Val( SubStr( cData, nPosStr, 1 ) ) * nFator )
	
	If nFator = 9 // Quando o fator de multiplica?o chega a 9, volta para dois (no loop sempre soma +1 )
		nFator := 1
	End
	
	nPosStr-- // A posi?o da string come? na ?tima e vou retrocedendo em uma unidade at?a primeira
	
EndDo

nDV := Mod( nSoma * 10, n11 )

If nDV == 0 .Or. nDV == 10
	nDV := 1
EndIf

Return(nDV)

Static Function Mod11_033( cData )

Local nPosStr := Len( cData ) // O tamanho total da string ?a ?tima posi?o dela
Local nSoma   := 0
Local nFator  := 1
Local cDV     := " "
local n11     := 11

Do While nPosStr > 0
	
	nFator++
	
	nSoma := nSoma + ( Val( SubStr( cData, nPosStr, 1 ) ) * nFator )
	
	If nFator = 9 // Quando o fator de multiplica?o chega a 9, volta para dois (no loop sempre soma +1 )
		nFator := 1
	End
	
	nPosStr-- // A posi?o da string come? na ?tima e vou retrocedendo em uma unidade at?a primeira
	
EndDo

nDV := Mod( nSoma, n11 ) // Resto da divis? por 11

If nDV == 10
	nDV := 1
ElseIf nDV == 1 .Or. nDV == 0
	nDV := 0
Else
	nDV := ( n11 - nDV )
EndIf

Return( nDV )

Static Function Mod11CB(cData)

LOCAL CBL, CBD, CBP := 0

CBL := Len(cdata)
CBD := 0
CBP := 1

Do While CBL > 0
	CBP := CBP + 1
	CBD := CBD + ( Val( SubStr( cData, CBL, 1 ) ) * CBP )
	If CBP = 9
		CBP := 1
	End
	CBL := CBL - 1
EndDo

_nCBResto := mod( CBD, 11 )  //Resto da Divisao

CBD := 11 - _nCBResto
If ( CBD == 0 .Or. CBD == 1 .Or. CBD == 10 .Or. CBD == 11 )
	CBD := 1
End

Return( CBD )
