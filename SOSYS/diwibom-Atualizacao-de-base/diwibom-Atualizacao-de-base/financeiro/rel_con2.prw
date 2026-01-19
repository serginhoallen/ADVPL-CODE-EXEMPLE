#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function rel_con2()    // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ REL_CON2 ³ Autor ³ Eleandro Casagrande   ³ Data ³ dez/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Analise de conservadora por cliente                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cPerg   :=Padr("RECON2",Len(SX1->X1_GRUPO))
Processa( { || _PergSx1() } )

//ÚÄÅ RECON2 ÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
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
//³ mv_par14              Data abertura ate ³
//³ mv_par15              Ano mes  de       ³
//³ mv_par16              Ano mes ate       ³
//³ mv_par17              Potencial         ³
//³ mv_par18              Grupo  de         ³
//³ mv_par19              Grupo ate         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZ8"
cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar as conservadoras")
cDesc2   := OemToAnsi("cadastradas no sistema.")
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "REL_CON2"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Analise de conservadora X cliente"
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

dbclosearea("TMP")

Return NIL



//*******************************************
//Funcao RptDetail - Impressao do Relatorio
//*******************************************

Static Function RptDetail


cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    := 132
m_pag := 1
                                                                                                                                                    
cabec1      :=" Codigo    Razao Social                                  Cidade                            Potencial          Data Cadastro            "
cabec2      :=""
//				          1			  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5			 6			  7
//	            0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


cInd := "GRUPO"
aCampos := {}
aAdd (aCampos, { "CLI"      ,"C", 06, 0 })
aAdd (aCampos, { "LOJA"     ,"C", 02, 0 })
aAdd (aCampos, { "ANO"      ,"C", 04, 0 })
aAdd (aCampos, { "MES"      ,"C", 02, 0 })
aAdd (aCampos, { "LITROS"   ,"N", 14, 2 })
aAdd (aCampos, { "GRUPO"    ,"C", 04, 0 })
aAdd (aCampos, { "DESCRI"   ,"C", 30, 0 })

cInd    := "CLI+LOJA+GRUPO"
cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,cInd,,,"Selecionando Registros...")


dbselectarea("SA1")
dbsetorder(1)

dbselectarea("SZ8")
dbsetorder(2)
dbgotop()

_pCliente := "######"
_pLoja    := "##"

SetRegua(iif(mv_par12<>2,SZ8->(LastRec()),0) + iif(mv_par12<>1,SA1->(LastRec()),0) )

_ct:= 0
_zvez:= 1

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
	
   if sa1 -> a1_dtcad > mv_par14 
		dbselectarea("SZ8")
		dbskip()
		loop
	endif
   
   if sa1 -> a1_potenci <> mv_par17
		dbselectarea("SZ8")
		dbskip()
 		loop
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
				   
               if _zvez > 1
                                                 
                  _gerainf()

                  li++
               endif              

					li++
					@ li,000 PSAY SA1->A1_COD+"-"+SA1->A1_LOJA
					@ li,011 PSAY Substr(SA1->A1_NOME,1,40)
					@ li,057 PSAY substr(SA1->A1_MUN,1,30)
					@ li,094 PSAY SA1->A1_POTENCI
               @ li,114 PSAY SA1->A1_DTCAD               
					_pCliente := SZ8->Z8_CLIENTE        
					_pLoja    := SZ8->Z8_LOJA

					li:=li+1					
               
               _zvez := 2
               
				endif
				
				@ li,011 PSAY "ATIVO: " +trim(SZ8->Z8_ATFIXO)
				@ li,057 PSAY "TIPO: "  +trim(SZ8->Z8_TIPO)
				@ li,091 PSAY "MARCA: " +substr(SZ8->Z8_FABRICA,1,10)

            dbselectarea("SZ8")

				li:=li+1
				
				xQt  := xQt  + 1
				
			endif
			
		endif

	endif
	
	
	dbselectarea("SZ8")
	dbskip()
	
enddo

dbskip(-1)
_gerainf()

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

DbSelectArea("TMP")
DbCloseArea()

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
AADD(aRegs,{cPerg,"14","Data abertura ate  ?","Data abertura ate  ?","Data abertura ate  ?","mv_che","D",08,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"15","Do Ano/Mes         ?","Do Ano/Mes         ?","Do Ano/Mes         ?","mv_chf","C",06,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"16","Ate Ano/Mes        ?","Ate Ano/Mes        ?","Ate Ano/Mes        ?","mv_chg","C",06,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"17","Potencial          ?","Potencial          ?","Potencial          ?","mv_chh","C",01,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"18","Grupo  de          ?","Grupo  de          ?","Grupo  de          ?","mv_chi","C",04,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"19","Grupo ate          ?","Grupo ate          ?","Grupo ate          ?","mv_chj","C",04,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})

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



************************
static function _gerainf
************************
// gera a informacao
dbSelectArea("SZY")    
dbsetorder(1)
dbseek(xFilial("SA1")+_pCliente+_pLoja)
do While !eof() .and. SZY->ZY_CLI+SZY->ZY_LOJA == _pCliente+_pLoja

   if SZY->ZY_ANO+SZY->ZY_MES < mv_par15 .or. SZY->ZY_ANO+SZY->ZY_MES > mv_par16
      dbSelectArea("SZY")    
      dbskip()
      loop
   endif   

	//xChave := SZY->ZY_CLI + SZY->ZY_LOJA + SZY->ZY_ANO + SZY->ZY_MES + SZY->ZY_GRUPO
	xChave := SZY->ZY_CLI + SZY->ZY_LOJA + SZY->ZY_GRUPO

 
   if szy -> zy_grupo < mv_par18 .or. szy -> zy_grupo > mv_par19
      dbSelectArea("SZY")    
      dbskip()
      loop
   endif      

		
	dbselectarea("TMP")
	if dbseek(xChave)
		RecLock("TMP",.f.)
	Else
		RecLock("TMP",.t.)
	endif

   TMP->CLI    := SZY->ZY_CLI
   TMP->LOJA   := SZY->ZY_LOJA   
	TMP->ANO    := SZY->ZY_ANO
	TMP->MES    := SZY->ZY_MES
	TMP->LITROS := TMP->LITROS + SZY->ZY_LITROS
	TMP->GRUPO  := SZY->ZY_GRUPO 
	TMP->DESCRI := Posicione("SBM",1,xFilial("SBM")+SZY->ZY_GRUPO ,"BM_DESC")
	MsUnLock()
              
	dbselectarea("SZY")
	dbskip()
   
enddo

// imprime a informacao
dbselectarea("TMP")
dbseek(_pCliente+_pLoja)
do while ! eof() .and. _pCliente+_pLoja == tmp -> cli + tmp -> loja
	if  Li > 58 
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
   @ li, 011 PSAY "GRUPO -> " + tmp -> grupo + " - " + tmp -> descri
   @ li, 057 PSAY "LITRAGEM -> "+transform(tmp -> litros, "999,999,999.99")
   li++
   dbskip()
enddo

dbselectarea("SZ8")

return         
