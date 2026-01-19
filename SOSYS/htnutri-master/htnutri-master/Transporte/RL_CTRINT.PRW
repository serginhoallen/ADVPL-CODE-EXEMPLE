//{HT} ================================================================================
//{HT} 000006 = user function ctrint
//{HT} 000044 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "protheus.ch"
user function ctrint
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "teste"
   Local cPict          := ""
   Local titulo        := "teste"
   Local nLin          := 80
   Local Cabec1        := "cabec1"
   Local Cabec2        := "cabce2"
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "NOME" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "NOME" // Coloque aqui o nome do arquivo usado para impressao em disco
   private cstring  :=""
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return .t.
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   for nlin:=10 to 20
      @nlin,00 psay replicate("=",40)
   next
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
