#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function rel_cons()    // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ REL_CONS ³ Autor ³ Eleandro Casagrande   ³ Data ³ 07.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Conservadoras                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cPerg   :=Padr("KFT037",Len(SX1->X1_GRUPO))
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
//³ mv_par11              Conservadoras     ³
//³ mv_par12              Clientes X Conserv³
//³ mv_par13              Municipio         ³
//³ mv_par14              Gera ordem servico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZ8"
cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar as conservadoras")
cDesc2   := OemToAnsi("cadastradas no sistema.")
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "REL_CONS"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Relatorio de Conservadora por cliente"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
Pergunte(cPerg,.f.)

aOrd:={"Por Cliente"}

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

Static Function RptDetail

cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    := 132
m_pag := 1

cabec1      :=" Codigo    Razao Social                                  Cidade                            Potencial                                "
cabec2      :="           Ativo Fixo                                    Tipo                              Marca                                 Nfc"
//				          1			  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5			 6			  7
//	            0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


dbselectarea("SA1")
dbsetorder(1)

dbselectarea("SZ8")
dbsetorder(2)
dbgotop()

_pCliente := "######"

SetRegua(iif(mv_par12<>2,SZ8->(LastRec()),0) + iif(mv_par12<>1,SA1->(LastRec()),0) )

_ct:= 0

do while ( !eof() ) .and. mv_par12 <> 2
	
	incRegua()
	
	if (mv_par11 == 1 .and. SZ8->Z8_STATUS == "I") .or. ;
		(mv_par11 == 2 .and. SZ8->Z8_STATUS == "A")
		dbselectarea("SZ8")
		dbskip()
		loop
	endif
	
	dbselectarea("SA1")
	dbsetorder(1)
	dbseek(xFilial("SA1")+SZ8->Z8_CLIENTE+SZ8->Z8_LOJA)
	xPf := SA1->A1_POSFREG
	xVd := SA1->A1_VEND
	xNm := Substr(A1_NOME,1,50)
	
	if mv_par13 <> space(15)
		if trim(SA1->A1_MUN) <> trim(mv_par13)
			dbselectarea("SZ8")
			dbskip()
			loop
		endif
	endif
	
	if ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	
	dbselectarea("SZ8")
	
	if mv_par05 == 1
		cm := "G"
	elseif mv_par05 == 2
		cm := "P"
	else
		cm := "T"
	endif
	
	if (SZ8->Z8_CODIGO >= mv_par01 .and. SZ8->Z8_CODIGO <= mv_par02 ) .and. ;
		(SZ8->Z8_CLIENTE >= mv_par03 .and. SZ8->Z8_CLIENTE <= mv_par04 ) .and. ;
		iif(cm=="T",(!empty(SZ8->Z8_FABRICA)),( subs(SZ8->Z8_FABRICA,1,1) == cm ))
		
		dbselectarea("SZ8")
		
		if xVd >= mv_par09 .and. xVd <= mv_par10
			if (mv_par06==1 .and. xPf <> "N") .or. (mv_par06==2 .and. xPf == "N") .or. (mv_par06==3)
				
				if _pCliente <> SZ8->Z8_CLIENTE
					li++
					@ li,000 PSAY SA1->A1_COD+"-"+SA1->A1_LOJA
					@ li,011 PSAY Substr(SA1->A1_NOME,1,40)
					@ li,057 PSAY substr(SA1->A1_MUN,1,30)
					@ li,091 PSAY SA1->A1_POTENCI
					li:=li+1
					
					_pCliente := SZ8->Z8_CLIENTE
					
				endif
				
				@ li,011 PSAY "ATIVO: "+trim(SZ8->Z8_ATFIXO)
				@ li,057 PSAY "TIPO: "+trim(SZ8->Z8_TIPO)
				@ li,091 PSAY "MARCA: " + substr(SZ8->Z8_FABRICA,1,10)
				@ li,125 PSAY "NFC: "+SZ8->Z8_NFENTR
				li:=li+1
				
				xQt  := xQt  + 1
				
			endif
			if mv_par14 == 1  // sim
				
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//³ cria novos registros ORDEM SERVICO CONSERVADORAS ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbselectarea("SZ9")
				dbgobottom()
				_cPrxcodi := strzero(val(SZ9->Z9_CODIGO)+1,6)
				
				dbselectarea("SZ9")
				RecLock("SZ9",.T.)
				Z9_CODIGO  := _cPrxcodi
				Z9_AFIXO   := SZ8->Z8_ATFIXO
				Z9_DESCRI  := SZ8->Z8_MODELO
				Z9_CLIENTE := SZ8->Z8_CLIENTE
				Z9_NOMECLI := SZ8->Z8_NOME
				Z9_LOJA    := SZ8->Z8_LOJA
				Z9_DATA    := ddatabase
				Z9_OBSERVA := " ** Gerado automaticamente pelo sistema ** "
				Msunlock()
				_ct:=_ct+1
				
			endif
			
		endif
	endif
	
	
	
	dbselectarea("SZ8")
	dbskip()
	
enddo


if mv_par12 <> 1
	
	// R e s u m o
	
	SetPrc(80,0)
	
	cabec1 := "Codigo  Nome do Cliente                           Cidade                                    Vendedor"
	cabec2 := ""
	//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456
	
	dbselectArea("SA1")
	dbseek(xFilial("SA1") + mv_par03 , .t. )
	do while SA1->A1_COD <= mv_par04 .and. !eof() .and. mv_par12 <> 1
		
		incregua()
		
		if (mv_par06 == 1 .and. SA1->A1_POSFREG == 'N') .or. ;
			(mv_par06 == 2 .and. SA1->A1_POSFREG == 'S') .or. ;
			(SA1->A1_VEND < mv_par09 .or. SA1->A1_VEND > mv_par10)
			dbSkip()
			loop
		endif
		
		if mv_par13 <> space(15)
			if trim(SA1->A1_MUN) <> trim(mv_par13)
				//dbselectarea("SZ8")
				dbskip()
				loop
			endif
		endif
		
		dbselectarea("SZ8")
		dbsetorder(2)
		
		dbseek(xFilial("SZ8") + SA1->A1_COD , .f. )
		
		if eof()
			
			If prow()+1 > 60
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			EndIf
			
			@ prow()+1,00 PSAY SA1->A1_COD + '  ' + SA1->A1_NOME + '  ' + SA1->A1_MUN + '  ' + SA1->A1_VEND
			
		endif
		
		dbselectarea("SA1")
		dbskip()
		
	enddo
	
endif

if _ct > 0
	msginfo("Total de registros --> "+strzero(_ct,5), "Aviso" )
endif

if ( Li != 132 )
	roda(cbcont,cbtxt,tamanho)
endif

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return NIL



*---------------------------------------------------------------------------------*
static Function _PergSx1
*---------------------------------------------------------------------------------*
cAlias := Alias()
aRegs  := {}

AADD(aRegs,{cPerg,"01","Da conservadora    ?","Da conservadora    ?","Da conservadora    ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"02","Ate conservadora   ?","Ate conservadora   ?","Ate conservadora   ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ8",""})
AADD(aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Ate cliente        ?","Ate cliente        ?","Ate cliente        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"05","Fabricante         ?","Fabricante         ?","Fabricante         ?","mv_ch5","N",01,0,0,"C","","mv_par05","Metalfrio","","","","","Prosdocimo","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Posicao freguesia  ?","Posicao freguesia  ?","Posicao freguesia  ?","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Do setor           ?","Do setor           ?","Do setor           ?","mv_ch7","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ate o setor        ?","Ate o setor        ?","Ate o setor        ?","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"10","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"11","Conservadoras      ?","Conservadoras      ?","Conservadoras      ?","mv_chb","N",01,0,0,"C","","mv_par11","Ativas","","","","","Inativas","","","","","Todas","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Clientes X Conserv ?","Clientes X Conserv ?","Clientes X Conserv ?","mv_chc","N",01,0,0,"C","","mv_par12","Possui","","","","","Nao Possui","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Municipio          ?","Municipio          ?","Municipio          ?","mv_chd","C",15,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SZE",""})
AADD(aRegs,{cPerg,"14","Gera Ordem Servico ?","Gera Ordem Servico ?","Gera Ordem Servico ?","mv_che","N",01,0,0,"C","","mv_par15","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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
