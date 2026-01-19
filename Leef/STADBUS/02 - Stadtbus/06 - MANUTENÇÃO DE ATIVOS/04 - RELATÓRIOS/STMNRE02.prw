#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ STMNRE02 บ Autor ณ Daniel Possamai    บ Data ณ  18/05/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Evolucao de Consumo de combustiveis.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Concresul                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ PROGRAMADOR  ณ  DATA    ณ MOTIVO DA ALTERACAO					      ณฑฑ
ฑฑณ              ณ          ณ                                             ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function STMNRE02

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Declaracao de Variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	Private cString
	aOrd             := {"Ordem de Bem"}
	CbTxt            := ""
	cDesc1           := "Este programa tem como objetivo imprimir um relatorio dos totais da evolucao de consumo de combustivel de acordo com os parametros informados pelo usuario."
	cDesc2           := ""
	cDesc3           := ""
	cPict            := ""
	lEnd             := .F.
	lAbortPrint      := .F.
	limite           := 220
	tamanho          := "G"
	nomeprog         := "GTMNR02" // Coloque aqui o nome do programa para impressao no cabecalho
	nTipo            := 15
	aReturn          := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
	nLastKey         := 0
	cPerg            := "COMR01"
	titulo           := "M้dia de Consumo de Combustiveis - Evolu็ใo"
	nLin             := 80
	lContinua        := .T.
	
	Cabec1           := ""
	Cabec2           := ""                     
	
	cbtxt            := Space(10)
	cbcont           := 00
	CONTFL           := 01
	m_pag            := 01
	imprime          := .T.
	wnrel            := "STMNRE02"
	
	cString := "ST9"
	
	dbSelectArea("ST9")
	
	ValidPerg()
	
	pergunte(cPerg,.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a interface padrao com o usuario...                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.T.,Tamanho,,.T.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Return
	Endif
	
	nTipo := If(aReturn[4]==1,15,18)
	
	// Valida็ใo de datas
	if Year(mv_par02) - Year(mv_par01) > 1 // Ex.: 12/2003 e mar/2004
	   if ( 12 - Month(mv_par01) + Month(mv_par02) + 1 ) > 12 // Entใo nao ้ possivel imprimir
	      MsgAlert( "Intervalo de datas invalido. Voc๊ precisa escolher no mแximo o periodo de um ano.")
	      return
	   endif
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	     
	RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณRUNREPORT บ Autor ณ Daniel Possamai    บ Data ณ  18/05/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COMR01                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
	           
	cWhere := "" // Armazena condi็๕es adicionais para o comando select   

	aMeses 	:= {"Jan","Fev","Mar","Abr","Mai","Jun","Jul","Ago","Set","Out","Nov","Dez"}
	nPrimMes := 0 // Armazena o primeiro mes do periodo selecionado
	nMeses 	:= 0 // Quantidade total de meses do relatorio 

	Cabec1 := "CODIGO DESCRICAO                                                "
	
	If !Empty(mv_par01) .and. !Empty(mv_par02)
		cDataIni := cvaltochar(Year(mv_par01)) + StrZero(Month(mv_par01),2)
		cDataFin := cvaltochar(Year(mv_par02)) + StrZero(Month(mv_par02),2)
		
		nPrimMes := Month(mv_par01)
		
		While cDataIni <= cDataFin    
			nMes := val(right(cDataIni,2))
			nAno := val(left(cDataIni,4))
			Cabec1 += aMeses[nMes] + "/" + cvaltochar(nAno) + "    "
			
			If nMes == 12
				nMes := 1
				nAno++
			Else
				nMes++
			Endif
			
			nMeses++
			cDataIni := cvaltochar(nAno)+StrZero(nMes,2)
		End
	Endif
	
	Cabec1 += "   TOTAL"  

	titulo := "MษDIA DO CONSUMO DE COMBUSTIVEIS - EVOLUวรO DE " + dtoc(mv_par01) + " A " + dtoc(mv_par02)   

	// Bloco de c๓digo executado para inserir nova pแgina
	bNewPage := {|| Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo), nLin:=9}
	
	// Parametros: Data de abastecimento inicial e Data de abastecimento final 
	If !Empty(mv_par01) .and. !Empty(mv_par02)
		cWhere += "and TQN_DTABAS between '" + dtos(mv_par01) + "' and '" + dtos(mv_par02) + "' "
	Endif
	
	// Parametros: Centro de Custo inicial do bem e Centro de Custo final do bem
	//If /* !Empty(mv_par03) .and. */ !Empty(mv_par04)
	If Empty(MV_PAR04)
		MV_PAR04 := "ZZZZZZZZZ"
	Endif
	/*
	//	Retirado em 14/07/2017, por Dario Jr, motivo: Tratamento de Opera็ใo por Centro de Custos
	//	Nใo se aplica na atual estrutura de centros de custos

	// Verifica se a Opera็ใo no Centro de Custos estแ dentro das opera็๕es definidas nos parโmetros
	If !Empty(MV_PAR09) .Or. (MV_PAR10 > MV_PAR09)
		aCC		:=	{}			//	Array com os Centros de Custos que devem considerados no relat๓rio
		cOperac	:=	MV_PAR09	//	C๓digo da Opera็ใo
		If	Val(MV_PAR10) - Val(MV_PAR09) == 0
			nNumCC	:=	1
		Else
			nNumCC	:=	Val(MV_PAR10) - Val(MV_PAR09)
		Endif
		For nC = 1 To nNumCC
			If nC > 1
				If Soma1(cOperac) <= MV_PAR10
					cOperac := Soma1(cOperac)
				Endif
			Endif
			dbSelectArea("CTT")
			dbSetOrder(6)	//	{ํndice personalizado - CTT_FILIAL + CTT_OPERAC
			dbGoTop()
			If dbSeek(xFilial("CTT") + cOperac)
				While !EOF("CTT") .And. CTT->CTT_OPERAC == cOperac
					Aadd(aCC,CTT->CTT_CUSTO)
					dbSkip()
				Enddo
			Endif
		Next nC

		cWhere += "and T9_CCUSTO in("
		For nC = 1 To Len(aCC)
			cWhere += "'" + aCC[nC] + "'"
			If	nC < Len(aCC)
				cWhere += ","
			Else
				cWhere += ")"
			Endif
		Next nC
	Endif
	//	T้rmino de: Retirado em 14/07/2017, por Dario Jr.
	*/
	//	Inserido em 14/07/2017, por Dario Jr, motivo: Tratamento de Opera็ใo por Centro de Custos
	cWhere += "and T9_CCUSTO	between	'"	+	MV_PAR09	+	"'	and	'"	+	MV_PAR10	+	"'	"
	//	T้rmino de: Inserido em 14/07/2017, por Dario Jr.
	
	// Parametros: Bem inicial e Bem final
	If Empty(MV_PAR06)
		MV_PAR06 := "ZZZZZZZZZ"
	Endif
	cWhere += "and T9_CODBEM between '" + mv_par05 + "' and '" + mv_par06 + "' "
	//Endif 
	
	// Parametros: Tipo Modelo inicial do bem e Tipo Modelo final do bem
	//If /* !Empty(mv_par07) .and. */ !Empty(mv_par08)
	If Empty(MV_PAR08)
		MV_PAR08 := "ZZZZZZZZZZ"
	Endif
	cWhere += "and T9_TIPMOD between '" + mv_par07 + "' and '" + mv_par08 + "' "
	//Endif
	
	// Parametros: Opera็ใo inicial do bem e Opera็ใo final do bem
	//If /* !Empty(mv_par09) .and. */ !Empty(mv_par10)
	If Empty(MV_PAR10)
		MV_PAR10 := "ZZZZZZ"
	Endif
	cWhere += "and T9_ZZOPERA between '" + mv_par09 + "' and '" + mv_par10 + "' "
	//Endif 

	//	Inserido em 14/07/2017, por Dario Jr, motivo: Define a Filial a ser considerada no relat๓rio
	cWhere += "and T9_FILIAL = '" + cFilAnt + "' "	
	//	T้rmino de: Inserido em 14/07/2017, por Dario Jr.
	
	IIF(nLin > 65, EVAL(bNewPage),) // Salto de Pแgina
	
	// Seleciona os abastecimentos dos Bens no periodo...
	cQuery := "select T9_FILIAL,T9_CODBEM, T9_NOME,T9_TPCONTA,TQN_FILIAL, TQN_DTABAS, TQN_HRABAS, TQN_QUANT, TQN_VALTOT,  " +;
					"TQN_HODOM, T9_TEMCONT from "+RetSqlName("TQN")+", "+RetSqlName("ST9")+", "+RetSqlName("ST6")+" " +;
					"where TQN_FROTA = T9_CODBEM " +;
					"and T9_CODFAMI = T6_CODFAMI "
	If cEmpAnt <> "02"
	 	cQuery += "and T9_FILIAL = TQN_FILIAL "
	EndIf
	
	cQuery +=	"and TQN_FILIAL = '" + cFilAnt + "' " +; 
				"and "+RetSqlName("TQN")+".D_E_L_E_T_ <> '*' and "+RetSqlName("ST9")+".D_E_L_E_T_ <> '*' and "+RetSqlName("ST6")+".D_E_L_E_T_ <> '*' " + ;
				cWhere +;
				"order by T9_CODBEM, TQN_DTABAS, TQN_HRABAS "
	
	If (Select("TRB") <> 0)
		dbSelectArea("TRB")
		dbCloseArea()
	Endif
	
	TCQUERY cQuery NEW ALIAS "TRB"
	TCSetField("TRB","TQN_DTABAS","D")
	TCSetField("TRB","TQN_QUANT","N",9,3)
	TCSetField("TRB","TQN_VALTOT","N",9,3)	
	TCSetField("TRB","TQN_HODOM","N",9,0)
	//TCSetField("TRB","TQN_POSCO2","N",9,0)
  	dbSelectArea("TRB")
  	dbGoTop()
	
	While !Eof()
	   
		// Seleciona o ๚ltimo abastecimento do bem antes do inicio do perํodo
		cQuery := "select TQN_HODOM from "+RetSqlName("TQN")+" " +;
						"where TQN_DTABAS = (select max(TQN_DTABAS) from "+RetSqlName("TQN")+" where TQN_DTABAS < '" + dtos(TRB->TQN_DTABAS) + "' and TQN_FROTA = '" + TRB->T9_CODBEM + "') " +;
						"and TQN_FROTA = '" + TRB->T9_CODBEM + "' " +;  //						"and TQN_FILIAL = '" + cFilAnt + "' "
						"and "+RetSqlName("TQN")+".D_E_L_E_T_ <> '*' "+; 
						"order by TQN_HRABAS desc "
						
		TCQUERY cQuery NEW ALIAS "CONT"
		TCSetField("CONT","TQN_HODOM","N",9,0)
		//TCSetField("CONT","TQN_POSCO2","N",9,0)
	  	dbSelectArea("CONT")
	  	dbGoTop()   
	
		cont1Ini := IIF(!Eof("CONT"),CONT->TQN_HODOM,TRB->TQN_HODOM)  // Posi็ใo inicial do contador 1 do bem no perํodo
		cont1Fin := 0										 				  // Posi็ใo final do contador 1 do bem no perํodo
		cTpCont1 := ""			 	     					 				  // Tipo do Contador 1 do Bem
		
		//cont2Ini := IIF(!Eof(),CONT->TQN_POSCO2,TRB->TQN_POSCO2) // Posi็ใo inicial do contador 2 do bem no perํodo
		cont2Fin := 0										 				   // Posi็ใo final do contador 2 do bem no perํodo
		cTpCont2 := ""			 	     					 					// Tipo do Contador 2 do Bem
		
		dbCloseArea("CONT")
		
		dbSelectArea("TRB")
		
		Do Case
			Case TRB->T9_TEMCONT == "S" // Tem contador pr๓prio 
				cTpCont1 := TRB->T9_TPCONTA
				//cTpCont2 := TRB->T6_TIPO2
			Case TRB->T9_TEMCONT == "P" // Tipo do contador no Pai da estrutura
				cTpCont1 := contPai(TRB->T9_CODBEM,.T.,"")[1]
				cTpCont2 := contPai(TRB->T9_CODBEM,.T.,"")[2]
			Case TRB->T9_TEMCONT == "I" // Tipo do contador no Pai imediato
				cTpCont1 := contPai(TRB->T9_CODBEM,.F.,"")[1]
				cTpCont2 := contPai(TRB->T9_CODBEM,.F.,"")[2]
		Endcase
				
		cCodBem  := TRB->T9_CODBEM  // C๓digo do Bem, utilizado para agrupar por Bem
		cNomBem  := TRB->T9_NOME    // Nome do Bem                                         
		
		// Array contendo:
		// [x,1] - Quant. L
		// [x,2] - Distancia
		// [x,3] - Media Km/L
		// [x,4] - Horas
		// [x,5] - Media L/H
		// [x,6] - Custo 
		// [x,7] - Custo M้dio /L
		// [x,8] - Custo M้dio /Km
		// [x,9] - Custo M้dio /H
		
		aResult := {} 
		
		nPMes := nPrimMes
		
		While (TRB->T9_CODBEM == cCodBem) .and. !Eof()
			
			nQtdComb := 0 // Quantidade de combustํvel utilizado no m๊s  
			nCstComb := 0 // Valor total do combustํvel utilizano no m๊s			
			
			nMes := Month(TRB->TQN_DTABAS) // Mes em que ocorreu o abastecimento
			aAdd(aResult, {0,0,0,0,0,0,0,0,0})     // Inicializa mes no array de resultados
			
			While nMes <> nPMes
				aAdd(aResult, {0,0,0,0,0,0,0,0,0})
				If nPMes <> 12
					nPMes++
				Else
					nPMes := 1
				Endif
			End
			
			If nPMes <> 12
				nPMes++
			Else
				nPMes := 1
			Endif
			
			While	(Month(TRB->TQN_DTABAS) == nMes) .and. (TRB->T9_CODBEM == cCodBem) .and. !Eof()
				nQtdComb += TRB->TQN_QUANT  // Total de combustํvel abastecido no m๊s     
				nCstComb += TRB->TQN_VALTOT // Valor Total de combustํvel abastecido no m๊s
				cont1Fin := TRB->TQN_HODOM  // Posi็ใo final do contador 1 no mes
				//cont2Fin := TRB->TQN_POSCO2 // Posi็ใo final do contador 2 no mes
				dbSelectArea("TRB")
				dbSkip()
			End
			
			aResult[len(aResult),1] += nQtdComb // Quant. L
			aResult[len(aResult),6] += nCstComb //Custo
			Do Case
				Case (cTpCont1 == "ODOMETRO            " .or. cTpCont1 == "HODOMETRO           ")
					aResult[len(aResult),2] := cont1Fin - cont1Ini // Distancia
			//	Case (cTpCont1 == "HR ") .or. (cTpCont1 == "HO ")
			//		aResult[len(aResult),4] := cont1Fin - cont1Ini // Horas
			EndCase
			
			Do Case
				Case (cTpCont2 == "KM ")
					aResult[len(aResult),2] := cont2Fin - cont2Ini // Distancia
			//	Case (cTpCont2 == "HR ") .or. (cTpCont2 == "HO ")
			//		aResult[len(aResult),4] := cont2Fin - cont2Ini // Horas
			Endcase
			
		
			aResult[len(aResult),3] := aResult[len(aResult),2] / aResult[len(aResult),1] // Media Km/L 
			//aResult[len(aResult),5] := aResult[len(aResult),1] / aResult[len(aResult),4] // Media L/H 
			
			aResult[len(aResult),7] := aResult[len(aResult),6] / aResult[len(aResult),1] // Custo M้dio /L
			aResult[len(aResult),8] := aResult[len(aResult),6] / aResult[len(aResult),2] // Custo M้dio /KM
			//aResult[len(aResult),9] := aResult[len(aResult),6] / aResult[len(aResult),4] // Custo M้dio /H
						
			cont1Ini := cont1Fin
			cont2Ini := cont2Fin
			
		End
		
		// Complementa com 0 os meses restantes do perํodo em que nใo houve abastecimento
		For i := len(aResult) to (nMeses-1)
			aAdd(aResult, {0,0,0,0,0,0,0,0,0})	
		Next
		
		nSoma1 := nSoma2 := nSoma3 := nSoma4 := nSoma5 := nSoma6 := nSoma7 := nSoma8 := nSoma9 := 0 // Totalizadores do Bem
		
		For i := 1 to len(aResult)
			nSoma1 += aResult[i,1] // Totalizador Quant. L do bem
			nSoma2 += aResult[i,2] // Totalizador Distancia do bem
			//nSoma3 += aResult[i,3] // Totalizador Media Km/L do bem
			//nSoma4 += aResult[i,4] // Totalizador Horas do bem
			//nSoma5 += aResult[i,5] // Totalizador Media L/H do bem
			nSoma6 += aResult[i,6] // Totalizador Custo
		Next
		
		//M้dias Totais
		nSoma3 = IIF(nSoma1 > 0, nSoma2/nSoma1, 0)
		nSoma5 = IIF(nSoma4 > 0, nSoma1/nSoma4, 0)
		nSoma7 = IIF(nSoma1 > 0, nSoma6/nSoma1, 0)
		nSoma8 = IIF(nSoma2 > 0, nSoma6/nSoma2, 0)
		nSoma9 = IIF(nSoma4 > 0, nSoma6/nSoma4, 0)
		
		// Adiciona totalizadores ao array de resultados para serem impressos
		aAdd(aResult, {nSoma1,nSoma2,nSoma3,nSoma4,nSoma5,nSoma6,nSoma7,nSoma8,nSoma9})
			
		// Imprimindo o Nome do Bem
		IIF((nLin+2) > 65, EVAL(bNewPage),) // Antes de imprimir, verifica se vai ser possํvel imprimir todos juntos.
    	@nLin,00 PSAY alltrim(cCodBem) + " " + Left(cNomBem,36)
    	
    	For n := 1 to 9
    		Do case
    			Case n == 1
    			//	@nLin,50 PSAY "Quant. L  :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			//	Next
    			Case n == 2
    			//	@nLin,50 PSAY "Distancia :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,53+(12*m) PSAY aResult[m,n] Picture "@E 999,999"
    			//	Next
    			Case n == 3
    				@nLin,50 PSAY "Media Km/L:"
    				For m := 1 to len(aResult)
    					@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    				Next
    			Case n == 4
    			//	@nLin,50 PSAY "Horas     :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,53+(12*m) PSAY aResult[m,n] Picture "@E 999,999"
    			//	Next
    			Case n == 5
    			//	@nLin,50 PSAY "Media L/H :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			//	Next
    			Case n == 6
    			//	@nLin,50 PSAY "Custo     :"
    			 //	For m := 1 to len(aResult)
    			 //		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			 //	Next
    			Case n == 7
    			//	@nLin,50 PSAY "Custo /L  :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			//	Next    				    				
    			Case n == 8
    			//	@nLin,50 PSAY "Custo /Km :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			//	Next    
    			Case n == 9
    			//	@nLin,50 PSAY "Custo /H  :"
    			//	For m := 1 to len(aResult)
    			//		@nLin,50+(12*m) PSAY aResult[m,n] Picture "@E 999,999.99"
    			//	Next    								
    		Endcase
    		nLin++
    		IIF(nLin > 65, EVAL(bNewPage),) // Salto de Pแgina
   	Next
    	nLin++
  		IIF(nLin > 65, EVAL(bNewPage),) // Salto de Pแgina			
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Finaliza a execucao do relatorio...                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	SET DEVICE TO SCREEN
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	//dbSelectArea("CONT")
	MsErase("CONT")
	
	dbSelectArea("TRB")
	MsErase("TRB")
	
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ contPai  บ Autor ณ Daniel Possamai    บ Data ณ  19/05/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao recursiva utilizada para retornar os tipos dos con- บฑฑ
ฑฑบ          ณ tadores (KM ou HR) do pai do bem ou do pai da estrutura.   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ   Parametros:                                              บฑฑ
ฑฑบ          ณ - cBem:          Codigo do bem                             บฑฑ
ฑฑบ          ณ - lPaiEstrutura: Define se o tipo do contador deve ser pes-บฑฑ
ฑฑบ          ณ  					  quisado no pai da estrutura (.T.) ou no   บฑฑ
ฑฑบ          ณ                  pai imediato (.F.)                        บฑฑ
ฑฑบ          ณ   Retorno:                                                 บฑฑ
ฑฑบ          ณ - aTpCont      : Array contendo o tipo do contador 1 e o   บฑฑ
ฑฑบ          ณ                  tipo do contador 2 respectivamente        บฑฑ
ฑฑบ          ณ                  {cTipoContador1,cTipoContador2}           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COMR01                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function contPai(cBem,lPaiEstrutura)
	
	cQuery := "select ST9P.T9_CODBEM, ST9P.T9_TEMCONT " +;
					"from "+RetSqlName("STZ")+", "+RetSqlName("ST6")+", "+RetSqlName("ST9")+" ST9F, "+RetSqlName("ST9")+" ST9P " +;
					"where ST9F.T9_CODBEM = TZ_CODBEM and TZ_BEMPAI = ST9P.T9_CODBEM and ST9P.T9_CODFAMI = T6_CODFAMI " +;
					"and TZ_TIPOMOV = 'E' and ST9F.T9_CODBEM = '" + cBem + "' " 
					
	TCQUERY cQuery NEW ALIAS "BEMPAI"
  	dbSelectArea("BEMPAI")
  	dbGoTop()	
	
	If Eof()
		Return aTpCont
	Else
		cBem 	  := BEMPAI->T9_CODBEM
		aTpCont := {BEMPAI->T9_TPCONTA}//,BEMPAI->T6_TIPO2} 
		If !lPaiEstrutura .and. (BEMPAI->T9_TEMCONT == "S")
			Return aTpCont
		Endif
	Endif
	
	dbCloseArea("BEMPAI")
	aTpCont := contPai(cBem,lPaiEstrutura,@aTpCont)
	
Return aTpCont

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ VALIDPERGบ Autor ณ Daniel Possamai    บ Data ณ 18/05/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COMR01                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

	Local aHelp1  := {"Data inicial a ser considerada.         ","                                        ","                                        "}
	Local aHelp2  := {"Data final a ser considerada.           ","                                        ","                                        "}
	Local aHelp3  := {"C๓digo do Centro de Custo inicial a ser ","considerado.                            ","                                        "}
	Local aHelp4  := {"C๓digo do Centro de Custo final a ser   ","considerado.                            ","                                        "}
	Local aHelp5  := {"C๓digo do Bem inicial a ser considerado.","                                        ","                                        "}
	Local aHelp6  := {"C๓digo do Bem final a ser considerado.  ","                                        ","                                        "}
	Local aHelp7  := {"C๓digo do Tipo Modelo inicial do Bem.   ","                                        ","                                        "}
	Local aHelp8  := {"C๓digo do Tipo Modelo final do Bem.     ","                                        ","                                        "}
	Local aHelp9  := {"C๓digo da Opera็ใo inicial do Bem.       ","                                        ","                                        "}
	Local aHelp10 := {"C๓digo da Opera็ใo final do Bem.         ","                                        ","                                        "}

	PutSx1( cPerg, "01","Do Periodo (data) ? ","Do Periodo (data) ? ","Do Periodo (data) ? ","mv_ch1","D",8,0,0,"G","!Empty(mv_par01)","","","",;
						"mv_par01","","","","","","","","","","","","","","","","",aHelp1,aHelp1,aHelp1)
	PutSx1( cPerg, "02","Ate o Periodo(data)?","Ate o Periodo(data)?","Ate o Periodo(data)?","mv_ch2","D",8,0,0,"G","!Empty(mv_par02)","","","",;
						"mv_par02","","","","","","","","","","","","","","","","",aHelp2,aHelp2,aHelp2)
	PutSx1( cPerg, "03","Do Centro de Custo ?","Do Centro de Custo ?","Do Centro de Custo ?","mv_ch3","C",9,0,0,"G","","SI3","","",;
						"mv_par03","","","","","","","","","","","","","","","","",aHelp3,aHelp3,aHelp3)
	PutSx1( cPerg, "04","Ate Centro de Custo?","Ate Centro de Custo?","Ate Centro de Custo?","mv_ch4","C",9,0,0,"G","","SI3","","",;
						"mv_par04","","","","","","","","","","","","","","","","",aHelp4,aHelp4,aHelp4) 
	PutSx1( cPerg, "05","Do Bem ?            ","Do Bem ?            ","Do Bem ?            ","mv_ch5","C",16,0,0,"G","","ST9","","",;
						"mv_par05","","","","","","","","","","","","","","","","",aHelp5,aHelp5,aHelp5) 
	PutSx1( cPerg, "06","Ate Bem ?           ","Ate Bem ?           ","Ate Bem ?           ","mv_ch6","C",16,0,0,"G","","ST9","","",;
						"mv_par06","","","","","","","","","","","","","","","","",aHelp6,aHelp6,aHelp6)
	PutSx1( cPerg, "07","Do Tipo Modelo ?    ","Do Tipo Modelo ?    ","Do Tipo Modelo ?    ","mv_ch7","C",10,0,0,"G","","TQR","","",;
						"mv_par07","","","","","","","","","","","","","","","","",aHelp7,aHelp7,aHelp7)                                                                                                                                                         
	PutSx1( cPerg, "08","Ate Tipo Modelo ?   ","Ate Tipo Modelo ?   ","Ate Tipo Modelo ?   ","mv_ch8","C",10,0,0,"G","","TQR","","",;
						"mv_par08","","","","","","","","","","","","","","","","",aHelp8,aHelp8,aHelp8)                                                                                                                                                         
	PutSx1( cPerg, "09","Da Opera็ใo ? ","Da Opera็ใo ? ","Da Opera็ใo ? ","mv_ch9","C",3,0,0,"G","","TSZ","","",;
						"mv_par09","","","","","","","","","","","","","","","","",aHelp9,aHelp9,aHelp9)
	PutSx1( cPerg, "10","Ate a Opera็ใo ?","Ate a Opera็ใo ?","Ate a Opera็ใo ?","mv_ch10","C",3,0,0,"G","","TSZ","","",;
						"mv_par10","","","","","","","","","","","","","","","","",aHelp10,aHelp10,aHelp10)

Return