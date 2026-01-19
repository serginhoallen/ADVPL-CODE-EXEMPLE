#INCLUDE "rwmake.ch"

User Function VED019

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED019 บ Autor ณ Leonardo J Koerich Jr บ Data ณ  02/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Ordem de Producao - Jogo                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PCP                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑObservacoesณ Criar o indice SB1 8 FILIAL+LOCFIS+COD                     บฑฑ
ฑฑ           ณ Criar o campo C2_CLIENTE C 6 CODIGO DO CLIENTE             บฑฑ
ฑฑ           ณ Criar o campo C2_LOJA C 2 LOJA DO CLIENTE                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private cString
aOrd           := {}
CbTxt          := ""
cDesc1         := "Este programa tem como objetivo imprimir relatorio "
cDesc2         := "de acordo com os parametros informados pelo usuario."
cDesc3         := "Relatorio de OP"
cPict          := ""
lEnd           := .F.
lAbortPrint    := .F.
limite         := 80
tamanho        := "P"
nomeprog       := "VED019"
nTipo          := 18
aReturn        := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
nLastKey       := 0
cPerg          := "VED019"
titulo         := "Relatorio de Ordem de Producao - Jogo"
nLin           := 80
Cabec1         := ""
Cabec2         := ""
cbtxt          := Space(10)
cbcont         := 00
CONTFL         := 01
m_pag          := 01
imprime        := .T.
wnrel          := "VED019"
cString        := "SC2"

ValidPerg()

pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

aStru:={}
Aadd(aStru,{ "LOCFIS    ", "C", 15, 0 } )
Aadd(aStru,{ "COMPON    ", "C", 15, 0 } )
Aadd(aStru,{ "COD       ", "C", 15, 0 } )
Aadd(aStru,{ "QUANT     ", "N", 12, 6 } )

If (SELECT ("TRB") # 0)
	dbSelectArea("TRB")
	dbCloseArea()
Endif
CARQ := CRIATRAB(aSTRU,.T.)
dbUseArea(.T.,,cARQ,"TRB",NIL,.F.)

cChave := "LOCFIS"
cInd   := CriaTrab(Nil,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP5 IDE            บ Data ณ  02/08/01   บฑฑ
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
cProduto := Space(100)

dbSelectArea("SC2")
dbSetOrder(1)//FILIAL+NUM+ITEM+SEQ
SetRegua(RecCount())
dbGoTop()
dbSeek(xFilial("SC2")+mv_par01,.T.)
While !Eof() .and. xFilial("SC2") == SC2->C2_FILIAL .and. SC2->C2_NUM <= mv_par02
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o cancelamento pelo usuario...                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	/*leo
	If SC2->C2_ITEM # "01"
	dbSelectArea("SC2")
	dbSkip()
	Loop
	Endif
	
	If SC2->C2_SEQUEN # "001"
	dbSelectArea("SC2")
	dbSkip()
	Loop
	Endif
	*/
	
	If SC2->C2_LOCAL < mv_par03 .or. SC2->C2_LOCAL > mv_par04
		dbSelectArea("SC2")
		dbSkip()
		Loop
	Endif
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SB1")+SC2->C2_PRODUTO,.T.)
	
	If SB1->B1_GRUPO < mv_par05 .or. SB1->B1_GRUPO > mv_par06
		dbSelectArea("SC2")
		dbSkip()
		Loop
	Endif
	
	If SB1->B1_UM # "JG"      //alterado de == para #por alexandre em 15/01/02.
		dbSelectArea("SC2")
		dbSkip()
		Loop
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 6
	Endif
	
	@nLin,000 PSAY "VEDAMOTORS - O.P.: " + SC2->C2_NUM
	@nLin,026 PSAY "Cod. Item: " + SC2->C2_PRODUTO
	@nLin,053 PSAY "Quantidade: " + Transform(SC2->C2_QUANT,"@E 999999.99")
	@nLin,074 PSAY "UN: " + SC2->C2_UM
	nLin++
	cProduto := Posicione("SB1",1,xFilial("SB1")+SC2->C2_PRODUTO,"B1_DESC")
	@nLin,000 PSAY "Descricao: " + AllTrim(Substr(cProduto,1,65))
	If !Empty(Substr(cProduto,66,44))
		nLin++
		@nLin,012 PSAY AllTrim(Substr(cProduto,66,44))
	Endif
	
	nLin++
	@nLin,000 PSAY "Cliente : " + SC2->C2_CLIENTE + " " + Posicione("SA1",1,xFilial("SA1")+SC2->C2_CLIENTE+SC2->C2_LOJA,"A1_NREDUZ")
	@nLin,050 PSAY "Localizacao: " + Posicione("SB1",1,xFilial("SB1")+SC2->C2_PRODUTO,"B1_LOCFIS")
	nLin++
	@nLin,000 PSAY Replicate("-",80)
	nLin++
	nLin++
	
	dbSelectArea("SG1")
	dbSetOrder(1)//FILIAL+COD+COMP+TRT
	dbGoTop()
	dbSeek(xFilial("SG1")+SC2->C2_PRODUTO,.T.)
	While !Eof() .and. xFilial("SG1") == SG1->G1_FILIAL .and. SG1->G1_COD == SC2->C2_PRODUTO
		
		dbSelectArea("SB1")
		dbSetOrder(1)//FILIAL+COD
		dbGoTop()
		dbSeek(xFilial("SB1")+SG1->G1_COMP,.T.)
		
		If SB1->B1_TIPO == "MO"
			dbSelectArea("SG1")
			dbSkip()
			Loop
		Endif
		
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->LOCFIS := SB1->B1_LOCFIS
		TRB->COMPON := SG1->G1_COMP
		TRB->COD    := SG1->G1_COD
		TRB->QUANT  := SG1->G1_QUANT
		MsUnLock("TRB")
		
		dbSelectArea("SG1")
		dbSkip()
	Enddo
	
	IndRegua("TRB",cInd,cChave,,,"Criando Arquivo de Trabalho...")
	
	nPri := 0
	cComp := Space(15)
	nImprime := 0
	dbSelectArea("TRB")
	dbGoTop()
	While !Eof()
		
		If TRB->COD # SC2->C2_PRODUTO
			dbSelectArea("TRB")
			dbSkip()
			Loop
		Endif
		
		If TRB->COMPON == cComp
			nImprime := 0
			dbSelectArea("TRB")
			dbSkip()
			Loop
		Endif
		
		If nImprime == 0
			nImprime := 1
			cComp := TRB->COMPON
		Endif
		
		If nPri == 0
			nPri := 1
			@nLin,000 PSAY "Localizacao          Componente          Quantidade"
			nLin++
			@nLin,000 PSAY Replicate("-",80)
			nLin++
		Endif
		
		@nLin,000 PSAY TRB->LOCFIS
		@nLin,022 PSAY TRB->COMPON
		@nLin,042 PSAY Transform(TRB->QUANT,"@E 9999999")
		nLin++
		@nLin,000 PSAY Replicate("-",80)
		nLin++
		
		dbSelectArea("TRB")
		dbSkip()
	Enddo
	
	nImprime := 0
	nTempo   := 0
	dbSelectArea("SG2")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SG2")+SC2->C2_PRODUTO,.T.)
	While !Eof() .and. xFilial("SG2") == SG2->G2_FILIAL .and. SG2->G2_PRODUTO == SC2->C2_PRODUTO
		
		If nImprime >= 1
			nLin := 56
			If nLin > 55
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 6
			Endif
		Endif
		
		nLin++
		@nLin,000 PSAY Replicate("-",80)
		nLin++
		@nLin,000 PSAY "Fase: " + AllTrim(SG2->G2_OPERAC) + " " + AllTrim(Substr(SG2->G2_DESCRI,1,20)) + "-"  //alterado
		If nImprime == 0
			nImprime := 1
			@nLin,030 PSAY " |  Tempo |  Ficha  |   Data   |Quantidade|Perdas|"
		Else
			@nLin,031 PSAY "|  Tempo |  Ficha  |   Data   |Quantidade|Perdas|"
		Endif
		//		                12345678901234567890123456789012345678901234567890
		//	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		//				12345678901234567890123456789012345678901234567890123456789012345678901234567890
		nLin++
		@nLin,009 PSAY AllTrim(Substr(SG2->G2_DESCRI,21,9))
		@nLin,031 PSAY "|Producao|Seguranca|Conclusao |Produzida |      |"
		nLin++
		nTempo := (SG2->G2_TEMPAD / SG2->G2_LOTEPAD) * SC2->C2_QUANT
		@nLin,031 PSAY "|"
		@nLin,032 PSAY AllTrim(Str(nTempo))
		@nLin,040 PSAY "|"
		nTempo := 0
		@nLin,045 PSAY SG2->G2_FICHA
		@nLin,050 PSAY "|"
		@nLin,061 PSAY "|"
		@nLin,072 PSAY "|"
		@nLin,079 PSAY "|"
		nLin++
		@nLin,000 PSAY "|" + Replicate("=",78) + "|"
		nLin++
		@nLin,000 PSAY "|" + "Obs.: " + (Substr(SG2->G2_OBS,1,72)) + "|"
		nLin++
		@nLin,000 PSAY "|" + Replicate("=",78) + "|"
		nLin++
		@nLin,000 PSAY "|                                   INSPECAO                                   |"
		nLin++
		@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		nLin++
		@nLin,000 PSAY "|Data     |                 |                 |               |                |"
		nLin++
		@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		//nLin++
		//@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		nLin++
		@nLin,000 PSAY "|Hora     |                 |                 |               |                |"
		nLin++
		@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		nLin++
		@nLin,000 PSAY "|Resultado|                 |                 |               |                |"
		nLin++
		@nLin,000 PSAY "|" + Replicate("-",78) + "|"
		nLin++
		@nLin,000 PSAY "|Operador |                 |                 |               |                |"
		nLin++
		@nLin,000 PSAY "|" + Replicate("=",78) + "|"
		//nLin++
		dbSelectArea("SG2")
		dbSkip()
	Enddo
	
	nLin++
	@nLin,000 PSAY Replicate("-",80)
	
	nLin++
	nLin++
	nLin++
	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	//				12345678901234567890123456789012345678901234567890123456789012345678901234567890
	nLin++
	@nLin,000 PSAY "|" + Replicate("=",78) + "|"
	nLin++
	@nLin,000 PSAY "|" +"Obs.: "  +"|"
	nLin++
	@nLin,000 PSAY "|" + Replicate("=",78) + "|"
	nLin++
	@nLin,000 PSAY "|                                   INSPECAO                                   |"
	nLin++
	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	nLin++
	@nLin,000 PSAY "|Data     |                 |                 |               |                |"
	nLin++
	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	//nLin++
	//@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	nLin++
	@nLin,000 PSAY "|Hora     |                 |                 |               |                |"
	nLin++
	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	nLin++
	@nLin,000 PSAY "|Resultado|                 |                 |               |                |"
	nLin++
	@nLin,000 PSAY "|" + Replicate("-",78) + "|"
	nLin++
	@nLin,000 PSAY "|Operador |                 |                 |               |                |"
	nLin++
	@nLin,000 PSAY "|" + Replicate("=",78) + "|"
	nLin := 56
	dbSelectArea("SC2")
	dbSkip()
EndDo

Roda(0,"","P")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณVALIDPERG บ Autor ณ AP5 IDE            บ Data ณ  02/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Verifica a existencia das perguntas criando-as caso seja   บฑฑ
ฑฑบ          ณ necessario (caso nao existam).                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

aAdd(aRegs,{cPerg,"01","OP de       ","","","mv_ch1","C",6 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","OP ate      ","","","mv_ch2","C",6 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Almoxar. de ","","","mv_ch3","C",2 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Almoxar. ate","","","mv_ch4","C",2 ,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Grupo de    ","","","mv_ch5","C",4 ,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM"})
aAdd(aRegs,{cPerg,"06","Grupo ate   ","","","mv_ch6","C",4 ,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SBM"})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

dbSelectArea(_sAlias)

Return
