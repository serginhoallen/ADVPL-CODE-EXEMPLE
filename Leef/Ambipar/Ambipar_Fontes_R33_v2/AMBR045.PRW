#INCLUDE "protheus.ch"

#DEFINE IT_CNUMFAT   01 //-- Número da fatura
#DEFINE IT_CFILORI   02 //-- Filial de origem
#DEFINE IT_CEMISSAO  03 //-- Texto contendo a data e a cidade de emissão
#DEFINE IT_DVENCTO   04 //-- Vencimento da fatura
#DEFINE IT_CNOMCLI   05 //-- Nome do cliente
#DEFINE IT_CTELCLI   06 //-- Telefone do cliente
#DEFINE IT_CENDCLI   07 //-- Endereço do cliente 
#DEFINE IT_CBAICLI   08 //-- Bairro do cliente
#DEFINE IT_CCEPCLI   09 //-- CEP do cliente
#DEFINE IT_CMUNCLI   10 //-- Município do cliente
#DEFINE IT_CESTCLI   11 //-- Estado do cliente
#DEFINE IT_CCGCCLI   12 //-- CGC do cliente
#DEFINE IT_CINSCLI   13 //-- Inscrição do cliente
#DEFINE IT_NVALBRU   14 //-- Valor bruto
#DEFINE IT_NVALDES   15 //-- Valor do desconto
#DEFINE IT_NVALLIQ   16 //-- Valor líquido da fatura
#DEFINE IT_NQTDDOC   17 //-- Qtde. de documentos da fatura
#DEFINE IT_NDECRES   18 //-- Decréscimo na fatura
#DEFINE IT_CMSGCOB   19 //-- Mensagem de cobrança da fatura
#DEFINE IT_NRECSE1   20 //-- RECNO do SE1
#DEFINE IT_CIDEDEP   21 //-- Identificação de depósito
#DEFINE IT_NMOEDA    22 //-- Moeda                      
#DEFINE IT_TIPOCLI   23 //-- Tipo do Cliente            
#DEFINE IT_MENNOT2   24 //-- Mensagem da nota fiscal    
#DEFINE IT_APARFAT   25 //-- ARRAY contendo as parcelas da fatura  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMBR045 ³ Autor ³ Richard Anderson      ³ Data ³31.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissão da Fatura Modelo Locação                  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                              
±±³Sintaxe   ³ AMBR045                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR045()

Local cPerg := "AMBR045"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            	// Cliente de      	                 ³
//³ mv_par02            	// Cliente Ate        	         	  ³
//³ mv_par03            	// Loja de                            ³
//³ mv_par04            	// Loja Até           		           ³
//³ mv_par05            	// Data Emissão de  			           ³
//³ mv_par06            	// Data Emissão Até     	           ³
//³ mv_par07            	// Não Impressas / Já Impressas       ³
//³ mv_par08            	// Visualizar Antes Sim/Não           ³
//³ mv_par09            	// Prefixo Fatura De                  ³
//³ mv_par10            	// Prefixo Fatura Até                 ³
//³ mv_par11            	// No. Fatura De                      ³
//³ mv_par12            	// No. Fatura Até                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1( cPerg )

If !Pergunte( cPerg, .T. )
   Return
EndIf
   
Processa( { | lEnd | MontaRel( @lEnd ) }, "Emitindo Faturas, Aguarde...",, .T. )


Return	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaRel ³ Autor ³ Richard Anderson      ³ Data ³ 31.07.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissão de faturas à receber                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBR045                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaRel( lEnd ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aAreaAtu  := GetArea(), nI, nPosFat
Local   cChave    := ''
Local   cEmissao  := '' 
Local   cAliasQry := GetNextAlias()
Local   cNumFat   := ''
Local   nQtdDoc   := 0
Local   cFilOri   := ''
Local   nValBru   := 0
Local   nValDes   := 0
Local   nValLiq   := 0
Local   dEmissao  := Ctod('')
Local   dVencto   := Ctod('')
Local   cNomCli   := ''
Local   cTelCli   := ''
Local   cEndCli   := ''
Local   cBaiCli   := ''
Local   cCEPCli   := ''
Local   cMunCli   := ''
Local   cEstCli   := ''
Local   cCGCCli   := ''
Local   cInsCli   := ''
Local   aMesExt   := {'Janeiro'  ,;
						 	 'Fevereiro',;
							 'Março'    ,;
							 'Abril'    ,;
							 'Maio'     ,;
							 'Junho'    ,;
							 'Julho'    ,;
							 'Agosto'   ,;
							 'Setembro' ,;
							 'Outubro'  ,;
							 'Novembro' ,;
							 'Dezembro'  }

Local   oPrint    := {}
Local   oFont1    := {}
Local   oFont2    := {}
Local   oFont3    := {}
Local   oFontD    := {}
Local   aExtenso  := Array(3)
Local   cExtenso  := {}
Local   nCnt      := 0
Local   nTam      := 0
Local   nRet      := 0
Local   xRet      := ''
Local   cMsMM     := ''
Local   nTamExt   := 72
Local   cNomeCom  := AllTrim(SM0->M0_NOMECOM)
Local   cCidCob   := ''
Local   nRecSE1   := 0
Local   nRecSA1   := 0
Local   cMens1    := GetMv('ES_MSG1FAT',,'')
Local   cMens2    := GetMv('ES_MSG2FAT',,'')
Local   cMensDep  := GetMv('ES_MSGIDEP',,'')
Local   cMensCob  := ''
Local   cIdeDepo  := ''
Local   li        := 0
Local   nQtdFat   := 1
Local   nFatPag   := 2
Local   nDecres   := 0
Local   aFaturas  := {}
Local   nCntFat   := 0
Local   aFatImp   := {}
Local   cMailEmp  := GetMv('ES_MAILEMP',,'') 
Local   cMenNot2  := ''
Local   aParFat   := {}
Private nLin      := 0

oFont1 := TFont():New("Arial"      ,,08,,.F.)
oFont2 := TFont():New("Arial"      ,,13,,.T.)
oFont3 := TFont():New("Arial"      ,,08,,.T.,,,,,,.T.)
oFontD := TFont():New("Courier New",,10,,.T.)

oPrint := TMSPrinter():New( "Faturas Modelo Locação" )

//-- Mostra janela de configuração de impressão
oPrint:Setup()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta Arquivo de Trabalho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT E1_FILORIG, E1_CLIENTE, E1_LOJA    , E1_EMISSAO, E1_VENCTO  , E1_VALOR , E1_PREFIXO, E1_NUM    , E1_PARCELA ,"
cQuery += "        E1_TIPO   , E1_DECRESC, A1_NOME    , A1_END    , A1_BAIRRO  , A1_TEL   , A1_CEP    , A1_MUN    , A1_EST     ,"
cQuery += "        A1_CGC    , A1_ENDCOB , A1_BAIRROC , A1_MUNC   , A1_CEPC    , A1_ESTC  , A1_INSCR  , E1_ISS    , E1_VLCRUZ  ,"
cQuery += "        E1_TXMOEDA, SE1.R_E_C_N_O_ SE1RECNO, SA1.R_E_C_N_O_ SA1RECNO, E1_MOEDA
cQuery += "   FROM "
cQuery += RetSqlName("SE1")+" SE1, "

// Fco. C. Dantas - 15/07/2021 , ???
//cQuery += RetSqlName("SA1")+" SA1, "
cQuery += RetSqlName("SA1")+" SA1 "

cQuery += "  WHERE SE1.E1_FILIAL  = '"+xFilial('SE1')+"'"
cQuery += "    AND SE1.E1_CLIENTE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += "    AND SE1.E1_LOJA    BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += "    AND SE1.E1_EMISSAO BETWEEN '"+Dtos(mv_par05)+"' AND '"+Dtos(mv_par06)+"'"
If mv_par07 == 1 //-- Faturas não impressas
	cQuery += " AND SE1.E1_SITFAT  = '1'"
ElseIf mv_par07 == 2 //-- Faturas impressas
	cQuery += " AND SE1.E1_SITFAT  = '2'"
EndIf
cQuery += "    AND SE1.E1_PREFIXO BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'"
cQuery += "    AND SE1.E1_NUM     BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'"
cQuery += "    AND SE1.D_E_L_E_T_ = ' '"
cQuery += "    AND SA1.A1_FILIAL  = '"+xFilial('SA1')+"'"
cQuery += "    AND SA1.A1_COD     = E1_CLIENTE"
cQuery += "    AND SA1.A1_LOJA    = E1_LOJA   "
cQuery += "    AND SA1.D_E_L_E_T_ = ' '"
cQuery += "  ORDER BY E1_FILORIG, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
TcSetField(cAliasQry,'E1_EMISSAO','D',8,0)
TcSetField(cAliasQry,'E1_VENCTO' ,'D',8,0)
TcSetField(cAliasQry,'E1_VALOR'  ,'N',TamSX3('E1_VALOR'  )[1],TamSX3('E1_VALOR'  )[2])
TcSetField(cAliasQry,'E1_VLCRUZ' ,'N',TamSX3('E1_VLCRUZ' )[1],TamSX3('E1_VLCRUZ' )[2])
TcSetField(cAliasQry,'E1_SALDO'  ,'N',TamSX3('E1_SALDO'  )[1],TamSX3('E1_SALDO'  )[2])
TcSetField(cAliasQry,'E1_DECRESC','N',TamSX3('E1_DECRESC')[1],TamSX3('E1_DECRESC')[2])
TcSetField(cAliasQry,'E1_MOEDA'  ,'N',TamSX3('E1_MOEDA  ')[1],TamSX3('E1_MOEDA  ')[2])
TcSetField(cAliasQry,'E1_ISS'    ,'N',TamSX3('E1_ISS    ')[1],TamSX3('E1_ISS    ')[2])
TcSetField(cAliasQry,'E1_TXMOEDA','N',TamSX3('E1_TXMOEDA')[1],TamSX3('E1_TXMOEDA')[2])
While (cAliasQry)->(!Eof())

	IncProc()
	
	If Interrupcao(@lEnd)
		Exit
	EndIf
	
	cTipoCli := Posicione('SA1',1,xFilial('SA1')+(cAliasQry)->(E1_CLIENTE+E1_LOJA),"A1_TIPO")
   cChave   := (cAliasQry)->(E1_FILORIG+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
	nQtdDoc  := 0
	cNumFat  := (cAliasQry)->E1_NUM
	cFilOri  := (cAliasQry)->E1_FILORIG
	dEmissao := (cAliasQry)->E1_EMISSAO
	nValBru  := Iif((cAliasQry)->E1_VLCRUZ > 0 .And. cTipoCli <> 'X',(cAliasQry)->E1_VLCRUZ,(cAliasQry)->E1_VALOR)
	nValDes  := (cAliasQry)->E1_DECRESC + SumAbatRec( (cAliasQry)->E1_PREFIXO, (cAliasQry)->E1_NUM, (cAliasQry)->E1_PARCELA, (cAliasQry)->E1_MOEDA, "V" )
	nValLiq  := nValBru - nValDes
	dVencto  := (cAliasQry)->E1_VENCTO
	cCidCob  := Posicione('SM0',1,cEmpAnt+cFilAnt,'M0_CIDCOB')
	cEmissao := AllTrim(cCidCob)+', '+;
   	         AllTrim(Str(Day(dEmissao)))+' de '+;
      	      AllTrim(aMesExt[Month(dEmissao)])+' de '+AllTrim(Str(Year(dEmissao)))
	cNomCli  := (cAliasQry)->A1_NOME
	cTelCli  := (cAliasQry)->A1_TEL
	cEndCli  := Iif(!Empty((cAliasQry)->A1_ENDCOB ),(cAliasQry)->A1_ENDCOB ,(cAliasQry)->A1_END   )
	cBaiCli  := Iif(!Empty((cAliasQry)->A1_BAIRROC),(cAliasQry)->A1_BAIRROC,(cAliasQry)->A1_BAIRRO) 
	cCEPCli  := Iif(!Empty((cAliasQry)->A1_CEPC   ),(cAliasQry)->A1_CEPC   ,(cAliasQry)->A1_CEP   )   
	cMunCli  := Iif(!Empty((cAliasQry)->A1_MUNC   ),(cAliasQry)->A1_MUNC   ,(cAliasQry)->A1_MUN   )   
	cEstCli  := Iif(!Empty((cAliasQry)->A1_ESTC   ),(cAliasQry)->A1_ESTC   ,(cAliasQry)->A1_EST   )   
	cCGCCli  := (cAliasQry)->A1_CGC
	cInsCli  := (cAliasQry)->A1_INSCR
	nRecSE1  := (cAliasQry)->SE1RECNO
	nRecSA1  := (cAliasQry)->SA1RECNO
	nDecres  := 0
	nMoeda   := (cAliasQry)->E1_MOEDA
	aParFat  := {}
	cMenNot2 := '' 
   SD2->(dbSetOrder(3)) //-- D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
   If SD2->(dbSeek((cAliasQry)->(E1_FILORIG+E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA)))
   	cMenNot2 := Posicione('SC5',1,SD2->(D2_FILIAL+D2_PEDIDO),'C5_MENNOT2')
	EndIf 
	
	While (cAliasQry)->(!Eof()) .And. (cAliasQry)->(E1_FILORIG+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA) == cChave
	
		nValBru := Iif((cAliasQry)->E1_VLCRUZ > 0 .And. cTipoCli <> 'X',(cAliasQry)->E1_VLCRUZ,(cAliasQry)->E1_VALOR)
		Aadd(aParFat,{ (cAliasQry)->E1_VENCTO, nValBru })

		(cAliasQry)->(dbSkip())
 	EndDo

	Aadd(aFaturas,Array(25))
	nPosFat := Len(aFaturas)
	aFaturas[nPosFat,IT_CNUMFAT]  := cNumFat
	aFaturas[nPosFat,IT_CFILORI]  := cFilOri
	aFaturas[nPosFat,IT_CEMISSAO] := cEmissao
	aFaturas[nPosFat,IT_DVENCTO]  := dVencto 
	aFaturas[nPosFat,IT_CNOMCLI]  := cNomCli 
	aFaturas[nPosFat,IT_CTELCLI]  := cTelCli 
	aFaturas[nPosFat,IT_CENDCLI]  := cEndCli 
	aFaturas[nPosFat,IT_CBAICLI]  := cBaiCli 
	aFaturas[nPosFat,IT_CCEPCLI]  := cCepCli 
	aFaturas[nPosFat,IT_CMUNCLI]  := cMunCli 
	aFaturas[nPosFat,IT_CESTCLI]  := cEstCli 
	aFaturas[nPosFat,IT_CCGCCLI]  := cCgcCli 
	aFaturas[nPosFat,IT_CINSCLI]  := cInsCli 
	aFaturas[nPosFat,IT_NVALBRU]  := nValBru 
	aFaturas[nPosFat,IT_NVALDES]  := nValDes 
	aFaturas[nPosFat,IT_NVALLIQ]  := nValLiq 
	aFaturas[nPosFat,IT_NQTDDOC]  := nQtdDoc 
	aFaturas[nPosFat,IT_NDECRES]  := nDecres 
	aFaturas[nPosFat,IT_CMSGCOB]  := cMensCob
	aFaturas[nPosFat,IT_NRECSE1]  := nRecSE1
	aFaturas[nPosFat,IT_NMOEDA ]  := nMoeda  
	aFaturas[nPosFat,IT_TIPOCLI]  := cTipoCli 
	aFaturas[nPosFat,IT_MENNOT2]  := cMenNot2
	aFaturas[nPosFat,IT_APARFAT]  := aParFat 
	
 	//-- Informações para cobrança
 	//-- Posiciona SA1 para permitir informações configuradas pelo usuário
	SA1->(dbGoTo(nRecSA1))
	cIdeDepo := GetMv('ES_IDEDEPO',,'')
	cIdeDepo := &(cIdeDepo)
	If Empty(cIdeDepo)
		aFaturas[nPosFat,IT_CIDEDEP] := ''
	Else		
		aFaturas[nPosFat,IT_CIDEDEP] := cIdeDepo
	EndIf
	
EndDo 

aFaturas := ASort(aFaturas,,,{ | x, y | x[IT_CNUMFAT] < y[IT_CNUMFAT] })

For nI := 1 To Len(aFaturas)

	//-- Inicia Página
	oPrint:StartPage()
	nLin := 0
	
	//-- Imprime folha de rosto
	ImpRosto(oPrint,oFont1,oFont2,oFont3,cNomeCom, Iif(aFaturas[nI,IT_TIPOCLI]=='X',aFaturas[nI,IT_NMOEDA],1))
	
	//-- Posiciona SE1
	SE1->(dbGoTo(aFaturas[nI,IT_NRECSE1]))
	
 	//-- Informações para cobrança
	cMensCob := GetMv('ES_MSGICOB',,'')
	cMensCob := &(cMensCob)
	aFaturas[nI,IT_CMSGCOB]  := cMensCob

	//-- Dados da transportadora        
	oPrint:Say( nLin+0080, 0890, Transform(Posicione('SM0',1,cEmpAnt+aFaturas[nI,IT_CFILORI],'M0_CGC'),'@R 99.999.999/9999-99'), oFontD )
	oPrint:Say( nLin+0080, 1730, SM0->M0_INSC              , oFontD )
	oPrint:Say( nLin+0120, 0890, SM0->M0_FILIAL            , oFontD )
	oPrint:Say( nLin+0160, 0890, AllTrim(SM0->M0_ENDCOB)+' '+SM0->M0_CIDCOB, oFontD )
	oPrint:Say( nLin+0200, 0890, AllTrim(SM0->M0_TEL_IMP)  , oFontD )
	oPrint:Say( nLin+0200, 1440, cMailEmp                  , oFontD )
	oPrint:Say( nLin+0250, 0720, cMens1                    , oFont3 )
	oPrint:Say( nLin+0250, 1710, cMens2                    , oFont3 )

	//-- Data de emissão
	oPrint:Say( nLin+0365, 0720, aFaturas[nI,IT_CEMISSAO], oFontD )

	//-- Parcelas da Fatura        
	aParFat := AClone(aFaturas[nI,IT_APARFAT])
	If Len(aParFat) == 1       
		oPrint:Say( nLin+0410, 0140, '*** PARCELA UNICA ***', oFontD )
	Else
		li := nLin+410
		For nCnt := 1 To Len(aParFat)
			oPrint:Say( li, 0015, Dtoc(aParFat[nCnt,1]), oFontD )
			oPrint:Say( li, 0350, Transform(aParFat[nCnt,2],'@E 999,999,999.99'), oFontD )
			li += 30
		Next nCnt
	EndIf

	//-- Dados do documento
	oPrint:Say( nLin+0520, 0580, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
	oPrint:Say( nLin+0520, 1090, Transform(aFaturas[nI,IT_NVALDES],PesqPict('SE1','E1_DECRESC')), oFontD )
	oPrint:Say( nLin+0520, 1520, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )

	//-- Dados da duplicata
	oPrint:Say( nLin+0738, 0880, aFaturas[nI,IT_CNUMFAT]      , oFontD )
	oPrint:Say( nLin+0738, 1090, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )

	If Len(aParFat) == 1
		oPrint:Say( nLin+0738, 1700, Dtoc(aFaturas[nI,IT_DVENCTO]), oFontD )
	Else
		oPrint:Say( nLin+0738, 1700, 'VIDE PARCELAS', oFontD )
	EndIf		

	//-- Informações para cobrança
	oPrint:Say( nLin+0840, 0710, aFaturas[nI,IT_CMSGCOB]  , oFontD )

	//-- Informações para depósito                                                          
	oPrint:Say( nLin+0975, 0720, cMensDep                 , oFont1 )
	oPrint:Say( nLin+1010, 0720, 'Depósito identificado:' , oFont1 )
	oPrint:Say( nLin+1005, 1000, aFaturas[nI,IT_CIDEDEP]  , oFontD )

	//-- Dados do sacado                                                                    
	oPrint:Say( nLin+1345, 0200, aFaturas[nI,IT_CNOMCLI]  , oFontD )
	oPrint:Say( nLin+1345, 1230, Transform(aFaturas[nI,IT_CCGCCLI],PesqPict('SA1','A1_CGC')), oFontD )
	oPrint:Say( nLin+1345, 1820, aFaturas[nI,IT_CTELCLI]  , oFontD )

	oPrint:Say( nLin+1395, 0200, aFaturas[nI,IT_CENDCLI]  , oFontD )
	
	oPrint:Say( nLin+1445, 0200, Transform(aFaturas[nI,IT_CCEPCLI],PesqPict('SA1','A1_CEP')), oFontD )
	oPrint:Say( nLin+1445, 0670, aFaturas[nI,IT_CMUNCLI]  , oFontD )
	oPrint:Say( nLin+1445, 1230, aFaturas[nI,IT_CESTCLI]  , oFontD )
	oPrint:Say( nLin+1445, 1820, aFaturas[nI,IT_CINSCLI]  , oFontD )
	
	//-- Valor por extenso
	If aFaturas[nI,IT_TIPOCLI] == 'X'
		cExtenso := Extenso(aFaturas[nI,IT_NVALLIQ],,aFaturas[nI,IT_NMOEDA])
	Else
		cExtenso := Extenso(aFaturas[nI,IT_NVALLIQ])
	EndIf			
				
	li   := nLin+1090
	nTam := 1
	Afill(aExtenso,Replicate('*',nTamExt))  
	For nCnt := 1 To Len(aExtenso)
		If !Empty(cExtenso)
			aExtenso[nCnt] := Padr(AllTrim(Substr(cExtenso,1,nTamExt)),nTamExt,'*')
			nTam     += nTamExt
			cExtenso := Substr(cExtenso,nTam)
		EndIf				
		oPrint:Say( li, 0720, aExtenso[nCnt], oFontD )
		li += 30	
	Next nCnt
	
	//-- Dados da Mercadoria
	li    := nLin+1700
	xRet  := ''
	cMsMM := aFaturas[nI,IT_MENNOT2]
	For nRet := 1 To Len(cMsMM)
		If Substr(cMsMM,nRet,1) == Chr(13) .Or. Substr(cMsMM,nRet,1) == Chr(10)
			oPrint:Say(li, 0020, xRet, oFontD)
			nRet += IIf(Substr(cMsMM,nRet,1) == Chr(13), 2, 1)
			xRet := ''			
			li   += 50
		EndIf
		xRet += Substr(cMsMM,nRet,1)
	Next nRet
	If !Empty(xRet)
		oPrint:Say( li, 0020, xRet, oFontD )
	EndIf		

	//-- Atualiza SE1
	If mv_par07 == 1 //-- Faturas não impressas
		RecLock('SE1',.F.)
		SE1->E1_SITFAT := '2' //-- Fatura Impressa
		MsUnLock()
	EndIf
	
	//-- Finaliza Página
	oPrint:EndPage() 
	
Next nI

(cAliasQry)->(dbCloseArea())
RestArea(aAreaAtu)

If !lEnd 
	If mv_par08 == 1 //-- Visualizar
		oPrint:Preview()
	Else		
		oPrint:Print()
	EndIf		
EndIf 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImRosto  ³ Autor ³ Richard Anderson      ³ Data ³ 23.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime folha de rosto do CRT                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBR045                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpRosto(oPrint,oFont1,oFont2,oFont3,cNomeCom,nMoeda)

Local cStartPath := GetSrvProfString("Startpath","")
Local cLogoFat   := cStartPath + "logoCte" + Substr(cFilAnt,1,2) + ".bmp" //Insira o caminho do Logo da empresa logada, na variavel cLogoTp. 
Local oBrush     := TBrush():New( , CLR_HGRAY )


// Fco. C. Dantas - 31/05/2021 - Logo especifico da Filial se existir
If FIle(cStartPath + "logoCte" + Alltrim(cFilAnt) + ".bmp") 
	cLogoFat := cStartPath + "logoCte" + Alltrim(cFilAnt) + ".bmp"
EndIf 


oPrint:StartPage() // Inicia uma nova página

//-- Lado esquerdo
oPrint:Box( nLin+0010, 0010, nLin+0300, 0700 )
//--        At  , Lg  , At,   Lg

If !File(cLogoFat)
	oPrint:Say( nLin+0090, 0070, "Coloque seu Logo", oFont2 )
Else
	oPrint:SayBitmap( nLin+0020, 0100, cLogoFat, 500, 230 ) 
EndIf	

oPrint:Box( nLin+0330, 0010, nLin+0370, 0700 )
oPrint:Box( nLin+0370, 0010, nLin+0410, 0350 )
oPrint:Box( nLin+0370, 0350, nLin+0410, 0700 )
oPrint:Box( nLin+0410, 0010, nLin+1270, 0350 )
oPrint:Box( nLin+0410, 0350, nLin+1270, 0700 )

oPrint:Say( nLin+0340, 0240, 'Parcelas da Fatura'      , oFont1 )
oPrint:Say( nLin+0380, 0040, 'Vencimento'              , oFont1 )
oPrint:Say( nLin+0380, 0560, 'Valor '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))     , oFont1 )

//-- Lado direto
//-- Identificacao da transportadora
oPrint:Box( nLin+0010, 0710, nLin+0300, 2330 )
oPrint:Say( nLin+0025, 0720, cNomeCom                  , oFont2 )
oPrint:Say( nLin+0080, 0720, 'CNPJ:'                   , oFont1 )
oPrint:Say( nLin+0080, 1554, 'INSCR.EST:'              , oFont1 )
oPrint:Say( nLin+0120, 0720, 'FILIAL:'                 , oFont1 )
oPrint:Say( nLin+0200, 0720, 'FONE:'                   , oFont1 )
oPrint:Say( nLin+0200, 1300, 'E-MAIL:'                 , oFont1 )

//-- Local e data de emissão
oPrint:Box( nLin+0330, 0710, nLin+0410, 2330 )
oPrint:Say( nLin+0340, 1400, 'Local e data de emissão' , oFont1 )

//-- Valor bruto, Valor Desconto, Valor Líquido
oPrint:Box( nLin+0430, 0710, nLin+0470, 1132 )
oPrint:Box( nLin+0430, 1132, nLin+0470, 1554 )
oPrint:Box( nLin+0430, 1554, nLin+0470, 1976 )

oPrint:Box( nLin+0470, 0710, nLin+0580, 1132 )
oPrint:Box( nLin+0470, 1132, nLin+0580, 1554 )
oPrint:Box( nLin+0470, 1554, nLin+0580, 1976 )

oPrint:Say( nLin+0440, 0790, 'Valor Bruto '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)), oFont1 )
oPrint:Say( nLin+0440, 1250, 'Valor Desconto', oFont1 )
oPrint:Say( nLin+0440, 1680, 'Valor Líquido '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)), oFont1 )

//-- Fatura Duplicata
oPrint:Box( nLin+0610, 0710, nLin+0650, 1976 )
oPrint:Box( nLin+0650, 0710, nLin+0690, 1132 )
oPrint:Box( nLin+0650, 1132, nLin+0690, 1554 )
oPrint:Box( nLin+0650, 1554, nLin+0690, 1976 )

oPrint:FillRect( {nLin+0690, 1132, nLin+0800, 1976}, oBrush )
oPrint:Box( nLin+0690, 0710, nLin+0800, 1132 )
oPrint:Box( nLin+0690, 1132, nLin+0800, 1554 )
oPrint:Box( nLin+0690, 1554, nLin+0800, 1976 )

oPrint:Box( nLin+0430, 1996, nLin+0900, 2330 )

oPrint:Say( nLin+0618, 1250, 'Fatura Duplicata'        , oFont1 )
oPrint:Say( nLin+0658, 0880, 'Número'                  , oFont1 )
oPrint:Say( nLin+0658, 1300, 'Valor '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))                , oFont1 )
oPrint:Say( nLin+0658, 1700, 'Vencimento'              , oFont1 )
oPrint:Say( nLin+0618, 2075, 'FATURA'                  , oFont2 )

//-- Informações para depósito
oPrint:Box( nLin+0930, 0710, nLin+1050, 2330 )
oPrint:Say( nLin+0940, 0720, 'Informações para Depósito', oFont3 )

//-- Valor por extenso
oPrint:FillRect( {nLin+1050, 0710, nLin+1200, 2330}, oBrush )
oPrint:Box( nLin+1050, 0710, nLin+1200, 2330 )
oPrint:Say( nLin+1058, 1400, 'Valor por Extenso'       , oFont1 )
  
//-- Rodape
oPrint:Say( nLin+1210, 0720, 'Devem a '+cNomeCom+', a importância acima referente a prestação de serviços conforme a relação dos', oFont1 )
oPrint:Say( nLin+1250, 0720, 'conhecimentos de transporte rodoviário de carga, para cuja cobertura emitimos a duplicata de igual número e valor.', oFont1 )

//-- Dados do sacado
oPrint:Box( nLin+1300, 0010, nLin+1500, 2330 )
oPrint:Say( nLin+1350, 0020, 'SACADO:'                 , oFont1 )
oPrint:Say( nLin+1350, 1132, 'CNPJ:'                   , oFont1 )
oPrint:Say( nLin+1350, 1650, 'TEL:'                    , oFont1 )

oPrint:Say( nLin+1400, 0020, 'ENDEREÇO:'               , oFont1 )

oPrint:Say( nLin+1450, 0020, 'CEP:'                    , oFont1 )
oPrint:Say( nLin+1450, 0500, 'MUNICÍPIO:'              , oFont1 )
oPrint:Say( nLin+1450, 1132, 'UF:'                     , oFont1 )
oPrint:Say( nLin+1450, 1650, 'INSCR.EST:'              , oFont1 )

oPrint:Box( nLin+1550, 0010, nLin+2800, 2330 )
oPrint:Box( nLin+1550, 0010, nLin+1650, 2330 )
oPrint:Say( nLin+1600, 1090, 'DESCRIÇÃO'               , oFont2 )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³ Richard Anderson   ³ Data ³ 02/07/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³AMBR045                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

Local aArea := GetArea()

PutSx1( cPerg, "01","Cliente de?         " ,"Cliente de?         " ,"Cliente de?         " ,"mv_ch1","C",TamSX3('E1_CLIENTE')[1],0,0,"G","","SA1","001","N","mv_par01")
PutSx1( cPerg, "02","Cliente Até?        " ,"Cliente Até?        " ,"Cliente Até?        " ,"mv_ch2","C",TamSX3('E1_CLIENTE')[1],0,0,"G","","SA1","001","N","mv_par02")
PutSx1( cPerg, "03","Loja de?            " ,"Loja de?            " ,"Loja de?            " ,"mv_ch3","C",TamSX3('E1_LOJA'   )[1],0,0,"G","",""   ,"002","N","mv_par03")
PutSx1( cPerg, "04","Loja Até?           " ,"Loja Até?           " ,"Loja Até?           " ,"mv_ch4","C",TamSX3('E1_LOJA'   )[1],0,0,"G","",""   ,"002","N","mv_par04")
PutSx1( cPerg, "05","Data Emissão de?    " ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch5","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par05")
PutSx1( cPerg, "06","Data Emissão Até?   " ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch6","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par06")
PutSx1( cPerg, "07","Emitir Faturas?     " ,"Emitir Faturas?     " ,"Emitir Faturas?     " ,"mv_ch7","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par07","Não Impressas","","","","Já Impressas","","","Ambos")
PutSx1( cPerg, "08","Visualizar Antes?   " ,"Visualizar Antes?   " ,"Visualizar Antes?   " ,"mv_ch8","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par08","Sim"          ,"","","","Não"         )
PutSx1( cPerg, "09","Prefixo Fatura De?  " ,"Prefixo Fatura De?  " ,"Prefixo Fatura De?  " ,"mv_ch9","C",03                     ,0,1,"G","",""   ,""   ,"N","mv_par09")
PutSx1( cPerg, "10","Prefixo Fatura Até? " ,"Prefixo Fatura Até? " ,"Prefixo Fatura Até? " ,"mv_cha","C",03                     ,0,1,"G","",""   ,""   ,"N","mv_par10")
PutSx1( cPerg, "11","No. Fatura De?      " ,"No. Fatura De?      " ,"No. Fatura De?      " ,"mv_chb","C",TamSX3('E1_NUM')[1]    ,0,1,"G","",""   ,"018","N","mv_par11")
PutSx1( cPerg, "12","No. Fatura Até?     " ,"No. Fatura Até?     " ,"No. Fatura Até?     " ,"mv_chc","C",TamSX3('E1_NUM')[1]    ,0,1,"G","",""   ,"018","N","mv_par12")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

//-- Carrega as Perguntas do Profile
Pergunte(cPerg,.F.)

RestArea(aArea)

Return Nil	
