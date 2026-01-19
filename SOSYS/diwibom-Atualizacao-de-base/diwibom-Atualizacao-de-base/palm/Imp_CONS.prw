#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMP_CONS  ºAutor  ³Jose Luis Vergani   º Data ³  30/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Programa que realiza a importacao das ordens de servico de  º±±
±±º          ³conservadoras                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Utilizacao                                                 º±±
±±º_cVendedor³ Codigo do vendedor referente a importacao                  º±±
±±º_cSequen  ³ Sequencia que define o arquivo a ser importado             º±±
±±º_aArqTrb  ³ Array com relacao de arquivos temporarios                  º±±
±±º_cDir     ³ Endereco dos arquivos a serem importados                   º±±
±±º_lImpCns  ³ Variavel booleana que define se o relatorio sera impresso  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imp_CONS(_cVendedor, _cSequen, _aArqTrb, _cDir, _lImpCns)

Local _aArea     := GetArea()
Local _aAreaTmp  := {}
Local _aAreaTrb5 := {}
                           
cArqTrb13 := GetNextAlias()

//Cria Arquivo Trabalho - Ordem de Servico Conservadoras
u_ArqTrb ("Cria", cArqTrb13, {{"CONS01","C", 08,0}, ; // Codigo do Cliente
									   {"CONS02","C", 07,0}, ; // Numero do ativo fixo
									   {"CONS03","C", 08,0}, ; // Data da OS
									   {"CONS04","C", 01,0}, ; // As Tampas grudam
									   {"CONS05","C", 01,0}, ; // Vitrine
									   {"CONS06","C", 01,0}, ; // Luminoso
									   {"CONS07","C", 01,0}, ; // Backlight
									   {"CONS08","C", 01,0}, ; // Rodizio
									   {"CONS09","C", 01,0}, ; // Moldura tampas
									   {"CONS10","C", 01,0}, ; // Puxador superior da tampa
									   {"CONS11","C", 01,0}, ; // Puxador inferior da tampa
									   {"CONS12","C", 01,0}, ; // Barulho
									   {"CONS13","C", 01,0}, ; // Gela muito
									   {"CONS14","C", 01,0}, ; // Gela pouco
									   {"CONS15","C", 01,0}, ; // Interruptor
									   {"CONS16","C", 01,0}, ; // Cabo de forca
									   {"CONS17","C", 01,0}, ; // Degelo bloqueado
									   {"CONS18","C", 01,0}, ; // Gelo Cabinete
									   {"CONS19","C", 01,0}, ; // Flecha
									   {"CONS20","C", 01,0}, ; // Vazamento
									   {"CONS21","C", 01,0}, ; // Grade motor
									   {"CONS22","C", 01,0}, ; // Fechadura tampa
									   {"CONS23","C", 01,0}, ; // Adesivar
									   {"CONS24","C", 01,0}, ; // Revisao preventiva
									   {"CONS25","C", 01,0}, ; // Esticador tampa
									   {"CONS26","C", 01,0}, ; // Gaxeta
									   {"CONS27","C", 01,0}, ; // Acrilico
									   {"CONS28","C", 01,0}, ; // Foto
									   {"CONS29","C", 01,0}, ; // Lateral backlight
									   {"CONS30","C",120,0}, ; // Observacao
									   {"CONS31","C", 01,0}, ; // Situacao A=Aberto, R=Realizado
									   {"CONS32","C", 06,0}}, ; // Numero da OS gerada
                              {"CONS01"}, ; //INDICE -> CLIENTE
                              _aArqTrb)

_cArquivo   := _cDir+"\CONS"+Alltrim(_cVendedor)+"."+_cSequen
If File(alltrim(_cArquivo))
	DbSelectArea(cArqTrb13)
	Append From &_cArquivo SDF
	fErase(_cArquivo)
Else
   Return
Endif

//INICIO DA GRAVACAO
_aAreaTrb5 := GetArea()

dbSelectArea(cArqTrb13)
(cArqTrb13)->(dbgotop())
do while !(cArqTrb13)->(Eof())
	
	_cCliente := RIGHT((cArqTrb13)->CONS01,06)
	
	INCPROC("Importando OS de Conservadoras Para o Cliente: "+_cCliente)
	
	// Se ja existir ordem de servico pendente para o cliente nao importa
	//_aAreaTmp := GetArea()
	//DbSelectArea("STJ")
	//DbSetOrder(16)
	//If DbSeek(xFilial("STJ")+_cCliente)
	//	If STJ->TJ_SITUACA == "P"
	//		(cArqTrb13)->(DbSkip())
	//		LOOP
	//	Endif
	//EndIf
	//RestArea(_aAreaTmp)
	
	_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")
	_cAfixo   := (cArqTrb13)->CONS02
	_cDescri  := ""
	_cCCusto  := ""
	
	_aAreaTmp := GetArea()
	DbSelectArea("ST9")
	DbSetOrder(1)
	If DbSeek(xFilial("ST9")+_cAfixo)
		_cDescri  := ALLTRIM(ST9->T9_NOME)
		_cCCusto  := ST9->T9_CCUSTO
	ELSE

		_cAfixo := SUBSTR(_cAfixo, 2, 6) //tira o primeiro caracter
		if dbseek(xFilial("ST9")+_cAfixo)
			_cDescri  := ALLTRIM(ST9->T9_NOME)
			_cCCusto  := ST9->T9_CCUSTO
		ENDIF	

	EndIf
	RestArea(_aAreaTmp)
	
	_cCliente := RIGHT((cArqTrb13)->CONS01,06)
	_cNomCli  := ""
	_cLojCli  := ""
	
	_aAreaTmp := GetArea()
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+_cCliente+"01")
		_cNomCli := SA1->A1_NOME
		_cLojCli := SA1->A1_LOJA
	EndIf
	RestArea(_aAreaTmp)
	
	_cObserva := ""
	_cObserva := OEMTOANSI(IIf((cArqTrb13)->CONS04 == 'S', 'AS TAMPAS GRUDAM / NAO ABREM '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS05 == 'S', 'LAMPADA VEK VITRINE          '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS06 == 'S', 'LAMPADA VEK LUMINOSO         '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS07 == 'S', 'LAMPADA BACKLIGHT            '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS08 == 'S', 'RODIZIOS                     '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS09 == 'S', 'MOLDURA DO GABINETE INFERIOR '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS10 == 'S', 'PUXADOR SUPERIOR DA TAMPA    '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS11 == 'S', 'PUXADOR INFERIOR DA TAMPA    '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS12 == 'S', 'BARULHO NO EQUIPAMENTO       '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS13 == 'S', 'GELA MUITO                   '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS14 == 'S', 'GELA POUCO                   '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS15 == 'S', 'INTERRUPTOR DA LÂMPADA       '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS16 == 'S', 'CABO DE FORÇA                '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS17 == 'S', 'DEGELO BLOQUEADO             '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS18 == 'S', 'GELO NO GABINETE             '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS19 == 'S', 'FLECHA                       '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS10 == 'S', 'VAZAMENTO DE AGUA            '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS21 == 'S', 'GRADE DO MOTOR               '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS22 == 'S', 'FECHADURA DAS TAMPAS         '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS23 == 'S', 'ADESIVAR CONSERVADORA        '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS24 == 'S', 'REVISAO PREVENTIVA NECESSARIA'+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS25 == 'S', 'ESTICADOR DE TAMPA           '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS26 == 'S', 'GAXETA                       '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS27 == 'S', 'ACRILICO DO BACKLIGHT        '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS28 == 'S', 'MOLDURA DO GABINETE SUPERIOR '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(IIf((cArqTrb13)->CONS29 == 'S', 'LATERAL DO BACKLIGHT         '+CHR(13)+CHR(10), ''))
	_cObserva += OEMTOANSI(ALLTRIM((cArqTrb13)->CONS30) + CHR(13) + CHR(10))
	
	_aAreaTmp := GetArea()
	DbSelectArea("STJ")
	RecLock("STJ",.T.)
	STJ->TJ_FILIAL  := xFilial("STJ")
	STJ->TJ_TIPO    := IIf((cArqTrb13)->CONS24 == "S","003","C03")
	STJ->TJ_ORDEM   := _cPrxcodi
	STJ->TJ_DTORIGI := stod((cArqTrb13)->CONS03)
	STJ->TJ_CODBEM  := _cAfixo //(cArqTrb13)->CONS02
	STJ->TJ_CLIENTE := _cCliente
	STJ->TJ_LOJA    := _cLojCli
	STJ->TJ_CCUSTO  := _cCCusto
	STJ->TJ_SITUACA := "L"
	STJ->TJ_TERMINO := "N"
	STJ->TJ_PRIORID := "ZZZ"
	STJ->TJ_PLANO   := IIf((cArqTrb13)->CONS24 == "S","000001","000000")
	STJ->TJ_SERVICO := GetMv(IIf((cArqTrb13)->CONS24 == "S","ML_OSPREVE","ML_OSCORRE"))
	STJ->TJ_CODAREA := "500000"
	STJ->TJ_HORACO1 := "08:00"
	STJ->TJ_DTMPINI := STOD((cArqTrb13)->CONS03)
	STJ->TJ_HOMPINI := "08:00"
	STJ->TJ_DTMPFIM := STOD((cArqTrb13)->CONS03)
	STJ->TJ_HOMPFIM := "18:00"
	STJ->TJ_OBSERVA := _cObserva
	STJ->TJ_TIPOOS  := "B"
	STJ->TJ_SITPALM := (cArqTrb13)->CONS31
	MsUnlock("STJ")
	
	CONFIRMSX8()
	            
	RestArea(_aAreaTmp)
	
	_aAreaTmp := GetArea()
	dbselectarea("SC2")
	RecLock("SC2",.T.)
	SC2->C2_FILIAL  := xFilial("SC2")
	SC2->C2_NUM     := _cPrxcodi
	SC2->C2_ITEM    := "OS"
	SC2->C2_SEQUEN  := "001"
	SC2->C2_PRODUTO := "MANUTENCAO"
	SC2->C2_LOCAL   := "01"
	SC2->C2_CC      := _cCCusto
	SC2->C2_QUANT   := 1.00
	SC2->C2_UM      := "UN"
	SC2->C2_DATPRI  := DDATABASE
	SC2->C2_DATPRF  := STOD((cArqTrb13)->CONS03)
	SC2->C2_OBS     := "PLANO "+IIf((cArqTrb13)->CONS24 == "S","000001","000000")
	SC2->C2_EMISSAO := DDATABASE
	SC2->C2_PRIOR   := "500"
	SC2->C2_STATUS  := "U"
	SC2->C2_DESTINA := "E"
	SC2->C2_DATAJI  := DDATABASE
	SC2->C2_DATAJF  := DDATABASE
	SC2->C2_TPOP    := "F"
	SC2->C2_SEQPAI  := "000"
	MsUnlock("SC2")
	RestArea(_aAreaTmp)
	
	// grava o numero da OS para impressao
	DbSelectArea(cArqTrb13)
	recLock(cArqTrb13,.F.)
	(cArqTrb13)->CONS32 := _cPrxcodi
	msunlock(cArqTrb13)
	
	(cArqTrb13)->(dbskip())
EndDo
	
RestArea(_aAreaTrb5)

RestArea(_aArea)

_lImpCns := .T.
	
Return
