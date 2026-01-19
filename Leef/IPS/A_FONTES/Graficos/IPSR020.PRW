//{IX} ================================================================================
//{IX} 000043 = User Function IPSR020()
//{IX} 000428 = Static Function Impress(oPrint,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN)
//{IX} 000671 = Static Function BbMod10(cData) // Banco do Brasil
//{IX} 000691 = Static Function Mod10_041(cData)
//{IX} 000722 = Static Function Modulo10(cData)
//{IX} 000751 = Static Function Mod10Saf(cData)
//{IX} 000785 = Static Function Mod11_041(cData) //Modulo 11 com base 7
//{IX} 000827 = Static Function Mod11_9(cData) //Modulo 11 com base 9
//{IX} 000854 = Static Function ModSaf(cData) //Modulo 11 com base 7
//{IX} 000892 = Static Function Mod11CB(cData) // Modulo 11 com base 9
//{IX} 000915 = Static Function BBBARRADV(cCampo)
//{IX} 000944 = Static Function NNumDV(xCampo) //Calculo do Digito Verificador do Nosso Numero
//{IX} 001007 = Static Function BbBarraDb(B_Campo)
//{IX} 001030 = Static Function BbLdDv(cCampo)
//{IX} 001070 = Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)
//{IX} 001259 = Static Function EnvMail(cArq)
//{IX} 001337 = Static Function Anexa(cAttach)
//{IX} ================================================================================      
// Leef Tecnologia - Paulo Machado - 04/07/18
// Manutenção para adequar constante BERGS e outros cfe chamado 32991
// ------------------------------------------------------------------------------------
#INCLUDE "Protheus.Ch"
#include "ap5mail.ch"
#include "colors.ch"
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ IPSR020  ³ Autor ³ FABIO BRIDDI          ³ Data ³ 22/06/07 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Impressao de Boletos Bancarios com Codigod de Barras       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para Industria Petroquimica do Sul Ltda         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                         Manutencoes                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³ Motivo                                            ³  Data  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄ´±±
//±±³          ³                                                   ³  /  /  ³±±
//±±³          ³                                                   ³        ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function IPSR020()
   LOCAL   lPrimVez   := .T.
   LOCAL  aDadosEmp  := {}
   PRIVATE oPrint
   PRIVATE lGravaNn   := .F.
   PRIVATE lPrint     := .F.
   PRIVATE cPerg      := PADR("IPS020",10)
   PRIVATE nPagNum    := 0
   PRIVATE nTaxaDia   := GetMv("Mv_TxPer")
   PRIVATE nVlAtraso  := 0
   PRIVATE xBanco     := ""
   PRIVATE xNumBanco  := ""
   PRIVATE xNomeBanco := ""
   PRIVATE xAgencia   := ""
   PRIVATE xConta     := ""
   PRIVATE xDvConta   := ""
   PRIVATE xDvAgencia :=""
   PRIVATE xCartCob   := ""
   PRIVATE xCodCedente:= ""
   PRIVATE yNumBanco  := ""
   PRIVATE yAgencia   := ""
   PRIVATE yConta     := ""
   PRIVATE xNossoNum  := ""
   PRIVATE yNossoNum  := ""
   PRIVATE _cNossoNum := ""
   PRIVATE xDvNossoNum:= ""
   PRIVATE xMsg1      := ""
   PRIVATE xMsg2      := ""
   PRIVATE xMensg1    := ""
   PRIVATE xMensg2    := ""
   PRIVATE cCartNnDvDv:= ""
   PRIVATE cCodCli    := ""
   PRIVATE xEmailTo   := ""
   Private cTabParc   := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
   // Considerar abatimentos no valor do titulo - Joao Mattos 29/06/2009
   Private aArea
   Private nValLiquido := 0  // Valor liquido do titulo
   Private cCamLiv237  := "" // campo livro do bco 237
   // - Verifica se Existem as Perguntas da Rotina, Se não existirem serao criadas
   //     cGpo ,cOrd,cPergunt               ,  ,  ,cVa     ,cTp,nT,nD,nP,cGSC,cVal,cF3  ,cGrpSxg,cPyme,cVar01    ,cDef01        ,cDefSpa1,cDefEng1,cCnt01,cDef02        ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor,aHelpEng,aHelpSpa,cHelp)
   PutSx1(cPerg,"01","Da Data Vencimento ?" ,"","","mv_ch1","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR01",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"02","Até Data Vencimento ?","","","mv_ch2","D",08,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR02",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"03","Do Prefixo ?"         ,"","","mv_ch3","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR03",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"04","Do Titulo ?"          ,"","","mv_ch4","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR04",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"05","Da Parcela ?"         ,"","","mv_ch5","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR05",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"06","Do Tipo ?"            ,"","","mv_ch6","C",03,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR06",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"07","Até o Prefixo ?"      ,"","","mv_ch7","C",03,00,00,"G" ,""  ,"SE1",""     ,""   ,"MV_PAR07",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"08","Até o Titulo ?"       ,"","","mv_ch8","C",06,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR08",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"09","Até a Parcela ?"      ,"","","mv_ch9","C",01,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR09",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"10","Até Tipo ?"           ,"","","mv_cha","C",03,00,00,"G" ,""  ,""   ,""     ,""   ,"MV_PAR10",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"11","Usar Banco ?"         ,"","","mv_chb","N",01,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR11","Cad Cliente" ,""      ,""      ,""    ,"Informado  " ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"12","Banco ?"              ,"","","mv_chc","C",03,00,00,"G" ,""  ,"SA6",""     ,""   ,"MV_PAR12",""            ,""      ,""      ,""    ,""            ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"13","Vencimento ?"         ,"","","mv_chd","N",01,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR13","Do Título   ",""      ,""      ,""    ,"Apresentação",""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   PutSx1(cPerg,"14","Envia p/ E-mail?"     ,"","","mv_che","N",01,00,00,"C" ,""  ,""   ,""     ,""   ,"MV_PAR14","Sim"         ,""      ,""      ,""    ,"Não"         ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""      ,""      ,""      ,"")
   // - Diálogo dos Parametros de impressao, for cancelado nao segue adiante a Rotina
   If !Pergunte("IPS020",.T.)
      Return
   EndIf
   SM0->(DbSeek(cEmpAnt+cFilAnt))
   aDadosEmp  := { SM0->M0_NOMECOM,;           //[1]Nome da Empresa
   SM0->M0_ENDCOB,;           //[2]Endereço
   AllTrim(SM0->M0_BAIRCOB) + ", " + ;
   AllTrim(SM0->M0_CIDCOB)  + ", " + ;
   SM0->M0_ESTCOB,;         //[3]Complemento
   "CEP: " + Transform(SM0->M0_CEPCOB,"@R 99.999-999"),;  //[4]CEP
   "PABX/FAX: " + SM0->M0_TEL,;        //[5]Telefones
   Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),;    //[6]CNPJ
   "I.E.: " + Transform(SM0->M0_INSC,"@R 999/99999999999")}//[7]Insc Estadual
   cQuery := "SELECT E1_TIPO, E1_VALOR, E1_SALDO, E1_PREFIXO, E1_NUM, E1_CLIENTE, E1_LOJA, E1_PARCELA, E1_DESCFIN, "
   cQuery +=       " E1_EMISSAO, E1_VENCTO, E1_VENCREA, E1_NUMBCO, E1_PORTADO, "
   cQuery +=       " E1_IRRF, E1_ISS, E1_INSS, E1_PIS, E1_COFINS, E1_CSLL "
   cQuery += "FROM " + RetSqlName("SE1") + " SE1 "
   cQuery += "WHERE E1_FILIAL = '" + xFilial("SE1") + "' "
   cQuery += "AND   E1_PREFIXO BETWEEN '" +      MV_PAR03  + "' "
   cQuery += "AND                      '" +      MV_PAR07  + "' "
   cQuery += "AND   E1_NUM     BETWEEN '" +      MV_PAR04  + "' "
   cQuery += "AND                      '" +      MV_PAR08  + "' "
   cQuery += "AND   E1_PARCELA BETWEEN '" +      MV_PAR05  + "' "
   cQuery += "AND                      '" +      MV_PAR09  + "' "
   cQuery += "AND   E1_TIPO    BETWEEN '" +      MV_PAR06  + "' "
   cQuery += "AND                      '" +      MV_PAR10  + "' "
   cQuery += "AND   E1_VENCREA BETWEEN '" + DtoS(MV_PAR01) + "' "
   cQuery += "AND                      '" + DtoS(MV_PAR02) + "' "
   cQuery += "AND   SE1.D_E_L_E_T_ = ' '  "
   cQuery += "ORDER BY E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO "
   //MemoWrite("IPSR020.SQL",cQuery)
   cQuery := ChangeQuery(cQuery)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"T_SE1",.T.,.T.)
   TCSetField("T_SE1","E1_EMISSAO","D",08,00)
   TCSetField("T_SE1","E1_VENCTO" ,"D",08,00)
   TCSetField("T_SE1","E1_VENCREA","D",08,00)
   TCSetField("T_SE1","E1_IRRF"   ,"N",14,02)
   TCSetField("T_SE1","E1_ISS"    ,"N",14,02)
   TCSetField("T_SE1","E1_INSS"   ,"N",14,02)
   TCSetField("T_SE1","E1_PIS"    ,"N",14,02)
   TCSetField("T_SE1","E1_COFINS" ,"N",14,02)
   TCSetField("T_SE1","E1_CSLL"   ,"N",14,02)
   TCSetField("T_SE1","E1_VALOR"  ,"N",14,02)
   TCSetField("T_SE1","E1_SALDO"  ,"N",14,02)
   TCSetField("T_SE1","E1_DESCFIN","N", 5,02)
   DbSelectArea("T_SE1")
   //Count to nReg
   DbGoTop()
   Do While !EOF()
      If '-' $ T_SE1->E1_TIPO
         DbSelectArea("T_SE1")
         DBSKIP()
         Loop
      EndIf
      DbSelectArea("SA1")
      DbSetOrder(1)
      If !DbSeek(xFilial("SA1")+T_SE1->E1_CLIENTE+T_SE1->E1_LOJA)
         DbSelectArea("T_SE1")
         T_SE1->(DBSKIP())
         Loop
      EndIf
      aDatSacado := {}
      cCodCli    := AllTrim(SA1->A1_COD) + AllTrim(SA1->A1_LOJA)
      If !Empty(SA1->A1_ENDCOB)
         aDatSacado :=  {AllTrim(SA1->A1_NOME),;                        // [1]Razão Social
         AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA,;                  // [2]Código
         AllTrim(SA1->A1_ENDCOB )+" - "+AllTrim(SA1->A1_BAIRROC),;  // [3]Endereço
         AllTrim(SA1->A1_MUNC ),;                                  // [4]Cidade
         SA1->A1_ESTC,;                                            // [5]Estado
         SA1->A1_CEPC,;                                            // [6]CEP
         SA1->A1_CGC}                        // [7]CGC
      Else
         aDatSacado :=  {AllTrim(SA1->A1_NOME),;                     // [1]Razão Social
         AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA,;               // [2]Código
         AllTrim(SA1->A1_END )+" - "+AllTrim(SA1->A1_BAIRRO),;  // [3]Endereço
         AllTrim(SA1->A1_MUN ),;                                // [4]Cidade
         SA1->A1_EST,;                                          // [5]Estado
         SA1->A1_CEP,;                                          // [6]CEP
         SA1->A1_CGC}                     // [7]CGC
      EndIf
      xBanco     := ""
      If MV_PAR11 = 1
         If !Empty(SA1->A1_BCO1)
            DbSelectArea("SA6")
            DbSetOrder(1)
            If !DbSeek(xFilial("SA6")+SA1->A1_BCO1)
               DbSelectArea("T_SE1")
               T_SE1->(DBSKIP())
               Loop
            Else
               xBanco     := SA6->A6_COD
            EndIf
         Else
            Alert("Cliente sem Banco de Cobrança Cadastrado !")
            DbSelectArea("T_SE1")
            DbCloseArea()
            Return
         EndIf
      Else
         If !Empty(MV_PAR12)
            DbSelectArea("SA6")
            DbSetOrder(1)
            If !DbSeek(xFilial("SA6")+MV_PAR12)
               DbSelectArea("T_SE1")
               T_SE1->(DBSKIP())
               Loop
            Else
               xBanco     := SA6->A6_COD
            EndIf
         Else
            Alert("Informe Banco de Cobrança !")
            DbSelectArea("T_SE1")
            DbCloseArea()
            Return
         EndIf
      EndIf
      xEmailTo   := SA1->A1_EMAIL
      yNumBanco  := ""
      yAgencia   := ""
      yConta     := ""
      If  xBanco = "001"
         xNomeBanco  := "BANCO DO BRASIL"
         xNumBanco   := "0019"
         xCartCob    := "17"
         xCodCedente := "184142"
         xAgencia    := "3415"
         xDVAgencia  := "0"
         xConta      := "3293"
         xDVConta    := "X"
         yNumBanco  := xBanco
         yAgencia   := xAgencia+ xDVAgencia
         yConta     := xConta
      ElseIf xBanco = "041"
         xNomeBanco  := "BANRISUL"
         xNumBanco   := "0418"
         xCartCob    := "109"
         xCodCedente := "029971035"
         xConta      := "180299710"
         xDVConta    := "2"
         xAgencia    := "0670"
         xDVAgencia  := ""
         yNumBanco  := xBanco
         yAgencia   := xAgencia+ " "
         yConta     := xConta
      ElseIf xBanco = "237"
         xNumBanco   :=  "2372"
         xCartCob    :=  "02"
         xCodCedente :=  ""
         xNomeBanco  := "BRADESCO"
         xConta      := "13762"
         xDVConta    := "6"
         xAgencia    := "3708"
         xDVAgencia  := "7"
         yNumBanco  := xBanco
         yAgencia   := xAgencia+ xDVAgencia
         yConta     := "00"+xConta
      ElseIf xBanco = "341"
         xNumBanco   :=  "3417"
         xCartCob    :=  "109"
         xCodCedente :=  ""
         xNomeBanco  := "BANCO ITAÚ"
         xConta      := "00030"
         xDVConta    := "9"
         xAgencia    := "1444"
         xDVAgencia  := ""
         yNumBanco  := xBanco
         yAgencia   := xAgencia+ " "
         yConta     := xConta
      EndIf
      xMsg1      := "PAGÁVEL EM QUALQUER BANCO ATE O VENCIMENTO"
      xMsg2      := "APOS O VENCIMENTO, SOMENTE NO " + xNomeBanco
      xMensg1    := ""
      xMensg2    := ""
      aDadosBanco  := { xNumBanco,;   // [1]Numero do Banco
      xNomeBanco,;  // [2]Nome do Banco
      xAgencia,;    // [3]Agência
      xConta,;      // [4]Conta Corrente
      xDvConta,;    // [5]Dígito da conta corrente
      xCartCob,;    // [6]Codigo da Carteira
      xCodCedente } // [7]Codigo Cedente
      If   xBanco  = "001"
         DbSelectArea("SEE")
         DbSetOrder(1)
         If !DbSeek(xFilial("SEE")+yNumBanco+yAgencia+yConta)
            Alert("Conta Cobrança Sem Parâmetros !")
            Set Century Off
            DbSelectArea("T_SE1")
            DbCloseArea()
            Return
         EndIf
         nFaixaAtu := AllTrim(SEE->EE_FAXATU)
         nFaixaIni :=     Val(SEE->EE_FAXINI)
         nFaixaFin :=     Val(SEE->EE_FAXFIM)
		 xMensg1 := SEE->EE_FORMEN1
         xMensg2 := SEE->EE_FORMEN2
	  ElseIf  xBanco$"041|237|341"
         DbSelectArea("SEE")
         DbSetOrder(1)
         If !DbSeek(xFilial("SEE")+yNumBanco+yAgencia+yConta)
            Alert("Conta Cobrança Sem Parâmetros !")
            Set Century Off
            DbSelectArea("T_SE1")
            DbCloseArea()
            Return
         EndIf
		 
         xMensg1 := SEE->EE_FORMEN1
         xMensg2 := SEE->EE_FORMEN2
      EndIf
      lGravaNn := .F.
      // - Verifica se e reimpressao carrega o mesmo conteudo para o Nosso Numero
      lGravaNn := .T.
      DbSelectArea("T_SE1")
      If !Empty(T_SE1->E1_PARCELA)
         nPos := AT(T_SE1->E1_PARCELA,cTabParc)
         cParcela := StrZero(nPos,2)
      Else
         cParcela := "00"
      EndIf
      If   xBanco = "001"
         If  T_SE1->E1_PORTADO <> "001"
            xNossoNum := nFaixaAtu
            yNossoNum := _cNossoNum := xNossoNum
         Else
            xNossoNum := Left(T_SE1->E1_NUMBCO,11)
            yNossoNum := _cNossoNum := xNossoNum
            lGravaNn := .F.
         EndIf
      ElseIf  xBanco = "041"
         xNossoNum := _cNossoNum := StrZero(Val(T_SE1->E1_NUM),6) + cParcela
      ElseIf  xBanco = "237"
         xNossoNum := _cNossoNum := "000" + StrZero(Val(T_SE1->E1_NUM),6) + cParcela
      ElseIf  xBanco = "341"
         xNossoNum := _cNossoNum := StrZero(Val(T_SE1->E1_NUM),6) + cParcela
      EndIf
      If lPrimVez
         lPrimVez := .F.
         oPrint:=TMSPrinter():New( "Boleto Bancario" )
         oPrint:SetPortrait() // ou SetLandscape()
      EndIf
      DbSelectArea("T_SE1")
      _nVlrAbat := T_SE1->E1_IRRF + T_SE1->E1_INSS + T_SE1->E1_PIS + T_SE1->E1_COFINS + T_SE1->E1_CSLL
      //         Codigo Banco         Agencia C.Corrente     Digito C/C    Carteira
      // CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum,T_SE1->E1_VALOR)
      // CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum,T_SE1->E1_SALDO)
      // Joao Mattos - 29/06/2009
      // Considerar abatimentos
      aArea       := GetArea()
      nValLiquido := T_SE1->E1_SALDO
      //Desconto Financeiro - Frm - 17/09/15
      nPerDescFin := T_SE1->E1_DESCFIN
      nVlrDescFin :=  Round( ( nValLiquido * nPerDescFin) / 100 , 2 )
      nValLiquido -=  nVlrDescFin
      // Query para verificar os abatimentos deste titulo
      cQuery := " SELECT SUM(E1_VALOR) AS ABATIMENTO "
      cQuery += " FROM " + RetSqlName("SE1") + " SE1 "
      cQuery += " WHERE "
      cQuery += "     SE1.E1_FILIAL  = '" + xFilial("SE1")    + "' "
      cQuery += " AND SE1.E1_PREFIXO = '" + T_SE1->E1_PREFIXO + "' "
      cQuery += " AND SE1.E1_NUM     = '" + T_SE1->E1_NUM     + "' "
      cQuery += " AND SE1.E1_PARCELA = '" + T_SE1->E1_PARCELA + "' "
      cQuery += " AND SE1.E1_CLIENTE = '" + T_SE1->E1_CLIENTE + "' "
      cQuery += " AND SE1.E1_LOJA    = '" + T_SE1->E1_LOJA    + "' "
      cQuery += " AND SE1.E1_TIPO LIKE '%-%'"
      cQuery += " AND SE1.D_E_L_E_T_ = '' "
      //MemoWrite("IPSR020a.SQL",cQuery)
      cQuery := ChangeQuery(cQuery)
      dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"ABAT",.T.,.T.)
      DbGoTop()
      If !Eof()
         nValLiquido -=  ABAT->ABATIMENTO
      EndIf
      DbSelectArea("ABAT")
      DbCloseArea()
      RestArea(aArea)
      //Verifica se tem valore nas retencoes nao encontrados via titulos  - SOMNTE NDC
      If T_SE1->E1_Prefixo == "NDC" .And. _nVlrAbat > 0 .And. nValLiquido == T_SE1->E1_SALDO
         nValLiquido -= _nVlrAbat
      EndIf
      CB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),aDadosBanco[3],aDadosBanco[4],aDadosBanco[5],aDadosBanco[6],_cNossoNum,nValLiquido)
      // Fim alteracao da verificacao dos abatimentos
      aDadosTit    := { " " + AllTrim(T_SE1->E1_NUM) + " " + AllTrim(T_SE1->E1_PARCELA),;  // [1] Numero do titulo
      T_SE1->E1_EMISSAO                               ,;  // [2] Data da emissão do título
      Date()                                    ,;  // [3] Data da emissão do boleto
      T_SE1->E1_VENCREA        ,;  // [4] Data do vencimento
      nValLiquido         ,;  // [5] Valor do título
      CB_RN_NN[3]          ,;  // [6] Nosso número (Ver fórmula para calculo)
      T_SE1->E1_PREFIXO                               ,;  // [7] Prefixo da NF
      T_SE1->E1_TIPO                                 ,;  // [8] Tipo do Titulo
      T_SE1->E1_IRRF                              ,;  // [9] IRRF
      T_SE1->E1_ISS                               ,;  // [10] ISS
      T_SE1->E1_INSS                                  ,;  // [11] INSS
      T_SE1->E1_PIS                                   ,;  // [12] PIS
      T_SE1->E1_COFINS                                ,;  // [13] COFINS
      T_SE1->E1_CSLL                                ,;  // [14] CSLL
      _nVlrAbat }           // [15] Abatimentos
      nVlAtraso := ((aDadosTit[5] * nTaxaDia)/100)
      aBolText  := { "",;            //[1]
      " APOS VENCIMENTO COBRAR JUROS " + ;
      " DE 1% AO MÊS",;        //[2]
      " APOS VENCIMENTO COBRAR MULTA "+ ;
      " POR ATRASO DE 2% AO MÊS " ,;             //[3]
      xMensg1,;            //[4]
      xMensg2,;            //[5]
      "",;             //[6]
      "",;             //[7]
      "",;             //[8]
      "" }            //[9]
      //aBolText  := { "",;            //[1]
      //" APOS VENCIMENTO COBRAR R$ " + ;
      //AllTrim(Transform(nVlAtraso,"@E 9,999.99")) +;
      //" POR DIA DE ATRASO",;        //[2]
      //"",;             //[3]
      //xMensg1,;            //[4]
      //xMensg2,;            //[5]
      //"",;             //[6]
      //"",;             //[7]
      //"",;             //[8]
      //"" }            //[9]
      aBMP := {}
      Impress(oPrint,aBMP,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN)
      DbSelectArea("T_SE1")
      lPrint := .T.
      T_SE1->(DBSKIP())
   EndDo
   DbSelectArea("T_SE1")
   DbCloseArea()
   //Alterado por Denis
   If lPrint
      //Se a opção de enviar e-mail estiver como Não
      //faço o preview do boleto, caso contrario o mesmo já terá sido mostrado
      //quando o arquivo PDF estiver sido gerado, e não ahavera necessidade de exibi-lo de novo!
      oPrint:Preview()     // Visualiza antes de imprimir
      IF MV_PAR14 = 1
         // oPrint:Preview()
         If Iw_MsgBox("Enviar o Pdf Para o e-mail: " + AllTrim(xEmailTo) + " ? ","Envio de Boleto por E-mail","YESNO")
            //cArq := '\impgraf.jpg_Pag' + AllTrim(Str(nPagNum)) + '.jpg'
            cMask := PadR('PDF (*.pdf)',27) + '|*.pdf|' + PadR('Todos (*.*)',27)+ '|*.*|'
            cArq := cGetFile( cMask, 'Selecione o Arquivo',,,.F., GETF_LOCALHARD )
            EnvMail(cArq)
         EndIf
      ENDIF
   EndIf
Return Nil
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ Impress  ³ Autor ³ Fabio Briddi          ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ IPSR020                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
//                           1       2         3         4           5          6        7        8
Static Function Impress(oPrint,aBitmap,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,CB_RN_NN)
   //Parâmetros de TFont.New()
   //1.Nome da Fonte (Windows)
   //3.Tamanho em Pixels
   //5.Bold (T/F)
   Local oFont6  := TFont():New("Arial"      ,9,6 ,.T.,.F.,5,.T.,5,.T.,.F.)
   Local oFont8a := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
   Local oFont8c := TFont():New("Courier New",9,8 ,.T.,.T.,5,.T.,5,.T.,.F.)
   Local oFont18c:= TFont():New("Courier New",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
   Local oFont10 := TFont():New("Arial"      ,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
   Local oFont10N:= TFont():New("Arial"      ,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
   Local oFont16 := TFont():New("Arial"      ,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
   Local oFont16n:= TFont():New("Arial"      ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
   Local oFont24 := TFont():New("Arial"      ,9,24,.T.,.T.,5,.T.,5,.T.,.F.)
   Local oFontW  := TFont():New("Wingdings"  ,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
   LOCAL i := 0
   LOCAL oBrush
   LOCAL nInd   := 0
   nPagNum++
   Set Century On
   oPrint:StartPage()   // Inicia uma nova página
   
   //nLinha := 130
   //nLinha := 100
   nLinha := 85
   For nInd := 1 To 3
      oPrint:Line (nLinha + 0000,0100,nLinha + 0000,2300)
      oPrint:Line (nLinha + 0000,0550,nLinha - 0070,0550)
      oPrint:Line (nLinha + 0000,0800,nLinha - 0070,0800)
      oPrint:Say  (nLinha - 0066,0100,aDadosBanco[2],oFont16) // [2]Nome do Banco
      oPrint:Say  (nLinha - 0088,0567,Left(aDadosBanco[1],3)+"-"+Right(aDadosBanco[1],1),oFont24) // [1]Numero do Banco
      if xBanco=="041" .and. nInd<3
         oPrint:Say  (nLinha - 0066,1005,"SAC BANRISUL-0800 646 1515"    ,oFont8c)
         oPrint:Say  (nLinha - 0026,1005,"OUVIDORIA BANRISUL-0800 644 2200"    ,oFont8c)
      endif   
      oPrint:Line (nLinha + 0100,0100,nLinha + 0100,2300)
      oPrint:Line (nLinha + 0200,0100,nLinha + 0200,2300)
      oPrint:Line (nLinha + 0270,0100,nLinha + 0270,2300)
      oPrint:Line (nLinha + 0340,0100,nLinha + 0340,2300)
      oPrint:Line (nLinha + 0200,0500,nLinha + 0340,0500)
      oPrint:Line (nLinha + 0270,0750,nLinha + 0340,0750)
      oPrint:Line (nLinha + 0200,1000,nLinha + 0340,1000)
      oPrint:Line (nLinha + 0200,1350,nLinha + 0270,1350)
      oPrint:Line (nLinha + 0200,1550,nLinha + 0340,1550)
      oPrint:Say  (nLinha + 0000,0100,"Local Pagamento"                                ,oFont8c)
      oPrint:Say  (nLinha + 0020,0400,xMsg1                                            ,oFont8a)
      oPrint:Say  (nLinha + 0060,0400,xMsg2                                            ,oFont8a)
      oPrint:Say  (nLinha + 0000,1910,"Vencimento"                                     ,oFont6)
      If MV_PAR13 = 1
         oPrint:Say  (nLinha + 0040,1890,PadL(DTOC(aDadosTit[4]),20)                  ,oFont8a)
      Else
         oPrint:Say  (nLinha + 0040,1890,PadL("Apresentação",20)                      ,oFont8a)
      EndIf                                   
      
      oPrint:Say  (nLinha + 0100,0100,if(xBanco=="041","BENEFICIARIO","Cedente")        ,oFont6)
      IF xBanco<>"041"
         oPrint:Say  (nLinha + 0100,1355,"CNPJ"                                         ,oFont6)
      endif   
      oPrint:Say  (nLinha + 0100,1910,"Agência/Código Cedente"                         ,oFont6)
      oPrint:Say  (nLinha + 0200,0100,"Data do Documento"                              ,oFont6)
      oPrint:Say  (nLinha + 0230,0100,DTOC(aDadosTit[2])                               ,oFont8a) // Emissao do Titulo (E1_EMISSAO)
      oPrint:Say  (nLinha + 0200,0505,"Nro.Documento"                                  ,oFont6)
      oPrint:Say  (nLinha + 0230,0605,aDadosTit[7]+aDadosTit[1]       ,oFont8a) //Prefixo +Numero+Parcela
      oPrint:Say  (nLinha + 0200,1005,"Espécie Doc."                                   ,oFont6)
      oPrint:Say  (nLinha + 0230,1050,"DM"                                             ,oFont8a) //Tipo do Titulo
      oPrint:Say  (nLinha + 0200,1355,"Aceite"                                         ,oFont6)
      oPrint:Say  (nLinha + 0230,1455,"N"                                              ,oFont8a)
      oPrint:Say  (nLinha + 0200,1555,"Data do Processamento"                          ,oFont6)
      oPrint:Say  (nLinha + 0230,1655,DTOC(aDadosTit[3])                               ,oFont8a) // Data impressao
      oPrint:Say  (nLinha + 0200,1910,"Nosso Número"                                   ,oFont6)
      If   xBanco = "001"
         oPrint:Say  (nLinha + 0230,1890,PadL(xNossoNum + "-" + xDvNossoNum,20),oFont8a)
         oPrint:Say  (nLinha + 0140,1890,PadL(xAgencia+"-"+xDvAgencia+"/"+xConta+"-"+xDvConta,20),oFont8a)
         oPrint:Say  (nLinha + 0140,0100,aDadosEmp[1]              ,oFont8a) //Nome
         oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]              ,oFont8a) //CNPJ
      ElseIf  xBanco = "041"                
         lben1:=alltrim(aDadosEmp[1])+" "+alltrim(aDadosEmp[6])
         lben2:=alltrim(aDadosEmp[2])+" "+alltrim(aDadosEmp[3])
         //oPrint:Say  (nLinha + 0140,0100,aDadosEmp[1]              ,oFont8a) //Nome
         //oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]              ,oFont8a) //CNPJ
         oPrint:Say  (nLinha + 0120,0100,lben1 ,oFont8a)
         oPrint:Say  (nLinha + 0160,0100,lben2 ,oFont8a)
         oPrint:Say  (nLinha + 0140,1890,PadL(xAgencia+xDvAgencia+"/"+xCodCedente,20),oFont8a)
         oPrint:Say  (nLinha + 0230,1890,PadL(xNossoNum + "-" + xDvNossoNum,20),oFont8a)
      ElseIf xBanco = "237"
         oPrint:Say  (nLinha + 0230,1890,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20),oFont8a)
         oPrint:Say  (nLinha + 0140,1890,PadL(xAgencia+"-"+xDvAgencia+"/"+xConta+"-"+xDvConta,20),oFont8a)
         oPrint:Say  (nLinha + 0140,0100,aDadosEmp[1]              ,oFont8a) //Nome
         oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]              ,oFont8a) //CNPJ
      ElseIf  xBanco = "341"
         oPrint:Say  (nLinha + 0230,1890,PadL(xCartCob + "/" + xNossoNum + "-" + xDvNossoNum,20),oFont8a)
         oPrint:Say  (nLinha + 0140,1890,PadL(xAgencia+"-"+xdvAgencia+"/"+xConta+"-"+xDvConta,20),oFont8a)
         oPrint:Say  (nLinha + 0140,0100,aDadosEmp[1]              ,oFont8a) //Nome
         oPrint:Say  (nLinha + 0140,1380,aDadosEmp[6]              ,oFont8a) //CNPJ
      EndIf
      oPrint:Say  (nLinha + 0270,0100,"Uso do Banco"                                   ,oFont6)
      oPrint:Say  (nLinha + 0270,0505,"Carteira"                                       ,oFont6)
      oPrint:Say  (nLinha + 0300,0555,aDadosBanco[6]                                 ,oFont8a)
      oPrint:Say  (nLinha + 0270,0755,"Espécie"                                        ,oFont6)
      oPrint:Say  (nLinha + 0300,0805,"R$"                                             ,oFont8a)
      oPrint:Say  (nLinha + 0270,1005,"Quantidade"                                     ,oFont6)
      oPrint:Say  (nLinha + 0270,1555,"Valor"                                          ,oFont6)
      oPrint:Say  (nLinha + 0270,1910,"Valor do Documento"                           ,oFont6)
      oPrint:Say  (nLinha + 0300,2010,Padl(AllTrim(Transform(aDadosTit[5],"@E 999,999,999.99")),20),oFont8a)
      oPrint:Say  (nLinha + 0340,0100,"Instruções (Todas informações deste bloqueto são de exclusiva responsabilidade do cedente)",oFont6)
      oPrint:Say  (nLinha + 0390,0100,aBolText[1]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0440,0100,aBolText[2]           ,oFont8a)
      oPrint:Say  (nLinha + 0490,0100,aBolText[3]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0540,0100,aBolText[4]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0590,0100,aBolText[5]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0490,1400,aBolText[6]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0540,1400,aBolText[7]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0590,1400,aBolText[8]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0640,0100,aBolText[9]                                      ,oFont8a)
      oPrint:Say  (nLinha + 0340,1910,"(-)Desconto/Abatimento"                         ,oFont6)
      // If aDadosTit[15] > 0
      //  oPrint:Say  (nLinha + 0270,2010,AllTrim(Transform(aDadosTit[15],"@E 999,999,999.99")),oFont8a)
      // Endif
      oPrint:Say  (nLinha + 0410,1910,"(-)Outras Deduções"                             ,oFont6)
      oPrint:Say  (nLinha + 0480,1910,"(+)Mora/Multa"                                  ,oFont6)
      oPrint:Say  (nLinha + 0550,1910,"(+)Outros Acréscimos"                           ,oFont6)
      oPrint:Say  (nLinha + 0620,1910,"(=)Valor Cobrado"                               ,oFont6)
      oPrint:Say  (nLinha + 0690,0100,if(xBanco=="041","PAGADOR","Sacado")             ,oFont6)
      oPrint:Say  (nLinha + 0700,0300,aDatSacado[1]+" ("+aDatSacado[2]+") - " + TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99") ,oFont8a)
      oPrint:Say  (nLinha + 0735,0300,aDatSacado[3]                                    ,oFont8a)
      oPrint:Say  (nLinha + 0770,0300,Transform(aDatSacado[6],"@R 99.999-999")+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont8a) // CEP+Cidade+Estado
      oPrint:Say  (nLinha + 0800,0100,"Sacado/Avalista"     ,oFont6)
      // oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica"                        ,oFont8a)
      oPrint:Line (nLinha + 0000,1900,nLinha + 0690,1900)
      oPrint:Line (nLinha + 0410,1900,nLinha + 0410,2300)
      oPrint:Line (nLinha + 0480,1900,nLinha + 0480,2300)
      oPrint:Line (nLinha + 0550,1900,nLinha + 0550,2300)
      oPrint:Line (nLinha + 0620,1900,nLinha + 0620,2300)
      oPrint:Line (nLinha + 0690,0100,nLinha + 0690,2300)
      oPrint:Line (nLinha + 0840,0100,nLinha + 0840,2300)
      If     nInd = 1
         oPrint:Say  (nLinha - 0070,1910,if(xBanco=="041","BENEFICIARIO","Recibo do Sacado"),oFont10)
         oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica",oFont8a)
         nLinha += 1045//1065
      ElseIf nInd = 2
         oPrint:Say  (nLinha - 0070,1910,if(xBanco=="041","RECIBO DO SACADO","Ficha de Caixa"),oFont10)
         oPrint:Say  (nLinha + 0850,1500,"Autenticação Mecânica",oFont8a)
         oPrint:Say  (nLinha - 0140,0100,"#",oFontW)
         For i := 100 to 2300 step 10
            oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
         Next i
         nLinha += 1045//1065
      ElseIf nInd = 3
         oPrint:Say  (nLinha - 0140,0100,"#",oFontW)
         For i := 100 to 2300 step 10
            oPrint:Line( nLinha - 0100, i, nLinha - 0100, i+5)
         Next i
         oPrint:Say  (nLinha - 0066,0820,CB_RN_NN[2],oFont16n) // Linha Digitavel do Codigo de Barras
         oPrint:Say  (nLinha + 0830,1500,"Autenticação Mecânica - Ficha de Compensação",oFont8a)
         //    CODIGO DE BARRAS PARA CONFERENCIA
         //   oPrint:Say  (nLinha + 0460,0100,CB_RN_NN[2],oFont18C) // Linha Digitavel do Codigo de Barras
         //   oPrint:Say  (nLinha + 0510,0100,CB_RN_NN[1],oFont18C)
         //   oPrint:Say  (nLinha + 0560,0100,"12345678901234567890123456789012345678901234",oFont18C)
         //   oPrint:Say  (nLinha + 0610,0100,"         1         2         3         4    ",oFont18C)
      EndIf
      ///*
      //cTeste := CB_RN_NN[2]+Chr(13)+Chr(10)+CB_RN_NN[1]
      //Memowrite("C:\TEMP\BERGS.txt",cTeste)
      //*/
   Next
   //MSBAR3("INT25",12.8,0.5,CB_RN_NN[1],oPrint,.F.,,,,1.3,,,,.F.)
   MSBAR3("INT25",25.7,0.5,CB_RN_NN[1],oPrint,.F.,,,,1.3,,,,.F.)  // p impreessoras dif de lexmark
   //MSBAR3("INT25",12.8,0.5,CB_RN_NN[1],oPrint,.F.,,,,1.3,,,,.F.)  // p impressoras lexmark
   //MSBAR("INT25",13.5,0.5,CB_RN_NN[1],oPrint,.F.,,,0.025,0.5,NIL,NIL,NIL,.F.)
   ///*/Documentação da Função de Código de Barras
   //MSBAR("INT25",27.5,1.5,M->CodBarras,oprn,.F.,,.T.,0.025,1.3,NIL,NIL,NIL,.F.)
   ////+-----------+------------+-------+---------------------+------+----------+
   ////| Função    |MSBAR       | Autor |                     | Data |  04/03   |
   ////|-----------+------------+-------+---------------------+------+----------|
   ////|Descrição  | Imprime codigo de barras                                   |
   ////|-----------+------------------------------------------------------------|
   ////|Parametros | 01 cTypeBar String com o tipo do codigo de barras          |
   ////|           | "EAN13","EAN8","UPCA" ,"SUP5"   ,"CODE128"                 |
   ////|           | "INT25","MAT25,"IND25","CODABAR" ,"CODE3_9"                |
   ////|           | 02 nRow    Numero da Linha em centimentros                 |
   ////|           | 03 nCol    Numero da coluna em centimentros                |
   ////|           | 04 cCode   String com o conteudo do codigo             |
   ////|           | 05 oPr    Objeto Printer                                  |
   ////|           | 06 lcheck  Se calcula o digito de controle                |
   ////|           | 07 Cor     Numero  da Cor, utilize a "common.ch"           |
   ////|           | 08 lHort   Se imprime na Horizontal                    |
   ////|           | 09 nWidth   Numero do Tamanho da barra em centimetros      |
   ////|           | 10 nHeigth  Numero da Altura da barra em milimetros        |
   ////|           | 11 lBanner  Se imprime o linha em baixo do codigo          |
   ////|           | 12 cFont  String com o tipo de fonte                    |
   ////|           | 13 cMode  String com o modo do codigo de barras CODE128 |
   ////|-----------+------------------------------------------------------------|
   ////| Uso      | Impressão de etiquetas c¢digo de Barras para HP e Laser     |
   ////+----------+-------------------------------------------------------------+ */
   If lGravaNn
      DbSelectArea("SE1")
      DbSetOrder(1)
      If DbSeek(xFilial("SE1") + T_SE1->E1_PREFIXO + T_SE1->E1_NUM + T_SE1->E1_PARCELA + T_SE1->E1_TIPO)
         RecLock("SE1",.F.)
         If   xBanco = "001"
            SE1->E1_PORTADO := "001"
            SE1->E1_NUMBCO  := xNossoNum + xDvNossoNum
            MsUnLock()
            DbSelectArea("SEE")
            DbSetOrder(1)
            DbSeek(xFilial("SEE")+yNumBanco+yAgencia+yConta)
            RecLock("SEE",.F.)
            yNossoNum := SOMA1(yNossoNum)
            SEE->EE_FAXATU := yNossoNum
            MsUnLock()
         ElseIf  xBanco = "041"
            SE1->E1_PORTADO := "041"
            SE1->E1_NUMBCO  := xNossoNum + xDvNossoNum
            MsUnLock()
         ElseIf  xBanco = "237"
            SE1->E1_PORTADO := "237"
            SE1->E1_NUMBCO  := xCartCob + xNossoNum + xDvNossoNum
            MsUnLock()
         ElseIf  xBanco = "341"
            SE1->E1_PORTADO := "341"
            SE1->E1_NUMBCO := CB_RN_NN[3]
            MsUnLock()
         EndIf
      EndIf
   EndIf
   oPrint:EndPage() // Finaliza a página
   ///*
   //If MV_PAR14 = 1
   ////Após o preview deverá ser gerado poelo usuario um arquivo PDF,
   ////este arquivo PDF será anexado ao e-mail
   //oPrint:Preview()
   //If Iw_MsgBox("Enviar o Boleto: " + T_SE1->E1_PREFIXO + " " + T_SE1->E1_NUM + " " + T_SE1->E1_PARCELA + " " + T_SE1->E1_TIPO + Chr(13) + Chr(10) + ;
   //"Para o e-mail: " + AllTrim(xEmailTo) + " ? ","Envio de Boleto por E-mail","YESNO")
   ////cArq := '\impgraf.jpg_Pag' + AllTrim(Str(nPagNum)) + '.jpg'
   //cMask := PadR('PDF (*.pdf)',27) + '|*.pdf|' + PadR('Todos (*.*)',27)+ '|*.*|'
   //cArq := cGetFile( cMask, 'Selecione o Arquivo',,,.F., GETF_LOCALHARD )
   //EnvMail(cArq)
   //EndIf
   //EndIf
   //*/
Return Nil
///*/
//
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ Modulo10 ³ Autor ³                       ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ IPSR020                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function BbMod10(cData) // Banco do Brasil
   LOCAL i 
   nCont := 0
   nPeso := 9
   For i := Len(cData) To 1 Step -1
      nCont := nCont + (Val(SUBSTR(cData,i,1))) * nPeso
      nPeso := nPeso - 1
      If nPeso == 1
         nPeso := 9
      Endif
   Next
   Resto := ( nCont % 11 )
   If Resto < 10
      cDv := Str(Resto,1)
   Else
      cDv := "X"
   EndIf
Return(cDv)
///*
//-------------------------------------------------------------------------------------------
//*/
Static Function Mod10_041(cData)
   Local L,D,P
   L := Len(cdata)
   D := 0
   P := 2
   N := 0
   Do While L > 0
      N := (Val(SubStr(cData, L, 1)) * P)
      If N > 9
         D := D + (N - 9)
      Else
         D := D + N
      Endif
      If P = 2
         P := 1
      Elseif P = 1
         P := 2
      EndIf
      L := L - 1
   EndDo
   If D > 10
      D := Mod(D,10)
   EndIf
   D := 10 - D
   If D == 10
      D := 0
   EndIf
Return(D)
///*
//-------------------------------------------------------------------------------------------
//*/
Static Function Modulo10(cData)
   LOCAL L, D, P, nInt := 0
   L := Len(cdata)
   D := 0
   P := 2
   N := 0
   Do While L > 0
      N := (Val(SubStr(cData, L, 1)) * P)
      If N > 9
         D := D + (N - 9)
      Else
         D := D + N
      Endif
      If P = 2
         P := 1
      Elseif P = 1
         P := 2
      EndIf
      L := L - 1
   EndDo
   D := Mod(D,10)
   D := 10 - D
   If D == 10
      D:=0
   Endif
Return(D)
///*
//-------------------------------------------------------------------------------------------
//*/
Static Function Mod10Saf(cData)
   LOCAL L, D, P, nInt := 0
   L := Len(cdata)
   D := 0
   P := 2
   N := 0
   Do While L > 0
      D := D + (Val(SubStr(cData, L, 1)) * P)
      If   P = 2
         P := 1
      Elseif  P = 1
         P := 2
      EndIf
      L := L - 1
   EndDo
   nResto := Mod(D,10)
   Dv := 10 - nResto
   If Dv = 10
      Dv := 0
   Endif
Return(Dv)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ Modulo11 ³ Autor ³                       ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ IPSR020                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function Mod11_041(cData) //Modulo 11 com base 7
   Local L, D, P := 0
   x := cData
   Do While .T.
      L := Len(cdata)
      D := 0
      P := 1
      DV:= " "
      nResto := 0
      Do While L > 0
         P := P + 1
         D := D + (Val(SubStr(cData, L, 1)) * P)
         If P = 7  //Volta para o inicio, ou seja comeca a multiplicar por 7,6,5...
            P := 1
         End
         L := L - 1
      EndDo
      If D > 11
         nResto := mod(D,11)  //Resto da Divisao
      Else
         nResto := D
      EndIf
      If   nResto = 0
         DV  := 0
         Exit
      ElseIf nResto = 1
         DV  := 0
         If Right(cData,1) = "9"
            cData = Left(cData,Len(cData)-1) + "0"
         Else
            cData = Left(cData,Len(cData)-1) + StrZero((Val(Right(cData,1))+1),1)
         EndIf
      Else
         DV  := (11 - nResto)
         Exit
      EndIf
   EndDo
   cRet := cData + AllTrim(Str(DV,1,0))
Return(cRet)
///*
//------------------------------------------------------------------------------------------
//*/
Static Function Mod11_9(cData) //Modulo 11 com base 9
   LOCAL L, D, P := 0
   L := Len(cdata)
   D := 0
   P := 1
   DV:= " "
   nResto := 0
   Do While L > 0
      P := P + 1
      D := D + (Val(SubStr(cData, L, 1)) * P)
      If P = 9  //Volta para o inicio, ou seja comeca a multiplicar por 9,8,7...
         P := 1
      End
      L := L - 1
   EndDo
   nResto := mod(D,11)  //Resto da Divisao
   If   nResto = 0
      DV := 1
   ElseIf nResto = 1
      DV := 0
   Else
      DV := (11 - nResto)
   EndIf
Return(DV)
///*
//------------------------------------------------------------------------------------------
//*/
Static Function ModSaf(cData) //Modulo 11 com base 7
   LOCAL L, D, P := 0
   L := Len(AllTrim(cdata))
   D := 0
   P := 1
   DV:= " "
   nResto := 0
   Do While L > 0
      P := P + 1
      D := D + (Val(SubStr(cData, L, 1)) * P)
      If P = 7  //Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
         P := 1
      End
      L := L - 1
   End
   nResto := mod(D,11)  //Resto da Divisao
   If   nResto = 0
      DV := "0"
   ElseIf nResto = 1
      DV := "P"
   Else
      DV := (11 - nResto)
      DV := AllTrim(Str(DV))
   EndIf
Return(DV)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³  Mod11Cb ³ Autor ³                       ³ Data ³          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ IMPRESSAO DO BOLETO C/ CODIGO DE BARRAS                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ IPSR020                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function Mod11CB(cData) // Modulo 11 com base 9
   LOCAL CBL, CBD, CBP := 0
   CBL := Len(cdata)
   CBD := 0
   CBP := 1
   Do While CBL > 0
      CBP := CBP + 1
      CBD := CBD + (Val(SubStr(cData, CBL, 1)) * CBP)
      If CBP = 9
         CBP := 1
      End
      CBL := CBL - 1
   EndDo
   _nCBResto := mod(CBD,11)  //Resto da Divisao
   CBD := 11 - _nCBResto
   If (CBD == 0 .Or. CBD == 1 .Or. CBD == 10 .Or. CBD == 11)
      CBD := 1
   End
Return(CBD)
///*
//O cálculo padronizado do DAC é o módulo 11, com peso de 2 a 9, utilizando o dígito 1 (um) para os restos  0, 10 ou 1 (zero, dez ou um);
//Para o cálculo, considerar as posições de 1 a 4  e de 6 a 44, iniciando pela posição 44 .
//*/
Static Function BBBARRADV(cCampo)
   LOCAL i
   nCont := 0
   nPeso := 2
   For I := 43 To 1 Step -1
      nCont := nCont + ( Val( SubStr( cCampo,I,1 )) * nPeso )
      nPeso := nPeso + 1
      If nPeso >  9
         nPeso := 2
      EndIf
   Next
   Resto  := ( nCont % 11 )
   If Resto = 10 .Or. Resto = 1 .Or. Resto = 0
      cDvBarra := "1"
   Else
      Result   := ( 11 - Resto )
      cDvBarra := Str(Result,1)
   EndIf
   ///*
   //If Result == 10 .Or. Result == 11
   //cDvBarra := "1"
   //Else
   //cDvBarra := Str(Result,1)
   //EndIf
   //*/
Return(cDvBarra)
///*
//-------------------------------------------------------------------------------------------------------
//-------------------------------------------------------------------------------------------------------
//*/
Static Function NNumDV(xCampo) //Calculo do Digito Verificador do Nosso Numero
   LOCAL i
   lPeso1  := .F.
   nCont   := 0
   cCampo  := xCampo
   For i := Len( cCampo ) To 1 Step -1
      If lPeso1
         nVal  := Val( SubStr( cCampo, i, 1 ) )
         nCont += nVal
      Else
         nVal  := Val( SubStr( cCampo, i, 1 ) ) * 2
         If nVal > 9
            nCont += ( nVal - 9 )
         Else
            nCont += nVal
         EndIf
      EndIf
      lPeso1 := !lPeso1
   Next
   If nCont < 10
      Resto := nCont
   Else
      Resto := ( nCont % 10 )
   EndIf
   If Resto == 0
      DV_NNUM := "0"
   Else
      Resto := 10 - Resto
      DV_NNUM := Str( Resto, 1 )
   EndIf
   // calcular o segundo digito verificador...
   // calculo atraves do modulo 11
   Do While .t.
      cCampo := xCampo + DV_NNUM
      nCont := 0
      nPeso := 2
      For i := Len( cCampo ) to 1 Step -1
         nCont += Val( SubStr( cCampo, i, 1 ) ) * nPeso
         nPeso ++
         If nPeso == 8
            nPeso := 2
         EndIf
      Next
      If nCont < 11
         Resto := nCont
      Else
         Resto := ( nCont % 11 )
      EndIf
      If Resto == 1
         If DV_NNUM  == "9"
            DV_NNUM := "0"
         Else
            DV_NNUM := Str ( Val( DV_NNUM ) + 1, 1 )
         EndIf
         Loop
      ElseIf Resto == 0
         DV_NNUM += "0"
      Else
         Resto := 11 - Resto
         DV_NNUM += Str( Resto, 1 )
      EndIf
      Exit
   EndDo
Return (DV_NNUM)
Static Function BbBarraDb(B_Campo)
   Local nCont := 0
   Local cPeso := 2
   Local Resto
   Local Result
   Local DV_BARRA
   LOCAL i
   // Banco do Brasil
   For i := 43 To 1 Step -1
      nCont := nCont + ( Val( SUBSTR( B_Campo,i,1 )) * cPeso )
      cPeso := cPeso + 1
      If cPeso >  9
         cPeso := 2
      Endif
   Next
   Resto  := ( nCont % 11 )
   Result := ( 11 - Resto )
   Do Case
      Case Result == 10 .or. Result == 11
         DV_BARRA := "1"
         OtherWise
         DV_BARRA := Str(M->Result,1)
   EndCase
Return(DV_BARRA)
Static Function BbLdDv(cCampo)
   LOCAL i
   // Banco do Brasil
   nCont  := 0
   Peso   := 2
   For i := Len(cCampo) to 1 Step -1
      If Peso == 3
         Peso := 1
      Endif
      If Val(SUBSTR(cCampo,i,1))*Peso >= 10
         nVal  := Val(SUBSTR(Pedaco,i,1)) * Peso
         nCont := nCont+(Val(SUBSTR(Str(nVal,2),1,1))+Val(SUBSTR(Str(nVal,2),2,1)))
      Else
         nCont:=nCont+(Val(SUBSTR(Pedaco,i,1))* Peso)
      Endif
      Peso := Peso + 1
   Next
   Dezena  := Substr(Str(nCont,2),1,1)
   Resto   := ( (Val(Dezena)+1) * 10) - nCont
   If Resto   == 10
      cDigito := "0"
   Else
      cDigito := Str(Resto,1)
   EndIf
Return(cDigito)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³Ret_cBarra³ Autor ³ Fabio Briddi          ³ Data ³ 22/06/07 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Retorna Linha Digitavel, Linha Codigo Barras e Nosso Numero³±±
//±±³          ³ RN = Linha Digitavel                                       ³±±
//±±³          ³ CB = Codigo de Barras                                      ³±±
//±±³          ³ NN = Nosso Numero                                          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ IPSR020                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)
   LOCAL bldocnufinal := AllTrim(_cNossoNum)
   LOCAL blvalorfinal := strzero(nValor*100,10)
   LOCAL dvnn         := 0
   LOCAL dvcb         := 0
   LOCAL dv           := 0
   LOCAL NN           := ''
   LOCAL RN           := ''
   LOCAL CB           := ''
   LOCAL s            := ''
   Local dDtBase    := ctod("07/10/1997")
   Local cFatorVencto := ""
   //Calculo do Fator de Vencimento do Titulo
   cFatorVencto := Str(T_SE1->E1_VENCREA - dDtBase,4)
   // - Montagem do Nosso Numero
   If   xBanco = "001"
      snn  := bldocnufinal     // Nosso Numero
      dvnn := BbMod10(snn)    // Digito verificador no Nosso Numero
      NN   := BlDocNuFinal + AllTrim(dvnn)
      xDvNossoNum := AllTrim(dvnn)
   ElseIf  xBanco = "041"
      snn  := bldocnufinal     // Nosso Numero
      dvnn := Mod10_041(snn)    // Digito verificador no Nosso Numero
      //  _dvnn := Mod11_041(snn+AllTrim(Str(dvnn,1,0)))    // Digito verificador no Nosso Numero
      NN   := Mod11_041(snn+AllTrim(Str(dvnn,1,0)))
      //  NN   := BlDocNuFinal + AllTrim(Str(dvnn)) + AllTrim(Str(_dvnn))
      //  xDvNossoNum := AllTrim(Str(dvnn)) + AllTrim(Str(_dvnn))
      xDvNossoNum := Right(NN,2)
   ElseIf  xBanco = "237"
      snn  := bldocnufinal     // Nosso Numero
      dvnn := ModSaf(cCarteira + snn)  // Digito verificador no Nosso Numero
      NN   := cCarteira + BlDocNuFinal + AllTrim(dvnn)
      xDvNossoNum := AllTrim(dvnn)
   ElseIf xBanco = "341"
      snn  := xAgencia + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero
      dvnn := modulo10(snn)    // Digito verificador no Nosso Numero
      NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
      xDvNossoNum := AllTrim(Str(dvnn))
   EndIf
   // - MONTAGEM DOS DADOS PARA O CODIGO DE BARRAS
   If   xBanco = "001" // Banco do Brasil
      //Compor a barra sem o Digito verificador
      scb :=  "001"            + ;
      "9"              + ;
      cFatorVencto     + ;
      blvalorfinal     + ;
      bldocnufinal     + ;
      Left(xAgencia,4) + ;
      "0000"           + ;
      Left(xConta,4)   + ;
      xCartCob
      //Calculo do Digito do Codigo de Barras
      cDDV := BbBarraDv(scb)
      //Compor a barra com o Digito verificador
      CB   := "001"            + ;
      "9"              + ;
      cDDV             + ;
      cFatorVencto     + ;
      blvalorfinal     + ;
      bldocnufinal     + ;
      Left(xAgencia,4) + ;
      "0000"           + ;
      Left(xConta,4)   + ;
      xCartCob
   ElseIf  xBanco = "041" // Banrisul  
      M->LineDig  := ""
      M->nDigito  := ""
      M->Pedaco   := ""
      M->DV_BARRA := ""
      M->DDV_BARRA:= SPACE(2)
      M->B_Campo:= "0419"                            // posicoes 1 a 4 ( o quinto será calculado abaixo)
      M->B_Campo+= cFatorVencto                      // posicao 6 a 9
      M->B_Campo+= StrZero(  VAL(blvalorfinal)  , 10 )  // posicao 10 a 19
      M->B_Campo+= "2"                               // posicao 20
      M->B_Campo+= "1"                               // posicao 21
      M->B_Campo+= "0670"                            // posicao 22 a 25 cod agencia com 4 dig
      M->B_Campo+= Left(xCodCedente,7)                         // posicao 26 a 32 cdo cedente
      M->B_Campo+= substr(bldocnufinal,1,8)          // posicao 33 a 40 nosso numero
      M->B_Campo+= "40"                              // posicao 41 a 42 constante "40"
      BarraDDV() //calculo do  M->DDV_BARRA
      BarraDV()
      M->CodBarras := SubStr( M->B_Campo, 1, 4 ) + M->DV_BARRA + SubStr( M->B_Campo, 5 )
      //----------------------
      //cLivre:="21"                +;
      //"670"               +;
      //Left(xCodCedente,7) +;
      //bldocnufinal        +;
      //"40"  // era "041" até 04/07/18 leef - paulo machado
      //nDvCl1 := Mod10_041(cLivre)
      //cLivre := Mod11_041(cLivre+AllTrim(Str(nDvCl1)))
      //Compor a barra para calcular o DAC
      //cb   := "041"               +;
      //"9"                 +;
      //cFatorVencto        +;
      //blvalorfinal        +;
      //cLivre
      //Calculo do Digito do Codigo de Barras
      //cDDV := BbBarraDv(cb)
      //Compor a barra com o Digito verificador
      //cb   := "041"               +;
      //"9"                 +;
      //cDDV                +;
      //cFatorVencto        +;
      //blvalorfinal        +;
      //cLivre
      CB  :=M->CodBarras
      cDDV:=substr(m->codBarras,5,1)
   ElseIf  xBanco = "237" // Bradesco
      // campo livre
      //             agencia   carteira     nosso nro      conta        zero
      //               4     +    2      +    11      +    7          +  1  = 25
      cCamLiv237 := cAgencia + cCarteira + _cNossoNum + "00" + cConta + "0"
      //       banco   moeda    fator vc      valor         agencia   carteira     nosso nro      conta        zero
      //        3    +  1  +      4       +   10         +    4     +    2      +    11      +    7          +  1
      scb  := cBanco + "9" + cFatorVencto + blvalorfinal + cAgencia + cCarteira + _cNossoNum + "00" + cConta + "0"
      dvcb := mod11CB(scb) //digito verificador do codigo de barras
      CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
   ElseIf  xBanco = "341" // Itau
      scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + cAgencia + cConta + cDacCC + "000"
      dvcb := mod11CB(scb) //digito verificador do codigo de barras
      CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)
   EndIf
   // - Montagem da Linha Digitavel
   If   xBanco = "001" // Banco do Brasil
      nDigito := ""
      Pedaco  := ""
      //Primeiro Campo
      //Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
      Pedaco  := Substr(CB,01,03) + Substr(CB,04,01) + Substr(CB,20,5)
      cDigito := BbLdDv(Pedaco)
      cCampo1 :=  Substr(CB,1,3) + Substr(CB,4,1) + Substr(CB,20,1) + "." +;
      Substr(CB,21,4) + cDigito + Space(2)
      //Segundo Campo
      Pedaco  := Substr(CB,25,10)
      nDigito := BbLdDv(Pedaco)
      cCampo2 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
      //Terceiro Campo
      Pedaco  := Substr(CB,35,10)
      nDigito := BbLdDv(Pedaco)
      cCampo3 := Substr(Pedaco,1,5) + "." + Substr(Pedaco,6,5) + cDigito + Space(2)
      //Quarto Campo
      cCampo4 := cDDV + Space(2)
      //Quinto Campo
      cCampo5  := cFatorVencto + blvalorfinal
      RN := cCampo1 + cCampo2 + cCampo3 + cCampo4 + cCampo5
   ElseIf  xBanco = "041" // Banrisul   
   
      //srn := xBanco + "921670"
      //dv1:= AllTrim(Str(mod10_041(srn)))
      //srn := Left(xCodCedente,7) + Left(xNossoNum,3)
      //dv2 := AllTrim(Str(mod10_041(srn)))
      //srn := Right(xNossoNum,5) + "041" + Right(cb,2)
      //dv3 := AllTrim(Str(mod10_041(srn)))
      //Campo1 := xBanco + "92.1670" + dv1
      //Campo2 := Left(xCodCedente,5) + "." + SubStr(xCodCedente,6,2) + Left(xNossoNum,3) + dv2
      //Campo3 := Right(xNossoNum,5) + "." + "041" + Right(cb,2) + dv3
      //Campo4 := cDDV + "  " + cFatorVencto + StrZero((nValor * 100),10)
      //RN := Campo1 + " " + Campo2 + " " + Campo3 + "  " + Campo4
      nValSe1     :=nValor
      M->FatorVcto:=cFatorVencto
      MontaLinha()
      RN:=m->LineDig
   ElseIf  xBanco = "237" // Bradesco
      // campo livre
      //             agencia   carteira     nosso nro      conta        zero
      //               4     +    2      +    11      +    7          +  1  = 25
      //  cCamLiv237 := cAgencia + cCarteira + _cNossoNum + "00" + cConta + "0"
      //                      9999        99      99999999999    99    99999     9
      //
      // primeiro campo
      srn := cBanco + "9" + cAgencia + SubStr(cCarteira,1,1)
      dv := modulo10(srn)
      RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
      // segundo campo
      srn := SubStr(cCarteira,2,1) + SubsTr(bldocnuFinal,1,9) // posicao 6 a 15 do campo livre
      dv := modulo10(srn)
      RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
      // terceiro campo - faltava dois zeros a esquerda da conta
      srn := SubsTr(bldocnuFinal,10,2) + "00" + cConta + "0"         // posicao 16 a 25 do campo livre
      dv := modulo10(srn)
      RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
      RN := RN + AllTrim(Str(dvcb)) + ' '
      RN := RN + cFatorVencto + StrZero((nValor * 100),10)
   ElseIf  xBanco = "341" // Itau
      srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
      dv := modulo10(srn)
      RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
      srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(cAgencia,1,3) // posicao 6 a 15 do campo livre
      dv := modulo10(srn)
      RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
      srn := SubsTr(cAgencia,4,1) + cConta + cDacCC + "000" // posicao 16 a 25 do campo livre
      dv := modulo10(srn)
      RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
      RN := RN + AllTrim(Str(dvcb)) + ' '
      RN := RN + cFatorVencto + StrZero((nValor * 100),10)
   EndIf
Return({CB,RN,NN})
///*
//--------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------
//*/
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡ao    ³ ENVMAIL  ³ Autor ³ Fabio Briddi          ³ Data ³ 27/07/2007 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Envia e-mail.                                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ IPS                                           ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function EnvMail(cArq)
   Local cServer   := ALLTRIM(GETMV("MV_RELSERV"))
   Local cAccount  := ALLTRIM(GETMV("MV_RELACNT"))
   Local cPassword := ALLTRIM(GETMV("MV_RELPSW"))
   Local lAuth     := GETMV("MV_RELAUTH")
   Local cAssunto  := "Boleto Bancário - Indústria Petroquímica do Sul"
   Local cMensagem := ""
   Local cEmailTo  := xEmailTo //"br_denis@yahoo.com.br; denis.lacerda@microsiga.com.br; flavio.saldanha@ips.ind.br " //
   Local lResult   := .F.
   Local cError    := ""
   Local cEmailFrom:= ALLTRIM(GETMV("MV_RELACNT"))
   Local cCRLF     := Chr(13) + Chr(10)
   cMensagem := 'Envio de Boleto Bancário' + cCRLF
   cMensagem += '' + cCRLF
   cMensagem += '' + cCRLF
   cMensagem += 'Aviso Legal' + cCRLF
   cMensagem += '' + cCRLF
   cMensagem += '' + cCRLF
   cMensagem += 'Esta mensagem eletrônica pode conter informações privilegiadas e/ou confidenciais, ' + cCRLF
   cMensagem += 'portanto fica o seu receptor notificado de que qualquer disseminação, distribuição ou ' + cCRLF
   cMensagem += 'cópia não autorizada é estritamente proibida. Se você entende que recebeu esta mensagem ' + cCRLF
   cMensagem += 'indevidamente ou por engano, por favor informe este fato ao remetente e a apague de seu computador.' + cCRLF
   CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult
   If lResult .And. lAuth
      lResult := MailAuth(cAccount,cPassword)
      If !lResult
         GET MAIL ERROR cError
         Conout("Erro de autenticacao "+cError)
         Return Nil
      Endif
   Else
      If !lResult
         GET MAIL ERROR cError
         Conout("Erro de conexao com servidor SMTP "+cError)
         Return Nil
      Endif
   EndIf
   aArqTxt := {}
   AADD(aArqTxt,cArq)
   // Alert("Operando em modo TESTE! O email está sendo enviado para Denis (Sigasul) e  Flavio Saldanha (IPS)")
   If lResult
      SEND MAIL FROM cAccount;
      TO cEmailTo;
      SUBJECT cAssunto;
      BODY cMensagem;
      ATTACHMENT aArqTxt[1];
      RESULT lResult
      If !lResult
         GET MAIL ERROR cError
         Conout("Erro no envio do e-mail  " + cError)
         Alert("Erro no envio do e-mail!")
      Else
         Alert("E-mail Enviado!")
      Endif
      DISCONNECT SMTP SERVER
   Else
      Conout('Ocorreu um erro durante o envio do Email!')
   EndIf
   ///*
   //If File(cArq)
   //Delete File (cArq)
   //EndIf
   //*/
Return(lResult)
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³IPSR020   ºAutor  ³Microsiga           º Data ³  03/18/09   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³                                                            º±±
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ AP                                                        º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function Anexa(cAttach)
   Local cMask := PadR('PDF (*.pdf)',27) + '|*.pdf|' + PadR('Todos (*.*)',27)+ '|*.*|'
   Private cPATH
   cAttach := cGetFile ( cMask , 'Selecione o Arquivo', 1, '\PETRO', .F., GETF_LOCALHARD )
   //cPATH := cGetFile ( cMask , 'Selecione o Arquivo', 1, '\PETRO', .F., GETF_NOCHANGEDIR)
Return()   

// *****************************************************************************************
//  Leef Tecnologia - Paulo Machado - 04/07/18
// *****************************************************************************************
Static Function BarraDDV() //Calculo do Duplo Digito Verificador do Codigo de Barras  (NOVO)
   // Paulo Machado - Leef Tecnologia - 08/04/18
   // calculo dos digitos de controle do campo livre (posicoes 43 e 44)
   // conforme manual CobrancaEletronicaBanrisul_pdr400_vrs15072015_ed06
   // paginas 30 e seguintes
   Local i
   Local vAcum:=0
   Local vNum
   Local vPeso:=2
   local vraiz1:=alltrim(substr(m->b_campo,19,24))
   local vraiz2:=""
   // calculo pelo modulo 10
   For i := Len( vraiz1 ) To 1 Step -1
      vNum:=val(substr(vraiz1,i,1))*vpeso
      if vNum>9
         vNum-=9
      endif
      vacum+=vNum
      vpeso:=if(vPeso==2,1,2)
   next
   if vacum<10
      vpdig:=str(vacum,1,0)
   else
      resto:=vacum%10
      vpdig:=if(resto==0,"0",str(10-resto,1,0))
   endif
   // calcular o segundo digito verificador...
   // calculo atraves do modulo 11
   vraiz2:=vraiz1+vpdig
   While .t.
      vacum:=0
      vPeso   := 2
      For i := Len( vraiz2 ) to 1 Step -1
         vnum:=Val( SubStr( vraiz2, i, 1 ) ) * vpeso
         vpeso ++
         If vPeso == 8
            vPeso := 2
         EndIf
         vacum+=vnum
      Next
      resto:=vacum%11
      if vacum<11
         vsdig:=str(vacum,1,0)
      endif
      if resto==1
         if vpdig=="9"
            vpdig:="0"
         else
            vpdig:=str(val(vpdig)+1,1,0)
         endif
         vraiz2:=vraiz1+vpdig
         loop
      elseif resto==0
         vsdig:="0"
         exit
      endif
      vsdig:=str(11-resto,1,0)
      exit
   enddo
   m->b_campo:=alltrim(m->b_campo)+vpdig+vsdig
Return
//Calculo do Digito do Codigo de Barras
Static Function BarraDV()
   Local i
   // calculo atraves do modulo 11
   M->nCont := 0
   M->nPeso := 2
   For i := 43 To 1 Step -1
      M->nCont += Val( SubStr( M->B_Campo, i, 1 ) ) * M->nPeso
      M->nPeso ++
      If M->nPeso >  9
         M->nPeso := 2
      EndIf
   Next
   If M->nCont < 11
      M->Resto := M->nCont
   Else
      M->Resto  := ( M->nCont % 11 )
   EndIf
   M->Result := ( 11 - M->Resto )
   If M->Result == 0 .or. M->Result == 1 .or. M->Result > 9
      M->DV_BARRA := "1"
   Else
      M->DV_BARRA := Str( M->Result, 1 )
   EndIf
Return                                                                            
//Montagem da Linha Digitavel                                  |
Static Function MontaLinha()
   M->LineDig := ""
   M->nDigito := ""
   M->Pedaco  := ""
   //Atenção: Acrescentar aqui os codigos dos demais bancos
   M->LineDig := ""
   M->nDigito := ""
   M->Pedaco  := ""
   //Primeiro Campo
   //Codigo do Banco + Moeda + 5 primeiras posições do campo livre do Cod Barras
   M->Pedaco := Substr(M->CodBarras,01,03) + Substr(M->CodBarras,04,01) + Substr(M->CodBarras,20,5)
   DV_LINHA()
   M->LineDig := Substr(M->CodBarras,1,3)+Substr(M->CodBarras,4,1)+Substr(M->CodBarras,20,1)+"."+;
   Substr(M->CodBarras,21,4) + M->nDigito + Space(2)
   //Segundo Campo
   M->Pedaco  := Substr(M->CodBarras,25,10)
   DV_LINHA()
   M->LineDig := M->LineDig+Substr(M->Pedaco,1,5)+"."+Substr(M->Pedaco,6,5)+;
   M->nDigito+Space(2)
   //Terceiro Campo
   M->Pedaco  := Substr(M->CodBarras,35,10)
   DV_LINHA()
   M->LineDig := M->LineDig + Substr(M->Pedaco,1,5)+"."+Substr(M->Pedaco,6,5)+;
   M->nDigito+Space(2)
   //Quarto Campo
   M->LineDig := M->LineDig + DV_BARRA + Space(2)
   //Quinto Campo
   M->LineDig  := M->LineDig + M->FatorVcto + StrZero(Round((nValSE1*100),2),10)
Return
//Calculo do Digito da Linha Digitavel
Static Function DV_LINHA()
   Local i
   nCont  := 0
   Peso   := 2
   For i := Len(M->Pedaco) to 1 Step -1
      If M->Peso == 3
         M->Peso := 1
      Endif
      If Val(SUBSTR(M->Pedaco,i,1))*M->Peso >= 10
         nVal  := Val(SUBSTR(M->Pedaco,i,1)) * M->Peso
         nCont := nCont+(Val(SUBSTR(Str(nVal,2),1,1))+Val(SUBSTR(Str(nVal,2),2,1)))
      Else
         nCont:=nCont+(Val(SUBSTR(M->Pedaco,i,1))* M->Peso)
      Endif
      M->Peso := M->Peso + 1
   Next
   M->Dezena  := Substr(Str(nCont,2),1,1)
   M->Resto   := ( (Val(Dezena)+1) * 10) - nCont
   If M->Resto   == 10
      M->nDigito := "0"
   Else
      M->nDigito := Str(M->Resto,1)
   Endif
Return
//********************************************************************************
