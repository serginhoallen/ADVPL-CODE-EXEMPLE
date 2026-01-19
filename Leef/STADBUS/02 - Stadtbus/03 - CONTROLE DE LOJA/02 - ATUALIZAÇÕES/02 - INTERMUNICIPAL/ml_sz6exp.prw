#include "rwmake.ch"

User Function ML_SZ6EXP()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_SZ6EXP³ Autor ³    Jeferson Rech      ³ Data ³ Ago/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Arq. TXT p/ Exportacao Mensal p/ o DAER               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Local cCadastro := "Arquivo TXT - Exportacao Mensal DAER"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local lPerg     := .F.

Private cPerg   := Padr("EXYSZ6",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1

AADD(aSays,"       Este Programa Tem Como Objetivo Gerar o Arquivo Texto                ")
AADD(aSays,"       com informacoes das passagens a ser Exportada mensalmente            ")
AADD(aSays,"       para o DAER, cfe parametros selecionados.                            ")

AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := If( lPerg .Or. Pergunte(cPerg,.T.), 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( { |lEnd| GeraTxt() } )
Endif

Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01      ...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo texto                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraTxt()

Local _xFim    := Chr(13)+Chr(10)       // Caracteres para final de linha
Local cLin     := ""
Local _xCODEMP := "340"

// Geracao Arquivo NORMAL
_xCONT   := 0
DbSelectArea("SZ6")
DbSetOrder(1)
DbSeek(xFilial("SZ6")+mv_par01,.T.)
Do While !Eof() .And. SZ6->Z6_FILIAL==xFilial("SZ6") .And. SZ6->Z6_ANOMES <= mv_par01
	IncProc("Processando ... ")
	
	_lMESMO     := .T.
	_DANOMES    := SZ6->Z6_ANOMES
	cWhile1     := "_DANOMES==SZ6->Z6_ANOMES .And. !Eof()"
	
	// E + CODIGO EMPRESA + MES + ANO
	_xARQUIVO   := "E"+_xCODEMP+SUBS(_DANOMES,5,2)+SUBS(_DANOMES,3,2)
	
	cArq := "\DAER\"+_xARQUIVO+".TXT"
	nHdl := fCreate(cArq)
	
	If nHdl==-1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	DbSelectArea("SZ6")
	Do While _lMESMO .And. !Eof() // mesma
		
		// NAO Gera Registros de Isencao
		// Vales p/ a ser considerado NAO Isento (Jeferson - Jun/2008)
		If SZ6->Z6_TPISEN <= "00" .Or. SZ6->Z6_TPISEN == "04"
			
			// Dados
			cLin := ""
			cLin += _xCODEMP                           // Codigo da Empresa
			cLin += Left(SZ6->Z6_ANOMES,4)             // Ano
			cLin += SubStr(SZ6->Z6_ANOMES,5,2)         // Mes
			cLin += Left(SZ6->Z6_LINHA,4)              // Linha
			cLin += "1"                                // Modalidade 1=Comum
			cLin += SZ6->Z6_SENTIDO                    // Sentito 1=Ida, 2=Volta
			cLin += SubStr(SZ6->Z6_HORARIO,1,2)+SubStr(SZ6->Z6_HORARIO,4,2)         // Horario HHMM
			
			// Qtde Passagens da Rodoviaria
			cLin += StrZero(sz6->z6_npsgrod,7,0)       // Quant. de Passagens Rodoviaria
			
			// Qtde Passagens no Percurso
			cLin += StrZero(sz6->z6_npsgper,7,0)       // Quant. de Passagens no Percurso
			
			// Qtde Viagens Normais
			cLin += StrZero(sz6->z6_nvianor,5,0)       // Quant. de Viagens Normais
			
			// Qtde Viagens Reforcos
			cLin += StrZero(sz6->z6_nvianor,3,0)       // Quant. de Viagens Reforco
			
			// Qtde Viagens Expressas
			cLin += StrZero(sz6->z6_nviaexp,3,0)       // Quant. de Viagens Expressas
			
			// Total de Lugares Ofertados
			cLin += StrZero(sz6->z6_nlugofe,6,0)       // Total de Lugares ofertados
			
			// Valor renda manifestada
			_xINTPASA := StrZero(Int((sz6->z6_rendman)),11)
			_xDECPASA := Right(Str((sz6->z6_rendman),17,2),2)
			cLin += _xINTPASA+"."+_xDECPASA            // Valor renda manifestada
			
			// Valor renda NAO manifestada
			_xINTRNAO := StrZero(Int((sz6->z6_rendnao)),09)
			_xDECRNAO := Right(Str((sz6->z6_rendnao),17,2),2)
			cLin += _xINTRNAO+"."+_xDECRNAO            // Valor renda NAO manifestada
			
			// Valor taxa manut. Rodoviária
			_xINTTXMA := StrZero(Int((sz6->z6_txrodov)),07)
			_xDECTXMA := Right(Str((sz6->z6_txrodov),17,2),2)
			cLin += _xINTTXMA+"."+_xDECTXMA            // Valor taxa manut. Rodoviária
			
			// Valor taxa manut. Percurso
			_xINTTXPE := StrZero(Int((sz6->z6_txperc)),07)
			_xDECTXPE := Right(Str((sz6->z6_txperc),17,2),2)
			cLin += _xINTTXPE+"."+_xDECTXPE            // Valor taxa manut. Percurso
			
			// Valor máximo tarifa no mês
			_xINTMAXT := StrZero(Int((sz6->z6_txmax)),07)
			_xDECMAXT := Right(Str((sz6->z6_txmax),17,2),2)
			cLin += _xINTMAXT+"."+_xDECMAXT            // Valor máximo tarifa no mês
			
			cLin += _xFim
			
			fWrite(nHdl,cLin,Len(cLin))
			_xCONT += 1
			
		Endif
		
		DbSelectArea("SZ6")
		DbSkip()
		If &(cWhile1)
			Loop
		Else
			_lMESMO:=.F.
		EndIf
	Enddo
	
	fClose(nHdl)
	
	DbSelectArea("SZ6")
Enddo

If _xCONT > 0
	MsgInfo("Arquivo PASSAGENS NORMAIS: "+cArq+" gerado com sucesso com "+Alltrim(Str(_xCONT))+" Registros.","Atencao !!!")
Else
	MsgInfo("O Sistema nao Encontrou Registros PASSAGENS NORMAIS.","Verifique Parametros !!!")
Endif

// Geracao Arquivo DEFICIENTE
_xCONT   := 0
DbSelectArea("SZ6")
DbSetOrder(1)
DbSeek(xFilial("SZ6")+mv_par01,.T.)
Do While !Eof() .And. SZ6->Z6_FILIAL==xFilial("SZ6") .And. SZ6->Z6_ANOMES <= mv_par01
	IncProc("Processando ... ")
	
	_lMESMO     := .T.
	_DANOMES    := SZ6->Z6_ANOMES
	cWhile1     := "_DANOMES==SZ6->Z6_ANOMES .And. !Eof()"
	
	// N + CODIGO EMPRESA + MES + ANO
	_xARQUIVO   := "N"+_xCODEMP+SUBS(_DANOMES,5,2)+SUBS(_DANOMES,3,2)
	
	cArq := "\DAER\"+_xARQUIVO+".TXT"
	nHdl := fCreate(cArq)
	
	If nHdl==-1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	DbSelectArea("SZ6")
	Do While _lMESMO .And. !Eof() // mesma
		
		// Somente Registros de Isencao
		// Vales p/ a ser considerado NAO Isento (Jeferson - Jun/2008)
		If SZ6->Z6_TPISEN > "00" .And. SZ6->Z6_TPISEN <> "04"
			
			// Dados
			cLin := ""
			cLin += _xCODEMP                           // Codigo da Empresa
			cLin += Left(SZ6->Z6_ANOMES,4)             // Ano
			cLin += SubStr(SZ6->Z6_ANOMES,5,2)         // Mes
			cLin += Left(SZ6->Z6_LINHA,4)              // Linha
			cLin += "1"                                // Modalidade 1=Comum
			cLin += SZ6->Z6_SENTIDO                    // Sentito 1=Ida, 2=Volta
			cLin += SubStr(SZ6->Z6_HORARIO,1,2)+SubStr(SZ6->Z6_HORARIO,4,2)         // Horario HHMM
			
			cLin += Left(SZ6->Z6_TPISEN,2)             // Tipo de Isencao 01, 02, 03, etc
			
			// Qtde Passagens da Rodoviaria
			cLin += StrZero(sz6->z6_npsgrod,7,0)       // Quant. de Passagens Rodoviaria
			
			// Qtde Passagens no Percurso
			cLin += StrZero(sz6->z6_npsgper,7,0)       // Quant. de Passagens no Percurso
			
			// Qtde Viagens Normais
			cLin += StrZero(sz6->z6_nvianor,5,0)       // Quant. de Viagens Normais
			
			// Qtde Viagens Reforcos
			cLin += StrZero(sz6->z6_nvianor,3,0)       // Quant. de Viagens Reforco
			
			// Qtde Viagens Expressas
			cLin += StrZero(sz6->z6_nviaexp,3,0)       // Quant. de Viagens Expressas
			
			// Valor renda manifestada
			_xINTPASA := StrZero(Int((sz6->z6_rendman)),11)
			_xDECPASA := Right(Str((sz6->z6_rendman),17,2),2)
			cLin += _xINTPASA+"."+_xDECPASA            // Valor renda manifestada
			
			// Valor renda NAO manifestada
			_xINTRNAO := StrZero(Int((sz6->z6_rendnao)),09)
			_xDECRNAO := Right(Str((sz6->z6_rendnao),17,2),2)
			cLin += _xINTRNAO+"."+_xDECRNAO            // Valor renda NAO manifestada
			
			// Valor taxa manut. Percurso
			_xINTTXPE := StrZero(Int((sz6->z6_txperc)),07)
			_xDECTXPE := Right(Str((sz6->z6_txperc),17,2),2)
			cLin += _xINTTXPE+"."+_xDECTXPE            // Valor taxa manut. Percurso
			
			// Valor máximo tarifa no mês
			//_xINTMAXT := StrZero(Int((sz6->z6_txmax)),07)
			//_xDECMAXT := Right(Str((sz6->z6_txmax),17,2),2)
			//cLin += _xINTMAXT+"."+_xDECMAXT            // Valor máximo tarifa no mês
			
			cLin += _xFim
			
			fWrite(nHdl,cLin,Len(cLin))
			_xCONT += 1
			
		Endif
		
		DbSelectArea("SZ6")
		DbSkip()
		If &(cWhile1)
			Loop
		Else
			_lMESMO:=.F.
		EndIf
	Enddo
	
	fClose(nHdl)
	
	DbSelectArea("SZ6")
Enddo

If _xCONT > 0
	MsgInfo("Arquivo DEFICIENTES: "+cArq+" gerado com sucesso com "+Alltrim(Str(_xCONT))+" Registros.","Atencao !!!")
Else
	MsgInfo("O Sistema nao Encontrou Registros DEFICIENTES.","Verifique Parametros !!!")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Principal                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SZ6")
RetIndex("SZ6")

Return(nil)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Ano/Mes Referencia ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

DbSelectArea(cAlias)
Return

/*/
Layout DAER (Normal)

Este arquivo: s:\stc\stru_stcbod.txt
------------

Structure for table:             S:\STC\STCBOD.DBF
Number of data records:       2845
Date of last update:          01/13/04
Code Page:                    1252
Field   Field Name  Type     Width Dec Descrição
1   BODEMPE     Numeric      3     Código da Empresa
2   BODANOE     Numeric      4     Ano das Informações
3   BODMESE     Numeric      2     Mes das Informações
4   LINCODE     Numeric      4     Código da Linha
5   T11CODE     Numeric      1     Código da Modalidade
6   BODSENE     Numeric      1     Sentido(1=ida;2=volta)
7   BODHORE     Numeric      4     Horário da Partida
8   BODPASRODE  Numeric      7     Total de Passagens na Rodoviária
9   BODPASPERE  Numeric      7     Total de Passageiros no Percurso
10   BODVIANORE  Numeric      5     Qtd. Viagens Normais
11   BODVIAREFE  Numeric      3     Qtd. Viagens Reforço
12   BODVIAEXPE  Numeric      3     Qtd. Viagens Expressas
13   BODLUGOFEE  Numeric      6     Total de Lugares Ofertados
14   BODRENMANE  Numeric     14   2 Valor renda manifestada
15   BODRENNMAE  Numeric     12   2 Valor renda não manifestada
16   BODTXARODE  Numeric     10   2 Valor taxa manut. Rodoviária
17   BODTXAPERE  Numeric     10   2 Valor taxa manut. Percurso
18   BODTARMESE  Numeric     10   2 Valor máximo tarifa no mês
** Total **                      107

/*/


/*/
Layout DAER (Deficientes)
Este arquivo: s:\stc\stru_stcbodi.txt
------------

Structure for table:            S:\STC\STCBODI.DBF
Number of data records:       8
Date of last update:          12/11/03
Code Page:                    1250
Field   Field Name  Type     Width Dec Descrição
1   BODEMPE     Numeric      3     Código da Empresa
2   BODANOE     Numeric      4     Ano das Informações
3   BODMESE     Numeric      2     Mes das Informações
4   LINCODE     Numeric      4     Código da Linha
5   T11CODE     Numeric      1     Código da Modalidade
6   BODSENE     Numeric      1     Sentido(1=ida;2=volta)
7   BODHORE     Numeric      4     Horário da Partida
8   BODTPISEE   Numeric      2     Tipo de Isenção
9   BODPASRODE  Numeric      7     Total de Passagens deficientes
10   BODPASPERE  Numeric      7     Total de Passageiros Percurso deficientes
11   BODVIANORE  Numeric      5     Qtd. Viagens Normais - Deficientes
12   BODVIAREFE  Numeric      3     Qtd. Viagens Reforço - Deficientte
13   BODVIAEXPE  Numeric      3     Qtd. Viagens Expressas - Deficientes
14   BODRENMANE  Numeric     14   2 Valor renda manifestada - Deficientes
15   BODRENNMAE  Numeric     12   2 Valor renda não manifestada - Deficientes
16   BODTXAPERE  Numeric     10   2 Valor taxa manut. Percurso - Deficientes
** Total **                       83

/*/