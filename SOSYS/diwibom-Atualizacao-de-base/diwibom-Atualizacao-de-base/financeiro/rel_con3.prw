#include "rwmake.ch"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ REL_CON3 ≥ Autor ≥ Eleandro Casagrande   ≥ Data ≥ dez/2004 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Analise de conservadora por cliente                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Utilizacao≥ Especifico para Divibom                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
User Function REL_CON3()

cPerg   :=Padr("RECON3",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte(cPerg,.F.)

//⁄ƒ≈ RECON2 ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Variaveis utilizadas para parametro     ≥
//≥ mv_par01              Da Conservadora   ≥
//≥ mv_par02              Ate Conservadora  ≥
//≥ mv_par03              Do Cliente        ≥
//≥ mv_par04              Ate Cliente       ≥
//≥ mv_par05              Fabricante        ≥
//≥ mv_par06              Posicao Freguesia ≥
//≥ mv_par07              Do Setor          ≥
//≥ mv_par08              Ate o Setor       ≥
//≥ mv_par09              Do Vendedor       ≥
//≥ mv_par10              Ate o Vendedor    ≥
//≥ mv_par11              Conservadoras     ≥
//≥ mv_par12              Clientes X Conserv≥
//≥ mv_par13              Municipio         ≥
//≥ mv_par14              Data abertura ate ≥
//≥ mv_par15              Ano mes  de       ≥
//≥ mv_par16              Ano mes ate       ≥
//≥ mv_par17              Potencial         ≥
//≥ mv_par18              Grupo  de         ≥
//≥ mv_par19              Grupo ate         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

cString  := "ST9"
cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar as conservadoras")
cDesc2   := OemToAnsi("cadastradas no sistema.")
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "REL_CON3"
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

dbselectarea("ST9")
dbsetorder(10)
dbgotop()

_pCliente := "######"
_pLoja    := "##"

SetRegua(iif(mv_par12<>2,ST9->(LastRec()),0) + iif(mv_par12<>1,SA1->(LastRec()),0) )

_ct:= 0
_zvez:= 1
_nTotGeral := 0
_aNotCli	 := {}
do while ( !eof() ) .and. mv_par12 <> 2
	
	incRegua()
	
	if (mv_par11 == 1 .and. ST9->T9_SITBEM == "I") .or. ;
		(mv_par11 == 2 .and. ST9->T9_SITBEM == "A")
		dbselectarea("ST9")
		dbskip()
		loop
	endif
	
	dbselectarea("SA1")
	dbsetorder(1)
	dbseek(xFilial("SA1")+ST9->T9_CLIENTE+ST9->T9_LOJACLI)
	xPf := SA1->A1_POSFREG
	xVd := SA1->A1_VEND
	xNm := Substr(A1_NOME,1,50)
	
	if mv_par13 <> space(15)
		if trim(SA1->A1_MUN) <> trim(mv_par13)
			dbselectarea("ST9")
			dbskip()
			loop
		endif
	endif
	
	if sa1 -> a1_dtcad > mv_par14
		dbselectarea("ST9")
		dbskip()
		loop
	endif
	
	//if sa1 -> a1_potenci <> mv_par17
	//	dbselectarea("ST9")
	//	dbskip()
	//	loop
	//endif
	
	If !EMPTY(mv_par17)
		If Empty(SA1->A1_KPOTEN1)
			If SA1->A1_KPOTEN2 != mv_par17
				DbSelectArea("ST9")
				DbSkip()
				Loop
			EndIf
		Else
			If SA1->A1_KPOTEN1 != mv_par17
				DbSelectArea("ST9")
				DbSkip()
				Loop
			EndIf
		EndIf
	EndIf
	
	if ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	
	dbselectarea("ST9")
	
	/*
	if mv_par05 == 1
	// metalfrio
	cm := "000101"
	elseif mv_par05 == 2
	// prosdocimo
	cm := "000100"
	else
	cm := "T"
	endif
	*/
	If !Empty(mv_par05)
		cm := mv_par05
	Else
		cm := "T"
	EndIf
	
	
	if (ST9->T9_CODBEM >= mv_par01 .and. ST9->T9_CODBEM <= mv_par02 ) .and. ;
		(ST9->T9_CLIENTE >= mv_par03 .and. ST9->T9_CLIENTE <= mv_par04 )
		
		if cm <> "T"
			if ST9->T9_FABRICA <> cm
				dbselectarea("ST9")
				dbskip()
				loop
			endif
		endif
		
		
		dbselectarea("ST9")
		
		if xVd >= mv_par09 .and. xVd <= mv_par10
			if (mv_par06==1 .and. xPf <> "N") .or. (mv_par06==2 .and. xPf == "N") .or. (mv_par06==3)
				
				if _pCliente <> ST9->T9_CLIENTE
					
					_pCliente := ST9->T9_CLIENTE
					_pLoja    := ST9->T9_LOJACLI
					_lcont := _gerainf()
					if	_lCont
						li++
						@ li,000 PSAY SA1->A1_COD+"-"+SA1->A1_LOJA
						@ li,011 PSAY Substr(SA1->A1_NOME,1,40)
						@ li,057 PSAY substr(SA1->A1_MUN,1,30)
						@ li,094 PSAY Iif( SA1->A1_KPOTEN1 == '', SA1->A1_KPOTEN2, SA1->A1_KPOTEN1) //SA1->A1_POTENCI
						@ li,114 PSAY SA1->A1_DTCAD
	                    
						li++					
	                    _impInf()
						
						
						li:=li+1
					endif
					_zvez := 2
					
				endif
				if _lcont
				dbselectarea("ST7")
				dbsetorder(1)
				dbseek(xFilial("ST7")+ST9->T9_FABRICA)
				
				
				@ li,011 PSAY "ATIVO: " +trim(ST9->T9_CODBEM)
				@ li,057 PSAY "TIPO: "  +trim(ST9->T9_MODELO)//ALLTRIM(fBuscaCpo("TQR", 1, xFilial("TQR")+ST9->T9_MODELO,"TQR_DESMOD"))//trim(ST9->T9_DESMOD)
				@ li,067 PSAY "VEND:"    +trim(SA1->A1_VEND)
				@ li,091 PSAY "MARCA: " +substr(ST7->T7_NOME,1,10)
				
				dbselectarea("ST9")
				
				li:=li+1
				
				xQt  := xQt  + 1
				Endif
			endif
			
		endif
		
	endif
	
	
	dbselectarea("ST9")
	dbskip()
	
enddo

dbskip(-1)
_gerainf()
if _ntotGeral > 0
	if  Li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	endif
	@ li, 011 PSAY "TOTAL GERAL "
	@ li, 057 PSAY "LITRAGEM -> "+transform(_nTotGeral, "999,999,999.99")
	li++	
endif

if mv_par12 <> 1
	
	// R e s u m o
	
	SetPrc(80,0)
	
	cabec1 := "Codigo  Nome do Cliente                           Cidade                                    Vendedor"
	cabec2 := ""
	//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456
	
	dbselectArea("SA1")
	dbseek(xFilial("SA1") + mv_par03 , .t. )
	do while SA1->A1_COD <= mv_par04 .and. !eof() .and. mv_par12 <> 1
		if ascan(_aNotCli,SA1->A1_COD+SA1->A1_LOJA) == 0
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
		
		dbselectarea("ST9")
		dbsetorder(10)
		
		dbseek(xFilial("ST9") + SA1->A1_COD , .f. )
		
		if eof()
			
			If prow()+1 > 60
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			EndIf
			
			@ prow()+1,00 PSAY SA1->A1_COD + '  ' + SA1->A1_NOME + '  ' + SA1->A1_MUN + '  ' + SA1->A1_VEND
			
		endif
		Endif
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

static function _gerainf()
Local _lRet := .t.
Local _ntemp := 0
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
	
	_nTemp += SZY->ZY_LITROS
	dbselectarea("SZY")
	dbskip()
	
enddo                       

if _ntemp > MV_PAR20
	_lret := .F.
	aadd(_aNotCli,SZY->ZY_CLI+SZY->ZY_LOJA)
else
	_nTotGeral += _nTemp
Endif

Return _lret

Static Function _ImpInf()             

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

dbselectarea("ST9")

Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ VALIDPERG ≥ Autor ≥ TOTVS Development    ≥ Data ≥00/00/0000≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ≥±±
±±≥          ≥ Se houver mais perguntas no SX1 do que as definidas aqui,  ≥±±
±±≥          ≥ deleta as excedentes do SX1.                               ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function _ValidPerg()

local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05   F3     PYME   GRPSXG
AADD(_aRegs,{cPerg, "01", "Da conservadora    ?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  "",    ""})
AADD(_aRegs,{cPerg, "02", "Ate conservadora   ?          ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  "",    ""})
AADD(_aRegs,{cPerg, "03", "Do cliente         ?          ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1",  "",    ""})
AADD(_aRegs,{cPerg, "04", "Ate cliente        ?          ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1",  "",    ""})
AADD(_aRegs,{cPerg, "05", "Fabricante         ?          ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST7",  "",    ""})
AADD(_aRegs,{cPerg, "06", "Posicao freguesia  ?          ", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",           "mv_par06", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "Todos", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "07", "Do setor           ?          ", "",    "",    "mv_ch7", "C", 06, 0,  0,     "G", "",           "mv_par08", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "08", "Ate o setor        ?          ", "",    "",    "mv_ch8", "C", 06, 0,  0,     "G", "",           "mv_par08", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "09", "Do vendedor        ?          ", "",    "",    "mv_ch9", "C", 06, 0,  0,     "G", "",           "mv_par09", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",  "",    ""})
AADD(_aRegs,{cPerg, "10", "Ate o vendedor     ?          ", "",    "",    "mv_cha", "C", 06, 0,  0,     "G", "",           "mv_par10", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",  "",    ""})
AADD(_aRegs,{cPerg, "11", "Conservadoras      ?          ", "",    "",    "mv_chb", "N", 01, 0,  0,     "C", "",           "mv_par11", "Ativas",           "",                 "",                 "",   "",   "Inativas",        "",                "",                "",   "",   "Todas", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "12", "Clientes X Conserv ?          ", "",    "",    "mv_chc", "N", 01, 0,  0,     "C", "",           "mv_par12", "Possui",           "",                 "",                 "",   "",   "Nao Possui",      "",                "",                "",   "",   "Todos", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "13", "Municipio          ?          ", "",    "",    "mv_chd", "C", 15, 0,  0,     "G", "",           "mv_par13", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SZE",  "",    ""})
AADD(_aRegs,{cPerg, "14", "Data abertura      ?          ", "",    "",    "mv_che", "D", 08, 0,  0,     "G", "",           "mv_par14", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "15", "Do Ano/Mes         ?          ", "",    "",    "mv_chf", "C", 06, 0,  0,     "G", "",           "mv_par15", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "16", "Ate Ano/Mes        ?          ", "",    "",    "mv_chg", "C", 06, 0,  0,     "G", "",           "mv_par16", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "17", "Potencial          ?          ", "",    "",    "mv_chh", "C", 03, 0,  0,     "G", "",           "mv_par17", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "18", "Grupo  de          ?          ", "",    "",    "mv_chi", "C", 04, 0,  0,     "G", "",           "mv_par18", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SBM",  "",    ""})
AADD(_aRegs,{cPerg, "19", "Grupo ate          ?          ", "",    "",    "mv_chj", "C", 04, 0,  0,     "G", "",           "mv_par19", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SBM",  "",    ""})
AADD(_aRegs,{cPerg, "20", "N„o Imprimir Acima ?          ", "",    "",    "mv_chk", "N", 14, 2,  0,     "G", "",           "mv_par20", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",  "",    ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Intervalo de Conservadoras Inicial.     ", "                                        ", "                                        "}})
AADD (_aHelps, {"02", {"Intervalo de Conservadoras Final.       ", "                                        ", "                                        "}})
AADD (_aHelps, {"03", {"Intervalo de Clientes Inicial.          ", "                                        ", "                                        "}})
AADD (_aHelps, {"04", {"Intervalo de Clientes Final.            ", "                                        ", "                                        "}})
AADD (_aHelps, {"05", {"Codigo do Fabricante.                   ", "                                        ", "                                        "}})
AADD (_aHelps, {"06", {"Posicao freguesia referente a classifi- ", " cacao do cliente em nosso cadastro.    ", "                                        "}})
AADD (_aHelps, {"07", {"Intervalo de Setor Inicial.             ", "                                        ", "                                        "}})
AADD (_aHelps, {"08", {"Intervalo de Setor Final.               ", "                                        ", "                                        "}})
AADD (_aHelps, {"09", {"Intervalo de Vendedor Inicial.          ", "                                        ", "                                        "}})
AADD (_aHelps, {"10", {"Intervalo de Vendedor Final.            ", "                                        ", "                                        "}})
AADD (_aHelps, {"11", {"Status das Conservadoras no Cadastro.   ", "                                        ", "                                        "}})
AADD (_aHelps, {"12", {"Relacao Cliente - Conservadoras.        ", "                                        ", "                                        "}})
AADD (_aHelps, {"13", {"Nome do Municipio Conforme o Que Esta   ", " Informado no Cadastro de Clientes.     ", "                                        "}})
AADD (_aHelps, {"14", {"Data Para a Filtragem de Clientes Conf- ", "orme a Data de Cadastro do Cliente no   ", "Sistema.                                "}})
AADD (_aHelps, {"15", {"Intervalo Inicial de Ano/Mes para Ana-  ", "lise de Litragem dos Clientes.          ", "                                        "}})
AADD (_aHelps, {"16", {"Intervalo Final de Ano/Mes para Analise ", "de Litragem dos Clientes.               ", "                                        "}})
AADD (_aHelps, {"17", {"Informe Este Campo para Filtrar os Cli- ", "entes conforme seu potencial.           ", "                                        "}})
AADD (_aHelps, {"18", {"Intervalo Inicial de Grupo de Clientes. ", "                                        ", "                                        "}})
AADD (_aHelps, {"19", {"Intervalo Final de Grupo de Clientes.   ", "                                        ", "                                        "}})
AADD (_aHelps, {"20", {"N„o imprimir clientes acima da          ", "litragem informada.                     ", "                                        "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock("SX1")
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock("SX1")
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return
