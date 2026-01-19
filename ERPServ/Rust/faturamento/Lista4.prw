#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO5     º Autor ³ AP6 IDE            º Data ³  31/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Lista4()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1       := "Este programa tem como objetivo imprimir lista de preço."
Local cDesc2       := ""
Local cDesc3       := ""
Local cPict        := ""
Local titulo       := "Lista de Preços"
Local nLin         := 80
//       012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//Local Cabec1     := " Codigo        Descrição                         Composição das Embalagens          Volume          Peso           NCM            IPI         Preço 18%      Preço 12%      Preço 7%      Preço EXP       Preço RR"
Local Cabec1       := "                         Codigo       Descrição                       Composição   Relação   Relação  Volume      Peso        NCM          IPI      Preço 18%     Preço 12%      Preço 7%      Preço RR"
//Local Cabec2     := "0    1    2    3    4    5    6    7    8    9   10   11   12   13   14   15 I  16    17   18   19   20   21   22   23   24  25   26   27   28   27   30   31   32   33  34   35   36"
Local Cabec2       := "                                                                      Embalagens  Embalagens Mistura        "
Local imprime      := .T.
Local aOrd         := {"Cod","Descrição"}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "G" // Tamanho do Relatorio
Private nomeprog   := "Lista4" // Nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1,"Administracao",2,2,1,"",1}
Private nLastKey   := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "Lista4" // Nome do arquivo usado para impressao em disco
Private _Prod1      := ""
Private _Prod2      := ""
Private _ceme1     := ""
Private _ceme2     := ""

PRIVATE cPerg	:= "LISTAG"
AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

Private cString := "SB5"

dbSelectArea(cString)
dbSetOrder(1)
//dbGotop()
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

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
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  31/07/08   º±±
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

Local nOrdem := aReturn[8]

dbSelectArea(cString)
If nOrdem == 1
	dbSetOrder(1)
ElseIf nOrdem == 2
	dbSetOrder(7)
Endif

SetRegua(RecCount())

dbSeek(xFilial("SB5")+ MV_PAR01,.T.)
While !EOF() .and. SB5->B5_COD <= MV_PAR02
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin > 65 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 10
	Endif
	
	_Prod1 := SB5->B5_COD
	_ceme1 := SB5->B5_CEME
	
	If MV_PAR03 == 2  //2 = Todos os produtos sai na lista
		
		If nOrdem == 1
			If SUBSTR(_Prod1,1,9) <> SUBSTR(_Prod2,1,9)
				@nLin,00 PSAY "                  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
				_Prod2 := SB5->B5_COD
				nLin := nLin + 1
			EndIf
		ElseIf nOrdem == 2
			If _ceme1 <> _ceme2
				@nLin,00 PSAY "                  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
				_ceme2 := SB5->B5_CEME
				nLin := nLin + 1
			EndIf
		Endif
		@nLin,18 PSAY "|"
		@nLin,20 PSAY AllTrim(SB5->B5_COD)
		@nLin,33 PSAY "|"
		@nLin,36 PSAY SUBSTR(SB5->B5_CEME,1,30)
		@nLin,145 PSAY "|"
		@nLin,147 PSAY SB5->B5_PRV1 picture "@E 999,999.99"
		@nLin,159 PSAY "|"
		@nLin,161 PSAY SB5->B5_PRV2 picture "@E 999,999.99"
		@nLin,173 PSAY "|"
		@nLin,175 PSAY SB5->B5_PRV3 picture "@E 999,999.99"
		@nLin,189 PSAY "|" 
		@nLin,191 PSAY SB5->B5_PRV6 picture "@E 999,999.99"
		@nLin,203 PSAY "|"
		dbSelectarea("SB1")
		dbSetorder (1)
		dbSeek (xFilial("SB1")+SB5->B5_COD)
		@nLin,68 PSAY "|"
		@nLin,73 PSAY SubStr(SB1->B1_RLEMB01,1,2)+" "+SubStr(SB1->B1_RLEMB01,3,4)
		@nLin,83 PSAY "|"
		@nLin,87 PSAY SB1->B1_XRELEMB
		@nLin,93 PSAY "|"
		@nLin,95 PSAY SB1->B1_XRELPER
		@nLin,100 PSAY "|"
		@nLin,103 PSAY SB1->B1_XVOL01 picture "@E 999.9999"
		@nLin,113 PSAY "|"
		@nLin,115 PSAY SB1->B1_XPESO01 picture "@E 999.9999"
		@nLin,125 PSAY "|"
		@nLin,127 PSAY SB1->B1_POSIPI picture "@R 9999.9999"
		@nLin,138 PSAY "|"
		@nLin,140 PSAY SB1->B1_IPI picture "@R 99.99"
		nLin := nLin + 1 // Avanca a linha de impressao
	ElseIf MV_PAR03 == 1
		If SB5->B5_LISTA == "S"
			
			If nOrdem == 1
				If SUBSTR(_Prod1,1,9) <> SUBSTR(_Prod2,1,9)
					@nLin,00 PSAY "                  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
					_Prod2 := SB5->B5_COD
					nLin := nLin + 1
				EndIf
			ElseIf nOrdem == 2
				If _ceme1 <> _ceme2
					@nLin,00 PSAY "                  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
					_ceme2 := SB5->B5_CEME
					nLin := nLin + 1
				EndIf
			Endif
			
			@nLin,18 PSAY "|"
			@nLin,20 PSAY AllTrim(SB5->B5_COD)
			@nLin,33 PSAY "|"
			@nLin,36 PSAY SUBSTR(SB5->B5_CEME,1,30)
			@nLin,145 PSAY "|"
			@nLin,147 PSAY SB5->B5_PRV1 picture "@E 999,999.99"
			@nLin,159 PSAY "|"
			@nLin,161 PSAY SB5->B5_PRV2 picture "@E 999,999.99"
			@nLin,173 PSAY "|"
			@nLin,175 PSAY SB5->B5_PRV3 picture "@E 999,999.99"
			@nLin,189 PSAY "|"
			@nLin,191 PSAY SB5->B5_PRV6 picture "@E 999,999.99"
		    @nLin,203 PSAY "|"
			dbSelectarea("SB1")
			dbSetorder (1)
			dbSeek (xFilial("SB1")+SB5->B5_COD)
			@nLin,68 PSAY "|"
			@nLin,73 PSAY SubStr(SB1->B1_RLEMB01,1,2)+" "+SubStr(SB1->B1_RLEMB01,3,4)
			@nLin,83 PSAY "|"
			@nLin,87 PSAY SB1->B1_XRELEMB
			@nLin,93 PSAY "|"
			@nLin,95 PSAY SB1->B1_XRELPER
			@nLin,100 PSAY "|"
			@nLin,103 PSAY SB1->B1_XVOL01 picture "@E 999.9999"
			@nLin,113 PSAY "|"
			@nLin,115 PSAY SB1->B1_XPESO01 picture "@E 999.9999"
			@nLin,125 PSAY "|"
			@nLin,127 PSAY SB1->B1_POSIPI picture "@R 9999.9999"
			@nLin,138 PSAY "|"
			@nLin,140 PSAY SB1->B1_IPI picture "@R 99.99"
			nLin := nLin + 1 // Avanca a linha de impressao
		EndIf
	EndIF
	//	EndIf
	dbSelectArea("SB5")
	dbSkip()
EndDo
//MSGaLERT("FIM")
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Produto:"    ," "," ","mv_ch1","C",15,0,0,"G","","","","","mv_par01",""      ,"","","",""         ,"","","","","","","","","","","",{"Produto"},{"Produto"},{"Produto"})
PutSx1(cPerg,"02","Produto até:"," "," ","mv_ch2","C",15,0,0,"G","","","","","mv_par02",""      ,"","","",""         ,"","","","","","","","","","","",{"Produto"},{"Produto"},{"Produto"})
PutSx1(cPerg,"03","Tipo Lista ?"," "," ","mv_ch3","N", 1,0,0,"C","","","","","mv_par03","Vendas","","","","Diretoria","","","","","","","","","","","",{""},{""},{""})

RestArea(aArea)

Return

