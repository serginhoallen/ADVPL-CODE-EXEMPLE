#INCLUDE "Matr931.ch"
#INCLUDE "Protheus.ch"        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Matr931      ³Autor³ Juan Jose Pereira    ³ Data ³ 18.12.96 		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime Registro de Entradas P1 e Saidas P2                  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcos Simidu³26/11/97³XXXXXX³Impressao de itens com Tes do livro ='Z'		³±±
±±³ Marcos Simidu³23/12/97³13597A³Acertos nas quebras de pagina.          		³±±
±±³ Marcos Simidu³23/12/97³13855A³Correcao nas totalizacoes mes/periodos. 		³±±
±±³ Marcos Simidu³24/03/98³14621A³Inclusao parametro Totaliza por dia.    		³±±
±±³ Rodrigo Sart.³25/03/98³10385A³Alteracao do parametro mv_par04  Lista: 		³±±
±±³              ³        ³      ³(1)Livros (2)Termos (3)Livros e Termos  		³±±
±±³ Rodrigo Sart.³27/03/98³14810A³ Tratamento do estado origem no Resumo varia-	³±±
±±³              ³        ³14810A³vel (lLisEstOri).                 			³±±
±±³ Marcos Simidu³02/04/98³15022A³Impr. de Termo Encerr. quando o periodo inofor³±±
±±³              ³        ³15022A³mado nao possuir movimento. 	    			³±±
±±³ Marcos Simidu³06/05/98³XXXXXX³Acertos na impressao do termo de encerramento	³±±
±±³              ³        ³      ³no livro de saidas.             				³±±
±±³ Eduardo      ³02/06/98³xxxxxx³Desenvolvimento do CIAP                 		³±±
±±³ Marcos Simidu³02/07/98³XXXXXX³Acertos de dbSelectArea(0) - CIAP.      		³±±
±±³ Marcos Simidu³11/08/98³XXXXXX³Zera array acumulador dos resumos.      		³±±
±±³ Marcos Simidu³22/10/98³18419A³Acertos no param.consid.UF no demonstrativo 	³±±
±±³              ³22/10/98³18419A³vo por estado de origem.                 		³±±
±±³ Marcos Simidu³03/11/98³XXXXXX³Acertos no ano com 4 bytes.             		³±±
±±³ Marcos Simidu³24/11/98³10986A³Acertos na totalizacao do vlr.contabil. 		³±±
±±³ Andreia      ³29/01/99³xxxxxx³Alteracao do lay-out devido ao aumento do cam-³±±
±±³              ³        ³      ³po conta contabil.                			³±±
±±³ Andreia      ³11/03/99³xxxxxx³Tratamento da especie das notas fiscais cance-³±±
±±³              ³        ³      ³ladas atraves do parametro MV_ESPECIE			³±±
±±³ Andreia      ³10/08/99³22553A³Tratamento do parametro MV_PAR21 que define em³±±
±±³              ³        ³      ³qual coluna sera impresso o imposto retido 	³±±
±±³ Andreia      ³14/12/99³19277A³No resumo por CFOP,trocar TOTAL por SUB-TOTAL	³±± 
±±³              ³        ³      ³e TOTAL GERAL por TOTAL(Portaria CAT 08/90).	³±±
±±³ Guilherme    ³06/07/07³125854³Inclusao do numero da Reducao Z para os       ³±±
±±³ Santos       ³        ³      ³movimentos gerados para ECF's.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// FUNCTION Matr931
User Function FB601FIS()

	Local cArqCiap := ""
	Private cIndxSF3  :=""
	Private nCredAtivo :=0

	//alert("FB601FIS")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Flag de Movimentacao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lHouveMov:=.F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Largura do campo de observacoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLargObs:=If(nTipoMov=1,17,41)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pictures de campos numericos - Colunas Valores    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPictVl:=If(nTipoMov==1,"@E 999,999,999,999.99","@E 999,999,999,999.99")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebe layout do modelo escolhido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aL:=NIL
	R931LayOut()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So trata arquivo quando for imprimir Livros ou Livros e Termos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 1 .Or. nImpTerm == 3
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Arquivo a ser Impresso com um indice de mesmo nome            ³
		//³ Ordem (1) = F3_FILIAL+DTOS(F3_ENTRADA)+F3_SERIE+F3_NFISCAL+F3_CFO  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTemp:=EmiteLivro(If(nTipoMov==1,"E","S"),dDtIni,dDtFim,lLacuna,lServico,lDesconto,cNrLivro,cFilterUser,@cArqCiap,MV_PAR27,MV_PAR09,MV_PAR31,MV_PAR32,MV_PAR33,MV_PAR36,"MATR930")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva periodos de Apuracao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSvApurICM:=DefPeriodo(F3_ENTRADA,nApurICM)
		nSvApurIPI:=DefPeriodo(F3_ENTRADA,nApurIPI)
	EndIf
	If !lAbortPrint
		If nTipoMov==1
			R931RegEntradas()
		Else
			R931RegSaidas()
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura area ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So trata arquivo quando for imprimir Livros ou Livros e Termos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 1 .Or. nImpTerm == 3
		dbSelectArea(cArqTemp)
		dbCloseArea()
		Ferase(cArqTemp+GetDbExtension())
		Ferase(cArqTemp+OrdBagExt())
	EndIf
	If ( Select("CIAP")!=0 )
		dbSelectArea("CIAP")
		dbCloseArea()
		Ferase(cArqCiap+GetDbExtension())
		Ferase(cArqCiap+OrdBagExt())
	EndIf
	If ( Select(cArqSF3)!=0 )
		dbSelectArea(cArqSF3)
		dbCloseArea()
		Ferase(cArqSF3+GetDbExtension())
		Ferase(cIndxSF3+OrdBagExt())
	EndIf
	dbSelectArea(aSvArea[1])
	dbSetOrder(aSvArea[2])
	dbGoto(aSvArea[3])
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931RegEntradas³Autor³ Juan Jose Pereira  ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime Registro de Entradas                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931RegEntradas()
	Local lApur := .F.          
	Local aAreaSM0	 	:= SM0->(GetArea())
	Local aArea			:= {}//GetArea()                    
	Local lCredST		:= SF3->(FieldPos("F3_CREDST")) > 0
	Local lP1IcmST		:= GetNewPar("MV_P1ICMST",.F.)
	Local lProcST		:= .T.
	Local lAliqstn      := GetNewPar ("MV_ALIQSTN", .T.) // parametro tem como objetivo nao imprimir aliquota de ICMS ST no relatorio
	Local lUnicaNf		:= .T.
	Local EntAmbulante  := .F.
	Local lImprZero		:= GetNewPar ("MV_IMPZNFC",.F.)
	Local cIdTipo       := ""							//Identifica Tipo CNPJ/CPF
	Local cUltNF		:= ''								// Última Nota para controle de total do valor contábil no primeiro item
	Local nVlrCtNF		:= 0								// Valor contábil por nota fiscal emitida
	Local nVlrOrig		:= 0								// Valor original do campo para parametrização de valor contábil por item
	Private lMod55		:= GetNewPar ("MV_SPED55",.F.)
	aGrade:=NIL             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So trata arquivo quando for imprimir Livros ou Livros e Termos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 1 .Or. nImpTerm == 3
		dbSelectArea(cArqTemp)
		dDiaAnt:=F3_ENTRADA
		dDia:=dDiaAnt
		SetRegua(LastRec())
		While !Eof()
			lTotGrade:=.F.
			lUnicaNf := .T.
			IncRegua()
			If Interrupcao(@lAbortPrint)
				Exit
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cabecalho ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin>nLimPag .And. !(cArqTemp)->SEMMOV
				R931Cabec(dDia)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Contador de Tamanho de nota ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTamNota:=nLin             

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o valor do ICMS Retido de acordo com a configuracao da TES     ³
			//³Quando o campo F3_CREST existir e estiver configurado como "4",         ³
			//³o valor do ICMS retido nao deve ser apresentado na coluna de observacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
			lProcST := .T.
			If lCredST
				If (cArqTemp)->F3_CREDST == "4" .And. lP1IcmST
					lProcST := .T.
				Elseif (cArqTemp)->F3_CREDST == "4" .And. !lP1IcmST
					lProcST := .F.
				Endif
			Endif
			lEntAmbulante := .F.                       

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os periodos sem movimento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cArqTemp)->SEMMOV
				dDia:=(cArqTemp)->F3_ENTRADA
				R931Cabec(dDia)
				cLinha:=FmtLin(Array(18),aL[17],,,nLin,.F.)
				R93xFillPage(cLinha,STR0002,@nLin,nLimPag) //"*** NAO HOUVE MOVIMENTO ***"
				FmtLin(,aL[1],,,@nLin)
				(cArqTemp)->(dbSkip())     
				dDia:=(cArqTemp)->F3_ENTRADA          
				lHouveMov := .T.
				Loop
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Salva periodos de Apuracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lApur
				lApur := .T.
				nSvApurICM:=DefPeriodo(F3_ENTRADA,nApurICM)
				nSvApurIPI:=DefPeriodo(F3_ENTRADA,nApurIPI)
			Endif            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona na filial em que foi processado o registro	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta contabil devera ser buscada no parametro MV_CTALFE de cada filial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cContaContab := Alltrim(GetMV("MV_CTALFE"))
			cContaContab :=	StrTran(cContaContab,"SF3->",)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona nos cadastros de Clientes/Fornecedores³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cClieFor:=F3_CLIEFOR+F3_LOJA
			If(F3_TIPO$"DB",dbSelectArea("SA1"),dbSelectArea("SA2"))
			dbSeek(xFilial()+cClieFor)
			dbSelectArea(cArqTemp)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Restaura a filial e area corrente ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,2)
			//
			dbSelectArea(cArqTemp)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aObs:=LivrArrayObs(nLargObs,,lListaNFO,.T.)
			R931IniGrade()

			If lEntAmbulante
				aGrade[1,1]:=""
			Else
				If lImpZer.or.F3_BASEICM+F3_VALICM>0  
					aGrade[1,1]:="1"
					aGrade[1,2]:=F3_BASEICM
					aGrade[1,3]:=F3_VALICM
				Else
					aGrade[1,1]:=""
				Endif
			EndIf
			If lImpZer.or.F3_ISENICM>0
				nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})
				If lEntAmbulante
					aGrade[nx,1]:=""
				Else
					aGrade[nx,1]:="2"
					aGrade[nx,2]:=F3_ISENICM
				EndIf
			Endif
			If lImpZer.or.F3_OUTRICM>0
				nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})
				If lEntAmbulante
					aGrade[nx,1]:=""
				Else
					aGrade[nx,1]:="3"				
					If F3_OUTRICM>0
						aGrade[nx,2]:=F3_OUTRICM
					Else
						If SF3->(FieldPos("F3_VL43080"))>0
							If F3_VL43080 > 0
								aGrade[nx,2]:=F3_VL43080
							EndIf
						Endif                                               					   				    
						If SF3->(FieldPos("F3_VLINCMG"))>0
							If F3_VLINCMG > 0
								aGrade[nx,2]:=F3_VLINCMG
							EndIf
						EndIf
					Endif                                            		
				EndIf
			Endif                                               		
			If lEntAmbulante
				aGrade[1,4]:=""
			Else
				If lImpZer.or.F3_BASEIPI+F3_VALIPI>0
					aGrade[1,4]:="1"
					aGrade[1,5]:=F3_BASEIPI
					aGrade[1,6]:=F3_VALIPI
				Else
					aGrade[1,4]:=""
				Endif
			EndIf
			If lImpZer.or.F3_ISENIPI>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})
				If lEntAmbulante
					aGrade[nx,1]:=""
				Else
					aGrade[nx,4]:="2"
					aGrade[nx,5]:=F3_ISENIPI
				EndIf
			Endif
			If lImpZer.or.F3_OUTRIPI>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
				If lEntAmbulante
					aGrade[nx,1]:=""
				Else
					aGrade[nx,4]:="3"
					aGrade[nx,5]:=F3_OUTRIPI
				EndIf
			Endif    

			//Imprime no campo codigo emitente o CNPJ/CPF ou o codigo do fornecedor
			If mv_par47==1 
				If F3_TIPO$"DB"
					If SA1->A1_PESSOA == "F"
						cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 999.999.999-99")
					ELSE
						cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 99.999.999/9999-99")
					EndIf
				Else
					If SA2->A2_TIPO == "F"
						cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 999.999.999-99")
					Else    	
						cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 99.999.999/9999-99")
					EndIf
				EndIf
			Else
				cIdTipo := (Alltrim(F3_CLIEFOR)+"-"+F3_LOJA)
			Endif    			

			aDados:=Array(18)
			aDados[1]:=DTOC(F3_ENTRADA)
			aDados[2]:=IIf(Empty(F3_ESPECIE),R930CFOTra(F3_CFO,SerieNfId(cArqTemp,2,"F3_SERIE")),Iif(lMod55 .And. Alltrim(F3_ESPECIE) == "SPED","55",F3_ESPECIE))
			aDados[3]:=SerieNfId(cArqTemp,2,"F3_SERIE") 
			aDados[4]:=F3_NFISCAL                          
			aDados[5]:=DTOC(F3_EMISSAO)
			aDados[6]:=cIdTipo
			aDados[7]:=F3_ESTADO

			If Empty(F3_DTCANC) .Or. lImprZero
				aDados[8]:=Iif(lEntAmbulante,0,F3_VALCONT)
				aDados[9]:=Substr(EvalMacro(cContaContabil),1,14)					
				aDados[10]:=If(substr(F3_CFO,1,3)$"999#000",,Transform(F3_CFO,PESQPICT("SF3","F3_CFO")))
				If nModelo != 5
					If lEntAmbulante
						aDados[13]:=""
					Else 
						aDados[13]:=Iif(F3_ALIQICM > 0,Transform(F3_ALIQICM,"@E 99.99"),"")
					EndIf
				EndIf
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVlCtTot
				nVlrOrig	:= aDados[8]
				aDados[8]	:= R931TVlCtEn(@cUltNF)
				R931ImpGrade(lUnicaNf)
				aDados[8]	:= nVlrOrig
			Else
				R931ImpGrade(lUnicaNf)
			EndIf

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[17],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. F3_ICMSRET-F3_OBSSOL>0 .And. lProcST
				aDados[11]:="ST"
				aDados[12]:=F3_BASERET
				If nColuna == 1
					aDados[18]:=STR0001+Alltrim(Transform(F3_ICMSRET-F3_OBSSOL,PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[14]:=F3_ICMSRET-F3_OBSSOL
				ElseIf nColuna == 3	
					If F3_TIPO == "D"
						aDados[14]:=F3_ICMSRET-F3_OBSSOL
					Else
						aDados[18]:=STR0001+Alltrim(Transform(F3_ICMSRET-F3_OBSSOL,PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[17],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. F3_ICMSRET-F3_OBSSOL>0 .And. lProcST
				aDados[11]:="ST"
				aDados[12]:=F3_BASERET
				If nModelo != 5
					aDados[13]:= Iif(lAliqstn,"",Iif(F3_ALIQICM > 0,Transform(F3_ALIQICM,"@E 99.99"),""))
				EndIf
				aDados[14]:=F3_ICMSRET-F3_OBSSOL
				FmtLin(@aDados,aL[17],cPictVl,,@nLin)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acumula valores ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLinNec:=nLin-nTamNota+If(lImpZer,1,0)
			aTamNotas[1]:=Max(aTamNotas[1],nLinNec)
			LivrAcumula(cArqTemp,@aTotDia,@aTotPerICM,@aTotPerIPI,@aTotMes,@aTransp,@aResumo,@aResCFO,cArqSF3,,@aResCFOZer)
			dDiaAnt:=F3_ENTRADA
			********************* CIAP **********************
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a Manutencao do CIAP                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lEmiteCiap
				If Select("CIAP") > 0
					dbSelectArea("CIAP")
					If ( dbSeek(&(cArqTemp)->(Recno())) )
						While ( !Eof() .And. CIAP->SF3==&(cArqTemp)->(Recno()) )
							dbSelectArea("SF9")
							dbGoto(CIAP->SF9)
							Begin Transaction
								RecLock("SF9",.F.)
								SF9->F9_NLRE := Val(cLivro)
								SF9->F9_FLRE := nPagina
								MsUnlock()
							End Transaction
							dbSelectArea("CIAP")
							dbSkip()
						EndDo
					Endif
				EndIf
			Endif   
			********************* CIAP **********************
			dbSelectArea(cArqTemp)
			dbSkip()
			If !Eof()
				dDia:=F3_ENTRADA
			Else
				dDia:=UltimoDia(dDia)+1
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Totais e finaliza relatorio ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lTotGrade:=.T.
			lHouveMov:=.T.
			R931Totais()
			If lUnicaNf
				lUnicaNf := .F.
			EndIf
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando nao ha movimento                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lHouveMov
			dDia:=dDtIni
			R931Cabec(dDia)
			cLinha:=FmtLin(Array(18),aL[17],,,nLin,.F.)
			R93xFillPage(cLinha,STR0002,@nLin,nLimPag) //"*** NAO HOUVE MOVIMENTO ***"
			FmtLin(,aL[1],,,@nLin)
			R931TermEnc()
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Termo de Abertura    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931TermIni()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Termo de Encerramento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931TermEnc()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931RegSaidas³Autor³Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime Registro de Saidas                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931RegSaidas
	Local lMV_ESTCLI 	:= GetNewPar ("MV_ESTCLI", .F.)	//Parametro para mudar a pesquisa do estado do cliente. F3_ESTADO pelo A1_EST ou A2_EST.
	Local lApur			:= .F.  
	Local lEcfNotas 	:= GetNewPar ("MV_ECFNOTA", .F.)	//Parametro tem como objetivo imprimir o documento final mesmo sem a utilizacao de Aglutinar Notas Fiscais de Saida
	Local lAliqstn      := GetNewPar ("MV_ALIQSTN", .T.) // parametro tem como objetivo nao imprimir aliquota de ICMS ST no relatorio
	Local aAreaSM0 		:= SM0->(GetArea())
	Local aArea			:= {}//GetArea()                                                          
	Local lCredST		:= SF3->(FieldPos("F3_CREDST")) > 0
	Local lProcST		:= .T.
	Local lSaiAmbulante := .F.
	Local lImprZero		:= GetNewPar ("MV_IMPZNFC",.F.)
	Local lP1IcmST		:= GetNewPar("MV_P1ICMST",.F.)

	PRIVATE aGrade := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So trata arquivo quando for imprimir Livros ou Livros e Termos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 1 .Or. nImpTerm == 3
		dbSelectArea(cArqTemp)
		dDiaAnt:=F3_ENTRADA
		dDia:=dDiaAnt
		SetRegua(LastRec())
		While !Eof()
			IncRegua()
			If Interrupcao(@lAbortPrint)
				Exit
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o valor do ICMS Retido de acordo com a configuracao da TES     ³
			//³Quando o campo F3_CREST existir e estiver configurado como "4",         ³
			//³o valor do ICMS retido nao deve ser apresentado na coluna de observacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lProcST := .T.
			If lCredST
				If (cArqTemp)->F3_CREDST == "4" .And. (cArqTemp)->F3_OBSSOL>0
					lProcST := .F.
				Elseif (cArqTemp)->F3_CREDST == "4" .And. !lP1IcmST 
					lProcST := .F.
				Endif
			Endif

			If (!lLacuna .AND. !Empty(F3_DTCANC))
				dbSelectArea(cArqTemp)
				dbSkip()
				If Eof() .And. lHouveMov
					dDia:=F3_ENTRADA
					R931Totais()
				EndIf
				loop
			Endif
			lSaiAmbulante := .F.

			//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cabecalho ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin>nLimPag  .And. !(cArqTemp)->SEMMOV
				R931Cabec(dDia)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os periodos sem movimento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cArqTemp)->SEMMOV
				dDia:=(cArqTemp)->F3_ENTRADA
				R931Cabec(dDia)
				cLinha:=FmtLin(Array(15),aL[19],,,nLin,.F.)
				R93xFillPage(cLinha,STR0002,@nLin,nLimPag) //"*** NAO HOUVE MOVIMENTO ***"
				FmtLin(,aL[1],,,@nLin)
				(cArqTemp)->(dbSkip())     
				dDia:=(cArqTemp)->F3_ENTRADA          
				lHouveMov := .T.
				Loop
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Salva periodos de Apuracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lApur
				lApur := .T.
				nSvApurICM:=DefPeriodo(F3_ENTRADA,nApurICM)
				nSvApurIPI:=DefPeriodo(F3_ENTRADA,nApurIPI)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona na filial em que foi processado o registro	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta contabil devera ser buscada no parametro MV_CTALFS de cada filial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cContaContab := Alltrim(GetMV("MV_CTALFS"))
			cContaContab :=	StrTran(cContaContab,"SF3->",)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o parametro para cada filial processada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lMV_ESTCLI 	:= GetNewPar ("MV_ESTCLI", .F.)	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona nos cadastros de Clientes/Fornecedores ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cClieFor:=F3_CLIEFOR+F3_LOJA
			If(F3_TIPO$"DB",dbSelectArea("SA2"),dbSelectArea("SA1"))
			dbSeek(xFilial()+cClieFor)
			dbSelectArea(cArqTemp)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Restaura a filial e area corrente ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,2)
			//
			dbSelectArea(cArqTemp)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Contador de Tamanho de nota ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTamNota:=nLin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aObs:=LivrArrayObs(nLargObs,,lListaNFO,.T.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Linhas de Detalhe³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDados:=Array(15)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preenche a especie de acordo com a regra e Artigo utilizado utilizada  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDados[1] := R931GetEcf(cArqTemp,1)  
			aDados[2] := R931GetEcf(cArqTemp,2)

			IF lAglutina        
				aDados[3]:=F3_NFISCAL+" A "+IF(!EMPTY(F3_DTCANC),F3_NFISCAL,F3_DOCOR)
			ELSE   
				aDados[3]:=F3_NFISCAL+" A "+IF(F3_TIPO$"L" .And. !lEcfNotas ,F3_DOCOR,F3_NFISCAL)
			ENDIF 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Layout de acordo com a lei 9.513 (lista o intervalo de cupons fiscais - ECF)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lLeiECF .AND. (SF3->(FieldPos("F3_NUMINI")) > 0 .AND. SF3->(FieldPos("F3_NUMFIM")) > 0) .AND. !Empty(F3_PDV)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona na filial em que foi processado o registro	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recupera a partir do SFI, o numero do ultimo documento emitido no ECF.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDados[3] := R931GetEcf(cArqTemp,3)

				dbSelectArea(cArqTemp)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Restaura a filial e area corrente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Mtr930Fil(aAreaSM0,(cArqTemp)->FILCORR,2)
			Endif
			aDados[4]:=StrZero(Day(F3_ENTRADA),2)
			//
			aDados[5]:=F3_ESTADO
			If (lMV_ESTCLI)
				aDados[5]:=Iif (F3_TIPO$"DB", SA2->A2_EST, SA1->A1_EST)
			EndIf
			//
			If Empty(F3_DTCANC) .Or. lImprZero		

				aDados[6]:=Iif(lSaiAmbulante==.T.,0,F3_VALCONT)
				aDados[7]:=Substr(EvalMacro(cContaContabil),1,20)
				aDados[8]:=If(substr(F3_CFO,1,3)$"999#000",,Transform(F3_CFO,PESQPICT("SF3","F3_CFO")))
				If lSaiAmbulante
					aDados[9]:=""
				Else
					aDados[9]:=If(F3_TIPO=="S".OR.F3_FORMUL=="S",,"ICMS")
					aDados[10]:=F3_BASEICM       
					If nModelo != 5
						aDados[11]:=Iif(F3_ALIQICM > 0,Transform(F3_ALIQICM,"@E 99.99"),"")
					EndIf
					aDados[12]:=F3_VALICM
					aDados[13]:=F3_ISENICM
					aDados[14]:=F3_OUTRICM
					If SF3->(FieldPos("F3_VL43080")) > 0
						If !Empty(F3_VL43080)
							aDados[14]:=F3_VL43080
						EndIf
					EndIf
					If SF3->(FieldPos("F3_VLINCMG")) > 0
						If !Empty(F3_VLINCMG)
							aDados[14]:=F3_VLINCMG
						EndIf
					EndIf
				EndIf
			Endif

			R931LoadObs()
			FmtLin(@aDados,aL[19],cPictVl,,@nLin)
			//
			nPosObs:=Ascan(aObs,{|x|x[2]})

			If Empty(F3_DTCANC)
				While nPosObs>0
					R931LoadObs()
					If nPosObs>0               
						//Verifica se havera salto de pagina p/impressao das OBS
						If nLin>nLimPag  .And. !(cArqTemp)->SEMMOV
							aDados[3]:=STR0023 //"A TRANSPORTAR"
							aDados[6]:=aTransp[ColF3("F3_VALCONT")]
							aDados[9]:="ICMS"
							aDados[10]:=aTransp[ColF3("F3_BASEICM")]
							aDados[12]:=aTransp[ColF3("F3_VALICM")]
							aDados[13]:=aTransp[ColF3("F3_ISENICM")]
							aDados[14]:=aTransp[ColF3("F3_OUTRICM")]
							If SF3->(FieldPos("F3_VL43080")) > 0
								If !Empty(aTransp[ColF3("F3_VL43080")])
									aDados[14]:=aTransp[ColF3("F3_VL43080")]
								EndIf
							EndIf
							If SF3->(FieldPos("F3_VLINCMG")) > 0
								If !Empty(aTransp[ColF3("F3_VLINCMG")])
									aDados[14]:=aTransp[ColF3("F3_VLINCMG")]
								EndIf
							EndIf
							FmtLin(@aDados,aL[20],cPictVl,,@nLin)
							aDados[9]:="IPI"
							aDados[10]:=aTransp[ColF3("F3_BASEIPI")]
							aDados[12]:=aTransp[ColF3("F3_VALIPI")]
							aDados[13]:=aTransp[ColF3("F3_ISENIPI")]
							aDados[14]:=aTransp[ColF3("F3_OUTRIPI")]
							FmtLin(@aDados,aL[20],cPictVl,,@nLin)				
							R931Filler()
							R931Cabec()  
						Else
							FmtLin(@aDados,aL[19],cPictVl,,@nLin)
						Endif                
					Endif
				End

				If !(F3_TIPO=="S".OR.F3_FORMUL=="S")
					If lSaiAmbulante
						aDados[9]:=""
					Else			
						aDados[9]:="IPI"
						aDados[10]:=F3_BASEIPI
						aDados[12]:=F3_VALIPI
						aDados[13]:=F3_ISENIPI
						aDados[14]:=F3_OUTRIPI
					EndIf
					R931LoadObs()
					FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				Endif
				nPosObs:=Ascan(aObs,{|x|x[2]})
				While nPosObs>0
					R931LoadObs()
					If nPosObs>0             
						FmtLin(@aDados,aL[19],cPictVl,,@nLin)
					Endif
				End
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro).and. F3_ICMSRET-F3_OBSSOL>0 .And. lProcST
				aDados[9]:="ST"
				aDados[10]:=F3_BASERET
				If nColuna == 1
					aDados[15]:=STR0001+Alltrim(Transform(F3_ICMSRET-F3_OBSSOL,PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[12]:= F3_ICMSRET-F3_OBSSOL
				ElseIf nColuna == 3	
					If F3_TIPO <> "D"
						aDados[12]:= F3_ICMSRET-F3_OBSSOL
					Else
						aDados[15]:=STR0001+Alltrim(Transform(F3_ICMSRET-F3_OBSSOL,PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[19],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. F3_ICMSRET-F3_OBSSOL>0 .And. lProcST
				aDados[09]:="ST"
				aDados[10]:=F3_BASERET       
				If nModelo != 5
					aDados[11]:= Iif(lAliqstn,"",Iif(F3_ALIQICM > 0,Transform(F3_ALIQICM,"@E 99.99"),""))
				EndIf
				aDados[12]:= F3_ICMSRET-F3_OBSSOL
				FmtLin(@aDados,aL[19],cPictVl,,@nLin)
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acumula valores ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLinNec:=nLin-nTamNota+If(lImpZer,1,0)
			aTamNotas[1]:=Max(aTamNotas[1],nLinNec)
			LivrAcumula(cArqTemp,@aTotDia,@aTotPerICM,@aTotPerIPI,@aTotMes,@aTransp,@aResumo,@aResCFO,cArqSF3,,@aResCFOZer)
			dDiaAnt:=F3_ENTRADA
			dbSelectArea(cArqTemp)
			dbSkip()
			If !Eof()
				dDia:=F3_ENTRADA
			Else
				dDia:=UltimoDia(dDia)+1
			EndIf                 

			While nPosObs>0
				R931LoadObs()
				FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				nPosObs:=Ascan(aObs,{|x|x[2]})		
			Enddo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Totais e finaliza relatorio ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lHouveMov:=.T.
			R931Totais()
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando nao ha movimento                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lHouveMov
			dDia:=dDtIni
			R931Cabec(dDia)
			cLinha:=FmtLin(Array(15),aL[19],,,nLin,.F.)
			R93xFillPage(cLinha,STR0002,@nLin,nLimPag) //"*** NAO HOUVE MOVIMENTO ***"
			FmtLin(,aL[1],,,@nLin)
			R931TermEnc()
		Endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Termo de Abertura    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931TermIni()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Termo de Encerramento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931TermEnc()
	EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931Cabec ³Autor ³ Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Cabecalho                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION R931Cabec(dData)
	Local lLFisOrd := GetNewPar("MV_LFISORD",.F.)
	Local cTermoSAb := GetMv("MV_LSAIAB")
	Local cTermoEAb	:= GetMv("MV_LENTAB")
	Local cMvEstado := SuperGetMv("MV_ESTADO",,"")
	dData:=IIf(dData==NIL,dDiaAnt,dData)
	If MV_PAR41 == 1 .And. !Empty(SuperGetMV("MV_P2ABER", ,"")) .And. !Empty(SuperGetMv("MV_P1ABER",,""))
		cTermoSAb := SuperGetMv("MV_P2ABER",,"")
		cTermoEAb := SuperGetMv("MV_P1ABER",,"")
	EndIf

	cPeriodo:=aMeses[Month(dData)]+" / "+Str(Year(dData),4)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Termos de Abertura/Encerramento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPagTerm:=CtrlPg(@nPagina,nQtFeixe,lReiniPg)
	cPagina :=Transform(StrZero(nPagina,6),"@R 999.999")
	If (nImpTerm == 2 .Or. nImpTerm == 3).and.aPagTerm[1]+aPagTerm[2]>0
		If nTipoMov==1
			ImprimeTermo(aPagTerm[1],nPagIni,nQtFeixe,GetMv("MV_LENTEN"),nLargMax,cPerg)
			nPagIni:=ImprimeTermo(aPagTerm[2],nPagIni,nQtFeixe,cTermoEAb,nLargMax,cPerg)
		Else
			ImprimeTermo(aPagTerm[1],nPagIni,nQtFeixe,GetMv("MV_LSAIEN"),nLargMax,cPerg)
			nPagIni:=ImprimeTermo(aPagTerm[2],nPagIni,nQtFeixe,cTermoSAb,nLargMax,cPerg)
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Cabecalho  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin:=3
	FmtLin(,AvalImp(nLargMax),,,@nLin)
	FmtLin(,aL[1],,,@nLin)
	FmtLin({cCabNumLiv},aL[2],,,@nLin)
	FmtLin(,aL[3],,,@nLin)
	FmtLin({cNome},aL[4],,,@nLin)
	FmtLin(,aL[5],,,@nLin)
	FmtLin({cInscr,cCGC},aL[6],,,@nLin)
	FmtLin(,aL[7],,,@nLin)
	If lLFisOrd .and. !(cMvEstado == "PE")
		FmtLin({cLivro,cPagina,cPeriodo},aL[8],,,@nLin)
	Else
		FmtLin({cPagina,cPeriodo},aL[8],,,@nLin)
	Endif
	FmtLin(,{aL[9],aL[10],aL[11],aL[12],aL[13],aL[14],aL[15],aL[16]},,,@nLin)
	If nTipoMov==2
		FmtLin(,{aL[17],aL[18]},,,@nLin)
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931LayOut³Autor ³ Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Layout dos modelos P1 e P2                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931LayOut

	Local nSubDiv	:= mv_par36
	Local lLFisOrd	:= GetNewPar("MV_LFISORD",.F.)
	Local lImp  	:= GetNewPar("MV_IMPCABE",.F.)
	Local lImpPag  	:= GetNewPar("MV_IMPPAGI",.F.)
	If nTipoMov==1
		aL:=Array(18)  
		aL[01]:="+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para atender a Legislacao de Pernambuco                        ³
		//³O valor do ICMS ST nas entradas deve ser apresentado em coluna ³
		//³especifica - Contribuinte Substituido - ICMS na Fonte          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cMV_ESTADO == "PE"
			aL[02]:=STR0050 //"|                                                                  REGISTRO DE ENTRADAS #                                                                     |                  (*) CODIGO DE VALORES FISCAIS             |"
			aL[03]:="|                                                                                                                                                               |------------------------------------------------------------|"
			aL[04]:=STR0051 //"| FIRMA: #############################                                                                                                                        |1-OPERACOES COM CREDITO DO IMPOSTO                          |"
			aL[05]:=STR0052 //"|                                                                                                                                                             |                                                            |"
			aL[06]:=STR0053 //"| INSC.EST: ###########           C.N.P.J.: ##############                                                                                                    |2-OPERACOES SEM CREDITO DO IMPOSTO-ISENTAS OU NAO TRIBUTADAS|"
			aL[07]:=STR0054 //"|                                                                                                                                                             |                                                            |"
			aL[08]:=STR0055 //"| FOLHA: #######                   MES OU PERIODO/ANO: #######                                                                                                |3-OPERACOES SEM CREDITO DO IMPOSTO - OUTRAS                 |"
			aL[09]:=STR0056 //"|                                                                                                                                                             |                                                            |"		
			aL[10]:=STR0057 //"|                                                                                                                                                             |ST-CONTRIBUINTE-SUBSTITUIDO - ICMS NA FONTE                 |"
		Else
			If nSubDiv == 1 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| TRATA PARA ATENDER LEGISLACAO DE SERGIPE                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				If cMV_ESTADO == "SE"   
					aL[02]:=STR0071 //"|                                                                REGISTRO DE ENTRADAS MODELO P1                                                               |                  (*) CODIGO DE VALORES FISCAIS             |"	
				Else
					If lImp
						aL[02]:=STR0064 //"|                                                                  REGISTRO DE ENTRADAS # - P1                                                                |                  (*) CODIGO DE VALORES FISCAIS             |"
					Else
						aL[02]:=STR0003 //"|                                                                  REGISTRO DE ENTRADAS #                                                                     |                  (*) CODIGO DE VALORES FISCAIS             |"
					Endif 
				EndIf 
			ElseIf nSubDiv == 2
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| TRATA PARA ATENDER LEGISLACAO DE SERGIPE                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				If cMV_ESTADO == "SE"   
					aL[02]:=STR0073//"|                                                        LIVRO REGISTRO DE ENTRADAS ESTADUAIS MODELO - P1                                                     |                  (*) CODIGO DE VALORES FISCAIS             |"
				Else
					If lImp
						aL[02]:=STR0065//"|                                                            LIVRO REGISTRO DE ENTRADAS ESTADUAIS # - P1                                                      |                  (*) CODIGO DE VALORES FISCAIS             |"
					Else
						aL[02]:=STR0058 //"|                                                            LIVRO REGISTRO DE ENTRADAS ESTADUAIS #                                                           |                  (*) CODIGO DE VALORES FISCAIS             |"
					Endif
				EndIf 
			ElseIf nSubDiv == 3    

				If cMV_ESTADO == "SE"
					aL[02]:=STR0074 //"|                                                     LIVRO REGISTRO DE ENTRADAS INTERESTADUAIS - MODELO P1                                                   |                  (*) CODIGO DE VALORES FISCAIS             |"        
				Else 
					If lImp
						aL[02]:=STR0066 //"|                                                         LIVRO REGISTRO DE ENTRADAS INTERESTADUAIS # - P1                                                    |                  (*) CODIGO DE VALORES FISCAIS             |"        
					Else
						aL[02]:=STR0059 //"|                                                         LIVRO REGISTRO DE ENTRADAS INTERESTADUAIS #                                                         |                  (*) CODIGO DE VALORES FISCAIS             |"
					Endif 
				EndIf 

			Endif
			aL[03]:="|                                                                                                                                                               |------------------------------------------------------------|"
			aL[04]:=STR0004 //"| FIRMA: #############################                                                                                                                        |                                                            |"
			aL[05]:=STR0005 //"|                                                                                                                                                             |1-OPERACOES COM CREDITO DO IMPOSTO                          |" 
			aL[06]:=STR0006 //"| INSC.EST: ###########           C.N.P.J.: ##############                                                                                                    |                                                            |" 
			aL[07]:=STR0007 //"|                                                                                                                                                             |2-OPERACOES SEM CREDITO DO IMPOSTO-ISENTAS OU NAO TRIBUTADAS|" 
			If lLFisOrd
				aL[08]:=STR0060 //"| ORDEM/FOLHA: ###-E / #######     MES OU PERIODO/ANO: #######  
			ElseIf lImpPag
				aL[08]:=STR0070 //"| PÁGINA: #######                    MES OU PERIODO/ANO: #######                                                                                                                                                           |"
			Else
				aL[08]:=STR0008 //"| FOLHA: #######                   MES OU PERIODO/ANO: #######	                                                                                                                                                           |"
			Endif
			aL[09]:=STR0009 //"|                                                                                                                                                             |3-OPERACOES SEM CREDITO DO IMPOSTO - OUTRAS                 |" 
			aL[10]:="|                                                                                                                                                               |                                                            |"
		Endif
		aL[11]:="|============================================================================================================================================================================================================================|"
		aL[12]:=STR0010//"|        |                    DOCUMENTOS FISCAIS                      |                  |    CODIFICACAO      |        ICMS - VALORES FISCAIS                 |       IPI - VALORES FISCAIS             |                 |"
		aL[13]:="|          |------------------------------------------------------------|                  |---------------------|-----------------------------------------------|-----------------------------------------|                 |"
		aL[14]:=STR0011//"|DATA DE |ESPE |  SERIE  |         |DATA     |                   | UF |                  |              |      |COD|BASE DE CALCULO   |     |    IMPOSTO       |COD|BASE DE CALCULO   |    IMPOSTO       |                 |"
		aL[15]:=STR0012//"|ENTRADA |CIE  |SUB-SERIE| NUMERO  |DOCUMENTO| CODIGO DO EMITENTE|ORIG| VALOR CONTABIL   |   CONTABIL   |FISCAL|(*)|VL. DA OPERACAO   |ALIQ.|   CREDITADO      |(*)|VL. DA OPERACAO   |   CREDITADO      | OBSERVACOES     |"
		aL[16]:="|==========|=====+=========+=========+==========+==================+====|==================|==============+======|===+==================+=====+==================|===+==================+==================|=================|"
		aL[17]:="|##########|#####|   ###   |#########|##########|##################| ## |##################|##############|######| # |##################|#####|##################| # |##################|##################|#################|"
		aL[18]:="|# # # #   |# #####################################################| ## |##################|##############|######| # |##################|#####|##################| # |##################|##################|#################|"
	Else                                                                                                                                                                                                
		aL:=Array(20)
		aL[01]:="+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
		If nSubDiv == 1 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| TRATA PARA ATENDER LEGISLACAO DE SERGIPE                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If cMV_ESTADO == "SE"                                                                                                                                                                                                  
				aL[02]:=STR0072 //"|                                                                                             REGISTRO DE SAIDAS MODELO - P2                                                                                               |"
			Else
				If lImp
					aL[02]:=STR0067 //"|                                                                                                     REGISTRO DE SAIDAS # - P2                                                                                            |"
				Else
					aL[02]:=STR0013 //"|                                                                                                     REGISTRO DE SAIDAS #                                                                                                 |"		
				Endif 
			EndIf

		ElseIf nSubDiv == 2           

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| TRATA PARA ATENDER LEGISLACAO DE SERGIPE                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMV_ESTADO == "SE"                                                                                                                                                                                                  
				aL[02]:=STR0075 //"|                                                                                        LIVRO REGISTRO DE SAIDAS ESTADUAIS - MODELO P2                                                                                    |"
			Else
				If lImp
					aL[02]:=STR0068 //"|                                                                                             LIVRO REGISTRO DE SAIDAS ESTADUAIS # - P2                                                                                    |"
				Else
					aL[02]:=STR0061 //"|                                                                                             LIVRO REGISTRO DE SAIDAS ESTADUAIS #                                                                                         |"		
				Endif 
			EndIf 

		ElseIf nSubDiv == 3       

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| TRATA PARA ATENDER LEGISLACAO DE SERGIPE                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMV_ESTADO == "SE"                                                                                                                                                                                                  
				aL[02]:=STR0076 //"|                                                                                       LIVRO REGISTRO DE SAIDAS INTERESTADUAIS - MODELO P2                                                                                |"
			Else
				If lImp
					aL[02]:=STR0069 //"|                                                                                           LIVRO REGISTRO DE SAIDAS INTERESTADUAIS # - P2                                                                                 |"
				Else
					aL[02]:=STR0062 //"|                                                                                           LIVRO REGISTRO DE SAIDAS INTERESTADUAIS #                                                                                      |"				
				Endif   
			EndIf    

		Endif
		aL[03]:="|                                                                                                                                                                                                                          |"
		aL[04]:=STR0014 //"| FIRMA: #########################                                                                                                                                                                                         |"
		aL[05]:="|                                                                                                                                                                                                                          |"
		aL[06]:=STR0015 //"| INSC.EST: #########             C.N.P.J.: ##############                                                                                                                                                                 |"
		aL[07]:="|                                                                                                                                                                                                                          |"
		If lLFisOrd
			aL[08]:=STR0063 //"| ORDEM/FOLHA: ###-E / #######     MES OU PERIODO/ANO: #######  
		ElseIf lImpPag
			aL[08]:=STR0070 //"| PÁGINA: #######                    MES OU PERIODO/ANO: #######                                                                                                                                                           |"
		Else
			aL[08]:=STR0016 //"| FOLHA: #######                   MES OU PERIODO/ANO: #######	                                                                                                                                                           |"
		Endif
		aL[09]:="|                                                                                                                                                                                                                          |"
		aL[10]:="|                                                                                                                                                                                                                          |"
		aL[11]:="|==========================================================================================================================================================================================================================|"
		aL[12]:=STR0017 //"|         DOCUMENTOS FISCAIS               |                  |      CODIFICACAO          |                                      VALORES FISCAIS                                 |                                         |"
		aL[13]:=STR0018 //"|------------------------------------------|                  |---------------------------|--------------------------------------------------------------------------------------|                                         |"
		aL[14]:=STR0019 //"|     |     |                     |   |    |                  |                    |      |    |      OPERACOES COM DEBITO DO IMPOSTO      |   OPERACOES SEM DEBITO DO IMPOSTO   |                                         |"
		aL[15]:=STR0020 //"|     |SERIE|                     |   |    |                  |                    |      |ICMS|-------------------------------------------|-------------------------------------|                                         |"
		aL[16]:=STR0021 //"|ESPE | SUB-|                     |   | UF |      VALOR       |                    |      |    |     BASE DE      |     |     IMPOSTO      |    ISENTAS OU    |                  |                                         |"
		aL[17]:=STR0022 //"|CIE  |SERIE|       NUMERO        |DIA|DEST|     CONTABIL     |   CONTABIL         |FISCAL|IPI |     CALCULO      |ALIQ |     DEBITADO     |  NAO TRIBUTADAS  |      OUTRAS      |            OBSERVACOES                  |"
		aL[18]:="|=====+=====+=====================+===+====|==================|====================+======|====+==================+=====+==================|==================+==================|=========================================|"
		aL[19]:="|#####| ### |#####################| ##| ## |##################|####################| #### |####|##################|#####|##################|##################|##################|#########################################|"
		aL[20]:="|# #  |     |#####################| ##| ## |##################|####################| #### |####|##################|#####|##################|##################|##################|#########################################|"
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931Transp³Autor ³ Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime linhas de transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931Transp(lTotal)
	Local nTamTransp := Len(LivrArrayObs(nLargObs,aTransp))+7+If(lImpZer,3,0)
	//Pego o tamanho da Observação do aTransportar + 2 linhas que serão impressas nessa função caso seja Entrada ou 4 linhas caso seja Saida + 3 linhas se imprimir Linhas sem valor
	Default lTotal	:=	.F.

	nMaior:=0
	AEval(aTamNotas,{|x|nMaior:=Max(nMaior,x)})
	aTamNotas[2]:=nMaior
	nLinNec:=aTamNotas[2]

	//Se o tamanho da pagina for igual a linha + o tamanho do aTransportar devo imprimir o Transportar
	lTransp:=(nLimPag <= (nLin+nTamTransp))//Tamanho da pag. = numero da linha + tamanho a transpotar Ex: 58 = 40 + 18	

	//Se estou chamando a função R931Transp através de algum Totalizador posso imprimir pois a validação de tamanho já foi feita na função do Totalizador
	If lTotal
		lTransp:= .T.
	EndIf


	If lTransp
		nTamTransp:=nLin
		If nTipoMov==1

			aObs:=LivrArrayObs(nLargObs,aTransp)

			R931IniGrade()

			aGrade[1,1]:="1"
			aGrade[1,2]:=aTransp[ColF3("F3_BASEICM")]
			aGrade[1,3]:=aTransp[ColF3("F3_VALICM")]
			nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})
			aGrade[nx,1]:="2"
			aGrade[nx,2]:=aTransp[ColF3("F3_ISENICM")]
			nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})
			aGrade[nx,1]:="3"

			If aTransp[ColF3("F3_OUTRICM")]>0		
				aGrade[nx,2]:=aTransp[ColF3("F3_OUTRICM")]
			Endif
			If SF3->(FieldPos("F3_VL43080")) > 0
				If !Empty(aTransp[ColF3("F3_VL43080")])
					aGrade[nx,2]:=aTransp[ColF3("F3_VL43080")]
				EndIf
			EndIf	  	
			If SF3->(FieldPos("F3_VLINCMG")) > 0
				If !Empty(aTransp[ColF3("F3_VLINCMG")])
					aGrade[nx,2]:=aTransp[ColF3("F3_VLINCMG")]
				EndIf
			EndIf

			aGrade[1,4]:="1"
			aGrade[1,5]:=aTransp[ColF3("F3_BASEIPI")]
			aGrade[1,6]:=aTransp[ColF3("F3_VALIPI")]
			nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})
			aGrade[nx,4]:="2"
			aGrade[nx,5]:=aTransp[ColF3("F3_ISENIPI")]
			nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
			aGrade[nx,4]:="3"
			aGrade[nx,5]:=aTransp[ColF3("F3_OUTRIPI")]

			aDados:=Array(18)
			FmtLin(@aDados,aL[18],,,@nLin)
			aDados[6]:=STR0023 //"A TRANSPORTAR"
			aDados[8]:=aTransp[ColF3("F3_VALCONT")]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R931ImpGrade()

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTransp[ColF3("F3_BASERET")]
				If nColuna == 1 
					aDados[18]:=STR0001+Alltrim(Transform(aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[14]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO == "D"
						aDados[14]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
					Else
						aDados[18]:=STR0001+Alltrim(Transform(aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTransp[ColF3("F3_BASERET")]
				aDados[14]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[17],cPictVl,,@nLin)
			Endif
			nLinNec:=nLin-nTamTransp+If(lImpZer,1,0)
			aTamNotas[2]:=Max(aTamNotas[2],nLinNec)

			R931Filler()
			R931Cabec()
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aObs:=LivrArrayObs(nLargObs,aTransp)
			aDados:=Array(15)
			FmtLin(@aDados,aL[20],,,@nLin)
			aDados[3]:=STR0023 //"A TRANSPORTAR"
			aDados[6]:=aTransp[ColF3("F3_VALCONT")]
			aDados[9]:="ICMS"
			aDados[10]:=aTransp[ColF3("F3_BASEICM")]
			aDados[12]:=aTransp[ColF3("F3_VALICM")]
			aDados[13]:=aTransp[ColF3("F3_ISENICM")]
			aDados[14]:=aTransp[ColF3("F3_OUTRICM")]
			If SF3->(FieldPos("F3_VL43080")) > 0
				If !Empty(aTransp[ColF3("F3_VL43080")]) 
					aDados[14]:=aTransp[ColF3("F3_VL43080")]                           
				EndIf           
			EndIf
			If SF3->(FieldPos("F3_VLINCMG"))>0
				If !Empty(aTransp[ColF3("F3_VLINCMG")]) 
					aDados[14]:=aTransp[ColF3("F3_VLINCMG")]
				EndIf
			EndIf

			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			aDados[9]:="IPI"
			aDados[10]:=aTransp[ColF3("F3_BASEIPI")]
			aDados[12]:=aTransp[ColF3("F3_VALIPI")]
			aDados[13]:=aTransp[ColF3("F3_ISENIPI")]
			aDados[14]:=aTransp[ColF3("F3_OUTRIPI")]
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTransp[ColF3("F3_BASERET")]
				If nColuna == 1
					aDados[15]:=STR0001+Alltrim(Transform(aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[12]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO <> "D"
						aDados[12]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
					Else
						aDados[15]:=STR0001+Alltrim(Transform(aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTransp[ColF3("F3_BASERET")]
				aDados[12]:=aTransp[ColF3("F3_ICMSRET")]-aTransp[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif

			nLinNec:=nLin-nTamTransp+If(lImpZer,1,0)
			aTamNotas[2]:=Max(aTamNotas[2],nLinNec)

			R931Filler()
			R931Cabec()
		Endif
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931Totdia³Autor ³ Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total do dia                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931TotDia
	Local nX := 0
	Local nLinDia   := Len(LivrArrayObs(nLargObs,aTotDia))+If(nTipoMov==1,3,5)+If(lImpZer,3,0)
	Local nLinTrans := Len(LivrArrayObs(nLargObs,aTransp))+If(nTipoMov==1,2,4)+If(lImpZer,3,0)//Observações + Tam. Max. das linhas impressas a transportar é 2 ou 4 dependendo do tipo de movimento + 3 linhas caso imprima linhas sem valor
	Local nVlIncMG	:= 0
	lTotDia:=(dDiaAnt!=dDia)

	If (lTotDia .And. !Empty(dDia)) .Or. Eof()
		aTamNotas[3]:=Max(aTamNotas[3],If(nLin>=nLimPag,nLinNec+(nLin-nLimPag),nLinNec))
		nLinNec:=aTamNotas[3]

		//Se o tamanho da pagina for menor que as linhas do Totalizador do dia + as linhas do valor a Transportar 
		//devo imprimir as linhas do valor a Transportar primeiro e depois continuo a imprimir o Totalizador do dia.
		If nLimPag<nLin+nLinDia+nLinTrans
			R931Transp(.T.)
		Endif

		nTamTotDia:=nLin
		If nTipoMov==1

			aObs:=LivrArrayObs(nLargObs,aTotDia)

			R931IniGrade()

			If lImpZer.Or.(aTotDia[ColF3("F3_BASEICM")]>0.Or.aTotDia[ColF3("F3_VALICM")]>0)
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_BASEICM")] ==0
					aGrade[1,1]:=""
				Else 
					aGrade[1,1]:="1"
					aGrade[1,2]:=aTotDia[ColF3("F3_BASEICM")]
					aGrade[1,3]:=aTotDia[ColF3("F3_VALICM")]
				EndIf
			Else                                                                      
				aGrade[1,1]:=""
			Endif
			If lImpZer.Or.(aTotDia[ColF3("F3_ISENICM")]>0)
				nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_ISENICM")]==0
					aGrade[nx,1]:=""
				Else 
					aGrade[nx,1]:="2"
					aGrade[nx,2]:=aTotDia[ColF3("F3_ISENICM")]
				EndIf
			Endif
			If lImpZer.Or.aTotDia[ColF3("F3_OUTRICM")]>0
				nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_OUTRICM")]==0
					aGrade[nx,1]:=""
				Else 
					aGrade[nx,1]:="3"
					nVlIncMG += aTotDia[ColF3("F3_VLINCMG")]
					If aTotDia[ColF3("F3_OUTRICM")]>0
						aGrade[nx,2]:=aTotDia[ColF3("F3_OUTRICM")] + nVlIncMG
					Else
						If SF3->(FieldPos("F3_VLINCMG")) > 0
							If aTotDia[ColF3("F3_VLINCMG")]>0
								aGrade[nx,2]:=aTotDia[ColF3("F3_VLINCMG")]
							EndIf
						EndIf
						If SF3->(FieldPos("F3_VL43080")) > 0
							If aTotDia[ColF3("F3_VL43080")]>0
								aGrade[nx,2]:=aTotDia[ColF3("F3_VL43080")]
							Endif
						EndIf			
					EndIf
				Endif
			Endif
			If lImpZer.Or.(aTotDia[ColF3("F3_BASEIPI")]>0.Or.aTotDia[ColF3("F3_VALIPI")]>0)
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_BASEIPI")]==0
					aGrade[1,4]:=""
				Else
					aGrade[1,4]:="1"
					aGrade[1,5]:=aTotDia[ColF3("F3_BASEIPI")]
					aGrade[1,6]:=aTotDia[ColF3("F3_VALIPI")]
				EndIf
			Else
				aGrade[1,4]:=""
			Endif
			If lImpZer.Or.aTotDia[ColF3("F3_ISENIPI")]>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_ISENIPI")]==0
					aGrade[nx,4]:=""
				Else
					aGrade[nx,4]:="2"
					aGrade[nx,5]:=aTotDia[ColF3("F3_ISENIPI")]
				EndIf
			Endif
			If lImpZer.Or.aTotDia[ColF3("F3_OUTRIPI")]>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
				If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_OUTRIPI")]==0
					aGrade[nx,4]:=""
				Else
					aGrade[nx,4]:="3"
					aGrade[nx,5]:=aTotDia[ColF3("F3_OUTRIPI")]
				EndIf
			Endif

			aDados:=Array(18)
			FmtLin(@aDados,aL[18],,,@nLin)
			aDados[6]:=STR0024+StrZero(Day(dDiaAnt),2) //"TOTAL DO DIA "
			aDados[8]:=aTotDia[ColF3("F3_VALCONT")]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R931ImpGrade()

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTotDia[ColF3("F3_BASERET")]
				If nColuna == 1
					aDados[18]:=STR0001+Alltrim(Transform(aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[14] := aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO == "D"
						aDados[14] := aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
					Else
						aDados[18]:=STR0001+Alltrim(Transform(aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			Elseif (nColuna == 2 .Or. nColuna == 3) .And. aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTotDia[ColF3("F3_BASERET")]
				aDados[14]:= aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			Endif
			FmtLin(@aDados,aL[18],,,@nLin)
			nLinNec:=nLin-nTamTotDia+If(lImpZer,1,0)
			aTamNotas[3]:=Max(aTamNotas[3],nLinNec)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aObs:=LivrArrayObs(nLargObs,aTotDia)
			aDados:=Array(15)
			FmtLin(@aDados,aL[20],,,@nLin)
			aDados[3]:=STR0024+StrZero(Day(dDiaAnt),2) //"TOTAL DO DIA "

			If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_ISENICM")]==0 .And. aTotDia[ColF3("F3_OUTRICM")]==0
				aDados[9]:=""
			Else
				aDados[6]:=aTotDia[ColF3("F3_VALCONT")]
				aDados[9]:="ICMS"
				aDados[10]:=aTotDia[ColF3("F3_BASEICM")]
				aDados[12]:=aTotDia[ColF3("F3_VALICM")]
				aDados[13]:=aTotDia[ColF3("F3_ISENICM")]
				aDados[14]:=aTotDia[ColF3("F3_OUTRICM")] 
				If SF3->(FieldPos("F3_VL43080")) > 0
					If !Empty(aTotDia[ColF3("F3_VL43080")])
						aDados[14]:=aTotDia[ColF3("F3_VL43080")]		
					EndIf
				EndIf
				If SF3->(FieldPos("F3_VLINCMG")) > 0
					If !Empty(aTotDia[ColF3("F3_VLINCMG")])
						aDados[14]:=aTotDia[ColF3("F3_VLINCMG")]		
					EndIf
				EndIf
			EndIf
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			If aTotDia[ColF3("F3_ALIQICM")]==0 .And. aTotDia[ColF3("F3_ISENIPI")]==0 .And. aTotDia[ColF3("F3_OUTRIPI")]==0
				aDados[9]:=""
			Else
				aDados[9]:="IPI"
				aDados[10]:=aTotDia[ColF3("F3_BASEIPI")]
				aDados[12]:=aTotDia[ColF3("F3_VALIPI")]
				aDados[13]:=aTotDia[ColF3("F3_ISENIPI")]
				aDados[14]:=aTotDia[ColF3("F3_OUTRIPI")]
			EndIf
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro).and. aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTotDia[ColF3("F3_BASERET")]
				If nColuna == 1
					aDados[15]:=STR0001+Alltrim(Transform(aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[12]:=aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO <> "D"
						aDados[12]:=aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
					Else
						aDados[15]:=STR0001+Alltrim(Transform(aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTotDia[ColF3("F3_BASERET")]
				aDados[12]:=aTotDia[ColF3("F3_ICMSRET")]-aTotDia[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif
			FmtLin(@aDados,aL[20],,,@nLin)
			nLinNec:=nLin-nTamTotDia+If(lImpZer,1,0)
			aTamNotas[3]:=Max(aTamNotas[3],nLinNec)
		Endif
	Endif
	If lTotDia
		For nX := 1 to Len(aTotDia)
			Do Case
				Case ValType(aTotDia[nX]) == "C"
				aTotDia[nX] := ""
				Case ValType(aTotDia[nX]) == "N"
				aTotDia[nX] := 0
				OtherWise
				aTotDia[nX] := Nil				
			End Case
		Next nX		
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931TotMes³Autor ³ Juan Jose Pereira     ³ Data ³ 18.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total do Mes                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931TotMes
	Local xx 		:= 1
	Local nPosicao 	:= 0                                                                            
	Local nProcFil	:= mv_par31
	Local nRecBrutA	:= 0
	Local nRecBrutM	:= 0
	Local nPercent	:= GetNewPar("MV_PERCRJ",0) // Percentual Aliquota Simples RJ
	Local nTaxa		:= mv_par35
	Local cFilDe	:= mv_par32
	Local cFilAte	:= mv_par33        
	Local aArea		:= GetArea()
	Local aAreaSm0 	:= SM0->(GetArea())
	Local aICMSDev	:= {}
	Local nLinMes   := Len(LivrArrayObs(nLargObs,aTotMes))+3+If(lImpZer,3,0)//Observações + Tam. Max. da totalizacao do mes 3 + 3 linhas caso imprima linhas sem valor
	Local nLinTrans := Len(LivrArrayObs(nLargObs,aTransp))+If(nTipoMov==1,2,4)+If(lImpZer,3,0)//Observações + Tam. Max. das linhas impressas a transportar é 2 ou 4 dependendo do tipo de movimento + 3 linhas caso imprima linhas sem valor
	Local nVlIncMG	:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o processamento e centralizado, imprimindo mais de uma filial³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nProcFil <> 1
		cFilDe 	:= cFilAnt
		cFilAte	:= cFilAnt
	Endif      

	SM0->(dbSeek(cEmpAnt+cFilDe,.T.))

	********************* CIAP **********************
	If lEmiteCiap
		nPosicao :=Ascan((cArqTemp)->(dbstruct()),{ |x| ( "F3_VALICM" $ x[1] ) })
		if nTipoMov==1 .and. lTotMes
			If nLin>=nLimPag.and.lImpMes
				R931Transp()
			Endif

			dData := LastDay(MV_PAR01)
			SFA->(dbSetOrder(2))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime atraves das filiais selecionadas para o processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Do While !SM0->(Eof()) .And. SM0->M0_CODIGO+SM0->M0_CODFIL <= cEmpAnt+cFilAte

				cFilAnt	:= SM0->M0_CODFIL

				If SFA->(dbSeek(xFilial("SFA")+dTos( dData )))
					While SFA->(!EOF()) .and. SFA->FA_FILIAL == xFilial("SFA") .and. Dtos(SFA->FA_DATA)== dTos(ddata)
						If ( SFA->FA_TIPO == "1" ) .and. (SFA->FA_CREDIT =="1")  			      
							cMensagem:=Trim("Credito ICMS Ativo")+If(lColCiap,PADL(Transform(SFA->FA_VALOR,"@E 9,999,999.99"),21),"")
							For xx:=1 to MlCount(cMensagem,nLargObs)
								AADD(aObs,{MemoLine(cMensagem,nLargObs,xx),.T.})
							Next xx

							SF9->(dbSeek(xFilial()+SFA->FA_CODIGO))
							R931IniGrade()
							aGrade[1,1]:="1"
							If !lColCiap
								aGrade[1,3]:=SFA->FA_VALOR
							Endif
							nCredAtivo  +=SFA->FA_VALOR

							aDados:=Array(18)				

							If nLin>=nLimPag
								R931Filler()
								R931Cabec()
							Endif

							FmtLin(@aDados,aL[18],,,@nLin)
							aDados[10]	:= SF9->F9_CFOENT
							R931ImpGrade()
							nPosObs:=Ascan(aObs,{|x|x[2]})
							While nPosObs>0
								R931LoadObs()
								If nPosObs>0
									FmtLin(@aDados,aL[17],cPictVl,,@nLin)
								Endif
							Enddo
						EndIf				
						SFA->(dBSkip())
					EndDo
				Endif
				SM0->(dbSkip())	     
			Enddo
			aTotMes[nPosicao] +=nCredAtivo
		EndIf
	Endif   
	******************* CIAP FIM *********************
	If lTotMes .and. lImpMes

		//Se o tamanho da pagina for menor que as linhas do Totalizador Mensal + as linhas do valor a Transportar 
		//devo imprimir as linhas do valor a Transportar primeiro e depois continuo a imprimir o Totalizador Mensal.
		If nLimPag<nLin+nLinMes+nLinTrans
			R931Transp(.T.)
		Endif

		If nTipoMov==1

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tam. Max. da totalizacao do mes - 3    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nLin+3)>=nLimPag
				R931Filler()
				R931Cabec()
			Endif

			aObs:=LivrArrayObs(nLargObs,aTotMes)

			R931IniGrade()
			If aTotMes[ColF3("F3_ALIQICM")]==0 .And. aTotMes[ColF3("F3_BASEICM")]==0
				aGrade[1,1]:=""
			Else 
				aGrade[1,1]:="1"
				aGrade[1,2]:=aTotMes[ColF3("F3_BASEICM")]
				aGrade[1,3]:=aTotMes[ColF3("F3_VALICM")]
			EndIf	
			nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})

			If aTotMes[ColF3("F3_ALIQICM")]==0 .And. aTotMes[ColF3("F3_ISENICM")]==0
				aGrade[nx,1]:=""
			Else
				aGrade[nx,1]:="2"
				aGrade[nx,2]:=aTotMes[ColF3("F3_ISENICM")]
			EndIf	
			nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})

			If aTotMes[ColF3("F3_ALIQICM")]==0 .And. aTotMes[ColF3("F3_OUTRICM")]==0
				aGrade[nx,1]:=""
			Else
				aGrade[nx,1]:="3"
				nVlIncMG += aTotMes[ColF3("F3_VLINCMG")]
				If aTotMes[ColF3("F3_OUTRICM")]>0
					aGrade[nx,2]:=aTotMes[ColF3("F3_OUTRICM")] + nVlIncMG
				Else
					If SF3->(FieldPos("F3_VLINCMG")) > 0        
						If aTotMes[ColF3("F3_VLINCMG")]>0
							aGrade[nx,2]:=aTotMes[ColF3("F3_VLINCMG")]
						EndIf
					Endif 
					If SF3->(FieldPos("F3_VL43080")) > 0
						If !Empty(aTotMes[ColF3("F3_VL43080")])
							aGrade[nx,2]:=aTotMes[ColF3("F3_VL43080")]		 
						EndIf
					Endif		                
				Endif 
			EndIf

			If aTotMes[ColF3("F3_ALIQICM")]==0 .And. aTotMes[ColF3("F3_BASEIPI")]==0 .And. aTotMes[ColF3("F3_OUTRIPI")]==0
				aGrade[1,4]:=""
			Else
				aGrade[1,4]:="1"
				aGrade[1,5]:=aTotMes[ColF3("F3_BASEIPI")]
				aGrade[1,6]:=aTotMes[ColF3("F3_VALIPI")]
			EndIf	
			nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})

			If aTotMes[ColF3("F3_ALIQICM")]==0 .And. aTotMes[ColF3("F3_ISENIPI")]==0 .And. aTotMes[ColF3("F3_OUTRIPI")]==0
				aGrade[nx,4]:=""
			Else	
				aGrade[nx,4]:="2"
				aGrade[nx,5]:=aTotMes[ColF3("F3_ISENIPI")]
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
				aGrade[nx,4]:="3"
				aGrade[nx,5]:=aTotMes[ColF3("F3_OUTRIPI")]
			EndIf
			aDados:=Array(18)
			FmtLin(@aDados,aL[18],,,@nLin)
			aDados[6]:=STR0025 //"TOTAL DO MES"
			aDados[8]:=aTotMes[ColF3("F3_VALCONT")]

			If nTipoMov==5
				If Alltrim(cMV_ESTADO) == "SP"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quando optante pelo Simples Paulista, o registro de entradas deve mostrar as operacoes de saida³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cMensagem := "Valor Total Operacoes Saídas " + Transform(CalcRecBru(FirstDay(dDiaAnt),LastDay(dDiaAnt)),"@E 9,999,999.99")
					For xx:=1 to MlCount(cMensagem,nLargObs)
						AADD(aObs,{MemoLine(cMensagem,nLargObs,xx),.T.})
					Next xx
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R931ImpGrade()

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				Endif
			End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro).and. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTotMes[ColF3("F3_BASERET")]
				if nColuna == 1
					aDados[18]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[14]:= aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO == "D"
						aDados[14]:= aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
					Else
						aDados[18]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				EndIf
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			Elseif (nColuna == 2 .Or. nColuna == 3) .And. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aTotMes[ColF3("F3_BASERET")]
				aDados[14]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			Endif
			FmtLin(@aDados,aL[18],,,@nLin)
		Else
			If (nLin+3)>=nLimPag
				R931Filler()
				R931Cabec()
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aObs:=LivrArrayObs(nLargObs,aTotMes)
			aDados:=Array(15)
			FmtLin(@aDados,aL[20],,,@nLin)
			aDados[3]:=STR0025 //"TOTAL DO MES"
			If aTotMes[ColF3("F3_ALIQICM")]+aTotMes[ColF3("F3_BASEICM")]+aTotMes[ColF3("F3_VALICM")]+aTotMes[ColF3("F3_ISENICM")]+aTotMes[ColF3("F3_OUTRICM")] ==0
				aDados[9]:=""
			Else
				aDados[6]:=aTotMes[ColF3("F3_VALCONT")]
				aDados[9]:="ICMS"
				aDados[10]:=aTotMes[ColF3("F3_BASEICM")]
				aDados[12]:=aTotMes[ColF3("F3_VALICM")]
				aDados[13]:=aTotMes[ColF3("F3_ISENICM")]
				aDados[14]:=aTotMes[ColF3("F3_OUTRICM")]
				If SF3->(FieldPos("F3_VL43080")) > 0
					If !Empty(aTotMes[ColF3("F3_VL43080")])
						aDados[14]:=aTotMes[ColF3("F3_VL43080")]
					EndIf
				EndIf
				If aTotMes[ColF3("F3_ALIQICM")]+aTotMes[ColF3("F3_BASEIPI")]+aTotMes[ColF3("F3_VALIPI")]+aTotMes[ColF3("F3_ISENIPI")]+aTotMes[ColF3("F3_OUTRIPI")]==0
					If !Empty(aTotMes[ColF3("F3_VLINCMG")])
						aDados[14]:=aTotMes[ColF3("F3_VLINCMG")]
					EndIf
				EndIf
			EndIf
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			If aTotMes[ColF3("F3_ALIQICM")]==0 
				aDados[9]:=""
			Else
				aDados[9]:="IPI"
				aDados[10]:=aTotMes[ColF3("F3_BASEIPI")]
				aDados[12]:=aTotMes[ColF3("F3_VALIPI")]
				aDados[13]:=aTotMes[ColF3("F3_ISENIPI")]
				aDados[14]:=aTotMes[ColF3("F3_OUTRIPI")]
			EndIf
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)

			If nModelo == 5
				If Alltrim(cMV_ESTADO) == "RJ"				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quando optante pelo Simples RJ, o registro de saídas deve mostrar a Receita Bruta e o ICMS Dev.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dDtRecIni	:= Ctod("01/01/"+ Str(Year(dDtIni)-1,4))
					dDtRecFim	:= Ctod("31/12/"+ Str(Year(dDtIni)-1,4))

					nRecBrutA 	:= CalcRBruta(dDtRecIni, dDtRecFim)     
					nRecBrutM	:= CalcRBruta(dDtIni, dDtFim)       
					aICMSDev	:= CalcImpost(nRecBrutA, nRecBrutM, nTaxa)

					cMensagem := STR0046 + Transform((nRecBrutM),"@E 9,999,999.99") //"Receita Bruta do período .... R$ "
					For xx:=1 to MlCount(cMensagem,nLargObs)
						AADD(aObs,{MemoLine(cMensagem,nLargObs,xx),.T.})
					Next xx        

					If (aICMSDev[1][3])$("Regime Simplificado Especial")
						cMensagem := STR0047 + Alltrim(Str(nPercent))+ STR0048 + Transform((aICMSDev[1][1]),"@E 9,999,999.99") //"ICMS devido (" # "%)............. R$ "
					Else	
						cMensagem := STR0049 + Transform((aICMSDev[1][1]),"@E 9,999,999.99") //"ICMS devido ................. R$ "      
					Endif

					For xx:=1 to MlCount(cMensagem,nLargObs)
						AADD(aObs,{MemoLine(cMensagem,nLargObs,xx),.T.})
					Next xx  
				Endif
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R931ImpGrade()

			FmtLin(@aDados,aL[20],cPictVl,,@nLin)

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				Endif
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro).and. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTotMes[ColF3("F3_BASERET")]
				If nColuna == 1
					aDados[15]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[12]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO <> "D"
						aDados[12]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
					Else
						aDados[15]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aTotMes[ColF3("F3_BASERET")]
				aDados[12]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif
			FmtLin(@aDados,aL[20],,,@nLin)
		Endif
	Else
		If lTotMes
			R931Filler()
		Endif
	Endif
	If lTotMes
		R931Filler()
		For xx := 1 to Len(aTransp)
			If ValType(aTransp[xx]) == "N"
				aTransp[xx] := 0
			Else
				aTransp[xx] := "NULL"
			Endif
		Next

		For xx := 1 to Len(aTotMes)
			If ValType(aTotMes[xx]) == "N"
				aTotMes[xx] := 0
			Else
				aTotMes[xx] := "NULL"
			Endif
		Next

		For xx := 1 to Len(aTamNotas)
			If ValType(aTamNotas[xx]) == "N"
				aTamNotas[xx] := 0
			Else
				aTamNotas[xx] := "NULL"
			Endif
		Next
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a filial e area corrente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aAreaSm0)
	cFilAnt	:= SM0->M0_CODFIL
	RestArea(aArea)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931TotPer³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total do periodo de apuracao                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931TotPer
	Local nCntFor :=1
	Local nLinICM   := Len(LivrArrayObs(nLargObs,aTotPerIcm))+If(nTipoMov==1,3,3)+If(lImpZer,3,0)
	Local nLinIPI   := Len(LivrArrayObs(nLargObs,aTotPerIPI))+If(nTipoMov==1,2,2)+If(lImpZer,3,0)
	Local nLinTrans := Len(LivrArrayObs(nLargObs,aTransp))+If(nTipoMov==1,2,4)+If(lImpZer,3,0)//Observações + Tam. Max. das linhas impressas a transportar é 2 ou 4 dependendo do tipo de movimento + 3 linhas caso imprima linhas sem valor
	Local nVlIncMG	:= 0
	nLinNec2:=0


	If lTotPerICM
		aTamNotas[4]:=Max(aTamNotas[4],nLinNec)
		nLinNec2:=nLinNec2+aTamNotas[4]
	Endif
	If lTotPerIPI
		aTamNotas[5]:=Max(aTamNotas[5],nLinNec)
		nLinNec2:=nLinNec2+aTamNotas[5]
	Endif

	If lTotPerICM.or.lTotPerIPI
		nLinNec:=nLinNec2


		//Se o tamanho da pagina for menor que as linhas do Totalizador do ICM + as linhas do valor a Transportar 
		//devo imprimir as linhas do valor a Transportar primeiro e depois continuo a imprimir o Totalizador do ICM.
		If lTotPerICM
			If nLimPag<nLin+nLinICM+nLinTrans
				R931Transp(.T.)
			Endif
		EndIf
		//Se o tamanho da pagina for menor que as linhas do Totalizador do IPI + as linhas do valor a Transportar 
		//devo imprimir as linhas do valor a Transportar primeiro e depois continuo a imprimir o Totalizador do IPI.
		If lTotPerIPI
			If nLimPag<nLin+nLinIPI+nLinTrans
				R931Transp(.T.)
			Endif
		EndIf

		If nTipoMov==1
			aObs:={}

			R931IniGrade()

			If lTotPerIcm
				aObs := LivrArrayObs(nLargObs,aTotPerIcm)
				If (aTotPerIcm[ColF3("F3_BASEICM")]>0.Or.aTotPerIcm[ColF3("F3_VALICM")]>0)
					aGrade[1,1]:="1"
					aGrade[1,2]:=aTotPerIcm[ColF3("F3_BASEICM")]
					aGrade[1,3]:=aTotPerIcm[ColF3("F3_VALICM")]
				Else
					aGrade[1,1]:=If(!lImpZer,"","1")
				Endif

				If aTotPerIcm[ColF3("F3_ISENICM")]>0
					nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})
					aGrade[1,1]:="2"
					aGrade[1,2]:=aTotPerIcm[ColF3("F3_ISENICM")]
				Endif

				nVlIncMG += aTotPerIcm[ColF3("F3_VLINCMG")]

				If aTotPerIcm[ColF3("F3_OUTRICM")]>0
					nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})
					aGrade[1,1]:="3"
					aGrade[1,2]:=aTotPerIcm[ColF3("F3_OUTRICM")] + nVlIncMG
				Else
					If SF3->(FieldPos("F3_VL43080")) > 0
						If aTotPerIcm[ColF3("F3_VL43080")]>0
							aGrade[1,2]:=aTotPerIcm[ColF3("F3_VL43080")]
						EndIf
					Endif
					If SF3->(FieldPos("F3_VLINCMG")) > 0
						If aTotPerIcm[ColF3("F3_VLINCMG")]>0
							aGrade[1,2]:=aTotPerIcm[ColF3("F3_VLINCMG")]
						Endif
					EndIf
				Endif
			Endif

			If lTotPerIPI
				If (aTotPerIPI[ColF3("F3_BASEIPI")]>0 .Or.aTotPerIPI[ColF3("F3_VALIPI")]>0)
					aGrade[1,4]:="1"
					aGrade[1,5]:=aTotPerIPI[ColF3("F3_BASEIPI")]
					aGrade[1,6]:=aTotPerIPI[ColF3("F3_VALIPI")]
				Else
					aGrade[1,4]:=If(!lImpZer,"","1")
				Endif

				If aTotPerIPI[ColF3("F3_ISENIPI")]>0
					nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})
					aGrade[1,4]:="2"
					aGrade[1,5]:=aTotPerIPI[ColF3("F3_ISENIPI")]
				Endif

				If aTotPerIPI[ColF3("F3_OUTRIPI")]>0
					nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
					aGrade[1,4]:="3"
					aGrade[1,5]:=aTotPerIPI[ColF3("F3_OUTRIPI")]
				Endif

			Endif

			aDados:=Array(18)

			If lTotPerICM .Or. lTotPerIPI
				FmtLin(@aDados,aL[18],,,@nLin)
				aDados[6]:=STR0026 //"TOTAL DO PERIODO "
				If lTotPerIcm
					aDados[8]:=aTotPerICM[ColF3("F3_VALCONT")]
				Endif
				If lTotPerIPI
					aDados[8]:=aTotPerIPI[ColF3("F3_VALCONT")]
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Linhas de detalhe              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				R931ImpGrade()

				nPosObs:=Ascan(aObs,{|x|x[2]})
				While nPosObs>0
					R931LoadObs()
					If nPosObs>0
						FmtLin(@aDados,aL[18],cPictVl,,@nLin)
					Endif
				End
			Endif

			aDados:=Array(18)

			nTamTotPer:=nLin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTotPerICM
				If !Empty(cTitLivro).and. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
					aDados[11]:="ST"
					aDados[12]:=aTotMes[ColF3("F3_BASERET")]
					if nColuna == 1
						aDados[18]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					ElseIf nColuna == 2
						aDados[14]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
					ElseIf nColuna == 3
						If F3_TIPO == "D"
							aDados[14]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
						Else
							aDados[18]:=STR0001+Alltrim(Transform(aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
						Endif   
					endif
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]>0
					aDados[11]:="ST"
					aDados[12]:=aTotMes[ColF3("F3_BASERET")]
					aDados[14]:=aTotMes[ColF3("F3_ICMSRET")]-aTotMes[ColF3("F3_OBSSOL")]
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				Endif
			Endif
			If lTotPerICM
				nLinNec:=nLin-nTamTotPer
				aTamNotas[4]:=Max(aTamNotas[4],nLinNec)
			Endif
			If lTotPerIPI
				nLinNec:=nLin-nTamTotPer
				aTamNotas[5]:=Max(aTamNotas[5],nLinNec)
			Endif
			FmtLin(@aDados,aL[18],,,@nLin)
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTamTotPer:=nLin
			aObs:={}
			aDados:=Array(15)
			aDados[3]:=STR0027 //"TOTAL DO PERIODO"
			If lTotPerICM
				aObs:=LivrArrayObs(nLargObs,aTotPerICM)
				aDados[6]:=aTotPerICM[ColF3("F3_VALCONT")]
				aDados[9]:="ICMS"
				aDados[10]:=aTotPerICM[ColF3("F3_BASEICM")]
				aDados[12]:=aTotPerICM[ColF3("F3_VALICM")]
				aDados[13]:=aTotPerICM[ColF3("F3_ISENICM")]
				aDados[14]:=aTotPerICM[ColF3("F3_OUTRICM")]
				If SF3->(FieldPos("F3_VL43080")) > 0
					If !Empty(aTotPerICM[ColF3("F3_VL43080")])
						aDados[14]:=aTotPerICM[ColF3("F3_VL43080")]
					EndIf           
				EndIf
				If SF3->(FieldPos("F3_VLINCMG")) > 0
					If !Empty(aTotPerICM[ColF3("F3_VLINCMG")])
						aDados[14]:=aTotPerICM[ColF3("F3_VLINCMG")]
					EndIf           
				EndIf
				R931LoadObs()
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif
			If lTotPerIPI
				aDados[6]:=aTotPerIPI[ColF3("F3_VALCONT")]
				aDados[9]:="IPI"
				aDados[10]:=aTotPerIPI[ColF3("F3_BASEIPI")]
				aDados[12]:=aTotPerIPI[ColF3("F3_VALIPI")]
				aDados[13]:=aTotPerIPI[ColF3("F3_ISENIPI")]
				aDados[14]:=aTotPerIPI[ColF3("F3_OUTRIPI")]
				R931LoadObs()
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif
			If lTotPerICM
				nPosObs:=Ascan(aObs,{|x|x[2]})
				While nPosObs>0
					R931LoadObs()
					If nPosObs>0
						FmtLin(@aDados,aL[20],cPictVl,,@nLin)
					Endif
				End
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTotPerICM
				If !Empty(cTitLivro) .And. aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")]>0
					aDados[9]:="ST"
					aDados[10]:=aTotPerICM[ColF3("F3_BASERET")]
					if nColuna == 1
						aDados[15]:=STR0001+Alltrim(Transform(aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					ElseIf nColuna == 2
						aDados[12]:=aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")]
					ElseIf nColuna == 3
						If F3_TIPO <> "D"
							aDados[12]:=aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")]
						Else
							aDados[15]:=STR0001+Alltrim(Transform(aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
						Endif   
					Endif
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")]>0
					aDados[9]:="ST"
					aDados[10]:=aTotPerICM[ColF3("F3_BASERET")]
					aDados[12]:=aTotPerICM[ColF3("F3_ICMSRET")]-aTotPerICM[ColF3("F3_OBSSOL")]
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				Endif
			EndIf
			FmtLin(@aDados,aL[20],,,@nLin)
			If lTotPerICM
				nLinNec:=nLin-nTamTotPer
				aTamNotas[4]:=Max(aTamNotas[4],nLinNec)
			Endif
			If lTotPerIPI
				nLinNec:=nLin-nTamTotPer
				aTamNotas[5]:=Max(aTamNotas[5],nLinNec)
			Endif
		Endif
		If lTotPerICM.Or.!(Month(dDia)==Month(dDiaAnt))
			For nCntFor := 1 to Len(aTotPerICM)
				If ValType(aTransp[nCntFor]) == "N"
					aTotPerICM[nCntFor] := 0
				Else
					aTotPerICM[nCntFor] := "NULL"
				Endif
			Next
			nSvApurICM:=DefPeriodo(dDia,nApurICM)
		Endif
		If lTotPerIPI.Or.!(Month(dDia)==Month(dDiaAnt))
			For nCntFor := 1 to Len(aTotPerIPI)
				If ValType(aTotPerIPI[nCntFor]) == "N"
					aTotPerIPI[nCntFor] := 0
				Else
					aTotPerIPI[nCntFor] := "NULL"
				Endif
			Next
			nSvApurIPI:=DefPeriodo(dDia,nApurIPI)
		Endif
	Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931ResCfo³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Resumo por CFO                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931ResCfo

	Local i :=0
	Local cChave3	:= ""
	Local nPosCFOZer := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ordena CFOs³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aResCFO := Asort(aResCFO,,,{|x,y|x[ColF3("F3_CFO")]<y[ColF3("F3_CFO")]})

	If Len(aResCFO)==0 .Or. !(lTotPerIcm .Or. lTotPerIPI)
		Return
	Endif

	aCFOS:={STR0028,; //"1.00 ENTRADAS DO ESTADO"
	STR0029,; //"2.00 ENTRADAS DE FORA DO ESTADO"
	STR0030,; //"3.00 ENTRADAS DO EXTERIOR"
	"",;
	STR0031,; //"5.00 SAIDAS PARA O ESTADO"
	STR0032,; //"6.00 SAIDAS PARA FORA DO ESTADO"
	STR0033} //"7.00 SAIDAS PARA O EXTERIOR"

	cSvCFO:="X"

	If nLin<nLimPag
		R931Filler()
	Endif   

	nLin:=80
	For i:=1 to Len(aResCFO)
		If nLin>=nLimPag
			R931Filler()
			R931Cabec()
		EndIf

		aObs:=LivrArrayObs(nLargObs,aResCFO[i])
		cCFO:=Trim(aResCFO[i,ColF3("F3_CFO")])

		If nTipoMov==1
			If i==1
				FmtLin(@aDados,aL[18],,,@nLin)
				aDados[6]:=STR0034 //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL DE OPERACAO"
				FmtLin(@aDados,aL[18],,,@nLin)
				aDados[6]:="==============================================================="
				FmtLin(@aDados,aL[18],,,@nLin)
			EndIf

			If lImpZer .And. (nLin+4)>=nLimPag
				R931Filler()
				R931Cabec()
			Endif

			R931IniGrade()

			nPosCFOZer := aScan(aResCFOZer, {|x| x[ColF3("F3_CFO")] == aResCFO[i,ColF3("F3_CFO")]})

			If (aResCFO[i,ColF3("F3_BASEICM")] > 0 .Or. aResCFO[i,ColF3("F3_VALICM")] > 0) 
				aGrade[1,1]:="1"
				aGrade[1,2]:=aResCFO[i,ColF3("F3_BASEICM")]
				aGrade[1,3]:=aResCFO[i,ColF3("F3_VALICM")]
			Else
				aGrade[1,1]:=If(!lImpZer,"","1")

				If nPosCFOZer > 0 .And. aResCFOZer[nPosCFOZer,ColF3("F3_VALCONT")] > 0
					aGrade[1,7] := aResCFOZer[nPosCFOZer,ColF3("F3_VALCONT")]
				EndIf
			Endif

			If aResCFO[i,ColF3("F3_ISENICM")] > 0
				nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","2")})
				aGrade[nx,1]:="2"
				aGrade[nx,2]:=aResCFO[i,ColF3("F3_ISENICM")]
			Endif

			nx:=Ascan(aGrade,{|x|x[1]==If(!lImpZer,"","3")})  
			aGrade[nx,1]:="3"

			If aResCFO[i,ColF3("F3_OUTRICM")] > 0
				aGrade[nx,2]:=aResCFO[i,ColF3("F3_OUTRICM")]
			Endif

			If SF3->(FieldPos("F3_VL43080")) > 0
				If aResCFO[i,ColF3("F3_VL43080")] > 0
					aGrade[nx,2]:=aResCFO[i,ColF3("F3_VL43080")]		        
				Endif

			EndIf 

			If SF3->(FieldPos("F3_VLINCMG")) > 0
				If aResCFO[i,ColF3("F3_VLINCMG")] > 0
					aGrade[nx,2]:=aResCFO[i,ColF3("F3_VLINCMG")]
				Endif
			Endif

			// Colunas IPI

			If (aResCFO[i,ColF3("F3_BASEIPI")] > 0 .Or. aResCFO[i,ColF3("F3_VALIPI")] > 0)
				aGrade[1,4]:="1"
				aGrade[1,5]:=aResCFO[i,ColF3("F3_BASEIPI")]
				aGrade[1,6]:=aResCFO[i,ColF3("F3_VALIPI")]
			Else
				aGrade[1,4]:=If(!lImpZer,"","1")
			Endif

			If aResCFO[i,ColF3("F3_ISENIPI")]>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","2")})
				aGrade[nx,4]:="2"
				aGrade[nx,5]:=aResCFO[i,ColF3("F3_ISENIPI")]
			Endif

			If aResCFO[i,ColF3("F3_OUTRIPI")]>0
				nx:=Ascan(aGrade,{|x|x[4]==If(!lImpZer,"","3")})
				aGrade[nx,4]:="3"
				aGrade[nx,5]:=aResCFO[i,ColF3("F3_OUTRIPI")]
			Endif

			aDados:=Array(18)
			If !(Substr(cCFO,1,1)==cSvCFO).and.!(ALLTRIM(cCFO)$"TTT") .And. !Empty (cCfo)
				FmtLin(@aDados,aL[18],,,@nLin)
				cSvCFO:=Substr(cCFO,1,1)
				aDados[6]:=If(cSvCFO="0",,aCFOS[Val(cSvCFO)])
				FmtLin(@aDados,aL[18],,,@nLin)
				aDados[6]:=Replic("=",If(cSvCFO="0",3,Len(aCFOS[Val(cSvCFO)])))
				FmtLin(@aDados,aL[18],,,@nLin)
			Endif

			If (nLin+4)>=nLimPag
				R931Filler()
				R931Cabec()
			Endif

			If ("TT"$cCFO)
				FmtLin(@aDados,aL[18],,,@nLin)
				aDados[6]:=If(ALLTRIM(cCFO)=="TTT",STR0035,STR0036) //"TOTAL"###"SUB-TOTAL"
			Else
				aDados[10]:=TransForm(cCFO,PESQPICT("SF3","F3_CFO"))
			Endif

			aDados[8]:=aResCFO[i,ColF3("F3_VALCONT")]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Linhas de detalhe              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R931ImpGrade()

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[18],cPictVl,,@nLin)
				Endif
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aResCFO[i,ColF3("F3_BASERET")]
				if nColuna == 1
					aDados[18]:=STR0001+Alltrim(Transform(aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[14]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO == "D"
						aDados[14]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
					Else
						aDados[18]:=STR0001+Alltrim(Transform(aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			ElseIf (nColuna == 2 .Or. nColuna == 3) .And. aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]>0
				aDados[11]:="ST"
				aDados[12]:=aResCFO[i,ColF3("F3_BASERET")]
				aDados[14]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[18],cPictVl,,@nLin)
			Endif
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controla a impressao de CFO's de Saida.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Val(Substr(cCFO,1,1))<5 .AND. !(ALLTRIM(cCFO)=="TTT")
				Loop
			Endif                      
			If i==1
				If mv_par27 == 1 .And. nTotIcmDeb > 0
					FmtLin(@aDados,aL[20],,,@nLin)
					aDados[15]:= STR0042+Transform(nTotIcmDeb,PESQPICT("SF3","F3_ICMSRET")) //"ICMS A SER DEBITADO: "
					FmtLin(@aDados,aL[20],,,@nLin)
				Endif

				FmtLin(@aDados,aL[20],,,@nLin)
				aDados[3]:=STR0034 //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL DE OPERACAO"
				FmtLin(@aDados,aL[20],,,@nLin)
				aDados[3]:="==============================================================="
				FmtLin(@aDados,aL[20],,,@nLin)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria Array com mensagens a serem impressas na coluna de Observacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDados:=Array(15)

			If !(Substr(cCFO,1,1)==cSvCFO).and.!(ALLTRIM(cCFO)=="TTT")
				If (nLin+3)>=nLimPag
					R931Filler()
					R931Cabec()
				Endif
				FmtLin(@aDados,aL[20],,,@nLin)
				cSvCFO:=Substr(cCFO,1,1)
				aDados[3]:=If(cSvCFO="0",,aCFOS[Val(cSvCFO)])
				FmtLin(@aDados,aL[20],,,@nLin)
				aDados[3]:=Replic("=",If(cSvCFO="0",3,Len(aCFOS[Val(cSvCFO)])))
				FmtLin(@aDados,aL[20],,,@nLin)
			Endif
			If ("TT"$cCFO)
				FmtLin(@aDados,aL[20],,,@nLin)
				aDados[3]:=If(ALLTRIM(cCFO)=="TTT",STR0035,STR0036) //"TOTAL"###"SUB-TOTAL"
			Else
				aDados[8]:=TransForm(cCFO,PESQPICT("SF3","F3_CFO"))
			Endif
			aDados[6]:=aResCFO[i,ColF3("F3_VALCONT")]
			aDados[9]:="ICMS"
			aDados[10]:=aResCFO[i,ColF3("F3_BASEICM")]
			aDados[12]:=aResCFO[i,ColF3("F3_VALICM")]
			aDados[13]:=aResCFO[i,ColF3("F3_ISENICM")]
			aDados[14]:=aResCFO[i,ColF3("F3_OUTRICM")]
			If SF3->(FieldPos("F3_VL43080")) > 0
				If !Empty(aResCFO[i,ColF3("F3_VL43080")])
					aDados[14]:=aResCFO[i,ColF3("F3_VL43080")]
				EndIf                               
			EndIf
			If SF3->(FieldPos("F3_VLINCMG")) > 0
				If !Empty(aResCFO[i,ColF3("F3_VLINCMG")])
					aDados[14]:=aResCFO[i,ColF3("F3_VLINCMG")]
				EndIf                               
			EndIf
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			aDados[9]:="IPI"
			aDados[10]:=aResCFO[i,ColF3("F3_BASEIPI")]
			aDados[12]:=aResCFO[i,ColF3("F3_VALIPI")]
			aDados[13]:=aResCFO[i,ColF3("F3_ISENIPI")]
			aDados[14]:=aResCFO[i,ColF3("F3_OUTRIPI")]
			R931LoadObs()
			FmtLin(@aDados,aL[20],cPictVl,,@nLin)

			nPosObs:=Ascan(aObs,{|x|x[2]})
			While nPosObs>0
				R931LoadObs()
				If nPosObs>0
					FmtLin(@aDados,aL[20],cPictVl,,@nLin)
				Endif
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atender legislacao Fomentar de GO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cTitLivro) .and. aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aResCFO[i,ColF3("F3_BASERET")]
				If nColuna == 1
					aDados[15]:=STR0001+Alltrim(Transform(aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
				ElseIf nColuna == 2
					aDados[12]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
				ElseIf nColuna == 3
					If F3_TIPO == "D"
						aDados[12]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
					Else
						aDados[15]:=STR0001+Alltrim(Transform(aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")],PESQPICT("SF3","F3_ICMSRET"))) //"ICMS RETIDO: "
					Endif   
				Endif
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Elseif (nColuna == 2 .Or. nColuna == 3) .And. aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]>0
				aDados[9]:="ST"
				aDados[10]:=aResCFO[i,ColF3("F3_BASERET")]
				aDados[12]:=aResCFO[i,ColF3("F3_ICMSRET")]-aResCFO[i,ColF3("F3_OBSSOL")]
				FmtLin(@aDados,aL[20],cPictVl,,@nLin)
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Completa preenchimento da folha ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If i==Len(aResCFO)
			If nTipoMov==1
				FmtLin(@aDados,aL[18],,,@nLin)
			Else
				FmtLin(@aDados,aL[20],,,@nLin)
			Endif
			aResCFO	:= {}
			R931Filler()
		Endif    
	Next i

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931ResEst³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Resumo por Estado                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931ResEst
	Local xx:=0
	Local i:=1
	Local j:=1
	Local lFirstCO:=.T.
	Local lFirstNC:=.T.
	Local nTotvlrctb:=0
	Local nTotvlrbsc:=0
	Local nTotimpdeb	:=0
	Local nTotisenta	:=0
	Local nTotoutras	:=0
	Local nTotIcmCre	:=0
	Local nTotIPICre	:=0
	Local nTotBasIPI	:=0
	Local lAntiICM		:= (SF3->(FieldPos("F3_VALANTI")) > 0 .And. SuperGetMv("MV_ESTADO")=="SP")

	If Len(aResumo)==0 .Or. !(lTotPerIcm .Or. lTotPerIPI)
		Return
	Endif

	nLin:=80
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Arranja o resumo em ordem de CFO e Estado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aResumo:=ASort(aResumo,,,{|x,y|x[1]+x[2]<y[1]+y[2]})
	lFirstCO:=.T.
	lFirstNC:=.T.
	For i:=1 to Len(aResumo)
		If nLin>nLimPag
			If nLin<>80
				FmtLin({},aL[01],,,@nLin)
			EndIf
			R931Cabec()
		Endif
		If nTipoMov==1
			aDados:=Array(18)
			If (lLisEstOri.Or.(!lLisEstOri.And.aResumo[i,16]!=aResumo[i,2]))
				If i==1
					FmtLin(@aDados,aL[17],,,@nLin)
					aDados[8]:=STR0037 //"DEMONSTRATIVO POR ESTADO DE ORIGEM DA MERCADORIA OU DE INICIO DA PRESTACAO DE SERVICO"
					FmtLin(@aDados,aL[17],,,@nLin)
					aDados[8]:="====================================================================================="
					FmtLin(@aDados,aL[17],,,@nLin)
					FmtLin(@aDados,aL[17],,,@nLin)
				Endif

				aGrade:={}


				If mv_par26 == 1
					aDados[07]:=aResumo[i,2] 		// Estado
					aDados[08]:=aResumo[i,3] 		//Valor Contabil

					If aResumo[i,4]>0 //Base de Calculo
						AADD(aGrade,{"1",aResumo[i,4]})
					Endif
					If aResumo[i,7]>0 .And. lLisIsenta //ICMS Isentas
						AADD(aGrade,{"2",aResumo[i,7]})
					EndIf
					If aResumo[i,5]>0 //ICMS Outras
						AADD(aGrade,{"3",aResumo[i,5]+aResumo[i,19]})
					Else
						If aResumo[i,19]>0 //Incentivo a prod.leite-MG
							AADD(aGrade,{"3",aResumo[i,19]})
						Endif			   
					Endif

					If aResumo[i,8]>0          		//Valor Icms
						aDados[14] :=aResumo[i,8]
					EndIf
					If aResumo[i,9]>0 				// Base de Calculo IPI
						aDados[16] :=aResumo[i,9]
					Endif
					If aResumo[i,10]>0          		//Valor IPI
						aDados[17] :=aResumo[i,10]
					EndIf
				Else
					aDados[7]:=aResumo[i,2] // Estado
					aDados[8]:=aResumo[i,3] //Valor Contabil
					If aResumo[i,4]>0 //Base de Calculo
						AADD(aGrade,{"1",aResumo[i,4]})
					Endif
					If aResumo[i,7]>0 .And. lLisIsenta //ICMS Isentas
						AADD(aGrade,{"2",aResumo[i,7]})
					EndIf
					If aResumo[i,5]>0 //ICMS Outras
						AADD(aGrade,{"3",aResumo[i,5]+aResumo[i,19]})
					Else
						If aResumo[i,19]>0 //Incentivo a prod.leite-MG
							AADD(aGrade,{"3",aResumo[i,19]})
						Endif	
					Endif
				Endif			
				If aResumo[i,6]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //ICMS Retido
					aObs := {}
					cMensagem:=STR0038+Alltrim(Transform(aResumo[i,6],PESQPICT("SF3","F3_ICMSRET")))
					For xx:=1 to MlCount(cMensagem,17)
						AADD(aObs,{MemoLine(cMensagem,17,xx),.T.})
					Next xx				
					//aDados[18]:=STR0038+Alltrim(Transform(aResumo[i,6],PESQPICT("SF3","F3_ICMSRET")))
				Endif 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄX¿
				//³criar totalizador de resumo por estado. quando o parametro  mv_par24 for sim ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄXÙ

				IF MV_PAR25 == 1                
					nTotvlrctb +=aResumo[i,3] //Valor Contabil

					If aResumo[i,4]>0 //Base de Calculo
						nTotvlrbsc +=	aResumo[i,4]
					Endif
					If aResumo[i,7]>0 .And. lLisIsenta //ICMS Isentas
						nTotvlrbsc +=	aResumo[i,7]
					EndIf
					If aResumo[i,5]>0 //ICMS Outras
						nTotvlrbsc +=	aResumo[i,5] + aResumo[i,19]
					Else
						If aResumo[i,19]>0 //Incentivo a prod.leite-MG
							nTotvlrbsc += aResumo[i,19]
						Endif
					Endif

					If mv_par26 == 1
						nTotIcmCre	+=aResumo[i,08] //Total Icm Creditado
						nTotIPICre	+=aResumo[i,10] //Total Ipi Creditado
						nTotBasIPI	+=aResumo[i,09] //Base de Calculo IPI
					Endif
				endif 

				if len(aGrade) > 0
					For j:=1 to Len(aGrade)
						aDados[11]:=aGrade[j,1]
						aDados[12]:=aGrade[j,2]
						FmtLin(@aDados,aL[17],cPictVl,,@nLin)
						If Len(aObs) <= 0
							FmtLin(@aDados,aL[17],cPictVl,,@nLin)
						Else
							nPosObs:=Ascan(aObs,{|x|x[2]})
							While nPosObs>0
								R931LoadObs()
								If nPosObs>0
									FmtLin(@aDados,aL[17],cPictVl,,@nLin)
								Endif                      
								nPosObs:=Ascan(aObs,{|x|x[2]})							
							End					
						EndIf
					Next j
				Else
					If Len(aObs) <= 0
						FmtLin(@aDados,aL[17],cPictVl,,@nLin)
					Else
						nPosObs:=Ascan(aObs,{|x|x[2]})
						While nPosObs>0
							R931LoadObs()
							If nPosObs>0
								FmtLin(@aDados,aL[17],cPictVl,,@nLin)
							Endif                      
							nPosObs:=Ascan(aObs,{|x|x[2]})							
						End					
					EndIf			
				Endif	
				If aResumo[i,13]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //ICMS NORMAL
					aObs := {}
					cMensagem:=STR0043+Alltrim(Transform(aResumo[i,13],PESQPICT("SF3","F3_OBSICM")))
					For xx:=1 to MlCount(cMensagem,17)
						AADD(aObs,{MemoLine(cMensagem,17,xx),.T.})
					Next xx				

					If Len(aObs) <= 0
						FmtLin(@aDados,aL[17],cPictVl,,@nLin)
					Else
						nPosObs:=Ascan(aObs,{|x|x[2]})
						While nPosObs>0
							R931LoadObs()
							If nPosObs>0
								FmtLin(@aDados,aL[17],cPictVl,,@nLin)
							Endif                      
							nPosObs:=Ascan(aObs,{|x|x[2]})							
						End					
					EndIf			    				
				Endif			
				If aResumo[i,14]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //ICMS ST. INT.
					If lAntiICM
						aObs := {}
						cMensagem:=STR0044+Alltrim(Transform(aResumo[i,14]-aResumo[i,17],PESQPICT("SF3","F3_OBSSOL")))
						For xx:=1 to MlCount(cMensagem,17)
							AADD(aObs,{MemoLine(cMensagem,17,xx),.T.})
						Next xx									
					Else       
						aObs := {}
						cMensagem:=STR0044+Alltrim(Transform(aResumo[i,14],PESQPICT("SF3","F3_OBSSOL")))
						For xx:=1 to MlCount(cMensagem,17)
							AADD(aObs,{MemoLine(cMensagem,17,xx),.T.})
						Next xx					
					Endif  

					If Len(aObs) <= 0
						FmtLin(@aDados,aL[17],cPictVl,,@nLin)
					Else
						nPosObs:=Ascan(aObs,{|x|x[2]})
						While nPosObs>0
							R931LoadObs()
							If nPosObs>0
								FmtLin(@aDados,aL[17],cPictVl,,@nLin)
							Endif                      
							nPosObs:=Ascan(aObs,{|x|x[2]})							
						End					
					EndIf				
				Endif	
				If aResumo[i,15]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //CRED. PRES. ST
					aObs := {}
					cMensagem:=STR0045+Alltrim (Transform (aResumo[i,15], PESQPICT("SF3","F3_CRPRST")))
					For xx:=1 to MlCount(cMensagem,17)
						AADD(aObs,{MemoLine(cMensagem,17,xx),.T.})
					Next xx

					If Len(aObs) <= 0
						FmtLin(@aDados,aL[17],cPictVl,,@nLin)
					Else
						nPosObs:=Ascan(aObs,{|x|x[2]})
						While nPosObs>0
							R931LoadObs()
							If nPosObs>0
								FmtLin(@aDados,aL[17],cPictVl,,@nLin)
							Endif                      
							nPosObs:=Ascan(aObs,{|x|x[2]})							
						End					
					EndIf			    
				Endif 
			Endif
		Else
			aDados:=Array(15)
			If (lLisEstOri.Or.(!lLisEstOri.And.aResumo[i,16]!=aResumo[i,2]))
				If i==1
					FmtLin(@aDados,aL[19],,,@nLin)
					aDados[7]:=STR0039 //"DEMONSTRATIVO POR ESTADO DE DESTINO DA MERCADORIA OU DA PRESTACAO DE SERVICO"
					FmtLin(@aDados,aL[19],,,@nLin)
					aDados[7]:="============================================================================"
					FmtLin(@aDados,aL[19],,,@nLin)
					FmtLin(@aDados,aL[19],,,@nLin)
				Endif
				If lFirstCO.and.aResumo[i,1]=="CO"
					lFirstCO:=.F.
					aDados[9]:=STR0040 //"OPERACOES REALIZADAS COM CONTRIBUINTES"
					FmtLin(@aDados,aL[19],,,@nLin)
					aDados[9]:="======================================"
					FmtLin(@aDados,aL[19],,,@nLin)
				Endif
				If lFirstNC.and.aResumo[i,1]=="NC"
					lFirstNC:=.F.
					aDados[9]:=STR0041 //"OPERACOES REALIZADAS COM NAO CONTRIBUINTES"
					FmtLin(@aDados,aL[19],,,@nLin)
					aDados[9]:="=========================================="
					FmtLin(@aDados,aL[19],,,@nLin)
				Endif

				If mv_par26 == 1
					aDados[05]:=aResumo[i,2]
					aDados[06]:=aResumo[i,3]
					aDados[09]:="ICMS"
					aDados[10]:=aResumo[i,4]
					aDados[12]:=aResumo[i,8]
					aDados[13]:=aResumo[i,7]            
					aDados[14]:=aResumo[i,5]            
					If aResumo[i,19]>0
						aDados[14]:=aResumo[i,19]
					EndIf           
				Else
					aDados[5]:=aResumo[i,2]
					aDados[6]:=aResumo[i,3]
					aDados[9]:="ICMS"
					aDados[10]:=aResumo[i,4]
				Endif   

				IF mv_par25 == 1                
					nTotvlrctb +=aResumo[i,3] //Valor Contabil
					nTotvlrbsc +=aResumo[i,4] //Base de Calculo
					If mv_par26 == 1
						nTotimpdeb	+=aResumo[i,8]
						nTotisenta	+=aResumo[i,7]
						nTotoutras	+=aResumo[i,5]
						If aResumo[i,19]>0
							nTotoutras	+=aResumo[i,19]
						EndIf
					Endif
				endif 

				If aResumo[i,6]>0 .and. (nColuna == 1 .Or. nColuna == 3)
					aDados[15]:=STR0038+Alltrim(Transform(aResumo[i,6],PESQPICT("SF3","F3_ICMSRET"))	) //"ICMS RETIDO...: "
				Endif
				FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				If aResumo[i,13]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //ICMS NORMAL
					aDados[15]:=STR0043+Alltrim(Transform(aResumo[i,13],PESQPICT("SF3","F3_OBSICM")))
					FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				Endif			
				If aResumo[i,14]>0 .and. (nColuna == 1 .Or. nColuna == 3)   //ICMS ST. INT.
					If lAntiICM
						aDados[15]:=STR0044+Alltrim(Transform(aResumo[i,14]-aResumo[i,17],PESQPICT("SF3","F3_OBSSOL")))
					Else
						aDados[15]:=STR0044+Alltrim(Transform(aResumo[i,14],PESQPICT("SF3","F3_OBSSOL")))
					Endif			
					FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				EndIf
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Completa preenchimento da folha ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If i==Len(aResumo)

			IF nTipoMov==1 .AND. MV_PAR25 == 1
				aDados[5]		:= STR0035
				aDados[8]		:= nTotvlrctb //TOTAL Valor Contabil
				aDados[12]	:= nTotvlrbsc //TOTAL Base de Calculo    
				If mv_par26 == 1
					aDados[14]	:= nTotIcmCre
					aDados[17]	:= nTotIPICre
					aDados[16]	:= nTotBasIPI
				Endif   

				FmtLin(@aDados,aL[17],cPictVl,,@nLin)
			ELSE
				IF  nTipoMov == 2  .AND. MV_PAR25 == 1
					aDados[03]	:=	STR0035
					aDados[06]	:=	nTotvlrctb //TOTAL Valor Contabil
					aDados[10]	:=	nTotvlrbsc //TOTAL Base de Calculo
					If mv_par26 == 1
						aDados[12]	:=	nTotimpdeb
						aDados[13]	:=	nTotisenta
						aDados[14]	:=	nTotoutras
					Endif   
					FmtLin(@aDados,aL[19],cPictVl,,@nLin)
				ENDIF
			ENDIF

			R931Filler()
		Endif
	Next i
	aResumo:={}
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931LoadObs³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega observacao para ser impressa                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931LoadObs(nReserv)

	Default nReserv := 0
	// nPosOBS indica a linha da OBSERVACAO que sera impressa
	if nReserv <> 0
		nPosObs:= nReserv
	else
		nPosObs:=Ascan(aObs,{|x|x[2]})
	endif

	If nPosObs>0
		aDados[If(nTipoMov==1,18,15)]:=aObs[nPosObs,1]
		aObs[nPosObs,2]:=.F.
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931Totais ³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aciona funcoes de totalizacao                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931Totais
	Local nLinTrans := 1
	// Len(LivrArrayObs(nLargObs,aTransp))+If(nTipoMov==1,2,4)+If(lImpZer,3,0)
	MemoWrit( "C:\Temp\VARINFO_LivrArrayObs_aTransp_"+F3_NFISCAL+"_"+FWTimeStamp(1)+".txt" ,varinfo('aTransp ', aTransp) )
	nLinTrans := Len(LivrArrayObs(nLargObs,aTransp))+If(nTipoMov==1,2,4)+If(lImpZer,3,0)
	If !lImpZer
		R931Transp()
	Else
		//Faço essa validação pois quando imprimimos linhas sem valor (ImpZer) conto de 3 em 3 linhas e não de 1 em 1
		//Se o tamanho da pagina for menor que as 3 próximas linhas + as linhas do valor a Transportar 
		//devo imprimir as linhas do valor a Transportar primeiro e depois continuo a imprimir as Notas.
		If nLimPag<=nLin+3+nLinTrans
			R931Transp(.T.)
		Endif
	EndIf	

	If lTotalDia
		R931TotDia()
		R931Transp()
	Endif

	lTotPerICM:=(nSvApurICM!=DefPeriodo(dDia,nApurICM)) .Or. IIf(nApurIcm==3,Month(dDia)!=Month(dDiaAnt),.F.)
	lTotPerIPI:=(nSvApurIPI!=DefPeriodo(dDia,nApurIPI)) .Or. IIf(nApurIpi==3,Month(dDia)!=Month(dDiaAnt),.F.)
	lTotMes:=(Month(dDiaAnt)!=Month(dDia))


	R931TotPer()
	R931TotMes()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Termino do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTotMes
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Resumo por CFO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931ResCfo()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime Resumo por Estado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931ResEst()
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Termo de Encerramento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	R931TermEnc()
	If nLin<=nLimPag .And. (cArqTemp)->(EOF())
		R931Filler()
	Endif   
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931TermIni³Autor ³ Rodrigo de A. Sartorio³ Data ³ 25.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime termo de abertura no caso de so listar termos      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931TermIni()
	Local cTermoSAb := GetMv("MV_LSAIAB")
	Local cTermoEAb	:= GetMv("MV_LENTAB")
	If MV_PAR41 == 1 .And. !Empty(SuperGetMv("MV_P2ABER",,"")) .And. !Empty(SuperGetMv("MV_P1ABER",,""))
		cTermoSAb := SuperGetMv("MV_P2ABER",,"")
		cTermoEAb := SuperGetMv("MV_P1ABER",,"")
	EndIf

	nPagina:=1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime Termos de Abertura/Encerramento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPagTerm:=CtrlPg(@nPagina,nQtFeixe,lReiniPg)
	cPagina :=Transform(StrZero(nPagina,6),"@R 999.999")
	If (nImpTerm == 2 .Or. nImpTerm == 3).and.aPagTerm[1]+aPagTerm[2]>0
		If nTipoMov==1
			ImprimeTermo(aPagTerm[1],nPagIni,nQtFeixe,GetMv("MV_LENTEN"),nLargMax,cPerg)
			nPagIni:=ImprimeTermo(aPagTerm[2],nPagIni,nQtFeixe,cTermoEAb,nLargMax,cPerg)
		Else
			ImprimeTermo(aPagTerm[1],nPagIni,nQtFeixe,GetMv("MV_LSAIEN"),nLargMax,cPerg)
			nPagIni:=ImprimeTermo(aPagTerm[2],nPagIni,nQtFeixe,cTermoSAb,nLargMax,cPerg)
		Endif
	Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931TermEnc³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime termo de encerramento no fim do relatorio          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931TermEnc()
	If ((Eof().Or.!lHouveMov).and. nImpTerm == 3) .Or. (nImpTerm == 2)
		If nTipoMov==1
			ImprimeTermo(nPagina,nPagIni,nQtFeixe,GetMv("MV_LENTEN"),nLargMax,cPerg)
		Else
			ImprimeTermo(nPagina,nPagIni,nQtFeixe,GetMv("MV_LSAIEN"),nLargMax,cPerg)
		Endif
	Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931Filler³Autor ³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche folha com linha vazias                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931Filler

	IF nLin < 67        

		While nLin<nLimPag
			FmtLin(@aDados,If(nTipoMov==1,aL[17],aL[19]),,,@nLin) 
		End                       
		If nLin>=nLimPag
			FmtLin(@aDados,aL[1],,,@nLin)
		ENdif   

	ENDIF
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931IniGrade³Autor³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa array aGrade do registro de entradas            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931IniGrade
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta grade de impressao            ³
	//³ [1]=Codigo de Operacao de ICMS      ³
	//³ [2]=Base de ICMS / Isentas / Outras ³
	//³ [3]=Valor do ICMS                   ³
	//³ [4]=Codigo de Operacao de IPI       ³
	//³ [5]=Base de IPI / Isentas / Outras  ³
	//³ [6]=Valor do IPI                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lImpZer
		aGrade:={{"",0,0,"",0,0,0},{"",0,0,"",0,0,0},{"",0,0,"",0,0,0}}
	Else
		aGrade:={{"1",0,0,"1",0,0,0},{"2",0,0,"2",0,0,0},{"3",0,0,"3",0,0,0}}
	Endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³R931ImpGrade³Autor³ Juan Jose Pereira     ³ Data ³ 23.12.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime aGrade do registro de entradas                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION R931ImpGrade(lUnicaNf)

	Local lImprimiu :=.F.
	Local nX		:= 1
	Local nY		:= 1
	Local aQuebra	:= {}
	Local nPosObsQ  := 0
	Local cChave4   := ""

	DEFAULT lUnicaNf := .F.

	For nx:=1 to Len(aGrade)

		If !lImpZer.and.(aGrade[nx,2]+aGrade[nx,3]+aGrade[nx,5]+aGrade[nx,6]+aGrade[nx,7])==0 .And. !lServico
			Loop
		Endif

		lImprimiu:=.T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Colunas de ICMS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       
		If ((aGrade[nx,2] + aGrade[nx,3] > 0) .Or. (lImpZer))
			aDados[11]:=aGrade[nx,1]
			aDados[12]:=aGrade[nx,2]
			aDados[14]:=aGrade[nx,3]  
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Colunas de IPI  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ((aGrade[nx,5] + aGrade[nx,6] > 0) .Or. (lImpZer))
			nLinha :=6
			aDados[15]:=aGrade[nx,4]
			aDados[16]:=aGrade[nx,5]		  
			aDados[17]:=aGrade[nx,6]	
		Endif     	

		R931LoadObs(nPosObsQ) 

		If Len(aDados) > 0 .And. aDados[1] <> Nil   
			aQuebra := AClone(aDados)
		Endif

		FmtLin(@aDados,If(!lTotGrade,aL[17],aL[18]),cPictVl,,@nLin)  
		nPosObs:=Ascan(aObs,{|x|x[2]})

		While nPosObs>0         
			R931LoadObs(nPosObsQ)

			If nPosObs>0   
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cabecalho ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin>nLimPag  .And. !(cArqTemp)->SEMMOV
					// Guardo a proxima observacao para imprimir na primeira linha apos a quebra de pagina
					If Len(aDados) > 0
						aQuebra := AClone(aDados)
					endif
					R931Filler()
					R931Cabec()  			
					// Imprimo os dados na nota fiscal novamente pois mudou de pagina e ainda existe observacoes a 
					// serem impressas para esta nota fiscal
					FmtLin(@aQuebra,If(!lTotGrade,aL[17],aL[18]),cPictVl,,@nLin)				
				Else
					FmtLin(@aDados,If(!lTotGrade,aL[17],aL[18]),cPictVl,,@nLin)
					nPosObsQ:=0
				Endif		
			Endif
		End
		nPosObsQ  := 0
	Next nx

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime itens com lancamento no livro fiscal zerado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lImprimiu .And. !Empty(aDados[1]) .And. F3_VALCONT>0
		cChave4 := F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA 
		SD1->(dbSetOrder(1))
		SF4->(dbSetOrder(1))

		If SD1->(dbSeek(xFilial("SD1")+cChave4))								
			If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
				If SF4->F4_LFICM == "T"
					aDados[11]:="1"
				ElseIf SF4->F4_LFICM == "I"				
					aDados[11]:="2"
				ElseIf SF4->F4_LFICM == "O"				
					aDados[11]:="3"	
				Endif			
				If SF4->F4_LFIPI == "T"
					aDados[15]:="1"
				ElseIf SF4->F4_LFIPI == "I"				
					aDados[15]:="2"
				ElseIf SF4->F4_LFIPI == "O"				
					aDados[15]:="3"	
				Endif			
			Endif
		Endif	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Colunas de ICMS ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados[12]:=0
		aDados[14]:=0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Colunas de IPI  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados[16]:=0
		aDados[17]:=0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Coluna de Observacoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R931LoadObs()

		If lIcmIpZer
			FmtLin(@aDados,If(!lTotGrade,aL[17],aL[18]),cPictVl,,@nLin)
		Else
			aDados[11]:= NIL
			aDados[15]:= NIL
			aDados[12]:= NIL
			aDados[14]:= NIL
			aDados[16]:= NIL
			aDados[17]:= NIL
			FmtLin(@aDados,If(!lTotGrade,aL[17],aL[18]),cPictVl,,@nLin)
		EndIf
	Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931GetEcf ³Autor³ Vendas e CRM          ³ Data ³ 18.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna alguns dados para o preenchimento das Colunas      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Parametros³ cAliasECF - Alias temporario    							  ³±±
±±³			 ³ nOpcField - Define campo de retorno 1-Especie 2-Serie   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R931GetEcf(cAliasECF,nOpcField)

	Local cRet	 := ""			// Sempre retorna caracter
	Local lMod55 := GetNewPar("MV_SPED55",.F.)
	Local lEspCup:= Alltrim((cAliasECF)->(F3_ESPECIE))== "CF" .OR. (LjAnalisaLeg(18)[1] .AND. "ECF" $ (cAliasECF)->(F3_ESPECIE))
	Local cNFiscal 	:= "" 			// Numero do comprovante fiscal

	DbSelectArea(cAliasECF)		// Arquivo temporario
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso 1 - retorna a especie  2- a serie³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcField == 1 
		If(Empty( (cAliasECF)->(F3_ESPECIE) ) )
			cRet	:= R930CFOTra((cAliasECF)->(F3_CFO),(cAliasECF)->(F3_SERIE))
		Else
			If lLeiECF .AND. lEspCup 		// Apenas especie cupom
				Do case
					Case(nLegisArt == 3)  	// Artigo 80
					cRet	:= "CMR"
					Case(nLegisArt == 4)  	// Artigo 81
					cRet	:= "MRC"
					OtherWise
					cRet	:= "CF"   	// Para os Artigos 25 e 26 sempre fica "CF"                                 		
				EndCase	
			ElseIf lMod55 .And. Alltrim((cAliasECF)->(F3_ESPECIE)) == "SPED"  // Para modelo Sped codigo 55.
				cRet	:= "55"	
			Else	
				cRet	:= (cAliasECF)->(F3_ESPECIE)
			EndIf	
		EndIf	
	ElseIf nOpcField == 2 
		If (!lLeiECF .OR. (Empty((cAliasECF)->(F3_PDV)) .OR. !lEspCup )) .AND. (cAliasECF)->(F3_SERIE) <> "ECF"
			cRet := (cAliasECF)->&(SerieNfId("SF3",3,"F3_SERIE"))
		Else
			Do Case
				Case(nLegisArt == 1)  		// Artigo 25
				cRet	:= "ECF"
				Case(nLegisArt == 4)  		// Artigo 81
				cRet	:= "CMR"
				OtherWise
				cRet := Alltrim((cAliasECF)->(F3_PDV))	// Para os Artigos 26 e 80 grava o n do PDV
			EndCase	
		EndIf 
	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Lista o intervalo de cupons fiscais , exceto para os artigos 25 e 80 que utilizam o numero do Mapa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SFI")
		DbSetOrder(1)		//FILIAL + DTMOVTO + PDV
		If DbSeek(xFilial("SFI") + DTOS((cAliasECF)->(F3_EMISSAO)) + (cAliasECF)->(F3_PDV))
			If (nLegisArt == 1 .OR. nLegisArt == 4)  	// Artigo 25 e Artigo 81
				cRet := SFI->FI_NUMERO + " A " + SFI->FI_NUMERO		
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica número, rotina antiga(Loja300) armazenava no campo F3_NUMINI ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNFiscal	:= IIF(Empty( (cAliasECF)->(F3_NUMINI) ),(cAliasECF)->(F3_NFISCAL),(cAliasECF)->(F3_NUMINI))
				cRet 		:= cNFiscal + " A " + SFI->FI_COO
			EndIf	
		EndIf
	EndIf	

Return(cRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R931TVlCtEn³Autor³LTrombini              ³ Data ³ 25.06.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula valor total contábil por NF impressa               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R931TVlCtEn(cUltNF)
	Local nVlrCtNF	:= 0
	Local aDadT		:= aClone(aDados)
	Local nRecOri	:= Recno()
	Local cIdTipo   := ""   
	Local aAreaCF  := {}
	Local nRecCli  := SA1->(Recno())
	Local nRecFor  := SA2->(Recno())

	If cUltNF <> aDadT[1]+aDadT[2]+aDadT[3]+aDadT[4]+aDadT[5]+aDadT[6]+aDadT[7]
		If mv_par47 ==1 
			aAreaCF := GetArea()
			If F3_TIPO$"DB"
				If SA1->A1_PESSOA == "F"
					cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 999.999.999-99")
				ELSE
					cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 99.999.999/9999-99")
				EndIf
			Else
				If SA2->A2_TIPO == "F"
					cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 999.999.999-99")
				Else    	
					cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 99.999.999/9999-99")
				EndIf
			EndIf   
		EndIf
		aDadT[1]:= DTOC(F3_ENTRADA)
		aDadT[2]:= IIf(Empty(F3_ESPECIE),R930CFOTra(F3_CFO,SerieNfId(cArqTemp,2,"F3_SERIE")),Iif(lMod55 .And. Alltrim(F3_ESPECIE) == "SPED","55",F3_ESPECIE))
		aDadT[3]:= SerieNfId(cArqTemp,2,"F3_SERIE")
		aDadT[4]:= F3_NFISCAL
		aDadT[5]:= DTOC(F3_EMISSAO)
		aDadT[6]:= If(mv_par47 == 1 ,cIdTipo, F3_CLIEFOR+"-"+F3_LOJA)
		aDadT[7]:= F3_ESTADO
		cUltNF := aDadT[1]+aDadT[2]+aDadT[3]+aDadT[4]+aDadT[5]+aDadT[6]+aDadT[7]
		While !Eof() .and. aDadT[1]== DTOC(F3_ENTRADA) .and.;
		aDadT[2]== IIf(Empty(F3_ESPECIE),R930CFOTra(F3_CFO,SerieNfId(cArqTemp,2,"F3_SERIE")),Iif(lMod55 .And. Alltrim(F3_ESPECIE) == "SPED","55",F3_ESPECIE)) .and.;
		aDadT[3]==SerieNfId(cArqTemp,2,"F3_SERIE") .and. aDadT[4]==F3_NFISCAL .and. aDadT[5]== DTOC(F3_EMISSAO) .and. aDadT[6]==If(mv_par47 == 1 ,cIdTipo, F3_CLIEFOR+"-"+F3_LOJA) .and. aDadT[7]==F3_ESTADO

			nVlrCtNF += F3_VALCONT
			dbSelectArea(cArqTemp)
			dbSkip()
			//Autualizo o cIdTipo pois pode existir a mesma nota e serie com fornecedores Diferentes.
			If mv_par47 == 1 .And. !Eof()
				cIdTipo := Posicione(If(F3_TIPO$"DB","SA1","SA2"),1,xFilial(If(F3_TIPO$"DB","SA1","SA2"))+F3_CLIEFOR+F3_LOJA,If(F3_TIPO$"DB","A1_CGC","A2_CGC"))
				If F3_TIPO$"DB"
					If SA1->A1_PESSOA == "F"
						cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 999.999.999-99")
					ELSE
						cIdTipo := TRANSFORM(SA1->A1_CGC,"@R 99.999.999/9999-99")
					EndIf
				Else
					If SA2->A2_TIPO == "F"
						cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 999.999.999-99")
					Else    	
						cIdTipo := TRANSFORM(SA2->A2_CGC,"@R 99.999.999/9999-99")
					EndIf
				EndIf
			EndIf
		EndDo
		RestArea(aAreaCF)
		SA1->(DbGoto(nRecCli))
		SA2->(DbGoto(nRecFor))
		DbGoto(nRecOri)
	Else
		nVlrCtNF	:= ' '		// Para não imprimir zero no relatório, transforma em branco
	EndIf
Return(nVlrCtNF)

Static FUNCTION LivrAcumula(	cArqTemp,;
aTotDia,;
aTotPerICM,;
aTotPerIPI,;
aTotMes,;
aTransp,;
aResumo,;
aResCFO,;
cArqSF3,;
lMatr921,;
aResCFOZer)

LOCAL aSF3		:= {}
Local i
Local cSvAlias	:= Alias()
Local nPos
Local nPosCFO
LOCAL cMens		:= ""
Local cCaption	:= STR0025 //" ATENCAO "
LOCAL cClieFor
LOCAL cInscr
LOCAL cTipo
Local lExist 	:= .F.
Local aAreaSM0 	:= SM0->(GetArea())
Local cFilProc	:= ""
Local lP1IcmST	:= GetNewPar("MV_P1ICMST",.F.)
Local lProcST	:= .T.
Local dAuxData	:= cTod("//")
Local lRemAmb   := .F. 
Local nFilchave	:= FWSizeFilial()
Local nValor	:= 0 
Local cObsCfp	:=	GetNewPar("MV_OBSCFO","") // Indica a CFOP utilizanda quando o Livro Fiscal de ICMS = B-Observacao
Local aDadSF3   := {}
Local cTipoMov := ""
Local cChaveSD1 := ""

Default lMatr921 := .F.

Private oDlgAviso  

aTotFecp := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi passada a filial pelo cArqSF3 (Matr920)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cArqSF3 <> Nil
	cFilProc := (cArqSF3)->FILIAL
Else
	cFilProc := cFilAnt
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se CFO das NFs sao validos.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Empty(F3_CFO) .Or. ValType(Val(F3_CFO))!="N") .And. FieldPos ("SEMMOV")>0 .And. !SEMMOV
	cMens:=STR0026+SerieNfId("SF3",2,"F3_SERIE")+" "+F3_NFISCAL+STR0027 //"NF "###" possui CFO incorreto ! "
	
	DEFINE MSDIALOG oDlgAviso TITLE OemtoAnsi(cCaption) FROM  165,190 TO 300,440 PIXEL OF oMainWnd
	@ 03, 10 TO 43, 118 LABEL "" OF oDlgAviso  PIXEL
	@ 20, 15 SAY OemToAnsi(cMens) SIZE 100, 8 OF oDlgAviso PIXEL
	DEFINE SBUTTON FROM 50  ,80  TYPE 1 ACTION (oDlgAviso:End()) ENABLE OF oDlgAviso
	ACTIVATE MSDIALOG oDlgAviso
	Return
Endif

If aResCFO==NIL
	aResCFO:={}
Endif
If aResumo==NIL
	aResumo:={}
Endif
If aResCFOZer == NIL
	aResCFOZer := {}
EndIf

dbSelectArea(cArqTemp)
                       
lExist := IIF((cArqTemp)->F3_OBSSOL>0,.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o valor do ICMS Retido de acordo com a configuracao da TES     ³
//³Quando o campo F3_CREST existir e estiver configurado como "4",         ³
//³o valor do ICMS retido nao deve ser apresentado na coluna de observacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lProcST := .T.
If (cArqTemp)->F3_CREDST == "4" .And. lP1IcmST .And. (cArqTemp)->F3_CFO < "5"
	lProcST := .T.
Elseif (cArqTemp)->F3_CREDST == "4" .And. (lExist .Or. !lP1IcmST )
	lProcST := .F.
Elseif !lExist
	lProcST := .T.
Endif


aAdd(aDadSF3,{xFilial("SF3"), F3_CREDST, F3_BASERET, F3_ICMSRET,  F3_OBSSOL})           
For i:=1 to FCount()
	If ValType(FieldGet(i))=="N"
		// Quando o ICMS ST nao deve ser apresentado como Retido - ST Transportes
	  	If (Alltrim(FieldName(i)) == "F3_ICMSRET" .Or. AllTrim(FieldName(i)) == "F3_BASERET" .Or. AllTrim(FieldName(i)) == "F3_OBSSOL" .Or. AllTrim(FieldName(i)) == "F3_CRPRST") .And. !lProcST
			AADD(aSF3,0)
	  	Else
			If (AllTrim(FieldName(i)) == "F3_BASERET") .And. !lExist				
				AADD(aSF3,VerICMRET("F3_BASERET", FieldGet(i), !lExist, aDadSF3,lP1IcmST))
			ElseIf (AllTrim(FieldName(i)) == "F3_ICMSRET")			
				AADD(aSF3,VerICMRET("F3_ICMSRET", FieldGet(i), lExist , aDadSF3,lP1IcmST))
			ElseIf (AllTrim(FieldName(i)) == "F3_BASERET") .And. lExist
				AADD(aSF3,0)
			ElseIf (AllTrim(FieldName(i)) == "F3_BASNDES")
				AADD(aSF3,FieldGet(ColF3("F3_BASNDES")))
			ElseIf (AllTrim(FieldName(i)) == "F3_ICMNDES")
				AADD(aSF3,FieldGet(ColF3("F3_ICMNDES")))	
			Else
				AADD(aSF3,FieldGet(i))
				If (AllTrim(FieldName(i)) == "F3_VALFECP" .Or. AllTrim(FieldName(i)) == "F3_VFECPST")
					AADD(aTotFecp,{FieldName(i),FieldGet(i)})
				EndIf
			Endif			
		Endif
	Else 
		AADD(aSF3,"NULL")
	Endif
Next
aDadSF3 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para o relatorio de transcricao MATR921 o tratamento abaixo nao deve ser aplicado   ³
//³pois esta zerando os totalizadores do relatorio. (Alinhado com equipe de legislacao)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMatr921
	//verifica se efetura tratamento - Remessa de Venda p/ Fora do Estabelecimento
	If cMV_ESTADO=="SP" .And. Alltrim(F3_CFO)$cMV_CFOZER
	    lRemAmb := .T.
	Else
	    lRemAmb := .F.     
	EndIf
EndIf                                                                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o registro nao e do Mapa Resumo do ECF              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If substr(F3_CFO,1,3)=="999" .And. (Alltrim(F3_ESPECIE)<>"CF" .AND. Alltrim(F3_ESPECIE)<>"ECF")
	For i:=1 to Len(aSF3)
		aSF3[i]:=If(Valtype(aSF3[i])=="N",0,aSF3[i])
	Next
Endif

If aTotDia==NIL
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ao alimentar os totalizadores pela primeira vez, deve verificar se trata-se de Remessa para Fora do Estabelecimento	³
	//³Se a variavel lRemAmb for .T. que dizer que trata-se deste caso, entao os valores devem ser zerados	               	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRemAmb
		aSF3[ColF3("F3_ALIQICM")]	:=	0
		aSF3[ColF3("F3_VALCONT")]	:=	0
		aSF3[ColF3("F3_BASEICM")]	:=	0
		aSF3[ColF3("F3_VALICM")]	:=	0
		aSF3[ColF3("F3_OUTRICM")]	:=	0
		aSF3[ColF3("F3_ICMSRET")]	:=	0
		aSF3[ColF3("F3_ISENICM")]	:=	0
		aSF3[ColF3("F3_BASEIPI")]	:=	0
		aSF3[ColF3("F3_VALIPI")]	:=	0
		aSF3[ColF3("F3_ISENIPI")]	:=	0
		aSF3[ColF3("F3_OUTRIPI")]	:=	0
		aSF3[ColF3("F3_CRPRST")]	:=	0
		aSF3[ColF3("F3_VALANTI")]	:=	0
		aSF3[ColF3("F3_VL43080")]	:=	0
		aSF3[ColF3("F3_VLINCMG")]	:=	0
		aSF3[ColF3("F3_BASNDES")]	:=	0
		aSF3[ColF3("F3_ICMNDES")]	:=	0
	Endif
			
	aTotDia		:=	Aclone(aSF3)
	If ((cArqTemp)->F3_VALOBSE>0 .And. (cArqTemp)->F3_VALCONT==0) .Or. ((cArqTemp)->F3_VALOBSE==0 .And. (cArqTemp)->F3_VALCONT==0)
		If	Alltrim((cArqTemp)->F3_CFO)$ cObsCfp
	   		aSF3[FieldPos("F3_VALOBSE")] := 0
	   		aTotDia[FieldPos("F3_VALOBSE")] := 0 
   		Endif
	Endif
	aTotPerICM	:=	Aclone(aSF3)
	aTotPerIPI	:=	Aclone(aSF3)
	aTotMes		:=	Aclone(aSF3)
	aTransp		:=	Aclone(aSF3)
Else	
	For i:=1 to Len(aSF3)
		If Valtype(aSF3[i])=="N"
			nValor:=aSF3[i]
			
			If lRemAmb
				aSF3[ColF3("F3_VALCONT")]	:=	0 
			 	aSF3[ColF3("F3_OUTRICM")]	:=	0
   			EndIf
   
	 		aTotDia[i]		+=nValor
	 	   	aTotPerICM[i]	+=nValor
	 	   	aTotPerIPI[i]	+=nValor
	 	   	aTotMes[i] 		+=nValor
	 	   	aTransp[i]		+=nValor
        EndIf 
        
        If ((cArqTemp)->F3_VALOBSE>0 .And. (cArqTemp)->F3_VALCONT==0) .Or. ((cArqTemp)->F3_VALOBSE==0 .And. (cArqTemp)->F3_VALCONT==0)
  			If Alltrim((cArqTemp)->F3_CFO)$ cObsCfp
	   		   aSF3[FieldPos("F3_VALOBSE")] := 0
	   		   aTotDia[FieldPos("F3_VALOBSE")] := 0 
			Endif
	    Endif
	Next i
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acumula valores por CFOS                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCFO:=ColF3("F3_CFO")
If !(Subs(F3_CFO,1,3) $ "999#000") .And. Empty(F3_DTCANC) .And. !lRemAmb // nao imprimi resumo por CFOP para transferencias/Canceladas
	nPos:=Ascan(aResCFO,{|x|x[nPosCFO]==F3_CFO})
	If nPos==0
		AADD(aResCFO,AClone(aSF3))
		nPos:=Len(aResCFO)
		aResCFO[nPos,nPosCFO]:=F3_CFO
	Else
		For i:=1 to Len(aSF3)
			If ValType(aSF3[i])=="N"
				aResCFO[nPos,i]+=aSF3[i]
			Endif
		Next i
	Endif
	nPos:=Ascan(aResCFO,{|x|x[nPosCFO]==Substr(F3_CFO,1,1)+"TT"})
	If nPos==0
		AADD(aResCFO,AClone(aSF3))
		nPos:=Len(aResCFO)
		aResCFO[nPos,nPosCFO]:=Substr(F3_CFO,1,1)+"TT"
	Else
		For i:=1 to Len(aSF3)
			If ValType(aSF3[i])=="N"
				aResCFO[nPos,i]+=aSF3[i]
			Endif
		Next i
	Endif
	nPos:=Ascan(aResCFO,{|x|x[nPosCFO]=="TTT"})
	If nPos==0
		AADD(aResCFO,AClone(aSF3))
		nPos:=Len(aResCFO)
		aResCFO[nPos,nPosCFO]:="TTT"
	Else
		For i:=1 to Len(aSF3)
			If ValType(aSF3[i])=="N"
				aResCFO[nPos,i]+=aSF3[i]
			Endif
		Next i
	Endif
	
	// Resumo por CFOP c/ Livro Zerado
	
	If ((F3_BASEICM == 0 .And. F3_VALICM == 0) .Or. (F3_BASEIPI == 0 .And. F3_VALIPI == 0)) 
	
		cChaveSD1 := F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA 
		SD1->(dbSetOrder(1))
		SF4->(dbSetOrder(1))
		
		If SD1->(dbSeek(xFilial("SD1")+cChaveSD1))
			While !SD1->(Eof()) .And. SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == cChaveSD1
			 		
				If SF4->(MsSeek(xFilial("SF4")+SD1->D1_TES))
					If SF4->F4_LFICM == "Z" .Or. SF4->F4_LFIPI == "Z"
			
						nPos := Ascan(aResCFOZer,{|x|x[nPosCFO] == F3_CFO})
						
						If nPos==0
							AADD(aResCFOZer,AClone(aSF3))
							nPos := Len(aResCFOZer)
							aResCFOZer[nPos,nPosCFO] := F3_CFO
						Else
							For i := 1 to Len(aSF3)
								If ValType(aSF3[i])=="N"
									aResCFOZer[nPos,i] += aSF3[i]
								Endif
							Next i
						Endif
						
						nPos:=Ascan(aResCFOZer,{|x|x[nPosCFO]==Substr(F3_CFO,1,1)+"TT"})
						
						If nPos==0
							AADD(aResCFOZer,AClone(aSF3))
							nPos:=Len(aResCFOZer)
							aResCFOZer[nPos,nPosCFO]:=Substr(F3_CFO,1,1)+"TT"
						Else
							For i:=1 to Len(aSF3)
								If ValType(aSF3[i])=="N"
									aResCFOZer[nPos,i]+=aSF3[i]
								Endif
							Next i
						Endif
						
						nPos:=Ascan(aResCFOZer,{|x|x[nPosCFO]=="TTT"})
						
						If nPos==0
							AADD(aResCFOZer,AClone(aSF3))
							nPos:=Len(aResCFOZer)
							aResCFOZer[nPos,nPosCFO]:="TTT"
						Else
							For i:=1 to Len(aSF3)
								If ValType(aSF3[i])=="N"
									aResCFOZer[nPos,i]+=aSF3[i]
								Endif
							Next i
						Endif
						
					Endif
				Endif
				
				SD1->(dbSkip())
			EndDo
		EndIf
	EndIf 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acumula valores de operacoes interestaduais                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dAuxData := F3_ENTRADA
IF Empty(F3_DTCANC) //Nao gera resumo para notas fiscais canceladas 
	IF lAglutina .And. nTipomov <> 1
	   cAliasSF3 :=ALIAS()
	   dbSelectArea("SF3")
	   dbsetorder(1)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Verifica se o mes/ano da chave e o mesmo do mes que esta sendo processado³
	   //³para nao aglutinar varios meses em um resumo somente.                    ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   (cArqSF3)->(dbSetOrder(2))
	   (cArqSF3)->(dbGoTop())
	   (cArqSF3)->(dbseek(" " + StrZero(Month(dAuxData),2) + StrZero(Year(dAuxData),4)))
	   While !(cArqSF3)->(EOF()) .And. ;
		   StrZero(Month(dAuxData),2) == (cArqSF3)->MES .And. ;
		   StrZero(Year(dAuxData),4) == (cArqSF3)->ANO
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³Posiciona na filial em que foi processado o registro	³
   		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           Mtr930Fil(aAreaSM0,(cArqSF3)->FILIAL,1)

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³Verifica o valor do ICMS Retido de acordo com a configuracao da TES     ³
		   //³Quando o campo F3_CREST existir e estiver configurado como "4",         ³
		   //³o valor do ICMS retido nao deve ser apresentado na coluna de observacoes³
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           lProcST := .T.
		If F3_CREDST == "4" .And. lP1IcmST .And. F3_CFO < "5"
			lProcST := .T.  
		Elseif (cArqTemp)->F3_CREDST == "4" .And. (lExist .Or. !lP1IcmST )
			lProcST := .F. 
		Elseif !lExist
			lProcST := .T.
		Endif

	       IF (cArqSF3)->CONTR!="*"
	          dbseek((cArqSF3)->CHAVE)
	          nLenForm	:=	Len(&(AllTrim(IndexKey())))
	          If !Len(AllTrim((cArqSF3)->CHAVE))==(nLenForm-nFilchave)
	          	cFormla	:=	AllTrim(SubStr(AllTrim((cArqSF3)->CHAVE),nLenForm+1))
	          	While !Eof() .And. &(AllTrim(IndexKey()))==SubStr(AllTrim((cArqSF3)->CHAVE),1,Len(&(AllTrim(IndexKey()))))
	          		If cFormla==AllTrim(F3_FORMULA)
	          			Exit
	          		EndIf
					dbSkip()
	          	EndDo 
              Else
				dbSkip()
	          EndIf 
	          If .T. //F3_ESTADO!="EX"
					If F3_FORMUL<>"S"
	 	            cClieFor	:=	F3_CLIEFOR+F3_LOJA
		            If nTipoMov==1
		               If(F3_TIPO$"DB",dbSelectArea("SA1"),dbSelectArea("SA2"))
		            Else
		               If(F3_TIPO$"DB",dbSelectArea("SA2"),dbSelectArea("SA1"))
		            Endif   
		            dbSeek(F3Filial(Alias())+cClieFor) //xFilial()
		            dbSelectArea("SF3")		
		            If nTipoMov==1
			           cInscr := If( F3_TIPO$"DB",SA1->A1_INSCR,SA2->A2_INSCR)
			           cTipo  := If( F3_TIPO$"DB",SA1->A1_TIPO,SA2->A2_TIPO)
	                else
			           cInscr := If( F3_TIPO$"DB",SA2->A2_INSCR,SA1->A1_INSCR)
	 		           cTipo  := If( F3_TIPO$"DB",SA2->A2_TIPO,SA1->A1_TIPO)
	                EndIf  
					If (ALLTRIM(F3_CFO)$"618/619/545/645/553/653/751/563/663") .Or. (ALLTRIM(F3_CFO)$"6107/6108/5258/6258/5307/6307/5357/6357") .or. "ISENT" $Upper(cInscr) .or. (empty(cInscr) .and. cTipo != "L")
	                   cContrib := "NC"
		            Else          
			           cContrib :=	"CO"
		            EndIf
		            if nTipoMov==1
			           cContrib :=	"CO"
		            EndIf	
		            nPos:=Ascan(aResumo,{|x|x[1]==cContrib.and.x[2]==F3_ESTADO})
		            If (Subs(F3_CFO,1,3) $ "999#000") // nao imprimi demonstrativo para transferencias	
		               If nPos==0
			              AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
			              F3_ESTADO,;					// [2] Estado
			              0.00,;	// [3] Valor Contabil
			              0.00,;	// [4] Base de Calculo
			              0.00,;	// [5] ICMS Outras
			              0.00,;	// [6] ICMS Retido
			              0.00,;	// [7] ICMS Isento
			           	  0.00,;	// [08] Valor do ICMS 
			           	  0.00,;	// [09] Base de Calculo IPI
			           	  0.00,;	// [10] Valor do IPI  
			           	  0.00,;	// [11] IPI Isento    
                          0.00,;   // [12] IPI Outras 
					      	0.00,;  // [13] ICMS NORMAL
					      	0.00,;  // [14] ICMS ST. INT.
					      	0.00,; 	// [15] CRED PRES ST
					      	GetMv("MV_ESTADO"),; 	// [16] UF onde esta localizada a Matriz/Filial    
					      	0.00,;                // [17] Valor antecipacao
					      	0.00,;                // [18] Valor ICMS sem debito decreto 43.080/02
						   	0.00,;				// [19] Valor incentivo a prod.leite-MG
					      	0.00,;				// [20] BASENDES
					      	0.00})				// [21] ICMNDES				      
      
		               Endif
		            Else
		               If nPos==0
						If F3_TIPO<>"S"                   
			                   If lRemAmb
			                       AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
			                       F3_ESTADO,;					// [2] Estado
			                       0,;	// [3] Valor Contabil
			                       0,;	// [4] Base de Calculo
			                       0,;	// [5] ICMS Outras             
						           0,;	// [6] ICMS Retido
					   	           0,;	// [7] ICMS Isento
			           	           0,;	// [08] Valor do ICMS 
			           	           0,;	// [09] Base de Calculo IPI
			           	           0,;	// [10] Valor do IPI  
			           	           0,;	// [11] IPI Isento    
			           	           0,; // [12] IPI Outras 
			           	           0,;  // [13] ICMS NORMAL  
			           	           0,;  // [14] ICMS ST. INT.	
			           	           0,; //[15] CRED PRES ST
			           	           GetMv("MV_ESTADO"),; 				// [16] UF onde esta localizada a Matriz/Filial
					               0,;	   	// [17] Valor antecipacao			           	  
			                       0,;   	// [18] Valor ICMS sem debito de impsoto decreto 43.080/02			        
			                       0,;      // [19] Valor incentivo a prod.leite-MG
			                       0,;		// [20] BASENDES
					      			  0})		// [21] ICMNDES	

			                   Else  
			                       AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
			                       F3_ESTADO,;					// [2] Estado
			                       F3_VALCONT,;	// [3] Valor Contabil
			                       F3_BASEICM,;	// [4] Base de Calculo
			                       F3_OUTRICM,;	// [5] ICMS Outras             
						           Iif(lProcST,F3_ICMSRET-IIF(lExist,F3_OBSSOL,0),0),;	// [6] ICMS Retido
					   	           F3_ISENICM,;	// [7] ICMS Isento
			           	           F3_VALICM,;	// [08] Valor do ICMS 
			           	           F3_BASEIPI,;	// [09] Base de Calculo IPI
			           	           F3_VALIPI,;	// [10] Valor do IPI  
			           	           F3_ISENIPI,;	// [11] IPI Isento    
			           	           F3_OUTRIPI,; // [12] IPI Outras 
			           	           IIF(lExist,F3_OBSICM,0),;  // [13] ICMS NORMAL  
			           	           IIF(lExist,F3_OBSSOL,0),;  // [14] ICMS ST. INT.	
			           	           IIF(lProcST,F3_CRPRST, 0),; //[15] CRED PRES ST
			           	           GetMv("MV_ESTADO"),; 				// [16] UF onde esta localizada a Matriz/Filial
					           F3_VALANTI,;	   	// [17] Valor antecipacao			           	  
			                           F3_VL43080,;   	// [18] Valor ICMS sem debito de impsoto decreto 43.080/02			        
			        	           F3_VLINCMG,;      // [19] Valor incentivo a prod.leite-MG
			        	           F3_BASNDES,;
			        	           F3_ICMNDES})
			        	           
			        	       EndIf
			        	   Endif
		               Else 
						If F3_TIPO<>"S"
			                   If lRemAmb
			                       aResumo[nPos,3]+=0
			                       aResumo[nPos,4]+=0
			                       aResumo[nPos,5]+=0
				                   aResumo[nPos,6]+=0
				                   aResumo[nPos,7]+=0
		           		           aResumo[nPos,08]+=0
				           	       aResumo[nPos,09]+=0
				           	       aResumo[nPos,10]+=0
					           	   aResumo[nPos,11]+=0
					           	   aResumo[nPos,12]+=0		              
					           	   aResumo[nPos,13]+=0
					           	   aResumo[nPos,14]+=0
					           	   aResumo[nPos,15]+=0
					           	   aResumo[nPos,17]+=0
					           	   aResumo[nPos,18]+=0			           	  
					           	   aResumo[nPos,19]+=0
										aResumo[nPos,20]+=0
					           	   	aResumo[nPos,21]+=0				           	  
							   Else
				                   aResumo[nPos,3]+=F3_VALCONT
				                   aResumo[nPos,4]+=F3_BASEICM
				                   aResumo[nPos,5]+=F3_OUTRICM
					               aResumo[nPos,6]+=Iif(lProcST,F3_ICMSRET-IIF(lExist,F3_OBSSOL,0),0)
					               aResumo[nPos,7]+=F3_ISENICM
			           		       aResumo[nPos,08]+=F3_VALICM
					           	   aResumo[nPos,09]+=F3_BASEIPI
					           	   aResumo[nPos,10]+=F3_VALIPI
					           	   aResumo[nPos,11]+=F3_ISENIPI
					           	   aResumo[nPos,12]+=F3_OUTRIPI		              
					           	   aResumo[nPos,13]+=IIF(lExist,F3_OBSICM,0)
					           	   aResumo[nPos,14]+=IIF(lExist,F3_OBSSOL,0)
					           	   aResumo[nPos,15]+=IIF(lProcST, F3_CRPRST,0)
					           	   aResumo[nPos,17]+=F3_VALANTI
					           	   aResumo[nPos,18]+=F3_VL43080			           	  
					           	   aResumo[nPos,19]+=F3_VLINCMG
					           	   aResumo[nPos,20]+= F3_BASNDES
					           	   aResumo[nPos,21]+= F3_ICMNDES		           	  
					   		   Endif
			               Endif
                       EndIf
		            Endif   
	             Endif     
	          Endif   
	 		  RecLock(cArqSF3,.F.)
	          (cArqSF3)->CONTR :="*"
	          (cArqSF3)->(MsUnLock())
	       Endif   
	       (cArqSF3)->(dbseek(" "))
	       dbSelectArea("SF3")
	       Mtr930Fil(aAreaSM0,(cArqSF3)->FILIAL,2)
	   Enddo
	   (cArqSF3)->(dbSetOrder(1))
	   dbselectarea(cAliasSF3)
	Else                                           
  	   Mtr930Fil(aAreaSM0,cFilProc,1)
	   If .T. //F3_ESTADO!="EX"
		  cClieFor	:=	F3_CLIEFOR+F3_LOJA
		  If nTipoMov==1
		     If(F3_TIPO$"DB",dbSelectArea("SA1"),dbSelectArea("SA2"))
		  Else
		     If(F3_TIPO$"DB",dbSelectArea("SA2"),dbSelectArea("SA1"))
		  Endif   
		  dbSeek(F3Filial(Alias())+cClieFor)   //xFilial()
		  dbSelectArea(cArqTemp)                                                		
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³Verifica o valor do ICMS Retido de acordo com a configuracao da TES     ³
		  //³Quando o campo F3_CREST existir e estiver configurado como "4",         ³
		  //³o valor do ICMS retido nao deve ser apresentado na coluna de observacoes³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          lProcST := .T.
       	 	If F3_CREDST == "4" .And. lP1IcmST .And. F3_CFO < "5"
                  	lProcST := .T.  
             	Elseif (cArqTemp)->F3_CREDST == "4" .And. (lExist .Or. !lP1IcmST )
				  lProcST := .F.  
             	Elseif !lExist
				  	lProcST := .T.
             	Endif
		  If nTipoMov==1
			 cInscr := If( F3_TIPO$"DB",SA1->A1_INSCR,SA2->A2_INSCR)
			 cTipo  := If( F3_TIPO$"DB",SA1->A1_TIPO,SA2->A2_TIPO)
	      else
			 cInscr := If( F3_TIPO$"DB",SA2->A2_INSCR,SA1->A1_INSCR)
			 cTipo  := If( F3_TIPO$"DB",SA2->A2_TIPO,SA1->A1_TIPO)
	      EndIf   
		  If (ALLTRIM(F3_CFO)$"618/619/545/645/553/653/751/563/663") .Or. (ALLTRIM(F3_CFO)$"6107/6108/5258/6258/5307/6307/5357/6357") .or. "ISENT" $Upper(cInscr) .or. (empty(cInscr) .and. cTipo != "L")
	         cContrib := "NC"
		  Else          
			 cContrib :=	"CO"
		  EndIf
		  if nTipoMov==1
			 cContrib :=	"CO"
		  EndIf	
		  nPos:=Ascan(aResumo,{|x|x[1]==cContrib.and.x[2]==F3_ESTADO})
	      If (Subs(F3_CFO,1,3) $ "999#000") // nao imprimi demonstrativo para transferencias	
		     If nPos==0
			    AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
	  		    F3_ESTADO,;					// [2] Estado
			    0.00,;	// [3] Valor Contabil
			    0.00,;	// [4] Base de Calculo
			    0.00,;	// [5] ICMS Outras
			    0.00,;	// [6] ICMS Retido
	           	0.00,;	// [7] ICMS Isento
	   	    	0.00,;	// [08] Valor do ICMS 
		    	0.00,;	// [09] Base de Calculo IPI
		    	0.00,;	// [10] Valor do IPI  
		    	0.00,;	// [11] IPI Isento    
                0.00,;  // [12] IPI Outras 
			    0.00,;  // [13] ICMS NORMAL
		        0.00,;  // [14] ICMS ST. INT.
		        0.00,;  // [15] CRED PRES ST 
		        GetMv("MV_ESTADO"),; 	// [16] UF onde esta localizada a Matriz/Filial
     		    0.00,;					// [17] Valor antecipacao  
     		    0.00,;					// [18] Valor ICMS sem debito de impsoto decreto 43.080/02
     		    0.00,;					// [19] Valor incentivo a prod.leite-MG
     		    0.00,;					// BASNDES
     		    0.00})					// ICMNDES
	         Endif
	      Else
		     If nPos==0
		         If lRemAmb
			         AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
	  		         F3_ESTADO,;					// [2] Estado
  				     0,;	// [3] Valor Contabil
   				     0,;	// [4] Base de Calculo
				     0,;	// [5] ICMS Outras
				     0,;	// [6] ICMS Retido
				     0,;			// [7] ICMS Isento
				     0,;			// [08] Valor do ICMS 
				     0,;			// [09] Base de Calculo IPI
				     0,;			// [10] Valor do IPI  
				     0,;			// [11] IPI Isento    
				     0,;			// [12] IPI Outras 
				     0,;	// [13] ICMS NORMAL   
				     0,;	// [14] ICMS ST. INT.
	            	 0,;//[15] CRED PRES ST
	            	 GetMv("MV_ESTADO"),;  								// [16] UF onde esta localizada a Matriz/Filial
	 		         0,;		// [17] Valor antecipacao
	 		         0,;		// [18] Valor ICMS sem debito de imposto decreto 43.080/02
	 		         0,;		// [19] Valor incentivo a prod.leite-MG
	 		         0,;		// [20] BASNDES
	 		         0})		// [21] ICMNDES
			     Else
			         AADD(aResumo,{	cContrib,;					// [1] Flag de Contribuinte
	  		         F3_ESTADO,;					// [2] Estado
  				     aSF3[ColF3("F3_VALCONT")],;	// [3] Valor Contabil
   				     aSF3[ColF3("F3_BASEICM")],;	// [4] Base de Calculo
				     aSF3[ColF3("F3_OUTRICM")],;	// [5] ICMS Outras
				     Iif(lProcST,aSF3[ColF3("F3_ICMSRET")]-IIF(lExist,aSF3[ColF3("F3_OBSSOL")],0),0),;	// [6] ICMS Retido
				     aSF3[ColF3("F3_ISENICM")],;			// [7] ICMS Isento
				     aSF3[ColF3("F3_VALICM")],;			// [08] Valor do ICMS 
				     aSF3[ColF3("F3_BASEIPI")],;			// [09] Base de Calculo IPI
				     aSF3[ColF3("F3_VALIPI")],;			// [10] Valor do IPI  
				     aSF3[ColF3("F3_ISENIPI")],;			// [11] IPI Isento    
				     aSF3[ColF3("F3_OUTRIPI")],;			// [12] IPI Outras 
				     IIF(lExist,aSF3[ColF3("F3_OBSICM")],0),;	// [13] ICMS NORMAL   
				     IIF(lExist,aSF3[ColF3("F3_OBSSOL")],0),;	// [14] ICMS ST. INT.
	            	 IIF(lProcST, aSF3[ColF3("F3_CRPRST")], 0),;//[15] CRED PRES ST
	            	 GetMv("MV_ESTADO"),;  								// [16] UF onde esta localizada a Matriz/Filial
	 		         aSF3[ColF3("F3_VALANTI")],;		// [17] Valor antecipacao
	 		         aSF3[ColF3("F3_VL43080")],;		// [18] Valor ICMS sem debito de imposto decreto 43.080/02
	 		         aSF3[ColF3("F3_VLINCMG")],;		// [19] Valor incentivo a prod.leite-MG
	 		         aSF3[ColF3("F3_BASNDES")],;							// [20] BASNDES
	 		         aSF3[ColF3("F3_ICMNDES")]})
			     EndIf
		     Else 
		        If !lRemAmb
			        aResumo[nPos,03]+=aSF3[ColF3("F3_VALCONT")]
			        aResumo[nPos,04]+=aSF3[ColF3("F3_BASEICM")]
			        aResumo[nPos,05]+=aSF3[ColF3("F3_OUTRICM")]
			        aResumo[nPos,06]+=Iif(lProcST,(aSF3[ColF3("F3_ICMSRET")]-IIF(lExist,aSF3[ColF3("F3_OBSSOL")],0)),0)
			        aResumo[nPos,07]+=aSF3[ColF3("F3_ISENICM")]
			        aResumo[nPos,08]+=aSF3[ColF3("F3_VALICM")]
			        aResumo[nPos,09]+=aSF3[ColF3("F3_BASEIPI")]
			        aResumo[nPos,10]+=aSF3[ColF3("F3_VALIPI")]
			        aResumo[nPos,11]+=aSF3[ColF3("F3_ISENIPI")]
			        aResumo[nPos,12]+=aSF3[ColF3("F3_OUTRIPI")]
			        aResumo[nPos,13]+=IIF(lExist,aSF3[ColF3("F3_OBSICM")],0)
			        aResumo[nPos,14]+=IIF(lExist,aSF3[ColF3("F3_OBSSOL")],0)
			        aResumo[nPos,15]+=IIF(lProcST,aSF3[ColF3("F3_CRPRST")],0)
                    aResumo[nPos,17]+=aSF3[ColF3("F3_VALANTI")]	
                    aResumo[nPos,18]+=aSF3[ColF3("F3_VL43080")]		           	  
	                aResumo[nPos,19]+=aSF3[ColF3("F3_VLINCMG")]
	                aResumo[nPos,20]+= aSF3[ColF3("F3_BASNDES")]
	                aResumo[nPos,21]+= aSF3[ColF3("F3_ICMNDES")]		           	  
		        EndIf
		     Endif
		  Endif   
	   Endif
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Restaura a filial e area corrente ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   Mtr930Fil(aAreaSM0,cFilProc,2)
	Endif
Endif
dbSelectArea(cSvAlias)

RETURN

//-----------------------------------------------------------------------
/*/{Protheus.doc} VerICMRET
Retorna  Base ou  o Valor do ICSM Retido, porem eliminando valores que estejam com CREDST = 4 

@param  cCampo  - Campo a ser tratado
		nValor - Conteudo do Campo(Valor)
		lObsSol - Indica se ira utilizar o valor do OBSSOL 
		aDadSf3 - Valores dos campoos chave para o seek na SFT

@author Thiago Yoshiaki Miyabara Nascimento
@since 21/05/14
@version 1.00      

@Return	cRet - Mensagem de observacao para o FECP

/*/

//-----------------------------------------------------------------------
Static Function VerICMRET(cCampo,nValor,lObsSol,aDadSf3,lP1IcmST)

Local   cFilial  	:= aDadSf3[1,1]
Local 	 cCREDST	:= aDadSf3[1,2]
Local 	 nBASERET	:= aDadSf3[1,3]
Local 	 nICMSRET	:= aDadSf3[1,4]
Local 	 nOBSSOL	:= aDadSf3[1,5]
Default lObsSol  	:= .T.

If cCREDST == "4" .And. !lP1IcmST
	Do Case
		Case cCampo == "F3_BASERET"
		nValor -= nBASERET
	Case cCampo == "F3_ICMSRET"
		nValor -= IIF(lObsSol,(nICMSRET+nOBSSOL),nICMSRET)
	EndCase
EndIF
		
Return nValor
