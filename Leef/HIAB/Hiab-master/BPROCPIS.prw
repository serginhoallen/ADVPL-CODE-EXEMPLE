#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPROCPIS  ºAutor  ³Marllon             º Data ³  17/15/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Reprocessamento das bases de PIS/COFINS nas notas de Saida  º±±
±±º          ³e Entrada para atender ao EFD PIS/COFINS em notas sem base  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function BPROCPIS()

	Processa( {|| PRecBases() },"Processando Nota Fiscais..." )

Return



Static Function PRecBases()
Local cBkpFilAnt   := cFilAnt
Local nAliPisMV    := GetMV('MV_TXPIS')
Local nAliCofMV    := GetMV('MV_TXCOFIN')
Local cPerg        := 'BPROCPIS'
Local lContinua    := .t.


// grupo de perguntas
PutSx1( cPerg,"01","Filial de:"   ,"","","mv_ch1","C", 2,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","")
PutSx1( cPerg,"02","Filial ate:"  ,"","","mv_ch2","C", 2,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","")
PutSx1( cPerg,"03","Emissão de:"  ,"","","mv_ch3","D", 8,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","")
PutSx1( cPerg,"04","Emissão até:" ,"","","mv_ch4","D", 8,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","")
PutSx1( cPerg,"05","Movimento:"   ,"","","mv_ch5","N", 1,0,0,"C","","","","","MV_PAR05","Entradas","","","","Saidas","","","","","","","","","","")

If ! Pergunte(cPerg, .t.)
	Return
EndIf
		
If MV_PAR05 = 2
	// limpesa dos campos relativos so PIS / COFINS
	cQuery := " UPDATE "+RetSqlName('SF2')+" SET "
	cQuery += " F2_BASIMP5 = 0,"
	cQuery += " F2_VALIMP5 = 0,"
	cQuery += " F2_BASIMP6 = 0,"
	cQuery += " F2_VALIMP6 = 0"
	cQuery += " WHERE "
	cQuery += " F2_FILIAL >= '"+MV_PAR01+"' AND "
	cQuery += " F2_FILIAL <= '"+MV_PAR02+"' AND "
	cQuery += " F2_EMISSAO >= '"+Dtos(MV_PAR03)+"' AND "
	cQuery += " F2_EMISSAO <= '"+Dtos(MV_PAR04)+"' "
	TCSQLExec(cQuery)
	//TCSQLExec('COMMIT')

	// limpesa dos campos relativos so PIS / COFINS
	cQuery := " UPDATE "+RetSqlName('SD2')+" SET "
	cQuery += " D2_BASIMP5 = 0,"
	cQuery += " D2_VALIMP5 = 0,"
	cQuery += " D2_ALQIMP5 = 0,"
	cQuery += " D2_BASIMP6 = 0,"
	cQuery += " D2_VALIMP6 = 0,"
	cQuery += " D2_ALQIMP6 = 0"
	cQuery += " WHERE "
	cQuery += " D2_FILIAL >= '"+MV_PAR01+"' AND "
	cQuery += " D2_FILIAL <= '"+MV_PAR02+"' AND "
	cQuery += " D2_EMISSAO >= '"+Dtos(MV_PAR03)+"' AND "
	cQuery += " D2_EMISSAO <= '"+Dtos(MV_PAR04)+"' "
	TCSQLExec(cQuery)
	//TCSQLExec('COMMIT')

	msginfo('Apuracoes zeradas...')

	BeginSql Alias 'QTDSF2'
		SELECT	Count(F2_FILIAL) as QTDREG
		FROM %Table:SF2% SF2
		WHERE
		F2_FILIAL >= %Exp:MV_PAR01% AND
		F2_FILIAL <= %Exp:MV_PAR02% AND
		F2_EMISSAO >= %Exp:MV_PAR03% AND 
		F2_EMISSAO <= %Exp:MV_PAR04% AND 
		SF2.%notdel%
	EndSql	
	
	BeginSql Alias 'TMPSF2'
		SELECT	F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA
		FROM %Table:SF2% SF2
		WHERE
		F2_FILIAL >= %Exp:MV_PAR01% AND
		F2_FILIAL <= %Exp:MV_PAR02% AND
		F2_EMISSAO >= %Exp:MV_PAR03% AND 
		F2_EMISSAO <= %Exp:MV_PAR04% AND 
		SF2.%notdel%
	EndSql	
	
	
	dbSelectArea('SD2')
	dbSetOrder(3)
	dbSelectArea('TMPSF2')
	ProcRegua( QTDSF2->QTDREG )
	dbGoTop()
	
	Do While ! TMPSF2->( Eof() )
		// posiciona no cabecalho da nota fiscal
		SF2->( dbSeek(TMPSF2->F2_FILIAL+TMPSF2->F2_DOC+TMPSF2->F2_SERIE) )
	
		// seta a filial da NF de forma que posso usar a funcao xFilial() abaixo
		cFilAnt := SF2->F2_FILIAL
		nTBaseImp5 := 0
		nTBaseImp6 := 0
		nTValImp5  := 0
		nTValImp6  := 0
		
		// posiciona nos registros relacionados
		If ! SD2->( dbSeek(xFilial('SD2')+SF2->F2_DOC+SF2->F2_SERIE) )
			MsgInfo('Itens da Nota não Localizado')
			lContinua := .f.
		EndIf
	
		Do  While ! Eof() .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE == xFilial('SD2')+SF2->F2_DOC+SF2->F2_SERIE
			If ! SF4->( dbSeek(xFilial('SF4')+SD2->D2_TES) )
				MsgInfo('TES não localizado')
				lContinua := .f.
			EndIf
		
			If SF2->F2_TIPO $ 'B/D'
				If ! SA2->( dbSeek(xFilial('SA2')+SD2->D2_CLIENTE+SD2->D2_LOJA) )
					MsgInfo('Fornecedor não localizado - NF '+SD2->D2_DOC+'/'+SD2->D2_SERIE)
					lContinua := .f.
				EndIf
			Else
				If ! SA1->( dbSeek(xFilial('SA1')+SD2->D2_CLIENTE+SD2->D2_LOJA) )
					MsgInfo('Cliente não localizado - NF '+SD2->D2_DOC+'/'+SD2->D2_SERIE)
					lContinua := .f.
				EndIf
			Endif
			If ! SB1->( dbSeek(xFilial('SB1')+SD2->D2_COD) )
				MsgInfo('Produto não localizado - NF '+SD2->D2_DOC+'/'+SD2->D2_SERIE)
				lContinua := .f.
			EndIf
		
			If lContinua

				// aliquota configurada nos parametros MV_TXPIS e MV_TXCOFIN
				If SF4->F4_TPREG $ '1/3'  // nao cumulativo
					nAliPis := nAliPisMV
					nAliCof := nAliCofMV
				Else
					nAliPis := SB1->B1_PPIS
					nAliCof := SB1->B1_PCOFINS
				EndIf

				// Campos tratamento Pis(IMP6) e Cofins(IMP5)
				nBaseImp5 := SD2->D2_TOTAL 
				nValImp5  := nBaseImp5*nAliCof/100
				nBaseImp6 := SD2->D2_TOTAL 
				nValImp6  := nBaseImp6*nAliPis/100
				
				SD2->( RecLock('SD2', .f.) )
				If SF4->F4_PISCOF <> '4'   // vai gerar
					If SF4->F4_PISCOF $ '2/3' // COFINS
						SD2->D2_BASIMP5   := nBaseImp5
						SD2->D2_ALQIMP5   := nAliCof
						SD2->D2_VALIMP5   := nValImp5
						nTBaseImp5        += nBaseImp5
						nTValImp5         += nValImp5
					EndIf
					If SF4->F4_PISCOF $ '1/3' // PIS
						SD2->D2_BASIMP6   := nBaseImp6
						SD2->D2_ALQIMP6   := nAliPis
						SD2->D2_VALIMP6   := nValImp6
						nTBaseImp6        += nBaseImp6
						nTValImp6         += nValImp6
					EndIf
				EndIf
				SD2->( msUnLock() )
	
			EndIf
		
			SD2->( dbSkip() )
		EndDo
	    
		// gravacao do SF2
		If lContinua
			SF2->( RecLock('SF2', .f.) )
			If nTBaseImp5 > 0
				SF2->F2_BASIMP5   := nTBaseImp5
				SF2->F2_VALIMP5   := nTValImp5
			EndIf
			If nTBaseImp6 > 0
				SF2->F2_BASIMP6   := nTBaseImp6
				SF2->F2_VALIMP6   := nTValImp6
			EndIf
			SF2->( msUnLock() )
		EndIf
	
		IncProc()
		TMPSF2->( dbSkip() )
	EndDo

	dbSelectArea('QTDSF2')
	dbCloseArea()
	dbSelectArea('TMPSF2')
	dbCloseArea()
	
Else

	// limpesa dos campos relativos so PIS / COFINS
	cQuery := " UPDATE "+RetSqlName('SF1')+" SET "
	cQuery += " F1_BASIMP5 = 0,"
	cQuery += " F1_VALIMP5 = 0,"
	cQuery += " F1_BASIMP6 = 0,"
	cQuery += " F1_VALIMP6 = 0"
	cQuery += " WHERE "
	cQuery += " F1_FILIAL >= '"+MV_PAR01+"' AND "
	cQuery += " F1_FILIAL <= '"+MV_PAR02+"' AND "
	cQuery += " F1_DTDIGIT >= '"+Dtos(MV_PAR03)+"' AND "
	cQuery += " F1_DTDIGIT <= '"+Dtos(MV_PAR04)+"' "
	TCSQLExec(cQuery)
	//TCSQLExec('COMMIT')

	// limpesa dos campos relativos so PIS / COFINS
	cQuery := " UPDATE "+RetSqlName('SD1')+" SET "
	cQuery += " D1_BASIMP5 = 0,"
	cQuery += " D1_VALIMP5 = 0,"
	cQuery += " D1_ALQIMP5 = 0,"
	cQuery += " D1_BASIMP6 = 0,"
	cQuery += " D1_VALIMP6 = 0,"
	cQuery += " D1_ALQIMP6 = 0"
	cQuery += " WHERE "
	cQuery += " D1_FILIAL >= '"+MV_PAR01+"' AND "
	cQuery += " D1_FILIAL <= '"+MV_PAR02+"' AND "
	cQuery += " D1_DTDIGIT >= '"+Dtos(MV_PAR03)+"' AND "
	cQuery += " D1_DTDIGIT <= '"+Dtos(MV_PAR04)+"' "
	TCSQLExec(cQuery)
	//TCSQLExec('COMMIT')

	msginfo('Apuracoes zeradas...')

	BeginSql Alias 'QTDSF1'
		SELECT	Count(F1_FILIAL) as QTDREG
		FROM %Table:SF1% SF1
		WHERE
		F1_FILIAL >= %Exp:MV_PAR01% AND
		F1_FILIAL <= %Exp:MV_PAR02% AND
		F1_DTDIGIT >= %Exp:MV_PAR03% AND 
		F1_DTDIGIT <= %Exp:MV_PAR04% AND 
		SF1.%notdel%
	EndSql	
	
	BeginSql Alias 'TMPSF1'
		SELECT	F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA
		FROM %Table:SF1% SF1
		WHERE
		F1_FILIAL >= %Exp:MV_PAR01% AND
		F1_FILIAL <= %Exp:MV_PAR02% AND
		F1_DTDIGIT >= %Exp:MV_PAR03% AND 
		F1_DTDIGIT <= %Exp:MV_PAR04% AND 
		SF1.%notdel%
	EndSql	
	
	dbSelectArea('SD1')
	dbSetOrder(1)
	dbSelectArea('TMPSF1')
	ProcRegua( QTDSF1->QTDREG )
	dbGoTop()
	
	Do While ! TMPSF1->( Eof() )
		// posiciona no cabecalho da nota fiscal
		SF1->( dbSeek(TMPSF1->F1_FILIAL+TMPSF1->F1_DOC+TMPSF1->F1_SERIE+TMPSF1->F1_FORNECE+TMPSF1->F1_LOJA) )
	
		// seta a filial da NF de forma que posso usar a funcao xFilial() abaixo
		cFilAnt := SF1->F1_FILIAL
		nTBaseImp5 := 0
		nTBaseImp6 := 0
		nTValImp5  := 0
		nTValImp6  := 0
		
		// posiciona nos registros relacionados
		If ! SD1->( dbSeek(xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA) )
			MsgInfo('Itens da Nota não Localizado')
			lContinua := .f.
		EndIf
	
		Do  While ! Eof() .and. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
			If ! SF4->( dbSeek(xFilial('SF4')+SD1->D1_TES) )
				MsgInfo('TES não localizado')
				lContinua := .f.
			EndIf
		
			If SF1->F1_TIPO $ 'B/D'
				If ! SA1->( dbSeek(xFilial('SA1')+SD1->D1_FORNECE+SD1->D1_LOJA) )
					MsgInfo('Cliente não localizado - NF '+SD1->D1_DOC+'/'+SD1->D1_SERIE)
					lContinua := .f.
				EndIf
			Else
				If ! SA2->( dbSeek(xFilial('SA2')+SD1->D1_FORNECE+SD1->D1_LOJA) )
					MsgInfo('Fornecedor não localizado - NF '+SD1->D1_DOC+'/'+SD1->D1_SERIE)
					lContinua := .f.
				EndIf
			Endif
			If ! SB1->( dbSeek(xFilial('SB1')+SD1->D1_COD) )
				MsgInfo('Produto não localizado - NF '+SD1->D1_DOC+'/'+SD1->D1_SERIE)
				lContinua := .f.
			EndIf
		
			If lContinua

				// aliquota configurada nos parametros MV_TXPIS e MV_TXCOFIN
				If SF4->F4_TPREG $ '1/3'  // nao cumulativo ou ambos
					If SB1->B1_PPIS > 0
						nAliPis := SB1->B1_PPIS
					Else
						nAliPis := nAliPisMV
					EndIf
					If SB1->B1_PCOFINS > 0
						nAliCof := SB1->B1_PCOFINS
					Else
						nAliCof := nAliCofMV
					EndIf
				Else
					nAliPis := SB1->B1_PPIS
					nAliCof := SB1->B1_PCOFINS
				EndIf
				
				// Campos tratamento Pis(IMP6) e Cofins(IMP5)
				nBaseImp5 := SD1->D1_TOTAL - (SD1->D1_TOTAL * SF4->F4_BASECOF / 100)
				nValImp5  := nBaseImp5*nAliCof/100
				nBaseImp6 := SD1->D1_TOTAL - (SD1->D1_TOTAL * SF4->F4_BASEPIS / 100)
				nValImp6  := nBaseImp6*nAliPis/100
				
				SD1->( RecLock('SD1', .f.) )
				If SF4->F4_PISCOF <> '4'   // vai gerar
					If SF4->F4_PISCOF $ '2/3' // COFINS
						SD1->D1_BASIMP5   := nBaseImp5
						SD1->D1_ALQIMP5   := nAliCof
						SD1->D1_VALIMP5   := nValImp5
						nTBaseImp5        += nBaseImp5
						nTValImp5         += nValImp5
					EndIf
					If SF4->F4_PISCOF $ '1/3' // PIS
						SD1->D1_BASIMP6   := nBaseImp6
						SD1->D1_ALQIMP6   := nAliPis
						SD1->D1_VALIMP6   := nValImp6
						nTBaseImp6        += nBaseImp6
						nTValImp6         += nValImp6
					EndIf
				EndIf
				SD1->( msUnLock() )
			EndIf
		
			SD1->( dbSkip() )
		EndDo
	    
		// gravacao do SF1
		If lContinua
			SF1->( RecLock('SF1', .f.) )
			If nTBaseImp5 > 0
				SF1->F1_BASIMP5   := nTBaseImp5
				SF1->F1_VALIMP5   := nTValImp5
			EndIf
			If nTBaseImp6 > 0
				SF1->F1_BASIMP6   := nTBaseImp6
				SF1->F1_VALIMP6   := nTValImp6
			EndIf
			SF1->( msUnLock() )
		EndIf
	
		IncProc()
		TMPSF1->( dbSkip() )
	EndDo

	dbSelectArea('QTDSF1')
	dbCloseArea()
	dbSelectArea('TMPSF1')
	dbCloseArea()
	
EndIf

cFilAnt := cBkpFilAnt

Return
