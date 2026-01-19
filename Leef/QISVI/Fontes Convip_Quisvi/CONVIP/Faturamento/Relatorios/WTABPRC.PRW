#include "rwmake.ch"

User Function WTABPRC()

SetPrvt("WLN,CSTRING,CPERG")
SetPrvt("NOMEPROG,WNREL,CDESC1,CDESC2,CDESC3,AORDEM")
SetPrvt("TAMANHO,LIMITE,NLASTKEY,ARETURN,TITULO,CCABEC1")
SetPrvt("CCABEC2,CCANCEL,M_PAG,CBCONT,CBTXT,_CFILSB1,")

wln      := 0             // Contador do numero de linhas
cString  := "SA1"
cPerg    := "WTAPRC"
NomeProg := "WTABPRC"
wnrel    := "WTABPRC"
cDesc1   := "Este programa tem a finalidade de imprimir a tabela de preço, filtrado por Cliente e"    // Descricao 1
cDesc2   := "Vendedor."    // Descricao 2
cDesc3   := ""    // Descricao 3
aOrdem   := {"Por Codigo de Cliente","Por Descricao do Cliente"}
Tamanho  := "M"   // (P) 080  /  (M) 132  /  (G) 220
Limite   := 132   // Numero de Colunas do Relatorio
nLastKey := 0     // Quarda a Ultima Tecla Pressionada
aReturn  := {"Zebrado",1,"Administracao",1,2,1,"",1} // Formulario,N.vias,Destinatario,Formato,Midia,Porta,Filtro,Ordem
Titulo := "Relatorio de Tabela de Preco"    // Titulo do Relatorio
cCabec1:= "Cliente"
cCabec2:= "Produto                                               Preço Unitário  Data da Vigencia"    // Extenso da Segunda  linha do cabecalho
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

If AllTrim(Upper(Subs(cUsuario,7,15))) == "FELIPE"
	MV_PAR03:= "005"
	MV_PAR04:= "005"
ElseIf AllTrim(Upper(Subs(cUsuario,7,15))) == "ELENA"
	MV_PAR03:= "015"
	MV_PAR04:= "015"
ElseIf AllTrim(Upper(Subs(cUsuario,7,15))) == "ANA PAULA"
	MV_PAR03:= "018"
	MV_PAR04:= "018"
EndIf	

RptStatus({|| RptDetail() })

Return(.T.)

//Funcao de Impressao do Relatorio

Static Function RptDetail()

Local nOrdem

_cFilSZD := ""
_cFilSZD := _cFilSZD + "ZD_FILIAL == '"+xFilial("SZD")+"' .And. "
_cFilSZD := _cFilSZD + "ZD_CODPROD >= '"+MV_PAR07+"' .And. "
_cFilSZD := _cFilSZD + "ZD_CODPROD <= '"+MV_PAR08+"'"

dbSelectArea("SZD")
IndRegua("SZD",CriaTrab(,.F.),"ZD_FILIAL+ZD_CLIENTE+ZD_LOJA",,_cFilSZD,"Selecionando Arquivo")

_cFilSA1 := ""
_cFilSA1 := _cFilSA1 + "A1_FILIAL == '"+xFilial("SA1")+"' .And. "
_cFilSA1 := _cFilSA1 + "A1_COD >= '"+MV_PAR01+"' .And. "
_cFilSA1 := _cFilSA1 + "A1_COD <= '"+MV_PAR02+"' .And. "
_cFilSA1 := _cFilSA1 + "A1_VEND >= '"+MV_PAR03+"' .And. "
_cFilSA1 := _cFilSA1 + "A1_VEND <= '"+MV_PAR04+"'"

nOrdem:=aReturn[8] 

dbSelectArea("SA1")	

IF nOrdem = 1
	IndRegua("SA1",CriaTrab(,.F.),"A1_FILIAL+A1_COD",,_cFilSA1,"Selecionando Arquivo")
	dbGotop()
	SetRegua(LastRec())
Else
	IndRegua("SA1",CriaTrab(,.F.),"A1_FILIAL+A1_NREDUZ",,_cFilSA1,"Selecionando Arquivo")
	dbGotop()
	SetRegua(LastRec())
EndIf	

wln := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,18)
wln := wln + 1

While !Eof()
	dbSelectArea("SE4")
	dbSeek(xFilial("SE4")+SA1->A1_COND)
	dbSelectArea("SZD")
	dbSeek(xFilial("SZD")+SA1->A1_COD+SA1->A1_LOJA)
	_cControle:=1
	While SA1->A1_COD+SA1->A1_LOJA == SZD->ZD_CLIENTE+SZD->ZD_LOJA
		If MV_PAR05 == 1
			If SZD->ZD_DTFVIGE == CTOD("  /  /    ")
				_cControle:=2
			EndIf
		Else		
			_cControle:=2
		EndIf
		dbSkip()
		If Eof()
			Exit
		EndIf
	End		
	dbSeek(xFilial("SZD")+SA1->A1_COD+SA1->A1_LOJA)
	If !Eof() .And. _cControle == 2
		@ wln,000 PSAY SA1->A1_COD+"/"+SA1->A1_LOJA+" - " + SA1->A1_Nome
		wln:= wln + 1
		@ wln,000 PSAY Replicate("-",Limite)
		wln:= wln + 1
		While SA1->A1_COD+SA1->A1_LOJA == SZD->ZD_CLIENTE+SZD->ZD_LOJA
			If wln > 60
				wln := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,18)
				wln := wln + 1
			EndIf
			If MV_PAR05 == 1
				If SZD->ZD_DTFVIGE # CTOD("  /  /    ")
					dbSkip()
					Loop
				EndIf
			EndIf
			@ wln,000 PSAY AllTrim(SZD->ZD_CODPROD) + " - " + AllTrim(SZD->ZD_DESCR)
			@ wln,055 PSAY SZD->ZD_QUANT	PICTURE("99,999.999")
			@ wln,068 PSAY SZD->ZD_DTAENT
			@ wln,078 PSAY SZD->ZD_DTFVIGE
			If SZD->ZD_MOEDA == 1
				@ wln,088 PSAY "Moeda.: Real  - Cond. Pag.: " + SZD->ZD_COND + " - " + SZD->ZD_DESCOND
			Else
				@ wln,088 PSAY "Moeda.: Dolar - Cond. Pag.: " + SZD->ZD_COND + " - " + SZD->ZD_DESCOND
			EndIf
			wln:=wln+1
			dbSkip()
		End
		@ wln,000 PSAY Replicate("=",limite)
		wln:=wln+3
	EndIf
	dbSelectArea("SA1")
	dbSkip()
	Incregua()
End

Roda(CbCont,CbTxt,Tamanho)

dbSelectArea("SA1")
Set Filter To
dbGotop()
RetIndex()

Set Device To Screen

If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)       //Chamada do Spool de Impressao
Endif

MS_FLUSH()               //Libera fila de relatorios em spool

Return(.T.)