#INCLUDE "totvs.ch"
#INCLUDE "Acda100.ch" 
#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} FB601ACD
Rotina de Impressao das ordens de separacao. Baseado no fonte padrão ACDA100Re
@type function
@author Bruno Silva
@since 06/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB601ACD()

	Local lContinua      := .T.
	Private cString      := "CB7"
	Private aOrd         := {}
	Private cDesc1       := STR0053 //"Este programa tem como objetivo imprimir informacoes das"
	Private cDesc2       := STR0007 //"Ordens de Separacao"
	Private cPict        := ""
	Private lEnd         := .F.
	Private lAbortPrint  := .F.
	Private limite       := 132
	Private tamanho      := "M"
	Private nomeprog     := "FB601ACD" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nTipo        := 18
	Private aReturn      := {STR0117,1,STR0118,2,2,1,"",1}  //"Zebrado"###"Administracao"
	Private nLastKey     := 0
	Private cPerg        := "ACD100"
	Private titulo       := STR0054 //"Impressao das Ordens de Separacao"
	Private nLin         := 06
	Private nCol         := 00
	Private Cabec1       := ""
	Private Cabec2       := ""
	Private cbtxt        := STR0055 //"Regsitro(s) lido(s)"
	Private cbcont       := 0
	Private CONTFL       := 01
	Private m_pag        := 01
	Private lRet         := .T.
	Private imprime      := .T.
	Private wnrel        := "FB601ACD" // Coloque aqui o nome do arquivo usado para impressao em disco
	
	//Private _oFontL      := TFont():New('Courier New',,-15,.T.) // TFont():New( "Times New Roman",0,-21,,.T.,0,,700,.T.,.F.,,,,,, ) 
			
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas como Parametros                                ³
	//³ MV_PAR01 = Ordem de Separacao de       ?                            ³
	//³ MV_PAR02 = Ordem de Separacao Ate      ?                            ³
	//³ MV_PAR03 = Data de Emissao de          ?                            ³
	//³ MV_PAR04 = Data de Emissao Ate         ?                            ³
	//³ MV_PAR05 = Considera Ordens encerradas ?                            ³
	//³ MV_PAR06 = Imprime Codigo de barras    ?                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,Nil,.F.,aOrd,.F.,Tamanho,,.T.)
	
	Pergunte(cPerg,.F.)
	
	If	nLastKey == 27
		lContinua := .F.
	EndIf
	
	If	lContinua
		SetDefault(aReturn,cString)
	EndIf
	
	If	nLastKey == 27
		lContinua := .F.
	EndIf
	
	If	lContinua
		RptStatus({|| Relatorio() },Titulo)
	EndIf
	
	CB7->(DbClearFilter())

Return


Static Function Relatorio()

	CB7->(DbSetOrder(1))
	CB7->(DbSeek(xFilial("CB7")+MV_PAR01,.T.)) // Posiciona no 1o.reg. satisfatorio 
	SetRegua(RecCount()-Recno())
	
	While ! CB7->(EOF()) .and. (CB7->CB7_ORDSEP >= MV_PAR01 .and. CB7->CB7_ORDSEP <= MV_PAR02)
		If CB7->CB7_DTEMIS < MV_PAR03 .or. CB7->CB7_DTEMIS > MV_PAR04 // Nao considera as ordens que nao tiver dentro do range de datas 
			CB7->(DbSkip())
			Loop
		Endif
		If MV_PAR05 == 2 .and. CB7->CB7_STATUS == "9" // Nao Considera as Ordens ja encerradas
			CB7->(DbSkip())
			Loop
		Endif
		CB8->(DbSetOrder(1))
		If ! CB8->(DbSeek(xFilial("CB8")+CB7->CB7_ORDSEP))
			CB7->(DbSkip())
			Loop
		EndIf
		IncRegua(STR0056)  //"Imprimindo"
		If lAbortPrint
			@nLin,00 PSAY STR0057 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		Imprime()
		CB7->(DbSkip())
	Enddo
	Fim()
Return


Static Function Imprime(lRet)
	Local cOrdSep := Alltrim(CB7->CB7_ORDSEP)
	Local cPedido := Alltrim(CB7->CB7_PEDIDO)
	Local cCliente:= Alltrim(CB7->CB7_CLIENT)
	Local cLoja   := Alltrim(CB7->CB7_LOJA	)
	Local cNota   := Alltrim(CB7->CB7_NOTA)
	Local cSerie  := Alltrim(CB7->CB7_SERIE)
	Local cOP     := Alltrim(CB7->CB7_OP)
	Local cStatus := RetStatus(CB7->CB7_STATUS)
	Local nWidth  := 0.050
	Local nHeigth := 0.75
	Local oPr
	Local _cDesc   	
	Local _aDesc := {}
	Local nD
	Local aOPs := fRetOps(CB7->CB7_ORDSEP)
	Local nO	
	
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)	
	nLin := 06		
	@ 06, 000 Psay STR0058+cOrdSep //"Ordem de Separacao: "
	
	If CB7->CB7_ORIGEM == "1" // Pedido de Venda
		@ 06, 035 Psay STR0059+cPedido 	 //"Pedido de Venda: "
		@ 06, 065 Psay STR0060+cCliente+" - "+STR0061+cLoja //"Cliente: "###"Loja: "
		@ 06, 095 Psay STR0119+cStatus //"Status: "
		nLin := 07
	Elseif CB7->CB7_ORIGEM == "2" // Nota Fiscal de Saida
		@ 06, 035 Psay STR0062+cNota+STR0063+cSerie //"Nota Fiscal: "###" - Serie: "
		@ 06, 065 Psay STR0060+cCliente+" - "+STR0061+cLoja //"Cliente: "###"Loja: "
		@ 06, 095 Psay STR0119+cStatus //"Status: "
		nLin := 07
	Elseif CB7->CB7_ORIGEM == "3" // Ordem de Producao
		@ 06, 035 Psay "Ordem(ns) de Produção: "    //"Ordem de Producao: "			
		For nO := 1 To Len(aOPs)
			@ nLin, 058 Psay aOPs[nO]
			If nO == 1
				@ nLin, 130 Psay STR0119+cStatus //"Status: "			
			EndIf
			//If Len(aOPs) > 1 //.and. nO < Len(aOPs)
				nLin++	
			//EndIf													
		Next		
		//@ 06, 170 Psay STR0119+cStatus //"Status: "
	Endif
	
	If MV_PAR06 == 1 .And. aReturn[5] # 1
		oPr:= ReturnPrtObj()
		MSBAR3("CODE128",2.7,0.8,cOrdSep,oPr,Nil,Nil,Nil,nWidth,nHeigth,.t.,Nil,"B",Nil,Nil,Nil,.f.)
		//nLin := 11
		nLin += 3
	Else
		//nLin := 07
	EndIf		
	
	@ nLin, 000 Psay Replicate("=",160)
	nLin++
	nCol := 000		
	
	@nLin, nCol Psay STR0029 //"Produto"
	nCol += 033			
	@nLin, nCol Psay "Descrição"
	nCol += 038			
	@nLin, nCol Psay STR0065 //"Armazem"
	nCol += 009			
	@nLin, nCol Psay STR0066 //"Endereco"
	nCol += 012			
	@nLin, nCol Psay STR0067 //"Lote"
	nCol += 015			
	@nLin, nCol Psay STR0068 //"SubLote"
	nCol += 010				
	@nLin, nCol Psay STR0070 //"Qtd Original"
	nCol += 015		
	@nLin, nCol Psay STR0071 //"Qtd a Separar"
	nCol += 015			
	@nLin, nCol Psay STR0072 //"Qtd a Embalar"	
	
	@ ++nLin, 000 Psay Replicate("-",160)
	
	//CB8->(DbSetOrder(1))
	CB8->(DbSetOrder(7))
	CB8->(DbSeek(xFilial("CB8")+cOrdSep))
			
	While ! CB8->(EOF()) .And. (CB8->CB8_ORDSEP == cOrdSep)
		
		_cPROD  := CB8->CB8_PROD
		_nQtdOri  := 0
		_nQtdSep  := 0
		_nQtdEmb  := 0
		While _cPROD == CB8->CB8_PROD				
			_cPROD   := CB8->CB8_PROD						
			_cLOCAL  := CB8->CB8_LOCAL			
			_cLCALIZ := CB8->CB8_LCALIZ					
			_cLOTECT := CB8->CB8_LOTECT					
			_cNUMLOT := CB8->CB8_NUMLOT		
			_nQtdOri += CB8->CB8_QTDORI
			_nQtdSep += CB8->CB8_SALDOS
			_nQtdEmb += CB8->CB8_SALDOE			
			CB8->(DbSkip())
		EndDo					
		
		_cDesc   := Alltrim(Posicione("SB1",1,xFilial("SB1") + _cPROD, "B1_DESC"))	
		_aDesc   := fTabDesc(_cDesc,35)
		
		nLin ++
		If nLin > 56 // Salto de Página. Neste caso o formulario tem 55 linhas...
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 06				
			nCol := 000
								
			@nLin, nCol Psay STR0029 //"Produto"
			nCol += 033			
			@nLin, nCol Psay "Descrição"
			nCol += 038			
			@nLin, nCol Psay STR0065 //"Armazem"
			nCol += 009			
			@nLin, nCol Psay STR0066 //"Endereco"
			nCol += 012			
			@nLin, nCol Psay STR0067 //"Lote"
			nCol += 015			
			@nLin, nCol Psay STR0068 //"SubLote"
			nCol += 010				
			@nLin, nCol Psay STR0070 //"Qtd Original"
			nCol += 015		
			@nLin, nCol Psay STR0071 //"Qtd a Separar"
			nCol += 015			
			@nLin, nCol Psay STR0072 //"Qtd a Embalar"
										
			@ ++nLin, 000 Psay Replicate("-",160)
			nLin++
		Endif
		nCol := 000
						
		// 033 + 038 + 009 + 012 + 015 + 010 + 015 + 015
		For nD := 1 To Len(_aDesc)		
			If nD == 1									
				@nLin, nCol Psay _cPROD
				nCol += 033
				@nLin, nCol Psay _aDesc[nD]
				nCol += 038	
				@nLin, nCol Psay _cLOCAL
				nCol += 009	
				@nLin, nCol Psay _cLCALIZ
				nCol += 013
				@nLin, nCol Psay _cLOTECT
				nCol += 015
				@nLin, nCol Psay _cNUMLOT
				nCol += 008		
				@nLin, nCol Psay _nQtdOri Picture "@E 999,999,999.99"
				nCol += 016
				@nLin, nCol Psay _nQtdSep Picture "@E 999,999,999.99"
				nCol += 015	
				@nLin, nCol Psay _nQtdEmb Picture "@E 999,999,999.99"
			Else
				nLin++
				@nLin, 033 Psay _aDesc[nD]
			EndIf					
		Next nD	
		@ ++nLin, 000 Psay Replicate("-",160)		
	EndDo
Return

Static Function fTabDesc(_cDesc,_nTLin)
	Local _aDesc := {}
	Local _nCAtu := _nTLin + 1
		
	aAdd(_aDesc,SubStr(_cDesc,1,_nTLin))	
	While ! Empty(SubStr(_cDesc,_nCAtu))
		aAdd(_aDesc,Alltrim(SubStr(_cDesc,_nCAtu,_nTLin)) )
		_nCAtu += _nTLin
	EndDo
Return _aDesc

// Retorna em um array todas as OPs que geraram a ordem de separaçao
Static Function fRetOps(cOrdSep)

	Local aOPs := {}
	Local aOPsAgl := {}
	Local cQry	 
	Local nR
	Local cAglut := ""
	Local nAlg := 1
	
	cQry := " SELECT CB8_OP "
	cQry += " FROM "+ RetSQLName("CB8") +" "
	cQry += " WHERE D_E_L_E_T_ = '' "
	cQry += " AND CB8_FILIAL = '"+ xFilial("AB8") +"' "
	cQry += " AND CB8_ORDSEP = '"+ cOrdSep +"' "	
	cQry += " GROUP BY CB8_OP "
	cQry += " ORDER BY CB8_OP "
	aOPs := U_Qry2Array(cQry)

	For nR := 1 To Len(aOPs)
		cAglut += Alltrim(aOPs[nR,1])
		If nAlg == 5
			aAdd(aOPsAgl, cAglut)	
			nAlg := 1
			cAglut := ""
		ElseIf nR < Len(aOPs)
			cAglut += ' | '
			nAlg ++	
		EndIf		
	Next nR	
	
	If Empty(aOPsAgl) .Or. ! Empty(cAglut)
		aAdd(aOPsAgl, cAglut)
	EndIf	
	
Return aOPsAgl

Static Function Fim()
	SET DEVICE TO SCREEN
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	MS_FLUSH()
Return


Static Function RetStatus(cStatus)
	Local cDescri:= " "
	
	If Empty(cStatus) .or. cStatus == "0"
		cDescri:= STR0073 //"Nao iniciado"
	ElseIf cStatus == "1"
		cDescri:= STR0074 //"Em separacao"
	ElseIf cStatus == "2"
		cDescri:= STR0075 //"Separacao finalizada"
	ElseIf cStatus == "3"
		cDescri:= STR0076 //"Em processo de embalagem"
	ElseIf cStatus == "4"
		cDescri:= STR0077 //"Embalagem Finalizada"
	ElseIf cStatus == "5"
		cDescri:= STR0078 //"Nota gerada"
	ElseIf cStatus == "6"
		cDescri:= STR0079 //"Nota impressa"
	ElseIf cStatus == "7"
		cDescri:= STR0080 //"Volume impresso"
	ElseIf cStatus == "8"
		cDescri:= STR0081 //"Em processo de embarque"
	ElseIf cStatus == "9"
		cDescri:=  STR0082 //"Finalizado"
	EndIf

Return(cDescri)