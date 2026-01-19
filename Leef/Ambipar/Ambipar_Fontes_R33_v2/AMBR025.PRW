#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AMBR025  ³ Autor ³ Experfite             ³ Data ³02.01.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da ACT                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AMBR025                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBIPAR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AMBR025()

Local cTitulo  := "Impressao da ACT"
Local cString  := "DT6"
Local wnrel    := "AMBR025"
Local cDesc1   := "Este programa ira listar as ACTs"
Local cDesc2   := "em formulário específico"
Local cDesc3   := ""

Private aReturn  := {"Zebrado",1,"Administracao",1, 2, 1, "",1 } 
Private cPerg    := "AMBR025"
Private nLastKey := 0 
Private Tamanho  := "M" // P/M/G
Private Limite   := 132 // 80/132/220

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        	// Ordem de coleta de?                      ³
//³ mv_par02        	// Ordem de coleta até?                     ³
//³ mv_par03        	// Impressao/ Reimpressao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)

Pergunte( cPerg, .F. )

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

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cTitulo,tamanho)},cTitulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ImpDet   ³ Autor ³ Experfite             ³ Data ³02.01.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AMBR025		                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpDet(lEnd,wnRel,cTitulo,tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local li        := 99
Local cDescri   := ''
Local cDocTMS   := StrZero(1, Len(DT6->DT6_DOCTMS)) // Documento coleta.
Local cAliasQry := ''
Local aDadRem   := Array(6)
Local aDadDes   := Array(6)
Local aDadDev   := Array(6)
Local nRecDUD   := 0
Local cFilOri   := ''
Local cViagem   := ''
Local cRota     := ''
Local cDesRot   := ''
Local cCodMot   := ''
Local	cNomMot   := ''
Local cCodVei   := ''
Local cPlaVei   := ''
Local cCodRb1   := ''
Local cPlaRb1   := ''
Local cFroVei   := '' 
Local cFroRb1   := '' 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ FORMATA QUERY PARA SELECIONAR OS DADOS A SEREM IMPRESSOS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAliasQry := GetNextAlias()
BeginSQL Alias cAliasQry
  SELECT DT6.R_E_C_N_O_ RecDT6
    FROM	%Table:DT6% DT6
   WHERE	DT6.DT6_FILIAL = %xFilial:DT6% 
     AND DT6.DT6_FILORI = %Exp:cFilAnt% 
     AND DT6.DT6_DOC BETWEEN %Exp:PadR( mv_par01, Len(DT6->DT6_DOC) )% AND %Exp:PadR( mv_par02, Len(DT6->DT6_DOC) )% 
     AND DT6.DT6_SERIE  = %Exp:PadR('COL', Len(DT6->DT6_SERIE) )% 
     AND DT6.DT6_DOCTMS = %Exp:cDocTMS% 
     AND DT6.%notDel%
EndSQL

(cAliasQry)->( DbGoTop() )
While (cAliasQry)->(! Eof() )

	//--Posiciona no registro no DT6:
	DT6->( DbGoTo( (cAliasQry)->RecDT6 ) )
                                  
	If Interrupcao(@lEnd)
		Exit
	Endif
	
	If !( DT6->DT6_FIMP == "1" .And. mv_par03 == 1 )
	  
		If ( li > 53 )
			li:= 0
			@ li,000 PSAY AvalImp(Limite)
			li:= 7
		EndIf  
		
		Afill(aDadRem,'')
		Afill(aDadDes,'')
		Afill(aDadDev,'')
		
		nRecDUD := 0
		DUD->(dbSetOrder(1))
		DUD->(dbSeek(cSeekDUD := xFilial('DUD')+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)+cFilAnt))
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
			cRota   := Posicione('DTQ',2,xFilial('DTQ')+cFilOri+cViagem,'DTQ_ROTA')
			cDesRot := Posicione('DA8',1,xFilial('DA8')+cRota,'DA8_DESC')
			cCodMot := Posicione('DUP',1,xFilial('DUP')+cFilOri+cViagem,'DUP_CODMOT')
			cNomMot := Posicione('DA4',1,xFilial('DA4')+cCodMot,'DA4_NOME')
			DTR->(dbSetOrder(1))
			If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem))
				cCodVei := DTR->DTR_CODVEI
				cPlaVei := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_PLACA')
				cFroVei := DA3->DA3_FROVEI
				cCodRb1 := DTR->DTR_CODRB1
				cPlaRb1 := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODRB1,'DA3_PLACA')
				cFroRb1 := DA3->DA3_FROVEI
			EndIf
		EndIf							

		//-- Posiciona no agendamento da solicitação de coleta
		DF1->(dbSetOrder(3))
		DF1->(dbSeek(xFilial('DF1')+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
		
		//-- Retorna dados do cliente remetente
		aDadRem[1] := Posicione('SA1',1,xFilial('SA1')+DF1->(DF1_CLIREM+DF1_LOJREM),'A1_NOME')
		aDadRem[2] := SA1->A1_END
		aDadRem[3] := SA1->A1_MUN
		aDadRem[4] := SA1->A1_EST
		aDadRem[5] := SA1->A1_CGC
		aDadRem[6] := SA1->A1_INSCR
		
   	//-- Retorna dados do cliente destinatario
		aDadDes[1] := Posicione('SA1',1,xFilial('SA1')+DF1->(DF1_CLIDES+DF1_LOJDES),'A1_NOME')
		aDadDes[2] := SA1->A1_END
		aDadDes[3] := SA1->A1_MUN
		aDadDes[4] := SA1->A1_EST
		aDadDes[5] := SA1->A1_CGC
		aDadDes[6] := SA1->A1_INSCR
      
      /*
   	//-- Retorna dados do cliente pagador do frete
   	DT5->(dbSetOrder(4))    // DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
		If DT5->(dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
			SA1->(dbSetOrder(4))    
			If SA1->(dbSeek(xFilial("SA1")+DT5->(DT5_TEL+DT5_DDD)))
				aDadDev[1] := SA1->A1_NOME
				aDadDev[2] := SA1->A1_END
				aDadDev[3] := SA1->A1_MUN
				aDadDev[4] := SA1->A1_EST
				aDadDev[5] := SA1->A1_CGC
				aDadDev[6] := SA1->A1_INSCR
			EndIf
		EndIf
		*/                                         
		
  		//-- Retorna dados do local do carregamento
  		DT5->(dbSetOrder(4))    // DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
		If DT5->(dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
			DUL->(dbSetOrder(3))    
			If DUL->(dbSeek(xFilial("DUL") + DT5->DT5_CODSOL + DF1->DF1_SQEREM ))
				aDadDev[1] := DUL->DUL_NOMRED
				aDadDev[2] := DUL->DUL_END
				aDadDev[3] := DUL->DUL_MUN
				aDadDev[4] := DUL->DUL_EST
				aDadDev[5] := DUL->DUL_CGC
				aDadDev[6] := DUL->DUL_INSCR
			EndIf
		EndIf
		
		//-- Remetente / Destinatario
		@ li,015 Psay AllTrim(aDadRem[1])
		@ li,080 Psay AllTrim(aDadDes[1])
		li += 1
		@ li,015 Psay AllTrim(aDadRem[2])
		@ li,080 Psay AllTrim(aDadDes[2])
		li += 1
		@ li,015 Psay AllTrim(aDadRem[3])
		@ li,050 Psay AllTrim(aDadRem[4])
		@ li,080 Psay AllTrim(aDadDes[3])
		@ li,115 Psay AllTrim(aDadDes[4])
		li += 1
		@ li,015 Psay Transform(aDadRem[5],PesqPict('SA1','A1_CGC'))
		@ li,050 Psay AllTrim(aDadRem[6])
		@ li,080 Psay Transform(aDadDes[5],PesqPict('SA1','A1_CGC'))
		@ li,115 Psay AllTrim(aDadDes[6])
		li += 2
             
      //-- Consignatario / Local de emissão e rota
		@ li,015 Psay AllTrim(aDadDev[1])
		@ li,090 Psay Dtoc(DT6->DT6_DATEMI)
		li += 1
		@ li,015 Psay AllTrim(aDadDev[2])
		@ li,080 Psay AllTrim(SM0->M0_NOME)+' '+AllTrim(SM0->M0_CIDCOB)
		li += 1
		@ li,015 Psay AllTrim(aDadDev[3])
		@ li,050 Psay AllTrim(aDadDev[4])
		@ li,080 Psay AllTrim(cDesRot)
		li += 1
		@ li,015 Psay Transform(aDadDev[5],PesqPict('SA1','A1_CGC'))
		@ li,050 Psay AllTrim(aDadDev[6])
		
		//-- Mercadoria transportada
		li += 3 
		DT5->(dbSetOrder(4))    // DT5_FILIAL+DT5_FILDOC+DT5_DOC+DT5_SERIE
		DT5->(dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)))
		DUM->(dbSetOrder(1))
		If DUM->(MsSeek(xFilial("DUM")+DT5->(DT5_FILORI+DT5_NUMSOL)))
			@ li,001 Psay AllTrim(DT6->DT6_DOC)
			@ li,020 Psay TransForm(DUM->DUM_PESO,PesqPict("DUM","DUM_PESO"))		
			@ li,040 Psay AllTrim(Posicione("SB1", 1, xFilial('SB1') + DUM->DUM_CODPRO, "B1_DESC"))
		EndIf
		
		//-- Dados do veiculo
		li += 3
		@ li,001 Psay AllTrim(cPlaVei)
		If cFroVei == '1' //-- Frota Propria
			@ li,024 Psay AllTrim(cCodVei)
		EndIf
		@ li,040 Psay AllTrim(cPlaRb1)
		If cFroRb1 == '1' //-- Frota Propria
			@ li,070 Psay AllTrim(cCodRb1)
		EndIf
		@ li,080 Psay AllTrim(cNomMot)

		//-- Carga e Descarga
		li += 3
		@ li,010 Psay AllTrim(Posicione('DUY',1,xFilial('DUY')+DT6->DT6_CDRORI,'DUY_DESCRI'))+'/'+DUY->DUY_EST
		@ li,080 Psay AllTrim(Posicione('DUY',1,xFilial('DUY')+DT6->DT6_CDRDES,'DUY_DESCRI'))+'/'+DUY->DUY_EST
		li += 5
		@ li,015 Psay AllTrim(aDadRem[1])
		@ li,080 Psay AllTrim(aDadDes[1])
		
		//-- Motorista
		li += 16
		@ li,065 Psay Dtoc(DT6->DT6_DATEMI)
		@ li,160 Psay Dtoc(DT6->DT6_DATEMI)
		li += 1
		@ li,015 Psay AllTrim(cNomMot)
		@ li,050 Psay AllTrim(cCodVei)
		@ li,080 Psay AllTrim(cNomMot)
		@ li,100 Psay AllTrim(cCodVei)
		li += 15
		@ li,100 Psay AllTrim(cCodVei)
		li += 1
		@ li,100 Psay AllTrim(cNomMot)
		li := 54
		
		//-- Atualiza campo DT6_FIMP (Flag de Impressao)
		RecLock("DT6", .F.)
		DT6->DT6_FIMP := "1"
		MsUnlock()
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
±±³Fun‡…o    ³ AjustaSX1³ Autor ³ Experfite             ³ Data ³12/12/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aArea := GetArea()

PutSx1( cPerg, "01","Ordem de Coleta de? " ,"Ordem de Coleta de? " ,"Ordem de Coleta de? " ,"mv_ch1","C",TamSX3('DT6_DOC'   )[1],0,0,"G","","DT6","018","N","mv_par01")
PutSx1( cPerg, "02","Ordem de Coleta Até?" ,"Ordem de Coleta Até?" ,"Ordem de Coleta Até?" ,"mv_ch2","C",TamSX3('DT6_DOC'   )[1],0,0,"G","","DT6","018","N","mv_par02")
PutSx1( cPerg, "03","Impressao/Reimp. ?  " ,"Impressao/Reimp. ?  " ,"Impressao/Reimp. ?  ", "mv_ch3","N",1                      ,0,1,"C","",""   ,""   ,"N","mv_par03","Sim",,,,"Não")

//PutSx1(cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3,cGrpSxg,cPyme,;
//                            cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,;
//                           cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)

RestArea(aArea)

Return Nil
