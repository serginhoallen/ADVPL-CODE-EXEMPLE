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
#DEFINE IT_ADOCTOS   19 //-- ARRAY contendo os documentos da fatura
#DEFINE IT_CMSGCOB   20 //-- Mensagem de cobrança da fatura
#DEFINE IT_NRECSE1   21 //-- RECNO do SE1
#DEFINE IT_CIDEDEP   22 //-- Identificação de depósito
#DEFINE IT_NMOEDA    23 //-- Moeda                      
#DEFINE IT_KDT6FAT   24 //-- Chave DT6 para localizar a Nf
#DEFINE IT_TIPOCLI   25 //-- Tipo do cliente
#DEFINE IT_CONTABAN  26 //-- Conta Bancária
#DEFINE IT_NVALBRU1  27 // 10/08/21 - MESG => Acumular o valor dos Doctos do DT6
#DEFINE IT_NTOTIMP   28 // 10/08/21 - MESG => Acumular o valor dos Impostos' do DT6
#DEFINE IT_NDESDT6   29 // 10/08/21 - MESG => Acumular o valor dos Descontos' do DT6

#DEFINE CRLF Chr(13)+Chr(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMBR005 ³ Autor ³ Richard Anderson      ³ Data ³31.07.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissão da Fatura a Receber (Gráfico)             			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                              
±±³Sintaxe   ³ AMBR005                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR005()

Local cPerg := "AMBR005"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            	// Filial Débito de	                 ³
//³ mv_par02            	// Filial Débito Até  	         	 ³
//³ mv_par03            	// CNPJ de                           ³
//³ mv_par04            	// CNPJ Até           		         ³
//³ mv_par05            	// Data Emissão de  			     ³
//³ mv_par06            	// Data Emissão Até     	         ³
//³ mv_par07            	// Não Impressas / Já Impressas      ³
//³ mv_par08            	// Visualizar Antes Sim/Não          ³
//³ mv_par09            	// Prefixo Fatura De                 ³
//³ mv_par10            	// Prefixo Fatura Até                ³
//³ mv_par11            	// No. Fatura De                     ³
//³ mv_par12            	// No. Fatura Até                    ³
//³ mv_par13            	// Dados de Nf's Cliente             ³
//³ mv_par14            	// Imprime Vr.Liquido apenas         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1( cPerg )
If (IsInCallStack("TMSA850") .Or. IsInCallStack("TMSA491")) .And. Pergunte( cPerg/*cPergunta*/, .T. /*lAsk*/,/*cTitle*/,/*lOnlyView*/,/*oDlg*/,.F./*lUseProf*/,/*aPerg*/,/*lBreakLine*/,/*lHasHelp*/)
   Processa( { | lEnd | MontaRel( @lEnd ) }, "Emitindo Faturas, Aguarde...",, .T. )
ElseIf !(IsInCallStack("TMSA850") .Or. IsInCallStack("TMSA491")) .And. Pergunte( cPerg, .T. )
   Processa( { | lEnd | MontaRel( @lEnd ) }, "Emitindo Faturas, Aguarde...",, .T. )
EndIf


Return	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaRel ³ Autor ³ Richard Anderson      ³ Data ³ 31.07.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissão de faturas à receber                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBR005                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaRel( lEnd ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aAreaAtu  := GetArea(), nI, nPosFat
Local   cTipFat   := Padr(GetMv('MV_TIPFAT' ,,''),Len(SE1->E1_TIPO))
Local   cChave    := ''
Local   cKDT6FAT  := ''
Local   cEmissao  := '' 
Local   cAliasQry := GetNextAlias()
Local   cNumFat   := ''
Local   aDoctos   := {}
Local   nQtdDoc   := 0
Local   cFilOri   := ''
Local   nValBru   := 0
Local	nValbru1  := 0			// 10/08/21 - MESG => Acumular o valor dos Doctos do DT6
Local   nValDes   := 0
Local   nValLiq   := 0
Local   nTotImp	  := 0			// 10/08/21 - MESG => Acumular o valor dos Impostos do DT6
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
Local   nTamExt   := 72
Local   nQtDocFt  := GetMv('ES_QTDOCFT',,0) //-- Qtde. máxima de documentos por fatura
Local   cNomeCom  := AllTrim(SM0->M0_NOMECOM)
Local   cCidCob   := ''
Local   nRecSE1   := 0
Local   nRecSA1   := 0
Local   aDoctosFat:= {}
Local   cMens1    := GetMv('ES_MSG1FAT',,'')
Local   cMens2    := GetMv('ES_MSG2FAT',,'')
Local   cMensDep  := ''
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
Local	cConta	  := ""
Local	cFlcod	  := ""

Private nLin      := 0

oFont1 := TFont():New("Arial"      ,,08,,.F.)
oFont2 := TFont():New("Arial"      ,,13,,.T.)
oFont3 := TFont():New("Arial"      ,,08,,.T.,,,,,,.T.)
oFontD := TFont():New("Courier New",,10,,.T.)

oPrint := TMSPrinter():New( "Faturas a Receber" )

//-- Mostra janela de configuração de impressão
oPrint:Setup()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta Arquivo de Trabalho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT E1_FILORIG, E1_CLIENTE, E1_LOJA    , E1_EMISSAO, E1_VENCTO , E1_VALOR , E1_PREFIXO, E1_NUM    , E1_PARCELA ," +Chr(13)+Chr(10)
cQuery += "        E1_TIPO   , E1_DECRESC, A1_NOME    , A1_TIPO	  ,	A1_END    , A1_BAIRRO , A1_TEL   , A1_CEP    , A1_MUN    , A1_EST     ," + Chr(13)+Chr(10)
cQuery += "        A1_CGC    , A1_ENDCOB , A1_BAIRROC , A1_MUNC   , A1_CEPC   , A1_ESTC  , A1_INSCR  , DT6_FILDOC, DT6_DOC    ," + Chr(13)+Chr(10)
cQuery += "        DT6_SERIE , DT6_VALFAT, SE1.R_E_C_N_O_ SE1RECNO, E1_MOEDA  , E1_SALDO, E1_CONTA , DT6_DECRES, SA1.R_E_C_N_O_ SA1RECNO," + Chr(13)+Chr(10)
cQuery += "        E1_ISS    , E1_VLCRUZ , DT6_MOEDA  , E1_TXMOEDA, DT6_VALIMP, DT6_VALTOT" + CRLF
cQuery += "   FROM " + CRLF
cQuery += RetSqlName("SE1")+" SE1, " + CRLF
cQuery += RetSqlName("SA1")+" SA1, " + CRLF
cQuery += RetSqlName("DT6")+" DT6  " + CRLF
cQuery += "  WHERE SE1.E1_FILDEB  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'" + CRLF
cQuery += "    AND SE1.E1_PREFIXO BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'" + CRLF
cQuery += "    AND SE1.E1_NUM     BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'" + CRLF
cQuery += "    AND SE1.E1_TIPO    = '"+cTipFat+"'" + CRLF
cQuery += "    AND SE1.E1_EMISSAO BETWEEN '"+Dtos(mv_par05)+"' AND '"+Dtos(mv_par06)+"'" + CRLF
cQuery += "    AND SE1.E1_SALDO  <> 0" + CRLF
If mv_par07 == 1 //-- Faturas não impressas
	cQuery += " AND SE1.E1_SITFAT  = '1'" + CRLF
ElseIf mv_par07 == 2 //-- Faturas impressas
	cQuery += " AND SE1.E1_SITFAT  = '2'" + CRLF
EndIf
cQuery += "    AND SA1.A1_FILIAL  = '"+xFilial('SA1')+"'" + CRLF
cQuery += "    AND SA1.A1_COD     = E1_CLIENTE" + CRLF
cQuery += "    AND SA1.A1_LOJA    = E1_LOJA   " + CRLF
cQuery += "    AND SA1.A1_CGC     BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'" + CRLF
cQuery += "    AND SA1.D_E_L_E_T_ = ' '" + CRLF
cQuery += "    AND DT6.DT6_FILIAL = '"+xFilial('DT6')+"'" + CRLF
cQuery += "    AND DT6.DT6_PREFIX = E1_PREFIXO" + CRLF
cQuery += "    AND DT6.DT6_NUM    = E1_NUM    " + CRLF
cQuery += "    AND DT6.DT6_TIPO   = E1_TIPO   "  + CRLF
cQuery += "    AND DT6.DT6_SERVIC <> ' '" + CRLF
cQuery += "    AND DT6.D_E_L_E_T_  = ' '" + CRLF
cQuery += "  ORDER BY E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA "+CRLF
cFlcod	:=	xFilial("SE1")
MEMOWRITE("\QUERY\TMS\FAT_TMSA850_"+REPLACE(cUserName,".","")+"_"+cFlcod+"_"+DTOS(dDatabase)+"_"+substr(time(),1,2)+substr(time(),4,2)+".sql",cQuery)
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
TcSetField(cAliasQry,'DT6_VALFAT','N',TamSX3('DT6_VALFAT')[1],TamSX3('DT6_VALFAT')[2])
TcSetField(cAliasQry,'DT6_DECRES','N',TamSX3('DT6_DECRES')[1],TamSX3('DT6_DECRES')[2])
TcSetField(cAliasQry,'DT6_MOEDA' ,'N',TamSX3('DT6_MOEDA' )[1],TamSX3('DT6_MOEDA' )[2])

While (cAliasQry)->(!Eof())

	IncProc()
	
	If Interrupcao(@lEnd)
		Exit
	EndIf
	 
	SE1->(dbGoTo((cAliasQry)->SE1RECNO))
	cTipoCli := Posicione('SA1',1,xFilial('SA1')+(cAliasQry)->(E1_CLIENTE+E1_LOJA),"A1_TIPO")
	cChave   := (cAliasQry)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
	cKDT6FAT := (cAliasQry)->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_TIPO)
	aDoctos  := {}
	nQtdDoc  := 0
	cNumFat  := (cAliasQry)->E1_NUM
	cFilOri  := (cAliasQry)->E1_FILORIG
	dEmissao := (cAliasQry)->E1_EMISSAO
	nValBru1 := 0
	nTotImp  := 0
	nValBru  := Iif( (cAliasQry)->E1_VLCRUZ > 0 .And. cTipoCli <> 'X',(cAliasQry)->E1_VLCRUZ,(cAliasQry)->E1_VALOR)
	IF Mv_par17 == 1
	
		nValDes  := (cAliasQry)->E1_DECRESC + SumAbatRec( (cAliasQry)->E1_PREFIXO, (cAliasQry)->E1_NUM, ;
				(cAliasQry)->E1_PARCELA, (cAliasQry)->E1_MOEDA, "V" )
	Else
	
		nValDes  := SumAbatRec( (cAliasQry)->E1_PREFIXO, (cAliasQry)->E1_NUM,(cAliasQry)->E1_PARCELA, (cAliasQry)->E1_MOEDA, "V" )
	
	EndIf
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
	cConta   := (cAliasQry)->E1_CONTA
	
	While (cAliasQry)->(!Eof()) .And. (cAliasQry)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA) == cChave

		nQtdDoc 	+= 1
		nDecres 	+= (cAliasQry)->DT6_DECRES
		Aadd(aDoctos,{ (cAliasQry)->DT6_FILDOC, (cAliasQry)->DT6_DOC, (cAliasQry)->DT6_SERIE, Iif(cTipoCli == 'X',(cAliasQry)->DT6_VALFAT,Round(NoRound(xMoeda((cAliasQry)->DT6_VALFAT,(cAliasQry)->DT6_MOEDA,1,,3,(cAliasQry)->E1_TXMOEDA),3),2)) })
		
		//------------------------------------------------------------------//
		// 10/08/21 - MESG => Acumular o valor dos Doctos e Impostos do DT6 //
		//------------------------------------------------------------------//
		nValBru1	+= (cAliasQry)->DT6_VALTOT	
		nTotImp		+= (cAliasQry)->DT6_VALIMP	
		
		(cAliasQry)->(dbSkip())
		
 	EndDo
 	
	If nValBru <> nValBru1 
	
		nValBru		:= nValbru1

	Endif

	IF mv_par17 == 1
	
		nValLiq  	:= nValLiq - nDecres
		
	Endif
	IF mv_par18 == 1
	
		nValLiq  	:= nValLiq - nTotImp
		
	Endif	
	
//	Aadd(aFaturas,Array(26))    				// 10/08/21 - MESG => Acumular o valor dos Doctos e dos Impostos do DT6
	Aadd(aFaturas,Array(29))  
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
	aFaturas[nPosFat,IT_ADOCTOS]  := AClone(aDoctos)
	aFaturas[nPosFat,IT_CMSGCOB]  := cMensCob
	aFaturas[nPosFat,IT_NRECSE1]  := nRecSE1
	aFaturas[nPosFat,IT_NMOEDA ]  := nMoeda  
	aFaturas[nPosFat,IT_KDT6FAT]  := cKDT6FAT
	aFaturas[nPosFat,IT_TIPOCLI]  := cTipoCli
	aFaturas[nPosFat,IT_CONTABAN] := cConta
	aFaturas[nPosFat,IT_NVALBRU1] := nValbru1
	aFaturas[nPosFat,IT_NTOTIMP]  := nTotImp
	aFaturas[nPosFat,IT_NDESDT6]  := nTotImp
	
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

//aFaturas := ASort(aFaturas,,,{ | x, y | x[IT_CNOMCLI] < y[IT_CNOMCLI] })
aFaturas := ASort(aFaturas,,,{ | x, y | x[IT_CNUMFAT] < y[IT_CNUMFAT] })
nCntFat  := Int(Len(aFaturas) / 2)

//-- Quando imprime dados das Notas do Cliente, imprime apenas 1 fatura por página
If mv_par13 == 1 
	nFatPag := 1
EndIf

For nI := 1 To Len(aFaturas)

 	If nQtdFat == 1 
		//-- Inicia Página
		oPrint:StartPage()
		nLin := 0
		/*
		If nI >= 2
			nI -= nCntFat
		EndIf
		*/
	ElseIf nQtdFat == nFatPag
		nLin := 1700
		/*
		nI   += (nCntFat - 1)
		If nI >= Len(aFaturas)
			nI := Len(aFaturas)
		EndIf			
		*/
	EndIf			
	
	//-- Devido ao controle de separacao das faturas, pode ocorrer de alguma já ter sido impressa
	If Ascan(aFatImp,aFaturas[nI,IT_CNUMFAT]) == 0
		Aadd(aFatImp ,aFaturas[nI,IT_CNUMFAT])
		//-- Imprime folha de rosto
		ImpRosto(oPrint,oFont1,oFont2,oFont3,cNomeCom, Iif(aFaturas[nI,IT_TIPOCLI]=='X',aFaturas[nI,IT_NMOEDA],1),aFaturas[nI,IT_NTOTIMP])
		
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
	
		//-- Relação de conhecimentos
		aDoctos := AClone(aFaturas[nI,IT_ADOCTOS])
		If Len(aDoctos) > nQtDocFt
			oPrint:Say( nLin+0410, 0050, 'VIDE RELAÇÃO EM ANEXO', oFontD )
			If aFaturas[nI,IT_NDECRES] > 0
				oPrint:Say( nLin+0440, 0037, 'Descontos ->', oFontD )
				oPrint:Say( nLin+0440, 0350, Transform(aFaturas[nI,IT_NDECRES],'@E 999,999,999.99'), oFontD )
			EndIf					
			Aadd(aDoctosFat,{ aFaturas[nI,IT_NRECSE1], aDoctos })
		Else
			li := nLin+410
			For nCnt := 1 To Len(aDoctos)
				oPrint:Say( li, 0015, aDoctos[nCnt,1]+'-'+aDoctos[nCnt,2], oFontD )
				oPrint:Say( li, 0350, Transform(aDoctos[nCnt,4],'@E 999,999,999.99'), oFontD )
				li += 30
			Next nCnt
			If aFaturas[nI,IT_NDECRES] > 0
				li += 30
				oPrint:Say( li, 0040, 'Descontos ->', oFontD )
				oPrint:Say( li, 0330, Transform(aFaturas[nI,IT_NDECRES],'@E 999,999,999.99'), oFontD )
			EndIf					
		EndIf
		
		//-- Dados do documento
		oPrint:Say( nLin+0520, 0880, StrZero(aFaturas[nI,IT_NQTDDOC],4) , oFontD )
		
		//-- Se a opção de imprimir apenas Valor Liquido, subtrai o desconto do Valor Bruto.
		If mv_par14 == 1 //-- Sim
			oPrint:Say( nLin+0520, 1090, Transform(aFaturas[nI,IT_NVALBRU]- aFaturas[nI,IT_NVALDES],PesqPict('SE1','E1_VALOR'  )), oFontD )
			oPrint:Say( nLin+0520, 1520, Transform(aFaturas[nI,IT_NDECRES],PesqPict('SE1','E1_DECRESC')), oFontD )
			oPrint:Say( nLin+0520, 1870, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )
		ElseIf mv_par14 == 2  //-- Não
			oPrint:Say( nLin+0520, 1090, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
			oPrint:Say( nLin+0520, 1520, Transform(aFaturas[nI,IT_NVALDES]+aFaturas[nI,IT_NDECRES],PesqPict('SE1','E1_DECRESC')), oFontD )
			oPrint:Say( nLin+0520, 1870, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )
		ElseIf mv_par14 == 3  //-- Apenas Bruto
			oPrint:Say( nLin+0520, 1090, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
			oPrint:Say( nLin+0520, 1520, Transform(aFaturas[nI,IT_NDECRES],PesqPict('SE1','E1_DECRESC')), oFontD )
			oPrint:Say( nLin+0520, 1870, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
		EndIf

		//-- Quando imprime os detalhes da NF, lista o número da NF-e gerada para a Fatura.		
		If mv_par13 == 1
			//-- Dados da duplicata
			oPrint:Say( nLin+0708, 0860, aFaturas[nI,IT_CNUMFAT]      , oFontD )
			If mv_par14 == 3  //-- Apenas Bruto
				oPrint:Say( nLin+0738, 1090, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
			Else
				oPrint:Say( nLin+0738, 1090, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )
			EndIf
			oPrint:Say( nLin+0738, 1700, Dtoc(aFaturas[nI,IT_DVENCTO]), oFontD )
			
			DT6->(DbSetOrder(10)) //--DT6_FILIAL+DT6_CLIDEV+DT6_LOJDEV+DT6_PREFIX+DT6_NUM+DT6_TIPO
			DT6->(MsSeek(xFilial("DT6")+ aFaturas[nI,IT_KDT6FAT]))
			Do While DT6->(!Eof()) .And. xFilial("DT6") + aFaturas[nI,IT_KDT6FAT] == DT6->(DT6_FILIAL+DT6_CLIDEV+DT6_LOJDEV+DT6_PREFIX+DT6_NUM+DT6_TIPO)
				If Empty(DT6->DT6_SERVIC)
					oPrint:Say( nLin+0758, 0780, "(Nf-e "+AllTrim(DT6->DT6_DOC)+"/"+AllTrim(DT6->DT6_SERIE)+")"     , oFontD )
				EndIf

				DT6->(DbSkip())
			EndDo
		Else
			//-- Dados da duplicata
			oPrint:Say( nLin+0738, 0880, aFaturas[nI,IT_CNUMFAT]      , oFontD )
			If mv_par14 == 3  //-- Apenas Bruto
				oPrint:Say( nLin+0738, 1090, Transform(aFaturas[nI,IT_NVALBRU],PesqPict('SE1','E1_VALOR'  )), oFontD )
			Else
				oPrint:Say( nLin+0738, 1090, Transform(aFaturas[nI,IT_NVALLIQ],PesqPict('SE1','E1_VALOR'  )), oFontD )
			EndIf
			oPrint:Say( nLin+0738, 1700, Dtoc(aFaturas[nI,IT_DVENCTO]), oFontD )
		EndIf		
		//-- Informações para cobrança
		oPrint:Say( nLin+0840, 0710, aFaturas[nI,IT_CMSGCOB]  , oFontD )
	
		//-- Informações para depósito
		If mv_par15 == 1 
			If aFaturas[nI,IT_CONTABAN] != "89700    E" //Tratamento para Evonik não imprimir dados de depósito.
				cMensDep  := GetMv('ES_MSGIDEP',,'') //Bradesco
			EndIf
		ElseIf mv_par15 == 2 
			cMensDep  := GetMv('ES_MSGIDE2',,'') //Santander
		EndIf
		                                                          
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
			If mv_par14 == 3  //-- Apenas Bruto
				cExtenso := Extenso(aFaturas[nI,IT_NVALBRU])
			Else
				cExtenso := Extenso(aFaturas[nI,IT_NVALLIQ])
			EndIf			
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
		
		//-- Atualiza SE1
		If mv_par07 == 1 //-- Faturas não impressas
			RecLock('SE1',.F.)
			SE1->E1_SITFAT := '2' //-- Fatura Impressa
			MsUnLock()
		EndIf
	EndIf      
	
	if !Empty(MV_PAR16)
		nLin := 1600
		oPrint:Line( nLin, 0010,nLin, 2330 ) 
		nLin+= 25
		oPrint:Say( nLin, 0015, "Infomação Adicional: " + AllTrim(MV_PAR16), oFontD )
		nLin+= 55
		oPrint:Line( nLin, 0010,nLin, 2330 )
	EndIf 
	
	//-- Lista as Notas Fiscais da Fatura
	If mv_par13 == 1 
		nLin := 1800
		oPrint:Line( nLin, 0010,nLin, 2330 ) 
		nLin+= 25
		oPrint:Say( nLin, 0015, "Notas Fiscais Referentes à Fatura", oFontD )
		nLin+= 55
		oPrint:Line( nLin, 0010,nLin, 2330 ) 
		nLin+= 40
		nCol := 0010
		For nCnt := 1 To Len(aDoctos)
			
			DTC->(DbSetOrder(3)) //-- DTC_FILIAL+DTC_FILDOC+DTC_DOC+DTC_SERIE+DTC_SERVIC+DTC_CODPRO			
			DTC->(MsSeek(xFilial("DTC")+aDoctos[nCnt][1]+aDoctos[nCnt][2]+aDoctos[nCnt][3]))
			Do While DTC->(!Eof()) .And. DTC->(DTC_FILIAL+DTC_FILDOC+DTC_DOC+DTC_SERIE) == xFilial("DTC")+aDoctos[nCnt][1]+aDoctos[nCnt][2]+aDoctos[nCnt][3]
			
				oPrint:Say( nLin, nCol, iif(!Empty(DTC->DTC_ZZROMA)," Rom: " + AllTrim(DTC->DTC_ZZROMA) + " | ","") + AllTrim(DTC->DTC_NUMNFC)+"-"+AllTrim(DTC->DTC_SERNFC), oFontD )
				nCol += 550 //280
				If nCol > 2000
					nLin += 30
					nCol := 10
				EndIf 
				DTC->(DbSkip())
			EndDo
		Next nCnt
	EndIf
	
	nQtdFat += 1	
	//-- Verifica quantidade de faturas por página
	If nQtdFat > nFatPag .Or. nFatPag == 1
		//-- Finaliza Página
		oPrint:EndPage() 
		nQtdFat := 1
	EndIf		
	
Next nI

If nQtdFat > 1
	//-- Finaliza Página
	oPrint:EndPage() 
EndIf

(cAliasQry)->(dbCloseArea())
RestArea(aAreaAtu)

If !lEnd 
	If mv_par08 == 1 //-- Visualizar
		oPrint:Preview()
	Else		
		oPrint:Print()
	EndIf		
EndIf 

If !Empty(aDoctosFat)
	//-- Imprime relacao de documentos faturados	que couberam na fatura
	U_AMBR010(aDoctosFat)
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
±±³ Uso      ³ AMBR005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpRosto(oPrint,oFont1,oFont2,oFont3,cNomeCom,nMoeda,nTotImp)

Local cStartPath := GetSrvProfString("Startpath","")
Local cLogoFat   := cStartPath + "logoCte" + Substr(cFilAnt,1,2) + ".bmp" //Insira o caminho do Logo da empresa logada, na variavel cLogoTp. 
Local oBrush     := TBrush():New( , CLR_HGRAY )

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

oPrint:Say( nLin+0340, 0180, 'Relação de Conhecimentos', oFont1 )
oPrint:Say( nLin+0380, 0040, 'Número'                  , oFont1 )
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

//-- Qtde.CTRC, Valor bruto, Valor DeFsconto, Valor Líquido
oPrint:Box( nLin+0430, 0710, nLin+0470, 1132 )
oPrint:Box( nLin+0430, 1132, nLin+0470, 1554 )
oPrint:Box( nLin+0430, 1554, nLin+0470, 1976 )
oPrint:Box( nLin+0430, 1976, nLin+0470, 2330 )

oPrint:Box( nLin+0470, 0710, nLin+0580, 1132 )
oPrint:Box( nLin+0470, 1132, nLin+0580, 1554 )
oPrint:Box( nLin+0470, 1554, nLin+0580, 1976 )
oPrint:Box( nLin+0470, 1976, nLin+0580, 2330 )                                                                       

oPrint:Say( nLin+0440, 0780, 'Qtde.Conhecimentos'      , oFont1 )
oPrint:Say( nLin+0440, 1242, 'Valor Bruto '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))          , oFont1 )
oPrint:Say( nLin+0440, 1680, 'Valor Desconto'          , oFont1 )
oPrint:Say( nLin+0440, 2086, 'Valor Líquido '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))        , oFont1 )

//-- Fatura Duplicata
oPrint:Box( nLin+0610, 0710, nLin+0650, 1976 )
oPrint:Box( nLin+0650, 0710, nLin+0690, 1132 )
oPrint:Box( nLin+0650, 1132, nLin+0690, 1554 )
oPrint:Box( nLin+0650, 1554, nLin+0690, 1976 )

oPrint:FillRect( {nLin+0690, 1132, nLin+0800, 1976}, oBrush )
oPrint:Box( nLin+0690, 0710, nLin+0800, 1132 )
oPrint:Box( nLin+0690, 1132, nLin+0800, 1554 )
oPrint:Box( nLin+0690, 1554, nLin+0800, 1976 )

oPrint:Box( nLin+0610, 1996, nLin+0900, 2330 )

oPrint:Say( nLin+0618, 1250, 'Fatura Duplicata'        , oFont1 )
oPrint:Say( nLin+0658, 0880, 'Número'                  , oFont1 )
oPrint:Say( nLin+0658, 1300, 'Valor '+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1))                , oFont1 )
oPrint:Say( nLin+0658, 1700, 'Vencimento'              , oFont1 )
oPrint:Say( nLin+0720, 2070, 'FATURA'                  , oFont2 )

If MV_PAR19 == 1

	oPrint:Say( nLin+0800, 0720, 'Total de Impostos.:'+SuperGetMv("MV_SIMB"+StrZero(nMoeda,1)) +' '+ Transform(nTotImp,'@E 999,999,999.99'), oFont1 )//, oFont3 )

ENDIF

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

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³ Richard Anderson   ³ Data ³ 02/07/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³AMBR005                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

Local aArea := GetArea()

PutSx1( cPerg, "01","Filial Débito de?   " ,"Filial Débito de?   " ,"Filial Débito de?   " ,"mv_ch1","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par01")
PutSx1( cPerg, "02","Filial Débito Até?  " ,"Filial Débito Até?  " ,"Filial Débito Até?  " ,"mv_ch2","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB","033","N","mv_par02")
PutSx1( cPerg, "03","CNPJ de?            " ,"CNPJ de?            " ,"CNPJ de?            " ,"mv_ch3","C",14                     ,0,0,"G","","DE4",""   ,"N","mv_par03")
PutSx1( cPerg, "04","CNPJ Até?           " ,"CNPJ Até?           " ,"CNPJ Até?           " ,"mv_ch4","C",14                     ,0,0,"G","","DE4",""   ,"N","mv_par04")
PutSx1( cPerg, "05","Data Emissão de?    " ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch5","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par05")
PutSx1( cPerg, "06","Data Emissão Até?   " ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch6","D",08                     ,0,0,"G","",""   ,""   ,"N","mv_par06")
PutSx1( cPerg, "07","Emitir Faturas?     " ,"Emitir Faturas?     " ,"Emitir Faturas?     " ,"mv_ch7","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par07","Não Impressas","","","","Já Impressas","","","Ambos")
PutSx1( cPerg, "08","Visualizar Antes?   " ,"Visualizar Antes?   " ,"Visualizar Antes?   " ,"mv_ch8","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par08","Sim"          ,"","","","Não"         )
PutSx1( cPerg, "09","Prefixo Fatura De?  " ,"Prefixo Fatura De?  " ,"Prefixo Fatura De?  " ,"mv_ch9","C",03                     ,0,1,"G","",""   ,""   ,"N","mv_par09")
PutSx1( cPerg, "10","Prefixo Fatura Até? " ,"Prefixo Fatura Até? " ,"Prefixo Fatura Até? " ,"mv_cha","C",03                     ,0,1,"G","",""   ,""   ,"N","mv_par10")
PutSx1( cPerg, "11","No. Fatura De?      " ,"No. Fatura De?      " ,"No. Fatura De?      " ,"mv_chb","C",TamSX3('E1_NUM')[1]    ,0,1,"G","",""   ,"018","N","mv_par11")
PutSx1( cPerg, "12","No. Fatura Até?     " ,"No. Fatura Até?     " ,"No. Fatura Até?     " ,"mv_chc","C",TamSX3('E1_NUM')[1]    ,0,1,"G","",""   ,"018","N","mv_par12")
PutSx1( cPerg, "13","Dados Nf?           " ,"Dados Nf?           " ,"Dados Nf?           " ,"mv_chd","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par13","Sim","","","","Não")
PutSx1( cPerg, "14","Somente Vr.Liquido? " ,"Somente Vr.Liquido? " ,"Somente Vr.Liquido? " ,"mv_che","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par14","Sim","","","","Não","","","Vlr.Bruto","","","","Bruto/Imposto")
PutSx1( cPerg, "15","Info. Bancária? 	  " ,"Info. Bancária?	  " ,"Info. Bancária? 	  " ,"mv_chf","N",01                     ,0,1,"C","",""   ,""   ,"N","mv_par15","Bradesco","","","","Santander","","","")
PutSx1( cPerg, "16","Info. Adicionais?   " ,"Info. Adicionais?   " ,"Info. Adicionais?   " ,"mv_chg","C",99						 	  ,0,0,"G","",""   ,""   ,"N","mv_par16")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

//-- Carrega as Perguntas do Profile
Pergunte(cPerg,.F.)

//-- Preenche o SX1 com o Conteudo do Profile, exceto a pergunta sobre o ID do Custo, que recebera o ID do uçtimo processamento.
If (IsInCallStack("TMSA850") .Or. IsInCallStack("TMSA491"))
	mv_par01 := SE1->E1_FILDEB
	mv_par02 := SE1->E1_FILDEB
	mv_par03 := Space(Len(SA1->A1_CGC))
	mv_par04 := Replicate("z",Len(SA1->A1_CGC))
	mv_par05 := SE1->E1_EMISSAO
	mv_par06 := SE1->E1_EMISSAO 
	mv_par07 := 3
	mv_par08 := 1
	mv_par09 := SE1->E1_PREFIXO
	mv_par10 := SE1->E1_PREFIXO
	mv_par11 := SE1->E1_NUM
	mv_par12 := SE1->E1_NUM

	SX1->(DbSetOrder(1))
	SX1->( MsSeek( PadR(cPerg,Len(SX1->X1_GRUPO)) ))
	Do While SX1->(!Eof()) .And. SX1->X1_GRUPO == PadR(cPerg,Len(SX1->X1_GRUPO))
	
		Reclock("SX1",.F.) 
		
	   //-- Pergunta Tipo Caractere
		If Type("mv_par"+SX1->X1_ORDEM) == "C"
			SX1->X1_CNT01 := &("mv_par"+SX1->X1_ORDEM)
	
	   //-- Pergunta ComboBox
		ElseIf AllTrim(SX1->X1_GSC) == "C" .And. Type("mv_par"+SX1->X1_ORDEM) == "N"
			SX1->X1_PRESEL := &("mv_par"+SX1->X1_ORDEM)
	
	   //-- Pergunta Tipo Numerico
		ElseIf Type("mv_par"+SX1->X1_ORDEM) == "N"
			SX1->X1_CNT01 := Str(&("mv_par"+SX1->X1_ORDEM),SX1->X1_TAMANHO,SX1->X1_DECIMAL)
	
	   //-- Pergunta Tipo Data
		ElseIf Type("mv_par"+SX1->X1_ORDEM) == "D"
			SX1->X1_CNT01 := DtoS(&("mv_par"+SX1->X1_ORDEM))
	
		EndIf
		SX1->( MsUnlock() )
	
		SX1->( DbSkip() )
	EndDo
EndIf

RestArea(aArea)
Return NIL


RestArea(aArea)

Return Nil	
