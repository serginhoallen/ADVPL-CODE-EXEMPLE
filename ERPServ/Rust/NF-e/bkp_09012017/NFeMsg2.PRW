#include "rwmake.ch"
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ NFeMsg2      ³ Por: Cesar Chena                ³ Data ³18.11.2010³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Retorna mensagens configuradas para a geracao do XML e impressao ³±±
//±±³          ³ do DANFE para Rust com dados do cliente de entrega no espaco de  ³±±
//±±³          ³ dados adicionais                                                 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico RUST                                                  ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
User Function NFeMsg2(cTipo,cNota)

Local _aAreaItem
Local _cNFD				:= ""				//variavel auxiliar na montagem das notas fiscais de devolucao na variavel _cnfdevol
Local _aiCST			:= {}
Local _aiMSG			:= ""				//Variavel texto para msg da NF
Local _aiMSG2			:= ""				//Variavel texto para Obs da NF
Local _niBCICMSUB		:= 0
Local _ciTIPONF			:= 0
Local _ciNFCompl		:= ""				//variavel para armazenar numero / serie e data de notas complementares
Local _ciNFDevol		:= ""				//armazena numero/serie e data da nota original
Local _ciPedCli			:= ""
Local _aiTes			:= {}
Local _ciTES			:= ""
Local _ciEst			:= ""
Local _ciEndEnt			:= ""
Local lMsg1				:= .F.
Local _niValICMS40		:= 0
Local _niValPIS			:= 0
Local _niValCOFINS		:= 0
Local _niDescZFR		:= 0
Local nI
Local _aiNFDevol		:= {0,0,0,0}		//armazena Vl.ICMS, Base ST, Val.ICMR e Val.IPI da nota original em notas de devolucao
Local _ciSUFRAMA		:= ""
Local _ciPTA			:= ""
Local _cShrink			:= ""
Local _cObs				:= ""
Local _niAliPIS			:= GetMV("MV_TXPIS")/100
Local _niAliCOFINS		:= GetMV("MV_TXCOFIN")/100
Local _ciHAWB       	:= ""
Local _ciDOC			:= ""
Local _niCIF        	:= 0
Local _niII         	:= 0
Local nCont       		:= 0
Local _ciTotContain 	:= ""
Local _cicTotInvoice 	:= ""
Local _ciZ1Msg01 		:= ""
Local _ciZ1Msg02 		:= ""
Local _ciZ1Msg03 		:= ""
Local _ciZ1Msg04 		:= ""
Local _ciZ1Msg05 		:= ""
Local _ciZ1Msg06 		:= ""
Local _ciZ1Msg07 		:= ""
Local _ciZ1Msg08 		:= ""
Local _ciZ1Msg09 		:= ""
Local _ciZ1Msg10 		:= ""   
Local aArea		:= GetArea()
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local _CSEQUEN  := ""

//Setando as ordens das tabelas a serem utilizadas na nota fiscal
dbSelectArea("SA1")
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SB1")
dbSetOrder(1)
dbselectarea("SC5")
dbSetOrder(1)
dbselectarea("SC6")
dbSetOrder(1)
dbselectarea("SD1")
dbsetorder(1)
dbselectarea("SD2")
dbsetorder(3)   
_NUMPED := SD2->D2_PEDIDO
dbSelectArea("SF4")
dbSetOrder(1)
dbSelectArea("SF1")
dbSetOrder(1)
cText := ""

if cTipo == "1"   // saida 

   //	_NUMPED := SD2->D2_PEDIDO
	Dbselectarea("SC5")
	dbsetorder(1)
	Dbseek(XFILIAL("SC5")+_NUMPED) 
	
	_cliNF  := SC5->C5_CLIENTE
	_lojNF  := SC5->C5_LOJACLI
	_cli1   :=_cliNF + _lojNF
	_cliENT := SC5->C5_CLIENT
	_lojENT := SC5->C5_LOJAENT
	_cli2   := _cliENT + _lojENT	
	//_NUMPED := SC5->C5_NUM

	// Adiciona mensagem para nota
	/* GEORGE 04/03/15
	Dbselectarea("SC5")
	dbsetorder(1)
	Dbseek(XFILIAL("SC5")+_NUMPED) 
	*/ 
	If !empty(alltrim(SC5->C5_MENNOTA))
		_cObs += Alltrim(SC5->C5_MENNOTA)+" / "
	Endif 

	// Adiciona mensagem fixa 
	If alltrim(SC5->C5_TIPO)="N"
		_cObs += Alltrim("Declaramos que os produtos encontram-se adequadamente acondicionados para suportar os riscos normais das etapas necessarias a uma operacao de transporte e que atendem a regulamentacao em vigor. / ")	
	Endif 

    // Adiciona mensagem de Procedencia ( endereco do cliente de entrega )    'INFORMAÇOES COMPLEMENTARES'
	If _cli1 <> _cli2
		dbSelectArea("SA1")
		DBSETORDER(1)
		If DBSEEK(XFILIAL("SA1")+ _cliENT + _lojENT)
		
			_cObs += "PROCEDENCIA: "+RTRIM(SM0->M0_CIDENT)+"/"+SM0->M0_ESTENT+" "
			_cObs += RTRIM(SM0->M0_NOMECOM)+" "
			_cObs += "DESTINO: "+RTRIM(SA1->A1_NOME)+" - " 
			_cObs += RTRIM(SA1->A1_END)+" " 
			_cObs += RTRIM(SA1->A1_BAIRRO)+" " 
			_cObs += RTRIM(SA1->A1_MUN)+"/" 
			_cObs += RTRIM(SA1->A1_EST)+" " 
			_cObs += "CNPJ: "+RTRIM(SA1->A1_CGC)+" "
			If !empty(SA1->A1_INSCR)
				_cObs += "IE: "+RTRIM(SA1->A1_INSCR)+" "
			Endif 

		Endif
		
	Endif                   

else        // NF DE ENTRADA OU DE DEVOLUCAO DE VENDAS

	_niBCICMSUB		:= SF1->F1_BRICMS
	_ciTIPONF		:= SF1->F1_TIPO
	_ciDOC			:= SF1->F1_DOC
	_SERIE          := SF1->F1_SERIE
	_FORNECE        := SF1->F1_FORNECE
	_LOJA           := SF1->F1_LOJA

	Dbselectarea("SD1")
	dbsetorder(1)                                                          
	Dbseek(XFILIAL("SD1")+_ciDOC+_SERIE+_FORNECE+_LOJA)
	While _ciDOC == SD1->D1_DOC
		If !empty (alltrim(SD1->D1_MENSAGE)) .and. _ciDOC == SD1->D1_DOC
			_cObs += Alltrim(SD1->D1_MENSAGE) + " "	
		Endif       
		dBSKIP()
		Loop
	End

Endif       

RestArea(aAreaSD2)
RestArea(aAreaSD1)
RestArea(aAreaSA1)
RestArea(aAreaSA2)
RestArea(aAreaSB1)
RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSF4)
RestArea(aArea)

Return(_cObs)
  