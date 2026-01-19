#include "rwmake.ch"

User Function KD16018()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16018  ³ Autor ³ Silvio Cazela         ³ Data ³09.11.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Autorizacao de Manutencao                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A - Divibom                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
cPerg      :=Padr("KD1618",Len(SX1->X1_GRUPO))
Processa( { || _PergSx1() } )
Pergunte(cPerg,.f.)

cString  := "DAU"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir autorizacao")
cDesc2   := OemToAnsi("de manutencao de veiculos.") 
cDesc3   := ""
tamanho  := "P"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KD16018"
aLinha   := { }
nLastKey := 0
titulo   := "Autorizacao de Manutencao"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
wnrel    := nomeprog
cbcont   := 0
cbtxt    := space(10)
cabec1   := replic(".",80)
cabec2   := ""
li       :=  m_pag  :=1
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

RptStatus({|| _Imprime() })

Set Device To Screen
eject

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return NIL


*---------------------------------------------------------------------------------*
static Function _Imprime
*---------------------------------------------------------------------------------*
DbSelectArea("DAU")

SetRegua(LastRec())

IncRegua()
	
mm := strzero(month(ddatabase),2)
If mm=="01"
	mes:="Janeiro  "
Elseif  mm=="02"
	mes:="Fevereiro"
Elseif  mm=="03"
	mes:="Marco    "
Elseif  mm=="04"
	mes:="Abril    "
Elseif  mm=="05"
	mes:="Maio     "
Elseif  mm=="06"
	mes:="Junho    "
Elseif  mm=="07"
	mes:="Julho    "
Elseif  mm=="08"
	mes:="Agosto   "
Elseif  mm=="09"
	mes:="Setembro "
Elseif  mm=="10"
	mes:="Outubro  "
Elseif  mm=="11"
	mes:="Novembro "
Elseif  mm=="12"
	mes:="Dezembro "
Else
	mes:="?????????"
EndIf

DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(xFilial("SX6")+"ML_ORDCOM")
	xNumOd := Subs(X6_CONTEUD,1,6)
	RecLock("SX6",.f.)
	SX6->X6_CONTEUD:=Strzero(val(xNumOd)+1,6)
	MsUnLock()
Else
	xNumOd := "??????"
Endif
	
xCgc := Subs(SA1->A1_CGC,1,2)+"."+Subs(SA1->A1_CGC,3,3)+"."+Subs(SA1->A1_CGC,6,3)+"/"+Subs(SA1->A1_CGC,9,4)+"-"+Subs(SA1->A1_CGC,13,2)
li := 1

For x:=1 to	2

	@ li,001 psay "DIVIBOM DISTR.PRODUTOS ALIM.LTDA"
	@ li,065 psay "ORDEM DE COMPRA"
	li:=Li+1
	@ li,065 psay "NRO. "+xNumOd
	li:=Li+1
	@ li,000 psay replic("-",80)
	li:=Li+1
	li:=Li+1
	@ li,000 psay "FORNECEDOR: "+mv_par01+"/"+Posicione("SA2",1,xFilial("SA2")+mv_par01,"A2_NOME")
	li:=Li+1
	li:=Li+1
	@ li,000 psay "Solicitamos fornecer ao portador o que segue:"	
	li:=Li+1
	@ li,000 psay "1) "+mv_par04
	li:=Li+1
	@ li,000 psay "2) "+mv_par05
	li:=Li+1
	@ li,000 psay "3) "+mv_par06
	li:=Li+1
	@ li,000 psay "4) "+mv_par07
	li:=Li+1
	@ li,000 psay "5) "+mv_par08
	li:=Li+1
	li:=Li+1
	@ li,000 psay "Obs: "+mv_par09	
	li:=Li+1
	li:=Li+1
	@ li,000 psay "Motorista: "+mv_par02+"/"+Posicione("DA4",1,xFilial("DA4")+mv_par02,"DA4_NOME")
	li:=Li+1
	@ li,000 psay "Placa do Veiculo: "+Posicione("DA3",1,xFilial("DA3")+mv_par03,"DA3_PLACA")				
	li:=Li+1
	li:=Li+1
	@ li,000 psay "Caxias do Sul, "+StrZero(day(ddatabase),2)+" de "+mes+" de "+strzero(year(ddatabase),4)+"."

	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1
	li:=Li+1

Next

Return NIL

*---------------------------------------------------------------------------------*
static Function _PergSx1
*---------------------------------------------------------------------------------*
cAlias := Alias()
aRegs  := {}

AADD(aRegs,{cPerg,"01","Fornecedor         ?","Fornecedor         ?","Fornecedor         ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"02","Motorista          ?","Motorista          ?","Motorista          ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","DA4",""})
AADD(aRegs,{cPerg,"03","Veiculo            ?","Veiculo            ?","Veiculo            ?","mv_ch3","C",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","DA3",""})
AADD(aRegs,{cPerg,"04","Manutencao 1       ?","Manutencao 1       ?","Manutencao 1       ?","mv_ch4","C",20,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Manutencao 2       ?","Manutencao 2       ?","Manutencao 2       ?","mv_ch5","C",20,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Manutencao 3       ?","Manutencao 3       ?","Manutencao 3       ?","mv_ch6","C",20,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Manutencao 4       ?","Manutencao 4       ?","Manutencao 4       ?","mv_ch7","C",20,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Manutencao 5       ?","Manutencao 5       ?","Manutencao 5       ?","mv_ch8","C",20,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Observacoes        ?","Observacoes        ?","Observacoes        ?","mv_ch9","C",80,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
