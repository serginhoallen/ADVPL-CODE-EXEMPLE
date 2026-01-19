#INCLUDE "MATR860.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR860   ºAutor  ³Fabricio Cargnin    º Data ³  07/27/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adaptação a necessidade do cliente em relatório padrão      º±±
±±º          ³1- Filtro de tipos de OPs nos parâmetros                    º±±
±±º          ³2- Inclusos totalizadores mensais                           º±±
±±º          ³ATENÇÃO                                                     º±±
±±º          ³ EM FEVEREIRO/2017 FOI MUDADO O MÉTODO DE APONTAMENTO DOS   º±±
±±º          ³ REPROCESSOS E RETRABALHOS                                  º±±
±±º          ³ PARA ESTATISTICAS ANTERIORES A FEVEREIRO/2017 UTIILIZE O   º±±
±±º          ³ RELATORIO VERD860                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATR860   ³ Autor ³Felipe Nunes Toledo    ³ Data ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao Das Ordens de Producao.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VEDR860A()
Local   oReport
Private cQryOP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V")	.And. SIGACUS_V() >= 20050512)
	Aviso(STR0046,STR0047,{"Ok"})	//"Atenção"##"Atualizar SIGACUS.PRW !!!"
	Return
EndIf
If !(FindFunction("SIGACUSA_V")	.And. SIGACUSA_V() >= 20091212)
	Aviso(STR0046,STR0048,{"Ok"})	//"Atenção"##"Atualizar SIGACUSA.PRX !!!"
	Return
EndIf
If !(FindFunction("SIGACUSB_V")	.And. SIGACUSB_V() >= 20091212)
	Aviso(STR0046,STR0049,{"Ok"})	//"Atenção"##"Atualizar SIGACUSB.PRX !!!"
	Return
EndIf
If !(FindFunction("MATXFUNB_V")	.And. MATXFUNB_V() >= 20091212)
	Aviso(STR0046,STR0050,{"Ok"})	//"Atenção"##"Atualizar MATXFUNB.PRX !!!"
	Return
EndIf
If !(FindFunction("MATA330_V")	.And. MATA330_V() >= 20091212)
	Aviso(STR0046,STR0050,{"Ok"})	//"Atenção"##"Atualizar MATA330.PRX !!!"
	Return
EndIf
/*
If FindFunction("TRepInUse") .And. TRepInUse()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= ReportDef()
oReport:PrintDialog()
Else
*/

MATR860R3()

////EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Felipe Nunes Toledo    ³ Data ³23/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATR860			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport
Local oSection1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New("MATR860",OemToAnsi(STR0001),"VEDR860", {|oReport| ReportPrint(oReport)},OemToAnsi(STR0002)+OemToAnsi(STR0003)) //##"O objetivo deste relat¢rio ‚ exibir detalhadamente todas as movimenta-‡”es feitas para cada Ordem de Produ‡„o ,mostrando inclusive os custos."
oReport:SetLandscape() //Define a orientacao de pagina do relatorio como paisagem.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas no SX1 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
///AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas (MTR860)                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // OP inicial                                   ³
//³ mv_par02     // OP final                                     ³
//³ mv_par03     // moeda selecionada ( 1 a 5 )                  ³
//³ mv_par04     // De  Data Movimentacao                        ³
//³ mv_par05     // Ate Data Movimentacao					     ³
//³ mv_par06     // Totaliza Mov.do mat. movimentados pela O.P.  ³
//³ mv_par07     // Qual Custo Imprimir ? ( Medio / Reposicao )  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Secao 1 (oSection1)                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0043,{"SD3","SB1"},/*Ordem*/) //"Ordens de Produção"
oSection1:SetHeaderPage()
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,'D3_CC'    	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_OP'	  	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_CF'   	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_COD'   	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'B1_DESC'  	,'SB1',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_QUANT' 	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_UM'    	,'SD3', STR0054  ,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'Unitario'  	,'SD3', STR0022  ,PesqPict("SD3","D3_CUSTO1",15)	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'Custo'   	,'SD3', STR0023  ,PesqPict("SD3","D3_CUSTO1",17)	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_DOC'   	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'D3_EMISSAO'	,'SD3',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'B1_CUSTD'	,'SB1',/*Titulo*/,/*Picture*/						,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,'TotalSTD'	,'SB1',/*Titulo*/,PesqPict("SB1","B1_CUSTD",17)  	,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint ³ Autor ³Felipe Nunes Toledo  ³ Data ³23/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportPrint devera ser criada para todos  ³±±
±±³          ³os relatorios que poderao ser agendados pelo usuario.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatorio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR860			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1)
Local dDataFec	:= GETMV("MV_ULMES")
Local cOrderBy  := ''
Local cTipo  := ''
Local cCampoCus := ''
Local oBreak, oBreak2
Local oFunction
Local cOpAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_CUSREP - Parametro utilizado para habilitar o calculo do   ³
//³            Custo de Reposicao.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCusRep  := SuperGetMv("MV_CUSREP",.F.,.F.) .And. (FindFunction("MA330AvRep") .And. MA330AvRep())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do titulo do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetTitle(STR0001+" - "+AllTrim(GetMv("MV_SIMB"+Ltrim(Str(mv_par03))))+ " / " + IIf(lCusRep .And. mv_par07==2,STR0051,STR0052) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alerta o usuario que o custo de reposicao esta desativado.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07==2 .And. !lCusRep
	Help(" ",1,"A860CUSRP")
	mv_par07 := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatorio                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	
	
	If mv_par08<>1
		
		If mv_par08==2
			cWhere 	:=	" SC2.C2_TIPOOP = 'N' "
			cWhere	:= "%" + cWhere + "%"
		ElseIf mv_par08==3
			cWhere 	:=	" SC2.C2_TIPOOP = 'R' "
			cWhere	:= "%" + cWhere + "%"
		ElseIf mv_par08==4
			cWhere 	:=	" SC2.C2_TIPOOP = 'T' "
			cWhere	:= "%" + cWhere + "%"
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao SQL                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		oSection1:BeginQuery()
		
		cQryOP    := GetNextAlias()
		
		cOrderBy := "% D3_FILIAL, D3_OP, D3_CHAVE, D3_NUMSEQ, D3_COD  %"
		
		BeginSql Alias cQryOP
			
			SELECT SD3.*,
			SB1.B1_COD, SB1.B1_DESC, SB1.B1_CUSTD
			
			FROM %table:SD3% SD3, %table:SB1% SB1 , %table:SC2% SC2
			
			WHERE SD3.D3_FILIAL   = %xFilial:SD3%	 AND
			SB1.B1_FILIAL   = %xFilial:SB1%	 AND
			SC2.C2_FILIAL   = %xFilial:SC2%	 AND
			SD3.D3_COD      = SB1.B1_COD     	 AND
			SD3.D3_OP    	 >= %Exp:mv_par01%	 AND
			SD3.D3_OP      <= %Exp:mv_par02%	 AND
			SD3.D3_EMISSAO >= %Exp:mv_par04%	 AND
			SD3.D3_EMISSAO <= %Exp:mv_par05%	 AND
			SD3.D3_OP      <> ' '            	 AND
			SD3.D3_OP      = SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN	 AND
			D3_ESTORNO     <> 'S'           	 AND
			SD3.%NotDel%						 AND
			SB1.%NotDel%						 AND
			SC2.%NotDel%						 AND
			%Exp:cWhere%
			
			ORDER BY %Exp:cOrderBy%
			
		EndSql
		
		oSection1:EndQuery()
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao SQL                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		
		MakeSqlExpr(oReport:uParam)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Query do relatorio da secao 1                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		oSection1:BeginQuery()
		
		cQryOP    := GetNextAlias()
		
		cOrderBy := "% D3_FILIAL, D3_OP, D3_CHAVE, D3_NUMSEQ, D3_COD  %"
		
		BeginSql Alias cQryOP
			
			SELECT SD3.*,
			SB1.B1_COD, SB1.B1_DESC, SB1.B1_CUSTD
			
			FROM %table:SD3% SD3, %table:SB1% SB1 , %table:SC2% SC2
			
			WHERE SD3.D3_FILIAL   = %xFilial:SD3%	 AND
			SB1.B1_FILIAL   = %xFilial:SB1%	 AND
			SC2.C2_FILIAL   = %xFilial:SC2%	 AND
			SD3.D3_COD      = SB1.B1_COD     	 AND
			SD3.D3_OP    	 >= %Exp:mv_par01%	 AND
			SD3.D3_OP      <= %Exp:mv_par02%	 AND
			SD3.D3_EMISSAO >= %Exp:mv_par04%	 AND
			SD3.D3_EMISSAO <= %Exp:mv_par05%	 AND
			SD3.D3_OP      <> ' '            	 AND
			SD3.D3_OP      = SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN	 AND
			D3_ESTORNO     <> 'S'           	 AND
			SD3.%NotDel%						 AND
			SB1.%NotDel%						 AND
			SC2.%NotDel%
			
			ORDER BY %Exp:cOrderBy%
			
		EndSql
		
		oSection1:EndQuery()
		
	Endif
	
	/*
	
	MakeSqlExpr(oReport:uParam)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatorio da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oSection1:BeginQuery()
	
	cQryOP    := GetNextAlias()
	
	cOrderBy := "% D3_FILIAL, D3_OP, D3_CHAVE, D3_NUMSEQ, D3_COD  %"
	
	BeginSql Alias cQryOP
	
	SELECT SD3.*,
	SB1.B1_COD, SB1.B1_DESC, SB1.B1_CUSTD
	
	FROM %table:SD3% SD3, %table:SB1% SB1, %table:SC2% SC2
	
	WHERE SD3.D3_FILIAL   = %xFilial:SD3%	 AND
	SB1.B1_FILIAL   = %xFilial:SB1%	 AND
	SC2.C2_FILIAL   = %xFilial:SC2%	 AND
	SD3.D3_COD      = SB1.B1_COD     	 AND
	SD3.D3_OP    	 >= %Exp:mv_par01%	 AND
	SD3.D3_OP      <= %Exp:mv_par02%	 AND
	SD3.D3_EMISSAO >= %Exp:mv_par04%	 AND
	SD3.D3_EMISSAO <= %Exp:mv_par05%	 AND
	SD3.D3_OP      <> ' '            	 AND
	SD3.D3_OP      = SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN	 AND
	D3_ESTORNO     <> 'S'           	 AND
	SD3.%NotDel%						 AND
	SB1.%NotDel%						 AND
	SC2.%NotDel%
	
	ORDER BY %Exp:cOrderBy%
	
	EndSql
	
	oSection1:EndQuery()
	*/
	
#ELSE
	cQryOP := "SD3"
	dbSelectArea(cQryOP)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao ADVPL                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)
	
	cCondicao := "D3_FILIAL == '"+xFilial("SD3")+"' .And. D3_OP >= '"+mv_par01+"'"
	cCondicao += " .And. D3_OP <= '"+mv_par02+"' .And. D3_OP <> ' ' .And. DTOS(D3_EMISSAO) >= '"+DTOS(mv_par04)+"'.And. DTOS(D3_EMISSAO) <= '"+DTOS(mv_par05)+"'"
	cCondicao += " .And. D3_ESTORNO <> 'S' "
	
	oReport:Section(1):SetFilter(cCondicao,"D3_FILIAL+D3_OP+D3_CHAVE+D3_NUMSEQ+D3_COD")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionamento das tabelas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRPosition():New(oSection1,"SB1",1,{|| xFilial("SB1") + (cQryOP)->D3_COD } )
	
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totalizando a OP conforme parametro MV_PAR01                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par06 == 1
	oBreak    := TRBreak():New(oSection1,oSection1:Cell("D3_OP"),NIL,.F.)
	oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",oBreak,NIL,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)<>"PR", oSection1:Cell('D3_QUANT'):GetValue(), 0) },.F.,.F.)
	oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",oBreak,NIL,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)<>"PR", oSection1:Cell('Custo'   ):GetValue(), 0) },.F.,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo a Quebra Por Ordem de Producao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBreak2   := TRBreak():New(oSection1,oSection1:Cell("D3_OP"),"Total OP",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totalizando Por Ordem de Producao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(lCusRep .And. mv_par07==2)
	oFunction := TRFunction():New(oSection1:Cell('B1_CUSTD'),NIL,"MAX",oBreak2,STR0024,/*Picture*/,/*uFormula*/,.F.,.F.) //"Custo Unit STD -----"
	oFunction := TRFunction():New(oSection1:Cell('TotalSTD'),NIL,"SUM",oBreak2,STR0025,/*Picture*/,/*uFormula*/,.F.,.F.) //"Custo Total STD ----"
EndIf
oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",oBreak2,STR0026,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD), oSection1:Cell('D3_QUANT'):GetValue() , 0 ) },.F.,.F.) //"Qtd. Mao de Obra ---"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",oBreak2,STR0027,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD), oSection1:Cell('Custo'):GetValue()    , 0 ) },.F.,.F.) //"Custo Mao de Obra --"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totais Gerais                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0028,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1) # "9", oSection1:Cell('D3_QUANT'):GetValue(), 0) },.F.,.T.) //"QTDE. TOTAL REQUISICOES ------->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0029,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1) # "9", oSection1:Cell('Custo'   ):GetValue(), 0) },.F.,.T.) //"CUSTO TOTAL REQUISICOES ------->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0030,/*Picture*/,{|| If(SubStr(D3_CF,1,2)=="PR",oSection1:Cell('D3_QUANT'):GetValue(),0) },.F.,.T.) //"QTDE. TOTAL PRODUCAO ---------->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0031,/*Picture*/,{|| If(SubStr(D3_CF,1,2)=="PR",oSection1:Cell('Custo'   ):GetValue(),0) },.F.,.T.) //"CUSTO TOTAL PRODUCAO ---------->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0032,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1) # "9", (- oSection1:Cell('D3_QUANT'):GetValue()), 0) },.F.,.T.) //"QTDE. TOTAL DEVOLUCOES  ------->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0033,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1) # "9", (- oSection1:Cell('Custo'   ):GetValue()), 0) },.F.,.T.) //"CUSTO TOTAL DEVOLUCOES  ------->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0034,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1)=="9", oSection1:Cell('D3_QUANT'):GetValue(), 0) },.F.,.T.) //"QTDE. TOTAL REQ PODER 3 ------->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0035,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1)=="9", oSection1:Cell('Custo'   ):GetValue(), 0) },.F.,.T.) //"CUSTO TOTAL REQ PODER 3 ------->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0036,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1)=="9", (- oSection1:Cell('D3_QUANT'):GetValue()), 0) },.F.,.T.) //"QTDE. TOTAL DEV PODER 3 ------->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0037,/*Picture*/,{|| If(!IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1)=="9", (- oSection1:Cell('Custo'   ):GetValue()), 0) },.F.,.T.) //"CUSTO TOTAL DEV PODER 3 ------->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0038,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1) # "9", oSection1:Cell('D3_QUANT'):GetValue(), 0) },.F.,.T.) //"QTDE. TOTAL REQ. MAO DE OBRA -->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0039,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="RE" .And. SubStr(D3_CF,3,1) # "9", oSection1:Cell('Custo'   ):GetValue(), 0) },.F.,.T.) //"CUSTO TOTAL REQ. MAO DE OBRA -->"

oFunction := TRFunction():New(oSection1:Cell('D3_QUANT'),NIL,"SUM",NIL,STR0040,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1) # "9", (- oSection1:Cell('D3_QUANT'):GetValue()), 0) },.F.,.T.) //"QTDE. TOTAL DEV. MAO DE OBRA -->"
oFunction := TRFunction():New(oSection1:Cell('Custo'   ),NIL,"SUM",NIL,STR0041,/*Picture*/,{|| If(IsProdMod((cQryOP)->D3_COD) .And. SubStr((cQryOP)->D3_CF,1,2)=="DE" .And. SubStr(D3_CF,3,1) # "9", (- oSection1:Cell('Custo'   ):GetValue()), 0) },.F.,.T.) //"CUSTO TOTAL DEV. MAO DE OBRA -->"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inibindo celulas, utilizadas apenas para totalizadores³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:Cell('B1_CUSTD'):Hide()
oSection1:Cell('B1_CUSTD'):HideHeader()
oSection1:Cell('TotalSTD'):Hide()
oSection1:Cell('TotalSTD'):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o campo a ser impresso no valor de acordo com a moeda selecionada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case mv_par03 == 1
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "(cQryOP)->D3_CUSRP1"
		Else
			cCampoCus :=   "(cQryOP)->D3_CUSTO1"
		EndIf
	Case mv_par03 == 2
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "(cQryOP)->D3_CUSRP2"
		Else
			cCampoCus :=   "(cQryOP)->D3_CUSTO2"
		EndIf
	Case mv_par03 == 3
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "(cQryOP)->D3_CUSRP3"
		Else
			cCampoCus :=   "(cQryOP)->D3_CUSTO3"
		EndIf
	Case mv_par03 == 4
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "(cQryOP)->D3_CUSRP4"
		Else
			cCampoCus :=   "(cQryOP)->D3_CUSTO4"
		EndIf
	Case mv_par03 == 5
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "(cQryOP)->D3_CUSRP5"
		Else
			cCampoCus :=   "(cQryOP)->D3_CUSTO5"
		EndIf
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatorio                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(SD3->(LastRec()))
oSection1:Init()
dbSelectArea(cQryOP)
While !oReport:Cancel() .And. !(cQryOP)->(Eof())
	cOpAnt := (cQryOP)->D3_OP
	While (cQryOP)->D3_FILIAL+(cQryOP)->D3_OP == xFilial("SD3")+cOpAnt
		oReport:Section(1):Cell('D3_OP'   ):SetValue( (cQryOP)->D3_OP )
		oReport:Section(1):Cell('D3_QUANT'):SetValue( If(SubStr((cQryOP)->D3_CF,1,2)=="DE",( -(cQryOP)->D3_QUANT ),(cQryOP)->D3_QUANT) )
		oReport:Section(1):Cell('Unitario'):SetValue( (&(cCampoCus)/oSection1:Cell('D3_QUANT'):GetValue()) )
		oReport:Section(1):Cell('Custo'   ):SetValue( If(SubStr((cQryOP)->D3_CF,1,2)=="DE",( -&(cCampoCus)),&(cCampoCus)) )
		#IFDEF TOP
			If !(lCusRep .And. mv_par07==2)
				oReport:Section(1):Cell('B1_CUSTD'):SetValue( If(SubStr((cQryOP)->D3_CF,1,2)=="PR", RetFldProd((cQryOP)->B1_COD,"B1_CUSTD",cQryOP) ,0) )
			EndIf
		#ELSE
			dbSelectArea("SB1")
			dbSeek(xFilial("SB1")+(cQryOP)->D3_COD)
			If !(lCusRep .And. mv_par07==2)
				oReport:Section(1):Cell('B1_CUSTD'):SetValue( If(SubStr((cQryOP)->D3_CF,1,2)=="PR",RetFldProd(SB1->B1_COD,"B1_CUSTD"),0) )
			EndIf
			dbSelectArea(cQryOP)
		#ENDIF
		If !(lCusRep .And. mv_par07==2)
			oReport:Section(1):Cell('TotalSTD'):SetValue( If(SubStr((cQryOP)->D3_CF,1,2)=="PR",( oSection1:Cell('B1_CUSTD'):GetValue() * oSection1:Cell('D3_QUANT'):GetValue() ) , 0)  )
		EndIf
		If SubStr((cQryOP)->D3_CF,1,2) == "PR"
			oReport:SkipLine()
		EndIF
		If oReport:Cancel()
			Exit
		EndIf
		oReport:IncMeter()
		oSection1:PrintLine()
		dbSkip()
	EndDo
	If lCusRep .And. mv_par07==2
		oReport:PrintText( cOpAnt+STR0018+DTOC(dDataFec)+") => "+Transform(Posicione("SC2",1,xFilial("SC2")+cOpAnt,"C2_VFIMRP"+Str(MV_PAR03,1)),PesqPict("SC2","C2_VFIM1")) ) //" - Valor final no ultimo fechamento ("
	Else
		oReport:PrintText( cOpAnt+STR0018+DTOC(dDataFec)+") => "+Transform(Posicione("SC2",1,xFilial("SC2")+cOpAnt,"C2_VFIM"+Str(MV_PAR03,1)),PesqPict("SC2","C2_VFIM1")) ) //" - Valor final no ultimo fechamento ("
	EndIf
	oReport:PrintText( STR0042+Posicione("SC2",1,xFilial("SC2")+cOpAnt,"C2_PRODUTO") ) // "Produto : "
EndDo
oSection1:Finish()
(cQryOP)->(DbCloseArea())
Return NIL





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR860  ³ Autor ³ Eveli Morasco         ³ Data ³ 06/03/93   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao Das Ordens de Producao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Pim.³04/12/97³09746A³perg.total.mat.movimentacao p/OP(mv_par06)  ³±±
±±³Rodrigo Sart³24/03/98³08957A³Incl. Impressao das Qtds totais (mv_par06)  ³±±
±±³Rodrigo Sart³24/06/98³XXXXXX³Acerto no tamanho do documento para 12      ³±±
±±³            ³        ³      ³posicoes                                    ³±±
±±³Rodrigo Sart³04/11/98³XXXXXX³ Acerto p/ Bug Ano 2000                     ³±±
±±³Fernando J. ³02/12/98³18752A³A fun‡„o PesqPictQT foi substituida pela    ³±±
±±³            ³        ³      ³PesqPict.                                   ³±±
±±³CesarValadao³31/03/99³XXXXXX³Manutencao na SetPrint()                    ³±±
±±³CesarValadao³20/05/99³XXXXXX³Retirada Condicao Especifica p/ TOP         ³±±
±±³            ³        ³      ³IndRegua() - cCondicao                      ³±±
±±³Patricia Sal³25/11/99³25324A³IndRegua()-cCondicao-Acerto para imprimir so³±±
±±³            ³        ³      ³mente Op's e filtrar por SUBS(D3_CF,2,1)    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MATR860R3()
Local titulo   	:= STR0001	//"Relacao por Ordem de Producao"
Local cDesc1   	:= STR0002	//"O objetivo deste relat¢rio ‚ exibir detalhadamente todas as movimenta-"
Local cDesc2   	:= STR0003	//"‡”es feitas para cada Ordem de Produ‡„o ,mostrando inclusive os custos."
Local cString  	:= "SD3"
Local wnrel		:= "VEDR860A"
Local Tamanho  	:= "G"

PRIVATE aReturn  	:= {STR0004,1,STR0005, 2, 2, 1, "",1 }	//"Zebrado"###"Administracao"
PRIVATE nLastKey	:= 0
PRIVATE cPerg 		:= "VEDR860A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas no SX1 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjusteSX1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V")	.And. SIGACUS_V() >= 20050512)
	Aviso(STR0046,STR0047,{"Ok"})	//"Atenção"##"Atualizar SIGACUS.PRW !!!"
	Return
EndIf
If !(FindFunction("SIGACUSA_V")	.And. SIGACUSA_V() >= 20091212)
	Aviso(STR0046,STR0048,{"Ok"})	//"Atenção"##"Atualizar SIGACUSA.PRX !!!"
	Return
EndIf
If !(FindFunction("SIGACUSB_V")	.And. SIGACUSB_V() >= 20091212)
	Aviso(STR0046,STR0049,{"Ok"})	//"Atenção"##"Atualizar SIGACUSB.PRX !!!"
	Return
EndIf
If !(FindFunction("MATXFUNB_V")	.And. MATXFUNB_V() >= 20091212)
	Aviso(STR0046,STR0050,{"Ok"})	//"Atenção"##"Atualizar MATXFUNB.PRX !!!"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // OP inicial                                   ³
//³ mv_par02     // OP final                                     ³
//³ mv_par03     // moeda selecionada ( 1 a 5 )                  ³
//³ mv_par04     // De  Data Movimentacao                        ³
//³ mv_par05     // Ate Data Movimentacao					     ³
//³ mv_par06     // Totaliza Mov.do mat. movimentados pela O.P.  ³
//³ mv_par07     // Qual Custo Imprimir ? ( Medio / Reposicao )  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,"",.F.,"",,Tamanho)

If nLastKey = 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
EndIf

RptStatus({|lEnd| R860Imp(@lEnd,wnRel,titulo,tamanho)},titulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R860Imp  ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 13.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR860			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R860Imp(lEnd,wnRel,titulo,tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cabec1,cabec2
Local cRodaTxt     := ''
Local cOpAnt       := ''
Local cCampoCus    := ''
Local cCondicao    := ''
Local nomeprog     := "MATR860"

Local nCntImpr     := 0
Local nTipo        := 0
Local nCusto       := 0
Local nTotQuant    := 0
Local nTotCusto    := 0
Local nTotReq      := 0
Local nTotProd     := 0
Local nTotDev      := 0
Local nTotReqTer   := 0
Local nTotDevTer   := 0
Local nTotQuantMod := 0
Local nTotCustoMod := 0
Local nTotReqMod   := 0
Local nTotDevMod   := 0
Local nQuantReq    := 0
Local nQuantProd   := 0
Local nQuantDev    := 0
Local nQuantDevTer := 0
Local nQuantReqTer := 0
Local nQtdReqMod   := 0
Local nQtdDevMod   := 0
Local aColPos      := {}
Local lContinua    := .T.
Local c, i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para controle do cursor de progressao do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nTotRegs := 0 ,nMult := 1 ,nPosAnt := 4 ,nPosAtu := 4 ,nPosCnt := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis locais exclusivas deste programa                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local bBloco := { |nV,nX| Trim(nV)+IIf(Valtype(nX)='C',"",Str(nX,1)) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizada para verificar ultimo fechamento estoque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local dDataFec:= GETMV("MV_ULMES")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o tamanho do codigo do produto                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lNewTamProd := TamSX3("B1_COD")[1] > 15 // Verifica o tamanho do codigo do produto
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_CUSREP - Parametro utilizado para habilitar o calculo do   ³
//³            Custo de Reposicao.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCusRep  := SuperGetMv("MV_CUSREP",.F.,.F.) .And. (FindFunction("MA330AvRep") .And. MA330AvRep())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE li := 80 ,m_pag := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis locais exclusivas deste programa                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cNomArq := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alerta o usuario que o custo de reposicao esta desativado.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07==2 .And. !lCusRep
	Help(" ",1,"A860CUSRP")
	mv_par07 := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona informacoes ao titulo do relatorio                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("NewHead")#"U"
	NewHead += " - "+AllTrim(GetMv("MV_SIMB"+Ltrim(Str(mv_par03))))
Else
	Titulo  += " - "+AllTrim(GetMv("MV_SIMB"+Ltrim(Str(mv_par03)))) + " / " + IIf(lCusRep .And. mv_par07==2,STR0051,STR0052)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos conforme Tamanho Produto                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 := IIf(lNewTamProd,STR0044,STR0006)	//"CENTRO               ORDEM DE    MOV CODIGO DO       DESCRICAO              QUANTIDADE    UM         CUSTO       C U S T O  NUMERO       DATA DE"
cabec2 := IIf(lNewTamProd,STR0045,STR0007)	//"CUSTO                PRODUCAO        PRODUTO                                                      UNITARIO       T O T A L  DOCUMENTO    EMISSAO"
*****											   12345678901234567890 12345612121 123 123456789012345 12345678901234567890 99,999,999.9999 12 99,999,999.99 9999,999,999.99 123456789012 12/12/1234
*****											   0         1         2         3         4         5         6         7         8         9        10        11        12        13
*****											   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o campo a ser impresso no valor de acordo com a moeda selecionada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case mv_par03 == 1
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "QSD3->D3_CUSRP1"
		Else
			cCampoCus :=   "QSD3->D3_CUSTO1"
		EndIf
	Case mv_par03 == 2
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "QSD3->D3_CUSRP2"
		Else
			cCampoCus :=   "QSD3->D3_CUSTO2"
		EndIf
	Case mv_par03 == 3
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "QSD3->D3_CUSRP3"
		Else
			cCampoCus :=   "QSD3->D3_CUSTO3"
		EndIf
	Case mv_par03 == 4
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "QSD3->D3_CUSRP4"
		Else
			cCampoCus :=   "QSD3->D3_CUSTO4"
		EndIf
	Case mv_par03 == 5
		If lCusRep .And. mv_par07==2
			cCampoCus :=   "QSD3->D3_CUSRP5"
		Else
			cCampoCus :=   "QSD3->D3_CUSTO5"
		EndIf
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o nome do arquivo de indice de trabalho             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq := CriaTrab("",.F.)

dbSelectArea("SD3")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o indice de trabalho                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
cCondicao := "D3_FILIAL == '"+xFilial("SD3")+"' .And. D3_OP >= '"+mv_par01+"'"
cCondicao += " .And. D3_OP <= '"+mv_par02+"' .And. D3_OP <> ' ' .And. DTOS(D3_EMISSAO) >= '"+DTOS(mv_par04)+"'.And. DTOS(D3_EMISSAO) <= '"+DTOS(mv_par05)+"'"

IndRegua("SD3",cNomArq,"D3_FILIAL+D3_OP+D3_CHAVE+D3_NUMSEQ+D3_COD",,cCondicao,STR0008)     //"Selecionando Registros..."
dbGoTop()
*/

cQuery:=" SELECT D3_FILIAL, D3_COD, D3_LOCAL, D3_OP, D3_CF,D3_CC,  D3_DOC, D3_UM, D3_EMISSAO, D3_QUANT, D3_CUSTO1, D3_CUSRP1, D3_CUSTO2, D3_CUSRP2, D3_CUSTO3, D3_CUSRP3, D3_CUSTO4, D3_CUSRP4, D3_CUSTO5, D3_CUSRP5 "
cQuery+=" FROM "+RetSqlName("SD3")+" SD3 ,"+RetSqlName("SC2")+" SC2 "
If mv_par08==3
	cQuery+=" ,"+RetSqlTab("SH6")
Endif
cQuery+=" WHERE "
cQuery+="   "+RetSqlFil("SD3")
cQuery+="   AND "+RetSqlFil("SC2")
cQuery+="   AND D3_OP BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery+="   AND D3_EMISSAO BETWEEN '"+DTOS(mv_par04)+"' AND '"+DTOS(mv_par05)+"'"
cQuery+="   AND D3_OP=C2_NUM+C2_ITEM+C2_SEQUEN "
cQuery+="   AND D3_OP<> ' '  "
cQuery+="   AND D3_ESTORNO<> 'S'  "
If mv_par08<>1
	If mv_par08==2
		cQuery+="   AND C2_TIPOOP='N'  "
	ElseIf mv_par08==3
		cQuery+="   AND "+RetSqlFil("SH6")+" AND H6_OP=D3_OP AND H6_QTDPROD=0 AND H6_DTAPONT BETWEEN '"+DTOS(mv_par04)+"' AND '"+DTOS(mv_par05)+"' AND "+RetSqlDel("SH6")+""
		cQuery+="   AND H6_IDENT=D3_IDENT AND H6_OP=D3_OP  AND C2_TIPOOP<>'T' "
	ElseIf mv_par08==4
		cQuery+="   AND C2_TIPOOP='T'  "
	Endif
Endif
cQuery+="   AND "+RetSqlDel("SD3")
cQuery+="   AND "+RetSqlDel("SC2")

If mv_par09==1
	cQuery	 +=" ORDER BY D3_FILIAL, SUBSTRING(D3_EMISSAO,1,6), D3_OP, D3_CHAVE, D3_NUMSEQ , D3_COD   "
	cCondicao:=" SUBSTR(DTOS(QSD3->D3_EMISSAO),1,6)==cDatAtu "
Else
	cQuery	 +="   ORDER BY D3_FILIAL, D3_OP, D3_CHAVE, D3_NUMSEQ , D3_COD   "
	cCondicao:=" .T. "
	
Endif
If Select("QSD3")<>0
	DbSelectArea("QSD3")
	DbCloseArea("QSD3")
Endif

TCQUERY cQuery NEW ALIAS "QSD3"

TCSetField("QSD3","D3_EMISSAO","D",08,0)

nTotReq     :=0
nTotReqTer  :=0
nTotDev     :=0
nTotDevTer  :=0
nTotProd    :=0
nTotReqMod  :=0
nTotDevMod  :=0
nTotReqMo3  :=0
nTotDevMo3  :=0
nQuantReq   :=0
nQuantReqTer:=0
nQuantProd  :=0
nQuantDev   :=0
nQuantDevTer:=0
nQtdReqMod  :=0
nQtdDevMod  :=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aColPos - Define o posicionamento das colunas            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNewTamProd
	aColPos := {000,021,035,039,070,101,117,120,134,151,177,095,128,099,132}
Else
	aColPos := {000,021,035,039,055,086,102,105,119,136,162,080,113,084,117}
EndIf

SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Correr SD3 para ler as REs, DEs e Producoes.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aTotaisMes:={}  //// MesAno, Total Req, Total Dev, TotReqTer, TotDevTer, TotReqMo, TotReqMo3 ,TotDevMo,TotDevMo3

DbSelectArea("QSD3")

While lContinua .And. QSD3->(!Eof())
	
	If lEnd
		@ PROW()+1,001 PSay STR0009	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr SD3 para a mesma OP.                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotQuant    := 0
	nTotCusto    := 0
	nQtdeProd    := 0
	nTotQuantMod := 0
	nTotCustoMod := 0
	
	cOpAnt       := QSD3->D3_OP
	cDatAtu:=SUBSTR(DTOS(QSD3->D3_EMISSAO),1,6)
	
	While QSD3->(!Eof()) .And. QSD3->D3_FILIAL+QSD3->D3_OP == xFilial("SD3")+cOpAnt .and. &(cCondicao)
		
		If lEnd
			@ PROW()+1,001 PSay STR0009	//"CANCELADO PELO OPERADOR"
			lContinua := .F.
			Exit
		EndIf
		
		IncRegua()
		
		If li > 58
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		EndIf
		
		nCusto := &(cCampoCus)
		If !IsProdMod(QSD3->D3_COD)
			nTotQuant += IIf( SubStr(QSD3->D3_CF,1,2) == "RE", QSD3->D3_QUANT, 0 )
			nTotQuant += IIf( SubStr(QSD3->D3_CF,1,2) == "DE", ( -QSD3->D3_QUANT ), 0 )
			If SubStr(QSD3->D3_CF,3,1) # "9"
				nTotCusto += IIf( SubStr(QSD3->D3_CF,1,2) == "RE", nCusto, 0 )
				nTotCusto += IIf( SubStr(QSD3->D3_CF,1,2) == "DE", ( -nCusto ), 0 )
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza‡„o separada para a m„o-de-obra                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotQuantMod += IIf( SubStr(QSD3->D3_CF,1,2) == "RE", QSD3->D3_QUANT, 0 )
			nTotQuantMod += IIf( SubStr(QSD3->D3_CF,1,2) == "DE", ( -QSD3->D3_QUANT ), 0 )
			If SubStr(QSD3->D3_CF,3,1) # "9"
				nTotCustoMod += IIf( SubStr(QSD3->D3_CF,1,2) == "RE", nCusto, 0 )
				nTotCustoMod += IIf( SubStr(QSD3->D3_CF,1,2) == "DE", ( -nCusto ), 0 )
			EndIf
		EndIf
		
		nQtdeProd += IIf( SubStr(QSD3->D3_CF,1,2) == "PR", QSD3->D3_QUANT , 0 )
		nQtdeProd += IIf( SubStr(QSD3->D3_CF,1,2) == "ER", -QSD3->D3_QUANT , 0 )
		
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+QSD3->D3_COD)
		dbSelectArea("QSD3")
		If SubStr(QSD3->D3_CF,1,2) == "PR"
			Li++
		EndIf
		
		@ Li,aColPos[01] PSay QSD3->D3_CC
		@ Li,aColPos[02] PSay QSD3->D3_OP
		@ Li,aColPos[03] PSay QSD3->D3_CF
		@ Li,aColPos[04] PSay QSD3->D3_COD
		@ Li,aColPos[05] PSay SubStr(SB1->B1_DESC,1,30)
		If SubStr(QSD3->D3_CF,1,2) == "DE"
			@ Li,aColPos[06] PSay ( -QSD3->D3_QUANT )			Picture PesqPict("SD3","D3_QUANT" ,15)
			@ Li,aColPos[07] PSay QSD3->D3_UM
			@ Li,aColPos[08] PSay ( nCusto/QSD3->D3_QUANT )	Picture PesqPict("SD3","D3_CUSTO1",13)
			@ Li,aColPos[09] PSay ( -nCusto )			Picture PesqPict("SD3","D3_CUSTO1",15)
		Else
			@ Li,aColPos[06] PSay QSD3->D3_QUANT				Picture PesqPict("SD3","D3_QUANT" ,15)
			@ Li,aColPos[07] PSay QSD3->D3_UM
			@ Li,aColPos[08] PSay ( nCusto/QSD3->D3_QUANT )	Picture PesqPict("SD3","D3_CUSTO1",13)
			@ Li,aColPos[09] PSay nCusto				Picture PesqPict("SD3","D3_CUSTO1",15)
		EndIf
		@ Li,aColPos[10] PSay Substr(QSD3->D3_DOC,1,20)		Picture PesqPict("SD3","D3_DOC"	  ,12)
		@ Li,aColPos[11] PSay QSD3->D3_EMISSAO
		Li++
		nPos:=0
		If !IsProdMod(QSD3->D3_COD)
			If SubStr(QSD3->D3_CF,1,2) == "RE"
				If SubStr(QSD3->D3_CF,3,1) # "9"
					nTotReq		+= nCusto
					nQuantReq	+= QSD3->D3_QUANT
					nPos:=2
				Else
					nTotReqTer	+= nCusto
					nQuantReqTer+= QSD3->D3_QUANT
					nPos:=4
				EndIf
			Elseif SubStr(QSD3->D3_CF,1,2) == "DE"
				If SubStr(QSD3->D3_CF,3,1) # "9"
					nTotDev		+= nCusto
					nQuantDev	+= QSD3->D3_QUANT
					nPos:=3
				Else
					nTotDevTer	+= nCusto
					nQuantDevTer+= QSD3->D3_QUANT
					nPos:=5
				EndIf
			Endif
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza‡„o separada para a m„o-de-obra                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SubStr(QSD3->D3_CF,1,2) == "RE"
				If SubStr(QSD3->D3_CF,3,1) # "9"
					nTotReqMod	+= nCusto
					nPos:=6
				Else
					nTotReqMo3	+= nCusto
					nPos:=7
				EndIf
				nQtdReqMod	+= QSD3->D3_QUANT
			Elseif SubStr(QSD3->D3_CF,1,2) == "DE"
				If SubStr(QSD3->D3_CF,3,1) # "9"
					nTotDevMod	+= nCusto
					nPos:=8
				Else
					nTotDevMo3	+= nCusto
					nPos:=9
				EndIf
				nQtdDevMod	+= QSD3->D3_QUANT
			Endif
		EndIf
		
		If SubStr(QSD3->D3_CF,1,2) == "PR"
			nTotProd		+= nCusto
			nQuantProd	+= QSD3->D3_QUANT
			nPos:=10
		EndIf
		
		fTotArray(nPos,SUBS(DTOS(QSD3->D3_EMISSAO),1,6),nCusto)
		
		QSD3->(dbSkip())
		
	End
	
	Li++
	
	If (nTotQuant+nTotQuantMod) != 0
		@ Li,000 PSay STR0010 + cOpAnt	//"TOTAL  "
		If !(lCusRep .And. mv_par07==2)
			@ Li,021 PSay STR0011			//"Custo STD : "
			@ Li,035 PSay RetFldProd(SB1->B1_COD,"B1_CUSTD") Picture PesqPict("SB1","B1_CUSTD",12)
			@ Li,047 PSay "/"
			@ Li,051 PSay ( RetFldProd(SB1->B1_COD,"B1_CUSTD") * nQtdeProd ) Picture PesqPict("SB1","B1_CUSTD",17)
		EndIf
		If mv_par06 == 1
			@ Li,aColPos[14] PSay nTotQuant	Picture PesqPict("SD3","D3_QUANT" ,17)
		Endif
		@ Li,aColPos[15] 	 PSay nTotCusto Picture PesqPict("SD3","D3_CUSTO1",17)
		Li++
		If nTotQuantMod <> 0 .Or. nTotCustoMod <> 0
			@ Li,000  PSay STR0012	//"       MAO DE OBRA:"
			@ Li,aColPos[14] PSay nTotQuantMod Picture PesqPict("SD3","D3_QUANT" ,17)
			@ Li,aColPos[15] PSay nTotCustoMod Picture PesqPict("SD3","D3_CUSTO1",17)
			Li++
		Endif
	EndIf
	
	SC2->(DBSetOrder(1))
	If SC2->(dbSeek(xFilial("SC2")+cOPAnt))
		@ li,000 PSay cOpAnt+STR0018+DTOC(dDataFec)+")" //" - Valor final no ultimo fechamento ("
		If lCusRep .And. mv_par07==2
			@ li,aColPos[15] PSay &(Eval(bBloco,"SC2->C2_VFIMRP",mv_par03)) Picture PesqPict("SD3","D3_CUSTO1",17)
		Else
			@ li,aColPos[15] PSay &(Eval(bBloco,"SC2->C2_VFIM",mv_par03)) Picture PesqPict("SD3","D3_CUSTO1",17)
		EndIf
		li++
		@ li,000 PSay STR0019+" "+SC2->C2_PRODUTO
		li++
	EndIf
	
	@ Li,000 PSay Replicate("-",220)             '
	Li += 2
	
	If mv_par09==1 .and. !(&cCondicao)
		
		@ Li, 001 pSay "TOTALIZADORES"
		Li++
		@ Li, 001 pSay "MES/ANO"+Padl("REQUISICOES",15)+Padl("DEVOLUCOES",15)+Padl("REQ. 3os",15)+Padl("DEV. 3os",15)+Padl("REQ.MOD",15)+Padl("DEV.MOD",15)+Padl("REQ.MOD 3",15)+Padl("DEV.MOD 3",15)+Padl("PRODUCOES",15)
		Li++
		i:=len(aTotaisMes)
		@ Li, 001 pSay Subs(aTotaisMes[i][1],5,2)+"/"+Subs(aTotaisMes[i][1],1,4)
		@ Li, 011 pSay Transf(aTotaisMes[i][2],"@E 9,999,999.99")
		@ Li, 026 pSay Transf(aTotaisMes[i][3],"@E 9,999,999.99")
		@ Li, 041 pSay Transf(aTotaisMes[i][4],"@E 9,999,999.99")
		@ Li, 056 pSay Transf(aTotaisMes[i][5],"@E 9,999,999.99")
		@ Li, 071 pSay Transf(aTotaisMes[i][6],"@E 9,999,999.99")
		@ Li, 086 pSay Transf(aTotaisMes[i][7],"@E 9,999,999.99")
		@ Li, 101 pSay Transf(aTotaisMes[i][8],"@E 9,999,999.99")
		@ Li, 116 pSay Transf(aTotaisMes[i][9],"@E 9,999,999.99")
		@ Li, 131 pSay Transf(aTotaisMes[i][10],"@E 9,999,999.99")
		
	Endif
EndDo

If li != 80
	
	
	Li++
	
	@ Li,000 PSay STR0013	//"TOTAL REQUISICOES ---->"
	If mv_par06 == 1
		@ Li,aColPos[12] PSay nQuantReq		Picture PesqPict("SD3","D3_QUANT" ,21)
	EndIf
	@ Li,aColPos[13] 	 PSay nTotReq		Picture PesqPict("SD3","D3_CUSTO1",21)
	Li++
	If li > 58
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	@ Li,000 PSay STR0014	//"TOTAL PRODUCAO    ---->"
	If mv_par06 == 1
		@ Li,aColPos[12] PSay nQuantProd	Picture PesqPict("SD3","D3_QUANT" ,21)
	EndIf
	@ Li,aColPos[13] 	 PSay nTotProd		Picture PesqPict("SD3","D3_CUSTO1",21)
	Li++
	@ Li,000 PSay STR0015	//"TOTAL DEVOLUCOES  ---->"
	If mv_par06 == 1
		@ Li,aColPos[12] PSay nQuantDev		Picture PesqPict("SD3","D3_QUANT" ,21)
	EndIf
	@ Li,aColPos[13] 	 PSay nTotDev		Picture PesqPict("SD3","D3_CUSTO1",21)
	Li++
	If li > 57
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	@ Li,000 PSay STR0020	// "TOTAL REQ PODER 3 ---->"
	If mv_par06 == 1
		@ Li,aColPos[12] PSay nQuantReqTer	Picture PesqPict("SD3","D3_QUANT" ,21)
	EndIf
	@ Li,aColPos[13] 	 PSay nTotReqTer	Picture PesqPict("SD3","D3_CUSTO1",21)
	Li++
	If li > 57
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	@ Li,000 PSay STR0021	//"TOTAL DEV PODER 3 ---->"
	If mv_par06 == 1
		@ Li,aColPos[12] PSay nQuantDevTer	Picture PesqPict("SD3","D3_QUANT" ,21)
	EndIf
	@ Li,aColPos[13] 	 PSay nTotDevTer	Picture PesqPict("SD3","D3_CUSTO1",21)
	Li++
	If li > 57
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	If nTotReqMod <> 0
		@ Li,000 PSay STR0016	//"TOTAL REQUISICOES MAO DE OBRA ---->"
		If mv_par06 == 1
			@ Li,aColPos[12] PSay nQtdReqMod	Picture PesqPict("SD3","D3_QUANT" ,21)
		EndIf
		@ Li,aColPos[13] 	 PSay nTotReqMod   	Picture PesqPict("SD3","D3_CUSTO1",21)
		Li++
	EndIf
	If nTotDevMod <> 0
		@ Li,000 PSay STR0017	//"TOTAL DEVOLUCOES  MAO DE OBRA ---->"
		If mv_par06 == 1
			@ Li,aColPos[12] PSay nQtdDevMod	Picture PesqPict("SD3","D3_QUANT" ,17)
		EndIf
		@ Li,aColPos[13] 	 PSay nTotDevMod   	Picture PesqPict("SD3","D3_CUSTO1",17)
		Li++
	Endif
	
	aSort(aTotaisMes,,,{|x,y| x[1] < y[1]})
	
	If len(aTotaisMes)>0
		Li++
		@ Li, 001 pSay "TOTALIZADORES"
		Li++
		@ Li, 001 pSay "MES/ANO"+Padl("REQUISICOES",15)+Padl("DEVOLUCOES",15)+Padl("REQ. 3os",15)+Padl("DEV. 3os",15)+Padl("REQ.MOD",15)+Padl("DEV.MOD",15)+Padl("REQ.MOD 3",15)+Padl("DEV.MOD 3",15)+Padl("PRODUCOES",15)
		Li++
	Endif
	
	aTotalGeral:={"", 0,0,0,0,0,0,0,0,0,0,0}
	For i:=1 to len(aTotaisMes)
		@ Li, 001 pSay Subs(aTotaisMes[i][1],5,2)+"/"+Subs(aTotaisMes[i][1],1,4)
		@ Li, 011 pSay Transf(aTotaisMes[i][2],"@E 9,999,999.99")
		@ Li, 026 pSay Transf(aTotaisMes[i][3],"@E 9,999,999.99")
		@ Li, 041 pSay Transf(aTotaisMes[i][4],"@E 9,999,999.99")
		@ Li, 056 pSay Transf(aTotaisMes[i][5],"@E 9,999,999.99")
		@ Li, 071 pSay Transf(aTotaisMes[i][6],"@E 9,999,999.99")
		@ Li, 086 pSay Transf(aTotaisMes[i][7],"@E 9,999,999.99")
		@ Li, 101 pSay Transf(aTotaisMes[i][8],"@E 9,999,999.99")
		@ Li, 116 pSay Transf(aTotaisMes[i][9],"@E 9,999,999.99")
		@ Li, 131 pSay Transf(aTotaisMes[i][10],"@E 9,999,999.99")
		For c:=2 to len(aTotaisMes[i])
			aTotalGeral[c]+=aTotaisMes[i][c]
		Next c
		Li++
	Next i
	
	If len(aTotaisMes)>0
		Li++
		
		@ Li, 001 pSay "T.GERAL"
		@ Li, 011 pSay Transf(aTotalGeral[2],"@E 9,999,999.99")
		@ Li, 026 pSay Transf(aTotalGeral[3],"@E 9,999,999.99")
		@ Li, 041 pSay Transf(aTotalGeral[4],"@E 9,999,999.99")
		@ Li, 056 pSay Transf(aTotalGeral[5],"@E 9,999,999.99")
		@ Li, 071 pSay Transf(aTotalGeral[6],"@E 9,999,999.99")
		@ Li, 086 pSay Transf(aTotalGeral[7],"@E 9,999,999.99")
		@ Li, 101 pSay Transf(aTotalGeral[8],"@E 9,999,999.99")
		@ Li, 116 pSay Transf(aTotalGeral[9],"@E 9,999,999.99")
		@ Li, 131 pSay Transf(aTotalGeral[10],"@E 9,999,999.99")
		
	Endif
	
	Roda(nCntImpr,cRodaTxt,Tamanho)
EndIf

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR860   ºAutor  ³Fabricio Cargnin    º Data ³  07/27/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Abastece array com totalizadores                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function fTotArray(nPos,cAnoMes,nCusto)
**********************************************
/*
1- MesAno,
2- Total Req,
3- Total Dev,
4- TotReqTer,
5- TotDevTer,
6- TotReqMo,
7- TotReqMo3 ,
8- TotDevMo,
9- TotDevMo3
10-Producoes
11- TotGeral

*/

nLinha:=aScan(aTotaisMes,{|x| x[1] == cAnoMes})

If nLinha==0
	aadd(aTotaisMes,{"",0,0,0,0,0,0,0,0,0,0})
	aTotaisMes[len(aTotaisMes),nPos]+=nCusto
	aTotaisMes[len(aTotaisMes),1]:=cAnoMes
	aTotaisMes[len(aTotaisMes),len(aTotaisMes[1])]+=nCusto
Else
	aTotaisMes[nLinha,nPos]+=nCusto
	aTotaisMes[nLinha,len(aTotaisMes[1])]+=nCusto
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR860   ºAutor  ³Microsiga           º Data ³  07/28/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function AjusteSX1(cPerg)
******************************

PutSx1(cPerg,"01","OP de        ","","","mv_ch1","C",11,0,0,"G","","SC2","","","mv_par01","","","","","","","","","","","","","","","","",{"OP inicial"},{""},{""})
PutSx1(cPerg,"02","OP ate       ","","","mv_ch2","C",11,0,0,"G","","SC2","","","mv_par02","","","","","","","","","","","","","","","","",{"OP final "},{""},{""})
PutSx1(cPerg,"03","Qual Moeda   ","","","mv_ch3","N",01  ,0,0,"C","","","","","mv_par03","Moeda 1","","","","Moeda 2","","","Moeda 3","","","Moeda 4","","","Moeda 5","","",{""},{""},{""})
PutSx1(cPerg,"04","Data de      ","","","mv_ch4","D",8,0,0,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",{"OP inicial"},{""},{""})
PutSx1(cPerg,"05","Data ate     ","","","mv_ch5","D",8,0,0,"G","","","","","mv_par05","","","","","","","","","","","","","","","","",{"OP final "},{""},{""})
PutSx1(cPerg,"06","Total por OP?","","","mv_ch6","N",1  ,0,0,"C","","","","","mv_par06","Sim","","","","Nao","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"07","Qual Custo Imprimir?","","","mv_ch7","N",1  ,0,0,"C","","","","","mv_par07","Médio","","","","Reposição","","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"08","Tipo de OP ","","","mv_ch8","N",1  ,0,0,"C","","","","","mv_par08","Todas","","","","Normais","","","Reprocesso","","","Retrabalho","","","","","",{""},{""},{""})
PutSx1(cPerg,"09","Ordem do Relatorio?","","","mv_ch9","N",1  ,0,0,"C","","","","","mv_par09","Por Data","","","","Por OP","","","","","","","","","","","",{""},{""},{""})

Return


