#Include 'Protheus.ch'
#Define  CRLF    (chr(13)+chr(10))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MA680INC ³ Autor ³ Fernando Mazzarolo   ³ Data ³ 27-08-2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de BackFlush de Producao. 				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Logico			                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA680									                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MA680INC()

Local nOK    := PARAMIXB[1]
Local aOperAnt := {}

If nOK == 1 // confirmou a inclusao
	
	lRet := U_ATUAPONT()
	
EndIf


Return( lRet )



User Function ATUAPONT()

Local aOperAnt := {}
Local cMensLog := ""
Local aArea    := GetArea()
Local cOP      := SH6->H6_OP
Local nI

Local dDataSC2 := dDataBase //Tarasconi em 27.02.2014 - declarei a variavale pois em alguns casos deu erro, variable does not exist DDATASC2 on U_ATUAPONT(PE_MA680INC.PRW) 25/06/2013 14:01:42 line : 294

//local l250Auto := .t.

DbSelectarea("SC2")
DbSetOrder(1)
DbSeek( xFilial("SC2") + SH6->H6_OP )

//tarasconi em 17.03.2014 tratamento recursividade da rotina
If ( Empty(SC2->C2_BKPDATR) .and. Empty(SC2->C2_BKPQUJE) ) // .or. (  (SC2->C2_BKPDATR <> SC2->C2_DATRF) .and. (SC2->C2_BKPQUJE <> SC2->C2_QUJE) )
	RecLock("SC2",.f.)
	SC2->C2_BKPDATR := SC2->C2_DATRF
	SC2->C2_BKPQUJE := SC2->C2_QUJE
	MsUnLock()
EndIf

nQtdOP    := SC2->C2_QUANT
dDataSC2  := SC2->C2_DATRF
nQtdEnt   := SC2->C2_QUJE

//VERIFICA SE TEM ALGUM OPERACAO PARA ESSE PRODUTO MENOR QUE A OPERACAO APONTADA
cQuery := " SELECT * "
cQuery += " FROM " + RetSqlName("SG2") + CRLF
cQuery += " WHERE G2_FILIAL   = '" + xFilial("SG2")  + "' " + CRLF
cQuery += " AND   G2_PRODUTO  = '" + SH6->H6_PRODUTO   + "' " + CRLF
//FERNANDO 10.12.12 - COLOCADO PARA QUANDO O PRODUTO TEM MAIS DE 1 ROTEIRO AI VAI ESTAR INFORMADO
If !Empty(  SH6->H6_CODROT )
	cQuery += " AND G2_CODIGO = '" + SH6->H6_CODROT    + "' " + CRLF //
EndIf

cQuery += " AND   G2_OPERAC   < '" + SH6->H6_OPERAC    + "' " + CRLF // id operacao
cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
cQuery += " ORDER BY G2_OPERAC     " + CRLF
MEMOWRITE( "\CPROVA\PE_MT680VAL_1.SQL" ,cQuery ) // Grava query na pasta cprova
//cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.) // executa query
DbGoTop()
While !Eof()
	
	aAdd ( aOperAnt, { TW1->G2_OPERAC, TW1->G2_RECURSO, TW1->G2_LOTEPAD , TW1->G2_TEMPAD , "" , "" , SH6->H6_DATAINI ,  TW1->G2_FERRAM })
	
	DbSelectArea("TW1")
	DbSkip()
EndDo
DbSelectArea("TW1")
DbCloseArea()

DbSelectArea("SH6")


/*
// trecho comentado por Luciano Correa em 25/06/13, após o desenvolvimento da função CalcTempo.prw disparada por gatilhos, não é necessário se preocupar
// com data e hora da tarefa, pois se for backflush basta o tempo real...

//Ajusta Horario de tras para frente
cHrPad := SH6->H6_HoraIni //     Left( Time() , 5 )

nHr    := Val(Substr(cHrPad,1,2))
nMin    := Round( Val(Substr(cHrPad,4,2)) / 60,2 )
nHrPad := nHr + nMin

nTotOper := Len( aOperAnt )
While nTotOper > 0
	
	nHr    := Val(Substr(cHrPad,1,2))
	nMin    := Round( Val(Substr(cHrPad,4,2)) / 60,2 )
	nHrPad := nHr + nMin
	
	nLotePad  := aOperAnt[nTotOper][3]
	nTempoPad := aOperAnt[nTotOper][4]
	
	nTempoTar := 0
	
	If nLotePad > 0
		nTempoTar := ( nTempoPad * nQtdOP ) / nLotePad
	Else
		nTempoTar := nTempoPad
	EndIf
	
	nTempoTar := ( nTempoTar / 100 )
	nHrPad -= nTempoTar
	
	
nt   := Int( nHrPad )
	nDec   := Round( (( nHrPad - nInt ) * 60) , 0)
	cHrTar := StrZero( nInt ,2 ) + ":" + StrZero( nDec, 2)
	
	aOperAnt[nTotOper][5] := cHrTar //Hr Ini
	aOperAnt[nTotOper][6] := cHrPad //Hr Fim
	
	cHrPad := cHrTar
	
	If nHrPad < 0
		aOperAnt[nTotOper][7] -= 1
	EndIf
	
	//nao pode ser igual, entao diminuo pelo menos 1 minuto
	If aOperAnt[nTotOper][5] == aOperAnt[nTotOper][6]
		
		If Right( aOperAnt[nTotOper][5] ,1) == "0"
			
			If SubStr( aOperAnt[nTotOper][5] ,4,1) == "0"
				If SubStr( aOperAnt[nTotOper][5] ,1,2) == "00"
					aOperAnt[nTotOper][5] := "23:59"
					aOperAnt[nTotOper][7] -= 1
					cHrPad := aOperAnt[nTotOper][5]
				Else
					aOperAnt[nTotOper][5] := cValtochar( Val(SubStr( aOperAnt[nTotOper][5] ,1,2) ) -1 ) + ":59"
					cHrPad := aOperAnt[nTotOper][5]
					
				EndIf
			Else
				aOperAnt[nTotOper][5] := Left(aOperAnt[nTotOper][5],3) +  cValtochar( Val(SubStr( aOperAnt[nTotOper][5] ,4,1) ) -1 ) + "9"
				cHrPad := aOperAnt[nTotOper][5]
			EndIf
		Else
			aOperAnt[nTotOper][5] := Left(aOperAnt[nTotOper][5],4)+ cValtochar(  Val( Right( aOperAnt[nTotOper][5] ,1) ) -1 )
			cHrPad := aOperAnt[nTotOper][5]
		EndIf
	EndIf
	
	nTotOper -= 1
EndDo
*/

//Tem registros obrigatorios menor agora vamos verificar se ja nao foi apontado nessa op.
If Len( aOperAnt ) > 0
	
	For nI := 1 To Len(aOperAnt)
		
		
		If AllTrim(SC2->C2_PROGRAM) <> "OP"
			
			////Fernando Mazzarolo - 5/12/12 - Colocado pq quanto o usuario lanca a ultima OP a mesma fica com o status finalizada.
			lAltDtSC2 := .f.
			dDataSC2  := SC2->C2_DATRF
			nQtdEnt   := SC2->C2_QUJE
			
			//EndIf
			
			///Fernando 05/12/12 -> Colocado pq se o usuario lancar no ultimo roteiro a rotina padrao
			//                       grava esse campo nao permitindo lancamento nos roteiros anteriores.
			//If !Empty( SC2->C2_DATRF ) .And. SC2->C2_QUJE > 0 .And. AllTrim(SC2->C2_PROGRAM) <> "OP"
			
			//tarasconi em 17.03.2014 tratamento recursividade da rotina
			If ( Empty(SC2->C2_BKPDATR) .and. Empty(SC2->C2_BKPQUJE) ) .or. (  (SC2->C2_BKPDATR <> SC2->C2_DATRF) .and. (SC2->C2_BKPQUJE <> SC2->C2_QUJE) )
				RecLock("SC2",.f.)
				SC2->C2_BKPDATR := SC2->C2_DATRF
				SC2->C2_BKPQUJE := SC2->C2_QUJE
				MsUnLock()
			EndIf
						
			lAltDtSC2 := .t.
			RecLock("SC2",.f.)
			SC2->C2_DATRF   := CtoD("")
			SC2->C2_QUJE    := 0
			SC2->C2_PROGRAM := "OP"
			MsUnLock()
			
		EndiF
		
		
		
		lNaoTemApont := .t.
		//VERIFICO SE NAO ACHAR O APONTAMENTO DE PRODUCAO MENOR
		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName("SH6") + CRLF
		cQuery += " WHERE H6_FILIAL   = '" + xFilial("SH6")   + "' " + CRLF
		cQuery += " AND   H6_OP       = '" + SH6->H6_OP         + "' " + CRLF
		cQuery += " AND   H6_PRODUTO  = '" + SH6->H6_PRODUTO    + "' " + CRLF
		cQuery += " AND   H6_OPERAC   = '" + aOperAnt[nI,1] + "' " + CRLF // operacao
		//FERNANDO 10.12.12 - COLOCADO PARA QUANDO O PRODUTO TEM MAIS DE 1 ROTEIRO AI VAI ESTAR INFORMADO
		If !Empty(  SH6->H6_CODROT )
			cQuery += " AND H6_CODROT = '" + SH6->H6_CODROT    + "' " + CRLF //
		EndIf
		
		cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
		MEMOWRITE( "\CPROVA\PE_MT680INC_2.SQL" ,cQuery ) // Grava query na pasta cprova
		//cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TWA", .F., .T.) // executa query
		If !Eof()
			lNaoTemApont := .f.	//achei entao coloca como falso para nao executar a rot automatica abaixo
		EndIf
		DbSelectArea("TWA")
		DbCloseArea()
		DbSelectArea("SH6")
		
		If lNaoTemApont 		//NAO ACHEI O APONTAMENTO ENTAO VAMOS INCLUIR
			
			aMata680 := {}
			aadd(aMata680,{"H6_FILIAL"   ,  xFilial("SH6")     	,Nil})
			aadd(aMata680,{"H6_OP"       ,  SH6->H6_OP	     	,Nil})
			aadd(aMata680,{"H6_PRODUTO"  ,  SH6->H6_PRODUTO  	,Nil})
			aadd(aMata680,{"H6_LOCAL"    ,  SH6->H6_LOCAL	    ,Nil})
			aadd(aMata680,{"H6_CODROT"   ,  SH6->H6_CODROT	    ,Nil})
			aadd(aMata680,{"H6_OPERAC"   ,  aOperAnt[nI,1]   	,Nil})
			// alterado por Luciano Correa em 25/06/13, estava sugerindo o recurso da última operação e não o recurso desta etapa...
			//aadd(aMata680,{"H6_RECURSO"  ,  SH6->H6_RECURSO  	,Nil})
			aadd(aMata680,{"H6_RECURSO"  ,  aOperAnt[nI,2]  	,Nil})
			//aadd(aMata680,{"H6_FERRAM"   ,  aOperAnt[nI,8]  	,Nil})
			//aadd(aMata680,{"H6_QTDPERD"  ,  0   			    ,Nil})
			aadd(aMata680,{"H6_QTDPROD"  ,  SH6->H6_QTDPROD     ,Nil})
			//aadd(aMata680,{"H6_DTAPONT"  ,  dDataBase        	,Nil})
			//aadd(aMata680,{"H6_TPAPONT"  ,  "1"		        	,Nil})
			// comentada data e hora da tarefa, backflush deve considerar somente o tempo padrão...
			//aadd(aMata680,{"H6_HORAINI"  ,  aOperAnt[nI,5]      ,Nil})
			//aadd(aMata680,{"H6_HORAFIN"  ,  aOperAnt[nI,6]      ,Nil})
            //tarasconi em 07.08.2014 - voltei esteste campos com ddatabase conforme SX3
			//aadd(aMata680,{"H6_DATAINI"  ,  dDataBase	   		,Nil})
			aadd(aMata680,{"H6_DATAFIN"  ,  dDataBase		  	,Nil})
			
			lMsErroAuto := .F.
			
			msExecAuto({|x,y|MATA681(x,y)},aMata680, 3 )
			
			
			If lMsErroAuto
				Mostraerro()
				//cMensLog += " Operacao anterior: " + aOperAnt[nI,1] + " da OP: " +  SH6->H6_OP + " Produto: " + Trim(SH6->H6_PRODUTO) + "	NAO foi Gravada. Verifique!" + CHR(13)+CHR(10)
				//Else
			EndIf
			
			lTemApont := .f.
			//VERIFICO SE NAO ACHAR O APONTAMENTO DE PRODUCAO MENOR
			cQuery := " SELECT * "
			cQuery += " FROM " + RetSqlName("SH6") + CRLF
			cQuery += " WHERE H6_FILIAL   = '" + xFilial("SH6")   + "' " + CRLF
			cQuery += " AND   H6_OP       = '" + SH6->H6_OP         + "' " + CRLF
			cQuery += " AND   H6_PRODUTO  = '" + SH6->H6_PRODUTO    + "' " + CRLF
			cQuery += " AND   H6_OPERAC   = '" + aOperAnt[nI,1] + "' " + CRLF // operacao
			//FERNANDO 10.12.12 - COLOCADO PARA QUANDO O PRODUTO TEM MAIS DE 1 ROTEIRO AI VAI ESTAR INFORMADO
			If !Empty(  SH6->H6_CODROT )
				cQuery += " AND H6_CODROT = '" + SH6->H6_CODROT    + "' " + CRLF //
			EndIf
			
			cQuery += " AND   D_E_L_E_T_ = ' ' " + CRLF
			MEMOWRITE( "\CPROVA\PE_MT680INC_2.SQL" ,cQuery ) // Grava query na pasta cprova
			//cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TWA", .F., .T.) // executa query
			If !Eof()
				lTemApont := .t.	//achei entao coloca como falso para nao executar a rot automatica abaixo
			EndIf
			DbSelectArea("TWA")
			DbCloseArea()
			DbSelectArea("SH6")
			
			IF lTemApont //
				cMensLog += " Operacao anterior: " + aOperAnt[nI,1] + " da OP: " +  SH6->H6_OP + " Produto: " + Trim(SH6->H6_PRODUTO) + " Gravada com sucesso!" + CHR(13)+CHR(10)
			EndIf
			
			//fernando - 5/12/12 - Foi alterado a data e quje , entao volto aqui, assim finalizando o backflush
			//If AllTrim(SC2->C2_PROGRAM) == "OP" //lAltDtSC2
				
			//	RecLock("SC2",.f.)
			//	SC2->C2_DATRF := dDataSC2
			//	SC2->C2_QUJE  := nQtdEnt
			//	SC2->C2_PROGRAM  := Space(len(  SC2->C2_PROGRAM))
			//	MsUnLock()
				
			//EndIf
			
		EndIf
		
        //tarasconi em 17.03.2014 traramento recursividade da rotina
		//If AllTrim(SC2->C2_PROGRAM) == "OP" //lAltDtSC2
		If !Empty(SC2->C2_BKPDATR) .and. !Empty(SC2->C2_BKPQUJE)
			
			RecLock("SC2",.f.)
			SC2->C2_DATRF    := SC2->C2_BKPDATR
			SC2->C2_QUJE     := SC2->C2_BKPQUJE
			SC2->C2_PROGRAM  := Space(len(  SC2->C2_PROGRAM))
			MsUnLock()
			
		EndIf

	Next

EndIf

If Len(cMensLog) > 0
	Alert( cMensLog )
EndIf

RestArea(aArea)

Return( .t. )
