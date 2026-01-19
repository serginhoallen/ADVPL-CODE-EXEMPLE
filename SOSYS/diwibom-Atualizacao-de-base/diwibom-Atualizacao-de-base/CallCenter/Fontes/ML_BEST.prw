#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_BEST   บ Autor ณ AP6 IDE            บ Data ณ  29/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio criado para verificar os numero dos melhores     บฑฑ
ฑฑบ          ณ clientes por canal de distribuicao                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Divibom                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ML_BEST()

//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "do numero dos melhores clientes por canal distribui "
Local cDesc3         := "cao de acordo com os parametros informados pelo usu "
Local cPict          := ""
Local titulo         := ""
Local nLin           := 80

Local Cabec1         := "Canal de Distribuicao                                                                               "
Local Cabec2         := "Vendedor                       Cliente                                     Litros           Total-R$"
Local imprime        := .T.
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := "MLBES2"
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "MLBES2"
Private cPerg        := Padr("MLBEST",Len(SX1->X1_GRUPO))
Private cString      := "SZY"

_ValidPerg()
Pergunte(cPerg,.F.)

dbSelectArea("SZY")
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
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  29/06/07   บฑฑ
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
Local _nCont    := 0
Local _nPrint   := 0
Local _nContCli := 0.00
Local _nTotLit  := 0.00
Local _nTotVlr  := 0.00
Local _sCanal   := "######"
Local _sQuery   := ""
Local cAliasTmp := ""
Local _aAreaQry := {}
Local nVezes    := 1

titulo := "Melhores "+cValToChar(mv_par09)+" Clientes por Canal de Distribuicao"

_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT A1_CODCAN, "
_sQuery += "        A1_COD, "
_sQuery += "        A1_LOJA, "
_sQuery += "        A1_NOME, "
_sQuery += "        SUM(ZY_LITROS) AS LITROS, "
_sQuery += "        SUM(ZY_VALOR) AS VALOR "
_sQuery += "   FROM "+RetSqlName("SA1")+" A1, "
_sQuery += "        "+RetSqlName("SZY")+" ZY "
_sQuery += "  WHERE A1.D_E_L_E_T_ = '' "
_sQuery += "    AND ZY.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.A1_DTCANC  = '' "
_sQuery += "    AND A1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "    AND ZY.ZY_FILIAL  = '"+xFilial("SZY")+"' "
_sQuery += "    AND ZY.ZY_CLI     = A1.A1_COD "
_sQuery += "    AND ZY.ZY_LOJA    = A1.A1_LOJA "
_sQuery += "    AND ZY.ZY_ANO+ZY.ZY_MES BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND ZY.ZY_GRUPO         BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
_sQuery += "    AND A1.A1_CODCAN  	    BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' "
_sQuery += "    AND A1.A1_COORDE 		 BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
_sQuery += "    AND A1.A1_VEND  			 BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += " GROUP BY A1.A1_CODCAN, "
_sQuery += "          A1.A1_COD, "
_sQuery += "          A1.A1_LOJA,"
_sQuery += "          A1.A1_NOME "
_sQuery += " ORDER BY A1.A1_CODCAN, "
_sQuery += "          VALOR DESC "
_sQuery := ChangeQuery(_sQuery)
DbuseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cAliasTMP,.T.,.f.)
While !(cAliasTMP)->(EOF())
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   If nVezes == 1
      nLin := nLin + 1
      @ nLin,000 PSAY "Coordenador De: "+mv_par05+" Ate: "+mv_par06
      nLin := nLin + 2
   EndIf
   
   //QUEBRA POR CANAL
   If _sCanal != (cAliasTMP)->A1_CODCAN
   
      If _nCont != 0
         nLin := nLin + 1
      EndIf
      
      @nLin,000 PSAY "Canal: "+ALLTRIM((cAliasTMP)->A1_CODCAN)+" - "+ALLTRIM(TABELA("Z5",(cAliasTMP)->A1_CODCAN))
      nLin      := nLin + 1
      @nLin,000 PSAY __PrtThinLine()
      nLin      := nLin + 1
      _nCont    := _nCont + 1
      _nContCli := 0
      _nPrint   := 0
      _sCanal   := (cAliasTMP)->A1_CODCAN
   EndIf
   
   //Imprime somente o numero informado pelo usuario no parametro
   If _sCanal == (cAliasTMP)->A1_CODCAN .And. _nContCli >= mv_par09
      
      _nPrint := _nPrint + 1
      
      //Imprime o total por canal
      If _nPrint == 1
	      nLin := nLin + 1
	      
	      @nLin,000 PSAY "TOTAL DO CANAL ----------------------------------------> "
	      @nLin,069 PSAY _nTotLit Picture "@E 9,999,999.99"
	      @nLin,085 PSAY "R$ "+TRANSFORM(_nTotVlr,"@E 9,999,999.99")
	      
	      _nTotLit := 0
	      _nTotVlr := 0
	
	      nLin := nLin + 1
      EndIf
            
      (cAliasTMP)->(DbSkip())
      Loop
   EndIf
   
   //BUSCA O VENDOR DO CLIENTE
   _sCod := fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->A1_COD+(cAliasTmp)->A1_LOJA,"A1_VEND")
   
   DbSelectArea("SA3")
   DbSetOrder(1)
   If (DbSeek(xFilial("SA3")+_sCod))
      @nLin,000 PSAY ALLTRIM(SA3->A3_COD)+" - "+SUBSTR(ALLTRIM(SA3->A3_NOME),0,20)
   EndIf
   
   @nLin,031 PSAY SUBSTR(ALLTRIM((cAliasTMP)->A1_NOME),0,35)
   @nLin,069 PSAY (cAliasTMP)->LITROS Picture "@E 9,999,999.99"
   @nLin,085 PSAY "R$ "+TRANSFORM((cAliasTMP)->VALOR, "@E 9,999,999.99")
   
   _nTotLit := _nTotLit + (cAliasTMP)->LITROS
   _nTotVlr := _nTotVlr + (cAliasTMP)->VALOR

   nLin := nLin + 1

   (cAliasTMP)->(DbSkip()) // Avanca o ponteiro do registro no arquivo
   
   _nContCli := _nContCli + 1
   nVezes++
   
EndDo
(cAliasTMP)->(DbCloseArea())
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_BEST   บAutor  ณMicrosiga           บ Data ณ  06/29/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
   
   local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   
   AADD(_aRegs,{cPerg,"01"," Do Ano/Mes          ?"," Do Ano/Mes        ?"," Do Ano/Mes        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"02","Ate Ano/Mes          ?","Ate Ano/Mes        ?","Ate Ano/Mes        ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"03"," Do Vendedor         ?"," Do Vendedor       ?"," Do Vendedor       ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"04","Ate Vendedor         ?","Ate Vendedor       ?","Ate Vendedor       ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"05"," Do Coordenador      ?"," Do Coordenador    ?"," Do Coordenador    ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"06","Ate Coordenador      ?","Ate Coordenador    ?","Ate Coordenador    ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
   AADD(_aRegs,{cPerg,"07"," Do Grupo            ?"," Do Grupo Produto  ?"," Do Grupo Produto  ?","mv_ch7","C",04,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
   AADD(_aRegs,{cPerg,"08","Ate o Grupo          ?","Ate Grupo Produto  ?","Ate Grupo Produto  ?","mv_ch8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
   AADD(_aRegs,{cPerg,"09","Num. de Clientes     ?","Num. de Clientes   ?","Num. de Clientes   ?","mv_ch9","N",10,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"10"," Do Canal Inicial    ?","Canal inicial      ?","Canal inicial      ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
	AADD(_aRegs,{cPerg,"11","Ate Canal Inicial    ?","Canal final        ?","Canal final        ?","mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
	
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