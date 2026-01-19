#INCLUDE "rwmake.ch"
#define PAD_LEFT            0
#define PAD_RIGHT           1
#define PAD_CENTER          2

User Function DV_CARTA()

dbSelectArea("SA1")
cPerg   :=Padr("DVCART",Len(SX1->X1_GRUPO))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros        ³
//³ mv_par01      // Serie  da nf de            ³
//³ mv_par02      // Numero da nf de            ³
//³ mv_par03      // Serie  da nf ate           ³
//³ mv_par04      // Numero da nf ate           ³
//³ mv_par05      // Data referencia            ³
//³ mv_par06      // Codigo da Correcao         ³
//³ mv_par07      // Numero de vias             ³
//³ mv_par08      // Modo de impressao          ³
//³                  1-Grafico                  ³
//³                  2-Normal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

if mv_par08 == 1
   // impressao modo grafico 
   RptStatus({|| RunReport()})
   Return
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString :="SF2"
titulo  :="Comunicacao de irregularidade em documento fiscal"
cDesc1  :="Este programa irá imprimir a lista de promocao conforme parametros " 
cDesc2  :="especificados anteriormente. "
cDesc3  :=""
tamanho :="M"
aReturn :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   :=Padr("DVCART",Len(SX1->X1_GRUPO))
cNomePrg:="DV_CARTA" 
wnrel   :="DV_CARTA"
cTitulo :="Comunicacao de irregularidade em documento fiscal"
nTipo   := 0
_nSalto := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif
SetDefault(aReturn,cString)
If nLastKey==27
   Return
Endif

RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 22/06/01 ==>    RptStatus({|| Execute(RptDetail)})

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()

//Inicializa  regua de impressao
SetRegua(LastRec())

_cLinha1 := space(80)
_cLinha2 := space(80)

@ 200, 050 TO 300, 550 DIALOG oDlg1 TITLE "Dados da correcao"
@ 005, 005 Say "Correcao  : "
@ 005, 040 GET _cLinha1 PICTURE "@!" SIZE 190,20
@ 015, 040 GET _cLinha2 PICTURE "@!" SIZE 190,20
@ 030, 210 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED

//Inicializa os codigos de caracter Comprimido/Normal da impressora
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cabec1 := "                                          COMUNICACAO DE IRREGULARIDADE EM DOCUMENTO FISCAL                                       " 
//cabec2 := "                                       (Art. 266 do Decreto 83.263/79 e Legislacao do I.C.M.S)                                    "
*****                1         2         3         4         5         6         7         8         9         0         1         2         3  
*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

DbSelectArea("SF2")
DbSetOrder(1)
If !DbSeek(xFilial("SF2")+MV_PAR02+MV_PAR01,.T.)
   Msginfo("Serie/Nota fiscal nao cadastrada !","Verifique !")
   Return   
Endif

If empty(MV_PAR05)
   Msginfo("Data de referencia nao informada !","Verifique !")
   Return   
Endif

SetRegua(RecCount())

DO WHILE SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE <= XFILIAL("SF2")+MV_PAR04+MV_PAR03

   FOR _X:=1 TO MV_PAR07 
      
      If SF2->F2_TIPO != "D"
	      
	      DbSelectarea("SA1")
	      DbSetorder(1)
	      DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	
	      IncRegua()
		
	      //Verifica o cancelamento pelo usuario	
	      If lAbortPrint
	         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	         Exit
	      Endif
		
	      //Impressao do cabecalho do relatorio
	      If li >= 58   
	         li:=01
	         @ li, 000 PSAY "                                          COMUNICACAO DE IRREGULARIDADE EM DOCUMENTO FISCAL                                       "
	         li++
	         @ li, 000 PSAY "                                              ( Ajuste SINIEF de 30 de Março de 2007 )                                            "
	         li++
	      Endif
		
	      li:=li+1
	
	      @ li, 000 PSAY "Caxias do Sul, " + str(day(dDatabase),2) + " de " + mesextenso(month(ddatabase)) + " de " + str(year(ddatabase),4)
	      li:=li+1
	      @ li, 000 PSAY "Ilmo(s) Sr(s)."
	      li:=li+1
	      @ li, 000 PSAY SA1->A1_NOME
	      li:=li+1
	      @ li, 000 PSAY SA1->A1_END
	      li:=li+1
	      @ li, 000 PSAY SA1->A1_BAIRRO
		   li:=li+1
	   	@ li, 000 PSAY trim(SA1->A1_MUN) + " - "+ SA1->A1_EST
		   li:=li+1
	   	@ li, 000 PSAY "CGC "+SA1->A1_CGC
		   li:=li+1
	   	@ li, 000 PSAY "INSC EST "+SA1->A1_INSCR
		   li:=li+3
	   
	   Else //UTILIZA FORNECEDOR
	      
	      DbSelectarea("SA2")
	      DbSetorder(1)
	      DbSeek(xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	
	      IncRegua()
		
	      //Verifica o cancelamento pelo usuario	
	      If lAbortPrint
	         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
	         Exit
	      Endif
		
	      //Impressao do cabecalho do relatorio
	      If li >= 58   
	         li:=01
	         @ li, 000 PSAY "                                          COMUNICACAO DE IRREGULARIDADE EM DOCUMENTO FISCAL                                       "
	         li++
	         @ li, 000 PSAY "                                              ( Ajuste SINIEF de 30 de Março de 2007 )                                            "
	         li++
	      Endif
		
	      li:=li+1
	
	      @ li, 000 PSAY "Caxias do Sul, " + str(day(dDatabase),2) + " de " + mesextenso(month(ddatabase)) + " de " + str(year(ddatabase),4)
	      li:=li+1
	      @ li, 000 PSAY "Ilmo(s) Sr(s)."
	      li:=li+1
	      @ li, 000 PSAY SA2->A2_NOME
	      li:=li+1
	      @ li, 000 PSAY SA2->A2_END
	      li:=li+1
	      @ li, 000 PSAY SA2->A2_BAIRRO
		   li:=li+1
	   	@ li, 000 PSAY trim(SA2->A2_MUN) + " - "+ SA2->A2_EST
		   li:=li+1
	   	@ li, 000 PSAY "CGC "+SA2->A2_CGC
		   li:=li+1
	   	@ li, 000 PSAY "INSC EST "+SA2->A2_INSCR
		   li:=li+3
	   
	   EndIf
	   
   	@ li, 000 PSAY "REFERENTE NOTA FISCAL N. " + SF2->F2_DOC +"  SERIE"+ SF2->F2_SERIE + " de " + dtoc(SF2->F2_EMISSAO)
	   li:=li+2
   
  	   @ li, 000 PSAY "Prezado(s) Senhor(es)"
      li:=li+2
   
  		@ li, 000 PSAY "        Em atendimento as disposicoes do artigo 266 e paragrafos do Decreto 83.263/79 - RIPI - e Regulamento  "
      li:=li+1
      @ li, 000 PSAY " do Imposto Sobre Circulacao de Mercadorias - ICMS - na conferencia a que procedi(emos), encontrei(amos) a(s) " 
      li:=li+1
      @ li, 000 PSAY " irregularidade(s)  abaixo  assinalada(s)  pelo(s)  respectivo(s)  codigo(s),  pedindo  considerar(em)  a(s)  "
      li:=li+1
		@ li, 000 PSAY " correcao(es) adiante efetuada(s), alem das providencias cabiveis: "         

      li:=li+2
   
      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      li:=li+1
      @ li, 000 PSAY "|COD. | Especificacao                |COD. | Especificacao               |COD. | Especificacao                     |" 
      li:=li+1
      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      li:=li+1
      @ li, 000 PSAY "| 01. | Razao Social                  | 18. | Classificacao Fiscal         | 35. | Despesas Frete                  |" 
      li:=li+1                                           
      @ li, 000 PSAY "| 02. | Endereco                      | 19. | Aliquota do IPI              | 36. | Desespesas Seguro               |" 
      li:=li+1                                            
      @ li, 000 PSAY "| 03. | Municipio                     | 20. | Valor do IPI                 | 37. | Total de Despesas Acessórias    |"
      li:=li+1
      @ li, 000 PSAY "| 04. | Estado                        | 21. | Base de Calculo do IPI       | 38. | Rasuras                         |"
      li:=li+1
      @ li, 000 PSAY "| 05. | No Inscr. no CNPJ/CPF         | 22. | Valor total da nota          | 39. | No Nota Fiscal	                 |"
      li:=li+1
      @ li, 000 PSAY "| 06. | No. de Inscr. Estadual        | 23. | Aliquota do ICMS             | 40. | Serie Errada 		              |"
      li:=li+1
      @ li, 000 PSAY "| 07. | Natureza da Operacao          | 24. | Valor do ICMS                | 41. | Local de Saida Mercadorias      |"
      li:=li+1
      @ li, 000 PSAY "| 08. | Cod. Fiscal da Operacao       | 25. | Base de Calculo do ICMS      | 42. | Local de entrega das Mercadorias|"
      li:=li+1
      @ li, 000 PSAY "| 09. | Via dde Transporte            | 26. | Nome do Trnsportador         | 43. | Motivo da Devolucao             |"
      li:=li+1
      @ li, 000 PSAY "| 10. | Data da Emissao               | 27. | End. do Transportador        | 44. | Disc. Mao de Obra Aplicada      |"
      li:=li+1
      @ li, 000 PSAY "| 11. | Data da Saida                 | 28. | Termo Isencao do IPI         | 45. | Valor da Mao de Obra Aplicada   |"
      li:=li+1
      @ li, 000 PSAY "| 12. | Data da Entrada               | 29. | Termo Isencao ICMS           | 46. | Condicoes de pagamento          |"
      li:=li+1
      @ li, 000 PSAY "| 13. | Unidade(Produto)              | 30. | Peso Bruto                   | 47. | Data da Entrega                 |"
      li:=li+1
      @ li, 000 PSAY "| 14. | Quantidade(Produto)           | 31. | Peso Liquido                 | 48. | Dec. Exig. P/Art 207 e SS RIPI  |"
      li:=li+1
      @ li, 000 PSAY "| 15. | Descricao dos produtos        | 32. | Marca dos Volumes            | 49. | Fatura                          |"
      li:=li+1   
      @ li, 000 PSAY "| 16. | Preco Unitario                | 33. | Numero de Volumes            | 50. | Outros                          |"
      li:=li+1
      @ li, 000 PSAY "| 17. | Valor Total do Produto        | 34. | Especies dos Volumes 												              |"
      li:=li+1
      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      li:=li+2

      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      li:=li+1
      @ li, 000 PSAY "| COD |                           Retificacoes a serem consideradas                                                |" 
      li:=li+1
      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      _prtCorr(mv_par06)
      @ li, 000 PSAY "+------------------------------------------------------------------------------------------------------------------+"
      li:=li+2

      @ li, 000 PSAY "         De acordo com o paragrafo 4. do Art. 266, far-se-a comunicacao por carta, da qual o expedidor conservara   "
      li:=li+1
      @ li, 000 PSAY " copia provada a expedicao com 'AR' do correio ou recibo do proprio destinatario, firmado na copia da carta.        "
      li:=li+1
      //@ li, 000 PSAY "         A fim de serem atendidas as disposicoes legais, solicito(amos) seja esta anexada a via do documento fiscal "
      //li:=li+1
      //@ li, 000 PSAY " em questao devolvendo-nos a copia com seu 'CIENTE'. " 
         
      li:=li+3   
      @ li, 000 PSAY " Acusamos o recebimento da 1a via "  
      @ li, 070 PSAY " Sem outro para o momento, subscrevemo-nos"        
      li:=li+1     
      @ li, 080 PSAY "Atenciosamente,"  
      li:=li+1
      @ li, 000 PSAY "|------------------------------------|"																	  
      li:=li+2   
      @ li, 000 PSAY "| __________________________________ |"	  
      @ li, 070 PSAY "   ________________________________   "     
      li:=li+1   
      @ li, 000 PSAY "|      (Local e Data)                |"	
      @ li, 070 PSAY "     (Carimbo e assinatura)           "																	
      li:=li+1
      @ li, 000 PSAY "|                                    |"
      li:=li+1 
      @ li, 000 PSAY "| __________________________________ |"
      li:=li+1
      @ li, 000 PSAY "|    (Carimbo e Assinatura)          |"  
      li:=li+1
      @ li, 000 PSAY "|------------------------------------|"    
      li:=li+1
      /*
      @ li, 070 PSAY "ATENCIOSAMENTE"
   
      li:=li+3
   
      @ li, 085 PSAY "______________________________"
      li:=li+1
      @ li, 085 PSAY "     CARIMBO E ASSINATURA     "
      li:=li+1
      @ li, 000 PSAY ""
      */
      li:=90

   Next 

   dbselectarea("SF2")
   dbskip()

ENDDO

Set Device to Screen
If aReturn[5] == 1
   Set Printer To 
   DbCommitAll()
   ourspool(wnrel)
Endif
MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  06/05/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport()

Private oFont, cCode

nHeight   := 15
lBold     := .F.
lUnderLine:= .F.
lPixel    := .T.
lPrint    := .F.
nPag      := 0
nLin      := 050
n         := 150

oFont := TFont():New( "Arial",,nHeight,,lBold,,,,,lUnderLine )
oFont3:= TFont():New( "Arial",,12,,.t.,,,,,.f. )
oFont5:= TFont():New( "Arial",,10,,.f.,,,,,.f. )
oFont9:= TFont():New( "Arial",,8,,.f.,,,,,.f. )

oFont1:= TFont():New( "Times New Roman",,28,,.t.,,,,,.t. )
oFont2:= TFont():New( "Times New Roman",,14,,.t.,,,,,.f. )
oFont4:= TFont():New( "Times New Roman",,20,,.t.,,,,,.f. )
oFont7:= TFont():New( "Times New Roman",,18,,.t.,,,,,.f. )
oFont11:=TFont():New( "Times New Roman",,18,,.t.,,,,,.t. )

oFont6:= TFont():New( "HAETTENSCHWEILLER",,10,,.t.,,,,,.f. )

oFont8 :=TFont():New( "Free 3 of 9",,44,,.t.,,,,,.f. )
oFont10:=TFont():New( "Free 3 of 9",,38,,.t.,,,,,.f. )

oPrn := TMSPrinter():New( "Lista de Promocao" )

SetRegua(RecCount())

DbSelectArea("SF2")
DbSetOrder(1)
If !DbSeek(xFilial("SF2")+MV_PAR02+MV_PAR01,.T.)
   Msginfo("Serie/Nota fiscal nao cadastrada !","Verifique !")
   Return   
Endif

If empty(MV_PAR05)
   Msginfo("Data de referencia nao informada !","Verifique !")
   Return   
Endif

_cLinha1 := space(80)
_cLinha2 := space(80)

@ 200, 050 TO 300, 550 DIALOG oDlg1 TITLE "Dados da correcao"
@ 005, 005 Say "Correcao  : "
@ 005, 040 GET _cLinha1 PICTURE "@!" SIZE 190,20
@ 015, 040 GET _cLinha2 PICTURE "@!" SIZE 190,20
@ 030, 210 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 CENTERED


DO WHILE SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE <= XFILIAL("SF2")+MV_PAR04+MV_PAR03

   FOR _X:=1 TO MV_PAR07 

       dbselectarea("SA1")
       dbsetorder(1)
       dbseek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)

       IncRegua()
	
       //Verifica o cancelamento pelo usuario
       If lAbortPrint
          @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
          Exit
       Endif
	
       //Impressao do cabecalho do relatorio
       oPrn:EndPage()
       oPrn:StartPage()

       nLin:= 050

       ImpCarta()

    NEXT _X

   dbselectarea("SF2")
   dbskip()

ENDDO

oPrn:EndPage()
oPrn:Preview()

MS_FLUSH()

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime as informacoes da carta                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ImpCarta()

//cBitMap:= "\PROTHEUS_DATA\SIGAADV\LGRL01.BMP"
//oPrn:SayBitmap (50, 010,cBitMap,750 ,150 )

oPrn:Say( 050,  400, "COMUNICACAO DE IRREGULARIDADE EM DOCUMENTO FISCAL"       , oFont2, 100  )
oPrn:Say( 100,  500, "(Art. 266 do Decreto 83.263/79 e Legislacao do I.C.M.S)" , oFont6, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, "Caxias do Sul, " + str(day(dDatabase),2) + " de " + mesextenso(month(ddatabase)) + " de " + str(year(ddatabase),4) ,oFont5,100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, "Ilmo(s) Sr(s)." , oFont5 ,100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050,  SA1->A1_NOME , oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, SA1->A1_END , oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, SA1->A1_END , oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, SA1->A1_BAIRRO ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, trim(SA1->A1_MUN) + " - "+ SA1->A1_EST ,oFont5,100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, "CGC "+SA1->A1_CGC ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, "INSC EST "+SA1->A1_INSCR ,oFont5, 100  )

nLin:=nLin+080
oPrn:Say( 150+nLin, 050, "REFERENTE NOTA FISCAL N. " + SF2->F2_DOC + " de " + dtoc(SF2->F2_EMISSAO) ,oFont6, 100  )

nLin:=nLin+080
oPrn:Say( 150+nLin, 050, "Prezado(s) Senhor(es)" ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, "        Em atendimento as disposicoes do artigo 266 e paragrafos do Decreto 83.263/79 - RIPI - e Regulamento  " ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, " do Imposto Sobre Circulacao de Mercadorias - ICMS - na conferencia a que procedi(emos), encontrei(amos) a(s) " ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, " irregularidade(s)  abaixo  assinalada(s)  pelo(s)  respectivo(s)  codigo(s),  pedindo  considerar(em)  a(s)  " ,oFont5, 100  )

nLin:=nLin+050
oPrn:Say( 150+nLin, 050, " correcao(es) adiante efetuada(s), alem das providencias cabiveis: " ,oFont5, 100  )

nLin:=nLin+100
oPrn:Say( 150+nLin,  050, " COD.  ESPECIFICACAO"  , oFont5, 100 )
oPrn:Say( 150+nLin,  700, " COD.  ESPECIFICACAO"  , oFont5, 100 )
oPrn:Say( 150+nLin, 1270, " COD.  ESPECIFICACAO"  , oFont5, 100 )

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  01.  Nota fiscal - Serie"            , oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  16.  Aliquota do IPI"                , oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  31.  Redespacho das Mercadorias"     , oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  02.  Linha do Produto "               , oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  17.  Valor do IPI"                    , oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  32.  Descricao do corpo da NF"        , oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  03.  Natureza da Operacao"             , oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  18.  Valor total dos produtos"         , oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  33.  Decl Exig Pelo Art 207 e SS RIPI" , oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  04.  % Reducao Base Calculo ICMS"    ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  19.  Valor total do IPI "            ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  34.  Local de Saida das Mercadorias" ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  05.  Data Emissao"                    ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  20.  Valor total da nota"             ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  35.  Local de Entrega de Mercadorias" ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  06.  Razao Social"               ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  21.  Aliquota do ICMS"           ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  36.  Despesa financeira"         ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  07.  Endereco"                   ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  22.  Valor do ICMS"              ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  37.  Valor da Duplicata"         ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  08.  Municipio e Estado"         ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  23.  Base de Calculo do ICMS"    ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  38.  Numero do"                  ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  09.  Inscricao do CNPJ(MF)"      ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  24.  Valor total do ICMS"        ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  39.  Dispositivo do ICMS"        ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  10.  Inscricao Estadual"         ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  25.  Saida dos produtos"         ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  40.  Dispositivo do IPI"         ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  11.  Situacao Tributaria"        ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  26.  Marca dos Volumes"          ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  41.  Classificacao Fiscal"       ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  12.  Valor do Frete"             ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  27.  Quantidade de Volumes"      ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  42.  Condicoes de Pagamento"     ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  13.  Descriminacao dos produtos" ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  28.  Peso Liquido"               ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  43.  Vencimento da Duplicata"    ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  14.  Valor Unitario"             ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  29.  Peso Bruto"                 ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  44.  Cond. Situacao Tributaria"  ,  oFont5, 100 )           

nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "  15.  Valor Total"                ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  700, "  30.  Peso da Embalagem"          ,  oFont5, 100 )           
oPrn:Say( 150+nLin, 1270, "  45.  Placa do Veiculo"           ,  oFont5, 100 )           


nLin:=nLin+150
oPrn:Say( 150+nLin,  060, "COD"                   ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  180, "C O R R E C A O "      ,  oFont5, 100 )           
nLin:=nLin+050
oPrn:Say( 150+nLin,  060, mv_par06                ,  oFont5, 100 )           
oPrn:Say( 150+nLin,  180, _cLinha1                ,  oFont5, 100 )           
nLin:=nLin+050
oPrn:Say( 150+nLin,  180, _cLinha2                ,  oFont5, 100 )           



nLin:=nLin+150
oPrn:Say( 150+nLin,  060, "         De acordo com o paragrafo 4. do Art. 266, far-se-a comunicacao por carta, da qual o expedidor conservara   "                ,  oFont5, 100 )           
nLin:=nLin+050
oPrn:Say( 150+nLin,  060, " copia provada a expedicao com 'AR' do correio ou recibo do proprio destinatario, firmado na copia da carta.        "                ,  oFont5, 100 )           
nLin:=nLin+050
oPrn:Say( 150+nLin,  060, "         A fim de serem atendidas as disposicoes legais, solicito(amos) seja esta anexada a via do documento fiscal "                ,  oFont5, 100 )           
nLin:=nLin+050
oPrn:Say( 150+nLin,  060, " em questao devolvendo-nos a copia com seu 'CIENTE'. "                ,  oFont5, 100 )           
nLin:=nLin+050


nLin:=nLin+150
oPrn:Say( 150+nLin,  1000, "ATENCIOSAMENTE"                ,  oFont5, 100 )           

nLin:=nLin+200
   
oPrn:Say( 150+nLin,  1000, "______________________________" ,  oFont5, 100 )           

nLin:=nLin+100

oPrn:Say( 150+nLin,  1000, "     CARIMBO E ASSINATURA     " ,  oFont5, 100 )           


Return

//Imprime os codigos selecionados pelo usuario
Static Function _prtCorr(mv_par06)

   Local _aArea        := GetArea()
   Local sCodigos      := ALLTRIM(mv_par06)
   Local _aOpc         := {}
   Local _sTmp         := ""
   Local _nX,_nY,cont  := 1
   
   //SEPARA A STRING EM UM ARRAY
   For _nX := 1 to Len(sCodigos)
      If substr(sCodigos,_nX, 1) != ";"
         _sTmp := _sTmp + substr(sCodigos,_nX,1)
         cont ++
      EndIf
      
      If cont == 3
         AADD(_aOpc, _sTmp)
         cont  := 1
         _sTmp := ""
      EndIf
   Next _nX
   
   //IMPRIME AS LINHAS DE CODIGO
   For _nY := 1 To Len(_aOpc)
      
	   li:=li+1
	   @ li, 000 PSAY "| " + _aOpc[_nY] + space(02) + "|"
	   If _nY == 1
		   If Empty(Alltrim(_cLinha1))
		      @ li, 008 PSAY ALLTRIM(fBuscaCpo("SX5", 1, xFilial("SX5")+"Z8"+_aOpc[_nY], "X5_DESCRI"))
		   Else
		      @ li, 008 PSAY ALLTRIM(_cLinha1)
		   EndIf
      Else
         If Empty(Alltrim(_cLinha2))
		      @ li, 008 PSAY ALLTRIM(fBuscaCpo("SX5", 1, xFilial("SX5")+"Z8"+_aOpc[_nY], "X5_DESCRI"))
		   Else
		      @ li, 008 PSAY ALLTRIM(_cLinha2)
		   EndIf
      EndIf
	   @ li, 115 PSAY "|"
   Next _nY
   li:=li+1
      
   RestArea(_aArea)
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0
	
	_aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Serie  da Nf de              ?", "",    "",	  "mv_ch1", "C", 03, 0,  0,     "G", "",	 "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "02", "Numero da Nf de              ?", "",	 "",	  "mv_ch2", "C", 09, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "03", "Serie  da Nf ate             ?", "",	 "",	  "mv_ch3", "C", 03, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "04", "Numero da Nf ate             ?", "",	 "",	  "mv_ch4", "C", 09, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "05", "Data de referencia           ?", "",	 "",	  "mv_ch5", "D", 08, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "06", "Codigo da correcao           ?", "",	 "",	  "mv_ch6", "C", 12, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "Z8", ""})
	AADD(_aRegs,{cPerg, "07", "Numero de vias               ?", "",	 "",	  "mv_ch7", "N", 02, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})
	AADD(_aRegs,{cPerg, "08", "Modo de impressao            ?", "",	 "",	  "mv_ch8", "N", 01, 0,  0,     "C", "",   "mv_par08", "Grafico",    "",           "",           "",   "",   "Normal",     "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",   ""})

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