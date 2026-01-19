#include 'protheus.ch'

#define ADT_FILIAL        1
#define ADT_SINDICA       2
#define ADT_PERCENTUAL    5
#define ADT_DATAINI       7
#define ADT_DATAFIM       8

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CALCADT  ³ Autor ³ Marllon Figueiredo    ³ Data ³18/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calculo de Adicional Tempo de Servico especifico CPERS     ³±±
±±³          ³ Esta rotina calcula somente o TRIENIO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CPERS                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function CALCADTRES( nAdtServ )
Local aAdcTpServ := Array(0)
Local nStart     := 0
Local nCalcAdt   := 0
Local nSalBase   := 0
Local dData
Local cMes
Local cAno
Local cMesComp
Local cAnoComp


// testa se o funcionario tem TRIENIO
If 'T' $ SRA->RA_ADTPOSE
	
	// ADT_FILIAL         Filial
	// ADT_SINDICA        Sindicato
	//                    Trienio (Valor)
	//                    Carencia
	// ADT_PERCENTUAL     Trienio (%)
	//                    Limite  (assume este valor caso o calculado TOTAL seja maior que este valor)
	// ADT_DATAINI        Database Inicio
	// ADT_DATAFIM        Database Fim
	//                    Acumula periodos (sempre = 'S')
		   
	//Aadd(aAdcTpServ, {'00', '01', 0, 3, 5, 999999999.99, Ctod('//'),        Ctod('31/12/2005'), 'S'})
	//Aadd(aAdcTpServ, {'00', '01', 0, 3, 4, 999999999.99, Ctod('01/01/2006'),Ctod('01/01/2020'), 'S'})

	// ler o arquivo de regras de trienio e carregar para o array aAdcTpServ
	aAdcTpServ := Array(0)
	ZZ4->( dbSeek(xFilial('ZZ4')) )
	Do While ! ZZ4->( Eof() ) .and. xFilial('ZZ4') == ZZ4->ZZ4_FILIAL
		Aadd( aAdcTpServ, { ZZ4->ZZ4_FILIAL,;
							ZZ4->ZZ4_SIND,;
							0,;
							3,;
							ZZ4->ZZ4_PERC,;
							999999999.99,;
							ZZ4->ZZ4_INICIO,;
							ZZ4->ZZ4_DFIM,;
							'S'} )
		ZZ4->( dbSkip() )
	EndDo
	
	// retorna o valor do salario sendo calculado
	nSalBase := fBuscaPD('156', 'V')
	nCalcAdt := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza a data de demissao p/data limite de calculo do adicional³
	//³ senao, podera pagar adicional sem o funcionario ter direito		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	dData    := SRA->RA_ADMISSA
  	dDataLim := Iif(!empty(SRA->RA_DEMISSA) .and. (SRA->RA_DEMISSA<dDatabase), SRA->RA_DEMISSA, dDataBase)

	// enquanto menor ou igual a database
	Do While Substr(Dtos(dData),1,6) <= Substr(Dtos(dDataLim),1,6)
		nAno  := Year(dData)+3
		dData := Ctod( StrZero(Day(dData),2)+'/'+StrZero(Month(dData),2)+'/'+StrZero(nAno,4) )
		// processa todos os periodos
		For nStart := 1 to Len(aAdcTpServ)
			If SRA->RA_SINDICA <> aAdcTpServ[nStart, ADT_SINDICA]
				Loop
			EndIf
			// verifico ANO/MES das duas datas pois pode estar completando 3 anos na competencia atual
			If Substr(Dtos(dData),1,6) >= Substr(Dtos(aAdcTpServ[nStart, ADT_DATAINI]),1,6) .and. ;
			         Substr(Dtos(dData),1,6) <= Substr(Dtos(aAdcTpServ[nStart, ADT_DATAFIM]),1,6) .and. ;
			         Substr(Dtos(dData),1,6) <= Substr(Dtos(dDataLim),1,6)
			         
				nCalcAdt += (nSalBase * aAdcTpServ[nStart, ADT_PERCENTUAL]) / 100
			Else
				Loop
			EndIf
		Next
	EndDo
	
	// gera a verba de adcional tempo de servico totalizada
	If nCalcAdt > 0
		nAdtServ := nCalcAdt
		FMatriz(aCodfol[3,1],nAdtServ, , , ,'V', , , , ,.f.)
		cCodAdt := aCodfol[3,1]
	EndIf
EndIf

Return
