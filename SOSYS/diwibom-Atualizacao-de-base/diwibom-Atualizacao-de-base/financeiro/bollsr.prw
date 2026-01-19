#include "rwmake.ch"

User Function ml_bollsr()

// Programa  	ML_BOL   
// Autor			ALEXANDRE DALPIAZ     
// Data 			09/06/04
// Descricao	Emissao de boletos bancarios laser
// Utilizacao	Especifico para divibon

Local aMarked := {}
Local aCampos := {}
aAdd(aCampos, {"E1_NOMCLI"  , "Cliente"    , "@!"              })
aAdd(aCampos, {"E1_PREFIXO" , "Prefixo"    , "@!"              })
aAdd(aCampos, {"E1_NUM"     , "Titulo"     , "@!"              })
aAdd(aCampos, {"E1_PARCELA" , "Parcela"    , "@!"              })
aAdd(aCampos, {"E1_VALOR"   , "Valor"      , "@E 9,999,999.99" })
aAdd(aCampos, {"E1_VENCTO"  , "Vencimento" ,                   })

Private Exec := .F.
_lVisualiza  := .t.

cPerg := "SICR" + cFilAnt
ValidPerg()
Pergunte(cPerg,.F.)    // Pergunta no SX1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01           // Prefixo De                             ³
//³ mv_par02           // Prefixo Ate                            ³
//³ mv_par03           // Titulo De                              ³
//³ mv_par04           // Titulo Ate                             ³
//³ mv_par05           // Tipos dos Titulos                      ³
//³ mv_par06           // Banco p/ Emissao                       ³
//³ mv_par07           // Agencia                                ³
//³ mv_par08           // Conta                                  ³
//³ mv_par09           // Sub-Conta                              ³
//³ mv_par11           // Emissao De                             ³
//³ mv_par12           // Emissao Ate                            ³
//³ mv_par13           // Vendedor De                            ³
//³ mv_par14           // Vendedor Ate                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SE1")
If Pergunte (cPerg,.T.)

	If mv_par06 <> '748'
		MsgBox('Banco ainda nao liberado','ATENCAO!!!','STOP')
		Return
	EndIf
	
	cIndexName := Criatrab(Nil,.F.)
	cIndexKey  := "E1_PREFIXO + E1_NUM + E1_PARCELA"
	cFilter    := "E1_PREFIXO >= '" + MV_PAR01 + "' .and. "
	cFilter    += "E1_PREFIXO <= '" + MV_PAR02 + "' .and. "
	cFilter    += "E1_NUM >= '" + MV_PAR03 + "' .and. "
	cFilter    += "E1_NUM <= '" + MV_PAR04 + "' .and. "
	cFilter    += "Dtos(E1_EMISSAO) >= '" + Dtos(mv_par11) + "' .and. "
	cFilter    += "Dtos(E1_EMISSAO) <= '" + Dtos(mv_par12) + "' .and. "
	cFilter    += "E1_VEND1 >= '" + mv_par13 + "' .and. "
	cFilter    += "E1_VEND1 <= '" + mv_par14 + "' .and. "
	cFilter    += "E1_FILIAL == '" + xFilial("SE1") + "' .and. "
	cFilter    += "E1_SALDO > 0 .and. "
	cFilter    += "Empty(E1_NUMBOR) .and. "
	cFilter    += "Posicione('SA1',1,xFilial('SA1')+SE1->E1_CLIENTE+SE1->E1_LOJA,'A1_BCOBOL') == '" + mv_par06 + "' .and. "
	cFilter    += "Posicione('SA1',1,xFilial('SA1')+SE1->E1_CLIENTE+SE1->E1_LOJA,'A1_IMPBOL') == 'S' .and. "
	cFilter    += "alltrim(E1_TIPO) $ '" + upper(alltrim(mv_par05)) + "'"
	
	IndRegua("SE1", cIndexName, cIndexKey,, cFilter, "Aguarde. Selecionando Registros....")
	DbSelectArea("SE1")	
	
	DbGoTop()
	cMarca    := getmark()
	linverte  := .T.
	cCadastro := "Emissao de Titulos"
	aRotina   := {}
	aAdd( aRotina, { "Pesquisar"  , "AxPesqui"    , 0, 1})
	aAdd( aRotina, { "Visualizar" , "U__VTITSI()" , 0, 2})
	aAdd( aRotina, { "Imprimir"   , "U__ITITSI()" , 0, 6})
	
	aCores := {}
	aAdd(aCores, {"E1_BOLIMP == 'N'",'BR_AZUL'})
	aAdd(aCores, {"E1_BOLIMP == 'C'",'DISABLE'})
	
	Markbrow("SE1","E1_OK",,,@linverte,@cmarca,,aCores)
	
	DbSelectArea("SE1")
	DbCloseArea()
	ChkFile('SE1')
EndIf

Return

///////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////
User Function _VTITSI()
/////////////////////////

_lVisualiza := .t.
MontaRel()
Return

///////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////
User Function _ITITSI()
/////////////////////////

_lVisualiza := .f.
MontaRel()
Return

///////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////
Static Function MontaRel()
//////////////////////////
i := 1
n := 0
aDadosEmp := {}

//Objetos para tamanho e tipo das fontes
oFont8   := TFont():New("Times New Roman",,8 ,,.F.,,,,,.F.)
oFont10CN:= TFont():New("Courier New",,10,,.T.,,,,,.F.)
oFont10  := TFont():New("Times New Roman",,10,,.T.,,,,,.F.)
oFont12  := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
oFont16  := TFont():New("Times New Roman",,16,,.T.,,,,,.F.)
oFont16n := TFont():New("Times New Roman",,15,,.T.,,,,,.F.)
oFont24  := TFont():New("Times New Roman",,20,,.T.,,,,,.F.)

oPrn:=TAVPrinter():New("Boleto Laser")
oPrn:Setup()           // Impressora Padrão
oPrn:SetPortrait()     // ou SetLanscape()


aAdd(aDadosEmp, SM0->M0_NOMECOM)															// Nome da Empresa
aAdd(aDadosEmp, SM0->M0_ENDCOB)																// Endereço
aAdd(aDadosEmp, AllTrim(SM0->M0_BAIRCOB)+",  "+AllTrim(SM0->M0_CIDCOB)+", "+SM0->M0_ESTCOB)	// Complemento
aAdd(aDadosEmp, "CEP: "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3))				// CEP
aAdd(aDadosEmp, "FONE: " + SM0->M0_TEL)														// Telefones
aAdd(aDadosEmp, "CNPJ: " + tran(SM0->M0_CGC, '@R 99.999.999/9999-99'))						// CNPJ
aAdd(aDadosEmp, "I.E.: " + ALLTRIM(SM0->M0_INSC))												// Inscricao Estadual

DbSelectArea("SA6")
DbSetOrder(1)
If !DbSeek(xFilial("SA6")+mv_par06 + mv_par07 + mv_par08,.T.)
	MsgBox("Banco / Agencia / Conta nao cadastrados" + chr(13) + mv_par06 + ' / ' + mv_par07 + ' / ' + mv_par08 ,"ATENCAO!!!","STOP")
	Return
Endif

DbSelectArea("SE1")
DbGoTop()
Do While !Eof()
	
	If !Marked("E1_OK")
		DbSkip()
		Loop
	EndIf
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,.T.)
		MsgBox("Cliente " + SE1->E1_CLIENTE + "/" + SE1->E1_LOJA + " nao Cadastrado." ,"ATENCAO!!!","STOP")
		DbSelectArea("SE1")
		DbSkip()
		Loop
	Endif              
	
	DbSelectArea('SZH')
	DbSetOrder(2)
	If !DbSeek(xFilial('SZH') + SA1->A1_CMUN,.f.)
		MsgBox('Praca ' + SA1->A1_MUN + ' nao cadastrada para o Sicredi.' + chr(13) + 'Cliente: ' + SE1->E1_CLIENTE + "/" + SE1->E1_LOJA ,'ATENCAO!!!','STOP')
		DbSelectArea("SE1")
		DbSkip()
		Loop
	ElseIf SZH->ZH_SITUACA == 'C'	
		MsgBox('Praca ' + SA1->A1_MUN + ' desativa para o Sicredi.' + chr(13) + 'Cliente: ' + SE1->E1_CLIENTE + "/" + SE1->E1_LOJA ,'ATENCAO!!!','STOP')
		DbSelectArea("SE1")
		DbSkip()
		Loop
	EndIf
	
	DbSelectArea("SEE")
	DbSetOrder(1)
	If DbSeek(xFilial("SA6")+SA1->A1_BCOBOL + SA1->A1_AGEBOL + SA1->A1_CTABOL + mv_par09,.f.)
		_NumBco := SEE->EE_BOLATU
		_Instr1 := SEE->EE_INSTRU1
		_Instr2 := SEE->EE_INSTRU2
		_Instr3 := SEE->EE_INSTRU3
		_Instr4 := SEE->EE_INSTRU4
		_Instr5 := SEE->EE_INSTRU5
		_cBcoBol := SA1->A1_BCOBOL  
		_cAgeBol := SA1->A1_AGEBOL  
		_cCtaBol := SA1->A1_CTABOL
	ElseIf DbSeek(xFilial("SA6")+mv_par06 + mv_par07 + mv_par08 + mv_par09,.f.)
		_NumBco := SEE->EE_BOLATU
		_Instr1 := SEE->EE_INSTRU1
		_Instr2 := SEE->EE_INSTRU2
		_Instr3 := SEE->EE_INSTRU3
		_Instr4 := SEE->EE_INSTRU4
		_Instr5 := SEE->EE_INSTRU5
		_cBcoBol := mv_par06
		_cAgeBol := mv_par07
		_cCtaBol := mv_par08
	Else
		MsgBox("Nao Econtrado Dados Param. Bancos / Agencia / Conta / Sub-Conta CNAB " + chr(13) + mv_par06 + ' / ' + mv_par07 + ' / ' + mv_par08 + ' / ' + mv_par09, "ATENCAO!!!","STOP")
		DbSelectArea("SE1")
		DbSkip()
		Loop
	EndIf
	
	If _NumBco < SEE->EE_BOLINI .Or. _NumBco > SEE->EE_BOLFIM
		MsgBox("Intervalo Seq. Boleto Invalida Banco " + _cBcoBol,"ATENCAO!!!","STOP")
		DbSelectArea("SE1")
		DbSkip()
		Loop
	EndIF
	
	//If SE1->E1_TIPO <> "NF "
	//	DbSelectArea("SE1")
	//	DbSkip()
	//	Loop
	//Endif
	
	If SE1->E1_BOLIMP == "S"
		IF MsgBox("Boleto " + ALLTRIM(STR(_NumBco,18,0)) + " Titulo " + SE1->E1_NUM + " ja Impresso no Banco " + SE1->E1_PORT2, " Confirma Reimpressao?","YESNO")
			nOpc := 1
		Else
			nOpc := 3
			DbSelectArea("SE1")
			DbSkip()
			Loop
		Endif
	EndIf
	
	DbSelectArea("SE1")
	Reclock("SE1",.F.)
	SE1->E1_PORT2 := _cBcoBol
	MsUnlock()
	
	NossoNumero()
	
	aBitMap := {}
	aAdd(aBitMap, '\sigaadv\banco748.bmp')					// logo do banco
	aAdd(aBitMap, "\sigaadv\lgrl01.bmp"  )   				// Logo da Empresa
	
	aDadosTit   := {}
	aAdd(aDadosTit, SE1->E1_NUM+"-"+SE1->E1_PARCELA)   // Número do título
	aAdd(aDadosTit, SE1->E1_EMISSAO)						   // Data da emissão do título
	aAdd(aDadosTit, Date())									   // Data da emissão do boleto
	aAdd(aDadosTit, SE1->E1_VENCTO)   						// Data do vencimento
	aAdd(aDadosTit, SE1->E1_VALOR)							// Valor do título
	aAdd(aDadosTit, tran(alltrim(SE1->E1_NUMBCO),'@R 99/999999-9'))				// Nosso número
	aAdd(aDadosTit, DDATABASE)								   // Data do Processamento
	
	aDadosBanco := {}
	aAdd(aDadosBanco, SA6->A6_COD_BC)						// Numero do Banco
	aAdd(aDadosBanco, SA6->A6_NREDUZ)						// Nome do Banco
	aAdd(aDadosBanco, alltrim(SA6->A6_AGENCIA)+'.'+mv_par10+'.')						// Agência
	aAdd(aDadosBanco, alltrim(SEE->EE_CODEMP))				   	// Conta Corrente
	
	_xCGCCPF    := IIf(Len(AllTrim(SA1->A1_CGC))<>14,Transform(SA1->A1_CGC,"@R 999.999.999-99"),Transform(SA1->A1_CGC,"@R 99.999.999/9999-99"))
	
	aDatSacado  := {}
	aAdd(aDatSacado, AllTrim(SA1->A1_NOME))									// Razão Social
	aAdd(aDatSacado, AllTrim(SA1->A1_COD))							  			// Código
	aAdd(aDatSacado, AllTrim(SA1->A1_ENDCOB )+" "+SA1->A1_BAIRROC)		// Endereço
	aAdd(aDatSacado, AllTrim(SA1->A1_MUNC))									// Cidade
	aAdd(aDatSacado, SA1->A1_ESTC)												// Estado
	aAdd(aDatSacado, LEFT(SA1->A1_CEPC,5)+"-"+RIGHT(SA1->A1_CEPC,3))	// CEP
	aAdd(aDatSacado, _xCGCCPF)														// CNPJ
	
	aBolText    := {}
	aAdd(aBolText, _Instr1)				// 1a. Linha da Instrução Bancária
	aAdd(aBolText, _Instr2)				// 2a. Linha da Instrução Bancária
	aAdd(aBolText, _Instr3)				// 3a. Linha da Instrução Bancária
	aAdd(aBolText, _Instr4)				// 4a. Linha da Instrução Bancária
	aAdd(aBolText, _Instr5)				// 5a. Linha da Instrução Bancária
	
	Impress(oPrn,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText)
	++n
	
	DbSelectArea("SE1")
	dbSkip()
	++i
Enddo

DbSelectArea("SE1")
DbGoTop()

For _nI := 1 to 2
	
	m_pag := 1
	_nLin := 5000
	SE1->(DbGoTop())
	_cVend := SE1->E1_VEND1
	Do While !eof()
		
		If _nLin >= 3700 .or. _cVend <> SE1->E1_VEND1
			CabecGr()
		EndIf
		
		If !Marked("E1_OK")
			DbSkip()
			loop
		EndIf
		
		_cLinha := SE1->E1_CLIENTE + ' - ' + SE1->E1_LOJA + '  ' + SE1->E1_NOMCLI  + '  ' + SE1->E1_PREFIXO + ' / ' + SE1->E1_NUM + '  '
		_cLinha += SE1->E1_PARCELA + '  ' + tran(SE1->E1_SALDO,'@E 999,999,999.99') + '  ' + dtoc(SE1->E1_EMISSAO) + '  ' + dtoc(SE1->E1_VENCTO)
		
		oPrn:Say(_nLin+=50 , 100 , _cLinha , oFont10CN , 100 )
		oPrn:Line(_nLin+=50 , 100 , _nLin , 2300)
		
		DbSkip()
		
	EndDo
	oPrn:Say (_nLin+=150, 1000, "Recebi os boletos acima em " + dtoc(Date()) + '.' ,oFont10CN,100  )
	oPrn:Say (_nLin+=150, 1000, replicate("_",len(alltrim(Posicione('SA3', 1, xFilial('SA3') + _cVend , 'A3_NOME')))) ,oFont10CN,100  )
	oPrn:Say (_nLin+=050, 1000, SA3->A3_NOME , oFont10CN , 100 )
	oPrn:EndPage()
	
Next

If _lVisualizar
	oPrn:Preview()       // Visualiza antes de imprimir
Else
	oPrn:Print()       // Visualiza antes de imprimir
EndIf

oPrn:End()

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Impress()                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Impress(oPrn,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText)

private STR_NUM := ARRAY(99)  //20200821 klaus estava DECLARE STR_NUM[99]
private _XXA := ARRAY(5) //20200821 klaus estava DECLARE _XXA[5]
private _XXB := ARRAY(5)//20200821 klaus estava DECLARE _XXB[5]

n := 0
aCoords1 := {2100,1900,2200,2300}
aCoords2 := {2370,1900,2440,2300}
_xwLin   := 150
AFILL(STR_NUM,0)
AFILL(_XXA,"A")
AFILL(_XXB,"A")

CB_RN := CODIGOBARRAS()

oPrn:StartPage()       // Inicia uma Nova Página

For _nI := 1 to 2
	
	_nLin := iif(_nI == 1, -100 , 600)
	//oPrn:SayBitmap(010+_xwLin+_nLIn ,100 ,aBitmap[2] ,300+_xwLin ,150)
	
	oPrn:Say(0050+_xwLin+_nLIn ,1600 ,aDadosEmp[2] ,oFont10)
	oPrn:Say(0085+_xwLin+_nLIn ,1600 ,aDadosEmp[3] ,oFont10)
	oPrn:Say(0120+_xwLin+_nLIn ,1600 ,aDadosEmp[4] ,oFont10)
	oPrn:Say(0155+_xwLin+_nLIn ,1600 ,aDadosEmp[5] ,oFont10)
	oPrn:Say(0190+_xwLin+_nLIn ,1600 ,aDadosEmp[6] ,oFont10)
	oPrn:Say(0225+_xwLin+_nLIn ,1600 ,aDadosEmp[7] ,oFont10)
	
	oPrn:Say(0200+_xwLin+_nLIn ,100  ,aDadosEmp[1] ,oFont10)
	
	oPrn:Box (0300+_xwLin+_nLIn ,0100 ,0600+_xwLin+_nLIn ,2300)
	oPrn:Line(0400+_xwLin+_nLIn ,0100 ,0400+_xwLin+_nLIn ,2300)
	oPrn:Line(0300+_xwLin+_nLIn ,0400 ,0400+_xwLin+_nLIn ,0400)
	oPrn:Line(0300+_xwLin+_nLIn ,0800 ,0400+_xwLin+_nLIn ,0800)
	oPrn:Line(0300+_xwLin+_nLIn ,1150 ,0400+_xwLin+_nLIn ,1150)
	oPrn:Line(0300+_xwLin+_nLIn ,1500 ,0400+_xwLin+_nLIn ,1500)
	oPrn:Line(0300+_xwLin+_nLIn ,1850 ,0400+_xwLin+_nLIn ,1850)
	
	oPrn:Say(430+_xwLin+_nLIn ,0115 ,"Dados do Sacado"                ,oFont8 )
	oPrn:Say(470+_xwLin+_nLIn ,0115 ,aDatSacado[1]                    ,oFont10)
	oPrn:Say(505+_xwLin+_nLIn ,0115 ,aDatSacado[3]                    ,oFont10)
	oPrn:Say(540+_xwLin+_nLIn ,0115 ,aDatSacado[4]                    ,oFont10)
	
	If _nI == 1
		oPrn:Say(0050+_xwLin+_nLIn ,0700 ,"Recibo de entrega do Documento de Cobrança" ,oFont10)
		oPrn:Say(470+_xwLin+_nLIn ,1100 ,aDatSacado[7]                                 ,oFont10)
		oPrn:Say(420+_xwLin+_nLIn ,1700, "Entregue em:          /         /"           ,oFont10)
		oPrn:Say(510+_xwLin+_nLIn ,1700 ,"_________________________________"           ,oFont10)
		oPrn:Say(540+_xwLin+_nLIn ,1700 ,"Nome / RG"                                   ,oFont10)
		oPrn:Say(540+_xwLin+_nLIn ,1100 ,aDatSacado[5]+"   "+aDatSacado[6]             ,oFont10)
	Else
		oPrn:Say(470+_xwLin+_nLIn ,1800 ,aDatSacado[7]                                 ,oFont10)
		oPrn:Say(540+_xwLin+_nLIn ,1800 ,aDatSacado[5]+"   "+aDatSacado[6]             ,oFont10)
	EndIf
	
	oPrn:Say(315+_xwLin+_nLIn ,0115 ,"Vencimento"                     ,oFont8 )
	oPrn:Say(345+_xwLin+_nLIn ,0115 ,Dtoc(aDadosTit[4])               ,oFont10)
	
	oPrn:Say(315+_xwLin+_nLIn ,0415 ,"Valor R$"                               ,oFont8 )
	oPrn:Say(345+_xwLin+_nLIn ,0415 ,Transform(aDadosTit[5],"@E 9,999,999.99"),oFont10)
	
	oPrn:Say(315+_xwLin+_nLIn ,0815 ,"Data da Operação"               ,oFont8 )
	oPrn:Say(345+_xwLin+_nLIn ,0815 ,Dtoc(aDadosTit[7])               ,oFont10)
	
	oPrn:Say(315+_xwLin+_nLIn ,1165 ,"Nro.do Documento"               ,oFont8 )
	oPrn:Say(345+_xwLin+_nLIn ,1165 ,aDadosTit[1]                     ,oFont10)
	
	oPrn:Say(315+_xwLin+_nLIn ,1515 ,"Agência/Código Cedente"         ,oFont8 )
	
	oPrn:Say(345+_xwLin+_nLIn ,1515 ,aDadosBanco[3]+aDadosBanco[4] ,oFont10)	// ANTERIR A ALTERACAO JRL POR SOLICITACAO DO BANCO 21/11/2003 - oPrn:Say(345+_xwLin+_nLIn ,1515 ,aDadosBanco[3]+"/"+aDadosBanco[4] ,oFont10)
	
	oPrn:Say(315+_xwLin+_nLIn ,1865 ,"Nosso Número"                   ,oFont8 )
	oPrn:Say(345+_xwLin+_nLIn ,1865 ,aDadosTit[6]                     ,oFont10)
	
	If _nI == 1
		For i := 100 to 2300 step 50
			oPrn:Line(750 ,i ,750 ,i+30)
		Next i
	EndIf
	
Next

oPrn:Line(1400+_xwLin ,100 ,1400+_xwLin ,2300)
oPrn:Line(1400+_xwLin ,550 ,1300+_xwLin ,0550)
oPrn:Line(1400+_xwLin ,800 ,1300+_xwLin ,0800)

oPrn:Say(1334+_xwLin ,2000 ,"Via do Sacado",oFont12)
oPrn:SayBitMap(1280+_xwLin ,100 ,aBitmap[1] ,350 ,110)
oPrn:Say(1328+_xwLin  ,600, '748-X'     ,oFont24)
oPrn:Say(1334+_xwLin ,850 ,CB_RN[2]    ,oFont12)

oPrn:Say(1450+_xwLin ,0247 ,"Cedente:"                                ,oFont8 )
oPrn:Say(1510+_xwLin ,0156 ,"Nro.Documento:"                          ,oFont8 )
oPrn:Say(1510+_xwLin ,1500 ,"Nosso Número:"                           ,oFont8 )
oPrn:Say(1570+_xwLin ,0100 ,"Data do Documento:"                      ,oFont8 )
oPrn:Say(1570+_xwLin ,1538 ,"Vencimento:"                             ,oFont8 )
oPrn:Say(1630+_xwLin ,0241 ,"Valor R$:"                               ,oFont8 )

oPrn:Say(1448+_xwLin ,0400 ,aDadosEmp[1]                              ,oFont10)
oPrn:Say(1508+_xwLin ,0400 ,aDadosTit[1]                              ,oFont10)
oPrn:Say(1508+_xwLin ,1725 ,aDadosTit[6]                              ,oFont10)
oPrn:Say(1568+_xwLin ,0400 ,Dtoc(aDadosTit[2])                        ,oFont10)
oPrn:Say(1568+_xwLin ,1725 ,Dtoc(aDadosTit[4])                        ,oFont10)
oPrn:Say(1628+_xwLin ,0400 ,Transform(aDadosTit[5],"@E 9,999,999.99") ,oFont10)

oPrn:Line(1700+_xwLin ,0100 ,1700+_xwLin ,2300)
oPrn:Say(1720+_xwLin  ,1000 ,"Autenticação Mecânica"                  ,oFont8 )

oPrn:SayBitMap(1930+_xwLin ,100 ,aBitmap[1] ,450 ,180)
oPrn:Say(2000+_xwLin  ,600, '748-X'     ,oFont24)

For i := 100 to 2300 step 50
	oPrn:Line(1850+_xwLin ,i ,1850+_xwLin ,i+30)
Next i

oPrn:Line(2100+_xwLin ,100 ,2100+_xwLin ,2300)
oPrn:Line(2100+_xwLin ,550 ,2000+_xwLin ,0550)
oPrn:Line(2100+_xwLin ,800 ,2000+_xwLin ,0800)
oPrn:Say(2012+_xwLin ,567 ,aDadosBanco[1] ,oFont24)

oPrn:Say(2012+_xwLin ,850 ,CB_RN[2]    ,oFont16n)

oPrn:Line(2200+_xwLin ,0100 ,2200+_xwLin ,2300)
oPrn:Line(2300+_xwLin ,0100 ,2300+_xwLin ,2300)
oPrn:Line(2370+_xwLin ,0100 ,2370+_xwLin ,2300)
oPrn:Line(2440+_xwLin ,0100 ,2440+_xwLin ,2300)

oPrn:Line(2300+_xwLin ,0500 ,2440+_xwLin ,0500)
oPrn:Line(2370+_xwLin ,0750 ,2440+_xwLin ,0750)
oPrn:Line(2300+_xwLin ,1000 ,2440+_xwLin ,1000)
oPrn:Line(2300+_xwLin ,1350 ,2370+_xwLin ,1350)
oPrn:Line(2300+_xwLin ,1550 ,2440+_xwLin ,1550)

oPrn:Say(2100+_xwLin ,100 ,"Local de Pagamento"                         ,oFont8 )

oPrn:Say(2140+_xwLin ,100 ,"ATE O VENCIMENTO PAGAR NA REDE BANCARIA" ,oFont10)

oPrn:Say(2100+_xwLin ,1910 ,"Vencimento"                                ,oFont8 )
oPrn:Say(2140+_xwLin ,2010 ,Dtoc(aDadosTit[4])                          ,oFont10)

oPrn:Say(2200+_xwLin ,0100 ,"Cedente"                                   ,oFont8 )
oPrn:Say(2240+_xwLin ,0100 ,aDadosEmp[1]+SPACE(15)+aDadosEmp[6] ,oFont10)

oPrn:Say(2200+_xwLin ,1910 ,"Agência/Código Cedente"                    ,oFont8)
oPrn:Say(2240+_xwLin ,2010 ,aDadosBanco[3]+aDadosBanco[4] ,oFont10)	// ANTERIR A ALTERACAO JRL POR SOLICITACAO DO BANCO 21/11/2003 - oPrn:Say(2240+_xwLin ,2010 ,aDadosBanco[3]+"/"+aDadosBanco[4]        ,oFont10)

oPrn:Say(2300+_xwLin ,0100 ,"Data do Documento"                         ,oFont8 )
oPrn:Say(2330+_xwLin ,0100 ,DTOC(aDadosTit[2])                          ,oFont10)

oPrn:Say(2300+_xwLin ,0505 ,"Nro.Documento"                             ,oFont8 )
oPrn:Say(2330+_xwLin ,0605 ,aDadosTit[1]                                ,oFont10)

oPrn:Say(2300+_xwLin ,1005 ,"Espécie Doc."                              ,oFont8 )

oPrn:Say(2300+_xwLin ,1355 ,"Aceite"                                    ,oFont8 )
oPrn:Say(2330+_xwLin ,1455 ," "                                         ,oFont10)

oPrn:Say(2300+_xwLin ,1555 ,"Data do Processamento"                     ,oFont8 )
oPrn:Say(2330+_xwLin ,1655 ,Dtoc(aDadosTit[7])                          ,oFont10)

oPrn:Say(2300+_xwLin ,1910 ,"Nosso Número"                              ,oFont8 )
oPrn:Say(2330+_xwLin ,2010 ,aDadosTit[6]                                ,oFont10)

oPrn:Say(2370+_xwLin ,0100 ,"Uso do Banco"                              ,oFont8 )

oPrn:Say(2370+_xwLin ,0505 ,"Carteira"                                  ,oFont8 )
oPrn:Say(2400+_xwLin ,0555 ,''				                            ,oFont10)

oPrn:Say(2370+_xwLin ,0755 ,"Espécie"                                   ,oFont8 )
oPrn:Say(2400+_xwLin ,0805 ,"R$"                                        ,oFont10)

oPrn:Say(2370+_xwLin ,1005 ,"Quantidade"                                ,oFont8 )
oPrn:Say(2370+_xwLin ,1555 ,"Valor"                                     ,oFont8 )

oPrn:Say(2370+_xwLin ,1910 ,"(=)Valor do Documento"                     ,oFont8 )
oPrn:Say(2400+_xwLin ,2010 ,Transform(aDadosTit[5],"@E 9,999,999.99")   ,oFont10)

oPrn:Say(2440+_xwLin ,0100 ,"Instruções/Texto de responsabilidade do cedente" ,oFont8 )

If Left(aDadosBanco[1],3) <> "099"
	oPrn:Say(2520+_xwLin ,0100 ,aBolText[1]                              ,oFont10)
	oPrn:Say(2570+_xwLin ,0100 ,aBolText[2]                              ,oFont10)
	oPrn:Say(2620+_xwLin ,0100 ,aBolText[3]                              ,oFont10)
	oPrn:Say(2670+_xwLin ,0100 ,aBolText[4]                              ,oFont10)
	oPrn:Say(2720+_xwLin ,0100 ,aBolText[5]                              ,oFont10)
Else
	_nMV_JUROS := GetMv("MV_JUROS")
	_nCM_PERMA := (Val(AllTrim(STR(aDadosTit[5],10,2))) * (_nMV_JUROS / 30) ) / 100
	oPrn:Say(2540+_xwLin ,0100 ,"Juros ao dia de R$ "+Transform(_nCM_PERMA,"@E 999,999,999.99") ,oFont10)
Endif

oPrn:Say(2440+_xwLin ,1910 ,"(-)Desconto/Abatimento"                    ,oFont8 )
oPrn:Say(2510+_xwLin ,1910 ,"(-)Outras Deduções"                        ,oFont8 )
oPrn:Say(2580+_xwLin ,1910 ,"(+)Mora/Multa"                             ,oFont8 )
oPrn:Say(2650+_xwLin ,1910 ,"(+)Outros Acréscimos"                      ,oFont8 )
oPrn:Say(2720+_xwLin ,1910 ,"(-)Valor Cobrado"                          ,oFont8 )

oPrn:Say(2790+_xwLin ,0100 ,"Sacado"                                                     ,oFont8 )
oPrn:Say(2830+_xwLin ,0350 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
oPrn:Say(2866+_xwLin ,0350 ,aDatSacado[3]                                                ,oFont10)
oPrn:Say(2902+_xwLin ,0350 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
oPrn:Say(2935+_xwLin ,0350 ,aDatSacado[6]                                                ,oFont10)

oPrn:Say(2965+_xwLin ,0100 ,"Sacador/Avalista"                          ,oFont8 )
oPrn:Say(3015+_xwLin ,1580 ,"Autenticação Mecânica"                     ,oFont8 )
oPrn:Say(3010+_xwLin ,1910 ,"Ficha de Compensação"                      ,oFont10)

oPrn:Line(2100+_xwLin ,1900 ,2790+_xwLin ,1900)
oPrn:Line(2510+_xwLin ,1900 ,2510+_xwLin ,2300)
oPrn:Line(2580+_xwLin ,1900 ,2580+_xwLin ,2300)
oPrn:Line(2650+_xwLin ,1900 ,2650+_xwLin ,2300)
oPrn:Line(2720+_xwLin ,1900 ,2720+_xwLin ,2300)
oPrn:Line(2790+_xwLin ,0100 ,2790+_xwLin ,2300)

oPrn:Line(3010+_xwLin ,0100 ,3010+_xwLin ,2300)

If Left(aDadosBanco[1],3) <> "999"  // Carteira
	//MSBAR("INT25",27.75,1.00,CB_RN[1],oPrn,.F.,,,0.0200,1.2,,,,.F.)       // hp pcl 2300??
	//MSBAR("INT25",27.75,0.20,CB_RN[1],oPrn,.F.,,,0.02300,1.21,,,,.F.)       // okipage !!!!
	MSBAR("INT25",27.75,1.00,CB_RN[1],oPrn,.F.,,,0.02300,1.2,,,,.F.)       // hp pcl 2300??
Endif

oPrn:EndPage()       // Finaliza a página

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Modulo10()                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Modulo10(cData)

Local L,D,P := 0
Local B     := .F.
L := Len(cData)
B := .T.
D := 0
While L > 0
	P := Val(SubStr(cData, L, 1))
	If (B)
		P := P * 2
		If P > 9
			P := P - 9
		Endif
	Endif
	D := D + P
	L := L - 1
	B := !B
Enddo
D := 10 - (Mod(D,10))
If D = 10
	D := 0
Endif

Return(D)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Modulo11()                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Modulo11(cData)
Local L, D, P := 0
L := Len(cdata)
D := 0
P := 1
While L > 0
	P := P + 1
	D := D + (Val(SubStr(cData, L, 1)) * P)
	If P = 9
		P := 1
	Endif
	L := L - 1
Enddo
D := 11 - (mod(D,11))
If (D == 10 .Or. D == 11)
	D := 1
Endif

Return(D)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Ret_cBarra()                                      ³
//³ Retorna os strings para inpressão do Boleto                         ³
//³ CB = String para o cód.barras, RN = String com o número digitável   ³
//³ Cobrança não identificada, número do boleto = Título + Parcela      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

Local bldocnufinal := strzero(val(cNroDoc),8)
Local blvalorfinal := strzero(int(nValor*100),14)
Local dvnn := 0
Local dvcb := 0
Local dv   := 0
Local NN := ''
Local RN := ''
Local CB := ''
Local s  := ''

s    := cAgencia + cConta + cCarteira + bldocnufinal
dvnn := modulo10(s)
NN   := cCarteira + '/' + bldocnufinal + '-' + AllTrim(Str(dvnn))
s    := cBanco + blvalorfinal + cCarteira + bldocnufinal + AllTrim(Str(dvnn)) + cAgencia + cConta + cDacCC + '000'
dvcb := modulo11(s)
CB   := SubStr(s, 1, 4) + AllTrim(Str(dvcb)) + SubStr(s, 5, 39)
s    := cBanco + cCarteira + SubStr(bldocnufinal, 1, 2)
dv   := modulo10(s)
RN   := SubStr(s, 1, 5) + '.' + SubStr(s, 6, 4) + AllTrim(Str(dv)) + '  '
s    := SubStr(bldocnufinal, 3, 6) + AllTrim(Str(dvnn)) + SubStr(cAgencia, 1, 3)
dv   := modulo10(s)
RN   := RN + SubStr(s, 1, 5) + '.' + SubStr(s, 6, 5) + AllTrim(Str(dv)) + '  '
s    := SubStr(cAgencia, 4, 1) + cConta + cDacCC + '000'
dv   := modulo10(s)
RN   := RN + SubStr(s, 1, 5) + '.' + SubStr(s, 6, 5) + AllTrim(Str(dv)) + '  '
RN   := RN + AllTrim(Str(dvcb)) + '  '
RN   := RN + AllTrim(Str(Int(19.59 * 100)))

Return({CB,RN})


///////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////
Static Function ValidPerg()
///////////////////////////

cAlias := Alias()
aRegs  :={}
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Prefixo De         ?","Prefixo De         ?","Prefixo De         ?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Prefixo Ate        ?","Prefixo Ate        ?","Prefixo Ate        ?","mv_ch2","C",03,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Titulo De          ?","Titulo De          ?","Titulo De          ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Titulo Ate         ?","Titulo Ate         ?","Titulo Ate         ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Tipos dos Titulos  ?","Tipos dos Titulos  ?","Tipos dos Titulos  ?","mv_ch5","C",30,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Banco p/ Emissao   ?","Banco p/ Emissao   ?","Banco p/ Emissao   ?","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA6",""})
aAdd(aRegs,{cPerg,"07","Agencia            ?", "", "", "MV_CH7", "C",  5 , 0 , 0, "G", "",  "mv_par07", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
aAdd(aRegs,{cPerg,"08","Conta              ?", "", "", "MV_CH8", "C", 10 , 0 , 0, "G", "",  "mv_par08", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
aAdd(aRegs,{cPerg,"09","Sub-Conta          ?", "", "", "MV_CH9", "C",  1 , 0 , 0, "G", "",  "mv_par09", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
aAdd(aRegs,{cPerg,"10","Posto              ?", "", "", "MV_CHA", "C",  2 , 0 , 0, "G", "",  "mv_par10", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
aAdd(aRegs,{cPerg,"11","Emissao  De        ?", "", "", "MV_CHB", "D",  8 , 0 , 0, "G", "",  "mv_par11", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
aAdd(aRegs,{cPerg,"12","Emissao  Ate       ?", "", "", "MV_CHC", "D",  8 , 0 , 0, "G", "",  "mv_par12", ""   , "", "", "", "", ""   , "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "   ", ""} )
AADD(aRegs,{cPerg,"13","Vendedor De        ?", "", "", "mv_CHD", "C",06,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"14","Vendedor Ate       ?", "", "", "mv_CHE", "C",06,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})

AADD(aRegs,{cPerg,"01","Numero Banco       ?","Numero Banco       ?","Numero Banco       ?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA6",""})
AADD(aRegs,{cPerg,"02","Agencia            ?","Agencia            ?","Agencia            ?","mv_ch2","C",05,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Num Conta          ?","Num Conta          ?","Num Conta          ?","mv_ch3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Sub Conta          ?","Sub Conta          ?","Sub Conta          ?","mv_ch4","C",03,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Duplicata inicial  ?","Duplicata inicial  ?","Duplicata inicial  ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Duplicata final    ?","Duplicata final    ?","Duplicata final    ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Prefixo            ?","Prefixo            ?","Prefixo            ?","mv_ch7","C",03,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})


DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	RecLock("SX1",!DbSeek(cPerg+aRegs[i,2]))
	For j:=1 to FCount()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If j<=Len(aRegs[i]) .and. !(left(fieldname (j), 6) $ "X1_CNT/X1_PRESEL")
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
Next
DbSelectArea(cAlias)
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao CODIGOBARRAS()                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function CODIGOBARRAS()
_xCodbar := ""
_ccodbar := ""
DO CASE
	CASE SE1->E1_PORT2 == "001"   // Banco Do Brasil
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=0
		STR_NUM[2]:=0
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX := SUBSTR(SE1->E1_NUMBCO,1,11)
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		
		_XX := SEE->EE_AGENCIA
		STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
		
		_XX := substr(SEE->EE_CODEMP,6,8)
		STR_NUM[35]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[43]:=1
		STR_NUM[44]:=7
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(0*2)+(0*1)+(1*2)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		_xCodbar:="0019"+substr(SUBSTR(SE1->E1_NUMBCO,1,11),1,1)+"."+substr(SUBSTR(SE1->E1_NUMBCO,1,11),2,4)+str(_XX,1,0)+"  "  //+substr(SUBSTR(SE1->E1_NUMBCO,1,11),6,5)+"."+substr(SUBSTR(SE1->E1_NUMBCO,1,11),11,1)
		_AA1:=25
		DO WHILE _AA1<=34
			IF _AA1==30
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX1,1,0)+"  "
		_AA1:=35
		DO WHILE _AA1<=44
			IF _AA1==40
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX2,1,0)+"  "+STR(STR_NUM[5],1,0)+STR(SE1->E1_VALOR*100,14,0)
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar := _ccodbar + STR(STR_NUM[i],1,0)
		NEXT
		
	CASE SE1->E1_PORT2 == "237"   // Banco Bradesco
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=2                       //Id.do Banco 			01 - 03
		STR_NUM[2]:=3
		STR_NUM[3]:=7
		STR_NUM[4]:=9    							//Moeda 					04 - 04
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))		//Valor do título 	06 - 19
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,11)
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))	//Agencia Cedente		20 - 23
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))   //Carteira				24 - 25
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))   //Ano Nosso Numero	26 - 27
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))   //Num.Nosso Numero	28 - 36
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))
		_XX:=SEE->EE_AGENCIA
		STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CODEMP,6,8)
		STR_NUM[35]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,3,1))   //Conta Cedente		37 - 43
		STR_NUM[38]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[43]:=1
		STR_NUM[44]:=7                      //Zero					44 - 44
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		_xCodbar:="2379"+substr(SUBSTR(SE1->E1_NUMBCO,1,11),1,1)+"."+substr(SUBSTR(SE1->E1_NUMBCO,1,11),2,4)+str(_XX,1,0)+"  "  //+substr(SUBSTR(SE1->E1_NUMBCO,1,11),6,5)+"."+substr(SUBSTR(SE1->E1_NUMBCO,1,11),11,1)
		_AA1:=25
		DO WHILE _AA1<=34
			IF _AA1==30
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX1,1,0)+"  "
		_AA1:=35
		DO WHILE _AA1<=44
			IF _AA1==40
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX2,1,0)+"  "+STR(STR_NUM[5],1,0)+STR(SE1->E1_VALOR*100,14,0)
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
	CASE SE1->E1_PORT2 == "748"  // sicredi 
		_cCodBar := '74890' + str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(SE1->E1_VALOR*100,10,0) + '31'
		_cCodBar += '0' + SUBSTR(SE1->E1_NUMBCO,1,8)
		_cCodBar += left(mv_par07,4)
		_cCodBar += left(mv_par10,2)
		_cCodBar += left(aDadosBanco[4],5) + '100'
		
		str_num := {}
		For _nI := 1 to len(_cCodBar)
			aAdd(str_num,val(substr(_cCodBar,_nI,1)))
		Next
		
		// cálculo do dv do campo livre
		_nFator := 1
		_nSoma  := 0
		For _nI := 43 to 20 step -1
			If ++_nFator > 9
				_nFator := 2
			EndIf    
			_nSoma += str_num[_nI] * _nFator		
		Next                               
		
		_nResto := mod(_nSoma,11)
		_nDv    := iif(_nResto == 0 .or. _nResto == 1, 0, 11 - _nResto)
		str_num[44] := _nDv
		// ----- fim calculo dv campo livre

		// cálculo do dv geral do codigo de barras
		
		_nFator := 1
		_nSoma  := 0
		For _nI := 44 to 1 step -1
			If _nI == 5
				loop
			EndIf
			If ++_nFator > 9
				_nFator := 2
			EndIf    
			_nSoma += str_num[_nI] * _nFator		
		Next                               
		
		_nResto := mod(_nSoma,11)
		_nDv    := 11 - _nResto
		_nDv    := iif(_nDv == 0 .or. _nDv == 1 .or. _nDv > 9, 1, _nDv)
		str_num[05] := _nDv

		_cCodBar := ''
		For _nI := 1 to 44
		    _cCodBar += strzero(Str_Num[_nI],1,0)
		Next           
		// ----- fim calculo do dv geral do codigo de barras
		// ----- inicio calculo linha digitavel
		_aLinha := {}                
		aAdd(_aLinha, '7489' + substr(_cCodBar,20,5))
		aAdd(_aLinha, substr(_cCodBar,25,10))
		aAdd(_aLinha, substr(_cCodBar,35,10))
		aAdd(_aLinha, substr(_cCodBar,05,01))
		aAdd(_aLinha, substr(_cCodBar,06,14))
		
		_xCodBar := ''
		For _nI := 1 to 3
			              
			_nFator := 1
			_nSoma  := 0
			For _nJ := len(_aLinha[_nI]) to 1 step -1             
				_nFator := iif(_nFator == 1, 2, 1)
				_nMult  := val(substr(_aLinha[_nI],_nJ,1)) * _nFator
				If _nMult > 9
					_nMult := strzero(_nMult,2)
					_nMult := val(left(_nMult,1)) + val(right(_nMult,1))
				EndIf
				_nSoma  += _nMult
			Next                
			
			_n1 := _nSoma / 10
			
			If int(_n1) == _n1
			   _n2 := _n1 * 10
			Else
				_n2 := (int(_n1)+1) * 10
			EndIf             
			
			_nDv := _n2 - _nSoma
			
			_aLinha[_nI] := left(_aLinha[_nI],5) + '.' + substr(_aLinha[_nI],6) + str(_nDv,1) + ' '
			
			_xCodBar += _aLinha[_nI]
						
		Next 
		
		_xCodBar += _aLinha[4] + ' '
		_xCodBar += _aLinha[5]
		
		_Flag1   := 1
		
	CASE SE1->E1_PORT2 == "104"   // CEF
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=1
		STR_NUM[2]:=0
		STR_NUM[3]:=4
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,10)
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
		_XX:=substr(SEE->EE_CODEMP,1,15)
		STR_NUM[30]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[43]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[44]:=VAL(SUBSTR(_XX,15,1))
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//---------------------------------- DIGITO VERIFICADOR 1
		_XX:=(1*2)+(0*1)+(4*2)+(9*1)
		_wX1:=VAL(SUBSTR(SUBSTR(SE1->E1_NUMBCO,1,10),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,10),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,10),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,10),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,10),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		_wX1:=VAL(SUBS(SEE->EE_CODEMP,12,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX2:=_XX2+_wX1
		ENDIF
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		_xCodBar:=+"1049"+substr(LEFT(SE1->E1_NUMBCO,10),1,1)+"."+substr(LEFT(SE1->E1_NUMBCO,10),2,4)+str(_XX,1,0)+"  "
		_AA1:=25
		DO WHILE _AA1<=34
			IF _AA1==30
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX1,1,0)+"  "
		_AA1:=35
		DO WHILE _AA1<=44
			IF _AA1==40
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX2,1,0)+"  "+STR(STR_NUM[5],1,0)+"  "+STR(SE1->E1_VALOR*100,14,0)
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
	CASE SE1->E1_PORT2 == "275"   // Real
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=2
		STR_NUM[2]:=7
		STR_NUM[3]:=5
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		_XX:=substr(SEE->EE_AGENCIA,1,4)
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CODEMP,1,7)
		STR_NUM[24]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,7,1))
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,7)
		STR_NUM[32]:=0
		STR_NUM[33]:=0
		STR_NUM[34]:=0
		STR_NUM[35]:=0
		STR_NUM[36]:=0
		STR_NUM[37]:=0
		STR_NUM[38]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[43]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[44]:=VAL(SUBSTR(_XX,7,1))
		//-------------------------------- CALCULO DIGITO POS. 31
		_AA1:=38
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		_AA1:=20
		_BB1:=2
		DO WHILE _AA1<=30
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		STR_NUM[31]:=_XX1
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		comp := 22
		
		//---------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(7*1)+(1)+(9*1)
		_AA1:=20
		_BB1:=2
		DO WHILE _AA1<=24
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_xCodBar:="2759"
		_AA1:=20
		DO WHILE _AA1<=24
			IF _AA1==21
				_xCodBar:=_xCodBar+"."
			ENDIF
			_xCodBar:=_xCodBar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodBar:=_xCodBar+str(_XX,1,0)+"  "
		_AA1:=25
		DO WHILE _AA1<=34
			IF _AA1==30
				_xCodBar:=_xCodBar+"."
			ENDIF
			_xCodBar:=_xCodBar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodBar:=_xCodBar+str(_XX1,1,0)+"  "
		_AA1:=35
		DO WHILE _AA1<=44
			IF _AA1==40
				_xCodBar:=_xCodBar+"."
			ENDIF
			_xCodBar:=_xCodBar+STR(STR_NUM[_AA1],1,0)
			_AA1:=_AA1+1
		ENDDO
		_xCodBar:=_xCodBar+str(_XX2,1,0)+"  "+STR(STR_NUM[5],1,0)+STR(SE1->E1_VALOR*100,14,0)
		_Flag1:=1
		
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
	CASE SE1->E1_PORT2 == "341"   // Itau
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX:=STR(SE1->E1_VALOR*100,14,0)
		STR_NUM[1]:=3
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[20]:=1
		STR_NUM[21]:=0
		STR_NUM[22]:=9
		_XX:=SUBSTR(SUBSTR(SE1->E1_NUMBCO,1,11),4,8)
		STR_NUM[23]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,8,1))
		
		_char2:=RIGHT(ALLTRIM(SE1->E1_NUMBCO),1)
		
		STR_NUM[31]:=VAL(_char2)
		_XX:=SEE->EE_AGENCIA
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CODEMP,7,6)
		STR_NUM[36]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[42]:=0
		STR_NUM[43]:=0
		STR_NUM[44]:=0
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//---------------------------------- DIGITO VERIFICADOR 1
		_XX:=(3*2)+(4*1)+(1*2)+(9*1)+(1*2)+(0*1)+(9)
		_wX1:=VAL(SUBSTR(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=40
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		_wX1:=VAL(SUBS(SEE->EE_CODEMP,12,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX2:=_XX2+_wX1
		ENDIF
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_xCodbar:="34191.09"+substr(SUBSTR(SE1->E1_NUMBCO,1,11),4,2)+str(_XX,1,0)+"  "+substr(SUBSTR(SE1->E1_NUMBCO,1,11),6,5)+"."+substr(SUBSTR(SE1->E1_NUMBCO,1,11),11,1)+STR(STR_NUM[31],1,0)+LEFT(SEE->EE_AGENCIA,3)+str(_XX1,1,0)
		_xCodbar:=_xCodbar+"  "+SUBSTR(SEE->EE_AGENCIA,4,1)+SUBSTR(SEE->EE_CODEMP,7,4)+"."+SUBSTR(SEE->EE_CODEMP,11,1)+SUBSTR(SEE->EE_CODEMP,12,1)+"000"+str(_XX2,1,0)+"  "+STR(STR_NUM[5],1,0)+"  "+STR(SE1->E1_VALOR*100,14,0)
		
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		_Flag1:=1
	OTHERWISE
		If SE1->E1_PORT2 <> "099"
			MsgBox("Banco / Tipo Formulario Nao Disponivel!","ATENCAO!!!","STOP")
		Endif
ENDCASE

DbSelectArea("SE1")
Reclock("SE1",.F.)
SE1->E1_CODBAR := _xCodbar
MsUnlock()

Return({_ccodbar,_xCODBAR})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao NOSSONUMERO()                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function NOSSONUMERO()

DbSelectArea("SE1")
RecLock("SE1",.F.)
DO CASE
	CASE SE1->E1_PORT2 == "748"
		_char2 := StrZero(_NumBco,8)
		_nAnoAtu := val(left(_char2 , 2))
		If _nAnoAtu <> year(dDataBase) - 2000
			_char2 := right(strzero(year(dDataBase),4),2) + '200001'
		EndIf
		
		Z_DVBCO()
		SE1->E1_NUMBCO := _char2
		SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
ENDCASE
SE1->E1_BOLIMP := "S"
MsUnLock()

DbSelectArea("SEE")
RecLock("SEE",.F.)
SEE->EE_BOLATU := ++_NumBco
MsUnlock()

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Z_DVBCO()                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
// Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
Static Function Z_DVBCO()
Do Case
	case SE1->E1_PORT2=="748"    // P/ sicredi
	
		_num3 := '01790715359'  // agencia, posto e codigo do cedente
		_num3 += _char2          // nro sequencial atual
		       
		/////////////// teste   _NUM3 := '0165010062397200123'
		str_num := {}
		For _nI := 1 to len(_num3)
			aAdd(str_num,val(substr(_num3,_nI,1)))
		Next
		
		// cálculo do dv do campo livre
		_nFator := 1
		_nSoma  := 0
		For _nI := len(_num3) to 1 step -1
			If ++_nFator > 9
				_nFator := 2
			EndIf    
			_nSoma += str_num[_nI] * _nFator		
		Next                               
		
		_nResto := mod(_nSoma,11)
		_nDv    := iif(_nResto == 0 .or. _nResto == 1, 0, 11 - _nResto)

		_char2 := _char2+str(_nDv,1)
endcase

return

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function CabecGr()
////////////////////////

If m_pag == 1
	m_pag := 2
Else
	oPrn:Say (_nLin+=150, 1000, "Recebi os boletos acima em " + dtoc(Date()) + '.' ,oFont10CN,100  )
	oPrn:Say (_nLin+=150, 1000, "________________________________________ " ,oFont10CN,100  )
	oPrn:Say (_nLin+=050, 1000, Posicione('SA3', 1, xFilial('SA3') + _cVend , 'A3_NOME') , oFont10CN , 100 )
	oPrn:EndPage()
EndIf
oPrn:StartPage()   // Inicia uma nova página

oPrn:Box (0050, 0050, 0120, 2350)
oPrn:Say (0070, 0065, SM0->M0_NOME ,oFont10CN,100  )
oPrn:Say (0070, 0905, "Protocolo de entrega de Boletos de Cobrança Bancária" ,oFont10CN,100  )
oPrn:Say (0070, 2160, "" ,oFont10CN,100  )
oPrn:Say (0150, 0100, "CODIGO - LJ  NOME                  PRF   TITULO  PARC        VALOR     EMISSAO  VENCIMENTO" ,oFont10CN,100  )
oPrn:Line(0210 ,0050 , 210 , 2350)
_nLin := 200       //  XXXXXX   XX  XXXXXXXXXXXXXXXXXXXX  XXX   XXXXXX  X  999,999,999,99  99/99/9999  99/99/9999
Return


/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/// funcoes utilizadas no cnab do sicredi
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function FM_CNAB1()
////////////////////////
Return(strzero(SE1->E1_SALDO-SE1->E1_VALDESC-SE1->E1_SDDECRE*100,13,0))

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
User Function FM_CNAB2()
////////////////////////
             
_aAlias := GetArea()
                 
DbSelectArea('SZH')
DbSetOrder(2)
If DbSeek(xFilial('SZH') + SA1->A1_CMUN + SA1->A1_ESTC,.F.) .and. SZH->ZH_SITUACA $ 'AB'
	_cRet := SZH->ZH_CODIGO	
Else
	_cRet := '00000'
EndIf	

RestArea(_aAlias)

Return(_cRet)

/*/
74890233400000228223100420002501790715359100
74890233400001401393100420002601790715359100
/*/
