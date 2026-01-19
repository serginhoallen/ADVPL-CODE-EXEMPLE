//{IX} ================================================================================
//{IX} 000015 = User function A140EXC()
//{IX} ================================================================================
#include 'protheus.ch'
#include 'parmtype.ch'
///*/{Protheus.doc} A140EXC
////Ponto de entrada executado na exclusão de prenota para efetuar a exclusão dos avisos no WMS Spark
//@author Marcelo Alberto Lauschner
//@since 24/06/2018
//@version 1.0
//@return lRet , boolean , Retorna .T./.F. se permite a exclusão da Pré-nota.
//
//@type function
///*/
User function A140EXC()
   // Variável Array
   Local aAreaOld := GetArea()
   // Variável Caractere
   Local cKeySD1  := ""
   Local cD1Tbl  := GetNewPar("MVSPARKSD1","T_SPARK_SD1_")+cEmpAnt
   Local cIdTbl  := GetNextAlias() // Usa outro Id de Tabela para evitar erro
   Local  cRDD   := "TOPCONN"
   // Variável Lógica
   Local lRet  := .T.
   Local lExistWMS := .F.
   // Variável Numérica
   Local nInOpcX  := 5
   Local nContRet := 0
   Local nQteConf := 0
   // Abre a tabela de controle se existir e verifica se já houve recebimetno da nota para permitir a exclusão do Aviso
   If MsFile(cD1Tbl,, cRDD)
      DBUseArea( .T., cRDD, cD1Tbl, (cIdTbl), .T./*lShared */, .F./*lReadOnly */ )
      (cIdTbl)->( DBClearIndex() ) //Força o fechamento dos indices abertos
      dbSetIndex(cD1Tbl+"1")  //acrescenta a ordem de indice para a área aberta
      If DbSeek(xFilial("SF1")+cNFiscal+cSerie+cA100For+cLoja)
         If !MsgYesNo("Este documento Pré-Nota já está integrado com o WMS Spark. Deseja excluir os avisos de recebimentos mesmo assim?",ProcName(0)+"."+ Alltrim(Str(ProcLine(0))))
            (cIdTbl)->(DbCloseArea())
            RestArea(aAreaOld)
            Return .F.
         Endif
      Endif
      // Posiciona na SF1 para garantir registro correto
      DbSelectArea("SF1")
      DbSetOrder(1) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
      MsSeek(xFilial("SF1")+cNFiscal+cSerie+cA100For+cLoja+cTipo)
      // Percorre os itens
      DbSelectArea("SD1")
      DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
      DbGoTop()
      DbSeek(xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja)
      While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja
         cKeySD1  := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
         // Invoca função que verifica no WMS Spark o Status do Aviso
         lExistWMS := !(U_AGWMSA06(cKeySD1,@nQteConf))
         // Se a quantidade do retorno for diferente do que está salvo na tabela de integração, efetua o ajuste
         DbSelectArea(cIdTbl)
         If DbSeek(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM))
            If nQteConf <>  (cIdTbl)->D1_QTDCONF
               DbSelectArea(cIdTbl)
               RecLock(cIdTbl,.F.)
               (cIdTbl)->D1_QTDCONF := nQteConf
               MsUnlock()
            Endif
         Endif
         // Adiciona contador se houve problema na consulta de Status do Aviso
         If lExistWMS
            nContRet++ // Se retorno Falso para exclusão incrementa variável de controle
         Endif
         DbSelectArea("SD1")
         SD1->(DbSkip())
      Enddo
      (cIdTbl)->(DbCloseArea())
   Endif
   RestArea(aAreaOld)
   // Verifica se houve algum erro na exclusão do Aviso e não permitirá a exclusão da Nota
   If nContRet > 0
      lRet := .F.
   Endif
   If lExistWMS
      AVISO("A140EXC","Produtos já conferidos no WMS",{"Ok"})
      lRet := .F.
   Else
      // Posiciona na SF1 para garantir registro correto
      DbSelectArea("SF1")
      DbSetOrder(1) // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
      MsSeek(xFilial("SF1")+cNFiscal+cSerie+cA100For+cLoja+cTipo)
      // Percorre os itens
      DbSelectArea("SD1")
      DbSetOrder(1) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
      DbGoTop()
      DbSeek(xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja)
      While !Eof() .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cNFiscal+cSerie+cA100For+cLoja
         cKeySD1  := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
         // Efetua chamada para Exclusão do Aviso
         U_AGWMSA03(5/*nInOpcX*/,SF1->F1_CHVNFE,cKeySD1,SD1->D1_COD,SD1->D1_QUANT,SD1->D1_LOTECTL,SD1->D1_DTDIGIT,SD1->D1_DTVALID)
         DbSelectArea("SD1")
         SD1->(DbSkip())
      Enddo
   Endif
Return lRet
