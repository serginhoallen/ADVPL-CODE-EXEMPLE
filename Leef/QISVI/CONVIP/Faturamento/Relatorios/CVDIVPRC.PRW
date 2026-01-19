#include "rwmake.ch"

//Auto:		Alexandre Antunes de Lima
//Cliente:	Convip
//Data:		13/12/2004
//Objetivo: Este relatorio tem a funcao de imprimir todas as Notas Fiscais de Saida
//			que estao com o preco e condicao de pagamento diferenta da tabela de preco
//			padrao da empresa.
//Alteracao:	Dia 13/05/05 - Alterado a condicao de comparar o preco de vendas se
//				o mesmo tiver uma  diferenca menor que 0.02 centavos o sistema deve
//				disconsiderar como diferenca. - Alterado por Alexandre.

User Function CVDIVPRC()

SetPrvt("WLN,CSTRING,CPERG")
SetPrvt("NOMEPROG,WNREL,CDESC1,CDESC2,CDESC3,AORDEM")
SetPrvt("TAMANHO,LIMITE,NLASTKEY,ARETURN,TITULO,CCABEC1")
SetPrvt("CCABEC2,CCANCEL,M_PAG,CBCONT,CBTXT,_CFILSB1,")

wln      := 0             // Contador do numero de linhas
cString  := "SD2"
cPerg    := "CDVPRC"
NomeProg := "CVDIVPRC"
wnrel    := "CVDIVPRC"
cDesc1   := "Este programa tem a finalidade de imprimir a divergencia de preco da Nota Fiscal"    // Descricao 1
cDesc2   := "de Vendas com a Tabela de Preco"    // Descricao 2
cDesc3   := ""    // Descricao 3
aOrdem   := {"Codigo de Produto"}    // Array com as Ordens de Indexacao
Tamanho  := "M"   // (P) 080  /  (M) 132  /  (G) 220
Limite   := 132   // Numero de Colunas do Relatorio
nLastKey := 0     // Quarda a Ultima Tecla Pressionada
aReturn  := {"Zebrado",1,"Administracao",1,2,1,"",1} // Formulario,N.vias,Destinatario,Formato,Midia,Porta,Filtro,Ordem
Titulo := "Relatorio de Divergencia de Preco"    // Titulo do Relatorio
cCabec1:= "N.Fiscal Cliente                      Produto                       Cond.Prat Cond.Tab Pr.Praticado Pr.Tabela Dt.Emissao Dt.Vigencia"
cCabec2:= ""    // Extenso da Segunda  linha do cabecalho
cCancel:= "***** CANCELADO PELO OPERADOR *****"
m_pag  := 1     //Variavel que acumula numero da pagina
cbCont := 0
cbTxt  := ""

Pergunte(cPerg,.F.)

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

Processa( {|| RunProc() } )

RptStatus({|| RptDetail() })

Return(.T.)

//Funcao de Impressao do Relatorio

Static Function RptDetail()

dbSelectArea("TRB")
dbGotop()
SetRegua(LastRec())

wln := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,18)
wln := wln + 1

While !Eof()
	If TRB->CONDINF == TRB->CONDITB .And. TRB->PRECONF == TRB->PRECOTB
	Else
		@ wln,000 PSAY TRB->NOTAFIS + "- " + TRB->CODCLI + "- " + AllTrim(TRB->DESCCLI)
		@ wln,038 PSAY AllTrim(TRB->CODIGO) + "- " + AllTrim(TRB->DESCRIC)
		@ wln,072 PSAY TRB->CONDINF
		@ WLN,081 PSAY TRB->CONDITB
		@ wln,090 PSAY TRB->PRECONF	Picture("@E 9,999.999")
		@ wln,100 PSAY TRB->PRECOTB	Picture("@E 9,999.999")
		@ wln,112 PSAY TRB->DATANF
		@ wln,124 PSAY TRB->DTVIGE
		wln:=wln+1
	EndIf
	If wln > 56
		wln := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,18)
		wln := wln + 1
	EndIf
	dbSkip()
	IncRegua()
End

Roda(CbCont,CbTxt,Tamanho)

dbSelectArea("TRB")
dbCloseArea()

Set Device To Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)       //Chamada do Spool de Impressao
Endif

MS_FLUSH()               //Libera fila de relatorios em spool

Return(.T.)

// Inicio do Programa de Processamento do Arquivo de Trabalho

Static Function RunProc()

_aDbStru := {}
aadd(_aDbStru,{"TIPO   ","C",02,00})
aadd(_aDbStru,{"GRUPO  ","C",04,00})
aadd(_aDbStru,{"CODIGO ","C",15,00})
aadd(_aDbStru,{"DESCRIC","C",30,00})
aadd(_aDbStru,{"CODCLI ","C",06,00})
aadd(_aDbStru,{"DESCCLI","C",20,00})
aadd(_aDbStru,{"NOTAFIS","C",06,00})
aadd(_aDbStru,{"PRECONF","N",15,03})
aadd(_aDbStru,{"PRECOTB","N",15,03})
aadd(_aDbStru,{"CONDINF","C",03,00})
aadd(_aDbStru,{"CONDITB","C",03,00})
aadd(_aDbStru,{"DATANF ","D",08,00})
aadd(_aDbStru,{"MOEDA  ","N",01,00})
aadd(_aDbStru,{"DTVIGE ","D",08,00})

_cNomTrb := CriaTrab(_aDbStru,.T.)

dbUseArea(.T.,,_cNomTrb,"TRB",.T.,.F.)
IndRegua("TRB",_cNomTrb,"CODIGO",,,"Selecionando TRABALHO...")

_cFilSD2 := ""
_cFilSD2 := _cFilSD2 + "D2_FILIAL == '"+xFilial("SD2")+"' .And. "
_cFilSD2 := _cFilSD2 + "DTOS(D2_EMISSAO) >= '"+DTOS(MV_PAR03)+"' .And. "
_cFilSD2 := _cFilSD2 + "DTOS(D2_EMISSAO) <= '"+DTOS(MV_PAR04)+"' .And. "
_cFilSD2 := _cFilSD2 + "D2_COD >= '"+MV_PAR01+"' .And. "
_cFilSD2 := _cFilSD2 + "D2_COD <= '"+MV_PAR02+"'"

dbSelectArea("SD2")
IndRegua("SD2",CriaTrab(,.F.),"D2_COD",,_cFilSD2,"Selecionando SD2010...")
dbGotop()
ProcRegua(LastRec())

While !Eof()
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+SD2->D2_TES)
	
	If SF4->F4_DUPLIC # "S"
		dbSelectArea("SD2")
		dbSkip()
		IncProc()
		Loop
		If Eof()
			Exit
		EndIf
	EndIf
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
	
	dbSelectArea("SF2")
	dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
	_cCondNota:=SF2->F2_COND
	
	dbSelectArea("SC5")
	dbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
	
	dbSelectArea("SM2")
	dbSeek(SC5->C5_EMISSAO)
	
	dbSelectArea("SZD")
	dbSetOrder(1)
	dbSeek(xFilial("SZD")+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD)
	
	_nPrecoAtual:= 0
	_nMoedaAtual:= 0
	_nPrecoCerto:= 0
	_nMoedaCerto:= 0
	_cCondicao	:=	Space(3)
	_dDataVige	:=	Ctod("  /  /    ")	
	
	While SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD == SZD->ZD_CLIENTE+SZD->ZD_LOJA+SZD->ZD_CODPROD
		If SZD->ZD_DTFVIGE == CTOD("  /  /    ")
			If SZD->ZD_MOEDA == 2
				_nPrecoAtual:=	SZD->ZD_QUANT * SM2->M2_MOEDA2
			Else
				_nPrecoAtual:=	SZD->ZD_QUANT
			EndIF
			_nMoedaAtual:=	SZD->ZD_MOEDA
			_cCondicao	:=	SZD->ZD_COND
			_dDataVige	:=	SZD->ZD_DTFVIGE
		ElseIf SD2->D2_EMISSAO <= SZD->ZD_DTFVIGE
			If SZD->ZD_MOEDA == 2
				_nPrecoCerto:=	SZD->ZD_QUANT * SM2->M2_MOEDA2
			Else
				_nPrecoCerto:=	SZD->ZD_QUANT
			EndIF
			_nMoedaCerto:=	SZD->ZD_MOEDA
			_cCondicao	:=	SZD->ZD_COND
			_dDataVige	:=	SZD->ZD_DTFVIGE
		EndIf
		dbSkip()
		If Eof()
			Exit
		EndIf
	End
	If _nPrecoCerto == 0
		_nPreco:= _nPrecoAtual
	Else
		_nPreco:= _nPrecoCerto
	EndIf
	
	_nPrcVerif:= _nPreco - SD2->D2_PRCVEN
	
	_cOK:="N"
	
	If _nPrcVerif > 0.02
		_cOK:="S"
	EndIf
	
	If _nPrcVerif < -0.02
		_cOK:="S"
	EndIf
	
	If _cCondicao == _cCondNota .And. _cOK == "N"  //_nPreco == SD2->D2_PRCVEN
	Else
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+SD2->D2_COD)
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->TIPO		:=	SD2->D2_TP
		TRB->GRUPO		:=	SD2->D2_GRUPO
		TRB->CODIGO		:=	SD2->D2_COD
		TRB->DESCRIC	:=	SB1->B1_DESC
		TRB->CODCLI		:=	SA1->A1_COD
		TRB->DESCCLI	:=	SA1->A1_NREDUZ
		TRB->NOTAFIS	:=	SD2->D2_DOC
		TRB->PRECONF	:=	SD2->D2_PRCVEN
		TRB->PRECOTB	:=	_nPreco
		TRB->CONDINF	:=	_cCondNota
		TRB->CONDITB	:=	_cCondicao
		TRB->DATANF		:=	SD2->D2_EMISSAO
		TRB->DTVIGE		:=	_dDataVige
		MsUnLock()
	EndIf
	dbSelectArea("SD2")
	dbSkip()
	IncProc()
End

dbSelectArea("SD2")
RetIndex()
Set Filter To
dbGotop()

Return(.T.)
