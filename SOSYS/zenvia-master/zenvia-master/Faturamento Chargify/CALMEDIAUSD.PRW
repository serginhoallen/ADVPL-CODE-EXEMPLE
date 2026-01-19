#INCLUDE 'protheus.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// ---------------------------------------------------------------------------------------- //
// SOSYS BUSINESS INSIGHT                                                                   //
// Fonte: CALMEDIAUSD.PRW                                                                   //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                          //
// ---------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                      //
// Data......: 24/06/2021                                                                   //
// Objetivo..: Programa tem o objetivo de realizar o cálculo de  média  sobre  taxa         //
//             de moeda passada no parâmetro.                                               //
//                                                                                          //
//             Parâmetro: MED_DOLAR                                                         //
//             Descrição: Parâmetros para realizar o cálculo da média de moedas             //
//             Exemplo de preechimento do parâmetro                                         //
//                                                                                          // 
//             MED_DOLAR := 0|0|0|0|2|1|                                                    //
//                                                                                          //  
//             Parâmetro 1 - Mês a ser considerado para Cálculo da Média                    // 
//                           0 = Indica mês anterior ao atual                               //
//                           1 = Indica mês atual                                           //
//                           2 = Mês e Ano indicado para ser considerado                    //
//                               Quando esse  parâmetro  for = a 2, o  parâmetro  3  deverá // 
//                               conter o mês e o parâmetro 4 deverá conter  o  ano  a  ser //
//                               considerado.                                               //
//                               Exemplo ....|04|2015|....                                  //
//             Parametro 2 - Retroceder ou Postergar dia não útil                           //    
//                           0 = Retrocede a data para o dia útil anterior caso a data seja //
//                               um sábado, domingo ou feriado.                             //
//                           1 = Posterga a data recebida para o próximo dia útil           //
//                               caso a data seja um sábado, domingo ou feriado.            //
//             Parâmetro 3 - Informar nesse parâmetro o mês que o programa deverá  utilizar //
//                           para realizar o cálculo. Para que esse parâmetro seja conside- //
//                           rado, o primeiro parâmetro deverá obrigatoriamente ser  preen- //
//                           chido com o numeral 2.                                         //
//             Parâmetro 4 - Informar nesse parâmetro o ano que o programa deverá  utilizar //
//                           para realizar o cálculo. Para que esse parâmetro seja conside- // 
//                           rado, o primeiro parâmetro deverá obrigatoriamente ser  preen- //
//                           chido com o numeral 2.                                         //
//             Parâmetro 5 - Indica qual a moeda que deverá ser utilizada para o cálculo da //
//                           média.                                                         // 
//                           Se informado com C, indica que o programa irá utilizar a moeda //
//                           cadastrada no Contrato do Cliente.                             //
//             Parâmetro 6 - Indica o tipo de retorno do resultado onde 1 o programa retor- //
//                           nará a média calculada e 2, será retornado o array com as  in- //
//                           formações que poderão ser utilizadas para  cálculo  posterior- //
//                           men.                                                           //
// ---------------------------------------------------------------------------------------- //    

User Function CALMEDIAUSD(pCodMoeda)

   Local cRetCal := 0

   Private aQualMesAno  := {"X - Selecionar", "0 - Mês Anterior ao Atual", "1 - Mês Atual", "2 - Informar Mês/Ano"}
   Private aRetroceder  := {"X - Selecionar", "0 - Retroceder Sábados, Domingos e Feriados", "1 - Postergar Sábados, Domingos e Feriados"}
   Private aMesInforma  := {"X - Selecionar", "01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12"}
   Private aMoeda       := {"X - Selecionar", "1 - REAL", "2 - DOLAR", "3 - UFIR", "4 - EURO", "5 - IENE", "6 - LIBRA", "7 - PESO MEXICANO", "8 - PESO COLOMBIANO", "9 - PESO CHILENO", "C - CONTRATO"}
   Private aSaida       := {"X - Selecionar", "1 - Média", "2 - Array"}
   Private cQualAno	    := Space(04)
   Private cContrato    := Space(17)
   Private cComboBx1
   Private cComboBx2
   Private cComboBx3
   Private cComboBx4
   Private cComboBx5
   Private cResultado   := ""
   Private oGet1
   Private oGet2   
   Private oMemo1
   Private lMedDolar    := .F.   
   Private lParTela     := .F.
   Private oFont10      := TFont():New("Courier New",8, 24,.F.,.T.,5,.T.,5,.T.,.F.)

   Private oDlg

   If pCodMoeda == Nil 
      pCodMoeda := 0
   Endif    

   If pCodMoeda == 0
      DEFINE MSDIALOG oDlg TITLE "Cálculo de Média de Taxas de Moedas" FROM C(178),C(181) TO C(455),C(847) PIXEL

      @ C(004),C(005) Say "Mês/Ano a ser considerado para cálculo"               Size C(100),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(004),C(143) Say "Resultado"                                            Size C(028),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(027),C(005) Say "Retroceder ou Postergar Sábados, Domingos e Feriados" Size C(137),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(050),C(005) Say "Mês"                                                  Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(050),C(108) Say "Ano"                                                  Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(073),C(005) Say "Moeda a ser utilizada para cálculo"                   Size C(081),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(096),C(005) Say "Tipo de resultado para retorno do cálculo"            Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg
      @ C(073),C(092) Say "Nº Contrato"                                          Size C(044),C(008) COLOR CLR_BLACK PIXEL OF oDlg

      @ C(014),C(005) ComboBox cComboBx1  Items aQualMesAno Size C(133),C(010) PIXEL OF oDlg
      @ C(037),C(005) ComboBox cComboBx2  Items aRetroceder Size C(133),C(010) PIXEL OF oDlg
      @ C(059),C(005) ComboBox cComboBx3  Items aMesInforma Size C(098),C(010) PIXEL OF oDlg
      @ C(059),C(108) MsGet    oGet1      Var   cQualAno    Size C(029),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
      @ C(082),C(005) ComboBox cComboBx4  Items aMoeda      Size C(081),C(010) PIXEL OF oDlg
      @ C(082),C(091) MsGet    oGet2      Var   cContrato   Size C(046),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
      @ C(105),C(004) ComboBox cComboBx5  Items aSaida      Size C(133),C(010) PIXEL OF oDlg
      @ C(121),C(005) CheckBox oCheckBox1 Var lMedDolar     Prompt "Utilizar dados da MED_DOLAR: " + SuperGetMV("MED_DOLAR", .F. , "0|0|0|0|C|1|") Size C(131),C(008) PIXEL OF oDlg
      @ C(121),C(143) CheckBox oCheckBox2 Var lParTela      Prompt "Utilizar parâmetros da tela" Size C(079),C(008) PIXEL OF oDlg
      @ C(014),C(143) GET      oMemo1     Var cResultado    MEMO Size C(185),C(101) Font oFont10 PIXEL OF oDlg

      @ C(120),C(249) Button "Calcular" Size C(037),C(012) PIXEL OF oDlg ACTION( RodaCalculo() )
      @ C(120),C(291) Button "Voltar"   Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

      ACTIVATE MSDIALOG oDlg CENTERED 

   Else
      
      cRetCal := U_RodaCalculo(pCodMoeda)

   Endif   

Return(cRetCal)

// Função que calcula a média conforme parâmetros
User Function RodaCalculo(pCodMoeda)

   Local cSql         := ""
   Local nContar      := 0
   Local cParametros  := SuperGetMV("MED_DOLAR", .F. , "0|0|0|0|C|1|")
   Local dDataInicial := Ctod("  /  /    ")
   Local dDataFinal   := Ctod("  /  /    ")
   Local nTotalDias   := 0
   Local nSomaTX      := 0
   Local nValorTaxa   := 0
   Local aDatasTaxa   := {}
   Local pMoeda       := U_P_CORTA(cParametros, "|", 5)
   Local pNomeMoeda   := "REAL|DOLAR|UFIR|EURO|IENE|LIBRA|PESO MEXICANO|PESO COLOMBIANO|PESO CHILENO|"

   If pCodMoeda == Nil 
      pCodMoeda := 0
   Endif    

   // Limpa resultado anterior
   cResultado   := ""

   If lParTela == .T. .And. lMedDolar == .T.
      MsgAlert("Selecione apenas umas das alternativas." + chr(13) + chr(10) + ;
               "Utilizar dados da MED_DOLAR"             + chr(13) + chr(10) + ;
               "ou"                                      + chr(13) + chr(10) + ;
               "Utilizar parâmetros da Tela", "ATENÇÃO!")
      Return(.T.)
   Endif

   If pCodMoeda == 0
   
      // Carrega cParametros conforme informação dos dados da tela
      If lParTela == .T.
 
         If Substr(cComboBx1,01,01) == "X"
            MsgAlert("Mês/Ano a ser considerado para cálculo não foi selecionado. Verifique!", "Atenção!")
            Return(.T.)
         Endif

         If Substr(cComboBx2,01,01) == "X"
            MsgAlert("Retroceder/Postergar não foi selecionado. Verifique!", "Atenção!")
            Return(.T.)
         Endif

         If Substr(cComboBx1,01,01) == "2"
            If Substr(cComboBx3,01,01) == "X"
               MsgAlert("Mês a ser considerado não foi selecionado. Verifique!", "Atenção!")
               Return(.T.)
            Endif
            If Empty(Alltrim(cQualAno))   
               MsgAlert("Ano a ser considerado não foi informado. Verifique!", "Atenção!")
               Return(.T.)
            Endif
         Endif   

         If Substr(cComboBx4,01,01) == "X"
            MsgAlert("Moeda a ser calculada não foi selecionada. Verifique!", "Atenção!")
            Return(.T.)
         Endif

         If Substr(cComboBx4,01,01) == "C"
            pMoeda := "0"
            If Empty(Alltrim(cContrato))
               MsgAlert("Contrato a ser pesquisado não foi informado. Verifique!", "ATEWNÇÃO!")
               Return(.T.)
            Else

               pMoeda := psqContrato(cContrato)
            
               If U_P_CORTA(pMoeda, ":", 1) == "ERRO"
                  MsgAlert(pMoeda)
                  Return(.T.)
               Else
                  msgalert(pMoeda)
                  pMoeda := INT(VAL(pMoeda))
               Endif

            Endif
      
         Else
         
            pMoeda := Substr(cComboBx4,01,01)

         Endif

         If Substr(cComboBx5,01,01) == "X"
            MsgAlert("Saída do resultado não foi selecionada. Verifique!", "Atenção!")
            Return(.T.)
         Endif

         cParametros := Substr(cComboBx1,01,01)                                           + "|" + ; // 01 - Qual mês/ano a ser considerado
                        Substr(cComboBx2,01,01)                                           + "|" + ; // 02 - Retroceder/Postergar
                        IIF(Substr(cComboBx1,01,01) == "2", Substr(cComboBx3,01,02), "0") + "|" + ; // 03 - Mês informado
                        IIF(Substr(cComboBx1,01,01) == "2", Alltrim(cQualAno), "0")       + "|" + ; // 04 - Ano informado
                        Substr(cComboBx4,01,01)                                           + "|" + ; // 05 - Moeda a ser calculada
                        Substr(cComboBx5,01,01)                                           + "|"     // 06 - Tipo de Retorno

      Endif

      If lMedDolar == .T.
         cParametros  := SuperGetMV("MED_DOLAR", .F. , "0|0|0|0|C|1|")
         If U_P_CORTA(cParametros, "|", 5) == "C"
            If Empty(Alltrim(cContrato))
               MsgAlert("Informe o nº do Contrato a ser utilizado para pesquisa. Verifique!", "ATENÇÃO!")
               Return(.T.)
            Else

               pMoeda := psqContrato(cContrato)
            
               If U_P_CORTA(pMoeda, ":", 1) == "ERRO"
                  MsgAlert(pMoeda)
                  Return(.T.)
               Else
                  pMoeda :=  Alltrim(U_P_CORTA((pMoeda + ":"), ":", 2))
               Endif
            Endif   
         Endif 
      Endif   

   Else

      cParametros := SuperGetMV("MED_DOLAR", .F. , "0|0|0|0|C|1|")   
      pMoeda      := Alltrim(Str(pCodMoeda))

   Endif   

   // Prepara datas de pesquisa conforme parametrização
   Do CASE
      
      // 0 = Pesquisa taxas do mês anterior ao atual
      Case U_P_CORTA(cParametros, "|" , 1) == "0"
           _Dia         := 1
           _Mes         := IIF((Month(Date()) - 1) == 0, 12, (Month(Date()) - 1))
           _Ano         := IIF((Month(Date()) - 1) == 0, Year(Date()) - 1, Year(Date()))
           dDataInicial := Ctod(Strzero(_Dia,2) + "/" + Strzero(_Mes,2) + "/" + Strzero(_Ano,4))
           dDataFinal   := Lastday(dDataInicial,0)
           dDtaInicial  := Strzero(_Ano,4) + Strzero(_Mes,2) + Strzero(_Dia,02)
           dDtaFinal    := Strzero(Year(dDataFinal),4) + Strzero(Month(dDataFinal),2) + Strzero(Day(dDataFinal),2)

      // 1 = Pesquisa taxas do mês atual
      Case U_P_CORTA(cParametros, "|" , 1) == "1"
           dDataInicial := Ctod("01/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
           dDataFinal   := Date()
           dDtaInicial  := Strzero(Year(Date()),4) + Strzero(Month(Date()),2) + "01"
           dDtaFinal    := Strzero(Year(Date()),4) + Strzero(Month(Date()),2) + Strzero(Day(Date()),2)
   
      // 2 = Pesquisa taxas do mês atual
      Case U_P_CORTA(cParametros, "|" , 1) == "2"
           _Dia         := "01"
           _Mes         := Strzero(INT(VAL(U_P_CORTA(cParametros, "|", 3))),2)
           _Ano         := Strzero(INT(VAL(U_P_CORTA(cParametros, "|", 4))),4)
           dDataInicial := Ctod("01/" + U_P_CORTA(cParametros, "|", 3) + "/" + U_P_CORTA(cParametros, "|", 4))
           dDataFinal   := Lastday(dDataInicial,0)
           dDtaInicial  := _Ano + _Mes + _Dia
           dDtaFinal    := Strzero(Year(dDataFinal),4) + Strzero(Month(dDataFinal),2) + Strzero(Day(dDataFinal),2)
      
      OtherWise
           _Dia         := 1
           _Mes         := IIF((Month(Date()) - 1) == 0, 12, (Month(Date()) - 1))
           _Ano         := IIF((Month(Date()) - 1) == 0, Year(Date()) - 1, Year(Date()))
           dDataInicial := Ctod(Strzero(_Dia,2) + "/" + Strzero(_Mes,2) + "/" + Strzero(_Ano,4))
           dDataFinal   := Lastday(dDataInicial,0)
           dDtaInicial  := Strzero(_Ano,4) + Strzero(_Mes,2) + Strzero(_Dia,02)
           dDtaFinal    := Strzero(Year(dDataFinal),4) + Strzero(Month(dDataFinal),2) + Strzero(Day(dDataFinal),2)
   EndCase

   // Select que pesquisa os valores para cálculo
   If Select("T_SM2") > 0
      T_SM2->( dbCloseArea() )
   EndIf
      
   cSql := ""
   cSql := "SELECT M2_DATA,"
   cSql += "       DATEPART(weekday, M2_DATA) AS DIA_DA_SEMANA,"
   cSql += "       CASE"
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 1 THEN 'DOMINGO'"
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 2 THEN 'SEGUNDA'"
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 3 THEN 'TERCA'  "
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 4 THEN 'QUARTA' "
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 5 THEN 'QUINTA' "
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 6 THEN 'SEXTA'  "
   cSql += "          WHEN DATEPART(weekday, M2_DATA) = 7 THEN 'SABADO' "
   cSql += "       END AS NOME_DIA_SEMANA,"
   cSql += "       M2_MOEDA1,"
   cSql += "       M2_MOEDA2,"
   cSql += "       M2_MOEDA3,"
   cSql += "       M2_MOEDA4,"
   cSql += "       M2_MOEDA5,"
   cSql += "       M2_MOEDA6,"
   cSql += "       M2_MOEDA7,"
   cSql += "       M2_MOEDA8,"
   cSql += "       M2_MOEDA9 "
   cSql += "  FROM " + RetSqlName("SM2")
   cSql += " WHERE M2_DATA   >= '" + dDtaInicial + "'"
   cSql += "   AND M2_DATA   <= '" + dDtaFinal   + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " ORDER BY M2_DATA"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SM2", .T., .T. )

   T_SM2->( DbGoTop() )

   WHILE !T_SM2->( EOF() )

      __Data := Ctod(Substr(T_SM2->M2_DATA,07,05) + "/" + ;
                     Substr(T_SM2->M2_DATA,05,02) + "/" + ;
                     Substr(T_SM2->M2_DATA,01,04)) 

      // Captura o valor da taxa conforme moeda parametrizada
      Do Case
         Case pMoeda == "1"
              nValorTaxa := T_SM2->M2_MOEDA
         Case pMoeda == "2"
              nValorTaxa := T_SM2->M2_MOEDA2
         Case pMoeda == "3"
              nValorTaxa := T_SM2->M2_MOEDA3
         Case pMoeda == "4"
              nValorTaxa := T_SM2->M2_MOEDA4
         Case pMoeda == "5"
              nValorTaxa := T_SM2->M2_MOEDA5
         Case pMoeda == "6"
              nValorTaxa := T_SM2->M2_MOEDA6
         Case pMoeda == "7"
              nValorTaxa := T_SM2->M2_MOEDA7
         Case pMoeda == "8"
              nValorTaxa := T_SM2->M2_MOEDA8
         Case pMoeda == "9"
              nValorTaxa := T_SM2->M2_MOEDA9
      EndCase

      // Verifica se data é um sábado, domingo ou feriado
      cValidaData := DataValida(__Data, INT(VAL(U_P_CORTA(cParametros, "|", 3))))

      // Verifica se data deve ser considerada no cálculo
      cConsidera  := IIF(cValidaData == __Data, "S", "N")

      // Acumula Valores para cálculo da média da moeda parametrizada
      If cConsidera == "S"
         nTotalDias := nTotalDias + 1
         nSomaTX    := nSomaTX + nValorTaxa
      Endif

      // Carrega o array aDataTaxa
      aAdd( aDatasTaxa, {__Data                ,; // 01 - Data da taxa
                         T_SM2->DIA_DA_SEMANA  ,; // 02 - Numeral do dia da Semana
                         T_SM2->NOME_DIA_SEMANA,; // 03 - Nome dia da Semana 
                         nValorTaxa            ,; // 04 - Valor da Taxa da Moeda parametrizada
                         cConsidera            }) // 05 - Indica se considera para o cálculo da média
      T_SM2->( DbSkip() )

   ENDDO   

   If pCodMoeda == 0

      nMediaTaxa := nSomaTX / nTotalDias
   
      cResultado := "Moeda: " + U_P_CORTA(pNomeMoeda, "|", INT(VAL(pMoeda))) + CHR(13) + CHR(10) + ;
                    "Mês/Ano: " + Strzero(Month(dDataInicial),2) + "/" + Strzero(Year(dDataInicial),4) + CHR(13) + CHR(10) + ;
                    "Qtd Dias Úteis: " + Strzero(nTotalDias,2) + " Dias" + CHR(13) + CHR(10) + ;
                    "Soma das Taxas: " + Alltrim(Str(nSomaTX)) + CHR(13) + CHR(10) + ;
                    "Média da Moeda: " + Alltrim(Str(nMediaTaxa))

      If U_P_CORTA(cParametros, "|", 6) == "1" 
         cRetorno := nMediaTaxa
      Else
         cRetorno := aDatasTaxa

         cResultado := ""
         nSomaTX    := 0
         nTotalDias := 0

         For nContar = 1 to Len(aDatasTaxa)
             If aDatasTaxa[nContar,05] == "S"
                nTotalDias := nTotalDias + 1
                nSomaTX    := nSomaTX    + aDatasTaxa[nContar,4]
             Endif

             cResultado := cResultado + Dtoc(aDatasTaxa[nContar,01])            + " " + ;
                                        Alltrim(Str(aDatasTaxa[nContar,02]))    + " " + ;
                                        Padr(Alltrim(aDatasTaxa[nContar,03]),8) + " " + ;
                                        Padr(Alltrim(Str(aDatasTaxa[nContar,4])),10)  + " " + ;
                                        aDatasTaxa[nContar,05]                  + Chr(10) + Chr(13) 
         Next nContar

         If !Empty(Alltrim(cResultado))
            cResultado := cResultado + chr(13) + chr(10)
            cResultado := cResultado + "Total de Dias Úteis: " + Alltrim(Str(nTotalDias)) + chr(13) + chr(10) + ;
                                       "Soma das Taxas.....: " + Alltrim(Str(nSomaTX))    + chr(13) + chr(10) + ;
                                       "Média da Taxa......: " + Alltrim(Str(nSomaTX / nTotalDias))
         Endif
   
      Endif      

   Else   

      cRetorno := nSomaTX / nTotalDias

   Endif   

Return(cRetorno)

// Função que pesquisa o contrato passado no parâetro
Static Function psqContrato(cContrato)

   Local cSql     := ""
   Local cRetorno := ""

   If Empty(Alltrim(cContrato))
      Return("ERRO:Contrato não informado para pesquisa. Verifique")
   Endif

   // Pesquisa o Contrato para capturar a moeda a ser utilizada para o cálculo da média da taxa
   If Select("T_SZ1") > 0
      T_SZ1->( dbCloseArea() )
   EndIf
      
   cSql := ""
   cSql := "SELECT Z1_FILIAL,"
   cSql += "       Z1_CODIGO,"
   cSql += "       Z1_MOEDA  "
   cSql += "  FROM " + RetSqlName("SZ1")
   cSql += " WHERE Z1_CODIGO = '" + Alltrim(cContrato) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"      
           
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SZ1", .T., .T. )
      
   If T_SZ1->( EOF() )
      Return("ERRO:Contrato informado não localizdo.")
   Endif   
      
   If T_SZ1->Z1_MOEDA == 0
      Return("ERRO:Moeda não definida para esse contrato.")
   Endif   

   cRetorno := "SUCESSO:" + Alltrim(Str(T_SZ1->Z1_MOEDA))

Return(cRetorno)
