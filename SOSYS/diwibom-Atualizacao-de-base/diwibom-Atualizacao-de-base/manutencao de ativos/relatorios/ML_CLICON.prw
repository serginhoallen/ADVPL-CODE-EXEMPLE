#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_CLICON บ Autor ณ Jose Vergani       บ Data ณ  12/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relacao de consevadoras por cliente (mesmo layout da ficha บฑฑ
ฑฑบ          ณ de inventario)                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo para Divibom                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ML_CLICON()

//Declaracao de Variaveis
Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "das informacoes das conservadoras em posse dos cli- "
Local cDesc3         := "entes de acordo com os parametros informados.       "
Local cPict          := ""
Local titulo         := "Conservadoras em Posse de Clientes"
Local nLin           := 80

Local Cabec1         := "                            INVENTARIO DE CONSERVADORAS                         "
Local Cabec2         := ""
Local imprime        := .T.
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "MLCLIC" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "MLCLIC" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg        := Padr("MLCLIC",Len(SX1->X1_GRUPO))
Private cString      := "SA1"
Private _sIn         := ""

_ValidPerg()
Pergunte(cPerg,.F.)

dbSelectArea("SA1")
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
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  12/07/07   บฑฑ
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
Local nCont     := 0
Local nCont2    := 0
Local _aAreaQry := {}
Local cAliasTmp := ""
Local _sQuery   := ""
Local _sCli     := "######"


//Monta intervalo de clientes
If Empty(mv_par01) .And. UPPER(mv_par03) == "ZZZZZZ"
   _sIn := criaTela()
EndIf

_aAreaQry := GetArea()
cAliasTmp := GetNextAlias()
_sQuery := ""
_sQuery += " SELECT SA1.A1_COD, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_NREDUZ, "
_sQuery += "        SA1.A1_CGC, "
_sQuery += "        SA1.A1_INSCR, "
_sQuery += "        SA1.A1_END, "
_sQuery += "        SA1.A1_MUN, "
_sQuery += "        SA1.A1_BAIRRO, "
_sQuery += "        SA1.A1_CEP, "
_sQuery += "        SA1.A1_DDD, "
_sQuery += "        SA1.A1_TEL, "
_sQuery += "        SA1.A1_CONTATO, "
_sQuery += "        SA1.A1_VEND, "
_sQuery += "        ST9.T9_CODBEM, "
_sQuery += "        ST9.T9_NOME, "
_sQuery += "        ST9.T9_FABRICA "
_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
_sQuery += "        "+RetSqlName("ST9")+" ST9 "
_sQuery += "  WHERE SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND ST9.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
_sQuery += "    AND SA1.A1_COD     = ST9.T9_CLIENTE "
_sQuery += "    AND SA1.A1_LOJA    = ST9.T9_LOJACLI "
_sQuery += "    AND SA1.A1_COD     <> '' "
If !Empty(mv_par01)
	_sQuery += "    AND SA1.A1_COD     BETWEEN '"+mv_par01+"' AND '"+mv_par03+"' "
	_sQuery += "    AND SA1.A1_LOJA    BETWEEN '"+mv_par02+"' AND '"+mv_par04+"' "
Else
	_sQuery += "    AND SA1.A1_COD     IN ("+_sIn+") "
ENdIf
_sQuery += "    AND ST9.T9_CODBEM  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
_sQuery += " ORDER BY SA1.A1_COD, "
_sQuery += "          ST9.T9_CODBEM "
_sQuery := ChangeQuery(_sQuery)
DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),cAliasTmp,.F.,.F.)
While !(cAliasTmp)->(EOF())

   // Verifica o cancelamento pelo usuario
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   //Impressao do cabecalho do relatorio
   //If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   //   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   //   nLin := 8
   //Endif
   
   //IMPRIME AS INFORMAวOES DAS CONSERVADORAS DO CLIENTE
   If _sCli != (cAliasTmp)->A1_COD
      
//      If nCont == 0
//         nLin := 80
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
//      Else
//         nLin+=10
//         @nLin,00 PSAY "                            INVENTARIO DE CONSERVADORAS                         "
//         nLin++
//         @nLin,00 PSAY __PrtFatLine()
//         nLin+= 4
//         nCont := -1
//      EndIf
      
      @nLin,00 PSAY "Codigo: "+ALLTRIM((cAliasTmp)->A1_COD)
      nLin++
      @nLin,00 PSAY "Razใo Social: "+ALLTRIM((cAliasTmp)->A1_NOME)
      nLin++
      @nLin,00 PSAY "Nome Fantasia: "+ALLTRIM((cAliasTmp)->A1_NREDUZ)
      @nLin,37 PSAY "Telefone: "+ALLTRIM((cAliasTmp)->A1_TEL)
      nLin++
      @nLin,00 PSAY "Endere็o: "+ALLTRIM((cAliasTmp)->A1_END)
      @nLin,52 PSAY "CEP: "+ALLTRIM((cAliasTmp)->A1_CEP)
      nLin++
      @nLin,00 PSAY "Cidade: "+ALLTRIM((cAliasTmp)->A1_MUN)
      @nLin,40 PSAY "Bairro: "+ALLTRIM((cAliasTmp)->A1_BAIRRO)
      nLin++
      @nLin,00 PSAY "CNPJ: "+Transform((cAliasTmp)->A1_CGC,"@R 99.999.999/9999-99")
      @nLin,26 PSAY "INSC. EST: "+(cAliasTmp)->A1_INSCR
      nLin++
      @nLin,00 PSAY "Contato: "+(cAliasTmp)->A1_CONTATO
      @nLin,40 PSAY "Vendedor: "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cAliasTmp)->A1_VEND,"A3_NOME"))
      
      _sCli := (cAliasTmp)->A1_COD
      nCont2    := 0
      
   EndIf
   
   //IMPRESSAO DAS INFORMACOES DAS CONSERVADORAS
   If nCont2 == 0
      nLin += 2
	   @nLin,00 PSAY "                         INFORMACOES DAS CONSERVADORAS                          "
	   nLin++
	   @nLin,00 PSAY __PrtFatLine()
	   nLin++
   EndIf
   
   @nLin,00 PSAY "Nบ Ativo: "+ALLTRIM((cAliasTmp)->T9_CODBEM)+" Marca: "+ALLTRIM((cAliasTmp)->T9_NOME)+" Modelo: "+;
                 ALLTRIM(fBuscaCpo("ST7",1, xFilial("ST7")+(cAliasTmp)->T9_FABRICA,"T7_NOME"))
   nLin++
   
   //nCont := nCont + 1
   nCont2 := nCont2 + 1

   (cAliasTmp)->(dbSkip())
   
   If _sCli != (cAliasTmp)->A1_COD
      nLin+=4
      @nLin,01 PSAY Replicate("_",30)
      @nLin,33 PSAY Replicate("_",30)
      @nLin,65 PSAY "____/____/____"
      nLin++
      @nLin,01 PSAY " Nome e Assinatura do Cliente "
      @nLin,33 PSAY " Assinatura do Inventariante  "
      @nLin,65 PSAY "     Data     "
      nLin++
   EndIf
   
EndDo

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
ฑฑบPrograma  ณML_CLICON บAutor  ณMicrosiga           บ Data ณ  07/12/07   บฑฑ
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
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Do cliente                   ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "02", "Da loja                      ?", "",    "",    "mv_ch2", "C", 02, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "03", "Ate o cliente                ?", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "04", "Ate a loja                   ?", "",    "",    "mv_ch4", "C", 02, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "05", "Da conservadora              ?", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "ST9", ""})
	AADD(_aRegs,{cPerg, "06", "Ate conservadora             ?", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "ST9", ""})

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_CLICON บAutor  ณMicrosiga           บ Data ณ  07/16/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function criaTela()
   
   Local _aArea      := GetArea()
   Local aCampos     := {}
   Local cTmpALias2  := ""
   Local cArq        := ""
   Local _sQuery     := ""
   Local _sCodCli    := ""
   Local _nCont      := 0
   Local nX          := 0
   Local oOk 	      := LoadBitmap( GetResources(), "LBOK" )
	Local oNo 	      := LoadBitmap( GetResources(), "LBNO" )
   Private VISUAL    := .F.
	Private INCLUI    := .F.
	Private ALTERA    := .F.
	Private DELETA    := .F.
	Private aListBox1 := {}
	Private oListBox1
   
   //POPULA O ARRAY DE SELECAO
   cTmpAlias2 := GetNextAlias()
   _sQuery   := ""
   _sQuery   += " SELECT SA1.A1_COD, "
   _sQuery   += "        SA1.A1_NOME "
   _sQuery   += "   FROM "+RetSqlName("SA1")+" SA1 "
   _sQuery   += "  WHERE SA1.D_E_L_E_T_ = '' "
   _sQuery   += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
   _sQuery   += " ORDER BY SA1.A1_COD "
   _sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),cTmpAlias2,.F.,.F.)
	Do While !(cTmpAlias2)->(Eof())
      Aadd(aListBox1,{.F.,(cTmpAlias2)->A1_COD,(cTmpAlias2)->A1_NOME})
      (cTmpAlias2)->(DbSkip())
   EndDo
   (cTmpAlias2)->(DbCloseArea())
   RestArea(_aArea)
   
   //APRESENTA A TELA PARA O USUARIO
   DEFINE MSDIALOG _oDlg TITLE "Sele็ใo de Clientes" FROM 178,181 TO 548,717 PIXEL
   
   @ 002,001 ListBox oListBox1 Fields ;
		HEADER "","Codigo","Descricao";
		Size 267,168 Of _oDlg Pixel;
		ColSizes 50,50;
	On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
	oListBox1:SetArray(aListBox1)
	
	oListBox1:bLine := {|| {;
	If(aListBox1[oListBox1:nAT,1],oOk,oNo),;
		aListBox1[oListBox1:nAT,02],;
		aListBox1[oListBox1:nAT,03]}}
	
   @ 173,231 Button "OK" Size 037,012 Action(_oDlg:End())PIXEL OF _oDlg
   ACTIVATE MSDIALOG _oDlg CENTERED
   
   //agrupa os registros selecionados
   For nX:=1 To Len(aListBox1)
      If aListBox1[nX,1] != .F.
         _sCodCli += ",'" + aListBox1[nX,2]+"'"
      EndIf
   Next nX
   
   _sCodCli := SUBSTR(_sCodCli,2)
   
Return(_sCodCli)