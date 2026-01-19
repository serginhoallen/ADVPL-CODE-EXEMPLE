#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#Define  CRLF    (chr(13)+chr(10))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IPSM078   ³ Autor ³ Joao Mattos           ³ Data ³29/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Irá gerar arquivo texto contendo Demonstrativo de produção ³±±
±±³          ³ e Movimentação de Produtos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPSM078()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Petroquimica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function IPSM078()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aArea := GetArea()
Local aAreaAtu := GetArea()

Private cPerg     := PADR("IPM078",10)
Private aPerg     := {}
Private aSays     := {}
Private aButtons  := {}
Private cCadastro := OemToAnsi('Demonstrativo de Produção e Movimentação de Produtos')
Private nOpca     := 0
Private cPasta
Private cArquivo
Private cArqDelim
Private cArqLog
Private cAgenteReg := Left(Trim(GetMv("IP_ARIIPS" )),10) // codigo do agente regulado informante - 3092678432
Private cCodSIMP   := Left(Trim(GetMv("IP_CODINST")),07) // codigo SIMP da Petroquimica - CODIGO DE INSTALACAO - 1034306
Private cCodANPMUN := Left(Trim(GetMv("IP_ANPMUNI")),07) // codigo ANP do municipio da Petroquimica
Private cCodANPATI := Left(Trim(GetMv("IP_ANPATIV")),05) // codigo ANP da atividade economica da Petroquimica
Private aDados     := {}
Private aTemp      := {}

// Cria grupo de perguntas
IPSM078PERG(cPerg)

AADD(aSays,OemToAnsi(' Este programa tem como objetivo gerar um arquivo texto relativo') )
AADD(aSays,OemToAnsi(' ao Demonstrativo de Produção e Movimentação de Produtos.') )

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa  ({|| OkGeraArquivo() }, 'Gerando arquivo texto...')
Endif

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OkGeraArquivo ³ Autor ³ Joao Mattos       ³ Data ³29/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gerar arquivo texto relativo ao Demonstrativo de Produção  ³±±
±±³          ³ e Movimentação de Produtos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OkGeraArquivo()                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPMS078                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Static Function OkGeraArquivo()

Local aArea        := GetArea()
Local cCount       := ""
Local cSelect      := ""
Local cFrom        := ""
Local cQuery       := ""
Local cWhere       := ""
Local cOrder       := ""
Local dDataDe      := Ctod('')
Local dDataAte     := Ctod('')
Local cTexto       := ""
Local nQtdeTES     := 0
Local nContador    := 0
Local nQtdeLitros  := 0
Local nQtdeKilos   := 0
Local cCGC         := "00000000000000"
Local cSIMP        := "0000000" // Codigo SIMP
Local cANPMunici   := "0000000" // Codigo ANP do Municipio
Local cANPAtivid   := "00000" // Codigo da Atividade Economica do Municipio
Local cCodOperacao := ""
Local cCodInst2    := ""
Local lInicio      := .t.
Local lCriouAraLog := .f.
Local lCriaNovoArq := .f.
Local cMesAno 
Local nX
Local nHdl  // Arquivo Texto de Demonstrativo
Local nHdl2 // Arquivo Texto de Log
Local nHdl3 // Arquivo Texto Delimitado
Local nQtLtCodigo  := 0 // Quantidade em Litros por codigo operacao + produto
Local nQtKgCodigo  := 0 // Quantidade em Kilos por codigo operacao + produto


Pergunte(cPerg,.f.) // Atualiza Perguntas
cMesAno := Mv_Par01
cPasta  := Trim(Mv_Par02)
If Right(cPasta,1) <> '\'
	cPasta += '\'
EndIf
cArquivo  := cPasta + "DPMP" + Left(cMesAno,2) + Right(cMesAno,4) + ".txt"
cArqDelim := cPasta + "DPMP_DELIMITADO" + Left(cMesAno,2) + Right(cMesAno,4) + ".csv"
cArqLog   := "Log_" + Substr(Dtos(dDataBase),3,2) + Substr(Dtos(dDataBase),5,2) + Substr(Dtos(dDataBase),7,2) + "_" + Left(Time(),2) + "_" + Substr(Time(),4,2) + "_" + Right(Time(),2) + ".CSV" // Nome do arquivo texto de Log de movimentos sem codigo de operacao

lCriaNovoArq := Iif(Mv_Par03==1,.t.,.f.)

//Montagem das datas
dDataDe  := Stod( Right(cMesAno,4) + Left(cMesAno,2) + "01" )
dDataAte := LastDay(dDataDe)

If lCriaNovoArq == .t.

	cCount  := " SELECT COUNT(*) AS NREGS "
	
	cSelect := " SELECT F4_TIPO "
	cSelect += " ,F4_CODIGO "
	cSelect += " ,F4_OPEREGU " // CODIGO DA OPERACAO DE PRODUTO REGULADO
	cSelect += " ,F4_OPENREG " // CODIGO DA OPERACAO DE PRODUTO NAO REGULADO
	
	cFrom   := " FROM " + RetSqlName("SF4") + " SF4 "
	
	cWhere  := " WHERE SF4.F4_FILIAL = '" + xFilial("SF4") + "' "
	cWhere  += " AND SF4.F4_ESTOQUE = 'S' "
	cWhere  += " AND SF4.D_E_L_E_T_ = ' ' "
	
	cOrder  := " ORDER BY F4_TIPO, F4_CODIGO  "
	        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Query para verificar a quantidade de Itens NF Saída  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery(cCount+cFrom+cWhere)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRABA", .F., .T.)
	DbGoTop()
	nQtdeTES := TRABA->NREGS
	DbSelectArea("TRABA")
	DbCloseArea()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria arquivo Texto Demonstrativo de Produção e Movimentação de Produtos.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQtdeTES > 0
		nHdl := fCreate(cArquivo)
		If FERROR() != 0
			IW_MsgBox("Erro ao criar o arquivo " + cArquivo + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
			RestArea(aArea)
			Return Nil
		Endif	
		nHdl3 := fCreate(cArqDelim)
		If FERROR() != 0
			IW_MsgBox("Erro ao criar o arquivo " + cArqDelim + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
			RestArea(aArea)
			Return Nil
		Endif	
	EndIf
	
	SA1->( DbSetOrder(1) ) // Clientes - A1_FILIAL + A1_COD + A1_LOJA
	SA2->( DbSetOrder(1) ) // Fornecedores - A2_FILIAL + A2_COD + A2_LOJA
	SF5->( DbSetOrder(1) ) // Tipos de Movimentacao Interna - F5_FILIAL + F5_CODIGO
	ZZE->( DbSetOrder(1) ) // Tipos de Operacoes - ZZE_FILIAL + ZZE_TM + ZZE_CF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Query para buscar os TES - Tipo de Entrada e Saida   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery( cSelect + cFrom + cWhere + cOrder )
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TES", .F., .T.)
	DbGoTop()
	ProcRegua(nQtdeTES)
	While !Eof()
	
		IncProc() 
	
		If TES->F4_TIPO == "E" // Notas Fiscais de Entrada
			cSelect := " SELECT D1_TIPO, D1_DOC, D1_FORNECE, D1_LOJA, D1_FORMUL, D1_COD, D1_DTDIGIT, B1_CODSIMP, D1_QUANT, B1_VOLUME, (D1_QUANT * B1_VOLUME) AS QUANTIDADE, B1_DENSIDA, B1_PESO FROM " + RetSqlName("SD1") + " SD1"
			//cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = '" + TES->F4_CODIGO + "' "
			cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D1_COD "
			cSelect += " WHERE SD1.D1_FILIAL = '" + xFilial("SD1") + "' "
			cSelect += " AND SD1.D1_DTDIGIT BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
			cSelect += " AND SD1.D1_TES = '" + TES->F4_CODIGO + "' "
			cSelect += " AND SB1.B1_CODSIMP <> ' ' " // SOMENTE PRODUTOS COM CODIGO SIMP
			//cSelect += " AND SF4.F4_ESTOQUE = 'S' " 
			cSelect += " AND SD1.D_E_L_E_T_ = ' ' "
		
			cQuery := ChangeQuery(cSelect)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "ENTRADA", .F., .T.)
			While !Eof()
			
				cCGC       := "00000000000000" // CGC
				cSIMP      := "0000000" // Codigo SIMP
				cANPMunici := "0000000" // Codigo ANP do Municipio
				cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
		        If ENTRADA->D1_FORMUL == "S" // Petroquimica
					//Pesquisa Fornecedor
					If SA2->(DbSeek(xFilial("SA2") + ENTRADA->D1_FORNECE + ENTRADA->D1_LOJA ))
						If !Empty(SA2->A2_CGC)
							cCGC  := SA2->A2_CGC
						EndIf
						If !Empty(SA2->A2_INSTAL)
				        	cSIMP := SA2->A2_INSTAL
				  		EndIf
	//					If !Empty(SA2->A2_CNAE)
	//						cANPMunici := SA2->A2_CNAE // codigo do municipio do Fornecedor
						If !Empty(SA2->A2_ANPMUNI)
							cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
						EndIf
	//					If !Empty(SA2->A2_SIMP)
	//						cANPAtivid := SA2->A2_SIMP // codigo da atividade economica do Fornecedor
						If !Empty(SA2->A2_ANPATIV)
							cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
						EndIf
					EndIf
	
					/* Dados da Empresa
					If !Empty(SM0->M0_CGC)
			        	cCGC := SM0->M0_CGC // CGC da filial que estah posicionada
			  		EndIf
					If !Empty(cCodSIMP)
			        	cSIMP := cCodSIMP // codigo SIMP da Petroquimica
			  		EndIf
					If !Empty(cCodANPMUN)
						cANPMunici := cCodANPMUN // codigo do municipio da Petroquimica
					EndIf
					If !Empty(cCodANPATI)
						cANPAtivid := cCodANPATI // codigo da atividade economica da Petroquimica
					EndIf
					*/
	
		        ElseIf ENTRADA->D1_TIPO == "DB" // Tipo Devolução/Beneficiamento
					//Pesquisa Cliente
					If SA1->(DbSeek(xFilial("SA1") + ENTRADA->D1_FORNECE + ENTRADA->D1_LOJA ))
						If !Empty(SA1->A1_CGC)
							cCGC := SA1->A1_CGC
						EndIf
						If !Empty(SA1->A1_INSTAL)
				        	cSIMP := SA1->A1_INSTAL // codigo SIMP do Cliente
				  		EndIf
	//					If !Empty(SA1->A1_CNAE)
	//						cANPMunici := SA1->A1_CNAE // codigo do municipio do Cliente
						If !Empty(SA1->A1_ANPMUNI)
							cANPMunici := SA1->A1_ANPMUNI // codigo do municipio do Cliente
						EndIf
	//					If !Empty(SA1->A1_SIMP)
	//						cANPAtivid := SA1->A1_SIMP // codigo da atividade economica do Cliente
						If !Empty(SA1->A1_ANPATIV)
							cANPAtivid := SA1->A1_ANPATIV // codigo da atividade economica do Cliente
						EndIf
					EndIf
		        Else // Outros tipos - Normal/Complementos
					//Pesquisa Fornecedor
					If SA2->(DbSeek(xFilial("SA2") + ENTRADA->D1_FORNECE + ENTRADA->D1_LOJA ))
						If !Empty(SA2->A2_CGC)
							cCGC  := SA2->A2_CGC
						EndIf
						If !Empty(SA2->A2_INSTAL)
				        	cSIMP := SA2->A2_INSTAL
				  		EndIf
	//					If !Empty(SA2->A2_CNAE)
	//						cANPMunici := SA2->A2_CNAE // codigo do municipio do Fornecedor
						If !Empty(SA2->A2_ANPMUNI)
							cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
						EndIf
	//					If !Empty(SA2->A2_SIMP)
	//						cANPAtivid := SA2->A2_SIMP // codigo da atividade economica do Fornecedor
						If !Empty(SA2->A2_ANPATIV)
							cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
						EndIf
					EndIf
		        EndIf
		        
				//Estrutura do Array aDados
				// Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
				// Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
				// Elemento 1 - Contador sequencial
				//    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
				//    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
				//    "     4 - Codigo SIMP que consta no produto
				//    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
				//    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
				//    "     7 - Codigo da ANP do Municipio - Caracter 7 
				//    "     8 - Codigo da ANP da Atividade Economica - Caracter 5 
				//    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
				//    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
				//    "    11 - Data de emissao da nota 
				//    "    12 - CNPJ
				//    "    13 - MASSA ESPECIFICA
		
				//Quantidade em Litros
				If ENTRADA->QUANTIDADE < 1
					nQtdeLitros := 1
				Else
					nQtdeLitros := Round(ENTRADA->QUANTIDADE,0)
				EndIf
		
				//Quantidade em Kilos
	//			nQtdeKilos := ENTRADA->QUANTIDADE * ENTRADA->B1_PESO
				nQtdeKilos := ( ENTRADA->QUANTIDADE * ENTRADA->B1_DENSIDA ) / 1000
				If nQtdeKilos < 1
					nQtdeKilos := 1
				Else
					nQtdeKilos := Round(nQtdeKilos,0)
				EndIf
		
				aAdd (  aDados, {;
						"",; // Contador Sequencial - 1
					    Strzero(Val(If(cSIMP <> "0000000",TES->F4_OPEREGU,TES->F4_OPENREG)),7),; // Codigo da Operacao - 2
					    Strzero(Val(cSIMP),7),; // Codigo da Instalacao - 3
						Strzero(Val(ENTRADA->B1_CODSIMP),9),; // Codigo SIMP que consta no produto
		                nQtdeLitros,; // Quantidade em Litros
		                nQtdeKilos,; // Quantidade em Kilos
		                Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio
		                Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica
		                Strzero(Val(ENTRADA->D1_DOC),7),; // Numero do Documento (NF Entrada)
		                "04",; // 04 para Notas Fiscais ou 06 para movimentacao interna
		                Substr(ENTRADA->D1_DTDIGIT,7,2) + Substr(ENTRADA->D1_DTDIGIT,5,2) + Left(ENTRADA->D1_DTDIGIT,4),; // Emissao do documento DDMMAAAA
						cCGC,;
						ENTRADA->B1_DENSIDA,;
						.f.;
						})
		
				DbSelectArea("ENTRADA")
				DbSkip()
			EndDo
			DbSelectArea("ENTRADA")
			DbCloseArea()
		ElseIf TES->F4_TIPO == "S" // Notas Fiscais de Saida
			cSelect := " SELECT D2_DOC, D2_CLIENTE, D2_LOJA, D2_TIPO, D2_COD, D2_EMISSAO, B1_CODSIMP, D2_QUANT, B1_VOLUME, (D2_QUANT * B1_VOLUME) AS QUANTIDADE, B1_DENSIDA, B1_PESO FROM " + RetSqlName("SD2") + " SD2"
			//cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "' AND F4_CODIGO = '" + TES->F4_CODIGO + "' "
			cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D2_COD "
			cSelect += " WHERE SD2.D2_FILIAL = '" + xFilial("SD2") + "' "
			cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
			cSelect += " AND SD2.D2_TES = '" + TES->F4_CODIGO + "' "
			cSelect += " AND SB1.B1_CODSIMP <> ' ' " //SOMENTE PRODUTOS COM CODIGO SIMP
			//cSelect += " AND SF4.F4_ESTOQUE = 'S' " 
			cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
		
			cQuery := ChangeQuery(cSelect)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "SAIDA", .F., .T.)
			While !Eof()
			
				cCGC       := "00000000000000" // CGC
				cSIMP      := "0000000" // Codigo SIMP
				cANPMunici := "0000000" // Codigo ANP do Municipio
				cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
		        If SAIDA->D2_TIPO == "D" // Tipo Devolução
					//Pesquisa Fornecedor
					If SA2->(DbSeek(xFilial("SA2") + SAIDA->D2_CLIENTE + SAIDA->D2_LOJA ))
						If !Empty(SA2->A2_CGC)
							cCGC  := SA2->A2_CGC
						EndIf
						If !Empty(SA2->A2_INSTAL)
				        	cSIMP := SA2->A2_INSTAL
				  		EndIf
	//					If !Empty(SA2->A2_CNAE)
	//						cANPMunici := SA2->A2_CNAE // codigo do municipio do Fornecedor
						If !Empty(SA2->A2_ANPMUNI)
							cANPMunici := SA2->A2_ANPMUNI // codigo do municipio do Fornecedor
						EndIf
	//					If !Empty(SA2->A2_SIMP)
	//						cANPAtivid := SA2->A2_SIMP // codigo da atividade economica do Fornecedor
						If !Empty(SA2->A2_ANPATIV)
							cANPAtivid := SA2->A2_ANPATIV // codigo da atividade economica do Fornecedor
						EndIf
					EndIf
		        Else // Outros tipos - Normal/Complementos
					//Pesquisa Cliente
					If SA1->(DbSeek(xFilial("SA1") + SAIDA->D2_CLIENTE + SAIDA->D2_LOJA ))
						If !Empty(SA1->A1_CGC)
							cCGC := SA1->A1_CGC
						EndIf
						If !Empty(SA1->A1_INSTAL)
				        	cSIMP := SA1->A1_INSTAL // codigo SIMP do Cliente
				  		EndIf
	//					If !Empty(SA1->A1_CNAE)
	//						cANPMunici := SA1->A1_CNAE // codigo do municipio do Cliente
						If !Empty(SA1->A1_ANPMUNI)
							cANPMunici := SA1->A1_ANPMUNI // codigo do municipio do Cliente
						EndIf
	//					If !Empty(SA1->A1_SIMP)
	//						cANPAtivid := SA1->A1_SIMP // codigo da atividade economica do Cliente
						If !Empty(SA1->A1_ANPATIV)
							cANPAtivid := SA1->A1_ANPATIV // codigo da atividade economica do Cliente
						EndIf
					EndIf
		        EndIf
		        
				//Estrutura do Array aDados
				// Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
				// Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
				// Elemento 1 - Contador sequencial
				//    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
				//    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
				//    "     4 - Codigo SIMP que consta no produto
				//    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
				//    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
				//    "     7 - Codigo da ANP do Municipio - Caracter 7 
				//    "     8 - Codigo da ANP da Atividade Economica - Caracter 5 
				//    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
				//    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
				//    "    11 - Data de emissao da nota 
				//    "    12 - CNPJ
				//    "    13 - MASSA ESPECIFICA
		
				//Quantidade em Litros
				If SAIDA->QUANTIDADE < 1
					nQtdeLitros := 1
				Else
					nQtdeLitros := Round(SAIDA->QUANTIDADE,0)
				EndIf
		
				//Quantidade em Kilos
	//			nQtdeKilos := SAIDA->QUANTIDADE * SAIDA->B1_PESO
				nQtdeKilos := ( SAIDA->QUANTIDADE * SAIDA->B1_DENSIDA ) / 1000
				If nQtdeKilos < 1
					nQtdeKilos := 1
				Else
					nQtdeKilos := Round(nQtdeKilos,0)
				EndIf
	
				aAdd (  aDados, {;
						"",; // Contador Sequencial 1
					    Strzero(Val(If(cSIMP <> "0000000",TES->F4_OPEREGU,TES->F4_OPENREG)),7),; // Codigo da Operacao 2
					    Strzero(Val(cSIMP),7),; // Codigo da Instalacao 3
						Strzero(Val(SAIDA->B1_CODSIMP),9),; // Codigo SIMP que consta no produto - 4
		                nQtdeLitros,; // Quantidade em Litros - 5
		                nQtdeKilos,; // Quantidade em Kilos - 6
		                Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio - 7
		                Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica - 8
		                Strzero(Val(SAIDA->D2_DOC),7),; // Numero do Documento (NF SAIDA) - 9
		                "04",; // 04 para Notas Fiscais ou 06 para movimentacao interna - 10
		                Substr(SAIDA->D2_EMISSAO,7,2) + Substr(SAIDA->D2_EMISSAO,5,2) + Left(SAIDA->D2_EMISSAO,4),; // Emissao do documento DDMMAAAA - 11
						cCGC,; // CNPJ - 12
						SAIDA->B1_DENSIDA,; // MASSA - 13
						.f.;
						})
		
				DbSelectArea("SAIDA")
				DbSkip()
			EndDo
			DbSelectArea("SAIDA")
			DbCloseArea()
		EndIf
		
		DbSelectArea("TES")
		DbSkip()
	EndDo
	DbSelectArea("TES")
	DbCloseArea()
	
	
	lCriouAraLog := .f. // Se ja criou arquivo de log
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verificar as movimentações internas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSelect := " SELECT B1_CODSIMP,B1_VOLUME,(D3_QUANT * B1_VOLUME) AS QUANTIDADE,B1_DENSIDA, B1_PESO,SD3.*  FROM " + RetSqlName("SD3") + " SD3"
	cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "' AND B1_COD = D3_COD "
	cSelect += " WHERE SD3.D3_FILIAL = '" + xFilial("SD3") + "' "
	//NAO CONSIDERAR ESTORNO 
	
	cSelect += " AND SD3.D3_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
	cSelect += " AND SB1.B1_CODSIMP <> ' ' " //SOMENTE PRODUTOS COM CODIGO SIMP
	cSelect += " AND SD3.D3_ESTORNO <> 'S' " //ESTORNO NAO EH CONSIDERADO
	cSelect += " AND SD3.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cSelect)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "MOVINTERNO", .F., .T.)
	ProcRegua(0)
	While !Eof()
	
		IncProc()
		
		cCGC       := "00000000000000" // CGC
		cSIMP      := "0000000" // Codigo SIMP
		cANPMunici := "0000000" // Codigo ANP do Municipio
		cANPAtivid := "00000" // Codigo da Atividade Economica do Municipio
		cCodOperac := "0000000" // Codigo da Operacao
	
		If SF5->( DbSeek(xFilial("SF5") + MOVINTERNO->D3_TM )) //Encontrou movimento interno
			If !Empty(SF5->F5_OPEREGU)
				cCodOperac := SF5->F5_OPEREGU // codigo da operacao
			EndiF
		Else
			If ZZE->( DbSeek(xFilial("ZZE") + MOVINTERNO->D3_TM + MOVINTERNO->D3_CF ))
				If !Empty(ZZE->ZZE_CODANP)
					cCodOperac := ZZE->ZZE_CODANP // codigo da operacao
				EndIf
	        EndIf
			//Definir com Pedro
		EndIf
		If !Empty(SM0->M0_CGC)
	       	cCGC := SM0->M0_CGC // CGC da filial que estah posicionada
	  	EndIf
		If !Empty(cCodSIMP)
	       	cSIMP := cCodSIMP // codigo SIMP da Petroquimica
	  	EndIf
		If !Empty(cCodANPMUN)
			cANPMunici := cCodANPMUN // codigo do municipio da Petroquimica
		EndIf
		If !Empty(cCodANPATI)
			cANPAtivid := cCodANPATI // codigo da atividade economica da Petroquimica
		EndIf
		//Estrutura do Array aDados
		// Conceito do Regulado - Quando Fornecedor ou Cliente tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
		// Conceito do Nao Regulado - Quando Fornecedor ou Cliente nao tiver Codigo SIMP (A?_SIMP) (AGORA A?_ANPATIV).
		// Elemento 1 - Contador sequencial
		//    "     2 - Codigo da operacao ( Regulado - F4_OPEREGU e Nao Regulado - F4_OPENREG )
		//    "     3 - Codigo da Instalacao - Codigo SIMP do Fornecedor ou do Cliente ou da propria Petroquimica
		//    "     4 - Codigo SIMP que consta no produto
		//    "     5 - Quantidade em litros - Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
		//    "     6 - Quantidade em Kilos  - Qtde do lancamento (D1_QUANT, D2_QUANT ou D3_QUANT) * B1_PESO ( Peso Liquido ) Se a quantidade for menor que 1, assume 1, Se for fracionaria, menor que 0,5 trunca caso contrario arredonda para cima.
		//    "     7 - Codigo da ANP do Municipio - Caracter 7 
		//    "     8 - Codigo da ANP da Atividade Economica - Caracter 5 
		//    "     9 - Numero da Nota Fiscal para NF de Entrada ou NF de Saida ou Nro docto do Movimento Interno
		//    "    10 - Codigo da Serie da NF - 04 para notas fiscais ou 06 para movimentacoes internas
		//    "    11 - Data de emissao da nota 
		//    "    12 - CNPJ
		//    "    13 - MASSA ESPECIFICA
	
		//Quantidade em Litros
		If MOVINTERNO->QUANTIDADE < 1
			nQtdeLitros := 1
		Else
			nQtdeLitros := Round(MOVINTERNO->QUANTIDADE,0)
		EndIf
	
		//Quantidade em Kilos
	//	nQtdeKilos := MOVINTERNO->QUANTIDADE * MOVINTERNO->B1_PESO
		nQtdeKilos := ( MOVINTERNO->QUANTIDADE * MOVINTERNO->B1_DENSIDA ) /1000
		If nQtdeKilos < 1
			nQtdeKilos := 1
		Else
			nQtdeKilos := Round(nQtdeKilos,0)
		EndIf
	
		/*
		If cCodOperac == "0000000" .Or. Empty(cCodOperac) // Nao encontrou codigo de operacao para este movimento
			If lCriouAraLog == .f.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria arquivo Texto de movimentos sem codigo de operacao                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nHdl2 := fCreate(cPasta+cArqLog)
				If FERROR() != 0
					IW_MsgBox("Erro ao criar o arquivo "+cArqLog+". Código do erro: "+Str(FERROR()),"Atenção","STOP")
					RestArea(aArea)
					Return Nil
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cabeçalho do Arquivo Texto de Log.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cTexto := 'FILIAL ;'    //1
				cTexto += 'NUMERO ;'    //3
				cTexto += 'TIPO DE MOVIMENTACAO ;'      //5
				cTexto += 'TIPO DE REQ/DEV ;'   //6
				cTexto += 'QUANTIDADE ;'     //7
				cTexto += 'DATA DE EMISSAO ' //8
				fWrite( nHdl2 , cTexto+CRLF)
				lCriouAraLog := .t.
			EndIf
			// Grava erro log
			cTexto := SE1->E1_FILIAL + ';'    //1
			cTexto += MOVINTERNO->D3_DOC + ';'    //2
			cTexto += MOVINTERNO->D3_TM  + ';'      //3
			cTexto += MOVINTERNO->D3_CF  + ';'   //4
			cTexto += Transform(nQtdeLitros, "@E 999999999999.99") + ';'     //5
			fWrite( nHdl2 , cTexto+CRLF)
			DbSelectArea("MOVINTERNO")
			DbSkip()
			Loop
		EndIf    
	    */
		
		
		cDocInterno := Trim(MOVINTERNO->D3_DOC)
		If Val(cDocInterno) == 0
			cDoc := ""
			While Len(cDocInterno) > 0
				If Asc(Left(cDocInterno,1)) >= 48 .and. Asc(Left(cDocInterno,1)) <= 57
					cDoc += Left(cDocInterno,1)
				EndIf
				cDocInterno := Substr(cDocInterno,2)
			EndDo
			cDocInterno := cDoc
		EndIf
	
		aAdd (  aDados, {;
				"",; // Contador Sequencial
			    Strzero(Val(cCodOperac),7),; // Codigo da Operacao
			    Strzero(Val(cSIMP),7),; // Codigo da Instalacao
				Strzero(Val(MOVINTERNO->B1_CODSIMP),9),; // Codigo SIMP que consta no produto - 4
	            nQtdeLitros,; // Quantidade em Litros
	            nQtdeKilos,; // Quantidade em Kilos
	            Strzero(Val(cANPMunici),7),; // Codigo da ANP do Municipio
	            Strzero(Val(cANPAtivid),5),; // Codigo da ANP da Atividade Economica
	            Strzero(Iif(Val(cDocInterno)==0,1,Val(cDocInterno)),7),; // Numero do Documento (MOVIMENTACAO INTERNA)
	            "06",; // 04 para Notas Fiscais ou 06 para movimentacao interna
	            Substr(MOVINTERNO->D3_EMISSAO,7,2) + Substr(MOVINTERNO->D3_EMISSAO,5,2) + Left(MOVINTERNO->D3_EMISSAO,4),; // Emissao do documento DDMMAAAA
				cCGC,; // CGC
				MOVINTERNO->B1_DENSIDA,; // MASSA ESPECIFICA
				.f.;
				})
	
		DbSelectArea("MOVINTERNO")
		DbSkip()
	EndDo
	DbSelectArea("MOVINTERNO")
	DbCloseArea()

Else

	// Carregando o arquivo texto anterior gravado na tabela ZAG.
	ProcRegua(0)
	DbSelectArea("ZAG")
	DbSetOrder(1) // Filial + MesAno
	DbSeek(xFilial("ZAG") + cMesAno, .t.)
	While !Eof() .and. ZAG_MESANO == cMesAno
		IncProc()
		aAdd ( aDados, { 	 "",;
							 ZAG->ZAG_CODOPE,;
							 ZAG->ZAG_CODINS,;
							 ZAG->ZAG_PRODUT,;
							 ZAG->ZAG_QTLITR,;
							 ZAG->ZAG_QTKILO,;
							 ZAG->ZAG_ANPMUN,;
							 ZAG->ZAG_ANPATI,;
							 ZAG->ZAG_DOCUME,;
							 ZAG->ZAG_CODSER,;
							 ZAG->ZAG_EMISSA,;
							 ZAG->ZAG_CGC,;
							 ZAG->ZAG_DENSID,;
							 .F. } )
		DbSelectArea("ZAG")
		RecLock("ZAG" ,.f. )
		DbDelete()
		MsUnlock()
		DbSkip()
	EndDo 

	If Len(aDados) > 0
		nHdl := fCreate(cArquivo)
		If FERROR() != 0
			IW_MsgBox("Erro ao criar o arquivo " + cArquivo + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
			RestArea(aArea)
			Return Nil
		Endif	
		//Arquivo Texto Delimitado
		nHdl3 := fCreate(cArqDelim)
		If FERROR() != 0
			IW_MsgBox("Erro ao criar o arquivo " + cArqDelim + ". Código do erro: "+Str(FERROR()),"Atenção","STOP")
			RestArea(aArea)
			Return Nil
		Endif	
    EndIf

EndIf
// Classifica por Codigo de Operacao + CGC
aSort( aDados ,,,{ |X,Y| X[2]+X[12] < y[2]+y[12] } )

nContador    := 0
cCodOperacao := ""
cOperProduto := ""
lInicio      := .t.
nQtdeLitros  := 0
nQtdeKilos   := 0
nQtLtCodigo  := 0 // Quantidade em Litros por codigo operacao + produto
nQtKgCodigo  := 0 // Quantidade em Kilos por codigo operacao + produto

/*
// Totalizar codigos de operacoes
ProcRegua(0)
For nX := 1 to Len(aDados)
	IncProc()
	If cCodOperacao <> aDados[nX][2] .Or. lInicio
		If !lInicio
			aAdd (  aDados, {;
					"",; // Contador Sequencial
				    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
				    "",; // Codigo da Instalacao
				    "",; // Codigo SIMP do produto
	                nQtdeLitros,; // Quantidade em Litros
	                nQtdeKilos,; // Quantidade em Kilos
	                "",; // Codigo da ANP do Municipio
	                "",; // Codigo da ANP da Atividade Economica
	                "",; // Numero do Documento (NF SAIDA)
	                "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
	                "",; // Emissao do documento DDMMAAAA
					"ZZZZZZZZZZZZZZ",;
					0,;
					.f.;
					})
		EndIf
		cCodOperacao := aDados[nX][2]
		lInicio      := .f.
		nQtdeLitros  := 0
		nQtdeKilos   :=	0
	EndIf
	nQtdeLitros += aDados[nX][5]
	nQtdeKilos  += aDados[nX][6]
Next nX   
*/

// Classifica por Codigo de Operacao + Codigo de Produto + CGC
aSort( aDados ,,,{ |X,Y| X[2]+X[4]+X[12] < y[2]+y[4]+y[12] } )

// Totalizar codigos de operacoes e produto
ProcRegua(0)
For nX := 1 to Len(aDados)
	IncProc()
	If cOperProduto <> aDados[nX][2]+aDados[nX][4] .Or. lInicio
		If !lInicio
			aAdd (  aDados, {;
					"TOTAL PRODUTO",; // Contador Sequencial
				    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
				    "",; // Codigo da Instalacao
				    Substr(cOperProduto,8) ,; // Codigo SIMP do produto - codigo anterior
	                nQtLtCodigo,; // Quantidade em Litros
	                nQtKgCodigo,; // Quantidade em Kilos
	                "",; // Codigo da ANP do Municipio
	                "",; // Codigo da ANP da Atividade Economica
	                "",; // Numero do Documento (NF SAIDA)
	                "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
	                "",; // Emissao do documento DDMMAAAA
					"ZZZZZZZZZZZZZZ",;
					0,;
					.f.;
					})
		EndIf
		cOperProduto := aDados[nX][2]+aDados[nX][4]
		nQtLtCodigo  := 0 // Quantidade em Litros por codigo operacao + produto
		nQtKgCodigo  := 0 // Quantidade em Kilos por codigo operacao + produto
	EndIf

	If cCodOperacao <> aDados[nX][2] .Or. lInicio
		If !lInicio
			aAdd (  aDados, {;
					"TOTAL OPERACAO",; // Contador Sequencial
				    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
				    "",; // Codigo da Instalacao
				    "",; // Codigo SIMP do produto
	                nQtdeLitros,; // Quantidade em Litros
	                nQtdeKilos,; // Quantidade em Kilos
	                "",; // Codigo da ANP do Municipio
	                "",; // Codigo da ANP da Atividade Economica
	                "",; // Numero do Documento (NF SAIDA)
	                "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
	                "",; // Emissao do documento DDMMAAAA
					"ZZZZZZZZZZZZZZ",;
					0,;
					.f.;
					})
		EndIf
		cCodOperacao := aDados[nX][2]
		lInicio      := .f.
		nQtdeLitros  := 0
		nQtdeKilos   :=	0
	EndIf
	nQtdeLitros += aDados[nX][5]
	nQtdeKilos  += aDados[nX][6]

	nQtLtCodigo  += aDados[nX][5] // Quantidade em Litros por codigo operacao + produto
	nQtKgCodigo  += aDados[nX][6] // Quantidade em Kilos por codigo operacao + produto

Next nX   

If Len(aDados) > 0

	aAdd (  aDados, {;
			"TOTAL PRODUTO",; // Contador Sequencial
		    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
		    "",; // Codigo da Instalacao
		    Substr(cOperProduto,8) ,; // Codigo SIMP do produto - codigo anterior
                nQtLtCodigo,; // Quantidade em Litros
                nQtKgCodigo,; // Quantidade em Kilos
                "",; // Codigo da ANP do Municipio
                "",; // Codigo da ANP da Atividade Economica
                "",; // Numero do Documento (NF SAIDA)
                "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
                "",; // Emissao do documento DDMMAAAA
			"ZZZZZZZZZZZZZZ",;
			0,;
			.f.;
			})

	//Totaliza o ultimo codigo de operacao
	aAdd (  aDados, {;
			"TOTAL OPERACAO",; // Contador Sequencial
		    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
		    "",; // Codigo da Instalacao
		    "ZZZZZZZZZZZZZZ",; // Codigo SIMP do produto
            nQtdeLitros,; // Quantidade em Litros
            nQtdeKilos,; // Quantidade em Kilos
            "",; // Codigo da ANP do Municipio
            "",; // Codigo da ANP da Atividade Economica
            "",; // Numero do Documento (NF SAIDA)
            "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
            "",; // Emissao do documento DDMMAAAA
			"ZZZZZZZZZZZZZZ",;
			0,;
			.f.;
			})
EndIf

// Classifica por Codigo de Operacao + Codigo de Produto + CGC
aSort( aDados ,,,{ |X,Y| X[2]+X[4]+X[12] < y[2]+y[4]+y[12] } )

Edicao_dos_Dados()

aTemp := {}

//Retirar os totais para totalizar novamente
For nX := 1 to Len(aDados)
	// Se não é total e não é deletado sera gerado texto.
	If aDados[nX][12] <> "ZZZZZZZZZZZZZZ" .and. aDados[nX][14] == .f.
		aAdd ( aTemp, {aDados[nX][1],aDados[nX][2],aDados[nX][3],aDados[nX][4],aDados[nX][5],aDados[nX][6],aDados[nX][7],aDados[nX][8],aDados[nX][9],aDados[nX][10],aDados[nX][11],aDados[nX][12],aDados[nX][13] } )
	EndIf
Next nX

aDados := aClone(aTemp)

/*
// Classifica por Codigo de Operacao + CGC
aSort( aDados ,,,{ |X,Y| X[2]+X[12] < y[2]+y[12] } )

nContador    := 0
cCodOperacao := ""
lInicio      := .t.
nQtdeLitros  := 0
nQtdeKilos   := 0

// Totalizar codigos de operacoes
ProcRegua(0)
For nX := 1 to Len(aDados)
	IncProc()
	If cCodOperacao <> aDados[nX][2] .Or. lInicio
		If !lInicio
			aAdd (  aDados, {;
					"",; // Contador Sequencial
				    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
				    "",; // Codigo da Instalacao
				    "",; // Codigo SIMP do produto
	                nQtdeLitros,; // Quantidade em Litros
	                nQtdeKilos,; // Quantidade em Kilos
	                "",; // Codigo da ANP do Municipio
	                "",; // Codigo da ANP da Atividade Economica
	                "",; // Numero do Documento (NF SAIDA)
	                "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
	                "",; // Emissao do documento DDMMAAAA
					"ZZZZZZZZZZZZZZ",;
					0,;
					.f.;
					})
		EndIf
		cCodOperacao := aDados[nX][2]
		lInicio      := .f.
		nQtdeLitros  := 0
		nQtdeKilos   :=	0
	EndIf
	nQtdeLitros += aDados[nX][5]
	nQtdeKilos  += aDados[nX][6]
Next nX   

If Len(aDados) > 0

	//Totaliza o ultimo codigo de operacao
	aAdd (  aDados, {;
			"",; // Contador Sequencial
		    Strzero(Val(cCodOperacao),7),; // Codigo da Operacao
		    "",; // Codigo da Instalacao
		    "",; // Codigo SIMP do produto
            nQtdeLitros,; // Quantidade em Litros
            nQtdeKilos,; // Quantidade em Kilos
            "",; // Codigo da ANP do Municipio
            "",; // Codigo da ANP da Atividade Economica
            "",; // Numero do Documento (NF SAIDA)
            "",; // 04 para Notas Fiscais ou 06 para movimentacao interna
            "",; // Emissao do documento DDMMAAAA
			"ZZZZZZZZZZZZZZ",;
			0,;
			.f.;
			})
EndIf
*/


// Classifica por Codigo de Operacao + CGC
aSort( aDados ,,,{ |X,Y| X[2]+X[12] < y[2]+y[12] } )

If Len(aDados) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava arquivo DPMP.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	// Grava Tabela 1
	//Campo nº	Nome do Campo				Tamanho (1)	Posição Inicial (2)-	Posição Final (3)	Formato(4) (5)	   
	//1			Contador Seqüencial				10				1						10				N	   
	//2			Agente Regulado Informante		10				11						20				N	   
	//3			Mês de Referência (MMAAAA)		6				21						26				N	   
	//4			Total de Registros				7				27						33				N	 
	
//	nContador ++ // Contador sequencial
	
	cTexto := Strzero(nContador,10)
	cTexto += Strzero(Val(cAgenteReg),10)
	cTexto += cMesAno
	cTexto += Strzero(Len(aDados)+1,7)
	fWrite( nHdl  , cTexto+CRLF)

	//Arquivo Texto Delimitado
	cTexto := "'" + Strzero(nContador,10)
	cTexto += ';'
	cTexto += "'" + Strzero(Val(cAgenteReg),10)
	cTexto += ';'
	cTexto += "'" + cMesAno
	cTexto += ';'
	cTexto += "'" + Strzero(Len(aDados)+1,7)
	cTexto += ';'
	fWrite( nHdl3 , cTexto+CRLF)

	// Grava Tabela 2
	//Campo nº	Nome do Campo											Tamanho (1)	Posição Inicial (2)	Posição Final (3)	Formato(4) (5)
	//1			Contador Seqüencial											10				1					10				N
	//2			Agente Regulado Informante									10				11					20				N
	//3			Mês de Referência (MMAAAA)									6				21					26				N
	//4			Código da Operação											7				27					33				N
	//5			Código da Instalação 1										7				34					40				N
	//6			Código da Instalação 2										7				41					47				N
	//7			Código do Produto Operado									9				48					56				N
	//8			Qtde. do Produto Operado na Unidade de Medida Oficial ANP	15				57					71				N
	//9			Qtde. do Produto Operado em Quilogramas (kg)				15				72					86				N
	//10		Código do Modal Utilizado na Movimentação					1				87					87				N
	//11		Código do Veículo Utilizado no Modal						7				88					94				N
	//12		Identificação do Terceiro Envolvido na Operação				14				95					108				N
	//13		Código do Município (Origem/Destino)						7				109					115				N
	//14		Código de Atividade Econômica do Terceiro					5				116					120				N
	//15		Código do País (Origem/Destino)								4				121					124				N
	//16		Número da Licença de Importação (LI)						10				125					134				N
	//17		Número da Declaração de Importação (DI)						10				135					144				N
	//18		Número da Nota Fiscal da Ope ração Comercial -				7				145					151				N
	//19		Código da Série da Nota Fiscal da Operação Comercial		2				152					153				N
	//20		Data da Operação Comercial (DDMMAAAA)						8				154					161				N
	//21		Código do Serviço Acordado (Dutos)							1				162					162				N
	//22		Código da Característica Físico-Química do Produto			3				163					165				N
	//23		Código do Método Utilizado para Aferição da Característica	3				166					168				N
	//24		Código da Unidade de Medida da Característica				2				169					170				N
	//25		Valor Encontrado da Característica							10				171					180				N
	//26		Código do Produto/Operação Resultante						9				181					189				N
	//27		Massa Específica do Produto									7				190					196				N
	//28		Recipiente de GLP											2				197					198				N

	aAreaAtu := GetArea()

	//³ Atualizar a tabela ZAG - DPMP - Demonstrativo de Produção e Movimentação de Produtos.³
	DbSelectArea("ZAG")
	DbSetOrder(1) // Filial + Mes_ANO
	ProcRegua(0)
	DbSeek(xFilial("ZAG") + cMesAno , .t. )
	While !Eof() .and. ZAG_MESANO == cMesAno
		IncProc()
		//Se já existe dados gravados, serão apagados para atualizacao
		RecLock("ZAG" ,.f. )
		DbDelete()
		MsUnlock()
		DbSkip()
	EndDo
                                        
	RestArea(aAreaAtu)
	
	ProcRegua(Len(aDados))
	For nX := 1 to Len(aDados)
		IncProc()

		If Left(aDados[nX][12],3) <> "ZZZ" // Diferente de Total

			nContador ++ // Contador sequencial

			ZAG->( RecLock("ZAG" ,.t. )) // Atualizar a tabela DPMP com os dados do texto que sera gerado

			cTexto := Strzero(nContador,10) // Contador Seqüencial POS 1
			cTexto += Strzero(Val(cAgenteReg),10) // Agente Regulado Informante POS 11
			cTexto += cMesAno // Mês de Referência (MMAAAA) POS 21
			ZAG->ZAG_MESANO := cMesAno

			cTexto += aDados[nX][2] // Código da Operação POS 21
			ZAG->ZAG_CODOPE := aDados[nX][2]

//			cTexto += aDados[nX][2] // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST

//			cTexto += Iif(aDados[nX][10]=="06",Replicate("0",07),cCodSIMP) // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
			cTexto += cCodSIMP // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
			//Este codigo de instalacao nao vai ser gravado na tabela ZAG, pois é um parametro.

            cCodInst2 := Iif(aDados[nX][10]=="06",Replicate("0",07),aDados[nX][3])
			cTexto += cCodInst2 // Código da Instalação 2 POS 34
			ZAG->ZAG_CODINS := cCodInst2

			cTexto += aDados[nX][4] // Código do Produto Operado
			ZAG->ZAG_PRODUT := aDados[nX][4]

			cTexto += Strzero((aDados[nX][5]),15) // Qtde. do Produto Operado na Unidade de Medida Oficial ANP
			ZAG->ZAG_QTLITR := aDados[nX][5]

			cTexto += Strzero((aDados[nX][6]),15) // Qtde. do Produto Operado em Quilogramas (kg)
			ZAG->ZAG_QTKILO := aDados[nX][6]

			cTexto += "1" // Código do Modal Utilizado na Movimentação
			cTexto += Strzero(0,7) // Código do Veículo Utilizado no Modal

//			cTexto += Iif(aDados[nX][10]=="06",Replicate("0",14),Strzero(Val(aDados[nX][12]),14)) // 12 - Identificação do Terceiro Envolvido na Operação

			cTexto += Iif(cCodInst2 <> "0000000",Replicate("0",14),Strzero(Val(aDados[nX][12]),14)) // 12 - Identificação do Terceiro Envolvido na Operação
			ZAG->ZAG_CGC := Iif(cCodInst2 <> "0000000",Replicate("0",14),Strzero(Val(aDados[nX][12]),14))

			cTexto += Iif(cCodInst2 <> "0000000",Replicate("0",07),aDados[nX][07]) // Código do Município (Origem/Destino) -13
			ZAG->ZAG_ANPMUN := Iif(cCodInst2 <> "0000000",Replicate("0",07),aDados[nX][07])

			cTexto += Iif(cCodInst2 <> "0000000",Replicate("0",05),aDados[nX][08]) // Código de Atividade Econômica do Terceiro- 14
			ZAG->ZAG_ANPATI := Iif(cCodInst2 <> "0000000",Replicate("0",05),aDados[nX][08])

			cTexto += Strzero(0,04) // Código do País (Origem/Destino)
			cTexto += Strzero(0,10) // Número da Licença de Importação (LI)
			cTexto += Strzero(0,10) // Número da Declaração de Importação (DI)
			cTexto += aDados[nX][09] // Número da Nota Fiscal da Ope ração Comercial
			ZAG->ZAG_DOCUME := aDados[nX][09]

			cTexto += aDados[nX][10] // Código da Série da Nota Fiscal da Operação Comercial
			ZAG->ZAG_CODSER := aDados[nX][10]

			cTexto += aDados[nX][11] // Data da Operação Comercial (DDMMAAAA)
			ZAG->ZAG_EMISSA := aDados[nX][11]

			cTexto += Strzero(0,1) // Código do Serviço Acordado (Dutos)
			cTexto += Strzero(0,3) // Código da Característica Físico-Química do Produto
			cTexto += Strzero(0,3) // Código do Método Utilizado para Aferição da Característica
			cTexto += Strzero(0,2) // Código da Unidade de Medida da Característica
			cTexto += Strzero(0,10) // Valor Encontrado da Característica
			cTexto += Strzero(0,9) // Código do Produto/Operação Resultante
			cTexto += Strzero((aDados[nX][13]*1000),7)// Massa Específica do Produto

			ZAG->ZAG_DENSID := aDados[nX][13]

			ZAG->( MsUnLock() )
			
			cTexto += Strzero(0,2) // Recipiente de GLP
			fWrite( nHdl , cTexto+CRLF)

			//Arquivo Texto Delimitado
			cTexto := "'" + Strzero(nContador,10) // Contador Seqüencial POS 1
			cTexto += ';'
			cTexto += "'" + Strzero(Val(cAgenteReg),10) // Agente Regulado Informante POS 11
			cTexto += ';'
			cTexto += "'" + cMesAno // Mês de Referência (MMAAAA) POS 21
			cTexto += ';'
			cTexto += "'" + aDados[nX][2] // Código da Operação POS 21
			cTexto += ';'
			cTexto += "'" + cCodSIMP // Código da Instalação 1 POS 27 - vem do parâmetro IP_CODINST
			cTexto += ';'
			//Este codigo de instalacao nao vai ser gravado na tabela ZAG, pois é um parametro.
            cCodInst2 := Iif(aDados[nX][10]=="06",Replicate("0",07),aDados[nX][3])
			cTexto += "'" + cCodInst2 // Código da Instalação 2 POS 34
			cTexto += ';'
			cTexto += "'" + aDados[nX][4] // Código do Produto Operado
			cTexto += ';'
			cTexto += "'" + Strzero((aDados[nX][5]),15) // Qtde. do Produto Operado na Unidade de Medida Oficial ANP
			cTexto += ';'
			cTexto += "'" + Strzero((aDados[nX][6]),15) // Qtde. do Produto Operado em Quilogramas (kg)
			cTexto += ';'
			cTexto += "'" + "1" // Código do Modal Utilizado na Movimentação
			cTexto += ';'
			cTexto += "'" + Strzero(0,7) // Código do Veículo Utilizado no Modal
			cTexto += ';'
			cTexto += "'" + Iif(cCodInst2 <> "0000000",Replicate("0",07),aDados[nX][07]) // Código do Município (Origem/Destino) -13
			cTexto += ';'
			cTexto += "'" + Iif(cCodInst2 <> "0000000",Replicate("0",05),aDados[nX][08]) // Código de Atividade Econômica do Terceiro- 14
			cTexto += ';'
			cTexto += "'" + Strzero(0,04) // Código do País (Origem/Destino)
			cTexto += ';'
			cTexto += "'" + Strzero(0,10) // Número da Licença de Importação (LI)
			cTexto += ';'
			cTexto += "'" + Strzero(0,10) // Número da Declaração de Importação (DI)
			cTexto += ';'
			cTexto += "'" + aDados[nX][09] // Número da Nota Fiscal da Ope ração Comercial
			cTexto += ';'
			cTexto += "'" + aDados[nX][10] // Código da Série da Nota Fiscal da Operação Comercial
			cTexto += ';'
			cTexto += "'" + aDados[nX][11] // Data da Operação Comercial (DDMMAAAA)
			cTexto += ';'
			cTexto += "'" + Strzero(0,1) // Código do Serviço Acordado (Dutos)
			cTexto += ';'
			cTexto += "'" + Strzero(0,3) // Código da Característica Físico-Química do Produto
			cTexto += ';'
			cTexto += "'" + Strzero(0,3) // Código do Método Utilizado para Aferição da Característica
			cTexto += ';'
			cTexto += "'" + Strzero(0,2) // Código da Unidade de Medida da Característica
			cTexto += ';'
			cTexto += "'" + Strzero(0,10) // Valor Encontrado da Característica
			cTexto += ';'
			cTexto += "'" + Strzero(0,9) // Código do Produto/Operação Resultante
			cTexto += ';'
			cTexto += "'" + Strzero((aDados[nX][13]*1000),7)// Massa Específica do Produto
			cTexto += ';'
			cTexto += "'" + Strzero(0,2) // Recipiente de GLP
			cTexto += ';'
			fWrite( nHdl3 , cTexto+CRLF)

		Else // Total


			/* nao gerar arquivo texto do total

			nContador ++ // Contador sequencial

			cTexto := Strzero(nContador,10) // Contador Seqüencial
			cTexto += Strzero(Val(cAgenteReg),10) // Agente Regulado Informante
			cTexto += cMesAno // Mês de Referência (MMAAAA)
			cTexto += aDados[nX][2] // Código da Operação
			cTexto += Strzero(0,7) // Código da Instalação 1
			cTexto += Strzero(0,7) // Código da Instalação 2
			cTexto += Strzero(0,9) // Código do Produto Operado
//			cTexto += Strzero((aDados[nX][5]*1000),15) // Qtde. do Produto Operado na Unidade de Medida Oficial ANP
//			cTexto += Strzero((aDados[nX][6]*1000),15) // Qtde. do Produto Operado em Quilogramas (kg)
			cTexto += Strzero((aDados[nX][5]),15) // Qtde. do Produto Operado na Unidade de Medida Oficial ANP
			cTexto += Strzero((aDados[nX][6]),15) // Qtde. do Produto Operado em Quilogramas (kg)
			cTexto += "1" // Código do Modal Utilizado na Movimentação
			cTexto += Strzero(0,7) // Código do Veículo Utilizado no Modal
			cTexto += Strzero(0,14) // Identificação do Terceiro Envolvido na Operação
			cTexto += Strzero(0,7) // Código do Município (Origem/Destino)
			cTexto += Strzero(0,5) // Código de Atividade Econômica do Terceiro
			cTexto += Strzero(0,4) // Código do País (Origem/Destino)
			cTexto += Strzero(0,10) // Número da Licença de Importação (LI)
			cTexto += Strzero(0,10) // Número da Declaração de Importação (DI)
			cTexto += Strzero(0,7) // Número da Nota Fiscal da Ope ração Comercial
			cTexto += Strzero(0,2) // Código da Série da Nota Fiscal da Operação Comercial
			cTexto += Strzero(0,8) // Data da Operação Comercial (DDMMAAAA)
			cTexto += Strzero(0,1) // Código do Serviço Acordado (Dutos)
			cTexto += Strzero(0,3) // Código da Característica Físico-Química do Produto
			cTexto += Strzero(0,3) // Código do Método Utilizado para Aferição da Característica
			cTexto += Strzero(0,2) // Código da Unidade de Medida da Característica
			cTexto += Strzero(0,10) // Valor Encontrado da Característica
			cTexto += Strzero(0,9) // Código do Produto/Operação Resultante
			cTexto += Strzero(0,7) // Massa Específica do Produto
			cTexto += Strzero(0,2) // Recipiente de GLP
			fWrite( nHdl , cTexto+CRLF)
			*/

		EndIf

	Next nX

	fClose(nHdl) // fecha arquivo texto
	//fClose(nHdl2) // fecha arquivo texto

	//Arquivo Texto Delimitado
	fClose(nHdl3) // fecha arquivo texto

EndIf

RestArea(aArea) // Restaura Area Anterior

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSM078PERG³Autor ³ Joao Mattos           ³ Data ³29/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria grupo de perguntas do programa IPSM078                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPSM078PERG(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Petroquimica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IPSM078PERG(cPerg)

Local aPergs   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe o Mes/Ano")
aAdd(aHelpPor,"Formato: MMAAAA")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Mes/Ano? (MMAAAA) " ,"","","mv_ch1","C", 6,0,0,"G","U_VALIMESANO(MV_PAR01)"           ,"mv_par01",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe a pasta (diretorio) de gravacao ")
aAdd(aHelpPor,"do arquivo texto.")
aAdd(aHelpPor,"Por exemplo: C:\TEMP\")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Diretorio do Arquivo Texto?","","","mv_ch2","C", 30,0,0,"G",""           ,"mv_par02",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}

aAdd(aHelpPor,"Gerar Novo = Gerar novo arquivo texto, ") 
aAdd(aHelpPor,"as informações são baseados nas ") 
aAdd(aHelpPor,"tabelas SD1-Itens NF Entrada, " )
aAdd(aHelpPor,"SD2-Itens NF Saída e  ") 
aAdd(aHelpPor,"SD3-Movimentações Internas.") 
aAdd(aHelpPor,"Edita Anterior = Permite editar e ") 
aAdd(aHelpPor,"salvar arquivo texto já gravado") 
aAdd(aHelpPor,"na tabela ZAG-Dados do DPMP.") 
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Gerar Arquivo DPMP (.txt)?","","","mv_ch3","N", 1,0,0,"C",""          ,"mv_par03","Gerar Novo"      ,"","","","","Editar Anterior"      ,"","","","",  "","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )

AjustaSx1(cPerg,aPergs)

Return Nil

//Edicao dos dados do arquivo texto                  
Static Function Edicao_dos_Dados()

Local aArea := GetArea()

Private lContinua := .t.
Private aHeader   := {}
Private aCols     := aClone(aDados)
Private n         := 1
Private oDlg1
Private oMult

DbSelectArea("ZAG") // Tabela usada para DPMP

PRIVATE INCLUI := .F.

aAdd ( aHeader, {"Contador"      , "XX_COD1"       ,                     "" ,20, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Cod.Operacao"  , "XX_COD2"   ,                     "" , 9, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Cod.Instalacao", "XX_COD3" ,                     "" , 7, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Produto"       , "XX_COD4"        ,                     "" , 9, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Qt.Litros"     , "ZAG_QTLITR"     , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )
aAdd ( aHeader, {"Qt.Kilos"      , "ZAG_QTKILO"     , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )
aAdd ( aHeader, {"Cod.Municipio" , "XX_COD7"  ,                    ""  , 7, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Cod.Atividade" , "XX_COD8"  ,                    ""  , 5, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Documento"     , "XX_COD9"      ,                    ""  , 7, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Cod.Serie"     , "XX_COD10"      ,                    ""  , 2, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Dt.Emissao"    , "XX_COD11"    ,                    ""  , 8, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"CNPJ"          , "XX_COD12"           ,                    ""  ,14, 0,""  , "", "C", ""   ,"","",""    }  )
aAdd ( aHeader, {"Densidade"     , "ZAG_DENSID"      , "@E 999,999,999,999"   ,17, 0,""  , "", "N", ""   ,"","",""    }  )

While lContinua

	@ 000,000 TO 318,790 DIALOG oDlg1 TITLE "Edicao Arquivo DPMP"
	@ 002,004 TO 154,362

  	@ 006,008 TO 152,360 MULTILINE OBJECT oMult MODIFY DELETE 

	@ 010,365 BMPBUTTON TYPE 1 ACTION Sair()

	Activate Dialog oDlg1 Centered

EndDo

RestArea(aArea)

Return Nil                                            


Static Function Sair()

Local lOk := .t.

If lOk
	aDados    := aClone(aCols)
	lContinua := .f.
	CLOSE(oDlg1)
EndIf

Return Nil

