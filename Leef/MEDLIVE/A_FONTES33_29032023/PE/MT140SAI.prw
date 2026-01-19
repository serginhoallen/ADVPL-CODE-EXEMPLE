//{IX} ================================================================================
//{IX} 000019 = User function MT140SAI()
//{IX} 000113 = Static Function sfCheckSB1()
//{IX} 000144 = Static Function gerarAgendamento(nInOpcX, cInNFiscal, cInSerie, cInA100For, cInLoja, nInOpcA)
//{IX} ================================================================================
#Include "protheus.ch"
#Include "TOPCONN.CH"
#Include "TOTVS.CH"
#include "TBICONN.ch"
#include 'parmtype.ch'
///*/{Protheus.doc} MT140SAI
////Ponto de entrada depois de Incluir/Alterar uma Prenota.
//@author Marcelo Alberto Lauschner
//@since 24/06/2018
//@version 1.0
//@return Nil
//@type function
///*/
User function MT140SAI()
   Local aAreaOld := GetArea()
   Local nInOpcX  := ParamIxb[1]  // 2=Visual 3=Inclui 4=Altera 5=Exclui
   Local cInNFiscal := ParamIxb[2]
   Local cInSerie := ParamIxb[3]
   Local cInA100For := ParamIxb[4]
   Local cInLoja  := ParamIxb[5]
   Local cInTipo  := ParamIxb[6]
   Local nInOpcA  := ParamIxb[7]
   Local cKeySD1  := ""
   Local lIntSpark := GetNewPar("MVSPARKINT",.T.)      // Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
   Local cEspNfInt := GetNewPar("MVSPARKEPN","SPED#NF#NFA#NFS#NFE")//  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
   Local cTipNfInt := GetNewPar("MVSPARKTPN","N#D#B")    //  Criar o Parâmetro por Filial e editar as espécies de nota que devem ser integrados
   Local cFilExeWms := GetNewPar("MVSPARKFIL","01001001")     //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
   // Quando for exclusão/visualização não executa o Ponto de entrada, pois a exclusão irá ocorrer no PE A140EXC
   If nInOpcX == 5 .Or. nInOpcX == 2
      Return
   Endif
   // Posiciona na SF1 para garantir registro correto
   DbSelectArea("SF1")
   DbSetOrder(1) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
   MsSeek(xFilial("SF1")+cInNFiscal+cInSerie+cInA100For+cInLoja+cInTipo)
   // Verifica se existe a variável private criada na Central XML para o lançamento da Nota
   If Type("cChvNfeSF1") == "C" .And. Len(Alltrim(cChvNfeSF1)) == 44
      If Empty(SF1->F1_CHVNFE)
         DbSelectArea("SF1")
         RecLock("SF1",.F.)
         SF1->F1_CHVNFE := cChvNfeSF1
         MsUnlock()
      Endif
   Else
      If Empty(SF1->F1_CHVNFE)
         MsgAlert("Não foi preenchida a chave eletrônica. Poderá haver problema no envio para o WMS")
         ///*DbSelectArea("SF1")
         //RecLock("SF1",.F.)
         //SF1->F1_CHVNFE := cChave
         //MsUnlock()*/
      Endif
   Endif
   // Verifica no parâmetro MVSPARKINT se a empresa está integrada ao WMS Spark ou não.
   If !lIntSpark
      Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
      RestArea(aAreaOld)
      Return
   Endif
   // Verifica no parâmetro MVSPARKFI se a
   If !(cFilAnt $ cFilExeWms)
      //Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKINT' desativado. Não haverá integração com Webservices do WMS Spark",{"Ok"})
      RestArea(aAreaOld)
      Return
   Endif
   // Verifica se espécie da nota deve ser integrado ao WMS Spark ou não
   If !(Alltrim(SF1->F1_ESPECIE) $ cEspNfInt)
      Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKEPN' configurado para apenas aceitar notas de entrada de Espécie '"+cEspNfInt+"'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
      RestArea(aAreaOld)
      Return
   Endif
   // Verifica se o tipo de nota deve ser integrado ao WMS Spark ou não
   If !(Alltrim(SF1->F1_TIPO) $ cTipNfInt)
      Aviso(ProcName(0)+"."+ Alltrim(Str(ProcLine(0))),"Parâmetro 'MVSPARKTPN' configurado para apenas aceitar notas de entrada de tipo '"+cTipNfInt+"'. Não haverá integração com Webservices do WMS Spark",{"Ok"})
      RestArea(aAreaOld)
      Return
   Endif
   // 12/08/2020 - Melhoria que verifica se deseja enviar para o WMS neste momento ou não
   If nInOpcX == 3
      If MsgYesNo("Deseja integrar esta "+IIf(nInOpcX==3,"inclusão de ",IIf(nInOpcX==4,"alteração de ","")) + "pré-nota agora com o WMS? Caso contrário será necessário fazer o envio manualmente pela rotina Monitor Integração WMS Spark.", ProcName(0)+"."+ Alltrim(Str(ProcLine(0))) )
         // Percorre os itens
         DbSelectArea("SD1")
         DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
         DbGoTop()
         DbSeek(xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja)
         While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cInNFiscal+cInSerie+cInA100For+cInLoja
            cKeySD1  := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
            //MsgAlert("Vai chamar AGWMSA03" + SD1->D1_COD)
            // Verifica se deve ser cadastrado o produto primeiro no WMS
            sfCheckSB1()
            U_AGWMSA03(nInOpcX,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
            DbSelectArea("SD1")
            SD1->(DbSkip())
         Enddo
      Endif
   Endif
   RestArea(aAreaOld)
Return
///*/{Protheus.doc} sfCheckSB1
//// Verifica se o produto já tem integração com o WMS Spark
//@author Marcelo Alberto Lauschner
//@since 24/11/2018
//@version 1.0
//@return Nil
//@type Static Function
///*/
Static Function sfCheckSB1()
   Local aAreaOld := GetArea()
   Local nInOpcX  := 4  // 2=Visual 3=Inclui 4=Altera 5=Exclui
   Local cKeySD1  := ""
   Local cQry
   Local lMarcou  := .F.
   Local nCont
   Local cIdTbl  := GetNextAlias() // Usa outro Id de Tabela para evitar erro
   Local cB1Tbl  := GetNewPar("MVSPARKSB1","T_SPARK_SB1_")+cEmpAnt
   Local  cRDD   := "TOPCONN"
   // Efetua abertura da tabela
   DBUseArea( .T., cRDD, cB1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
   (cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
   dbSetIndex(cB1Tbl+"1")
   // Verifica se o produto da Nota fiscal já está integrado ao WMS
   DbSelectArea(cIdTbl)
   If DbSeek(xFilial("SD1")+SD1->D1_COD)
   Else
      // Posiciono na SB1 para garantir o funcionamento correto da função AGWMSA02
      DbSelectArea("SB1")
      DbSetOrder(1)
      DbSeek(xFilial("SB1")+SD1->D1_COD)
      // Efetua chamada para cadastrar o produto no WMS
      U_AGWMSA02()
   Endif
   (cIdTbl)->(DbCloseArea())
   RestArea(aAreaOld)
Return


///**
//Atualiza agendamento de recebimento no Keep (DESABILITADO POIS NÃO SERÁ MAIS NECESSÁRIO)
//*/
Static Function gerarAgendamento(nInOpcX, cInNFiscal, cInSerie, cInA100For, cInLoja, nInOpcA)
   Local nOrdem   := SF1->( IndexOrd())
   Local aArea   := {}
   Local cEnvServer  := ""
   Local cDatabase  := ""
   Local cQry    := ""
   Local cInsert   := ""
   Local nStatus   := 0
   If nInOpcX == 3 .And. nInOpcA == 1
      SF1->( dbSetOrder( 1 ) )
      SF1->( DBSeek( xFilial( 'SF1' ) + cInNFiscal + cInSerie + cInA100For + cInLoja ) )
      SF1->( dbSetOrder( nOrdem ) )
      DBSelectArea("SD1")
      SD1->(DBSeek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA))
      If SD1->(Found()) .And. Alltrim(SD1->D1_CF) $ "1102/2102/3102/1403/2403/1117/2117"
         aArea := GetArea()
         cEnvServer := alltrim(GetEnvServer())
         cDatabase := IIF(upper(cEnvServer) $ "TOTVS_25/WSREST_HML", 'KEEP_MEDLIVE_TESTES', "KEEP_MEDLIVE")
         cQry := "SELECT * FROM " + cDatabase + "..agenda_recebimentos WHERE recno_sf1 = " + cValToChar(SF1->(Recno()))
         DBUseArea(.T., "TOPCONN", TcGenQry(,,cQry), "AGENDAMENTO",.T.,.T.)
         DBGotop()
         If AGENDAMENTO->(Eof())
            DBSelectArea("SA4")
            SA4->(DBSetOrder(1))
            SA4->(DBSeek(xFilial("SA4") + SF1->F1_TRANSP))
            cInsert := "INSERT INTO "+ cDatabase +"..agenda_recebimentos (recno_sf1, status_code, status, transportadora, observacoes) VALUES ("+cValToChar(SF1->(Recno()))+", 'N', 'Sem Agendamento', '"+IIF(!Empty(SF1->F1_TRANSP), Alltrim(SA4->A4_NREDUZ), '')+"', 'Cadastro Automático')"
            nStatus :=  TCSQLExec(cInsert)
            If (nStatus < 0)
               MsgAlert("Falha ao registrar agendamento ----- " + TCSQLError())
            EndIf
         Endif
         AGENDAMENTO->(DBCloseArea())
         RestArea(aArea)
      EndIf
   EndIf
Return
