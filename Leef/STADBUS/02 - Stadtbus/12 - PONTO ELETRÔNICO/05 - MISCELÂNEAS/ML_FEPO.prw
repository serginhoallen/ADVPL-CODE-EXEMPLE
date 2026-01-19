#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณJose Vergani        บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFechamento Mensal do Banco de Horas - Ajusta o banco de ho- บฑฑ
ฑฑบ          ณras do usuario conforme parametros selecionados             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo Cliente Stadtbus                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
// Historico de alteracoes:
// 08/11/2006 - Robert Koch - Ajuste formula gravacao excedente horas no SPI
//

/*/{Protheus.doc} ML_FEPO
Fechamento Mensal do Banco de Horas - Ajusta o banco de horas do usuario conforme parametros selecionados   
@author Stadtbus 
@since 10/11/2006 
@version 1.0
/*/User Function ML_FEPO()

cPerg := Padr("MLFEPO",Len(SX1->X1_GRUPO))
_ValidPerg()

Pergunte(cPerg,.T.)

// Para depuracao
//private _sArqLog := procname () + "_" + alltrim (cUserName) + ".log"
//delete file (_sArqLog)

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Ajuste de Verbas para funcionarios"
@ 015, 002 To 080, 248
@ 025, 023 Say "Este Programa Tem Como Objetivo Realizar a Geracao do Fechamento do Ban-"
@ 040, 023 Say "co do horas dos funcionarios conforme os parametros slecionados. Gerando"
@ 055, 023 Say "o resultado mensal do ponto. Executar este programa ap๓s o fechamento do"
@ 070, 023 Say "ponto mensal.                                                           "
@ 100, 160 BmpButton Type 1 Action (Processa({||ML_BANCO()},"Processando ..."),oDlg1:End())
@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
ACTIVATE DIALOG oDlg1 centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณMicrosiga           บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ML_BANCO()

Local _nTotal   := 0.00
Local nSaldoP   := 0.00
Local nSaldoN   := 0.00
Local nCalc     := IIF(CEMPANT == "01",10,15)
Local _nTotCalc := 0.00
Local _aArqTrb  := {} // Necessario para arquivo(s) de trabalho
Local lSPI      := .F.
Local lSPB      := .F.

U_ArqTrb ("Cria", ;
"_temp", ;
{{"fil",   "C", 02, 0}, ;
{"mat",   "C", 06, 0}, ;
{"codCC", "C", 09, 0}, ;
{"sald",  "N", 08, 2}}, ;
{"fil + mat"}, ;
@_aArqTrb)

//ABRE AS TABELAS NECESSARIAS EM MODO EXCLUSIVO
//If !( ChkFile("SPI",.T.) ) .Or. !( ChkFile("SPB",.T.) )
//	MsgAlert("Os arquivos necessแrios para a execu็ใo deste programa estใo sendo utilizados"+;
//	"por outro usuแrio. Verifique e execute novamente a rotina.")
//	Return
//EndIf


DbSelectArea("SRA")
DbSetOrder(1)
DbSeek(xFilial("SRA")+mv_par03,.T.)
Do While !Eof() .And. xFilial("SRA")== SRA->RA_FILIAL .and. SRA->RA_MAT >= mv_par03 .And. SRA->RA_MAT <= mv_par04
	
	If SRA->RA_ACUMBH != "S"
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	DbSelectArea("SPI")
	DbSetOrder(2)
	DbSeek(xFilial("SPI")+SRA->RA_MAT+DTOS(mv_par01),.T.)
	Do While !Eof(). And. SPI->PI_FILIAL == xFilial("SPI") .And. SPI->PI_MAT == SRA->RA_MAT .And. SPI->PI_DATA >= mv_par01 .And. SPI->PI_DATA <= mv_par02
		
		//	     u_log (spi -> pi_data)
		
		DbSelectArea("SP9")
		DbSetOrder(1)
		DbSeek(xfilial("SP9")+SPI->PI_PD)
		Do While !Eof() .And. SP9->P9_FILIAL == xFilial("SP9") .And. SP9->P9_CODIGO == SPI->PI_PD
			
			//			If SPI->PI_STATUS == "B"
			//				DbSelectArea("SP9")
			//				DbSkip()
			//				Loop
			//			EndIf
			
			If SP9->P9_TIPOCOD == "1"     //PROVENTO
				
				nSaldoP := nSaldoP + (horaToInt(_Convert(SPI->PI_QUANT)))
				//	           u_log (spi -> pi_pd + "Pr: " + transform (spi -> pi_quant, "@E 999,999.99"))
			ElseIf SP9->P9_TIPOCOD == "2" //DESCONTO
				
				nSaldoN := nSaldoN + (horaToInt(_Convert(SPI->PI_QUANT)))
				//	           u_log (spi -> pi_pd + "                 De: " + transform (spi -> pi_quant, "@E 999,999.99"))
			EndIf
			
			DbSelectArea("SP9")
			DbSkip()
			
		EndDo
		
		DbSelectArea("SPI")
		DbSkip()
		
	EndDo
	
	_nTotal := nSaldoP - nSaldoN
	//	  u_log ("SaldoP = " + cvaltochar (nSaldoP))
	//	  u_log ("SaldoN = " + cvaltochar (nSaldoN))
	//	  u_log ("Total  = " + cvaltochar (_nTotal))
	
	DbSelectArea("_temp")
	
	RecLock("_temp",.T.)
	_temp->fil   := SRA->RA_FILIAL
	_temp->mat   := SRA->RA_MAT
	_temp->codCC := SRA->RA_CC
	_temp->sald  := _nTotal
	MsUnlock("_temp")
	
	DbSelectArea("SRA")
	DbSkip()
	
	_nTotal := 0.00
	nSaldoP := 0.00
	nSaldoN := 0.00
	
EndDo

//AJUSTES NAS TABELAS
u_showtrb("_temp")
_xpd:=IIF(CEMPANT == "01","106","105")

If cfilant <> "010108"
	//MSGALERT("AQUI NAO")
	
	DbSelectArea("_temp")
	DbSetOrder(1)
	DbGoTop()
	Do While !Eof()
		//      u_log ("Lendo arq. temp p/ matr. " + _temp -> mat)
		//      u_log ("Saldo = " + cvaltochar (_temp->sald))
		//	If _temp->sald > 0 .And. _temp->sald <= 15.00
		//	If _temp->sald <= 15.00  // maira
		
		If _temp->sald <=  IIF(CEMPANT == "01",10.00,15.00)   // 10.00    // maira 15.00
			
			DbSelectArea("SPI")
			DbSetOrder(2)
			DbSeek(xfilial("SPI")+_temp->mat+DTOS(mv_par01),.T.)
			Do While !Eof() .And. SPI->PI_FILIAL == xfilial("SPI") .And. SPI->PI_MAT == _temp->mat .And. SPI->PI_DATA >= mv_par01 .And. SPI->PI_DATA <= mv_par02 .And. SPI->PI_STATUS <> "B"
				
				RECLOCK("SPI",.F.)
				
				SPI->PI_STATUS := "B"
				SPI->PI_DTBAIX := mv_par02
				
				MsUnlock("SPI")
				
				DbSelectArea("SPI")
				DbSkip()
			EndDo
			
			_xpd:=IIF(CEMPANT == "01","106","105")
			
			If _temp->sald > 0
				
				DbSelectArea("SPB")
				DbSetOrder(1)
				DbSeek(xfilial("SPB")+_temp->mat+_xpd,.f.)
				
				If Found()
					RECLOCK("SPB",.F.)
				Else
					RECLOCK("SPB",.T.)
				Endif
				
				
				SPB->PB_FILIAL := xfilial("SPB")
				SPB->PB_MAT    := _temp->mat
				SPB->PB_DATA   := mv_par02
				SPB->PB_TIPO1  := "H"
				SPB->PB_PD     := _xpd
				SPB->PB_CC     := _temp->codCC
				SPB->PB_HORAS  := _temp->sald
				SPB->PB_TIPO2  := "G"
				
				MsUnlock("SPB")
				
				//msgalert("Jogar na SPI baixando o valor que esta sendo pago na folha")
				
				DbSelectArea("SPI")
				DbSetOrder(1)
				DbSeek(xFilial("SPI")+_temp->mat+"513"+DTOS(mv_par02),.F.)
				
				If Found()
					RECLOCK("SPI",.F.)
				Else
					RECLOCK("SPI",.T.)
				Endif
				
				//	     SPI->PI_FILIAL := _temp->fil
				SPI->PI_FILIAL := xfilial("SPI")
				SPI->PI_MAT    := _temp->mat
				SPI->PI_DATA   := mv_par02
				SPI->PI_PD     := "513"
				SPI->PI_CC     := _temp->codCC
				//	     SPI->PI_QUANT  := _c2s (_nTotCalc) // horaToInt(_Convert(cvaltochar(_nTotCalc)))
				SPI->PI_QUANT  := _c2s(_temp->sald)
				SPI->PI_STATUS := "B"
				SPI->PI_DTBAIX := mv_par02
				MsUnlock("SPI")
				
				
			Endif
			
			If _temp->sald <= 0
				
				DbSelectArea("SZC")
				DbSetOrder(1)
				DbSeek(xFilial("SZC")+_temp->mat+DTOS(MV_PAR02),.f.)
				
				If Found()
					RECLOCK("SZC",.f.)
				Else
					RECLOCK("SZC",.T.)
				Endif
				
				SZC->ZC_FILIAL := xfilial("SZC")
				SZC->ZC_MAT    := _temp->mat
				SZC->ZC_DATA   := mv_par02
				SZC->ZC_SALDO  := _c2s(_temp->sald)
				
				MsUnlock("SZC")
			Endif
			//	ElseIf _temp->sald > 15.00
		ElseIf _temp->sald >  IIF(CEMPANT == "01",10.00,15.00)  //10.00 // maira
			
			//         alert(ncalc)
			
			_nTotCalc := _temp->sald - nCalc
			
			DbSelectArea("SPI")
			DbSetOrder(1)
			DbSeek(xFilial("SPI")+_temp->mat+"510"+DTOS(mv_par02),.F.)
			
			If Found()
				RECLOCK("SPI",.F.)
			Else
				RECLOCK("SPI",.T.)
			Endif
			
			//	     SPI->PI_FILIAL := _temp->fil
			SPI->PI_FILIAL := xfilial("SPI")
			SPI->PI_MAT    := _temp->mat
			SPI->PI_DATA   := mv_par02
			SPI->PI_PD     := "510"
			SPI->PI_CC     := _temp->codCC
			//	     SPI->PI_QUANT  := _c2s (_nTotCalc) // horaToInt(_Convert(cvaltochar(_nTotCalc)))
			SPI->PI_QUANT  := _c2s(ncalc)
			
			MsUnlock("SPI")
			
			
			DbSelectArea("SPI")
			DbSetOrder(2)
			DbSeek(xfilial("SPI")+_temp->mat,.T.)
			Do While !Eof() .And. SPI->PI_FILIAL == xfilial("SPI").And. SPI->PI_MAT == _temp->mat
				
				If SPI->PI_DATA < mv_par01 .or. SPI->PI_DATA > mv_par02
					DbSelectArea("SPI")
					DbSkip()
					Loop
				Endif
				
				If SPI->PI_STATUS == "B"
					DbSelectArea("SPI")
					DbSkip()
					Loop
				Endif
				
				RECLOCK("SPI",.F.)
				
				SPI->PI_STATUS := "B"
				SPI->PI_DTBAIX := mv_par02
				
				MsUnlock("SPI")
				
				DbSelectArea("SPI")
				DbSkip()
			EndDo
			
			
			DbSelectArea("SPI")
			DbSetOrder(1)
			DbSeek(xFilial("SPI")+_temp->mat+"511"+DTOS(mv_par02),.F.)
			
			If Found()
				RECLOCK("SPI",.F.)
			Else
				RECLOCK("SPI",.T.)
			Endif
			
			
			//	     SPI->PI_FILIAL := _temp->fil
			SPI->PI_FILIAL := xfilial("SPI")
			SPI->PI_MAT    := _temp->mat
			SPI->PI_DATA   := mv_par02
			SPI->PI_PD     := "511"
			SPI->PI_CC     := _temp->codCC
			SPI->PI_QUANT  := _c2s (_nTotCalc) // horaToInt(_Convert(cvaltochar(_nTotCalc)))
			SPI->PI_STATUS := "B"
			SPI->PI_DTBAIX := MV_PAR02
			
			MsUnlock("SPI")
			
			
			//Gravo na Tabela SZC O VALOR DO SALDO DO BCO DE HORA
			
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+_temp->mat+DTOS(MV_PAR02),.f.)
			
			If Found()
				RECLOCK("SZC",.f.)
			Else
				RECLOCK("SZC",.T.)
			Endif
			
			SZC->ZC_FILIAL := xfilial("SZC")
			SZC->ZC_MAT    := _temp->mat
			SZC->ZC_DATA   := mv_par02
			SZC->ZC_SALDO  := _c2s (_nTotCalc) // horaToInt(_Convert(cvaltochar(_nTotCalc)))
			//    SPI->PI_QUANT  := ncalc
			
			MsUnlock("SZC")
			
			If ncalc > 0
				
				DbSelectArea("SPB")
				DbSetOrder(1)
				DbSeek(xFilial("SPB")+_temp->mat+_xpd,.f.)
				
				If Found()
					RECLOCK("SPB",.F.)
				Else
					RECLOCK("SPB",.T.)
				Endif
				
				//	     SPB->PB_FILIAL := _temp->fil
				SPB->PB_FILIAL := xfilial("SPB")
				SPB->PB_MAT    := _temp->mat
				SPB->PB_DATA   := mv_par02
				SPB->PB_TIPO1  := "H"
				SPB->PB_PD     := _xpd
				SPB->PB_CC     := _temp->codCC
				SPB->PB_HORAS  := nCalc
				SPB->PB_TIPO2  := "G"
				
				MsUnlock("SPB")
				
			Endif
			
		EndIf
		
		DbSelectArea("_temp")
		DbSkip()
	EndDo
	
Else // ajuste dia 21-12-16
	
	//MSGALERT("ENTREI NA ALTERACAO")
	
	DbSelectArea("_temp")
	DbSetOrder(1)
	DbGoTop()
	Do While !Eof()
		//      u_log ("Lendo arq. temp p/ matr. " + _temp -> mat)
		//      u_log ("Saldo = " + cvaltochar (_temp->sald))
		//	If _temp->sald > 0 .And. _temp->sald <= 15.00
		//	If _temp->sald <= 15.00  // maira
		
		DbSelectArea("SPI")
		DbSetOrder(2)
		DbSeek(xfilial("SPI")+_temp->mat+DTOS(mv_par01),.T.)
		Do While !Eof() .And. SPI->PI_FILIAL == xfilial("SPI") .And. SPI->PI_MAT == _temp->mat .And. SPI->PI_DATA >= mv_par01 .And. SPI->PI_DATA <= mv_par02 .And. SPI->PI_STATUS <> "B"
			
			RECLOCK("SPI",.F.)
			
			SPI->PI_STATUS := "B"
			SPI->PI_DTBAIX := mv_par02
			
			MsUnlock("SPI")
			
			DbSelectArea("SPI")
			DbSkip()
		EndDo
		
		_xpd:=IIF(CEMPANT == "01","106","105")
		
		DbSelectArea("_temp")
		
		If _temp->sald > 0
			DbSelectArea("SPB")
			DbSetOrder(1)
			DbSeek(xfilial("SPB")+_temp->mat+_xpd,.f.)
			
			If Found()
				RECLOCK("SPB",.F.)
			Else
				RECLOCK("SPB",.T.)
			Endif
			
			
			SPB->PB_FILIAL := xfilial("SPB")
			SPB->PB_MAT    := _temp->mat
			SPB->PB_DATA   := mv_par02
			SPB->PB_TIPO1  := "H"
			SPB->PB_PD     := _xpd
			SPB->PB_CC     := _temp->codCC
			SPB->PB_HORAS  := (_temp->sald * .30)
			SPB->PB_TIPO2  := "G"
			
			MsUnlock("SPB")
			
			//msgalert("Jogar na SPI baixando o valor que esta sendo pago na folha")
			
			DbSelectArea("SPI")
			DbSetOrder(1)
			DbSeek(xFilial("SPI")+_temp->mat+"513"+DTOS(mv_par02),.F.)
			
			If Found()
				RECLOCK("SPI",.F.)
			Else
				RECLOCK("SPI",.T.)
			Endif
			
			//	     SPI->PI_FILIAL := _temp->fil
			SPI->PI_FILIAL := xfilial("SPI")
			SPI->PI_MAT    := _temp->mat
			SPI->PI_DATA   := mv_par02
			SPI->PI_PD     := "513"
			SPI->PI_CC     := _temp->codCC
			//	     SPI->PI_QUANT  := _c2s (_nTotCalc) // horaToInt(_Convert(cvaltochar(_nTotCalc)))
			SPI->PI_QUANT  := _c2s(_temp->sald * .30)
			SPI->PI_STATUS := "B"
			SPI->PI_DTBAIX := mv_par02
			MsUnlock("SPI")
			
			DbSelectArea("SPI")
			DbSetOrder(1)
			DbSeek(xFilial("SPI")+_temp->mat+"511"+DTOS(mv_par02),.F.)
			
			If Found()
				RECLOCK("SPI",.F.)
			Else
				RECLOCK("SPI",.T.)
			Endif
			
			
			SPI->PI_FILIAL := xfilial("SPI")
			SPI->PI_MAT    := _temp->mat
			SPI->PI_DATA   := mv_par02
			SPI->PI_PD     := "511"
			SPI->PI_CC     := _temp->codCC
			SPI->PI_QUANT  := _c2s(_temp->sald *.70)
			SPI->PI_STATUS := "B"
			SPI->PI_DTBAIX := MV_PAR02
			
			MsUnlock("SPI")
			
			
		Endif
		
		
		DbSelectArea("SZC")
		DbSetOrder(1)
		DbSeek(xFilial("SZC")+_temp->mat+DTOS(MV_PAR02),.f.)
		
		If Found()
			RECLOCK("SZC",.f.)
		Else
			RECLOCK("SZC",.T.)
		Endif
		
		SZC->ZC_FILIAL := xfilial("SZC")
		SZC->ZC_MAT    := _temp->mat
		SZC->ZC_DATA   := mv_par02
		SZC->ZC_SALDO  := _c2s(_temp->sald *.70)
		
		MsUnlock("SZC")
		
		DbSelectArea("_temp")
		DbSkip()
	EndDo
	
	
	
Endif

u_ArqTrb ("FechaTodos",,,, @_aArqTrb)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณMicrosiga           บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01          DEFSPA1 DEFENG1 CNT01 VAR02 DEF02         DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04      DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     PYME   GRPSXG HELP          PICTURE
AADD (_aRegs,{cPerg,"01","Data De ?                      ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", 'NaoVazio()', "mv_par01", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,""})
AADD (_aRegs,{cPerg,"02","Data Ate ?                     ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "NaoVazio()", "mv_par02", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,""})
AADD (_aRegs,{cPerg,"03","Matricula De ?                 ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", ""          , "mv_par03", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SRA", "S",   ""    ,".RHMATD.  "})
AADD (_aRegs,{cPerg,"04","Matricula Ate ?                ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "NaoVazio()", "mv_par04", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SRA", "S",   ""    ,".RHMATA.  "})
AADD (_aRegs,{cPerg,"05","Situacoes a Imp. ?             ", "",    "",    "mv_ch5", "C", 05, 0,  0,     "G", "fSituacao" , "mv_par05", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHSITUA. "})
AADD (_aRegs,{cPerg,"06","Categorias a Imp. ?            ", "",    "",    "mv_ch6", "C", 15, 0,  0,     "G", "fCategoria", "mv_par06", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHCATEG. "})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
// Alguns parametros jah usam help padrao.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890   1234567890123456789012345678901234567890
//aadd (_aHelps, {"13", {"Informe o tipo de horas que deseja      ", "imprimir: Calculadas, Informadas, ambas", "ou nenhuma.                            "}})  // ... pode-se criar mais linhas, se necessario.
//aadd (_aHelps, {"14", {"Informe o tipo de horas que deseja      ", "imprimir: Autorizadas, nao autorizadas ", "ou ambas.                              "}})  // ... pode-se criar mais linhas, se necessario.
//aadd (_aHelps, {"15", {"Numero de copias do relatorio a serem   ", "impressas.                             "}})
//aadd (_aHelps, {"16", {"Informe se deseja imprimir o funcionario", "que nao tem marcacao.                  "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
next

restarea (_aArea)
Return



// --------------------------------------------------------------------------
Static Function _Convert(campo)

Local _sHora

If Len(cvaltochar(campo)) == 3
	_sHora := strzero (int (campo), 2) + ":" + IIF(cvaltochar(campo) == '1', "00", RIGHT(cvaltochar(campo), 1)+"0")
Else
	_sHora := strzero (int (campo), 2) + ":" + IIF(cvaltochar(campo) == '1', "00", RIGHT(cvaltochar(campo), 2))
EndIf

Return(_sHora)



// --------------------------------------------------------------------------
static function _S2C (_nTempo)
local _nDec := (_nTempo - int (_nTempo)) * 100
return int (_nTempo) + _nDec / 60



// --------------------------------------------------------------------------
static function _C2S (_nTempo)
local _nDec := _nTempo - int (_nTempo)
return int (_nTempo) + round (_nDec * 60, 0) / 100

//fazer com que o programa desmarque os campos no spi de baixado e status em cada calculo

