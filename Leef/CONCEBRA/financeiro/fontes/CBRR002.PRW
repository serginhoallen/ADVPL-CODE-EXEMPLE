#Include "Protheus.ch"
#Include "rwmake.ch"
#Include "Topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO19    บ Autor ณ AP6 IDE            บ Data ณ  19/09/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function CBRR002()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1         := "Este programa tem como objetivo imprimir relatorio  "
Local cDesc2         := "de acordo com os parametros informados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo       := ""
Local nLin         := 80

Local Cabec1       := "Razao Social        Prf - Numero    Natureza        Vencto       Valor    Bordero"
Local Cabec2       := "                      Parcelas                       Real         Real           "
Local imprime      := .T.
Local aOrd := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           :=80
Private tamanho          := "P"
Private nomeprog         := "Titulos apagar" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private cPerg       := "BX159"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "Titulos a apagar" // Coloque aqui o nome do arquivo usado para impressao em disco


Private cString := "SE2"
nLastKey        := 0
dbSelectArea("SE2")
dbSetOrder(18)


pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.F.,"P") //,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  19/09/14   บฑฑ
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

dbSelectArea(cString)
dbSetOrder(18) // filial + nome fornecedor

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SetRegua(RecCount())


nTotal:=0
nTotalLiquido :="TOTAL GERAL -------->"
nTotalGeral:=0

BEGINSQL ALIAS "QryCP"
	
	SELECT SE2.*, A2_NOME, ED_DESCRIC FROM %table:SE2% SE2,%table:SA2% SA2,%table:SED% SED
	WHERE SE2.%notdel% AND SA2.%notdel% 
	AND SE2.E2_FILIAL = SA2.A2_FILIAL  
    AND SE2.E2_FORNECE = SA2.A2_COD
    AND SE2.E2_LOJA = SA2.A2_LOJA
    AND SE2.E2_NATUREZ = SED.ED_CODIGO

	ORDER BY A2_NOME
	
ENDSQL


TcSetField("QryCP","E2_VENCREA","D",08,00)
TcSetField("QryCP","E2_EMISSAO","D",08,00)

DBSelectArea("QryCP")

While !EOF() .And. QryCP->E2_FILIAL <= mv_par01
	
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif 
	 
   /*/	dbSelectArea("SED")
	dbSetOrder(1)
	dbSeek(xFilial("SED")+QryCP->E2_NATUREZ)  ?*/
	
	
	dbSelectArea("SA6")
	dbSetOrder(1)
	dbSeek(xFilial("SA6")+QryCP->E2_PORTADO)
	
	DBSelectArea("QryCP")

	
	
	cPortado := QryCP->E2_PORTADO
	While !EOF() .And. cPortado == QryCP->E2_PORTADO
		
		
		nValor:= E2_SALDO + E2_ACRESC - E2_DECRESC
		
		If mv_par15 == 2 .and.	QryCP->E2_TIPO == "PR "  //" - imprim provisorio "
			DBSelectArea("QryCP")
			DBSkip()
			incregua()
			Loop
		EndIf
		
		
		
		If mv_par16 == 2 .and. QryCP->E2_TIPO == "PA "	//Consid adiantamento
			DBSelectArea("QryCP")
			DBSkip()
			incregua()
			Loop
		EndIf
		
		If  QryCP->E2_SALDO <= 0
			dbskip()
			incregua()
			loop
		EndIf
		
		
		
		IF	(QryCP->E2_NUM >= mv_par03) .And. (QryCP->E2_NUM <= mv_par04) .And.;
			(QryCP->E2_EMISSAO >= mv_par05) .And. (QryCP->E2_EMISSAO <= mv_par06) .And.;
			(QryCP->E2_VENCREA >= mv_par07) .And. (QryCP->E2_VENCREA <= mv_par08) .And.;
			(QryCP->E2_PORTADO >= mv_par09) .And. (QryCP->E2_PORTADO <= mv_par10) .And.;
			(QryCP->E2_NATUREZ >= mv_par11) .And. (QryCP->E2_NATUREZ <= mv_par12) .And.;
			(QryCP->E2_FORNECE >= mv_par13) .And. (QryCP->E2_FORNECE <= mv_par14)
			
			
			
			@nLin,00 PSAY SUBSTR(QryCP->A2_NOME,1,17)
			@nLin,18 PSAY QryCP->E2_NUM
			@nLin,28 PSAY QryCP->E2_PARCELA
			@nLin,30 PSAY SUBSTR(QryCP->ED_DESCRIC,1,18)
			@nLin,49 PSAY QryCP->E2_VENCREA
			@nLin,58 PSAY nValor PICTURE "@E 999,999,999.99"
			@nLin,73 PSAY QryCP->E2_NUMBOR
			
			
			nLin := nLin + 1 // Avanca a linha de impressao
			nTotal += nValor
		Endif
		
		DBSelectArea("QryCP")
		dbSkip()
		incregua()
		
	Enddo
EndDo


nLin++

@ nLin, 00 PSAY nTotalLiquido
@ nLin, 61 PSAY nTotal Picture "@E 999,999,999.99"
nLin := nLin +4
cCampAprov1:="_____________________________"
cCampAprov2:="_____________________________"
nAprov1:="Aprovador 1"
nAprov2:="Aprovador 2"
cCampAssin:="_____________________________"
nAssin:="Diretor Financeiro"

@nLin, 14 PSAY cCampAprov1
@nLin, 50 PSAY cCampAprov2
nLin := nLin + 1
@nLin, 25 PSAY nAprov1
@nLin, 60 PSAY nAprov2
nLin := nLin + 3
@nLin, 50 PSAY cCampAssin
nLin := nLin + 1
@nLin, 55 PSAY nAssin


nLin:= nLin + 10


cEmissor:="Emissor..:
cNomeUser := SUBSTR(cUsuario,7,15)
Psworder(2) //seta a ordem de pesquisa
If pswseek(cUserName,.T.)//faz pesquisa (retorna .T./.F. se achar)
	aInfUser     := pswret(NIl) // retorna vetor com informa็๕es do usuแrio/grupo //pesquisa usuแrios (padrใo)
	cEmail     := alltrim(aInfUser[1,2])
	@nLin,00 PSAY cEmissor
	@nLin,20 PSAY cNomeUser
	_lReturn   := .T.
Else
	Alert("Falhou")
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

QryCP->( DBCloseArea() )

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return








