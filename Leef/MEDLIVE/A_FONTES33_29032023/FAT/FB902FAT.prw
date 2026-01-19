//{IX} ================================================================================
//{IX} 000008 = User Function FB902FAT()
//{IX} 000013 = User Function ImpPMC()
//{IX} ================================================================================
#include "totvs.ch"
#include "protheus.ch"
#INCLUDE "rwmake.ch"
User Function FB902FAT() 
   Private cArquiv := ''
   //          
   alert("Importação da tabela ANVISA->PMC/ACHE (SZA)") 
   cArquiv := cGetFile( 'Arquivos Cls|*.csv*' , 'Arquivos', 0, 'C:\', .F., nOR( GETF_LOCALHARD , GETF_MULTISELECT ),.T., .T. )
   if empty(cArquiv)
      MsgStop("O arquivo " +cArquiv + " não foi encontrado. A importação será abortada!","[FB902FAT] - ATENCAO")
      Return
   EndIf             
   Processa( {|| U_ImpPMC() }, "Importando PMC... Aguarde...", "Processando...",.F.)
Return
//****************************************************
User Function ImpPMC()
   Local pArq    := cArquiv
   Local lPrim   := .T.
   Local aCampos := {}
   Local aDados  := {}
   Local cLinha  := ""
   Local cDado   := ""
   Local cCampo  := ""
   Local cLog    := ""
   Local nPos   := 0
   Local nTam   := 0
   Local nTotReg := 0
   Local nRegAtu := 0
   Local aRET := {}
   Private aErro := {}
   If !File(pArq)
      MsgStop("O arquivo "+ pArq + " não foi encontrado. A importação será abortada!","[FB902FAT] - ATENCAO")
      Return
   EndIf
   cTabela := RetSqlName("SZA")
   cAlias := "TMPZA"
   USE (cTabela) ALIAS (cAlias) EXCLUSIVE NEW VIA "TOPCONN"
   If NetErr()
      MsgStop("Nao foi possivel abrir "+cTabela+" em modo EXCLUSIVO.")
      Return
   Else
      USE
      cString := "DELETE FROM " + RetSqlName("SZA")
      cString += " WHERE ZA_FILIAL = '"+cFilAnt+"'"
      _nRet := TCSQLExec( cString )
      If ( _nRet < 0 )
         MsgStop("Ocorreu um erro ao deletar a tabela "+RetSqlName("SZA")+" para a filial " + cFilAnt + ".")
         MsgStop("TCSQLError() " + CHR(13)+CHR(10) + TCSQLError())
      Else
         MsgInfo( "Delecao da tabela "+RetSqlName("SZA")+" para a filial " + cFilAnt + " foi executado com sucesso." )
      Endif
   Endif
   Processa()
   FT_FUSE(pArq)
   nTotReg := FT_FLASTREC()
   ProcRegua(nTotReg)
   FT_FGOTOP()
   While !FT_FEOF()
      nRegAtu++
      IncProc(cValtoChar(nRegAtu) + " / " + cValtoChar(nTotReg))
      cLinha := FT_FREADLN()
      If lPrim
         aCampos := Separa(cLinha,";",.T.)
         lPrim := .F.
      Else
         aDados := Separa(cLinha,";",.T.)
         DbSelectArea("SB1")
         DbSetOrder(5)
         IF SB1->(MsSeek(xFilial("SB1") + aDados[aScan(aCampos,"EAN")]))
            dbSelectArea("SZA")
            dbSetOrder(1)
            For _i := 2 to (((Len(aCampos)-1)/2)+1)
               Reclock("SZA",.T.)
               SZA->ZA_FILIAL  := xFilial("SZA")
               SZA->ZA_EAN  := aDados[aScan(aCampos,"EAN")]
               SZA->ZA_VALPF := Val(StrTran(aDados[_i  ],",","."))
               SZA->ZA_VALOR := Val(StrTran(aDados[_i + 6 ],",","."))
               SZA->ZA_ZFRANCA := "N"
               SZA->ZA_PERCENT := Val(StrTran(aCampos[_i],",","."))
               MsUnlock()
            Next
         endif
      EndIf
      FT_FSKIP()
   EndDo
   FT_FUSE()
   MsgInfo("Atualizacao concluida.")
Return
//**********************************************