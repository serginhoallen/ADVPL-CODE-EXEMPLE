#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDV_DTVNC  บ Autor ณ Jose Vergani       บ Data ณ  07/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Consulta para imprimir os prospects em situacao classifi-  บฑฑ
ฑฑบ          ณ cados e com a data limite para visita igual a database     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico para Divibom                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function DV_DTVNC()

//Declaracao de Variaveis
Local cDesc1             := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2             := "de acordo com os parametros informados pelo usuario."
Local cDesc3             := ""
Local cPict              := ""
Local titulo             := " Prospects - Data Limite "
Local nLin               := 80
                           //        10        20        30        40        50        60        70        80
                           //01234567890123456789012345678901234567890123456789012345678901234567890123456789
Local Cabec1             := "Prospect                                            Dt.Limite                   "
Local Cabec2             := ""
Local imprime            := .T.
Local aOrd               := {"Por Codigo","Por Nome","Por Data"}
Private lEnd             := .F.
Private lAbortPrint      := .F.
Private CbTxt            := ""
Private limite           := 80
Private tamanho          := "P"
Private nomeprog         := "DVDTVN" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := {"Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey         := 0
Private cbtxt            := Space(10)
Private cbcont           := 00
Private CONTFL           := 01
Private m_pag            := 01
Private wnrel            := "DVDTVN"
Private cPerg            := Padr("DVDTVN",Len(SX1->X1_GRUPO))
Private cString          := "SUS"

dbSelectArea("SUS")
dbSetOrder(1)

_ValidPerg()
Pergunte(cPerg, .F.)

//Monta a interface padrao com o usuario
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  07/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem    := aReturn[8]
Local li      	 := 60
Local _sQuery 	 := ""
Local _aAreaQry := GetArea()
Local cTmpAlias := GetNextAlias()

_sQuery := ""
_sQuery += " SELECT SUS.US_COD, "
_sQuery += "        SUS.US_NOME, "
_sQuery += "        SUS.US_DTLIMPR "
_sQuery += "   FROM "+RetSqlName("SUS")+" SUS "
_sQuery += "  WHERE SUS.D_E_L_E_T_ = '' "
_sQuery += "    AND SUS.US_FILIAL  = '"+xFilial("SUS")+"' "
_sQuery += "    AND SUS.US_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SUS.US_STATUS = '1' "
_sQuery += "    AND SUS.US_DTLIMPR = '"+DTOS(mv_par03)+"' "
If nOrdem == 1
   _sQuery += " ORDER BY SUS.US_COD "
ElseIf nOrdem == 2
   _sQuery += " ORDER BY SUS.US_NOME "
Else
   _sQuery += " ORDER BY SUS.US_DTLIMPR "
EndIf
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
TCSetField(cTmpAlias,"US_DTLIMPR","D")
While !(cTmpAlias)->(EOF())

   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If li > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   @nLin,000 PSAY (cTmpAlias)->US_COD + "-" + (cTmpAlias)->US_NOME
   @nLin,052 PSAY DTOC((cTmpAlias)->US_DTLIMPR)

   li := li + 1

   (cTmpAlias)->(DbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

//Finaliza a execucao do relatorio
SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Perguntas no SX1                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function _ValidPerg()
   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
   AADD(_aRegs,{cPerg, "01", "De Cliente Prospectado       ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SUS", ""})
   AADD(_aRegs,{cPerg, "02", "Ate Cliente Prospectado      ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SUS", ""})
   AADD(_aRegs,{cPerg, "03", "Data Limite                  ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})

   DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while !eof() .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         Reclock ("SX1", .F.)
         DbDelete()
         MsUnlock()
      endif
      DbSkip()
   enddo
   
   restarea(_aArea)
Return