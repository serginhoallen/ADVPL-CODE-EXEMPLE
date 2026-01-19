#include "rwmake.ch"
#IFNDEF WINDOWS
#DEFINE PSAY SAY
#ENDIF

/*/{Protheus.doc} ML_VDIA
Relatorio de Vendas dia 
@author Stadtbus
@since 01/08/2007
@version 1.0
@table SD2,SX3,SA1,SED,SF4,SB1
/*/User Function ML_VDIA()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_VDIA ³ Autor ³     Ricardo Rech      ³ Data ³ Ago/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Vendas dia                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utizadas para parametros                           ³
//³ mv_par01     // Data Inicial                                 ³
//³ mv_par02     // Data Final                                   ³
//³ mv_par03     // Produto Inicial                              ³
//³ mv_par04     // Produto Final                                ³
//³ mv_par05     // Cliente Inicial                              ³
//³ mv_par06     // Cliente Final                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SD2"
cDesc1  := "Este programa tem como objetivo, imprimir relatorio de"
cDesc2  := "Vendas por Periodo."
cDesc3  := ""
tamanho := "M"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("MLVDIX",Len(SX1->X1_GRUPO))
titulo  := "Vendas Diarias"
wnrel   := "ML_VDIA"
nTipo   := 0
nOrdem  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return
Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de impressao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)
li     := 80
m_pag  := 1

_prefixo := ""
do case
	case  mv_par07 == 1
		_prefixo := "1"
	case  mv_par07 == 2
		_prefixo := "2"
	case mv_par07 == 3
		_prefixo := "1/2"
endcase

cabec1 := " DATA      PRODUTO                                QTDE          VALOR         VALOR         ISSQN"
cabec2 := "                                                 VALES          BRUTO       LIQUIDO              "
*****       XX/XX/XX  X----------------------------X     XXXX,XXX   X,XXX,XXX.XX  X,XXX,XXX.XX  X,XXX,XXX.XX
*****                1         2         3         4         5         6         7         8         9        10        11        12        13
*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := {}
aTam:=TamSX3("D2_COD")
AADD(aCampos,{"COD"      ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("D2_EMISSAO")
AADD(aCampos,{"EMISSAO"  ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("D2_QUANT")
AADD(aCampos,{"QUANT"    ,aTam[3],aTam[1],aTam[2]})
aTam:=TamSX3("D2_TOTAL")
AADD(aCampos,{"VALBRT"   ,aTam[3],aTam[1],aTam[2]})
AADD(aCampos,{"VALLIQ"   ,aTam[3],aTam[1],aTam[2]})
AADD(aCampos,{"ISSQN"    ,aTam[3],aTam[1],aTam[2]})

cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"

DbSelectArea(cArqTra)
Index on COD+DTOS(EMISSAO) to &cArqTra1

titulo  += "  Ref. Perido "+Dtoc(mv_par01)+" Ate "+Dtoc(mv_par02)

DbSelectArea("SD2")
DbSetOrder(5)
DbSeek(xFilial("SD2")+Dtos(mv_par01),.T.)
Do While !Eof() .And. SD2->D2_FILIAL==xFilial("SD2") .And. SD2->D2_EMISSAO <= mv_par02
	IncRegua()    // Regua de Processamento
	// verifica serie
	If !alltrim(sd2->d2_serie) $ _prefixo
		DbSelectArea("SD2")
		DbSkip()
		Loop
	Endif
	
	
	If SD2->D2_COD     < mv_par03 .Or. SD2->D2_COD     > mv_par04
		DbSelectArea("SD2")
		DbSkip()
		Loop
	Endif
	If SD2->D2_CLIENTE < mv_par05 .Or. SD2->D2_CLIENTE > mv_par06
		DbSelectArea("SD2")
		DbSkip()
		Loop
	Endif
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
	
	xDESCONT  := SD2->D2_DESCON         // Valor Total do Desconto
	xNAT_CLI  := SA1->A1_NATUREZ
	_xTIMPOST := 0
	_xTOTPERC := 0
	_xDESCONTO:= 0
	_xPESSOA  := ""
	_xQTDDIA  := 0
	
	If SA1->A1_ESTUDA == "S"
		_xPESSOA  := "ESTUDANT"
	Else
		If SA1->A1_PESSOA == "F"
			_xPESSOA  := "FISICA"
		Else
			_xPESSOA  := "JURIDICA"
		Endif
	Endif
	
	DbSelectArea("SED")
	DbSetOrder(1)
	If DbSeek(xFilial()+xNAT_CLI)
		_xTOTPERC := SED->ED_PERCPIS+SED->ED_PERCCOF+SED->ED_PERCCSL+SED->ED_PERCIRF
		// Retencao Impostos Federais
		If _xTOTPERC > 0
			_xTIMPOST += xDESCONT   // Rolo para atender tributacao (sigaloja nao trata Retencoes)
		Endif
	Endif
	// Desconto Mesmo
	If _xTOTPERC <= 0 .And. xDESCONT > 0
		_xDESCONTO:= xDESCONT
	Endif
	
	_lAvulsa  := .F.
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial()+SD2->D2_TES)
	If !Found()
		MsgInfo("TES: "+SD2->D2_TES+ " Nao Cadastrado.","Verifique!!!")
	Endif
	
	// Quando nao Atualiza Estoque e' Venda Avulsa
	If SF4->F4_ESTOQUE <> "S"
		_lAvulsa  := .T.
	Endif
	
	If _lAvulsa
		_xCOD       :=  LEFT("AVULSA"+SPACE(15),15)
	Else
		_xCOD       :=  SD2->D2_COD
	Endif
	
	DbSelectArea(cArqTra)         // Arquivo de Trabalho
	DBSEEK(_xCOD+DTOS(SD2->D2_EMISSAO))
	If Found()
		Reclock(cArqTra,.F.)
		QUANT     +=  SD2->D2_QUANT
		VALBRT    +=  SD2->D2_TOTAL+_xTIMPOST+_xDESCONTO
		VALLIQ    +=  SD2->D2_TOTAL
		ISSQN     +=  SD2->D2_VALISS
	Else
		Reclock(cArqTra,.T.)
		COD       :=  _xCOD
		EMISSAO   :=  SD2->D2_EMISSAO
		QUANT     :=  SD2->D2_QUANT
		VALBRT    :=  SD2->D2_TOTAL+_xTIMPOST+_xDESCONTO
		VALLIQ    :=  SD2->D2_TOTAL
		ISSQN     :=  SD2->D2_VALISS
	ENDIF
	MsUnLock()
	
	DbSelectArea("SD2")
	DbSkip()
Enddo

// Zera Variaveis Totais
_xTQUANT   := _xTVALBRT  := _xTVALLIQ   := _xTIMPFED := _xTISSQN := _xTDESCON := 0

// Zera Variaveis Parciais
_xPQUANT   := _xPVALBRT  := _xPVALLIQ   := _xPIMPFED := _xPISSQN := _xPDESCON := 0

DbSelectArea(cArqTra)
DbGoTop()
Do While !Eof()
	IncRegua()        // Regua de Processamento
	If li>60
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	_lMESMO   := .T.
	_DCOD     := COD
	cWhile1   := "_DCOD == COD .And. !Eof()"
	
	// Posiciona arquivo de Produto
	If Left(_DCOD,6)="AVULSA"
		If mv_par07 == 2 // Interurbano
                        _xDESCRI:="VALE TRANSP. INTERMUNICIPAL"
		Else
			_xDESCRI:="AVULSA"
		Endif
	Else
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial()+_DCOD)
		_xDESCRI:=SB1->B1_DESC
	Endif
	DbSelectArea(cArqTra)
	Do While _lMESMO .And. !Eof() // mesma
		If li>60
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		
		DbSelectArea(cArqTra)
		@ li, 001 PSAY EMISSAO
		@ li, 011 PSAY LEFT(_xDESCRI,30)
		@ li, 046 PSAY QUANT             Picture "@E 9999,999"
		@ li, 057 PSAY VALBRT            Picture "@E 9,999,999.99"
		@ li, 071 PSAY VALLIQ            Picture "@E 9,999,999.99"
		@ li, 085 PSAY ISSQN             Picture "@E 9,999,999.99"
		
		_xTQUANT    +=  QUANT
		_xTVALBRT   +=  VALBRT
		_xTVALLIQ   +=  VALLIQ
		_xTISSQN    +=  ISSQN
		
		_xPQUANT    +=  QUANT
		_xPVALBRT   +=  VALBRT
		_xPVALLIQ   +=  VALLIQ
		_xPISSQN    +=  ISSQN
		
		li+=1
		DbSelectArea(cArqTra)
		DbSkip()
		If &(cWhile1)
			Loop
		Else
			_lMESMO:=.F.
		EndIf
	Enddo
	
	SubTot1()
EndDo
If _xTQUANT>0
	li:=li+1
	TotalRel()
Endif
SetPrc(0,0)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o Arquivo de Trabalho                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cArqTra)
DbCloseArea()
cDelArq:=cArqTra+".DBF"
Ferase(cDelArq)
cDelArq:=cArqTra1+".CDX"
Ferase(cDelArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Principal                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SD2")
RetIndex("SD2")

// Fim

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01     /D1/DS/DE/Cn/V2/D2/DS/DE/Cn/V3/D3/DS/DE/Cn/V4/D4/DS/DE/Cn/V5/D5/DS/DE/Cn/F3/GRPSXG
AADD(aRegs,{cPerg,"01","Data Inicial        ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data Final          ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Produto Inicial     ?","","","mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"04","Produto Final       ?","","","mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"05","Cliente Inicial     ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"06","Cliente Final       ?","","","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"07","Qual Imprimir       ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Urbano","","","","","Intermunicipal","","","","","Ambas","","","","","","","","","","","","","","","","",""})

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total do Relatorio                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function TotalRel()
li:=li+1
@ li, 001 PSAY "Total Geral ->"
@ li, 046 PSAY _xTQUANT             Picture "@E 9999,999"
@ li, 057 PSAY _xTVALBRT            Picture "@E 9,999,999.99"
@ li, 071 PSAY _xTVALLIQ            Picture "@E 9,999,999.99"
@ li, 085 PSAY _xTISSQN             Picture "@E 9,999,999.99"
li:=li+1
@ li, 000 PSAY __PrtThinLine()
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Subtotal                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function SubTot1()
If li>60
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
Endif
li:=li+1
@ li, 001 PSAY "Total Produto ->"
@ li, 046 PSAY _xPQUANT             Picture "@E 9999,999"
@ li, 057 PSAY _xPVALBRT            Picture "@E 9,999,999.99"
@ li, 071 PSAY _xPVALLIQ            Picture "@E 9,999,999.99"
@ li, 085 PSAY _xPISSQN             Picture "@E 9,999,999.99"

// Zera Variaveis Parciais
_xPQUANT   := _xPVALBRT  := _xPVALLIQ   := _xPIMPFED := _xPISSQN := _xPDESCON := 0
li:=li+1
@ li, 000 PSAY __PrtThinLine()
li:=li+1
Return
