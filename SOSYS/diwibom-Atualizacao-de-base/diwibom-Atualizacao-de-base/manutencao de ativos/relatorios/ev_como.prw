#include 'rwmake.ch'

* ---------------------------------------------------------------------------- *
* Programa..: Ev_Como.prw                                                      *
* Autor.....: Evandro/Maira                                                    *
* Data......: Julho, 2004                                                      *
* Nota......: Impressao do contrato de comodato das conservadoras cadastradas  *
* Uso.......: Divibom                                                          *
* ---------------------------------------------------------------------------- *

User Function ev_como()

DbSelectArea("ST9")
DbSetOrder(3)
DbGoTop()

cString  := "ST9"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir o contrato")
cDesc2   := OemToAnsi("de comodato de conservadoras cadastradas.") 
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "EV_COMO"
aLinha   := { }
nLastKey := 0
titulo   := "Contrato de Comodato"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
wnrel    := "EV_COMO"
cPerg    := Padr("EV_COM",Len(SX1->X1_GRUPO))

ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do Contrato                           ³
//³ mv_par02              Ate Contrato                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Set Filter To
   Return
Endif

RptStatus({|| RptDetail() })

Return NIL


**************************
static Function RptDetail
**************************

DbSelectArea("SD2")
DbSetOrder(1)                        

DbSelectArea("ST9")
DbSetOrder(15)
DbSeek(xFilial("ST9")+mv_par01,.t.)
@ 01, 00 PSAY Chr(18)
@ 01, 01 PSAY " "
@ 01, 02 PSAY Chr(15)
Do While !Eof() .And. ST9->T9_FILIAL== xFilial("ST9") .And. ST9->T9_CONTRAT <= mv_par02

   if ST9->T9_CLIENTE == "099999" .or. ST9->T9_CLIENTE == "999999"
      dbselectarea("ST9")
      dbskip()                           
      loop
   endif       


   if ST9->T9_CONTRAT < mv_par01 .or. ST9->T9_CONTRAT > mv_par02
      dbselectarea("ST9")
      dbskip()     
      loop
   endif
   

   DbSelectArea("SD2")
   DbSetOrder(3)
   DbSeek(xFilial("SD2")+ST9->T9_NOTA)

   If ( Trim(D2_COD) == "QUIOSQUE" )
      xPr1:="Q U I O S Q U E"
   Else
      xPr1:="C O N S E R V A D O R A" 
   Endif
		
   DbSelectArea("ST7")							// Pesquisa Fabricante
   DbSetOrder(1)
   DbSeek(xFilial("ST7")+ST9->T9_FABRICA)

   DbSelectArea("SA1")							// Pesquisa Vendedor
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+ST9->T9_CLIENTE+ST9->T9_LOJACLI)

   if SA1->A1_VEND < mv_par03 .or. SA1->A1_VEND > mv_par04
      dbselectarea("ST9")
      dbskip()     
      loop
   endif      

   DbSelectArea("ST9")
   xCGC  := Subs(SM0->M0_CGC,1,2)+"."+Subs(SM0->M0_CGC,3,3)+"."+Subs(SM0->M0_CGC,6,3)+"/"+Subs(SM0->M0_CGC,9,4)+"-"+Subs(SM0->M0_CGC,13,2)
   xCGCc := Subs(SA1->A1_CGC,1,2)+"."+Subs(SA1->A1_CGC,3,3)+"."+Subs(SA1->A1_CGC,6,3)+"/"+Subs(SA1->A1_CGC,9,4)+"-"+Subs(SA1->A1_CGC,13,2)
   DD    := StrZero(Day(dDataBase),2)
   MM    := StrZero(Month(dDataBase),2)
   AA    := StrZero(Year(dDataBase),4)

   If MM=="01"
      MES:="Janeiro  "
   Elseif  MM=="02"
      MES:="Fevereiro"
   Elseif  MM=="03"
      MES:="Marco    "
   Elseif  MM=="04"
      MES:="Abril    "
   Elseif  MM=="05"
      MES:="Maio     "
   Elseif  MM=="06"
      MES:="Junho    "
   Elseif  MM=="07"
      MES:="Julho    "
   Elseif  MM=="08"
      MES:="Agosto   "
   Elseif  MM=="09"
      MES:="Setembro "
   Elseif  MM=="10"
      MES:="Outubro  "
   Elseif  MM=="11"
      MES:="Novembro "
   Elseif  MM=="12"
      MES:="Dezembro "
   Else
      MES:="?????????"
   EndIf

   xVez := 1
   Do While xVez <= 2
      @ 08, 32 PSAY "C O N T R A T O    D E    C O M O D A T O    N R.  " + T9_CODBEM

      @ 11, 00 PSAY "1.A  COMODANTE  DIVIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS  LTDA, pessoa juridica de direito privado, estabelecida com sede na rua,"   // SM0->M0_NOMECOM
      @ 12, 00 PSAY "Governador Roberto Silveira, 1000, Bairro Santa Catarina, cidade de Caxias do Sul, RS, portadora do CNPJ  87.831.020/0001-92, neste ato"   // Upper(SM0->M0_ENDENT)
      @ 13, 00 PSAY "representada na forma de seu estatuo social, da a COMODATARIA "+Left(SA1->A1_NOME,35)+" ,pessoa juridica de direito privado  "   // Upper(AllTrim(SM0->M0_CIDENT)) + " - " + SM0->M0_ESTENT
      @ 14, 00 PSAY "estabelecida com sede na " +Left(SA1->A1_END,30) + " - " +Left(SA1->A1_MUN,13) + " - " +Left(SA1->A1_EST,2)
      @ 15, 00 PSAY ",portadora do CNPJ sob nr " + (SA1->A1_CGC) + "  neste ato igualmente representada na forma de seu estatuto  social, em COMODATO," 
      @ 16, 00 PSAY "para uso exclusivo em seu estabelecimento comercial, uma conservadora de frio, marca "+Left(ST7->T7_NOME,15)+" AF "+Left(ST9->T9_CODBEM,06)+" "+LEFT(ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_TIPMOD,"TQR_DESMOD")),21)/*Left(ST9->T9_DESMOD,21)*/+" de" 
      @ 17, 00 PSAY "sua propriedade equipada com motor, compressor e demais pertences, no valor de R$ "+Str(ST9->T9_VALCPA,10,2)+" ("+Subs(RTRIM(SUBS(EXTENSO(ST9->T9_VALCPA),001,039))+REPLICATE("*",053),001,039)+")"
      @ 18, 00 PSAY "no estado de nova e em perfeito funcionamento."
      @ 19, 00 PSAY "2. O prazo de duracao do presente contrato e indeterminado, iniciando-se na  data de sua efetiva  entrega, podendo  ser reiscindido por"
      @ 20, 00 PSAY "qualquer das partes mediante aviso previo de quinze (15) dias, independente de notificacao judial ou extrajudicial."
      @ 21, 00 PSAY "2.1. Verificada a rescisao, a COMODATARIA se obriga a devolver a conservadora de frio, dada  em  comodato, sob pena de cometer esbulho" 
      @ 22, 00 PSAY "e sujeitar-se a imediata reintegracao de posse, renunciando ao direito de retencao, a qualquer titulo, sujeitando-se ainda, a perdas e "     
      @ 23, 00 PSAY "danos que seu ato vier a causar a COMODANTE, principalmente se hover mora  na devolucao  da conservadora ou danos de qualquer  natureza" 
      @ 24, 00 PSAY "causados a mesma."
      @ 25, 00 PSAY "3. Fica expressamente proibida a utilizacao da conservadora de frio para acondicionar outros produtos que nao adquiridos da COMODANTE."
      @ 26, 00 PSAY "4. Nao e de responsabilidade da COMODANTE, a forca eletrica motriz necessaria ao normal funcionamento da  conservadora de frio  dada em"  
      @ 27, 00 PSAY "em comodato nem tampouco qualquer prejuizo advindo as mercadorias nela  depositadas, em virtude  de queda ou falta  de energia eletrica"
      @ 28, 00 PSAY "ou de qualquer outra causa."
      @ 29, 00 PSAY "5. Na hipotese de insolvencia, concordata ou falencia da COMODATARIA o presente contrato  rescindir-se-a automaticamente, podendo entao"
      @ 30, 00 PSAY "a COMODANTE retirar a conservadora de frio ora dado em comodato independente de qualquer medida judicial ou extrajudicial."
      @ 31, 00 PSAY "6. A COMODATARIA nao podera ceder ou transferir o presente contrato de comodato sem previa autorizacao da  COMODANTE."
      @ 32, 00 PSAY "7. O presente contrato obriga as partes contratantes por si, seus sucessores e herdeiros."
      @ 33, 00 PSAY "8. No caso de vendas ou transferencias do estabelecimento comercial da COMODATARIA, esta se obriga a denunciar a existencia do presente"
      @ 34, 00 PSAY "contrato de comodato aos novos adquirentes ou titulares, os quais ficam obrigados a respeita-lo em todas as suas clausulas e condicoes."
      @ 35, 00 PSAY "9. A infracao ou falta de cumprimento de qualquer das clausulas do presente contrato importara na sua  rescisao  automatica e de  pleno"
      @ 36, 00 PSAY "direito, independentemente de qualquer aviso ou notificacao judicial ou extrajudicial, sujeitando-se  a parte  infratora a  indenizar a"
      @ 37, 00 PSAY "outra por perdas e danos. Se a parte  infratora for a  COMODATARIA, ficara  tambem obrigada  a devolver imediatamente a conservadora de"
      @ 38, 00 PSAY "frio dada em comodato."
      @ 39, 00 PSAY "10. Obriga-se a COMODATARIA a zelar pela conservadora de frio que ora lhe e dada em comodato, para que a mesma permaneca em boas condi-"
      @ 40, 00 PSAY "coes de conservacao e funcionamento. Sera de responsabilidade da COMODANTE  propiciar  gratuitamente os servicos de  manutencao da con-"
      @ 41, 00 PSAY "servadora de frio, e para quaisquer outros reparos ou providencias que se fizerem  necessarios a COMODATARIA devera comunicar imediata-"
      @ 42, 00 PSAY "a COMODANTE, de modo que possa ela realizar os competentes servicos."
      @ 43, 00 PSAY "11. A COMODANTE fica assegurado o direito de vistoriar a conservadora de frio sempre que julgar conveniente, direito esse decorrente de"
      @ 44, 00 PSAY "sua qualidade de proprietaria."
      @ 45, 00 PSAY "12. A COMODATARIA compromete-se a nao transferir a conservadora dada em comodato do local onde se acha instalada, sem  previo consenti-"
      @ 46, 00 PSAY "mento da COMODANTE, sob pena de imediata rescisao do presente contrato e aplicacoes das sansoes estatuidas no item 2.1."
      @ 47, 00 PSAY "13. A COMODATARIA e vedado promover  modificacoes de numero, disticos,cores e  apresentacao da  conservadora dada em comodato, bem como"
      @ 48, 00 PSAY "introduzir qualquer alteracao sem previa a expressa autorizacao da COMODANTE, sob pena de rescisao do presente comodato."
      @ 49, 00 PSAY "14. Qualquer tolerancia as disposicoes aqui estipuladas, nao sera considerada inovacao contratual."
      @ 50, 00 PSAY "15. Fica eleito o foro da cidade onde esta situado o estabelecimento comercial da COMODATARIA, como  competente, para todas as questoes"
      @ 51, 00 PSAY "oriundas do presente contrato."
      @ 52, 00 PSAY "E por estarem justas e contratadas  assinam as partes  o  presente em  duas vias de igual  teor, juntamente  com as testemunhas abaixo,"
      @ 53, 00 PSAY "a tudo presente."

      @ 55, 50 PSAY AllTrim(SM0->M0_CIDENT)+", "+DD+" de "+MES+" de "+AA+"."
        
      @ 58, 04 PSAY "_____________________________________________________                          _____________________________________________________"
      @ 59, 04 PSAY "                     COMODANTE                                                                T E S T E M U N H A  -  1"

      @ 62, 04 PSAY "_____________________________________________________                          _____________________________________________________"
      @ 63, 04 PSAY "           COMODATARIO NOME LEGIVEL E CPF                                                      T E S T E M U N H A  -  2"
      @ 64, 04 PSAY "."
      
      xVez := xVez + 1
   Enddo
   DbSelectArea("ST9")
   DbSkip()
Enddo

@ 66,00 psay ""

Set Device To Screen
If aReturn[5] == 1
   Set Printer To 
   dbCommitAll()
   ourspool(wnrel)
Endif

MS_Flush()

Return NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
***************************
static Function ValidPerg  
***************************
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Contrato  de       ?","Contrato  de       ?","Contrato  de       ?","mv_ch1","C",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Contrato ate       ?","Contrato ate       ?","Contrato ate       ?","mv_ch2","C",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Vendedor  de       ?","Vendedor  de       ?","Vendedor  de       ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"04","Vendedor ate       ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
    	 If j<=Len(aRegs[i])
	        FieldPut(j,aRegs[i,j])
	     Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)

Return

