#include "rwmake.ch"

User Function CvPosTit()

SetPrvt("WLN,WFILTRO,WCOND,LEND,CSTRING,CPERG")
SetPrvt("NOMEPROG,WNREL,CDESC1,CDESC2,CDESC3,AORDEM")
SetPrvt("TAMANHO,LIMITE,NLASTKEY,ARETURN,TITULO,CCABEC1")
SetPrvt("CCABEC2,CCANCEL,M_PAG,CBCONT,CBTXT,_NVALORTOTAL")
SetPrvt("_NVLRMERC,_NVLRTOTA,_NCOLOCAD,_ADBSTRU,_CNOMTRB,_CFILSD2")
SetPrvt("_NCONTADOR,_CTIPO")

wln     := 0             // Contador do numero de linhas
wfiltro := {|| .T.}      // Code Block de Selecao de Registros
wcond   := {|| !Eof() }  // Code Block com a condicao para continuar impressao

lEnd     := .F.
cString  := "SE2"
cPerg    := "CVPTIT"
NomeProg := "CVPOSTIT"
wnrel    := "CVPOSTIT"
cDesc1   := "Imprimi o relatorio da Posicao de Titulos a Pagar"
cDesc2   := ""
cDesc3   := ""    // Descricao 3
aOrdem   := {}    // Array com as Ordens de Indexacao
Tamanho  := "G"   // (P) 080  /  (M) 132  /  (G) 220
Limite   := 220   // Numero de Colunas do Relatorio
nLastKey := 0     // Quarda a Ultima Tecla Pressionada
aReturn  := {"Zebrado",1,"Administracao",1,2,1,"",1} // Formulario,N.vias,Destinatario,Formato,Midia,Porta,Filtro,Ordem
Titulo   := "Relatorio da Posicao de Titulos a Pagar"
cCabec1  := "Prf Numero   TP   Fornec      Nome Fornecedor                         Natureza    Vencto    Historico                                  Dt. Baixa Bco  Tipo de Movimento          Valor Pago               Saldo"
cCabec2  := ""
cCancel  := "***** CANCELADO PELO OPERADOR *****"
m_pag    := 1     //Variavel que acumula numero da pagina

//Variaveis do Rodape

cbCont := 0
cbTxt  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Perguntas Selecionadas no SX1                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia Controle para Funcao SetPrint                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := Setprint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,.T.,Tamanho)
If LastKey() == 27 .Or. nLastKey == 27
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter To
	dbGotop()
	Return
EndIf

SetDefault(aReturn,cString)

If LastKey() == 27 .or. nLastKey == 27
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter To
	dbGotop()
	Return
EndIf

RptStatus({|| RptDetail() })

Return

//=====================================================================================================

Static Function RptDetail()

dbSelectArea("SE2")
dbGotop()
SetRegua(LastRec())

wln := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho)
wln := wln + 1

While !Eof()
	
	If E2_FORNECE >= MV_PAR01 .And. E2_FORNECE <= MV_PAR02 .And. E2_PREFIXO >= MV_PAR03 .And. E2_PREFIXO <= MV_PAR04 .And.;
		E2_NUM >= MV_PAR05 .And. E2_NUM <= MV_PAR06 .And. E2_PARCELA >= MV_PAR07 .And. E2_PARCELA <= MV_PAR08
		
		_nSaldo:=SE2->E2_VALOR
		
		@ wln,000 PSAY SE2->E2_PREFIXO
		@ wln,004 Psay SE2->E2_NUM+"/"+SE2->E2_PARCELA
		@ wln,013 Psay SE2->E2_TIPO
		@ wln,018 Psay SE2->E2_FORNECE
		@ wln,030 Psay SE2->E2_NOMFOR
		@ wln,070 Psay SE2->E2_NATUREZ
		@ wln,082 Psay SE2->E2_VENCTO
		@ wln,092 Psay SE2->E2_HIST
		@ wln,135 Psay SE2->E2_BAIXA
		@ wln,145 Psay SE2->E2_BCOPAG
		@ wln,190 Psay _nSaldo	Picture("@E 99,999,999,999.99")
		
		wln += 1
		
		_cChaveSe2:=SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA
		
		dbSelectArea("SE5")
		dbSetOrder(7)
		dbSeek(xFilial("SE5")+_cChaveSe2)
		
		While _cChaveSe2 == (SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA)
			
			@ wln,070 Psay SE5->E5_NATUREZ
			@ wln,092 Psay SE5->E5_HISTOR
			@ wln,135 Psay SE5->E5_DATA
			@ wln,145 Psay SE5->E5_BANCO
			@ wln,150 Psay SE5->E5_TIPODOC
			@ wln,170 Psay SE5->E5_VALOR		Picture("@E 99,999,999,999.99")
			
			_nSaldo:= _nSaldo - SE5->E5_VALOR
			
			@ wln,190 Psay _nSaldo				Picture("@E 99,999,999,999.99")
			
			wln += 1
			
			dbSkip()
			
		End

		@ wln,000 PSAY Replicate("-",Limite)

		wln := wln + 1

	EndIf

	dbSelectArea("SE2")
	dbSkip()
	IncRegua()
	
End

@ wln,000 PSAY Replicate("-",Limite)

wln := wln + 1

Roda(CbCont,CbTxt,Tamanho)

dbSelectArea("SE2")
Set Filter to
RetIndex("SE2")

dbSelectArea("SE5")
Set Filter to
RetIndex("SE5")

Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

Return(.T.)
