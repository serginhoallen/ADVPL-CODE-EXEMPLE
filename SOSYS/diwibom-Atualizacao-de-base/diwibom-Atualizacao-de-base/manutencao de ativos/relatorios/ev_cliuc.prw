#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EV_CLIUC  ºJose Vergani  ³Microsiga    º Data ³  11/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de clientes com data de ultima                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Exclusivo para empresa Diwibom Ltda.                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EV_CLIUC()

Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := "com a relacao de clientes e os dados da ultima com- "
Local cDesc3        := "pra efetuada."
Local cPict         := ""
Local titulo        := "Relatorio de Clientes Com Ultima Compra"
Local nLin          := 80

//                               1         2         3         4         5         6         7         8         9         0         1          2        3         4                3                        4                        5                     6
//                      01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Local Cabec1        := "CODIGO  RAZAO SOCIAL                              MUNICIPIO                      FREQUENCIA   CONS  DT. CAD. POTENCIAL            ULT. COM.   ATRAS.   LITRAGEM "
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd          := {"Data ultima compra", "Potencial + Data ultima compra"}
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "EV_CLIUC" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "EVCUCP" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cPerg       := Padr("EV_CUC",Len(SX1->X1_GRUPO))
Private cString     := "SA1"

_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  19/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local _aArea    := GetArea()
Local _dData    := (ddatabase - mv_par05)
Local _sQuery   := ""
Local cAliasTmp := GetNextALias()

_sQuery := ""
_sQuery := " SELECT SA1.A1_COD, 
_sQuery += "        SA1.A1_LOJA, 
_sQuery += "        SA1.A1_NOME, 
_sQuery += "        SA1.A1_DTCAD, 
_sQuery += "        SA1.A1_ULTCOM,"
_sQuery += "        SA1.A1_DTCANC, 
_sQuery += "        SA1.A1_NROCOM, 
_sQuery += "        SA1.A1_MCOMPRA, 
_sQuery += "        SA1.A1_METR, "
_sQuery += "        SA1.A1_VEND, 
_sQuery += "        SA1.A1_MUN, 
_sQuery += "        SA1.A1_FREQUEN, 
_sQuery += "        SA1.A1_CODCAN, " 
//_sQuery += "        (CASE WHEN SA1.A1_KPOTEN1 = '' THEN SA1.A1_KPOTEN2 ELSE SA1.A1_KPOTEN1 END) AS POTENCIAL "
_sQuery += "        SA1.A1_KNVPOTE AS POTENCIAL "
_sQuery += "   FROM "+RetSqlName("SA1") + " SA1 "
_sQuery += "  WHERE SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_FILIAL = '"+xFilial("SA1")+"'"
_sQuery += "    AND SA1.A1_COD     BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SA1.A1_VEND    BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
//_sQuery += "    AND SA1.A1_POTENCI BETWEEN '"+mv_par11+"' AND '"+mv_par12+"' "
If mv_par06 <> 3
   _sQuery += "    AND SA1.A1_POSFREG = '" + IIf(mv_par06==1,"S","N") + "' "
EndIf
_sQuery += "    AND SA1.A1_ULTCOM <= '" + dtos(_dData) + "' "
_sQuery += "    AND SA1.A1_ULTCOM <> '' "

If aReturn[8] == 1
   // data da ultima compra
	_sQuery += " ORDER BY SA1.A1_VEND, "
	_sQuery += "          SA1.A1_ULTCOM, " 
	_sQuery += "          SA1.A1_COD, "
	_sQuery += "          SA1.A1_LOJA "
Else
   // potencial + data ultima compra
	_sQuery += " ORDER BY SA1.A1_VEND, "
	_sQuery += "          SA1.A1_ULTCOM, "
	_sQuery += "          SA1.A1_COD, "
	_sQuery += "          SA1.A1_LOJA, " 
   _sQuery += "          POTENCIAL "
EndIf
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp,.F.,.F.)
TCSetField(cAliasTmp,"A1_DTCAD" ,"D")
TCSetField(cAliasTmp,"A1_DTCANC","D")
TCSetField(cAliasTmp,"A1_ULTCOM","D")

_cQuebra := Space(06)
_nQtdReg := (cAliasTmp)->(RecCount())

ProcRegua(_nQtdReg)
(cAliasTmp)->(DbGoTop())

Do While !(cAliasTmp)->(Eof())
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lAbortPrint
      @ nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Controle de Quebra de impressao do relatorio                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If (cAliasTmp)->A1_VEND != _cQuebra
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
      
      @ nLin,000 Psay "ROTA: " + (cAliasTmp)->A1_VEND + " - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+(cAliasTmp)->A1_VEND, "A3_NOME"))
      nLin++
      @ nLin,000 Psay __PrtThinLine()
      nLin+=2
      
      _cQuebra := (cAliasTmp)->A1_VEND
      _nQtCli := 0
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Controle de Impressao do cabecalho do relatorio                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nLin > 58 // Salto de Página. Neste caso o formulario tem 58 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
   
   IncProc()

   @ nLin, 000 PSAY (cAliasTmp)->A1_COD
   @ nLin, 008 PSAY (cAliasTmp)->A1_NOME
   @ nLin, 050 PSAY (cAliasTmp)->A1_MUN
   Do Case
      Case (cAliasTmp)->A1_FREQUEN == "1"
           @ nLin, 81 PSAY (cAliasTmp)->A1_FREQUEN+"-"+"Semanal  "
      Case (cAliasTmp)->A1_FREQUEN == "2"
           @ nLin, 81 PSAY (cAliasTmp)->A1_FREQUEN+"-"+"Bisemanal"
      Case (cAliasTmp)->A1_FREQUEN == "3"
           @ nLin, 81 PSAY (cAliasTmp)->A1_FREQUEN+"-"+"Quinzen.0"
      Case (cAliasTmp)->A1_FREQUEN == "4"
           @ nLin, 81 PSAY (cAliasTmp)->A1_FREQUEN+"-"+"Quinzen.1"
      Case (cAliasTmp)->A1_FREQUEN == "7" //20180510
           @ nLin, 81 PSAY (cAliasTmp)->A1_FREQUEN+"-"+"Mensal"           
   EndCase
   
   //-----------------------------------------
	// Calculo da Quantidade de Conservadoras
	//-----------------------------------------
   _nCons := _totCons((cAliasTmp)->A1_COD,(cAliasTmp)->A1_LOJA)
   @ nLin, 094 PSAY TRANSFORM(_nCons,"9999")
   @ nLin, 100 PSAY (cAliasTmp)->A1_DTCAD
   
   
   If (cAliasTmp)->POTENCIAL == "S"
     @ nLin, 113 PSAY "Silver"
   Elseif (cAliasTmp)->POTENCIAL == "B"
   	@ nLin, 113 PSAY "Bronze"
   Elseif (cAliasTmp)->POTENCIAL == "G"
   	@ nLin, 113 PSAY "Gold"
   Elseif (cAliasTmp)->POTENCIAL == "P"
   	@ nLin, 113 PSAY "Platinum"
   Endif
   /*
   _cPot1 := fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->A1_COD+(cAliasTmp)->A1_LOJA,"A1_KPOTEN1")
   _cPot2 := fBuscaCpo("SA1",1,xFilial("SA1")+(cAliasTmp)->A1_COD+(cAliasTmp)->A1_LOJA,"A1_KPOTEN2")
   If Empty(_cPot2)
      //VIP=+10.000;A=10.000 a 3.001;B=1.501 a 3.000;C=501 a 1.500;D=0 a 500;CN=NOVOS
      Do Case
         Case (cAliasTmp)->POTENCIAL == "VIP"
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": +10.000"
         Case (cAliasTmp)->POTENCIAL == "A  "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 10.000 a 3.001"
         Case (cAliasTmp)->POTENCIAL == "B  "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 3.000 a 1.501"
         Case (cAliasTmp)->POTENCIAL == "C  "
         	@ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 1.500 a 501"
         Case (cAliasTmp)->POTENCIAL == "D  "
         	@ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 500 a 0"
         Case (cAliasTmp)->POTENCIAL == "CN "
         	@ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": NOVO"
      EndCase
   Else
      //VIP=+30.000;A=10.001 a 30.000;B=3.001 a 10.000;C=501 a 3.000;D=0 a 500;CN=NOVOS
      Do Case
         Case (cAliasTmp)->POTENCIAL == "VIP"
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": +30.000"
         Case (cAliasTmp)->POTENCIAL == "A  "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 30.000 a 10.001"
         Case (cAliasTmp)->POTENCIAL == "B  "
      		@ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 10.000 a 3.001"
         Case (cAliasTmp)->POTENCIAL == "C  "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 3.000 a 501"
         Case (cAliasTmp)->POTENCIAL == "D  "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": 500 a 0"
         Case (cAliasTmp)->POTENCIAL == "CN "
            @ nLin, 110 PSAY ALLTRIM((cAliasTmp)->POTENCIAL) + ": NOVO"
      EndCase
   EndIf
   */
   @ nLin, 130 PSAY (cAliasTmp)->A1_ULTCOM
   @ nLin, 143 PSAY TRANSFORM((cAliasTmp)->A1_METR,"9999")
   
   //---------------------------------------
	// Calculo da Quantidade de Volumes      
	//---------------------------------------
   _nTotlit := _totLit((cAliasTmp)->A1_COD,(cAliasTmp)->A1_LOJA)
   @ nLin, 149 PSAY transform(_nTotlit,"999,999.99")
   
   nLin ++

   _nQtCli := _nQtCli + 1

   (cAliasTmp)->(DbSkip())

   //IMPRIME TOTAL DE CLIENTES DO VENDEDOR
   If (cAliasTmp)->A1_VEND != _cQuebra
      nLin++
      @ nLin,000 PSAY "Quantidade de clientes do Vendedor " + alltrim(_cQuebra) + ': ' + tran(_nQtCli,'@E 99,999')
      nLin+=2
   Endif

EndDo

nLin+=2
@ nLin,000 PSAY "Quantidade Total de clientes listados: " + tran(_nQtdReg,'@E 99,999')

(cAliasTmp)->(DbCloseArea())

RestArea(_aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ _totCons  ³ Autor ³ Jose Vergani         ³ Data ³19/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna para o relatorio o total de conservadoras que estao³±±
±±³          ³ em poder do cliente no intervalo de datas informadas nos   ³±±
±±³          ³ parametros do relatorio.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _totCons(_cCodCli, _cLojCli)

Local _aArea    := GetArea()
Local cTmpAlias := GetNextAlias()
Local _sQuery   := ""
Local nQtdCons  := 0

_sQuery := ""
_sQuery := " SELECT COUNT(ST9.T9_CLIENTE) AS CONSERVADORAS "
_sQuery += "   FROM "+RetSqlName("ST9") + " ST9 "
_sQuery += "  WHERE ST9.D_E_L_E_T_ = '' "
_sQuery += "    AND ST9.T9_FILIAL  = '"+XFILIAL("ST9")+"' "
_sQuery += "    AND ST9.T9_CLIENTE = '"+_cCodCli+"' "
_sQuery += "    AND ST9.T9_LOJACLI = '"+_cLojCli+"' "
DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias, .T., .F.)
If !(cTmpAlias)->(Eof())
   nQtdCons := (cTmpAlias)->CONSERVADORAS
EndIf
(cTmpAlias)->(DbCloseArea())

RestArea(_aArea)

Return(nQtdCons)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ _totLit   ³ Autor ³ Jose Vergani         ³ Data ³19/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna para o relatorio o total de litros que o cliente   ³±±
±±³          ³ acumulou dentro do intervalo de datas informadas nos para- ³±±
±±³          ³ metros do relatorio.                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _totLit(_cCodCli, _cLojCli)

Local _aArea    := GetArea()
Local cTmpAlias := GetNextAlias()
Local _sQuery   := ""
Local nTotLit   := 0

_sQuery := ""
_sQuery := " SELECT SUM(SZY.ZY_LITROS) AS LITROS "
_sQuery += "   FROM "+RetSqlName("SZY") + " SZY "
_sQuery += "  WHERE SZY.D_E_L_E_T_ = '' "
_sQuery += "    AND SZY.ZY_FILIAL  = '"+XFILIAL("SZY")+"' "
_sQuery += "    AND SZY.ZY_CLI     = '"+_cCodCli+"'  "
_sQuery += "    AND SZY.ZY_LOJA    = '"+_cLojCli+"' "  
_sQuery += "    AND SZY.ZY_ANO+SZY.ZY_MES BETWEEN  '"+MV_PAR08+MV_PAR07+"' and '"+MV_PAR10+MV_PAR09+"'"
//_sQuery += "    AND SZY.ZY_MES BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR09+"'"
//_sQuery += "    AND SZY.ZY_ANO BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR10+"'"
DbUseArea( .T., "TOPCONN", TCGENQRY(,,_sQuery), cTmpAlias, .T., .F.)
If !(cTmpAlias)->(Eof())
   nTotLit := (cTmpAlias)->LITROS
EndIf
(cTmpAlias)->(DbCloseArea())

RestArea(_aArea)

Return(nTotLit)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Evandro Mugnol       ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03    DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    PYME   GRPSXG   HELP  PICTURE     IDFIL
AADD(_aRegs,{cPerg, "01", "Da Nota Fiscal ?              ", "",    "",    "mv_ch1", "C", 09, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "S",   "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "01", "Cliente de         ?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "02", "Cliente ate        ?          ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "03", "Do vendedor        ?          ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "04", "Ate o vendedor     ?          ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "05", "Nao compra (N) dias ?         ", "",    "",    "mv_ch5", "N", 03, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "999",      "" })
AADD(_aRegs,{cPerg, "06", "Posicao freguesia   ?         ", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",           "mv_par06", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "Ambos", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "07", "Mes De Ref Volumes ?          ", "",    "",    "mv_ch7", "C", 02, 0,  0,     "G", "",           "mv_par08", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "99",       "" })
AADD(_aRegs,{cPerg, "08", "Ano De Ref Volumes ?          ", "",    "",    "mv_ch8", "C", 04, 0,  0,     "G", "",           "mv_par09", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "9999",     "" })
AADD(_aRegs,{cPerg, "09", "Mes Ate Ref Volumes ?         ", "",    "",    "mv_ch9", "C", 02, 0,  0,     "G", "",           "mv_par10", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "99",       "" })
AADD(_aRegs,{cPerg, "10", "Ano Ate Ref Volumes ?         ", "",    "",    "mv_cha", "C", 04, 0,  0,     "G", "",           "mv_par11", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "9999",     "" })
//AADD(_aRegs,{cPerg, "11", "Potencial de  ?               ", "",    "",    "mv_chb", "C", 01, 0,  0,     "G", "",           "mv_par12", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
//AADD(_aRegs,{cPerg, "12", "Potencial ate ?               ", "",    "",    "mv_chc", "C", 01, 0,  0,     "G", "",           "mv_par13", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)
Return