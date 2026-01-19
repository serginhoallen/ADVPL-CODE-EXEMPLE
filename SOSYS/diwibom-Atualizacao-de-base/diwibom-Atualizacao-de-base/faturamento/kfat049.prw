#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT049  ³ Autor ³ Silvio Cazela         ³ Data ³ 07.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Conservadoras                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KFAT049()

cPerg   := Padr("KFT037",Len(SX1->X1_GRUPO))

Processa( { || _PergSx1() } )

//ÚÄÅ KFT037 ÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro     ³
//³ mv_par01              Da Conservadora   ³
//³ mv_par02              Ate Conservadora  ³
//³ mv_par03              Do Cliente        ³
//³ mv_par04              Ate Cliente       ³
//³ mv_par05              Fabricante        ³
//³ mv_par06              Posicao Freguesia ³
//³ mv_par07              Do Setor          ³
//³ mv_par08              Ate o Setor       ³
//³ mv_par09              Do Vendedor       ³
//³ mv_par10              Ate o Vendedor    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString:="ST9"
cDesc1:= OemToAnsi("Este programa tem como objetivo, demostrar as conservadoras")
cDesc2:= OemToAnsi("cadastradas no sistema.") 
cDesc3:= ""
tamanho:="G"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:="KFAT049"
wnrel:=nomeprog
aLinha  := { }
nLastKey := 0
titulo      :="Relatorio de Conservadora"
cCancel := "***** CANCELADO PELO OPERADOR *****"
Pergunte(cPerg,.f.)

aOrd:={"Por Conservadora","Por Cliente, Loja e Nota","Por Contrato"}

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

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

//*******************************************
//Funcao RptDetail - Impressao do Relatorio
//*******************************************

Static Function RptDetail()

cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    :=132
m_pag :=1

cabec1      :="Codigo Serie..... Modelo....................Marca.....Tipo.....Potencial....Data..... Litros 2001      At.Fixo. Cliente/Nome......................................Municipio........Ultima Compra...Media Atraso.. "
cabec2      :=""
//								 1			  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5			 6			  7
//					012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

dbselectarea("SA1")
dbsetorder(1)

dbselectarea("ST9")
If ( aReturn[8]==1 )
	dbsetorder(1)
Elseif ( aReturn[8]==2 )
	dbsetorder(2)
Else
	dbsetorder(3)
EndIf
dbgotop()

SetRegua(iif(mv_par12<>2,ST9->(LastRec()),0) + iif(mv_par12<>1,SA1->(LastRec()),0) )

While ( !eof() ) .and. mv_par12 <> 2

	IncRegua()


   If (mv_par11 == 1 .and. SZ9->Z9_SITBEM == 'I') .or. ;
      (mv_par11 == 2 .and. SZ9->Z9_SITBEM == 'A')
      DbSkip()
      Loop
   EndIf


	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	

	If ( ST9->T9_CODBEM >= mv_par01 .and. ST9->T9_CODBEM <= mv_par02 ) .and. ;
		( SZ9->T9_CLIENTE>= mv_par03 .and. ST9->T9_CLIENTE<= mv_par04 ) 
			                      
	   if !empty(MV_PAR05)
   	   IF ST9->T9_FABRICA <> MV_PAR05
   	      dbskip()
   	      loop
   	   ENDIF    
      endif
	

		dbselectarea("SA1")
		dbsetorder(1)
		dbseek(xFilial("SA1") + ST9->T9_CLIENTE + ST9->T9_LOJACLI)
		xNm := Subs(A1_NOME,1,50)
		xPf := A1_POSFREG
		xVd := A1_VEND
		dbselectarea("ST9")
		
		if xVd >=mv_par09 .and. xVd<= mv_par10
			If (mv_par06==1 .and. xPf<>"N") .or. (mv_par06==2 .and. xPf=="N") .or. (mv_par06==3)
				@ li,000 psay ST9->T9_CODBEM
				@ li,007 psay ST9->T9_SERIE
            //@ li,018 psay LEFT(ST9->T9_DESMOD,25)
            @ li,018 psay ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_TIPMOD,"TQR_DESMOD"))
				@ li,044 psay LEFT(fBuscaCpo("ST7",1,XFILIAL("ST7")+ST9->T9_FABRICA,"T7_NOME"),10)
            @ li,055 psay ST9->T9_TIPO
            //@ li,068 psay SA1->A1_POTENCI
            @ li,073 psay SA1->A1_DTCAD
            @ li,086 psay SA1->A1_LITRAG5 picture "@E 999,999.99"
            @ li,103 psay ST9->T9_CODBEM
            @ li,112 psay ST9->T9_CLIENTE+"-"+xNm
            @ li,163 psay SA1->A1_MUN
            @ li,180 psay SA1->A1_ULTCOM
            @ li,195 psay SA1->A1_METR
				Li := Li + 1
				xQt  := xQt  + 1
			Endif
		endif
		
	Endif
	
	dbskip()

End


If mv_par12 <> 1
SetPrc(80,0)

cabec1 := 'Codigo  Nome do Cliente                           Cidade                                    Municipio        Vendedor'
//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456789012345  123456

DbSelectArea('SA1')
DbSeek(xFilial('SA1') + mv_par03 , .t. )
Do While SA1->A1_COD <= mv_par04 .and. !eof() .and. mv_par12 <> 1

   IncRegua()

   If (mv_par06 == 1 .and. SA1->A1_POSFREG == 'N') .or. ;
      (mv_par06 == 2 .and. SA1->A1_POSFREG == 'S') .or. ;
      (SA1->A1_VEND < mv_par09 .or. SA1->A1_VEND > mv_par10)
      DbSkip()
      Loop
   EndIf

   DbSelectArea('ST9')
   DbSetOrder(12)

   DbSeek(xFilial('ST9') + SA1->A1_COD , .f. )

   If eof()

      If prow()+1 > 60
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
      EndIf

      @ prow()+1,00 pSay SA1->A1_COD + '  ' + SA1->A1_NOME + '  ' + SA1->A1_MUN + '  ' + SA1->A1_VEND

   EndIf

   DbSelectArea('SA1')
   DbSkip()

EndDo

EndIf

If ( Li != 132 )
	roda(cbcont,cbtxt,tamanho)
EndIf

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()
Return NIL

//----------------------------
static Function _PergSx1()

cAlias := Alias()
aRegs  := {}

AADD(aRegs,{cPerg,"01","Da conservadora    ?","Da conservadora    ?","Da conservadora    ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"02","Ate conservadora   ?","Ate conservadora   ?","Ate conservadora   ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Ate cliente        ?","Ate cliente        ?","Ate cliente        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"05","Fabricante         ?","Fabricante         ?","Fabricante         ?","mv_ch5","C",06,0,0,"C","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","ST7",""})
AADD(aRegs,{cPerg,"06","Posicao freguesia  ?","Posicao freguesia  ?","Posicao freguesia  ?","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Do setor           ?","Do setor           ?","Do setor           ?","mv_ch7","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ate o setor        ?","Ate o setor        ?","Ate o setor        ?","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"10","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"11","Conservadoras      ?","Conservadoras      ?","Conservadoras      ?","mv_chb","N",01,0,0,"C","","mv_par11","Ativas","","","","","Inativas","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Clientes X Conserv ?","Clientes X Conserv ?","Clientes X Conserv ?","mv_chc","N",01,0,0,"C","","mv_par12","Possui","","","","","Nao Possui","","","","","Todos","","","","","","","","","","","","","","",""})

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
