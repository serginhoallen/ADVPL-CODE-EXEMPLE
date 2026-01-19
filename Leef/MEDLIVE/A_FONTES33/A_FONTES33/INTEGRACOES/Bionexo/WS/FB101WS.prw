//{IX} ================================================================================
//{IX} 000033 = User Function FB101WS()
//{IX} 000065 = Static function geraProdWS(nTipo)
//{IX} 000185 = Static Function geraTRB(nTipo)
//{IX} 000211 = User Function getMatTP()
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
//#include "TRSINCLUDE.ch"
#define _ln   chr(13) + chr(10)
#define TRB   "PROD"
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB101FAT ³ Autor ³ Alisson R. Teles            ³ Data ³ 20/05/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ programa que ira exportar arquivos de produtos para upload no     ³±±
//±±³          ³BIONEXO                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB101WS()  // 21/12/21
   Local aTRB      := GetArea()
   Local cFrase    := "Gerando Arquivo com produtos ..."
   Private cResumo := "Arquivos gerados:" + _ln
   Private cLog    := "Log da Rotina FB101WS:" + _ln
   Private lVisu := .T.
   Private lLog  := .T.
   if lVisu
      // -- geracao de arquivos xml
      Processa({|| geraProdWS(1),geraProdWS(2)},"Aguarde ...",cFrase)
      msgInfo(cResumo)
   else
      (geraProdWS(1),geraProdWS(2))
   endif
   // -- se abilitado gera log de todos os produtos importados
   if lLog
      memowrite(PATH_XML + dtos(date())+"_FB101WS"+".log",cLog)
   endif
   RestArea(aTRB)
Return Nil
// -- 1 = material; 2 = medimaento
///*/{Protheus.doc} geraProdWS
//(long_description)
//@author nicolas.totvs
//@since 23/06/2016
//@version 1.0
//@param nTipo, numérico, (Descrição do parâmetro)
//@return ${return}, ${return_description}
//@example
//(examples)
//@see (links_or_references)
///
Static function geraProdWS(nTipo)
   Local aTRB := GetArea()
   Local sXML := ""
   Local sDate:= dtos(date())
   Local sTipo  := "MAT"
   Local nHandle:= 0
   geraTRB(nTipo)
   if lVisu
      // -- calcula o tamanho da regua deprocessamento
      ProcRegua((TRB)->(RecCount()))
   endIf
   //-- tag inicial
   sXml := '<?xml version="1.0" encoding="UTF-8"?>' + _ln
   sXml += "<bionexo>" + _ln
   if nTipo == 1
      sXml += "<tipo>Material_Medico</tipo>" + _ln
   elseif nTipo == 2
      sXml += "<tipo>Medicamento</tipo>" + _ln
   endIf
   sXml += "<produtos>" + _ln
   if nTipo == 1
      // -- compoe o nome final do arquivo
      _sArq := allTrim(sDate)+ "_" + allTrim(sTipo) + ".xml"
      _sArq := PATH_XML + _sArq
      // -- cria arquivo de xml
      nHandle := fCreate(_sArq , FO_READWRITE + FO_SHARED )
      If nHandle == -1
         MsgStop('Erro de abertura : FERROR '+str(ferror(),4))
         Return
      Else
         FSeek(nHandle, 0, FS_END) // Posiciona no fim do arquivo
      EndIf
      FWrite(nHandle, EncodeUTF8(sXml))
      //-- monta conforme grade dos produtos
      while (TRB)->(!EOF())
         if lVisu
            IncProc()
         endIf
         if lLog
            cLog += "Produto " + (TRB)->(B1_COD) + " importado"+ _ln
         endif
         sXml := "<produto>" + _ln
         sXml += "<codigo>" + (TRB)->(B1_COD)+ "</codigo>" + _ln
         sXml += "<descricao>"+(TRB)->(B1_DESC)+"</descricao>" + _ln
         sXml += "<fabricante>" +(TRB)->(B1_MCODF)+"</fabricante>" + _ln
         sXml += "<nomeComercial>" +(TRB)->(B1_MDESCGE)+ "</nomeComercial>" + _ln
         sXml += "<embalagem>" +(TRB)->(B1_SEGUM)+ "</embalagem>" + _ln
         sXml += "<qtdEmbalagem>" +"1"+ "</qtdEmbalagem>" + _ln
         sXml += "<codigoTISS>" +(TRB)->(B1_MTISS)+ "</codigoTISS>" + _ln
         sXml += "</produto>" + _ln
         // -- escreve linha de produto no arquivo
         FWrite(nHandle, EncodeUTF8(sXml))
         // -- atualiza produto como já importado
         ///*SB1->(msSeek((TRB)->(B1_FILIAL + B1_COD)))
         //recLock("SB1",.F.)
         //SB1->B1_MEXPORT := '1'
         //msUnlock()*/
         (TRB)->(dbSkip())
      end
   else
      // -- caso Seja medicamento tem que mudar a variavel sTipo para compor nomenclatura do arquivo final
      sTipo := "MED"
      // -- compoe o nome final do arquivo
      _sArq := allTrim(sDate)+ "_" + allTrim(sTipo) + ".xml"
      _sArq := PATH_XML + _sArq
      nHandle := fCreate(_sArq , FO_READWRITE + FO_SHARED )
      If nHandle == -1
         MsgStop('Erro de abertura : FERROR '+str(ferror(),4))
         Return
      Else
         FSeek(nHandle, 0, FS_END) // Posiciona no fim do arquivo
      EndIf
      FWrite(nHandle, EncodeUTF8(sXml))
      //-- monta conforme grade dos produtos
      while (TRB)->(!EOF())
         if lVisu
            IncProc()
         endIf
         if lLog
            cLog += "Produto " + (TRB)->(B1_COD) + " importado" + _ln
         endif
         sXml := "<produto>" + _ln
         sXml += "<codigo>" + (TRB)->(B1_COD) + "</codigo>" + _ln
         sXml += "<descricao>"+ (TRB)->(B1_MDESCGE)+ "</descricao>" + _ln
         sXml += "<fabricante>" +(TRB)->(B1_MCODF)+"</fabricante>" + _ln
         sXml += "<nomeComercial>" +(TRB)->(B1_DESC)+ "</nomeComercial>" + _ln
         sXml += "<formaFarmaceutica>" +(TRB)->(B1_MFFARM)+ "</formaFarmaceutica>" + _ln
         sXml += "<concentracao>" +"B"+ "</concentracao>" + _ln
         sXml += "<embalagem>" +(TRB)->(B1_SEGUM)+ "</embalagem>" + _ln
         sXml += "<qtdEmbalagem>" +(TRB)->(B1_QE)+ "</qtdEmbalagem>" + _ln
         sXml += "<registroMS>" + (TRB)->B1_REGMS + "</registroMS>" + _ln
         sXml += "<codigoEAN>" + (TRB)->B1_CODBAR  + "</codigoEAN>" + _ln
         sXml += "<codigoATC>" +(TRB)->B1_MCODATC+ "</codigoATC>" + _ln
         sXml += "</produto>" + _ln
         // -- escreve linha de produto no arquivo
         FWrite(nHandle, EncodeUTF8(sXml))
         // -- atualiza produto como já importado
         ///* SB1->(msSeek((TRB)->(B1_FILIAL + B1_COD)))
         //recLock("SB1",.F.)
         //SB1->B1_MEXPORT := '1'
         //msUnlock()*/
         (TRB)->(dbSkip())
      end
   endIf
   sXml := "</produtos>" + _ln
   //-- tag final
   sXml += "</bionexo>" + _ln
   // -- escreve ultimas tags de fim de arquivo
   FWrite(nHandle, EncodeUTF8(sXml))
   // -- caso tenha sido criado um arquivo
   If fOpen(_sArq) != -1
      cResumo += _sArq + _ln
   EndIf
   (TRB)->(dbCloseArea())
   // -- fecha arquivo gerado
   fclose(nHandle)
   // -- restaura arquivos tmeporarios anteriores a execucao da funcao
   RestArea(aTRB)
Return Nil
// -- gera arquivo temporario com produtos a serem importados 1=MATERIAIS;2=MEDICAMENTOS
Static Function geraTRB(nTipo)
   local nx
   Local cQuery := "" + _ln
   cQuery := "SELECT *" + _ln
   cQuery += "FROM " + retSQLTab("SB1") + _ln
   cQuery += "WHERE" + _ln
   cQuery += retSQLCond("SB1") + _ln
   cQuery += "AND SB1." + TRB_EXP + "!='1'"+ _ln
   // -- TRATA DE PRODUTOS MEDICAMENTO
   IF (nTipo == 2)
      cQuery += "AND SB1.B1_TIPO='ME'" + _ln
   elseif (nTipo == 1)
      aTPMat := u_getMatTP()
      if len(aTPMat)>0
         cQuery += "AND(" + _ln
         cQuery += "SB1.B1_TIPO='"+ aTPMat[1] +"'" + _ln
         for nX := 2 to len(aTpMat)
            cQuery += "OR" + _ln
            cQuery += "SB1.B1_TIPO='"+ aTPMat[nX] +"'" + _ln
         next
         cQuery += ")" + _ln
      endIf
   endif
   //memowrite("C:\TEMP\QUERY.TXT",cQuery)
   TCQUERY cQuery NEW ALIAS TRB
   (TRB)->(dbGoTop())
Return nil
User Function getMatTP()
   Local aRet := {}
   Local cMV  := GetMV("FB_TPMAT")
   aRet := strTokArr(cMV,";")
Return aRet
