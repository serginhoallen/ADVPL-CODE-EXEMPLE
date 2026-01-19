#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEV_RELCON บAutor  ณMicrosiga           บ Data ณ  07/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do cadastro de conservadoras do sistema          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function EV_RELCON()

cPerg   :=Padr("EV_RCO",Len(SX1->X1_GRUPO))
Processa( { || _PergSx1() } )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametro     ณ
//ณ mv_par01              Da Conservadora   ณ
//ณ mv_par02              Ate Conservadora  ณ
//ณ mv_par03              Do Cliente        ณ
//ณ mv_par04              Ate Cliente       ณ
//ณ mv_par05              Fabricante        ณ
//ณ mv_par06              Posicao Freguesia ณ
//ณ mv_par07              Do Setor          ณ
//ณ mv_par08              Ate o Setor       ณ
//ณ mv_par09              Do Vendedor       ณ
//ณ mv_par10              Ate o Vendedor    ณ
//ณ mv_par11              Data Litr. De     ณ
//ณ mv_par12              Data Litr. Ate    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cString:="ST9"
cDesc1:= OemToAnsi("Este programa tem como objetivo, demonstrar as conservadoras")
cDesc2:= OemToAnsi("cadastradas no sistema.") 
cDesc3:= ""
tamanho:="G"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:="EV_RELCON"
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

Return

//Funcao RptDetail - Impressao do Relatorio
Static Function RptDetail()

xNm   := ""
xPf   := ""
xVd   := "" 
cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    :=132
m_pag :=1

cabec1      :="At.Fixo Serie      Modelo                    Marca      Tipo         Pot. Data      Cliente/Nome                                      Municipio        Ultima Compra  Idade     Rota          "
cabec2      :=""
//								 1			  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5			 6			  7        8
//					0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

DbSelectarea("SA1")
DbSetOrder(1)

DbSelectArea("ST9")
If ( aReturn[8]==1 )
	DbSetOrder(1)
Elseif (aReturn[8]==2 )
	DbSetOrder(10)
Else
	DbSetOrder(9)
EndIf
DbGoTop()

SetRegua(IIf(mv_par12!=2,ST9->(LastRec()),0) + IIf(mv_par12!=1,SA1->(LastRec()),0) )
                 
_t:=0
aTotVen := {}
While !EOF() .And. mv_par12!=2

	IncRegua()
	
   If (mv_par11 == 1 .and. ST9->T9_SITBEM == 'I') .or. ;
      (mv_par11 == 2 .and. ST9->T9_SITBEM == 'A')
      DbSkip()
      Loop
   EndIf

	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	
	If ( ST9->T9_CODBEM >= mv_par01 .and. ST9->T9_CODBEM <= mv_par02 ) .and. ;
		( ST9->T9_CLIENTE>= mv_par03 .and. ST9->T9_CLIENTE<= mv_par04 ) .and. ;
		( ST9->T9_CODMOD >= mv_par13 .and. ST9->T9_CODMOD <= mv_par14 ) .and. ;
		iif(Empty(mv_par05),(!empty(ST9->T9_FABRICA)),(ST9->T9_FABRICA==mv_par05))
	
		DbSelectArea("SA1")
		DbSetOrder(1)
		If Dbseek(xFilial("SA1")+ST9->T9_CLIENTE+ST9->T9_LOJACLI)
			xNm := Subs(SA1->A1_NOME,1,50)
			xPf := SA1->A1_POSFREG
			xVd := SA1->A1_VEND
		EndIf

		DbSelectArea("ST7")
		DbSetOrder(1)
		DbSeek(xFilial("ST7")+ST9->T9_FABRICA)

		Dbselectarea("ST9")
		If xVd >= mv_par09 .and. xVd <= mv_par10
			If (mv_par06==1 .and. xPf<>"N") .or. (mv_par06==2 .and. xPf=="N") .or. (mv_par06==3)
				@ li,000 Psay Left(ST9->T9_CODBEM,9) //,6)
				@ li,008 Psay Left(ST9->T9_SERIE,10)
           		@ li,019 Psay Left(ST9->T9_NOME,25)
				@ li,045 Psay Left(ST7->T7_NOME,10)
            	@ li,056 Psay Left(ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_TIPMOD,"TQR_DESMOD")), 12) //Left(ST9->T9_DESMOD,12)
            //@ li,070 Psay SA1->A1_POTENCI
            	@ li,074 Psay SA1->A1_DTCAD
//            @ li,086 psay SA1->A1_LITRAGA picture "@E 999,999.99"
//            @ li,103 psay Left(ST9->T9_CODIMOB,6)
            @ li,084 Psay ST9->T9_CLIENTE+"-"+xNm
            @ li,134 Psay SA1->A1_MUN
            @ li,151 Psay SA1->A1_ULTCOM            
            If Empty(ST9->T9_DTCOMPR)
               @ li,166 Psay "Nใo infor."
            Else
               @ li,166 Psay Transform(((dDatabase - ST9->T9_DTCOMPR)/360),"99")+" Ano(s)"
            EndIf
            @ li,176 Psay ALLTRIM(SA1->A1_VEND)
            //20151008 - gera um totalizador para os vendedor
            nPos := aScan(aTotVen, {|x| x[1] ==SA1->A1_VEND})
            if nPos==0
            	aadd(aTotVen, {SA1->A1_VEND, 1})
            Else
            	aTotVen[nPos][2]++
            Endif 
            
            @ li,181 PSAY ALLTRIM(SA1->A1_END)
				Li := Li+1
				xQt:= xQt+1
				_t:=_t+1
			EndIf
			
		EndIf
		
	EndIf
	
	DbSkip()
End

If (Li>58)
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   li:= 8
EndIf

li:=li+1
@ li, 000 psay "TOTAL DE CONSERVADORAS ----------> "+transform(_t, "99999")
li:=li+1


//20151008
If mv_par15 == 1
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   li:= 8

	
	ASORT(aTotVen, , , {|x,y| x[1] < y[1]  } )
	@ li, 000 psay "TOTAL POR ROTA :"
	li:=li+1
	For nx := 1 to Len(aTotVen)
		If (Li>58)
		   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		   li:= 8
		EndIf
		@ li, 000 psay aTotVen[nx][1]+" - "+transform(aTotVen[nx][2], "99999")
		li:=li+1
	Next

Endif


If mv_par12 <> 1
	SetPrc(80,0)
	
	cabec1 := 'Codigo  Nome do Cliente                           Cidade                                    Municipio        Vendedor'
	//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456789012345  123456
	
	DbSelectArea('SA1')
	DbSeek(xFilial('SA1') + mv_par03 , .t. )
	Do While SA1->A1_COD <= mv_par04 .and. !EOF() .and. mv_par12 <> 1
	
	   IncRegua()
	
	   If (mv_par06 == 1 .and. SA1->A1_POSFREG == 'N') .or. ;
	      (mv_par06 == 2 .and. SA1->A1_POSFREG == 'S') .or. ;
	      (SA1->A1_VEND < mv_par09 .or. SA1->A1_VEND > mv_par10)
	      DbSkip()
	      Loop
	   EndIf
	
	   DbSelectArea('ST9')
	   DbSetOrder(10)
	   DbSeek(xFilial('ST9') + SA1->A1_COD , .f. )
	   If EOF()
	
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEV_RELCON บAutor  ณMicrosiga           บ Data ณ  07/12/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _PergSx1()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT              PERSPA                  PERENG               VARIAVL  TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
	AADD(_aRegs,{cPerg,"01","Da conservadora    ?","Da conservadora    ?","Da conservadora    ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","ST9",""})
	AADD(_aRegs,{cPerg,"02","Ate conservadora   ?","Ate conservadora   ?","Ate conservadora   ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","ST9",""})
	AADD(_aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"04","Ate cliente        ?","Ate cliente        ?","Ate cliente        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(_aRegs,{cPerg,"05","Fabricante         ?","Fabricante         ?","Fabricante         ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","ST7",""})
	AADD(_aRegs,{cPerg,"06","Posicao freguesia  ?","Posicao freguesia  ?","Posicao freguesia  ?","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","Todos","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"07","Do setor           ?","Do setor           ?","Do setor           ?","mv_ch7","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"08","Ate o setor        ?","Ate o setor        ?","Ate o setor        ?","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"09","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"10","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(_aRegs,{cPerg,"11","Conservadoras      ?","Conservadoras      ?","Conservadoras      ?","mv_chb","N",01,0,0,"C","","mv_par11","Ativas","","","","","Inativas","","","","","Todas","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"12","Clientes X Conserv ?","Clientes X Conserv ?","Clientes X Conserv ?","mv_chc","N",01,0,0,"C","","mv_par12","Possui","","","","","Nao Possui","","","","","Todos","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"13","Modelo Kibom De    ?","Modelo Kibom De    ?","Modelo Kibom De    ?","mv_chd","C",06,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","ZC",""})
	AADD(_aRegs,{cPerg,"14","Modelo Kibom Ate   ?","Modelo Kibom Ate   ?","Modelo Kibom Ate   ?","mv_che","C",06,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","ZC",""})
	AADD(_aRegs,{cPerg,"15","Tot. por Vendedor  ?","Tot. por Vendedor  ?","Tot. por Vendedor  ?","mv_chf","N",01,0,0,"C","","mv_par15","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   RestArea(_aArea)
Return
