#Include "protheus.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB602FAT ³ Autor ³ Felipe S. Raota             ³ Data ³ 18/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório de Cargas.                                              ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno S.  ³15/09/15³                                                          ³±±
±±³          ³ Alteração para buscar informações da transportadora do campo      ³±±
±±³          ³ F2_CARAGTR, selecionado na rotina de montagem de carga.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB602FAT()

Private cPerg := PADR("FB602FAT", Len(SX1->X1_GRUPO), " ")

ValidPerg()

Pergunte(cPerg,.F.)

oReport := ReportDef()
oReport:PrintDialog()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ ReportDef  ³ Autor ³ Felipe S. Raota            ³ Data ³ 04/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Definição do relatório.                                           ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB606FAT                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ReportDef()

Local oSection1 := NIL
Local oSection2 := NIL
Local oSection3 := NIL

oReport := TReport():New("FB602FAT","Relatório de Cargas",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir efetuar a impressão conforme os parametros solicitados.")

oReport:nFontBody := 7
oReport:HideParamPage()
//oReport:SetTotalInLine(.F.)

oSection1 := TRSection():New(oReport,"Carga",/*{"SBG","SB1"}*/)
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle()

oSection1:SetPageBreak(.T.)

TRCell():New(oSection1,"F2_MDTCARG", "SF2", "Data",,          TamSX3("F2_MDTCARG")[1] + 9,     .F.,{|| })
TRCell():New(oSection1,"F2_MHRCARG", "SF2", "Hora",,          TamSX3("F2_MHRCARG")[1] + 100,     .F.,{|| })
TRCell():New(oSection1,"F2_CARGA",   "SF2", "Carga",,         TamSX3("F2_CARGA")[1] + 10,     .F.,{|| })
TRCell():New(oSection1,"A4_NOME",    "SA4", "Transportador",, TamSX3("A4_NOME")[1] + 10,  .F.,{|| })
TRCell():New(oSection1,"A4_CGC",     "SA4", "CNPJ",,          TamSX3("A4_CGC")[1] + 10,       .F.,{|| })
TRCell():New(oSection1,"A4_TEL",     "SA4", "Telefone",,      TamSX3("A4_TEL")[1],   .F.,{|| })

oSection2 := TRSection():New(oSection1,"Clientes",/*{"SBG","SB1"}*/)
oSection2:SetTotalInLine(.F.)

oSection2:SetHeaderBreak(.T.)
oSection2:SetHeaderSection(.T.)

oSection2:SetLineStyle()

TRCell():New(oSection2,"A1_NOME",    "SA1", "Cliente",,       TamSX3("A1_NOME")[1] - 1,  .F.,{|| })
TRCell():New(oSection2,"A1_CGC",     "SA1", "CNPJ",,          TamSX3("A1_CGC")[1],       .F.,{|| })
TRCell():New(oSection2,"A1_END",     "SA1", "Endereço",,      TamSX3("A1_END")[1],       .F.,{|| })
TRCell():New(oSection2,"A1_BAIRRO",  "SA1", "Bairro",,        TamSX3("A1_BAIRRO")[1],    .F.,{|| })
TRCell():New(oSection2,"A1_MUN",     "SA1", "Cidade",,        TamSX3("A1_MUN")[1] + 5,   .F.,{|| })
TRCell():New(oSection2,"DA3_PLACA",     "DA3", "Placa",,        TamSX3("DA3_PLACA")[1],   .F.,{|| })
oSection3 := TRSection():New(oSection2,"Notas Fiscais",/*{"SBG","SB1"}*/)
oSection3:SetTotalInLine(.F.)

oSection3:SetHeaderBreak(.T.)
oSection3:SetHeaderSection(.T.)

TRCell():New(oSection3,"F2_DOC",     "SF2", "Nota",,         TamSX3("F2_DOC")[1],     .F.,{|| })
TRCell():New(oSection3,"F2_SERIE",   "SF2", "Série",,        TamSX3("F2_SERIE")[1],   .F.,{|| })
TRCell():New(oSection3,"A3_NOME",    "SA3", "Vendedor",,     TamSX3("A3_NOME")[1],    .F.,{|| })
TRCell():New(oSection3,"F2_VOLUME1", "SF2", "Volume",,       TamSX3("F2_VOLUME1")[1], .F.,{|| })
TRCell():New(oSection3,"F2_PBRUTO",  "SF2", "Peso Bruto",,   TamSX3("F2_PBRUTO")[1],  .F.,{|| })
TRCell():New(oSection3,"F2_PLIQUI",  "SF2", "Peso Líquido",, TamSX3("F2_PLIQUI")[1],  .F.,{|| })
TRCell():New(oSection3,"F2_FRETE",   "SF2", "Frete",,        TamSX3("F2_FRETE")[1],   .F.,{|| })
TRCell():New(oSection3,"F2_VALBRUT", "SF2", "Valor Bruto",,  TamSX3("F2_VALBRUT")[1], .F.,{|| })

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ PrintReport³ Autor ³ Felipe S. Raota            ³ Data ³ 22/01/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Definição do relatório.                                           ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB604FAT                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function PrintReport(oReport)

Local cQry := ""
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)

Local cCRLF := Chr(13) + Chr(10)

Local cCargaOld := ""
LOcal _cSql := ' '
Local cCli := ""
Local cCliOld := "" 

oBreak := TRBreak():New(oSection1,{ || oSection1:Cell('F2_CARGA'):uPrint },'Total por Carga: ',.F.)

//TRFunction():New(oSection3:Cell('F2_DOC' ),NIL,"COUNT",oBreak,"",/*Picture*/,/*uFormula*/,.F.,.F.)

//TRFunction():New(oSection3:Cell('F2_VOLUME1' ),NIL,"SUM",oBreak,,/*Picture*/,/*uFormula*/,.F.,.F.)
//TRFunction():New(oSection3:Cell('F2_PBRUTO'  ),NIL,"SUM",oBreak,,/*Picture*/,/*uFormula*/,.F.,.F.)
//TRFunction():New(oSection3:Cell('F2_VALBRUT' ),NIL,"SUM",oBreak,,/*Picture*/,/*uFormula*/,.F.,.F.)


oBreak2 := TRBreak():New(oSection2,{ || oSection2:Cell('A1_NOME'):uPrint },'Qtd. Notas:',.F.)

TRFunction():New(oSection3:Cell('F2_DOC' ),NIL,"COUNT",oBreak2,"Qtd. Notas",/*Picture*/,/*uFormula*/,.F.,.T.)

TRFunction():New(oSection3:Cell('F2_VOLUME1' ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.T.)
TRFunction():New(oSection3:Cell('F2_PBRUTO'  ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.T.)
TRFunction():New(oSection3:Cell('F2_PLIQUI'  ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.T.)
TRFunction():New(oSection3:Cell('F2_FRETE'   ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.T.)
TRFunction():New(oSection3:Cell('F2_VALBRUT' ),NIL,"SUM",oBreak2,,/*Picture*/,/*uFormula*/,.F.,.T.)


oSection1:Cell("F2_MDTCARG"   ):SetBlock( {|| TRB->F2_MDTCARG })
oSection1:Cell("F2_MHRCARG"   ):SetBlock( {|| TRB->F2_MHRCARG })
oSection1:Cell("F2_CARGA"   ):SetBlock( {|| TRB->F2_CARGA })
oSection1:Cell("A4_NOME"    ):SetBlock( {|| TRB->F2_TRANSP + " - " + TRB->A4_NOME  })
oSection1:Cell("A4_CGC"     ):SetBlock( {|| TRB->A4_CGC })
oSection1:Cell("A4_TEL"     ):SetBlock( {|| TRB->A4_TEL })

oSection2:Cell("A1_NOME"    ):SetBlock( {|| TRB->F2_CLIENTE + "-" + TRB->F2_LOJA + " " + Alltrim(TRB->A1_NOME) })
oSection2:Cell("A1_CGC"     ):SetBlock( {|| TRB->A1_CGC })
oSection2:Cell("A1_END"     ):SetBlock( {|| TRB->A1_END })
oSection2:Cell("A1_BAIRRO"  ):SetBlock( {|| TRB->A1_BAIRRO })
oSection2:Cell("A1_MUN"     ):SetBlock( {|| Alltrim(TRB->A1_MUN) + " - " + TRB->A1_EST })
oSection2:Cell("DA3_PLACA"     ):SetBlock( {|| Alltrim(TRB->DA3_PLACA) })
oSection2:Cell("A1_CGC"):SetCellBreak()

oSection3:Cell("F2_DOC"     ):SetBlock( {|| TRB->F2_DOC })
oSection3:Cell("F2_SERIE"   ):SetBlock( {|| TRB->F2_SERIE })
oSection3:Cell("A3_NOME"    ):SetBlock( {|| TRB->F2_VEND1 + " - " + TRB->A3_NOME })
oSection3:Cell("F2_VOLUME1" ):SetBlock( {|| TRB->F2_VOLUME1 })
oSection3:Cell("F2_PBRUTO"  ):SetBlock( {|| TRB->F2_PBRUTO })
oSection3:Cell("F2_PLIQUI"  ):SetBlock( {|| TRB->F2_PLIQUI })
oSection3:Cell("F2_FRETE"   ):SetBlock( {|| TRB->F2_FRETE })
oSection3:Cell("F2_VALBRUT" ):SetBlock( {|| TRB->F2_VALBRUT })


_cSql:= "% SF2.F2_FILIAL='"+ xFilial("SF2")+ "'"
If Empty(mv_par01).AND.Empty(mv_par02).AND.Empty(mv_par03).AND.Empty(mv_par04) 
		FWAlertInfo("Não foi informado os parametros ", "Atenção FB602FAT")
_cSql+=" AND SF2.F2_CARGA ='XXXXXXX'"
// Criado regra para impedir de executar consulta sem parametros e evitar de travar o banco 
else

If !Empty(mv_par01) 
_cSql+=" AND SF2.F2_CARGA ='" +mv_par01 +"'"
EndIf
If !Empty(mv_par02) 
_cSql+=" AND SF2.F2_EMISSAO >='" +DTOS( MV_PAR02 ) + "'"
EndIf
If !Empty(mv_par03) 
_cSql+=" AND SF2.F2_EMISSAO <= '" +DTOS( MV_PAR03 ) + "'"
EndIf
If !Empty(mv_par04) 
_cSql+=" AND SF2.F2_VEICUL1 ='" +mv_par04 +"'"
EndIf

EndIf
_cSql+="%"
MakeSqlExpr(oReport:uParam)
oSection1:BeginQuery()

BeginSql Alias "TRB"

	SELECT DISTINCT SF2.F2_CARGA, SF2.F2_MDTCARG, SF2.F2_MHRCARG, SF2.F2_TRANSP, SF2.F2_CARGATR, SA4.A4_NOME, SA4.A4_CGC, SA4.A4_DDD, SA4.A4_TEL,
	       SF2.F2_CLIENTE, SF2.F2_LOJA, SA1.A1_NOME, SA1.A1_CGC, SA1.A1_END, SA1.A1_BAIRRO, SA1.A1_MUN, SA1.A1_EST,
	       SF2.F2_DOC, SF2.F2_SERIE, SF2.F2_VEND1, SA3.A3_NOME, SF2.F2_VOLUME1, SF2.F2_PBRUTO, SF2.F2_PLIQUI, SF2.F2_FRETE,  SF2.F2_VALBRUT , DA3.DA3_PLACA 
	FROM %table:SF2% (NOLOCK) SF2 LEFT JOIN %table:SA4% (NOLOCK) SA4 ON SA4.D_E_L_E_T_ = ' ' AND LEFT(SA4.A4_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA4.A4_COD = SF2.F2_TRANSP 
					     LEFT JOIN %table:SA1% (NOLOCK) SA1 ON SA1.D_E_L_E_T_ = ' ' AND LEFT(SA1.A1_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA
					     LEFT JOIN %table:SA3% (NOLOCK) SA3 ON SA3.D_E_L_E_T_ = ' ' AND LEFT(SA3.A3_FILIAL,2) = LEFT(SF2.F2_FILIAL,2) AND SA3.A3_COD = SF2.F2_VEND1
						 LEFT JOIN %table:DA3% (NOLOCK) DA3 ON DA3.D_E_L_E_T_ = ' ' AND (DA3.DA3_FILIAL) = (SF2.F2_FILIAL) AND DA3.DA3_COD = SF2.F2_VEICUL1

	WHERE SF2.D_E_L_E_T_ = ' ' 
	       AND %Exp:_cSql% 

	ORDER BY SF2.F2_CARGA, SF2.F2_CLIENTE, SF2.F2_LOJA, SF2.F2_DOC, SF2.F2_SERIE

EndSql 

oSection1:EndQuery(/*Array com os parametros do tipo Range*/)

oSection2:SetParentQuery()
oSection3:SetParentQuery()

oSection2:SetParentFilter( { |cParam1| TRB->F2_CARGA == cParam1 },{ || TRB->F2_CARGA })
oSection3:SetParentFilter( { |cParam2| TRB->A1_NOME == cParam2 },{ || TRB->A1_NOME })

// Busca informações da transportadora selecionada na geraçao da carga - Bruno Silva TOTVS RS Serra - 14/09/15
If TRB->F2_CARGATR != ""
	dbSelectArea("SA4")
	dbSetOrder(1)
	If dbSeek( xFilial("SA4") + TRB->F2_CARGATR )
		oSection1:Cell("A4_NOME"    ):SetValue(  Alltrim(TRB->F2_CARGATR) + " - " + Alltrim(SA4->A4_NOME)  )
		oSection1:Cell("A4_CGC"     ):SetValue(  SA4->A4_CGC )
		oSection1:Cell("A4_TEL"     ):SetValue(  SA4->A4_TEL )
	EndIf
EndIf

oSection1:Print()


//Adicionado por Nícolas Chinellato     em    25/06/2015
oReport:Say( (oReport:Row()) + 300 , 1100, "Assinatura do Motorista:____________________________________________________"  )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ValidPerg ³ Autor ³ Claudio H. Ferreira   ³ Data ³04/12/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

Local _aArea  := GetArea()
Local _aRegs  := {}
Local _aHelps := {}
Local _i      := 0
Local _j      := 0

_aRegs := {}
//              GRUPO  ORDEM PERGUNT                       PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID           VAR01       DEF01         DEFSPA1 DEFENG1 CNT01 VAR02 DEF02        DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
AADD (_aRegs, {cPerg, "01", "Carga                    ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",             "mv_par01", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "", ""})
AADD (_aRegs, {cPerg, "02", "Data de                  ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",             "mv_par02", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "", ""})
AADD (_aRegs, {cPerg, "03", "Data até                 ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",             "mv_par03", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "", ""})
AADD (_aRegs, {cPerg, "04", "Veículo                  ?", "",    "",    "mv_ch4", "C", 08, 0,  0,     "G", "",             "mv_par04", "",           "",     "",     "",   "",   "",          "",     "",     "",   "",   "",      "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "DA3", ""})
// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}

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
Do While !Eof() .And. x1_grupo == cPerg
	If Ascan(_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		Reclock("SX1", .F.)
		Dbdelete()
		Msunlock()
	Endif
	Dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len(_aHelps)
	PutSX1Help ("P." + alltrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)
Return

