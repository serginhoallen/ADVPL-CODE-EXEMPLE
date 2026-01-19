0001  #INCLUDE "finr650.CH"
0002  #Include "PROTHEUS.CH"
0003  /*/
0004  ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
0005  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0006  ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
0007  ±±³Fun‡…o    ³ FinR650  ³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 17/06/94 ³±±
0008  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
0009  ±±³Descri‡…o ³ Impress„o do Retorno da Comunica‡„o Banc ria               ³±±
0010  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0011  ±±³Sintaxe   ³ FinR650()                                                  ³±±
0012  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0013  ±±³ Uso      ³ Generico                                                   ³±±
0014  ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
0015  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0016  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
0017  /*/
0018  Function FinR650()
0019  Local wnrel
0020  Local cString
0021  Local lOk := .t.
0022  Local cDesc1  := STR0001  //"Este programa tem como objetivo imprimir o arquivo"
0023  Local cDesc2  := STR0002  //"Retorno da Comunica‡„o Banc ria, conforme layout, "
0024  Local cDesc3  := STR0003  //"previamente configurado."
0025  LOCAL tamanho := "G"
0026  
0027  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0028  //³ Define Variaveis ³
0029  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0030  PRIVATE Titulo := OemToAnsi(STR0004)  //"Impressao do Retorno da Comunicacao Bancaria"
0031  PRIVATE cabec1
0032  PRIVATE cabec2
0033  PRIVATE aReturn  := { OemToAnsi(STR0005), 1,OemToAnsi(STR0006), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
0034  PRIVATE cPerg    := "FIN650"   , nLastKey := 0
0035  PRIVATE nomeprog := "finr650"
0036  
0037  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0038  //³ Verifica as perguntas selecionadas ³
0039  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0040  pergunte(cPerg,.F.)
0041  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
0041  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0042  //³ Variaveis utilizadas para parametros                         ³
0043  //³ mv_par01            // Arquivo de Entrada                    ³
0044  //³ mv_par02            // Arquivo de Configura‡„o               ³
0045  //³ mv_par03            // Codigo do Banco                       ³
0046  //³ mv_par04            // Codigo Agencia							     ³
0047  //³ mv_par05            // Codigo Conta			                 ³
0048  //³ mv_par06            // Codigo SubConta			              ³
0049  //³ mv_par07            // Receber / Pagar                       ³
0050  //³ mv_par08            // Modelo Cnab / Cnab2		              ³
0051  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0052  
0053  If mv_par07 == 1
0054  	cString := "SE1"
0055  Else
0056  	cString := "SE2"
0057  EndIf	
0058  
0059  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0060  //³ Envia controle para a funcao SETPRINT ³
0061  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0062  wnrel := "FINR650"            //Nome Default do relatorio em Disco
0063  aOrd  := {OemToAnsi(STR0007),OemToAnsi(STR0008),OemToAnsi(STR0009),; 			//"Por Numero"###"Por Natureza"###"Por Vencimento"
0064  			 OemToAnsi(STR0010),OemToAnsi(STR0011),OemToAnsi(STR0012),OemToAnsi(STR0013)}  //"Por Banco"###"Fornecedor"###"Por Emissao"###"Por Cod.Fornec."
0065  wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
0066  
0067  If nLastKey == 27
0068      Return
0069  End
0070  
0071  SetDefault(aReturn,cString)
0072  
0073  If nLastKey == 27
0074     Return
0075  Endif
0076  
0077  RptStatus({|lEnd| Fa650Imp(@lEnd,wnRel,cString)},Titulo)
0078  Return
0079  
0080  /*/
0081  ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
0082  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0083  ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
0084  ±±³Fun‡…o    ³ FA650Imp ³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 20/06/94 ³±±
0085  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
0086  ±±³Descri‡…o ³ Impress„o da Comunicacao Bancaria - Retorno                ³±±
0087  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0088  ±±³Sintaxe   ³ FA650Imp()                                                 ³±±
0089  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0090  ±±³ Uso      ³ FINR650                                                    ³±±
0091  ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
0092  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0093  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
0094  /*/
0095  Function FA650Imp(lEnd,wnRel,cString)
0096  
0097  Local cPosPrin,cPosJuro,cPosMult,cPosCC ,cPosTipo
0098  Local cPosNum ,cPosData,cPosDesp,cPosDesc,cPosAbat,cPosDtCC,cPosIof,cPosOcor 
0099  Local cPosNosso, cPosForne
0100  Local lPosNum  := .f. , lPosData := .f. , lPosAbat := .f.
0101  Local lPosDesp := .f. , lPosDesc := .f. , lPosMult := .f.
0102  Local lPosPrin := .f. , lPosJuro := .f. , lPosDtCC := .f.
0103  Local lPosOcor := .f. , lPosTipo := .f. , lPosIof  := .f.
0104  Local lPosCC   := .f. , lPosNosso:= .f. , lPosRej	:= .f.
0105  Local lPosForne:=.f.
0106  Local nLidos ,nLenNum  ,nLenData ,nLenDesp ,nLenDesc ,nLenAbat ,nLenDtCC
0107  Local nLenPrin ,nLenJuro ,nLenMult ,nLenOcor ,nLenTipo ,nLenIof  ,nLenCC, lLenNosso
0108  Local nLenRej := 0
0109  Local cArqConf ,cArqEnt  ,xBuffer  ,nTipo
0110  Local tamanho   := "G", lOcorr := .F.
0111  Local cDescr,cNumTit,cEspecie,dBaixa,dCred,cData,nTamArq,cNossoNum,cOcorr,cForne
0112  Local nJuros	:= 0
0113  Local nMulta	:= 0
0114  Local nValIof	:= 0
0115  Local nValCc	:= 0
0116  Local nDespes	:= 0
0117  Local nDescont	:= 0
0118  Local nAbatim	:= 0
0119  Local nValrec	:= 0
0120  Local nDespT:=nDescT:=nAbatT:=nValT:=nJurT:=nMulT:=nIOFT:=nCCT:=0
0121  Local nHdlBco  := 0
0122  Local nHdlConf := 0
0123  Local cTabela 	:= "17"
0124  Local aTabRej := {}
0125  Local lRej := .f.
0126  Local cCarteira
0127  Local nTamDet
0128  Local lHeader := .f.
0129  Local lTrailler:= .F.
0130  Local aTabela 	:= {}
0131  Local cChave650
0132  Local nPos := 0
0133  Local lAchouTit := .F.
0134  Local nValPadrao := 0
0135  Local aValores := {}
0136  LOCAL lF650Var := ExistBlock("F650VAR" ) 
0137  
0138  PRIVATE m_pag , cbtxt , cbcont , li 
0139  
0140  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0141  //³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
0142  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0143  cbtxt    := SPACE(10)
0144  cbcont   := 0
0145  li       := 80
0146  m_pag    := 1
0147  
0148  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0149  //³ Definicao dos cabecalhos                                     ³
0150  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0151  If mv_par07 == 1
0152  	cabec1  := OemToAnsi(STR0014)  //"no.Titulo  Esp Ocorrencia  Dt.Ocor.   Desp. Cobr  Vlr Desconto  Vlr Abatimento   Vlr Principal     Vlr Juros    Vlr Multa      Vlr IOF   Out Creditos  Dt.Cred. Nro Titulo Bco   Consistencia"
0153  Else
0154  	cabec1  := OemToAnsi(STR0024)  //"No.Titulo  Esp Ocorrencia  Dt.Ocor.   Desp. Cobr  Vlr Desconto  Vlr Abatimento   Vlr Principal     Vlr Juros    Vlr Multa      Nro Titulo Bco   Consistencia"
0155  EndIf
0156  cabec2  := ""
0157  nTipo:=Iif(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM"))
0158  
0159  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0160  //³ Busca tamanho do detalhe na configura‡„o do banco            ³
0161  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0162  dbSelectArea("SEE")
0163  If dbSeek(xFilial("SEE")+mv_par03+mv_par04+mv_par05+mv_par06)
0164     nTamDet:= Iif(Empty (SEE->EE_NRBYTES), 400, SEE->EE_NRBYTES)
0165  	ntamDet+= 2  // Ajusta tamanho do detalhe para leitura do CR (fim de linha)
0166  Else
0167  	Set Device To Screen
0168  	Set Printer To
0169  	Help(" ",1,"NOBCOCAD")
0170  	Return .F.
0171  Endif
0172  
0173  cTabela := Iif( Empty(SEE->EE_TABELA), "17" , SEE->EE_TABELA )
0174  
0175  dbSelectArea( "SX5" )
0176  If !SX5->( dbSeek( cFilial + cTabela ) )
0177  	Help(" ",1,"PAR150")
0178     Return .F.
0179  Endif
0180  While !SX5->(Eof()) .and. SX5->X5_TABELA == cTabela
0181  	AADD(aTabela,{Alltrim(X5Descri()),PadR(AllTrim(SX5->X5_CHAVE),3)})  // correcao da tabela de titulos (Pequim 18/08/00) 
0182  	SX5->(dbSkip( ))
0183  Enddo
0184  
0185  IF mv_par08 == 1
0186  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0187  	//³ Abre arquivo de configura‡„o ³
0188  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0189  	cArqConf:=mv_par02
0190  	IF !FILE(cArqConf)
0191  		Set Device To Screen
0192  		Set Printer To
0193  		Help(" ",1,"NOARQPAR")
0194  		Return .F.
0195  	Else
0196  		nHdlConf:=FOPEN(cArqConf,0+64)
0197  	End
0198  
0199  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0200  	//³ Lˆ arquivo de configura‡„o ³
0201  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0202  	nLidos :=0
0203  	FSEEK(nHdlConf,0,0)
0204  	nTamArq:=FSEEK(nHdlConf,0,2)
0205  	FSEEK(nHdlConf,0,0)
0206  
0207  	While nLidos <= nTamArq
0208  
0209  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0210  		//³ Verifica o tipo de qual registro foi lido ³
0211  		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0212  		xBuffer:=Space(85)
0213  		FREAD(nHdlConf,@xBuffer,85)
0214  
0215  		IF SubStr(xBuffer,1,1) == CHR(1)
0216  			nLidos+=85
0217  			Loop
0218  		EndIF
0219  		IF !lPosNum
0220  			cPosNum:=Substr(xBuffer,17,10)
0221  			nLenNum:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0222  			lPosNum:=.t.
0223  			nLidos+=85
0224  			Loop
0225  		EndIF
0226  		IF !lPosData
0227  			cPosData:=Substr(xBuffer,17,10)
0228  			nLenData:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0229  			lPosData:=.t.
0230  			nLidos+=85
0231  			Loop
0232  		EndIF
0233  		IF !lPosDesp
0234  			cPosDesp:=Substr(xBuffer,17,10)
0235  			nLenDesp:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0236  			lPosDesp:=.t.
0237  			nLidos+=85
0238  			Loop
0239  		EndIF
0240  		IF !lPosDesc
0241  			cPosDesc:=Substr(xBuffer,17,10)
0242  			nLenDesc:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0243  			lPosDesc:=.t.
0244  			nLidos+=85
0245  			Loop
0246  		EndIF
0247  		IF !lPosAbat
0248  			cPosAbat:=Substr(xBuffer,17,10)
0249  			nLenAbat:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0250  			lPosAbat:=.t.
0251  			nLidos+=85
0252  			Loop
0253  		EndIF
0254  		IF !lPosPrin
0255  			cPosPrin:=Substr(xBuffer,17,10)
0256  			nLenPrin:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0257  			lPosPrin:=.t.
0258  			nLidos+=85
0259  			Loop
0260  		EndIF
0261  		IF !lPosJuro
0262  			cPosJuro:=Substr(xBuffer,17,10)
0263  			nLenJuro:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0264  			lPosJuro:=.t.
0265  			nLidos+=85
0266  			Loop
0267  		EndIF
0268  		IF !lPosMult
0269  			cPosMult:=Substr(xBuffer,17,10)
0270  			nLenMult:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0271  			lPosMult:=.t.
0272  			nLidos+=85
0273  			Loop
0274  		EndIF
0275  		IF !lPosOcor
0276  			cPosOcor:=Substr(xBuffer,17,10)
0277  			nLenOcor:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0278  			lPosOcor:=.t.
0279  			nLidos+=85
0280  			Loop
0281  		EndIF
0282  		IF !lPosTipo
0283  			cPosTipo:=Substr(xBuffer,17,10)
0284  			nLenTipo:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0285  			lPosTipo:=.t.
0286  			nLidos+=85
0287  			Loop
0288  		EndIF
0289  	
0290  		If mv_par07 == 1						// Somente cart receber deve ler estes campos
0291  			IF !lPosIof
0292  				cPosIof:=Substr(xBuffer,17,10)
0293  				nLenIof:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0294  				lPosIof:=.t.
0295  				nLidos+=85
0296  				Loop
0297  			EndIF
0298  			IF !lPosCC
0299  				cPosCC:=Substr(xBuffer,17,10)
0300  				nLenCC:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0301  				lPosCC:=.t.
0302  				nLidos+=85
0303  				Loop
0304  			EndIF
0305  			IF !lPosDtCc
0306  				cPosDtCc:=Substr(xBuffer,17,10)
0307  				nLenDtCc:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0308  				lPosDtCc:=.t.
0309  				nLidos+=85
0310  				Loop
0311  			EndIF
0312  		EndIf	
0313  	
0314  		IF !lPosNosso
0315  			cPosNosso:=Substr(xBuffer,17,10)
0316  			nLenNosso:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0317  			lPosNosso:=.t.
0318  			nLidos+=85
0319  			Loop
0320  		EndIF
0321  		IF !lPosRej
0322  			cPosRej:=Substr(xBuffer,17,10)
0323  			nLenRej:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0324  			lPosRej:=.t.
0325  			nLidos+=85
0326  			Loop
0327  		EndIF
0328  		If mv_par07 == 2
0329  			IF !lPosForne
0330  	  	    	cPosForne := Substr(xBuffer,17,10)
0331  				nLenForne := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
0332  				lPosForne := .t.
0333  				nLidos += 85
0334  				Loop
0335  			EndIF
0336  		Endif
0337  		Exit
0338  	EndDo
0339  
0340  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0341  	//³ fecha arquivo de configuracao ³
0342  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0343  	Fclose(nHdlConf)
0344  Endif
0345  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0346  //³ Abre arquivo enviado pelo banco ³
0347  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0348  cArqEnt:=mv_par01
0349  IF !FILE(cArqEnt)
0350  	Set Device To Screen
0351  	Set Printer To
0352  	Help(" ",1,"NOARQENT")
0353  	Return .F.
0354  Else
0355  	nHdlBco:=FOPEN(cArqEnt,0+64)
0356  EndIF
0357  
0358  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0359  //³ Lˆ arquivo enviado pelo banco ³
0360  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0361  nLidos:=0
0362  FSEEK(nHdlBco,0,0)
0363  nTamArq:=FSEEK(nHdlBco,0,2)
0364  FSEEK(nHdlBco,0,0)
0365  
0366  SetRegua(nTamArq/nTamDet)
0367  
0368  While nTamArq-nLidos >= nTamDet
0369  	If mv_par08 == 1
0370  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0371  		//³ Tipo qual registro foi lido ³
0372  		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0373  		xBuffer:=Space(nTamDet)
0374  		FREAD(nHdlBco,@xBuffer,nTamDet)
0375  
0376  		IncRegua()
0377  
0378  		IF !lHeader
0379  			nLidos+=nTamDet
0380  			lHeader := .t.
0381  			Loop
0382  		EndIF
0383  
0384  		IF	SubStr(xBuffer,1,1) == "0" .or. SubStr(xBuffer,1,1) == "9" .or. ;
0385  			SubStr(xBuffer,1,1) == "7" .or. SubStr(xBuffer,1,1) == "8"
0386  			nLidos+=nTamDet
0387  			Loop
0388  		EndIF
0389  
0390  		If SubStr(xBuffer,1,1) == "1" .or. Substr(xBuffer,1,3) == "001"
0391  			nDespes :=0
0392  			nDescont:=0
0393  			nAbatim :=0
0394  			nValRec :=0
0395  			nJuros  :=0
0396  			nMulta  :=0
0397  			If mv_par07 == 1						// somente carteira receber
0398  				nValIof :=0
0399  				nValCc  :=0
0400  				dCred   :=ctod("  /  /  ")			
0401  			EndIf	
0402  			cData   :=""
0403  			dBaixa  :=ctod("  /  /  ")
0404  			cEspecie:="  "
0405  			cNossoNum:=Space(15)
0406  			cForne:= Space(8)
0407  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0408  			//³ Lˆ os valores do arquivo Retorno ³
0409  			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0410  			IF !Empty(cPosDesp)
0411  				nDespes:=Val(Substr(xBuffer,Int(Val(Substr(cPosDesp,1,3))),nLenDesp))/100
0412  			EndIF
0413  			IF !Empty(cPosDesc)
0414  				nDescont:=Val(Substr(xBuffer,Int(Val(Substr(cPosDesc,1,3))),nLenDesc))/100
0415  			EndIF
0416  			IF !Empty(cPosAbat)
0417  				nAbatim:=Val(Substr(xBuffer,Int(Val(Substr(cPosAbat,1,3))),nLenAbat))/100
0418  			EndIF
0419  			IF !Empty(cPosPrin)
0420  				nValRec :=Val(Substr(xBuffer,Int(Val(Substr(cPosPrin,1,3))),nLenPrin))/100
0421  			EndIF
0422  			IF !Empty(cPosJuro)
0423  				nJuros  :=Val(Substr(xBuffer,Int(Val(Substr(cPosJuro,1,3))),nLenJuro))/100
0424  			EndIF
0425  			IF !Empty(cPosMult)
0426  				nMulta  :=Val(Substr(xBuffer,Int(Val(Substr(cPosMult,1,3))),nLenMult))/100
0427  			EndIF
0428  			IF !Empty(cPosIof)
0429  				nValIof :=Val(Substr(xBuffer,Int(Val(Substr(cPosIof,1,3))),nLenIof))/100
0430  			EndIF
0431  			IF !Empty(cPosCc)
0432  				nValCc :=Val(Substr(xBuffer,Int(Val(Substr(cPosCc,1,3))),nLenCc))/100
0433  			EndIF
0434  			IF !Empty(cPosNosso)
0435  				cNossoNum :=Substr(xBuffer,Int(Val(Substr(cPosNosso,1,3))),nLenNosso)
0436  			EndIF
0437  			IF !Empty(cPosForne)
0438  				cForne  :=Substr(xBuffer,Int(Val(Substr(cPosForne,1,3))),nLenForne)
0439  			Endif
0440  
0441  			cDescr  := ""
0442  			cNumTit :=Substr(xBuffer,Int(Val(Substr(cPosNum, 1,3))),nLenNum )
0443  			cData   :=Substr(xBuffer,Int(Val(Substr(cPosData,1,3))),nLenData)
0444  			cData   := ChangDate(cData,SEE->EE_TIPODAT)
0445  			dBaixa  :=Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5),"ddmm"+Replicate("y",Len(Substr(cData,5))))
0446  			cTipo   :=Substr(xBuffer,Int(Val(Substr(cPosTipo, 1,3))),nLenTipo )
0447  			IF !Empty(cPosDtCc)
0448  				cData :=Substr(xBuffer,Int(Val(Substr(cPosDtCc,1,3))),nLenDtCc)
0449  				dCred :=Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
0450  			EndIF
0451  			If nLenOcor == 2
0452  				cOcorr  :=Substr(xBuffer,Int(Val(Substr(cPosOcor,1,3))),nLenOcor) + " "
0453  			Else
0454  				cOcorr  :=Substr(xBuffer,Int(Val(Substr(cPosOcor,1,3))),nLenOcor)
0455  			EndIf	
0456  			If nLenRej > 0
0457  				cRej		:= Substr(xBuffer,Int(Val(Substr(cPosRej,1,3))),nLenRej)
0458  			EndIf	
0459  
0460  			lOk := .T.
0461  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0462  			//³ o array aValores ir  permitir ³
0463  			//³ que qualquer exce‡„o ou neces-³
0464  			//³ sidade seja tratado no ponto  ³
0465  			//³ de entrada em PARAMIXB        ³
0466  			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0467  			// Estrutura de aValores
0468  			//	Numero do T¡tulo	- 01
0469  			//	data da Baixa		- 02
0470  			// Tipo do T¡tulo		- 03
0471  			// Nosso Numero		- 04
0472  			// Valor da Despesa	- 05
0473  			// Valor do Desconto	- 06
0474  			// Valor do Abatiment- 07
0475  			// Valor Recebido    - 08
0476  			// Juros					- 09
0477  			// Multa					- 10
0478  			// Valor do Credito	- 11
0479  			// Data Credito		- 12
0480  			// Ocorrencia			- 13
0481  			// Linha Inteira		- 14
0482  
0483  			aValores := ( { cNumTit, dBaixa, cTipo, cNossoNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nValCc, dCred, cOcorr, xBuffer })
0484  
0485  			If lF650Var
0486  				ExecBlock("F650VAR",.F.,.F.,{aValores})
0487  			Endif
0488  
0489  			If !Empty(cTipo)
0490  				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0491  				//³ Verifica especie do titulo    ³
0492  				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0493  				nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)})
0494  				If nPos != 0
0495  					cEspecie := aTabela[nPos][2]
0496  				Else
0497  					cEspecie	:= "  "
0498  				EndIf								
0499  				If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
0500  					nLidos+=nTamDet
0501  					Loop
0502  				Endif
0503  				dbSelectArea(IIF(mv_par07==1,"SE1","SE2"))
0504  				While .T.
0505  					cChave650 := IIf(!Empty(cForne),cNumTit+cEspecie+SubStr(cForne,1,6),cNumTit+cEspecie)
0506  					If !dbSeek(cFilial+cChave650)
0507  						nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)},nPos+1)
0508  						If nPos != 0
0509  							cEspecie := aTabela[nPos][2]
0510  						Else
0511  							Exit
0512  						Endif
0513  					Else
0514  						Exit
0515  					Endif
0516  				Enddo
0517  				If nPos == 0
0518  					cEspecie	:= "  "
0519  				EndIF
0520  				If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
0521  					nLidos += nTamDet
0522  					Loop
0523  				EndIf
0524  			EndIF
0525  		Else
0526  			lTrailler := .T.
0527  		Endif
0528  	Else
0529  		aLeitura := ReadCnab2(nHdlBco,MV_PAR02,nTamDet)
0530  		If ( Empty(aLeitura[1]) )
0531  			nLidos += nTamDet
0532  			Loop
0533  		Endif
0534  		cNumTit  	:= SubStr(aLeitura[1],1,10)
0535  		cData    	:= aLeitura[04]
0536  		dBaixa   	:= Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5),"ddmm"+Replicate("y", Len(Substr(cData,5))))
0537  		cTipo    	:= aLeitura[02]
0538  		cTipo    	:= Iif(Empty(cTipo),"NF ",cTipo)		// Bradesco
0539  		cNossoNum   := aLeitura[11]
0540  		nDespes  	:= aLeitura[06]
0541  		nDescont 	:= aLeitura[07]
0542  		nAbatim  	:= aLeitura[08]
0543  		nValRec  	:= aLeitura[05]
0544  		nJuros   	:= aLeitura[09]
0545  		nMulta   	:= aLeitura[10]
0546  		cOcorr   	:= PadR(aLeitura[03],3)
0547  		nValOutrD	:= aLeitura[12]
0548  		nValCC   	:= aLeitura[13]
0549  		cData    	:= aLeitura[14]
0550  		dDataCred	:= Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
0551  		dDataUser	:= dDataCred
0552  		cRej		  	:= aLeitura[15]
0553  		lOk := .t.
0554  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0555  		//³ o array aValores ir  permitir ³
0556  		//³ que qualquer exce‡„o ou neces-³
0557  		//³ sidade seja tratado no ponto  ³
0558  		//³ de entrada em PARAMIXB        ³
0559  		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0560  		// Estrutura de aValores
0561  		//	Numero do T¡tulo	- 01
0562  		//	data da Baixa		- 02
0563  		// Tipo do T¡tulo		- 03
0564  		// Nosso Numero		- 04
0565  		// Valor da Despesa	- 05
0566  		// Valor do Desconto	- 06
0567  		// Valor do Abatiment- 07
0568  		// Valor Recebido    - 08
0569  		// Juros					- 09
0570  		// Multa					- 10
0571  		// Valor do Credito	- 11
0572  		// Data Credito		- 12
0573  		// Ocorrencia			- 13
0574  		// Linha Inteira		- 14
0575  
0576  		aValores := ( { cNumTit, dBaixa, cTipo, cNossoNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nValCc, dCred, cOcorr, xBuffer })
0577  		nLenRej := Len(AllTrim(cRej))
0578  		If lF650Var
0579  			ExecBlock("F650VAR",.F.,.F.,{aValores})
0580  		Endif
0581  
0582  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0583  		//³ Verifica especie do titulo    ³
0584  		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0585  		nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)})
0586  		If nPos != 0
0587  			cEspecie := aTabela[nPos][2]
0588  		Else
0589  			cEspecie	:= "  "
0590  		EndIf								
0591  		If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
0592  			nLidos += nTamDet
0593  			Loop
0594  		Endif
0595  		While .T.
0596  			dbSelectArea(IIF(mv_par07==1,"SE1","SE2"))
0597  			If !dbSeek(cFilial+cNumTit+cEspecie)
0598  				nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)},nPos+1)
0599  				If nPos != 0
0600  					cEspecie := aTabela[nPos][2]
0601  				Else
0602  					Exit
0603  				Endif
0604  			Else
0605  				Exit
0606  			Endif
0607  		Enddo
0608  		If nPos == 0
0609  			cEspecie	:= "  "
0610  		EndIF
0611  		If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
0612  			nLidos+=nTamDet
0613  			Loop
0614  		EndIf
0615  	EndIf   
0616  
0617  	If ( ltrailler )
0618  		nLidos+=nTamDet
0619  		loop
0620  	EndIf
0621  
0622     IF lEnd
0623  		@ PROW()+1, 001 PSAY "CANCELADO PELO OPERADOR" 
0624  		Exit
0625  	End
0626  
0627  	IF li > 58
0628  		cabec(Titulo+' - '+mv_par01,cabec1,cabec2,nomeprog,tamanho,nTipo)
0629     End
0630  
0631  	@li,000 PSAY cNumTit
0632  	@li,011 PSAY cEspecie
0633  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0634  	//³ Verifica codigo da ocorrencia ³
0635  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0636  	dbSelectArea("SEB")
0637  	If mv_par07 == 1
0638  		cCarteira := "R"
0639  	Else
0640  		cCarteira := "P"
0641  	EndIf	
0642     If (dbSeek(cFilial+mv_par03+cOcorr+cCarteira))
0643  		cDescr := Subs(SEB->EB_DESCRI,1,29)
0644  		If SEB->EB_OCORR $ "03ü15ü16ü17ü40ü41ü42"		//Registro rejeitado
0645  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0646  			//³ Verifica tabela de rejeicao   ³
0647  			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0648  			If nLenRej > 0
0649  				If dbSeek(cFilial+mv_par03+cOcorr+cCarteira+Substr(cRej,1,2))
0650  						cDescr := cOcorr + "(" + Substr(cRej,1,2) + ;
0651  									 ")" + "-" + Substr(SEB->EB_DESCMOT,1,22)
0652  				EndIf
0653  				lRej := .T.
0654  			EndIf	
0655  		EndIf	
0656  		lOcorr := .T.
0657  	Else
0658  		cDescr := Space(29)
0659  		lOcorr := .F.
0660  	EndIF
0661  	If mv_par07 == 1
0662  		dbSelectArea("SE1")
0663  	Else
0664  		dbSelectArea("SE2")
0665  	EndIf		
0666  	@li,015 PSAY Subs(cDescr,1,29)
0667  	@li,045 PSAY dBaixa      
0668     @li,056 PSAY nDespes  picture tm(nDespes,12)  //'@E 99999,999.99'
0669     @li,069 PSAY nDescont picture tm(nDescont,12) //'@E 99999,999.99'
0670     @li,085 PSAY nAbatim  picture tm(nAbatim,12)  //'@E 99999,999.99'
0671     @li,099 PSAY nValRec  picture tm(nValRec,12)	 //'@E 99999,999.99'
0672     @li,113 PSAY nJuros   picture tm(nJuros,12)	 //'@E 99999,999.99'
0673     @li,126 PSAY nMulta   picture tm(nMulta,12)	 //'@E 99999,999.99'
0674  	If mv_par07 == 1
0675  		@li,139 PSAY nValIof  picture tm(nValIof,12) //'@E 99999,999.99'
0676  	   @li,153 PSAY nValCc   picture tm(nValCC,12)  //'@E 99999,999.99'
0677     	@li,166 PSAY Iif(Empty(dCred),dDataBase,dCred)
0678  	   @li,177 PSAY cNossoNum
0679  	Else
0680  	   @li,146 PSAY cNossoNum
0681  	EndIf			
0682  
0683     nDespT += nDespes
0684  	nDescT += nDescont
0685  	nAbatT += nAbatim
0686  	nValT  += nValRec
0687  	nJurT  += nJuros
0688  	nMulT  += nMulta
0689  	If mv_par07 == 1
0690  		nIOFT  += nValIOF
0691  		nCCT   += nValCC
0692  	EndIf	
0693  		
0694  	IF Empty(cOcorr)
0695  		cDescr := OemToAnsi(STR0015)  	//"OCORRENCIA NAO ENVIADA"
0696        lOk := ImpCons(cDescr)
0697  	Else
0698  		If ! lOcorr
0699  			cDescr := OemToAnsi(STR0016)  //"OCORRENCIA NAO ENCONTRADA"
0700  			lOk := ImpCons(cDescr)
0701  		End
0702  	End
0703  
0704  	IF Empty(cNumTit) 
0705  		cDescr := OemToAnsi(STR0017)  	//"NUMERO TITULO NAO ENVIADO"
0706        lOk := ImpCons(cDescr)
0707  	End
0708  		
0709  	If mv_par07 == 1
0710  		dbSelectArea("SE1")
0711  		dbSetOrder( 1 )
0712  		cChave650 := cNumTit+cEspecie
0713  	Else
0714  		dbSelectArea("SE2")
0715  		dbSetOrder(1)
0716  		cChave650 := IIf(!Empty(cForne),cNumTit+cEspecie+SubStr(cForne,1,6),cNumTit+cEspecie)
0717  	EndIf		
0718  	lAchouTit := .F.
0719  	If !dbSeek(cFilial+cChave650)
0720  		cDescr := OemToAnsi(STR0018)  	//"TITULO NAO ENCONTRADO"
0721     	lOk := ImpCons(cDescr)
0722  	Else
0723  		lAchouTit := .T.
0724  	Endif
0725  
0726  	IF Substr(dtoc(dBaixa),1,1)=' '
0727  		cDescr := OemToAnsi(STR0019) 		//"DATA DE BAIXA NAO ENVIADA"
0728        lOk := ImpCons(cDescr)
0729  	EndIF
0730  
0731  	IF Empty(cTipo)
0732  		cDescr := OemToAnsi(STR0020)  	//"ESPECIE NAO ENVIADA"
0733        lOk := ImpCons(cDescr)
0734  	End
0735  		
0736  	If Empty(cEspecie)
0737  		cDescr := OemToAnsi(STR0021)  	//"ESPECIE NAO ENCONTRADA"
0738        lOk := ImpCons(cDescr)
0739  	Endif
0740  		
0741  	If mv_par07 == 1 .and. lAchouTit .and. nAbatim == 0 .and. SE1->E1_SALDO > 0
0742  		nValPadrao := nValRec-(nJuros+nMulta-nDescont)
0743  		nTotAbat := SumAbatRec(Substr(cNumtit,1,3),Substr(cNumtit,4,6),;
0744  									Substr(cNumtit,10,1),1,"S")
0745  		If Round(NoRound((SE1->E1_SALDO-nTotAbat),3),2) < Round(NoRound(nValPadrao,3),2)
0746  			cDescr := OemToAnsi(STR0025)  //"VALOR RECEBIDO A MAIOR"
0747  	     	lOk := ImpCons(cDescr)
0748  		Endif
0749  	Endif
0750  
0751  	If lOk
0752  		cDescr := OemToAnsi(STR0022)  	//"TITULO OK"
0753        lOk := ImpCons(cDescr)
0754  	End     
0755  
0756  	If nLenRej > 0
0757  		If Len(Alltrim(cRej)) > 2
0758  			For nCont := 3 to Len(Alltrim(cRej)) Step 2
0759  				If lRej
0760  					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0761  					//³ Verifica tabela de rejeicao   ³
0762  					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0763  					dbSelectArea("SEB")
0764  					If dbSeek(cFilial+mv_par03+cOcorr+cCarteira+Substr(cRej,nCont,2))
0765  						cDescr := cOcorr + "(" + Substr(cRej,nCont,2) + ;
0766  									 ")" + "-" + Substr(SEB->EB_DESCMOT,1,22)
0767  						@li,015 PSAY Subs(cDescr,1,29)
0768  						li++
0769  					EndiF
0770  				EndIf
0771  			Next nCont
0772  		EndIf
0773  	EndIf	
0774  	If mv_par07 == 1
0775  		dbSelectArea("SE1")		
0776  	Else
0777  		dbSelectArea("SE2")
0778  	EndIf	
0779  	If mv_par08 == 1
0780  		nLidos+=nTamDet
0781  	Endif
0782  EndDO
0783  
0784  IF li != 80
0785  	Li+=2
0786  	IF li > 58
0787          Cabec(Titulo+' - '+mv_par01,cabec1,cabec2,nomeprog,tamanho,nTipo)
0788      End
0789  
0790     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0791     //³ Imprime Totais                ³
0792  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0793  	@li,000 PSAY OemToAnsi(STR0023)  //"TOTAIS DO RELATORIO"
0794     @li,056 PSAY nDespT      picture TM(nDespT,12) //'@E 9,999,999,999.99'
0795     @li,069 PSAY nDescT      picture TM(nDescT,12) //'@E 9,999,999,999.99'
0796     @li,085 PSAY nAbatT      picture TM(nAbatT,12) //'@E 9,999,999,999.99'
0797     @li,099 PSAY nValT       picture Tm(nValT,12)  //'@E 9,999,999,999.99'
0798     @li,113 PSAY nJurT       picture Tm(nJurT,12)  //'@E 9,999,999,999.99'
0799     @li,126 PSAY nMulT       picture Tm(nMult,12)  //'@E 9,999,999,999.99'
0800  	If mv_par07 == 1
0801  	   @li,139 PSAY nIofT    picture TM(nIofT,12) //'@E 9,999,999,999.99'
0802  	   @li,153 PSAY nCcT     picture TM(nCcT,12)  //'@E 9,999,999,999.99'
0803  	EndIf	
0804  	roda(cbcont,cbtxt,tamanho)
0805  EndIF
0806  
0807  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
0808  //³ Fecha os Arquivos ASCII ³
0809  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
0810  fClose(nHdlBco)
0811  fClose(nHdlConf)
0812  
0813  Set Device TO Screen
0814  dbSelectArea("SEF")
0815  dbSetOrder(1)
0816  Set Filter To
0817  
0818  If aReturn[5] = 1
0819      Set Printer To
0820      dbCommit()
0821      Ourspool(wnrel)
0822  End
0823  MS_FLUSH()
0824  Return
0825  
0826  /*/
0827  ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
0828  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0829  ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
0830  ±±³Fun‡…o    ³ IMPCONS  ³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 27/06/94 ³±±
0831  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
0832  ±±³Descri‡…o ³ Impress„o da Consistencia                                  ³±±
0833  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0834  ±±³Sintaxe   ³ IMPCONS(texto)                                             ³±±
0835  ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
0836  ±±³ Uso      ³ FINR650.PRG                                                ³±±
0837  ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
0838  ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
0839  ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
0840  /*/
0841  Function ImpCons(cTexto)
0842  If mv_par07 == 1
0843  	@ li,194 PSAY cTexto
0844  Else
0845  	@ li,163 PSAY cTexto
0846  EndIf		
0847  li++
0848  Return .F.
