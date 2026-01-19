#INCLUDE "protheus.ch"
#INCLUDE "TBICONN.ch"
#INCLUDE "TOPCONN.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO2     ºAutor  ³Carlos Galimberti   º Data ³  02/17/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Integracao do Tesouraria x ERP                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Instruções de instalação:
- Incluir o campo E1_KEYOR C(100)
- Incluir o campo E1_DTRESG D(8)
- Incluir um indice contendo a chave: E1_KEYOR nomeado pelo nickname KEYOR
*/

User Function FINM901()

Private cCadastro := "Integração da Arrecadação"
Private nOpca     := 0
Private aButtons    := {}


// apenas buscar lançamentos com asterisco na tabela caixa.
// diario: considerar o campo "dtem" para realizar a aglutinação do valor  - chave: data+praca
// acertos: considerar dtlanc para realizar a aglutinacao                  - chave: data + praca
aTitle   := {}
aTimeLog := {}
aLog :={}
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta Tela de Entrada para a Selecao dos Parametros          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aSays := {}
aAdd(aSays,OemToAnsi("Esta rotina irá integrar as provisões a receber") )
aAdd(aSays,OemToAnsi("no sistema de arrecadação. Importante: ") )
aAdd(aSays,OemToAnsi("Verifique os parâmetros antes de continuar.") )
Pergunte("FINM901",.f. )
aAdd(aButtons, { 5,.T.,{|| Pergunte("FINM901",.T. ) } } )
aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro , aSays , aButtons )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nTimeIni := Seconds()
IF ( nOpca == 1 )
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Adiciona Informacoes no Log de Processamento 							³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd( aTitle 	, "Tempo de processamento da Contabilização" ) // "Tempo de processamento da Contabilização"
	aAdd( aTimeLog	, "Início do Processamento : " + Dtoc(MsDate()) + ', ' + "às" + ' ' + SecsToTime( nTimeIni ) + '.' ) // "Início do Processamento : "##"às"
	
	// Executa a contabilizacao
	MsAguarde({|| Finm901Processa( .T. , .T. )},"Integração da Arrecadação","Aguarde a conclusão do processamento...")
	
	aAdd( aTimeLog	, "Fim do processamento" + Dtoc(MsDate()) + ', ' + "às " + ' ' + SecsToTime( nTimeFim := Seconds() ) + '.' ) // "Fim do Processamento    : "##"às"
	aAdd( aTimeLog	, "Processando" + SecsToTime( nTimeFim - nTimeIni ) )//"Duração do processamento: "
	
	aAdd( aLog, aClone( aTimeLog ) )
EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³Gpem110Processa³Autor³Equipe Advanced RH   ³ Data ³14/05/2003³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Processa a Contabilizacao do Modulo SIGAGPE    			     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³NIL                                                   	     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Observa‡„o³                                                      	     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM110  													 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function FINM901Process(lShowProc , lExecInRemote  )
Local cStmt, cKeyResg,cChave, cPrefCR, cTitulo, cParcela, cTipo, cNaturez, cCliente, cLoja, cEmissao, dVencto, dVencrea, dResgate, nValor

//cedulas
aGetArea :=  GetArea()
aAreaSE1 :=  SE1->( GetArea() )

cStmt := "select convert(varchar,TbSARDepositoResgate.Instante,112) dataResgate,convert(varchar,TbSARTurno.DataContabil,112) dataContabil,TbSARDepositoResgate.SARPraca, DepositoResgateId NroResgate, SARMonetariaValor cedula, sum(Quantidade) quantidade, sum(Valor) total  " //--, ct.SARDepositoCorrecaoTipo, ct.SARDepositoCorrecaoTipoNome
cStmt += "from [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARTurno on TbSARTurno.IdSARTurno = TbSARDeposito.IdSARTurno "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoLacre on TbSARDeposito.IdSARDeposito=TbSARDepositoLacre.IdSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoResgate on TbSARDepositoResgate.IdSARDepositoResgate=TbSARDeposito.IdSARDepositoResgate "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoValor on TbSARDepositoValor.IdSARDeposito=TbSARDeposito.IdSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetaria on TbSARDepositoValor.IdSARMonetaria=TbSARMonetaria.IdSARMonetaria "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetariaTipo on TbSARMonetariaTipo.SARMonetariaTipo=TbSARMonetaria.SARMonetariaTipo "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetariaDenominacao on TbSARMonetariaTipo.SARMonetariaDenominacao=TbSARMonetariaDenominacao.SARMonetariaDenominacao "
cStmt += "left  join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoCorrecaoTipo ct on ct.SARDepositoCorrecaoTipo = TbSARDeposito.SARDepositoCorrecaoTipo "
cStmt += "where TbSARDepositoLacre.SARDepositoLacreTipo in (1,3,5,6,7,8) and convert(date, TbSARDepositoResgate.Instante) >= convert(date,'" + DTOS(MV_PAR01) +"',112) and convert(date, TbSARDepositoResgate.Instante) <= convert(date,'" + DTOS(MV_PAR02) +"',112) and SARMonetariaValor >= 2 "
cStmt += "group by convert(varchar,TbSARDepositoResgate.Instante,112),convert(varchar,TbSARTurno.DataContabil,112),TbSARDepositoResgate.SARPraca, DepositoResgateId,SARMonetariaValor "
cStmt += "order by TbSARDepositoResgate.SARPraca, DepositoResgateId, convert(varchar,TbSARDepositoResgate.Instante,112),convert(varchar,TbSARTurno.DataContabil,112) "

TcQuery cStmt NEW ALIAS "XTRBN3"

DBSelectArea("XTRBN3")
XTRBN3->( DBGotop())


While !eof()
	nParc := 0
	
	cKeyResg  :=  strzero(XTRBN3->sarpraca,2) + STR(XTRBN3->NroResgate) // XTRBN3->dataresgate + XTRBN3->datacontabil +
	While !eof() .and. cKeyResg ==  strzero(XTRBN3->sarpraca,2) + STR(XTRBN3->NroResgate) //XTRBN3->dataresgate + XTRBN3->datacontabil +
		nParc++
		cNroResg := xTRBN3->nroresgate
		cPrefCR  := "P"+STRZERO(XTRBN3->sarpraca,2)
		cTitulo  := STRZERO(xTRBN3->nroresgate,9)
		cParcela := strzero(nParc,3)
		ctipo    := "CL"
		cNaturez := "101101"
		cCliente := "000004"
		cLoja    := "01"
		dEmissao := stod(XTRBN3->datacontabil)
		dVencto  := stod(XTRBN3->datacontabil)+5
		dVencrea := DataVAlida(stod(XTRBN3->datacontabil)+5,.t.)
		dResgate := stod(XTRBN3->dataresgate)
		
		nValor := 0
		
		cChave :=  strzero(XTRBN3->sarpraca,2) + STR(XTRBN3->NroResgate) + XTRBN3->dataresgate + XTRBN3->datacontabil //+ STR(XTRBN3->cedula)
		
		While !eof() .and. cChave ==  strzero(XTRBN3->sarpraca,2) + STR(XTRBN3->NroResgate) + XTRBN3->dataresgate + XTRBN3->datacontabil //+ STR(XTRBN3->cedula)  XTRBN3->dataresgate + XTRBN3->datacontabil +
			nValor += XTRBN3->total
			DBSkip()
		Enddo
		
		
		DbSelectArea("SE1")
		DbOrderNickName("KEYOR")
		if MV_PAR03 == 1 .and. !DbSeek(cTipo+cChave) //Exclusão deve ter o registro SE1 posicionado
			
			aArray := { { "E1_PREFIXO" , cPrefCR    		, NIL },;
			{ "E1_NUM"     , cTitulo      				, NIL },;
			{ "E1_NATUREZ" , "101101"					, NIL },;
			{ "E1_PARCELA" , cParcela					, NIL },;
			{ "E1_TIPO"    , cTipo						, NIL },;
			{ "E1_CLIENTE" , cCliente					, NIL },;
			{ "E1_LOJA"    , cLoja						, NIL },;
			{ "E1_KEYOR"    , cTipo+cChave				, NIL },;
			{ "E1_EMISSAO" , dEmissao					, NIL },;
			{ "E1_VENCTO"  ,  dVencto 					, NIL },;
			{ "E1_VENCREA"  , dVencrea					, NIL },;
			{ "E1_DTRESG"   , dResgate					, NIL },;
			{ "E1_VALOR"   , nValor						, NIL }	}
			lMsErroAuto := .f.
			MsExecAuto( { |x,y| FINA040(x,y)}, aArray, 3) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
			
			If lMsErroAuto
				aMsLog := GetAutoGrLog()
				MostraErro()
				ConOut( GetAutoGrLog() )
			Endif
			
			nParc := GravaResgMoedas(cNroResg,nParc,dtos(dEmissao),dtos(dResgate),cChave,1)
		elseif DbSeek(cTipo+cChave) .and. SE1->E1_LA != "S" .and. (E1_SALDO == E1_VLCRUZ) .and. Empty(E1_BAIXA)//efetua alteração caso o titulo nao esteja contabilizado
			if RecLock("SE1",.F.)
				SE1->E1_VALOR   := nValor
				SE1->E1_VLCRUZ  := nValor
				SE1->E1_VALLIQ  := 0
				MSUnlock()
			endif
			GravaResgMoedas(cNroResg,nParc,dtos(dEmissao),dtos(dResgate),cChave,2)
		endif
		DBSelectArea("XTRBN3")
		MsProcTxt("Data contabil: " + dtoc(stod(XTRBN3->datacontabil)) + "  Praca: " + cPrefCR)
	Enddo
	DBSelectArea("XTRBN3")
Enddo
DBCloseArea("XTRBN3")
RestArea( aGetArea )
RestArea( aAreaSE1 )

Return nil

/*
Parâmetros:
cNroResgate  = Numero do resgate fornecido pela transportadora de valores
nParc        = Numero da parcela obtido pela sequencia de titulo do mesmo numero do titulo
cDatacontabil= Data do deposito do númerario no cofre
cResgate     = Evento de sangria realizado pela transportadora de valores
nOper        = 1-evento de inclusão; 2- evento de alteração
*/

Static Function GravaResgMoedas(cNroResgate,nParc,cDatacontabil,cResgate, nOper)
Local cStmt, cKeyResg,cChave, cPrefCR, cTitulo, cParcela, cTipo, cNaturez, cCliente, cLoja, cEmissao, dVencto, dVencrea, dResgate, nValor,aGetArea, aAreaSE1

//moedas
aGetArea :=  GetArea()
aAreaSE1 :=  SE1->( GetArea() )
aXTRBMDN3  :=  XTRBN3->( GetArea())

cStmt := "select convert(varchar,TbSARDepositoResgate.Instante,112) dataResgate,convert(varchar,TbSARTurno.DataContabil,112) dataContabil,TbSARDepositoResgate.SARPraca, DepositoResgateId NroResgate, SARMonetariaValor cedula, sum(Quantidade) quantidade, sum(Valor) total  " //--, ct.SARDepositoCorrecaoTipo, ct.SARDepositoCorrecaoTipoNome
cStmt += "from [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARTurno on TbSARTurno.IdSARTurno = TbSARDeposito.IdSARTurno "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoLacre on TbSARDeposito.IdSARDeposito=TbSARDepositoLacre.IdSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoResgate on TbSARDepositoResgate.IdSARDepositoResgate=TbSARDeposito.IdSARDepositoResgate "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoValor on TbSARDepositoValor.IdSARDeposito=TbSARDeposito.IdSARDeposito "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetaria on TbSARDepositoValor.IdSARMonetaria=TbSARMonetaria.IdSARMonetaria "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetariaTipo on TbSARMonetariaTipo.SARMonetariaTipo=TbSARMonetaria.SARMonetariaTipo "
cStmt += "inner join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARMonetariaDenominacao on TbSARMonetariaTipo.SARMonetariaDenominacao=TbSARMonetariaDenominacao.SARMonetariaDenominacao "
cStmt += "left  join [172.25.1.151\OPENROAD_N3].DbOpenRoadSAR_n3.dbo.TbSARDepositoCorrecaoTipo ct on ct.SARDepositoCorrecaoTipo = TbSARDeposito.SARDepositoCorrecaoTipo "
cStmt += "where TbSARDepositoLacre.SARDepositoLacreTipo in (1,3,5,6,7,8) and convert(date, TbSARDepositoResgate.Instante) >= convert(date,'" + DTOS(MV_PAR01) +"',112) "
cStmt += " and convert(date, TbSARDepositoResgate.Instante) <= convert(date,'" + DTOS(MV_PAR02) +"',112) and SARMonetariaValor < 2 and DepositoResgateId = '"+alltrim(str(cNroResgate)) + "' and "
cStmt += " convert(varchar,TbSARDepositoResgate.Instante,112) = '"+ cResgate + "' " //"and convert(varchar,TbSARTurno.DataContabil,112) = '"+ cDatacontabil +"' "
cStmt += "group by convert(varchar,TbSARDepositoResgate.Instante,112),convert(varchar,TbSARTurno.DataContabil,112),TbSARDepositoResgate.SARPraca, DepositoResgateId,SARMonetariaValor "
cStmt += "order by TbSARDepositoResgate.SARPraca, DepositoResgateId, convert(varchar,TbSARDepositoResgate.Instante,112),convert(varchar,TbSARTurno.DataContabil,112) "

TcQuery cStmt NEW ALIAS "XTRBMDN3"

DBSelectArea("XTRBMDN3")
XTRBMDN3->( DBGotop())


While !eof()
	
	cKeyResg  := strzero(XTRBMDN3->sarpraca,2) + STR(XTRBMDN3->NroResgate)     // XTRBMDN3->dataresgate + XTRBMDN3->datacontabil +
	
	While !eof() .and. cKeyResg ==  strzero(XTRBMDN3->sarpraca,2) + STR(XTRBMDN3->NroResgate)   //XTRBMDN3->dataresgate + XTRBMDN3->datacontabil +
		nParc++
		cPrefCR  := "P"+STRZERO(XTRBMDN3->sarpraca,2)
		cTitulo  := STRZERO(XTRBMDN3->nroresgate,9)
		cParcela := strzero(nParc,3)
		ctipo    := "MD"
		cNaturez := "101101"
		cCliente := "000004"
		cLoja    := "01"
		dEmissao := stod(XTRBMDN3->datacontabil)
		dVencto  := stod(XTRBMDN3->datacontabil)+5
		dVencrea := DataVAlida(stod(XTRBMDN3->datacontabil)+5,.t.)
		dResgate := stod(XTRBMDN3->dataresgate)
		nValor := 0
		
		cChave :=    strzero(XTRBMDN3->sarpraca,2) + STR(XTRBMDN3->NroResgate) + XTRBMDN3->dataresgate + XTRBMDN3->datacontabil //+ STR(XTRBMDN3->cedula)
		While !eof() .and. cChave ==   strzero(XTRBMDN3->sarpraca,2) + STR(XTRBMDN3->NroResgate) + XTRBMDN3->dataresgate + XTRBMDN3->datacontabil //+ STR(XTRBMDN3->cedula)    XTRBMDN3->dataresgate + XTRBMDN3->datacontabil +
			nValor += XTRBMDN3->total
			DBSkip()
		Enddo
		
		
		DbSelectArea("SE1")
		DbOrderNickName("KEYOR")
		if MV_PAR03 == 1 .and. !DbSeek(cTipo+cChave)
			
			aArray := { { "E1_PREFIXO" , cPrefCR    		, NIL },;
			{ "E1_NUM"     , cTitulo      				, NIL },;
			{ "E1_NATUREZ" , "101101"					, NIL },;
			{ "E1_PARCELA" , cParcela					, NIL },;
			{ "E1_TIPO"    , cTipo						, NIL },;
			{ "E1_CLIENTE" , cCliente					, NIL },;
			{ "E1_LOJA"    , cLoja						, NIL },;
			{ "E1_KEYOR"   , cTipo+cChave					, NIL },;
			{ "E1_EMISSAO"  ,dEmissao 					, NIL },;
			{ "E1_VENCTO"  ,dVencto 						, NIL },;
			{ "E1_VENCREA"  , dVencrea					, NIL },;
			{ "E1_DTRESG"   , dResgate					, NIL },;
			{ "E1_VALOR"   , nValor						, NIL }	}
			lMsErroAuto := .f.
			MsExecAuto( { |x,y| FINA040(x,y)}, aArray, 3) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
			
			If lMsErroAuto
				aMsLog := GetAutoGrLog()
				MostraErro()
				ConOut( GetAutoGrLog() )
			Endif
		elseif MV_PAR03 == 1 .and. DbSeek(cTipo+cChave) .and. SE1->E1_LA != "S" .and. (E1_SALDO == E1_VLCRUZ) .and. Empty(E1_BAIXA)//efetua alteração caso o titulo nao esteja contabilizado
			if RecLock("SE1",.F.)
				SE1->E1_VALOR   := nValor
				SE1->E1_VLCRUZ  := nValor
				SE1->E1_VALLIQ  := 0
				MSUnlock()
			endif
			
		elseif MV_PAR03 == 2
			
			aArray := { { "E1_PREFIXO" , cPrefCR    , NIL },;
			{ "E1_NUM"     , cTitulo      			, NIL },;
			{ "E1_NATUREZ" , "101101"				, NIL },;
			{ "E1_PARCELA" , cParcela				, NIL },;
			{ "E1_TIPO"    , cTipo					, NIL }	}
			lMsErroAuto := .f.
			MsExecAuto( { |x,y| FINA040(x,y)}, aArray, 5) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
			
			
			If lMsErroAuto
				aMsLog := GetAutoGrLog()
				MostraErro()
				ConOut( GetAutoGrLog() )
			Endif
			
		endif
		DBSelectArea("XTRBMDN3")
	enddo
	DBSelectArea("XTRBMDN3")
Enddo
DBCloseArea("XTRBMDN3")
RestArea( aGetArea )
RestArea( aAreaSE1 )
RestArea( aXTRBMDN3 )
Return nParc
