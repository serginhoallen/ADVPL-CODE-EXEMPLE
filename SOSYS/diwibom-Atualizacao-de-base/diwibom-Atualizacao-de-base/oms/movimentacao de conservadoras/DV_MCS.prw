#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDV_MCS    บ Autor ณ Jose Vergani       บ Data ณ  11/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio que lista as movimentacoes de conservadoras que  บฑฑ
ฑฑบ          ณ foram realizadas pelos vendedores durante a semana atual   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para empresa Diwibom                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function DV_MCS()

//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir as movimen-"
Local cDesc2         := "tacoes de conservadoras realizadas pelos vendedores "
Local cDesc3         := "de acordo com os parametros informados pelo usuario."
Local cPict          := ""
Local titulo         := "Movimentacao de Conservadoras - Semanal"
                       
                       //        10        20        30        40        50        60        70        80
                       //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
Local Cabec1         := "Coordenador                                                                                    "
Local Cabec2         := "Vendedor             Cliente                                              Tipo Moviment  Data  "

Local nLin           := 80
Local imprime        := .T.
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "DV_MCS" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "DV_MCS" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg        := Padr("DV_MCS",Len(SX1->X1_GRUPO))
Private cString      := "SZK"

_ValidPerg()
Pergunte(cPerg,.F.)

dbSelectArea("SZK")
dbSetOrder(1)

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
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  11/10/08   บฑฑ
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

Local nOrdem
Local _aAreaQry := GetArea()
Local cTmpAlias := GetNextALias()
Local _sQuery   := ""
Local _sCoord   := "######"

li    := 80
m_pag := 1
nTipo := IIF(aReturn[4]==1,15,18)

_sQuery := ""
_sQuery += " SELECT SA1.A1_COD, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_VEND, "
_sQuery += "        SA1.A1_COORDE, "
_sQuery += "        SZK.ZK_NUMERO, "
_sQuery += "        SZK.ZK_DTIMPOR, "
_sQuery += "        SZK.ZK_INICIO, "
_sQuery += "        SZK.ZK_ADICAO, "
_sQuery += "        SZK.ZK_SUBST, "
_sQuery += "        SZK.ZK_ENVIA, "
_sQuery += "        SZK.ZK_TROCA, "
_sQuery += "        SZK.ZK_RETIRAD, "
_sQuery += "        SZK.ZK_DOCMEMO "
_sQuery += "   FROM "+RetSQLName("SZK")+" SZK, "
_sQuery += "        "+RetSQLName("SA1")+" SA1 "
_sQuery += "  WHERE SZK.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "    AND SZK.ZK_FILIAL  = '"+xFilial("SZK")+"' "
_sQuery += "    AND SZK.ZK_CLIENTE = SA1.A1_COD "
_sQuery += "    AND SZK.ZK_LOJACLI = SA1.A1_LOJA "
_sQuery += "    AND SZK.ZK_STATUS  <> '4' "
_sQuery += "    AND SA1.A1_COORDE  NOT IN ('100   ','101   ','999   ', '000   ') "
_sQuery += "    AND SA1.A1_COORDE  BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
_sQuery += "    AND SZK.ZK_DTIMPOR BETWEEN '"+DTOS(mv_par05)+"' AND '"+DTOS(mv_par06)+"' "
_sQuery += "    AND SZK.ZK_NUMERO  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += "    AND SZK.ZK_CLIENTE BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += " ORDER BY SA1.A1_COORDE, "
_sQuery += "          SA1.A1_VEND, "
_sQuery += "          SZK.ZK_NUMERO "
DbuseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.T.,.F.)
TcSetField(cTmpAlias,"ZK_DTIMPOR","D")
While !(cTmpAlias)->(EOF())

   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If li > 58
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   Endif
   
   If _sCoord != (cTmpAlias)->A1_COORDE
      
      li++
      
      @ li, 000 PSAY ALLTRIM((cTmpAlias)->A1_COORDE) + " - " +;
                     ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias)->A1_COORDE, "A3_NOME"))
      li+=2
      _sCoord := (cTmpAlias)->A1_COORDE
   EndIf

   //VENDEDOR
   @li,000 PSAY ALLTRIM((cTmpAlias)->A1_VEND) + " - " +;
                ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias)->A1_VEND, "A3_NREDUZ"))
   
   //CLIENTE
   @li,021 PSAY ALLTRIM((cTmpAlias)->A1_COD) + " - " +;
                ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias)->A1_COD+"01","A1_NOME"))
   
   //TIPO DE MOVIMENTACAO
   If (cTmpAlias)->zk_subst == "S" .And. (cTmpAlias)->zk_troca == "N" .And.;
      (cTmpAlias)->zk_inicio == "N" .And. (cTmpAlias)->zk_adicao == "N" .And.;
      (cTmpAlias)->zk_retirad == "N"
      @li,074 PSAY "SUBSTITUICAO"
   ElseIf (cTmpAlias)->zk_subst == "N" .And. (cTmpAlias)->zk_troca == "S" .And.;
          (cTmpAlias)->zk_inicio == "N" .And. (cTmpAlias)->zk_adicao == "N" .And.;
          (cTmpAlias)->zk_retirad == "N"
      @li,074 PSAY "TROCA DE RAZAO"
   ElseIf (cTmpAlias)->zk_subst == "N" .And. (cTmpAlias)->zk_troca == "N" .And.;
          (cTmpAlias)->zk_inicio == "S" .And. (cTmpAlias)->zk_adicao == "N" .And.;
          (cTmpAlias)->zk_retirad == "N"
      @li,074 PSAY "ENVIO"
   ElseIf (cTmpAlias)->zk_subst == "N" .And. (cTmpAlias)->zk_troca == "N" .And.;
          (cTmpAlias)->zk_inicio == "N" .And. (cTmpAlias)->zk_adicao == "S" .And.;
          (cTmpAlias)->zk_retirad == "N"
      @li,074 PSAY "ADICAO"
   Else
      @li,074 PSAY "RETIRADA"
   EndIf
   
   //DATA QUE A MOVIMENTACAO FOI IMPORTADA
   @li, 089 PSAY DTOC((cTmpAlias)->ZK_DTIMPOR)
   li++
   
   //AQUI PODE SER IMPRESSO A OBSERVACAO DA MOVIMENTACAO

   (cTmpAlias)->(DbSkip())
EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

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

//
Static Function _ValidPerg()

	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}   
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Cliente  De                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "02", "Cliente Ate                  ?", "",    "",	  "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "03", "Cod. Moviment. De            ?", "",	 "",	  "mv_ch3", "C", 06, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZK", ""})
	AADD(_aRegs,{cPerg, "04", "Cod. Moviment. Ate           ?", "",	 "",	  "mv_ch4", "C", 06, 0,	 0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SZK", ""})
	AADD(_aRegs,{cPerg, "05", "Data de Importacao De        ?", "",	 "",	  "mv_ch5", "D", 08, 0,	 0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "", ""})
	AADD(_aRegs,{cPerg, "06", "Data de Importacao Ate       ?", "",	 "",	  "mv_ch6", "D", 08, 0,	 0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",      "", ""})
	AADD(_aRegs,{cPerg, "07", "Coordenador De               ?", "",    "",    "mv_ch7", "C", 06, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg, "08", "Coordenador Ate              ?", "",    "",	  "mv_ch8", "C", 06, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})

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
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   restarea(_aArea)

Return