#include "rwmake.ch"

User Function VED036G

SetPrvt("ACRA,NOPCA,ADATAOPC1,ADATAOPC7,AOPC1,AOPC7")
SetPrvt("INCLUI,LMTA650I,LMT650C1,LM650EMP,NREC,BBLOCK")
SetPrvt("NSALDO,NNECES,NQUANT,AIND,NOPS,CNOMBAT")
SetPrvt("CNOMIND,NPRAZOTOT,LRET,LTRANSACAO,CINDEX,CCOND")
SetPrvt("CKEY,NINDEX,NTOTAL,NTOTREGS,CNUMOP,CITEMOP")
SetPrvt("NSEQC2,CNIVEL,AQTDES,NX,NPRAZO,NOLDORDER")
SetPrvt("NOLDRECNO,CSAVSCR,N,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA760  ³ Autor ³ Marcos Bregantim      ³ Data ³ 05/04/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera OPs baseado no ponto de pedido                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gen‚rico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Pim.³15/01/98³xxxxxx³Controle de Saldos em unidade de medida.  ³±±
±±³Edson  M.   ³16/01/98³xxxxxx³Inclusao do campo C2_SLDOP.               ³±±
±±³Edson  M.   ³02/02/98³xxxxxx³Subst. do Campo C2_SLDOP por Funcao.      ³±±
±±³Eduardo     ³25/06/98³16726A³ Acerto numeracao SC1/SC2/SC7             ³±±
±±³Rodrigo Sart³21/10/98³18431A³Acerto na gravacao do campo B2_SALPEDI    ³±±
±±³Fernando J. ³15/12/98³18929A³Inclusao das perguntas Almoxarifado De/At‚³±±
±±³Rodrigo Sart³27/01/99³META  ³ Gravacao do tipo da OP (Firme/Prevista)  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na geracao de SCS aglutinadas por data  ³
//³ de necessidade.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aDataOPC1:={},aDataOPC7:={},aOPC1:={},aOPC7:={}

PRIVATE Inclui := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pontos de entrada utilizados para geracao de OPs (MATA650)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE lMTA650I:=.F.,lMT650C1 := .F.,lM650Emp:= .F.
lMTA650I := (ExistBlock("MTA650I"))
lMT650C1 := (ExistBlock("MT650C1"))
lM650Emp := (ExistBlock("EMP650"))

Pergunte("MTA760",.T.)

DEFINE MSDIALOG oDlg FROM  96,   9 TO 342,592 TITLE "OPs por Ponto de Pedido" PIXEL
@ 38, 6 TO 86, 287 //LABEL "" //OF oDlg  PIXEL
@ 49, 15 SAY OemToAnsi("Este programa tem como objetivo gerar Ordens de Produ‡„o para os produtos que atingiram o Ponto de Pedido.") SIZE 268, 8 //OF oDlg PIXEL
@ 58, 15 SAY OemToAnsi("Ele ir  considerar o Lote Econ“mico, o Estoque de Seguran‡a, o Lote M¡nimo, a Tolerƒncia e o Prazo de") SIZE 268, 8 //OF oDlg PIXEL
@ 68, 15 SAY OemToAnsi("Entrega do produto.") SIZE 268, 8 //OF oDlg PIXEL
DEFINE SBUTTON FROM 107, 196 TYPE 5 ACTION Pergunte("MTA760",.T.) ENABLE //OF oDlg
DEFINE SBUTTON FROM 107, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1) ENABLE //OF oDlg
DEFINE SBUTTON FROM 107, 250 TYPE 2 ACTION oDlg:End() ENABLE //OF oDlg
ACTIVATE MSDIALOG oDlg
If nOpca == 1
	MsgMeter( {|oMeter, oText, oDlg, lEnd| A760Point(oMeter, oText, oDlg, lEnd ) },OemToAnsi("Gerando OPs por Ponto de Pedido..."),OemToAnsi("OPs por Ponto de Pedido"))
EndIf
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A760Point³ Autor ³ Marcos Bregantim      ³ Data ³ 05/04/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera as OPs                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA760                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A760Point(oMeter, oText, oDlg, lEnd )
Local nx
nRec:=1
bBlock:={|| oMeter:Set(nRec), SysRefresh(), !lEnd}
nQuant:=0
aInd:={}
nOps := 0
cNomBat := "BATCH"+cEmpAnt+"0.OP"
cNomInd := "BATCH"+cEmpAnt+"0.OPX"
nPrazoTot:=0
lRet:=.T.
lTransacao:=.F.
nSaldo := 0

PRIVATE nSeqC2,cNumOp,cItemOp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Condicional.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
cIndex := CriaTrab(nil,.f.)
AADD(aInd,cIndex)
SET UNIQUE ON
cCond := 'G1_FILIAL=="'+xFilial("SG1")+'" .And. G1_COD >= "'+mv_par01+'" .And. G1_COD <= "'+mv_par02+'"'
cKey  := "G1_FILIAL+G1_NIV+G1_COD"
IndRegua("SG1",cIndex,cKey,,cCond,"Selecionando Registros...")
SET UNIQUE OFF
nIndex := RetIndex("SG1")
DbSelectArea("SG1")
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGoTop()
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
Else
	oMeter:nTotal:=nTotRegs:=LastRec()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem numero da proxima OP                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
cNumOP  := GetNumSc2()
cItemOP := "01"
nSeqC2  := 1

dbSelectArea("SG1")
While !Eof()
	cNivel:=G1_NIV
	Do While !Eof() .And. G1_NIV == cNivel
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa movimento da regua ilustrativa             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EVAL(bBlock)
		nRec++
		
		dbSelectArea("SB1")
		If dbSeek(xFilial()+SG1->G1_COD)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra grupos e tipos nao selecionados e tambem se for MOD³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If B1_GRUPO < mv_par03 .Or. B1_GRUPO > mv_par04 .Or.;
				B1_TIPO  < mv_par05 .Or. B1_TIPO  > mv_par06 .Or.;
				SubStr(B1_COD,1,3) == "MOD" .Or. B1_TIPO == "BN"
				dbSelectArea("SG1")
				dbSkip()
				Loop
			EndIf
		Else
			dbSelectArea("SG1")
			dbSkip()
			Loop
		EndIf
		dbSelectArea("SG1")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula o saldo atual dos almoxarifados escolhidos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SB2")
		dbSeek(cFilial+SG1->G1_COD)
		While !EOF() .And. B2_FILIAL+B2_COD == xFilial()+SG1->G1_COD
			If B2_LOCAL >= mv_par08 .And. B2_LOCAL <= mv_par09
//				nSaldo1 := (SALDOSB2()+B2_SALPEDI+AvalQtdPre("SB2",2))
//				nSaldo  := nSaldo + nSALDO1 
				nSaldo += (SaldoSB2()+B2_SALPEDI)-B2_QPEDVEN

			EndIf
			dbSkip()
		EndDo
		If mv_par07 == 1 .and. nSaldo < 0
			nSaldo -= SB1->B1_LE
		Endif
		//*********************************
		nEstSeg := CalcEstSeg( SB1->B1_ESTFOR )
		nSaldo -= nEstSeg
		If (Round(nSaldo,4) #0) .Or. (mv_par09 == 1)
			Do Case
				Case ( SB1->B1_EMIN != 0 )
					nNeces := If((nSaldo < 0),Abs(nSaldo)+SB1->B1_EMIN,(SB1->B1_EMIN-nSaldo))
				Case ( SB1->B1_LE != 0 .And. (nSaldo < 0 ) )
					nNeces := If( Abs(nSaldo)<SB1->B1_LE,SB1->B1_LE,if(nSaldo<0,Abs(nSaldo),0))
				OtherWise
					nNeces := IIf(nSaldo<0,Abs(nSaldo),0)
			EndCase
		Else
			If SB1->B1_EMIN != 0
				nNeces := ( SB1->B1_EMIN )
			Else
				nNeces := 0
			Endif
		EndIf
		
		//*******************************
		//nNeces := SB1->B1_EMIN + SB1->B1_ESTSEG - nSaldo
		If nNeces > 0
			aQtdes := CalcLote(SG1->G1_COD,nNeces,"F")
			For nX := 1 to Len(aQtdes)
				nQuant := nQuant + aQtdes[nX]
			Next
		EndIf
		If nQuant > 0
			nPrazo := CalcPrazo(SG1->G1_COD,nQuant)
			// Verifica se usuario confirma geracao das OPs
			nPrazoTot:=0;lRet:=.T.
			nPrazoTot:=PrazoEstru(SG1->G1_COD,nQuant)
			If nPrazoTot > 0
				lRet:=A650Alert2(cNumOP+cItemOP+StrZero(nSeqC2,Len(SC2->C2_SEQUEN)),nPrazoTot,SG1->G1_COD)
			EndIf
			If lRet
				Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Esta funcao cria o registro no SC2 , zerando os valores acumulados ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("SC2",.T.)
				Replace  C2_PRODUTO With SG1->G1_COD , C2_FILIAL  With cFilial,;
				C2_NUM     With cNumOp, C2_ITEM With cItemOp,;
				C2_EMISSAO With dDataBase  , C2_LOCAL With SB1->B1_LOCPAD,;
				C2_CC      With SB1->B1_CC , C2_UM With SB1->B1_UM,;
				C2_QUANT   With nQuant , C2_DATPRF  With dDataBase + nPrazo,;
				C2_DESTINA With "E" , C2_PRIOR   With "500",;
				C2_SEQUEN  With StrZero(nSeqC2,Len(C2_SEQUEN)),;
				C2_DATPRI  With dDataBase,;
				C2_QTSEGUM With ConvUm(SB1->B1_COD,nQuant,0,2),;
				C2_TPOP	  With If(mv_par10 == 1,"F","P")
				MsUnlock()
				If ( __lSx8 )
					ConFirmSx8()
				EndIf
				dbSelectArea("SB2")
				If !dbSeek(xFilial()+SG1->G1_COD)
					CriaSB2(SC2->C2_PRODUTO,SC2->C2_LOCAL)
				EndIf
				GravaB2Pre("+",nQuant)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para funcao de inclusao de OP's do SIGAPCP        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC2")
				A650PutBatch(C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN)
				cNumOP := GetNumSc2()
				lTransacao:=InTransact()
				End Transaction
				If lTransacao
					dbSelectArea("BAT")
					dbCloseArea()
				EndIf
			EndIf
		EndIf
		dbSelectArea("SG1")
		nSaldo := 0
		nQuant := 0
		dbSkip()
	EndDo
	If ( __lSx8 )
		RollBackSx8()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre, testa integridade e indexa o arquivo BATCHxx0.OP         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If File(cNomBat)
		nOldOrder:=IndexOrd()
		nOldRecno:=Recno()
		dbSetOrder(1)
		USE &cNomBAT Alias BAT SHARED NEW
		If !NetErr()
			If Len(OP) != 13
				Help(" ",1,"C690BAT")
			Endif
			dbSelectArea("BAT")
			INDEX ON OP TO &cNomIND
			dbCommitAll()
			dbSetOrder(0)
			While !Eof()
				If Empty(BAT->OK)
					nOps++
				EndIf
				dbSkip()
			End
			Pergunte("MTA650",.F.)
			Processa({|lEnd| MA650Process(@lEnd,nOps,.T.)},"Gera‡„o de OPs Intermediarias e SCs",OemToAnsi("Gerando OPs Intermediarias e SCs..."),.F.)
			Pergunte("MTA760",.F.)
		EndIf
		dbSelectArea("BAT")
		dbCloseArea()
		dbSelectArea("SG1")
		dbSetOrder(nOldOrder)
		dbGoto(nOldRecno)
		Ferase(cNomBat)
		Ferase(cNomInd)
	EndIf
EndDo
#IFNDEF TOP
	RetIndex("SG1")
	For n:=1 to Len(aInd)
		If File(aInd[n]+OrdBagExt())
			Ferase(aInd[n]+OrdBagExt())
		Endif
	Next
#ENDIF
Return()
