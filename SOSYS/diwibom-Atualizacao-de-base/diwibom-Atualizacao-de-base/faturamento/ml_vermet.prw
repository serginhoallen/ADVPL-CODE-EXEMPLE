#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_VERMET บ Autor ณ Jose Vergani       บ Data ณ  26/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de notas fiscais com relacao de valores para as  บฑฑ
ฑฑบ          ณ metas dos vendedores                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Divibom                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ml_vermet()


//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "de notas fiscais com relacao de valores das metas,  "
Local cDesc3         := "de acordo com os parametros informados pelo usuario."
Local cPict          := ""
Local titulo         := "Relacao de Valores Para Metas"
Local nLin           := 80

                       //        10        20        30        40        50        60        70        80        90
                       //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local Cabec1         := "Nota   Dt.Emissao Cliente                                               Litros             Total "
Local Cabec2         := "   Tipo E/S"
Local imprime        := .T.
Local aOrd           := {"Vendedor"}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132 

Private tamanho      := "M"
Private nomeprog     := "VALMET" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "VALMET" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg        := Padr("VALMET",Len(SX1->X1_GRUPO))
Private cString      := "SA3"

_validPerg()
Pergunte(cPerg,.F.)

dbSelectArea("SA3")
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  26/06/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local _sQuery    := ""
Local _sVend     := "######"
Local _sTes      := "###"
Local cTmpAlias  := ""
Local cTmpAlias2 := ""
Local cTmpAlias3 := ""
Local _aAreaQry  := {}
Local _aAreaQry2 := {}
Local _aAreaQry3 := {}
Local nTotVend   := 0.00
Local nTotLitV   := 0.00
Local nTotDevo   := 0.00
Local nTotLitD   := 0.00
Local nTotTes    := 0.00

// Impressao do cabecalho do relatorio
If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

nLin := nLin + 1
@nLin,000 PSAY "Perํodo do Relat๓rio de "+DTOC(mv_par02)+" at้ "+DTOC(mv_par03)
nLin := nLin + 2
If !Empty(mv_par01)
   @ nLin,000 PSAY "Vendedor: "+ALLTRIM(mv_par01)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+mv_par01, "A3_NOME"))
   nLin := nLin + 2
EndIf
   
@ nLin,000 PSAY "Rela็ใo das Notas Fiscais de Venda"
nLin := nLin + 1
@ nLin,000 PSAY __PrtThinLine()

_aAreaQry := getArea()
cTmpAlias := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT A1.A1_VEND, "
_sQuery += "        D2.D2_DOC,  "
_sQuery += "        D2.D2_SERIE,  "
_sQuery += "        D2.D2_CLIENTE, "
_sQuery += "        D2.D2_EMISSAO, "
_sQuery += "        D2.D2_LOJA, "
_sQuery += "        F4.F4_CODIGO, "
_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
_sQuery += "        SUM(D2.D2_TOTAL) AS TOTAL "
_sQuery += "   FROM "+RetSqlName("SD2")+" D2,  "
_sQuery += "        "+RetSqlName("SB1")+" B1, "
_sQuery += "        "+RetSqlName("SA1")+" A1, "
_sQuery += "        "+RetSqlName("SF4")+" F4  "
_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
_sQuery += "    AND B1.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += "    AND F4.D_E_L_E_T_ = '' "
_sQuery += "    AND D2.D2_COD     = B1.B1_COD  "
_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD  "
_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO  "
_sQuery += "    AND F4.F4_CALCLIT = 'S'  "
_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(mv_par02)+"' AND '"+DTOS(mv_par03)+"'  "
If mv_par04 == 2
   _sQuery += "    AND D2.D2_QTDEDEV = 0 "
EndIf
_sQuery += "    AND D2.D2_TES BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
If !Empty(mv_par01)
   _sQuery += "    AND A1.A1_VEND    = '"+mv_par01+"'  "
Else
   _sQuery += "    AND A1.A1_VEND    BETWEEN '      ' AND 'ZZZZZZ' "
EndIf
_sQuery += "    AND A1.A1_COD     BETWEEN '"+mv_par07+"' AND '"+mv_par09+"' "
_sQuery += "    AND A1.A1_LOJA    BETWEEN '"+mv_par08+"' AND '"+mv_par10+"' "
_sQuery += "    AND A1.A1_GRPVEN  BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
_sQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007'  "
_sQuery += "    AND B1.B1_ENVDMIS = 'S' "
_sQuery += " GROUP BY A1.A1_VEND,  "
_sQuery += "          F4.F4_CODIGO, "
_sQuery += "          D2.D2_DOC,  "
_sQuery += "          D2.D2_SERIE,  "
_sQuery += "          D2.D2_CLIENTE, "
_sQuery += "          D2.D2_LOJA, "
_sQuery += "          D2.D2_EMISSAO "
_sQuery += " ORDER BY A1.A1_VEND, "
_sQuery += "          F4.F4_CODIGO, "
_sQuery += "          D2.D2_EMISSAO "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.f.,.f.)
TcSetField((cTmpAlias),"D2_EMISSAO","D")
Do While !(cTmpAlias)->(EOF())
   
   //QUEBRA POR VENDEDOR
   If _sVend != (cTmpAlias)->A1_VEND .And. Empty(mv_par01)
      nLin := nLin + 1
      @ nLin,000 PSAY "Vendedor: "+ALLTRIM((cTmpAlias)->A1_VEND)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias)->A1_VEND, "A3_NOME"))
      nLin := nLin + 1
      _sVend := (cTmpAlias)->A1_VEND
   EndIf
   
   //QUEBRA POR TES
   If _sTes != (cTmpAlias)->F4_CODIGO
     nLin := nLin + 1
     @nLin,002 PSAY "TES :"+(cTmpAlias)->F4_CODIGO+" - "+ALLTRIM(fBuscaCpo("SF4",1,xFilial("SF4")+(cTmpAlias)->F4_CODIGO,"F4_TEXTO"))
     nLin := nLin + 1
     _sTes := (cTmpAlias)->F4_CODIGO
   EndIf
   
   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   // Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   @nLin,000 PSAY (cTmpAlias)->D2_DOC
   @nLin,008 PSAY DTOC((cTmpAlias)->D2_EMISSAO)
   @nLin,019 PSAY (cTmpAlias)->D2_CLIENTE+" - "+SUBSTR(ALLTRIM(fBuscaCpo("SA1",1, xFilial("SA1")+(cTmpAlias)->D2_CLIENTE+(cTmpAlias)->D2_LOJA,"A1_NOME")),0,30)
   @nLin,065 PSAY (cTmpAlias)->LITROS Picture "@E 999,999,999.99"
   @nLin,080 PSAY "R$ "+Transform((cTmpAlias)->TOTAL,"@R 999,999,999.99")
   
   nTotLitV := nTotLitV + (cTmpAlias)->LITROS
   nTotVend := nTotVend + (cTmpAlias)->TOTAL
   nTotTes  := nTotTes + (cTmpAlias)->TOTAL
   
   nLin := nLin + 1
   
   (cTmpAlias)->(dbSkip()) // Avanca o ponteiro do registro no arquivo
      
   //QUEBRA POR TES
   If _sTes != (cTmpAlias)->F4_CODIGO
     @ nLin, 000 PSAY "TOTAL DO TES -----------------------------------> "
	  @ nLin, 080 PSAY "R$ "+Transform(nTotTes,"@R 999,999,999.99")
     nLin := nLin + 2
     nTotTes := 0
   EndIf

EndDo
(cTmpAlias)->(DbCloseArea())
RestArea(_aAreaQry)

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

nLin := nLin + 2

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

@ nLin, 000 PSAY "TOTAL DE VENDAS --------------------------------> "
@ nLin, 065 PSAY nTotLitV Picture "@E 999,999,999.99"
@ nLin, 080 PSAY "R$ "+Transform(nTotVend,"@R 999,999,999.99")

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIMPRESSAO DOS TOTAIS        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aAreaQry3 := getArea()
cTmpAlias3 := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT F4.F4_CODIGO, "
_sQuery += "        F4.F4_TEXTO, "
_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
_sQuery += "        SUM(D2.D2_TOTAL) AS TOTAL "
_sQuery += "   FROM "+RetSqlName("SD2")+" D2,  "
_sQuery += "        "+RetSqlName("SB1")+" B1, "
_sQuery += "        "+RetSqlName("SA1")+" A1, "
_sQuery += "        "+RetSqlName("SF4")+" F4  "
_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
_sQuery += "    AND B1.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += "    AND F4.D_E_L_E_T_ = '' "
_sQuery += "    AND D2.D2_COD     = B1.B1_COD  "
_sQuery += "    AND D2.D2_CLIENTE = A1.A1_COD  "
_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO  "
_sQuery += "    AND F4.F4_CALCLIT = 'S'  "
_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(mv_par02)+"' AND '"+DTOS(mv_par03)+"'  "
If mv_par04 == 2
   _sQuery += "    AND D2.D2_QTDEDEV = 0 "
EndIf
_sQuery += "    AND D2.D2_TES BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
If !Empty(mv_par01)
   _sQuery += "    AND A1.A1_VEND    = '"+mv_par01+"'  "
Else
   _sQuery += "    AND A1.A1_VEND    BETWEEN '      ' AND 'ZZZZZZ' "
EndIf
_sQuery += "    AND A1.A1_COD     BETWEEN '"+mv_par07+"' AND '"+mv_par09+"' "
_sQuery += "    AND A1.A1_LOJA    BETWEEN '"+mv_par08+"' AND '"+mv_par10+"' "
_sQuery += "    AND A1.A1_GRPVEN  BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
_sQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007'  "
_sQuery += " GROUP BY F4.F4_CODIGO, "
_sQuery += "          F4.F4_TEXTO "
_sQuery += " ORDER BY F4.F4_CODIGO, "
_sQuery += "          F4.F4_TEXTO "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias3,.f.,.f.)
Do While !(cTmpAlias3)->(EOF())
   
   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
	   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	   nLin := 8
	Endif
	
	nLin := nLin + 2
	
	@ nLin, 000 PSAY "TOTAL DO TES: "+ALLTRIM((cTmpAlias3)->F4_CODIGO)+"-"+ALLTRIM((cTmpAlias3)->F4_TEXTO)
	@nLin,065 PSAY (cTmpAlias3)->LITROS Picture "@E 999,999,999.99"
   @nLin,080 PSAY "R$ "+Transform((cTmpAlias3)->TOTAL,"@R 999,999,999.99")
	
	(cTmpAlias3)->(DbSkip())
   
EndDo
(cTmpAlias3)->(DbCloseArea())
RestArea(_aAreaQry3)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTRATAMENTO DAS DEVOLUCOES   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLin := nLin + 2

If !Empty(mv_par01)
   @ nLin,000 PSAY ALLTRIM(mv_par01)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+mv_par01, "A3_NOME"))
   nLin := nLin + 2
EndIf
@ nLin,000 PSAY "Rela็ใo das Notas Fiscais de Devolu็ใo"
nLin := nLin + 1
@ nLin,000 PSAY __PrtThinLine()
nLin := nLin + 1

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

_sVend := "######"

_aAreaQry2 := GetArea()
cTmpAlias2 := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT D1.D1_DOC,"
_sQuery += "        D1.D1_SERIE,"
_sQuery += "        D1.D1_FORNECE,"
_sQuery += "        D1.D1_LOJA,"
_sQuery += "        D1.D1_DTDIGIT, "
_sQuery += "        A3.A3_COD,"
_sQuery += "        A3.A3_NOME, "
_sQuery += "        SUM(D1.D1_QTSEGUM) AS DEVOL, "
_sQuery += "        SUM(D1.D1_TOTAL) AS TOTAL "
_sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
_sQuery += "        "+RetSqlName("SA1")+" A1, "
_sQuery += "        "+RetSqlName("SB1")+" B1, "
_sQuery += "        "+RetSqlName("SA3")+" A3 "
_sQuery += "  WHERE D1.D_E_L_E_T_ = '' "
_sQuery += "    AND A1.D_E_L_E_T_ = '' "
_sQuery += "    AND B1.D_E_L_E_T_ = '' "
_sQuery += "    AND A3.D_E_L_E_T_ = '' "
_sQuery += "    AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
_sQuery += "    AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
_sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
_sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA " //--ML_VERMET
_sQuery += "    AND A1.A1_VEND    = A3.A3_COD "
_sQuery += "    AND D1.D1_TIPO    = 'D' "
_sQuery += "    AND D1.D1_CF      = '1411' "
_sQuery += "    AND D1.D1_COD     = B1.B1_COD "
_sQuery += "    AND D1.D1_LOCAL   = '01' "
_sQuery += "    AND D1.D1_TES BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
_sQuery += "    AND B1.B1_ENVDMIS = 'S' "
_sQuery += "    AND D1.D1_DTDIGIT BETWEEN '"+DTOS(mv_par02)+"' AND '"+DTOS(mv_par03)+"' "
If !Empty(mv_par01)
   _sQuery += "    AND A1.A1_VEND    = '"+mv_par01+"'  "
Else
   _sQuery += "    AND A1.A1_VEND    BETWEEN '      ' AND 'ZZZZZZ' "
EndIf
_sQuery += "    AND A1.A1_COD     BETWEEN '"+mv_par07+"' AND '"+mv_par09+"' "
_sQuery += "    AND A1.A1_LOJA    BETWEEN '"+mv_par08+"' AND '"+mv_par10+"' "
_sQuery += "    AND A1.A1_GRPVEN  BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
_sQuery += " GROUP BY D1.D1_DOC,"
_sQuery += "       D1.D1_SERIE,"
_sQuery += "       D1.D1_FORNECE,"
_sQuery += "       D1.D1_LOJA,"
_sQuery += "       A3.A3_COD, "
_sQuery += "       A3.A3_NOME, "
_sQuery += "       D1.D1_DTDIGIT "
_sQuery += " ORDER BY A3.A3_COD, "
_sQuery += "       D1.D1_DTDIGIT "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias2,.f.,.f.)
TcSetField((cTmpAlias2),"D1_DTDIGIT","D")
Do While !(cTmpAlias2)->(EOF())

   //Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   //QUEBRA POR VENDEDOR
   If _sVend != (cTmpAlias2)->A3_COD .And. Empty(mv_par01)
      nLin := nLin + 1
      @ nLin,000 PSAY "Vendedor: "+ALLTRIM((cTmpAlias2)->A3_COD)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cTmpAlias2)->A3_COD, "A3_NOME"))
      nLin := nLin + 1
      _sVend := (cTmpAlias2)->A3_COD
   EndIf

   // Impressao do cabecalho do relatorio
   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   @nLin,000 PSAY (cTmpAlias2)->D1_DOC
   @nLin,008 PSAY DTOC((cTmpAlias2)->D1_DTDIGIT)
   @nLin,019 PSAY (cTmpAlias2)->D1_FORNECE+" - "+SUBSTR(ALLTRIM(fBuscaCpo("SA1",1,xFilial("SA1")+(cTmpAlias2)->D1_FORNECE+(cTmpAlias2)->D1_LOJA, "A1_NOME")),0,30)
   @nLin,065 PSAY (cTmpAlias2)->DEVOL  Picture "@E 999,999,999.99"
   @nLin,080 PSAY "R$ "+Transform((cTmpAlias2)->TOTAL,"@R 999,999,999.99")
   
   nTotLitD := nTotLitD + (cTmpAlias2)->DEVOL
   nTotDevo := nTotDevo + (cTmpAlias2)->TOTAL

   nLin := nLin + 1 // Avanca a linha de impressao

   (cTmpAlias2)->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo
(cTmpAlias2)->(DbCloseArea())
RestArea(_aAreaQry2)

nLin := nLin + 2

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

@ nLin, 000 PSAY "TOTAL DE DEVOLUCOES --------------------------------> "
@ nLin, 065 PSAY nTotLitD Picture "@E 999,999,999.99"
@ nLin, 080 PSAY "R$ "+Transform(nTotDevo,"@R 999,999,999.99")

If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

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
ฑฑบPrograma  ณML_VERMET บAutor  ณMicrosiga           บ Data ณ  06/26/07   บฑฑ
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

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(_aRegs,{cPerg,"01","Vendedor           ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"02","Periodo  De        ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"03","Periodo Ate        ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"04","Cons. Devolucoes   ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"05","TES Venda De       ?","","","mv_ch5","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	AADD(_aRegs,{cPerg,"06","TES Venda Ate      ?","","","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	AADD(_aRegs,{cPerg,"07","Cliente De         ?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"08","Loja De            ?","","","mv_ch8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"09","Cliente Ate        ?","","","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"10","Loja Ate           ?","","","mv_cha","C",02,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"11","Grupo cliente de   ?","","","mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
	AADD(_aRegs,{cPerg,"12","Grupo cliente ate  ?","","","mv_chc","C",06,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","ACY",""})
	AADD(_aRegs,{cPerg,"13","TES Devol. De      ?","","","mv_chd","C",03,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
	AADD(_aRegs,{cPerg,"14","TES Devol. Ate     ?","","","mv_che","C",03,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})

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