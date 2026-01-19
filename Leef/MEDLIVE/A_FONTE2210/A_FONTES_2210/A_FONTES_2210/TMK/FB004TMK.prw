//{IX} ================================================================================
//{IX} 000019 = User Function FB004TMK()
//{IX} 000048 = Static Function ReportDef()
//{IX} 000077 = Static Function PrintReport(oReport)
//{IX} 000196 = Static Function VALIDPERG( cPerg )
//{IX} ================================================================================
#Include "TopConn.ch"
#Include 'Protheus.ch'
///*{Protheus.doc} FB004TMK
//(Relatório de vendas de produtos na promoção)
//@author Tiago Spadetto
//@since 05/07/2016
//@version 1.0
//@return ${nill}, ${nill}
//@example
//(examples)
//@see (links_or_references)
//*/
User Function FB004TMK()
   Private cPerg := PADR( "FB004TMK", Len( SX1->X1_GRUPO ), "" )
   ValidPerg( cPerg )
   Pergunte(cPerg, .F.)
   MV_PAR01:= ''
   MV_PAR02:= ''
   MV_PAR03:= ''
   MV_PAR04:= ''
   MV_PAR05:= ''
   MV_PAR06:= ''
   MV_PAR07:= ''
   MV_PAR08:= ''
   MV_PAR09:= ''
   MV_PAR10:= ''
   MV_PAR11:= ''
   MV_PAR12:= ''
   oReport := ReportDef()
   oReport:PrintDialog()
Return
///*{Protheus.doc} ReportDef
//()
//@author Tiago Spadetto dos Santos
//@since 05/07/2016
//@version 1.0
//@return ${oReport}, ${objeto da classe Treport}
//@example
//(examples)
//@see (links_or_references)
//*/
Static Function ReportDef()
   Local oReport
   Local oSection1 := NIL
   oReport := TReport():New("FB004TMK","RELATÓRIO DE PROMOÇÕES ",cPerg,{|oReport| PrintReport(oReport)},"Este relatorio ira efetuar a impressão conforme os parametros solicitados.")
   oReport:nFontBody := 7
   oReport:HideParamPage()
   oSection1 := TRSection():New(oReport,"PROMO",)
   oSection1:SetTotalInLine(.T.)
   oSection1:SetHeaderPage()
   oSection1:lAutoSize := .T.
   TRCell():New( oSection1, "D2_COD"    ,'SD2', "Codigo"    , ,06,.F.,{|| })
   TRCell():New( oSection1, "B1_DESC"   ,'SB1', "Produto"    , ,55,.F.,{|| })
   TRCell():New( oSection1, "D2_QUANT"  ,'SD2', "Qtd"     , ,15,.F.,{|| })
   TRCell():New( oSection1, "D2_PRCVEN" ,'SD2', "Vlr Unit"    , ,15,.F.,{|| })
   TRCell():New( oSection1, "D2_TOTAL"  ,'SD2', "Vlr Total"   , ,16,.F.,{|| })
   TRCell():New( oSection1, "D2_DOC"  ,'SD2', "Nota"     , ,16,.F.,{|| })
   TRCell():New( oSection1, "D2_EMISSAO",'SD2', "Emissão"    , ,16,.F.,{|| })
   TRCell():New( oSection1, "B1_MCODF"  ,'SB1', "Fabricante"   , ,60,.F.,{|| })
   TRCell():New( oSection1, "F2_VEND1"  ,'SF2', "Vendedor"    , ,10,.F.,{|| })
   TRCell():New( oSection1, "ZI_CODIGO" ,'SF2', "Promo"      , ,15,.F.,{|| })
Return(oReport)
///*{Protheus.doc} PrintReport
//(Função responsável por fazer o tratamento das informações que vão ser impressas)
//@author Tiago Spadetto
//@since 12/07/2016
//@version 1.0
//@param oReport, objeto, (Descrição do parâmetro)
//@return ${nilo}, ${nulo}
//*/
Static Function PrintReport(oReport)
   Local cQuery := ""
   Local oSection1 := oReport:Section(1)
   Local oSegmen := oReport:Section(1):Section(1)
   If !empty(MV_PAR12)
      Do CASE
         CASE MV_PAR12 == 4
            oBreak := TRBreak():New(oSection1,oSection1:Cell("F2_VEND1"),"Total Por Vendedor:")
         CASE MV_PAR12 == 2
            oBreak := TRBreak():New(oSection1,oSection1:Cell("D2_COD"),"Total Por Produto:")
         CASE MV_PAR12 == 1
            oBreak := TRBreak():New(oSection1,oSection1:Cell("B1_MCODF"),"Total Por Fabricante:")
         CASE MV_PAR12 == 5
            oBreak := TRBreak():New(oSection1,oSection1:Cell("D2_EMISSAO"),"Total Por Emissão:")
         CASE MV_PAR12 == 3
            oBreak := TRBreak():New(oSection1,oSection1:Cell('ZI_CODIGO'),"Total Por Promoção:",.F.)
      END CASE
      TRFunction():New(oSection1:Cell('D2_TOTAL' ),NIL,"SUM",oBreak,,/*Picture*/,/*uFormula*/,.F.,.F.,.F.,oSection1)
   EndIf
   cQuery := " SELECT " + CRLF
   cQuery += "  SD2.D2_COD , "+ CRLF
   cQuery += "  SB1.B1_DESC,"+ CRLF
   cQuery += "  SD2.D2_QUANT,"+ CRLF
   cQuery += "  SD2.D2_PRCVEN,"+ CRLF
   cQuery += "  SD2.D2_TOTAL,"+ CRLF
   cQuery += "  SD2.D2_DOC,"  + CRLF
   cQuery += "  SD2.D2_SERIE,"+ CRLF
   cQuery += "  SD2.D2_EMISSAO,"+ CRLF
   cQuery += "  SB1.B1_MCODF,"+ CRLF
   cQuery += "  SB1.B1_LOJFAB,"+ CRLF
   cQuery += "  SB1.B1_MFABR,"+ CRLF
   cQuery += "  SZI.ZI_CODIGO,"+ CRLF
   cQuery += "  SF2.F2_VEND1,"+ CRLF
   cQuery += "  SD2.D2_CLIENTE,"+ CRLF
   cQuery += "  SZJ.ZJ_PROMO"+ CRLF
   cQuery +="FROM " + RetSQLName("SD2") +" SD2" + CRLF
   cQuery +=" INNER JOIN " + RetSQLName("SB1")+ " SB1" + CRLF
   cQuery +="  ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
   cQuery +="   AND SD2.D2_COD = SB1.B1_COD" + CRLF
   cQuery +=" INNER JOIN "+ RetSQLName("SZJ") +" SZJ" + CRLF
   cQuery +="  ON SZJ.ZJ_FILIAL = '" + xFilial( "SZJ") +"'" + CRLF
   cQuery +="  AND SD2.D2_COD = SZJ.ZJ_PRODUTO" + CRLF
   cQuery +=" INNER JOIN "+ RetSQLName("SZI")+ " SZI" + CRLF
   cQuery +="  ON SZI.ZI_FILIAL = '"+ xFilial("SZI")+"'" + CRLF
   cQuery +="  AND  SZJ.ZJ_PROMO = SZI.ZI_CODIGO" + CRLF
   cQuery +=" INNER JOIN " + RetSQLName("SF2") +" SF2" + CRLF
   cQuery +="  ON SF2.F2_FILIAL = '"+ xFilial("SF2")+ "'" + CRLF
   cQuery +="  AND SD2.D2_SERIE = SF2.F2_SERIE" + CRLF
   cQuery +="  AND SD2.D2_DOC = SF2.F2_DOC" + CRLF
   cQuery +="  INNER JOIN  " + RetSQLName( "SC5" ) + "  SC5 " + CRLF
   cQuery +="      ON SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
   cQuery +="  AND SD2.D2_PEDIDO = SC5.C5_NUM" + CRLF
   cQuery +="WHERE SD2.D_E_L_E_T_= '"+"' "+ CRLF
   cQuery +=" AND SD2.D2_FILIAL = '"+ xFilial( "SD2" )+"'" + CRLF
   cQuery +=" AND SB1.D_E_L_E_T_ = ''"+ CRLF
   cQuery +=" AND SF2.D_E_L_E_T_ = ''"+ CRLF
   cQuery +=" AND SC5.D_E_L_E_T_ = ''"+ CRLF
   If !empty(MV_PAR03)
      cQuery +=" AND SD2.D2_COD >= '"+ MV_PAR03 +"'"+ CRLF
      cQuery +=" AND SD2.D2_COD <= '"+ MV_PAR04 +"'"+ CRLF
   Else
      cQuery +=" AND SD2.D2_COD >= ''"+ CRLF
      cQuery +=" AND SD2.D2_COD <= 'ZZZZZZZZZZZ'"+ CRLF
   EndIf
   If !empty(MV_PAR10)
      cQuery +=" AND SB1.B1_MCODF >= '"+ MV_PAR10 +"'"+ CRLF
      cQuery +=" AND SB1.B1_MCODF <= '"+ MV_PAR11 +"'"+ CRLF
   Else
      cQuery +=" AND SB1.B1_MCODF >= ''"+ CRLF
      cQuery +=" AND SB1.B1_MCODF <= 'ZZZZZZZZZZZ'"+ CRLF
   EndIF
   If !empty(MV_PAR01)
      cQuery +=" AND SD2.D2_CLIENTE >= '"+ MV_PAR01 +"'"+ CRLF
      cQuery +=" AND SD2.D2_CLIENTE <= '"+ MV_PAR02 +"'"+ CRLF
   Else
      cQuery +=" AND SD2.D2_CLIENTE >= ''"+ CRLF
      cQuery +=" AND SD2.D2_CLIENTE <= 'ZZZZZZZZZZZ'"+ CRLF
   EndIf
   If !empty(MV_PAR07)
      cQuery +=" AND SF2.F2_VEND1 >='"+ MV_PAR07 +"'" + CRLF
      cQuery +=" AND SF2.F2_VEND1 <= '"+ MV_PAR08 +"'"+ CRLF
   Else
      cQuery +=" AND SF2.F2_VEND1 >=''" + CRLF
      cQuery +=" AND SF2.F2_VEND1 <= 'ZZZZZZZZZZ'"+ CRLF
   EndIf
   If !empty(MV_PAR06) .and. !empty(MV_PAR05)
      cQuery +=" AND SD2.D2_EMISSAO BETWEEN '"+ Dtos(MV_PAR05)+"' AND '"+ Dtos(MV_PAR06) +"'" + CRLF
   EndIf
   cQuery +="  AND SC5.C5_PROMO = 'PROMO' " + CRLF
   //MemoWrite( "C:\Temp\qrypromo.TXT", cQuery )
   TCQUERY cQuery NEW ALIAS "TRB"
   TCSetField( "TRB", "D2_EMISSAO", "D" )
   oSection1:Init()
   TRB->( dbGoTop() )
   While !oReport:Cancel() .AND. !TRB->( EOF() )
      oSection1:Cell("D2_COD"   ):SetValue(Alltrim(TRB->D2_COD))
      oSection1:Cell("B1_DESC"  ):SetValue(Alltrim(TRB->B1_DESC))
      oSection1:Cell("D2_QUANT" ):SetValue(TRB->D2_QUANT)
      oSection1:Cell("D2_PRCVEN"):SetValue(TRB->D2_PRCVEN)
      oSection1:Cell("D2_TOTAL"):SetValue(TRB->D2_TOTAL)
      oSection1:Cell("D2_DOC"):SetValue(Alltrim(TRB->D2_DOC)+"/"+ Alltrim(TRB->D2_SERIE))
      oSection1:Cell("D2_EMISSAO"):SetValue(TRB->D2_EMISSAO)
      oSection1:Cell("B1_MCODF"):SetValue(Alltrim(TRB->B1_MCODF) +"/"+ Alltrim(TRB->B1_LOJFAB) +"-"+ Alltrim(TRB->B1_MFABR))
      oSection1:Cell("F2_VEND1"):SetValue(ALltrim(TRB->F2_VEND1))
      oSection1:Cell("ZI_CODIGO"):SetValue(Alltrim(TRB->ZJ_PROMO))
      oSection1:PrintLine()
      TRB->( dbSkip() )
   End
   oSection1:Finish()
Return
///*{Protheus.doc} VALIDPERG
//(Cria os Parametros do relatório)
//@author Tiago Spadetto
//@since 12/07/2016
//@version 1.0
//@param cPerg, character, (Descrição do parâmetro)
//@return ${nulo}, ${nulo}
//
//*/
Static Function VALIDPERG( cPerg )
   Local aArea  := GetArea()
   Local aRegs  := {}
   Local aHelps := {}
   Local nI := 0
   Local nJ := 0
   Local cOrdem := "00"
   Local cOrd := "0"
   Local aVal := {}
   cPerg := PADR( cPerg, 10, "" )
   // Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
   aHelps = {}
   aRegs = {}
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o codigo do cliente             ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Cliente De ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "C5_CLIENTE" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SA1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o codigo do cliente             ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Cliente Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "C5_CLIENTE" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SA1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o codigo do Produto            ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Produto De ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "B1_COD" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SB1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o codigo do Produto            ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Produto Até ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "B1_COD" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SB1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe a data de emissao      ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Data Emissão De ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "D",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "D2_EMISSAO" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe a data de emissao     ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Data Emissão Ate ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "D",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "D2_EMISSAO" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o Vendedor           ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Vendedor de ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "F2_VEND1" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SF203",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe o Vendedor           ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Vendedor até ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "F2_VEND1" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SF203",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Informe a Promoção           ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Promoção de ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "ZI_CODIGO" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SZI",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { " Informe o Fabricante          ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Fabricante de ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "B1_MCODF" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SB1_1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { " Informe o Fabricante          ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Fabricante Até ?",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "B1_MCODF" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "G",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "",; //DEF02 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "",; //DEF03 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "",; //DEF04 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "",; //DEF05 Caractere Descrição da opção X do combo em português
   "",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "SB1_1",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   //Replicar para outros parametros a partir daqui
   cOrdem := Soma1( cOrdem )
   cOrd := Soma1( cOrd )
   AADD( aHelps, { cOrdem,;
   { "Totalizar Por:        ",;
   "                                        ",;
   "                                        "  } } )
   //1234567890123456789012345678901234567890
   AADD ( aRegs, {;
   cPerg,; //grupo
   cOrdem,;  //ordem
   "Totalizar Por:",; //PERGUNT Caractere Descrição da pergunta em português
   "",; //PERSPA Caractere Descrição da pergunta em espanhol
   "",; //PERENG Caractere Descrição da pergunta em inglês
   "mv_ch" + cOrd,; //VARIAVL Caractere Nome da variável de controle auxiliar (mv_ch)
   "C",; //TIPO Caractere Tipo do parâmetro
   TAMSX3( "B1_MCODF" )[1],; //TAMANHO Numérico Tamanho do conteúdo do parâmetro
   0,; //DECIMAL Numérico Número de decimais para conteúdos numéricos
   0,; //PRESEL Numérico Define qual opção do combo é a padrão para o parâmetro
   "C",; //GSC Caractere Define se a pergunta será do tipo G – Get ou C – Choice (combo)
   "",; //VALID Caractere Expressão de validação do parâmetro
   "mv_par" + cOrdem,; //VAR01 Caractere Nome da variável MV_PAR+”Ordem” do parâmetro
   "Fabricante",; //DEF01 Caractere Descrição da opção 1 do combo em português
   "Fabricante",; //DEFSPA1 Caractere Descrição da opção 1 do combo em espanhol
   "Fabricante",; //DEFENG1 Caractere Descrição da opção 1 do combo em inglês
   "",; //CNT01 Caractere Conteúdo padrão ou ultimo conteúdo definido como respostas para a pergunta.
   "",; //VAR02 Caractere Não é informado
   "Produto",; //DEF02 Caractere Descrição da opção X do combo em português
   "Produto",; //DEFSPA2 Caractere Descrição da opção X do combo em espanhol
   "Produto",; //DEFENG2 Caractere Descrição da opção X do combo em inglês
   "",; //CNT02 Caractere Não é informado
   "",; //VAR03 Caractere Não é informado
   "Promoção",; //DEF03 Caractere Descrição da opção X do combo em português
   "Promoção",; //DEFSPA3 Caractere Descrição da opção X do combo em espanhol
   "Promoção",; //DEFENG3 Caractere Descrição da opção X do combo em inglês
   "",; //CNT03 Caractere Não é informado
   "",; //VAR04 Caractere Não é informado
   "Vendedor",; //DEF04 Caractere Descrição da opção X do combo em português
   "Vendedor",; //DEFSPA4 Caractere Descrição da opção X do combo em espanhol
   "Vendedor",; //DEFENG4 Caractere Descrição da opção X do combo em inglês
   "",; //CNT04 Caractere Não é informado
   "",; //VAR05 Caractere Não é informado
   "Emissão",; //DEF05 Caractere Descrição da opção X do combo em português
   "Emissão",; //DEFSPA5 Caractere Descrição da opção X do combo em espanhol
   "Emissão",; //DEFENG5 Caractere Descrição da opção X do combo em inglês
   "",; //CNT05 Caractere Não é informado
   "",; //F3 Caractere Código da consulta F3 vinculada ao parâmetro
   "",; //GRPSXG Caractere Código do grupo de campos SXG para atualização automática, quando o grupo for alterado.
   "",; //PYME Caractere Se a pergunta estará disponível no ambiente Pyme
   "",; //HELP Caractere Conteúdo do campo X1_HELP
   ""} )  //PICTURE Caractere Picture de formatação do conteúdo do campo.
   //Replicar para outros parametros até aqui
   DbSelectArea( "SX1" )
   SX1->( DbSetOrder ( 1 ) )
   For nI := 1 To Len ( aRegs )
      If !SX1->( DbSeek ( cPerg + aRegs[nI][2] ) )
         RecLock( "SX1", .T. )
      Else
         RecLock( "SX1", .F. )
      Endif
      For nJ := 1 To FCount()
         //Campos CNT nao sao gravados para preservar conteudo anterior.
         If nJ <= Len( aRegs [nI] ) .AND. Left( FieldName( nJ ), 6 ) != "X1_CNT" .AND. FieldName( nJ ) != "X1_PRESEL"
            FieldPut( nJ, aRegs[nI][nJ] )
         Endif
      Next
      SX1->( MsUnlock() )
   Next
   //Deleta do SX1 as perguntas que nao constam em aRegs
   SX1->( DbSeek ( cPerg, .T. ) )
   While !SX1->( EOF() ) .AND. SX1->X1_GRUPO == cPerg
      If aScan( aRegs, {|aVal| aVal[2] == SX1->X1_ORDEM } ) == 0
         Reclock( "SX1", .F. )
         SX1->( dbDelete() )
         SX1->( Msunlock() )
      Endif
      SX1->( Dbskip() )
   End
   //Gera helps das perguntas
   For nI := 1 To Len( aHelps )
      PutSX1Help( "P." + AllTrim( cPerg ) + aHelps[nI][1] + ".", aHelps[nI][2], {}, {} )
   Next
   Restarea( aArea )
Return
