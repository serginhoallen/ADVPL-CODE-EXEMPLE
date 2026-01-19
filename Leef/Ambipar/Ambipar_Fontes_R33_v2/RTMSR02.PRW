#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RTMSR02  ³ Autor ³Patricia A. Salomao    ³ Data ³18.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da Ordem de Coleta                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RTMSR02                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao de Transporte                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ANTONIO C F ³03.05.02³      ³Ajustes.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function RTMSR02()
Local cTitulo  := "Impressao da Ordens de Coleta"
Local cString  := "DTQ"
Local wnrel    := "RTMSR02"
Local cDesc1   := "Este programa ira listar as Ordens de Coleta"
Local cDesc2   := ""
Local cDesc3   := ""
Local tamanho  := "M"   
Local lTMSA460 := .F.

Private aReturn  := {"Zebrado",1,"Administracao",1, 2, 1, "",1 } 
Private cPerg    := "RTMR02"
Private nLastKey := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        	// Viagem Inicial                        ³
//³ mv_par02        	// Viagem Final                          ³
//³ mv_par03        	// Impressao/ Reimpressao                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTMSA460
	Pergunte( "RTMR02", .F. )
Else
	//--Se a chamada do relatorio for a partir
	//--do TMSA460/TMSAF05, chama o grupo de perguntas
	//--do relatorio DESCONSIDERANDO o profile do usuario
	//--Tambem desabilita o botao "Parametros" no relatorio
	Pergunte( "RTMR02", .F.,,,, .F. )
EndIf

wnrel := SetPrint( cString, wnrel, cPerg, @cTitulo, cDesc1, cDesc2, cDesc3, .F., "",, Tamanho )

If nLastKey = 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| RTMSR02Imp(@lEnd,wnRel,cTitulo,tamanho)},cTitulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RTMSR02Imp³ Autor ³Patricia A. Salomao    ³ Data ³18.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTMSR02			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RTMSR02Imp(lEnd,wnRel,cTitulo,tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLin      := 80
Local li        := 99
Local cDescri   := ""
Local cDocTMS   := StrZero(1, Len(DT6->DT6_DOCTMS)) // Documento coleta.
Local nQtdVol   := 0
Local nPeso     := 0
Local cRota     := ""
Local cDescRota := ""
Local cAliasQry := ""

Private m_pag   := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ FORMATA QUERY PARA SELECIONAR OS DADOS A SEREM IMPRESSOS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasQry := GetNextAlias()
BeginSQL Alias cAliasQry
SELECT	DT6.R_E_C_N_O_ RecDT6
FROM	%Table:DT6% DT6
WHERE	DT6.DT6_FILIAL = %xFilial:DT6% AND
		DT6.DT6_FILORI = %Exp:cFilAnt% AND
		DT6.DT6_DOC BETWEEN %Exp:PadR( MV_PAR01, Len(DT6->DT6_DOC) )% AND %Exp:PadR( MV_PAR02, Len(DT6->DT6_DOC) )% AND
		DT6.DT6_SERIE = %Exp:PadR('COL', Len(DT6->DT6_SERIE) )% AND
		DT6.DT6_DOCTMS = %Exp:cDocTMS% AND
		DT6.%notDel%
EndSQL

(cAliasQry)->( DbGoTop() )
While !(cAliasQry)->( Eof() )

	//--Posiciona no registro no DT6:
	DT6->( DbGoTo( (cAliasQry)->RecDT6 ) )

	If Interrupcao(@lEnd)
		Exit
	Endif
	
	If !( DT6->DT6_FIMP == "1" .And. MV_PAR03 == 1 )
		cDescri 	  := ""
		nLin       := 80

		/* Busca a descricao da rota. */
		cDescRota := Space(Len(DA8->DA8_DESC))
		DT5->(dbSetOrder(4))
		DTQ->(dbSetOrder(2))
		DA8->(dbSetOrder(1))
		If DT5->(MsSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
			If DT5->DT5_STATUS == StrZero(1,Len(DT5->DT5_STATUS)) // Em Aberto
				cRota := DT5->DT5_ROTPRE
			Else
				DTQ->(MsSeek(xFilial('DTQ')+DT6->(DT6_FILVGA+DT6_NUMVGA)))
				cRota := DTQ->DTQ_ROTA
			EndIf			
			If DA8->(MsSeek(xFilial("DA8")+cRota))
				cDescRota := DA8->DA8_DESC
			EndIf
		EndIf				
	
		DT5->(dbSetOrder(4))    // DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
		DT5->(dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
		
		//-- Imprime cabecalho com os Dados da Empresa
		RTMSR02Cabec(@nLin, cDescRota)
	
		//-- IMPRIME OS DADOS DA CARGA 
		DUM->(dbSetOrder(1))
		If DUM->(MsSeek(xFilial("DUM")+DT5->(DT5_FILORI+DT5_NUMSOL)))
		   //Imprime o cabecalho dos dados da Carga
			@nLin,000 PSay Padc(" " + "DADOS DA CARGA" + " ",132,"=")
			nLin++			
  			@nLin,000 PSay "Produto                         Embalagem  Volume Previsto  Peso Previsto   Volume Real    Peso Real"
			nLin++	     		

			While !DUM->(Eof()) .And. xFilial("DUM")+DT5->(DT5_FILORI+DT5_NUMSOL) == DUM->(DUM_FILIAL+DUM_FILORI+DUM_NUMSOL)		
			   If nLin > 55
					//-- Imprime cabecalho com os Dados da Empresa
					RTMSR02Cabec(@nLin, cDescRota)
				EndIf	
	
				@nLin,000 PSay RTrim(Posicione("SB1", 1, xFilial('SB1') + DUM->DUM_CODPRO, "B1_DESC"))   
				@nLin,032 PSay	DUM->DUM_CODEMB
				@nLin,057 PSay	Alltrim(TransForm(DUM->DUM_QTDVOL,PesqPict("DUM","DUM_QTDVOL")))	                                                                   
				@nLin,062 PSay Alltrim(TransForm(DUM->DUM_PESO,PesqPict("DUM","DUM_PESO")))		
				@nLin,076 PSay "___________" //"Volume Real "		
				@nLin,089 PSay "___________" //"Peso Real   "
				nLin++         
				nQtdVol += DUM->DUM_QTDVOL
				nPeso   += DUM->DUM_PESO
				li := nLin		
				DUM->(dbSkip())		
			EndDo	            
		EndIf
		
		nLin++
	
		@nLin,000 PSay 'T O T A L --> '
		@nLin,057 PSay Alltrim(TransForm(nQtdVol,PesqPict("DUM","DUM_QTDVOL")))	                                                                   
		@nLin,062 PSay Alltrim(TransForm(nPeso,PesqPict("DUM","DUM_PESO")))	                                                                   	
		@nLin,076 PSay "___________" 
		@nLin,089 PSay "___________" 	
		nLin+=5
	   
		If nLin > 55
			//-- Imprime cabecalho com os Dados da Empresa
			RTMSR02Cabec(@nLin, cDescRota)
		EndIf	
	
		//-- Imprime Dados
		@nLin,000 PSay Padc("",132,"")
		nLin+=1
		@nLin,000 PSay "Data Pedido..: " + DTOC(DT5->DT5_DATSOL) + "   " + Transform(DT5->DT5_HORSOL,PesqPict('DT5','DT5_HORSOL')) 
		@nLin,060 PSay "Hora Chegada.: ___________" 
		@nLin,090 PSay "Hora Saida...: ___________" 
		nLin+=2
		@nLin,060 PSay "Km...........: ___________" 
		nLin+=1

		If nLin > 55
			//-- Imprime cabecalho com os Dados da Empresa
			RTMSR02Cabec(@nLin, cDescRota)
		EndIf	
	
		cDescri := MsMM(DT5->DT5_CODOBS,300)
		If !Empty(cDescri)
			@nLin,000 PSay "Observacao..: "
			While Len( cDescri ) > 0
				@ nLin, 018 PSay AllTrim(Substr( cDescri, 1, 100 ))
				cDescri := Substr( cDescri, 101 )
				nLin++
			EndDo
		EndIf			

		If nLin > 55
			//-- Imprime cabecalho com os Dados da Empresa
			RTMSR02Cabec(@nLin, cDescRota)
		EndIf	
	                                                         
		nLin+=4
		@ nLin,020  PSay "_______________________"
		@ nLin,050  PSay "_______________________________________"
		nLin+=1
		@ nLin,020  Psay Padc("Data",23," ")
		@ nLin,050  PSay Padc("Assinatura",39," ")
		nLin+=1
	
		//-- Atualiza campo DT6_FIMP (Flag de Impressao)
		DT6->( RecLock("DT6", .F.) )
		DT6->DT6_FIMP := "1"
		DT6->( MsUnlock() )
	EndIf	
	(cAliasQry)->( DbSkip() )
EndDo

(cAliasQry)->( DbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	OurSpool(wnrel)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RTMSR02Cab³ Autor ³Patricia A. Salomao    ³ Data ³18.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Cabecalho com os Dados da Empresa                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RTMSR02Cabec(ExpN1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpN1 - No. da Linha                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RTMSR02			                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RTMSR02Cabec(nLin, cDescRota)

Local lSE     := .F. 
Local cFilOri := ''
Local cViagem := '''
Local nRecDUD := 0
Local aCodVei := {}
Local cSeekDUD:= ''
Local cTitulo := 'ORDEM DE COLETA DE CARGAS'
Local cCabec1 := ''
Local cCabec2 := ''
Local cNomPrg := 'RTMSR02'
Local nTamanho:= 'M'
Local lPerg   := .F.
Local nI := 0

Cabec(cTitulo,cCabec1,cCabec2,cNomPrg,nTamanho,IIF(aReturn[4]==1,15,18),,lPerg)
nLin := 6
@nLin,000 PSay "No.Ordem.....: " + DT5->DT5_DOC 
@nLin,060 PSay "Tipo Coleta..: " + Iif(DT5->DT5_TIPCOL == StrZero(1, Len(DT5->DT5_TIPCOL)), "Digitada", "Automatica")
nLin+=2
@nLin,000 PSay "Endereco.....: " + SM0->M0_ENDCOB 
nLin+=1
@nLin,000 PSay "CEP..........: " + SM0->M0_CEPCOB + " - UF " + SM0->M0_ESTCOB
nLin+=1
@nLin,000 PSay "Telefone.....: " + SM0->M0_TEL + " / " + SM0->M0_FAX
nLin+=1
@nLin,000 PSay "Insc.Estadual: " + SM0->M0_INSC 
@nLin,060 PSay "CNPJ.........: " + Transform(SM0->M0_CGC,PesqPict("DUE","DUE_CGC")) 
nLin+=1
@nLin,000 PSay "Emissao......: " + DTOC(DT6->DT6_DATEMI) + "   " + Transform(DT6->DT6_HOREMI,PesqPict('DT6','DT6_HOREMI')) 
@nLin,060 PSay "Rota.........: " + cDescRota
nLin+=2

//----------------- IMPRIME OS DADOS DO SOLICITANTE  
DUE->(dbSetOrder(1)) //Solicitantes
DUE->(MsSeek(xFilial("DUE")+DT5->( DT5_DDD+DT5_TEL )))                           
		
If !Empty(DT5->DT5_SEQEND)
	DUL->(dbSetOrder(1)) // Endereco de Solicitantes
	DUL->(MsSeek(xFilial("DUE")+DT5->(DT5_DDD+DT5_TEL+DT5_SEQEND)))
	lSE := .T.
EndIf

@nLin,000 PSay Padc(" SOLICITANTE ",132,"=") //""
nLin+=1
@nLin,000 PSay "Nome.........: " + DUE->DUE_NOME  
nLin+=1
@nLin,000 PSay "Endereco.....: " + If(lSE,DUL->DUL_END,DUE->DUE_END) 
nLin+=1
@nLin,000 PSay "Bairro.......: " + If(lSE,DUL->DUL_BAIRRO,DUE->DUE_BAIRRO) 
@nLin,060 PSay "CEP..........: " + Transform(If(lSE,DUL->DUL_CEP,DUE->DUE_CEP),PesqPict("DUE","DUE_CEP")) 
nLin+=1
@nLin,000 PSay "Cidade.......: " + Padr(If(lSE,DUL->DUL_MUN,DUE->DUE_MUN),30) 
@nLin,060 PSay "Estado.......: " + If(lSE,DUL->DUL_EST,DUE->DUE_EST) 
nLin+=1
@nLin,000 PSay "CNPJ.........: " + Transform(DUE->DUE_CGC  ,PesqPict("DUE","DUE_CGC")) 
@nLin,060 PSay "Insc.Estadual: " + Transform(DUE->DUE_INSCR,PesqPict("DUE","DUE_INSCR")) 
nLin+=1
@nLin,000 PSay "Telefone.....: " + "(" + DUE->DUE_DDD +") " + DUE->DUE_TEL 
@nLin,060 PSay "Contato......: " + DUE->DUE_CONTAT 
nLin+=1
If Empty(DUE->DUE_HORCOI)
	@nLin,000 PSay "DT Prv.Coleta: " + Dtoc(DT5->DT5_DATPRV)+" Até "+Transform(DT5->DT5_HORPRV,PesqPict("DT5", "DT5_HORPRV"))
	nLin+=1
Else
	@nLin,000 PSay "Coletar das..: " + Transform(DUE->DUE_HORCOI,PesqPict("DUE","DUE_HORCOI")) + " as " + Transform(DUE->DUE_HORCOF,PesqPict("DUE","DUE_HORCOF")) 
	@nLin,060 PSay "DT Prv.Coleta: " + Dtoc(DT5->DT5_DATPRV)+" Até "+Transform(DT5->DT5_HORPRV,PesqPict("DT5", "DT5_HORPRV"))
	nLin+=1
EndIf

If !Empty(DT5->DT5_CLIDES)	
	@nLin,000 PSay Padc(" DESTINATARIO ",132,"=") 
	nLin+=1
	@nLin,000 PSay "Nome.........: " + Posicione("SA1",1,xFilial("SA1")+DT5->(DT5_CLIDES+DT5_LOJDES),"A1_NOME")  
	nLin+=1
	@nLin,000 PSay "Endereco.....: " + SA1->A1_END 
	nLin+=1
	@nLin,000 PSay "Bairro.......: " + SA1->A1_BAIRRO 
	@nLin,060 PSay "CEP..........: " + Transform(SA1->A1_CEP  ,PesqPict("SA1","A1_CEP")) 
	nLin+=1
	@nLin,000 PSay "Cidade.......: " + Padr(SA1->A1_MUN,30) 
	@nLin,060 PSay "Estado.......: " + SA1->A1_EST 
	nLin+=1
	@nLin,000 PSay "Telefone.....: " + "(" + SA1->A1_DDD +") " + SA1->A1_TEL 
	@nLin,060 PSay "Contato......: " + SA1->A1_CONTATO 
	nLin+=2
EndIf	

nRecDUD := 0
DUD->(dbSetOrder(1))
DUD->(dbSeek(cSeekDUD := xFilial('DUD')+DT5->(DT5_FILDOC+DT5_DOC+DT5_SERIE)+cFilAnt))
While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_FILORI) == cSeekDUD
	nRecDUD := DUD->(Recno())
	If DUD->DUD_STATUS <> '4' .And. DUD->DUD_STATUS <> '9'
		Exit
	EndIf
	DUD->(dbSkip())
EndDo
If nRecDUD > 0
	DUD->(dbGoTo(nRecDUD))
	cFilOri := DUD->DUD_FILORI
	cViagem := DUD->DUD_VIAGEM
	DTR->(dbSetOrder(1))
	If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem))
		@nLin,000 PSay Padc(" VEICULO(S) ",132,"=") 
		nLin+=1 
		DUP->(dbSetOrder(1))
		If DUP->(dbSeek(xFilial("DUP")+cFilOri+cViagem))
			@nLin,000 PSay "Motorista"
			nLin+=1
			@nLin,000 PSay Posicione("DA4",1,xFilial("DA4")+DUP->DUP_CODMOT,"DA4_NOME")
			nLin+=2
		EndIf			 
		@nLin,000 PSay "Veiculo" 
		@nLin,060 PSay "Placa"   
		@nLin,089 PSay "Tipo"   
		nLin+=1 
		Aadd(aCodVei,DTR->DTR_CODVEI)
		If !Empty(DTR->DTR_CODRB1)
			Aadd(aCodVei,DTR->DTR_CODRB1)
		EndIf
		If !Empty(DTR->DTR_CODRB2)
			Aadd(aCodVei,DTR->DTR_CODRB2)
		EndIf 
		For nI := 1 To Len(aCodVei)
			@nLin,000 PSay Posicione("DA3",1,xFilial("DA3")+aCodVei[nI],"DA3_DESC")
			@nLin,060 PSay DA3->DA3_PLACA
			@nLin,089 PSay Posicione("DUT",1,xFilial("DUT")+DA3->DA3_TIPVEI,"DUT_DESCRI")
			nLin+=1 
		Next nI
		nLin+=1 
	EndIf
EndIf			
		
Return Nil
