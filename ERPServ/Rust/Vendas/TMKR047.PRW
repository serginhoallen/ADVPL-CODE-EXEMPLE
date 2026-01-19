#INCLUDE "REPORT.CH"
#INCLUDE "TMKR047.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMKR047     º Autor ³Vendas CRM          º Data ³  13/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Relatorio de historico de INATIVIDADE do operador             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMKR047()

Local cPerg 	:= "TMKR047"
Local oReport	:= Nil
Local oInativ	:= Nil
Local oBreak	:= Nil
Local nTamNome	:= TamSX3("U7_NOME")[1]
Local nTamMotivo:= TamSX3("AGE_DESC")[1]

If !AliasInDic("AGF")
	MsgInfo(STR0001) //"A tabela AGF não consta no dicionário de dados"
	Return Nil
EndIf

//Criacao da pergunta e carga dos valores respondidos anteriomente
CriaSX1(cPerg)
Pergunte(cPerg, .F.)

//Relatorio
DEFINE REPORT oReport NAME "TMKR047" TITLE STR0002 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport, cPerg)} //"Relatorio de Inatividade de Operadores"

//Sessao
DEFINE SECTION oInativ OF oReport TITLE STR0003 TABLES "AGF" BREAK HEADER //"Operadores inativos"

//Celulas
DEFINE CELL NAME "AGF_OPERAD"	OF oInativ ALIAS "AGF"
DEFINE CELL NAME "NOME" OF oInativ TITLE STR0004 SIZE nTamNome  //"Nome"
	oReport:aSection[1]:aCell[2]:bCellBlock   := {|| Posicione("SU7",1,xFilial("SU7")+AGF_OPERAD,"SU7->U7_NOME") }
	oReport:aSection[1]:aCell[2]:cType        := "C"
	oReport:aSection[1]:aCell[2]:cPicture     := PesqPict("SU7", "U7_NOME")
	oReport:aSection[1]:aCell[2]:nHeaderAlign := 1
DEFINE CELL NAME "AGF_DTINI"	OF oInativ ALIAS "AGF"
DEFINE CELL NAME "AGF_HRINI"	OF oInativ ALIAS "AGF"
DEFINE CELL NAME "AGF_DTFIM"	OF oInativ ALIAS "AGF"
DEFINE CELL NAME "AGF_HRFIM"	OF oInativ ALIAS "AGF"
DEFINE CELL NAME "MOTIVO" OF oInativ TITLE STR0005 SIZE nTamMotivo //"Motivo"
	oReport:aSection[1]:aCell[7]:bCellBlock   := {|| Posicione("AGE",1,xFilial("AGE")+AGF_CODIGO,"AGE->AGE_DESC") }
	oReport:aSection[1]:aCell[7]:cType        := "C"
	oReport:aSection[1]:aCell[7]:cPicture     := PesqPict("AGE", "AGE_DESC")
	oReport:aSection[1]:aCell[7]:nHeaderAlign := 1

//Quebra
DEFINE BREAK oBreak OF oInativ WHEN oInativ:Cell("AGF_OPERAD")    

//Totalizador
DEFINE FUNCTION FROM oInativ:Cell("AGF_OPERAD") OF oInativ FUNCTION COUNT TITLE STR0010 NO END SECTION BREAK oBreak //"Períodos de ausência"

//Exibe a tela de configuracao do relatorio
oReport:PrintDialog()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Vendas CRM         º Data ³  05/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Selecao dos itens a serem impressos                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TMKR047                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport, cPerg)

#IFDEF TOP

	Local cAlias := GetNextAlias()
	Local cSQL := ""

	MakeSqlExp(cPerg)

	If !Empty(MV_PAR01)
		cSQL += "AND AGF_DTINI >= '" + DtoS(MV_PAR01) + "' "
	EndIf

	If !Empty(MV_PAR02)
		cSQL += "AND AGF_DTFIM <= '" + DtoS(MV_PAR02) + "' "
	EndIf
	
	If !Empty(MV_PAR03)
		cSQL += "AND AGF_OPERAD >= '" + MV_PAR03 + "' "
	EndIf

	If !Empty(MV_PAR04)
		cSQL += "AND AGF_OPERAD <= '" + MV_PAR04 + "' "
	EndIf

	cSQL := "%"+cSQL+"%"

	BEGIN REPORT QUERY oReport:Section(1)
		BeginSql Alias cAlias
			SELECT AGF_OPERAD,AGF_CODIGO,AGF_DTINI,AGF_HRINI,AGF_DTFIM,AGF_HRFIM
			FROM %Table:AGF% AGF
			WHERE AGF_FILIAL = %xFilial:AGF% AND AGF.%NotDel% %Exp:cSQL%
			ORDER BY AGF_FILIAL, AGF_OPERAD
		EndSql
	END REPORT QUERY oReport:Section(1)

	oReport:Section(1):Print()

#ELSE

	MakeAdvplExpr(cPerg)

	dbSelectArea("AGF")
	dbSetOrder(2)

	oReport:Section(1):SetLineCondition({||	AGF->AGF_DTINI >= MV_PAR01 .AND. AGF->AGF_DTFIM <= MV_PAR02 .AND.;
   											AGF->AGF_OPERAD>= MV_PAR03 .AND. AGF->AGF_OPERAD<= MV_PAR04 })
	oReport:Section(1):Print()

#ENDIF

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   ºAutor  ³Vendas CRM          º Data ³  05/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criacao de perguntas no SX1                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TMKR047                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSX1(cPerg)

PutSx1(cPerg,"01",STR0006,STR0006,STR0006,"mv_ch1","D",08,0,1,"G","","","","","mv_par01","","","","01/01/00","","","","","","","","","","","","",{},{},{}) //"Data Inicial"
PutSx1(cPerg,"02",STR0007,STR0007,STR0007,"mv_ch2","D",08,0,1,"G","","","","","mv_par02","","","","31/12/49","","","","","","","","","","","","",{},{},{}) //"Data Final"
PutSx1(cPerg,"03",STR0008,STR0008,STR0008,"mv_ch3","C",06,0,1,"G","","SU7","","","mv_par03","","","","","","","","","","","","","","","","",{},{},{}) //Do Operador"
PutSx1(cPerg,"04",STR0009,STR0009,STR0009,"mv_ch4","C",06,0,1,"G","","SU7","","","mv_par04","","","","zzzzzz","","","","","","","","","","","","",{},{},{}) //"Ate Operador"

Return Nil