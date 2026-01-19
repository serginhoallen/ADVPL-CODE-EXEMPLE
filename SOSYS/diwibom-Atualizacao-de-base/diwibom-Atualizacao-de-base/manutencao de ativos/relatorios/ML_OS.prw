#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO3     ºAutor  ³Microsiga           º Data ³  02/26/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_OS()

Local oReport

Private cPerg   := PADR("MLOSCL",Len(SX1->X1_GRUPO)) //APAGAR DO SX1 PERGUNTAS DO PROGRAMA EV_OSC

//Cria as perguntas
_validPerg()
Pergunte(cPerg, .F.)

If TRepInUse()
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Jose Vergani        º Data ³  02/26/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao principal do relatorio. Seleciona os dados conforme aº±±
±±º          ³selecao do usuario e apresenta na tela conforme o layout    º±±
±±º          ³inicial - pode ser alterado.                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport
Local oSection1, oSection2, oSection3, oSection4, oSection5
Local cTmpAlias := GetNextAlias()

oReport := TReport():New("ML_OS",;
"ORDEM DE SERVICO DE CONSERVADORA",;
"MLOSCL",;
{|oReport| PrintReport(oReport,cTmpAlias)},;
"Este relatorio ira imprimir as ordens de servico conforme os parametros informados pelo usuario.")

oSection1 := TRSection():New(oReport,;
OemToAnsi("ORDEM DE SERVICO "+"DATA: "+DTOC(ddatabase)+SPACE(5)+ "HORA: "+TIME()),;
{"STJ","SA1","ST9", "ST7"})


TRCell():New(oSection1,"T7_NOME"    ,"ST7")
TRCell():New(oSection1,"TJ_CODBEM"  ,"STJ")
TRCell():New(oSection1,"T9_NOME"    ,"ST9")
TRCell():New(oSection1,"A1_NOME"    ,"SA1")
TRCell():New(oSection1,"TJ_CLIENTE" ,"STJ")
TRCell():New(oSection1,"A1_END"     ,"SA1")
TRCell():New(oSection1,"A1_NREDUZ"  ,"SA1")
TRCell():New(oSection1,"A1_BAIRRO"  ,"SA1")
TRCell():New(oSection1,"A1_CEP"     ,"SB1")
TRCell():New(oSection1,"A1_MUN"     ,"SA1")
TRCell():New(oSection1,"A1_EST"     ,"SA1")
TRCell():New(oSection1,"A1_TEL"     ,"SA1")
TRCell():New(oSection1,"A1_TEL1"    ,"SA1")
TRCell():New(oSection1,"A1_VEND"    ,"SA1")

/*
oSection2 := TRSection():New(oReport,;
OemToAnsi("Detalhamento De OS"),;
{"SB1"})

*/
//TRCell():New(oSection2,"B1_COD"   	,/*Tabela*/,RetTitle("B1_COD")		,PesqPict("SB1","B1_COD")		,TamSX3("B1_COD")[1] 	,/*lPixel*/,{|| cProd    },,,"LEFT")
//TRCell():New(oSection2,"B1_DESC"   	,/*Tabela*/,RetTitle("B1_DESC")		,PesqPict("SB1","B1_DESC")		,TamSX3("B1_DESC")[1]	,/*lPixel*/,{|| cDesProd },,,"LEFT")
//TRCell():New(oSection2,"QTDE"   	   ,/*Tabela*/,OemToAnsi("Quant.")     ,PesqPict("SD2","D2_QUANT")	,TamSX3("D2_QUANT")[1]	,/*lPixel*/,{|| nQtde    },,,"LEFT")

/*
oSection3 := TRSection():New(oReport,;
OemToAnsi("Espaco De Informacoes 1"),;
{""})
*/

//TRCell():New(oSection1,"T7_NOME"   	,/*Tabela*/,RetTitle("D2_DOC")		,PesqPict("SD2","D2_DOC")		,TamSX3("D2_DOC")[1]	,/*lPixel*/,{|| cNota })
//TRCell():New(oSection,"TJ_CODBEM"	   ,/*Tabela*/,RetTitle("D2_SERIE")	,PesqPict("SD2","D2_SERIE")		,TamSX3("D2_SERIE")[1]	,/*lPixel*/,{|| cSerie })
//TRCell():New(oSintetico,"NACN1"	   	,/*Tabela*/,RetTitle("D2_QUANT")	,PesqPict("SD2","D2_QUANT")		,TamSX3("D2_QUANT")[1]	,/*lPixel*/,{|| nAcN1 },,,"RIGHT")
//TRCell():New(oSintetico,"NACN2"		   ,/*Tabela*/,STR0039					,PesqPict("SD2","D2_TOTAL")		,TamSX3("D2_TOTAL")[1]	,/*lPixel*/,{|| nAcN2 },,,"RIGHT")
//TRCell():New(oSintetico,"NACN5"		   ,/*Tabela*/,RetTitle("D2_VALIPI")	,PesqPict("SD2","D2_VALIPI")	,TamSX3("D2_VALIPI")[1]	,/*lPixel*/,{|| nAcN5 },,,"RIGHT")
//TRCell():New(oSintetico,"NACN4"	   	,/*Tabela*/,RetTitle("D2_VALICM")	,PesqPict("SD2","D2_VALICM")	,TamSX3("D2_VALICM")[1]	,/*lPixel*/,{|| nAcN4 },,,"RIGHT")
//TRCell():New(oSintetico,"NVLRISS"	   ,/*Tabela*/,RetTitle("D2_VALISS")	,PesqPict("SD2","D2_VALISS")	,TamSX3("D2_VALISS")[1]	,/*lPixel*/,{|| nVlrISS },,,"RIGHT")
//TRCell():New(oSintetico,"NDESPACES"	   ,/*Tabela*/,STR0032					,PesqPict("SD2","D2_TOTAL")		,TamSX3("D2_TOTAL")[1]	,/*lPixel*/,{|| nAcN3+nFretAut },,,"RIGHT")
//TRCell():New(oSintetico,"NACN6"		   ,/*Tabela*/,STR0033					,PesqPict("SD2","D2_TOTAL")		,TamSX3("D2_TOTAL")[1]	,/*lPixel*/,{|| nAcN6 },,,"RIGHT")

/*
oSection4 := TRSection():New(oReport,;
OemToAnsi("Espaco De Informacoes 2"),;
{""})

oSection5 := TRSection():New(oReport,;
OemToAnsi("Rodape"),;
{""})
*/
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport ³ Autor ³ TOTVS              ³ Data ³ 02/26/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Busca os dados do relatorio, atualiza o objeto oSection    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport,cTmpAlias)

Local oSection  := oReport:Section(1)

oSection:BeginQuery()

//Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

TRCell():New(oSection1,"T7_NOME"    ,"ST7")
TRCell():New(oSection1,"TJ_CODBEM"  ,"STJ")
TRCell():New(oSection1,"T9_NOME"    ,"ST9")
TRCell():New(oSection1,"A1_NOME"    ,"SA1")
TRCell():New(oSection1,"TJ_CLIENTE" ,"STJ")
TRCell():New(oSection1,"A1_END"     ,"SA1")
TRCell():New(oSection1,"A1_NREDUZ"  ,"SA1")
TRCell():New(oSection1,"A1_BAIRRO"  ,"SA1")
TRCell():New(oSection1,"A1_CEP"     ,"SB1")
TRCell():New(oSection1,"A1_MUN"     ,"SA1")
TRCell():New(oSection1,"A1_EST"     ,"SA1")
TRCell():New(oSection1,"A1_TEL"     ,"SA1")
TRCell():New(oSection1,"A1_TEL1"    ,"SA1")
TRCell():New(oSection1,"A1_VEND"    ,"SA1")

BeginSql alias cTmpAlias
	SELECT STJ.TJ_ORDEM,
	STJ.TJ_CODBEM,
	STJ.TJ_CLIENTE,
	STJ.TJ_LOJA,
	STJ.TJ_DTORIGI,
	STJ.TJ_OBSERVA,
	ST9.T9_CODIMOB,
	ST9.T9_NOME,
	SA1.A1_NOME,
	SA1.A1_END,
	SA1.A1_NREDUZ,
	SA1.A1_BAIRRO,
	SA1.A1_CEP,
	SA1.A1_MUN,
	SA1.A1_EST,
	SA1.A1_TEL,
	SA1.A1_TEL1,
	SA1.A1_VEND
	FROM %table:STJ% STJ,
	%table:ST9% ST9,
	%table:SA1% SA1
	WHERE STJ.TJ_DTORIGI BETWEEN %Exp:DTOS(mv_par03)% AND %Exp:DTOS(mv_par04)%
	AND STJ.TJ_ORDEM   BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
	AND STJ.TJ_SITUACA = 'L'
	If (mv_par05 == 1) // OS Abertas
		AND STJ.TJ_TERMINO <> 'S' "
	ElseIf mv_par05 == 2 // OS Fechadas
		AND STJ.TJ_TERMINO = 'S'
	EndIf
	AND STJ.TJ_FILIAL  = %xFilial:STJ%
	AND STJ.%notDel%
	AND STJ.TJ_CODBEM  = ST9.T9_CODBEM
	AND ST9.T9_FILIAL  = %xFilial:ST9%
	AND ST9.%notDel%
	AND SA1.A1_COD     = STJ.TJ_CLIENTE
	AND SA1.A1_LOJA    = STJ.TJ_LOJA
	AND SA1_FILIAL     = %xfilial:SA1%
	AND SA1.%notDel%
	ORDER BY STJ.TJ_ORDEM
EndSql

/*
Prepara relatorio para executar a query gerada pelo Embedded SQL passando como
parametro a pergunta ou vetor com perguntas do tipo Range que foram alterados
pela funcao MakeSqlExpr para serem adicionados a query
*/
oSection:EndQuery({mv_par01,mv_par02, mv_par03,mv_par04,mv_par05})

oReport:Section(1):Cell("NACD1"):SetBlock({|| nAcD1 })

oReport:SetMeter((cTmpAlias)->(RecCount()))

While !(cTmpAlias)->(Eof())
	
	If oReport:Cancel()
		Exit
	EndIf
	
	oSection:Init()
	
	oSection:Cell("T7_NOME")    :SetValue(ALLTRIM(fBuscaCpo("ST7",1,xFilial("ST7")+(cTmpAlias)->T9_FABRICA, "T7_NOME")))
	oSection:Cell("TJ_CODBEM")  :SetValue((cTmpAlias)->TJ_CODBEM)
	oSection:Cell("T9_NOME")    :SetValue((cTmpAlias)->T9_NOME)
	oSection:Cell("A1_NOME")    :SetValue((cTmpAlias)->A1_NOME)
	oSection:Cell("TJ_CLIENTE") :SetValue((cTmpAlias)->TJ_CLIENTE)
	oSection:Cell("A1_END")     :SetValue((cTmpAlias)->A1_END)
	oSection:Cell("A1_NREDUZ")  :SetValue((cTmpAlias)->A1_NREDUZ)
	oSection:Cell("A1_BAIRRO")  :SetValue((cTmpAlias)->A1_BAIRRO)
	oSection:Cell("A1_CEP")     :SetValue((cTmpAlias)->A1_CEP)
	oSection:Cell("A1_MUN")     :SetValue((cTmpAlias)->A1_MUN)
	oSection:Cell("A1_EST")     :SetValue((cTmpAlias)->A1_EST)
	oSection:Cell("A1_TEL")     :SetValue((cTmpAlias)->A1_TEL)
	oSection:Cell("A1_TEL1")    :SetValue((cTmpAlias)->A1_TEL1)
	oSection:Cell("A1_VEND")    :SetValue((cTmpAlias)->A1_VEND)
	oSection:Cell("A1_CONTATO") :SetValue((cTmpAlias)->A1_CONTATO)
	
	(cTmpAlias)->(DbSkip())
	
	oSection:Finish()
	
	oReport:SkipLine()
	oReport:IncMeter()
EndDo



Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ TOTVS                ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05   F3      PYME   GRPSXG
AADD(_aRegs,{cPerg, "01", "Ordem de Servico De?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "STJ",   "S",   ""})
AADD(_aRegs,{cPerg, "02", "Ordem de Servico Ate?         ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "STJ",   "S",   ""})
AADD(_aRegs,{cPerg, "03", "Data da OS De?                ", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})
AADD(_aRegs,{cPerg, "04", "Data da OS Ate?               ", "",    "",    "mv_ch4", "D", 08, 0,  1,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})
AADD(_aRegs,{cPerg, "05", "Status da OS?                 ", "",    "",    "mv_ch5", "N", 01, 0,  1,     "C", "",           "mv_par05", "Abertas",          "",                 "",                 "",   "",   "Fechadas",        "",                "",                "",   "",   "Todas", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Inicio de intervalo de codigos de ordens", "de serviço.                             ", "                                        "}})
AADD (_aHelps, {"02", {"Final de intervalo de codigos de ordens ", "de serviço.                             ", "                                        "}})
AADD (_aHelps, {"03", {"Inicio de intervalo de datas de inicio  ", "de ordens de serviço.                   ", "                                        "}})
AADD (_aHelps, {"04", {"Final de intervalo de datas de inicio de", "ordens de serviço.                      ", "                                        "}})
AADD (_aHelps, {"05", {"Status das ordens de serviço: Abertas,  ", "Fechadas e Todas.                       ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return