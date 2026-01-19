#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT133A ³ Autor ³ Silvio Cazela         ³ Data ³19.04.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa de Acumulados de Vendas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function KFAT133A()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

Private cPerg    := Padr("KFT133",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.T.)

xRoda()

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT133A  ºAutor  ³Microsiga           º Data ³  06/29/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function xRoda()

cInd := ""
aCampos := {}

xTotL := 0
xTotV := 0

If mv_par03 < 5
	cInd := cInd + "ANO"
Endif
If mv_par03 > 1 .and. mv_par03 < 5
	aAdd (aCampos, { "MES"      ,"C", 02, 0 })
	cInd := cInd + "+MES"
EndIf
aAdd (aCampos, { "ANO"      ,"C", 04, 0 })
aAdd (aCampos, { "LITROS"   ,"N", 14, 2 })
aAdd (aCampos, { "VALOR"    ,"N", 14, 2 })
If mv_par03 > 2
	aAdd (aCampos, { "GRUPO"    ,"C", 20, 0 })
	cInd := cInd + "+GRUPO"
Endif	

If mv_par03 > 3 .and. mv_par03 < 5
	aAdd (aCampos, { "SUBGPO"   ,"C", 25, 0 })
	cInd := cInd + "+SUBGPO"
EndIf

If mv_par03 == 5
 	cInd := "GRUPO"
Endif 	

cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,cInd,,,"Selecionando Registros...")
DbGoTop()

DbSelectArea("SZY")    
DbSetOrder(1)
DbSeek(xFilial("SZY")+SA1->A1_COD+SA1->A1_LOJA)
While !EOF() .And. (SZY->ZY_CLI+SZY->ZY_LOJA == SA1->A1_COD+SA1->A1_LOJA)
	
	If ( SZY->ZY_ANO+SZY->ZY_MES >= mv_par01 .and. SZY->ZY_ANO+SZY->ZY_MES <= mv_par02 )
		xChave := ""
		If  mv_par03 < 5
			xChave := xChave +  SZY->ZY_ANO
		EndIf
		If mv_par03 > 1 .and. mv_par03 < 5
			xChave := xChave + SZY->ZY_MES
		EndIf
		If mv_par03 > 2
			xChave := xChave + SZY->ZY_GRUPO
		Endif
		If mv_par03 > 3 .and. mv_par03 < 5
			xChave := xChave + SZY->ZY_SUBGPO
		Endif
		
		if mv_par03 == 5
		   xChave := SZY->ZY_GRUPO
		endif   
		
		DbSelectArea("TMP")
		If dbseek(xChave)
			RecLock("TMP",.F.)
		Else
			RecLock("TMP",.T.)
		EndIf
		
		If mv_par03 > 1 .and. mv_par03 < 5
			TMP->MES    := SZY->ZY_MES
		EndIf
		
		If mv_par03 < 5
			TMP->ANO    := SZY->ZY_ANO
		Endif
		
		TMP->LITROS := TMP->LITROS + SZY->ZY_LITROS
		TMP->VALOR  := TMP->VALOR  + SZY->ZY_VALOR
		xTotL := xTotL + SZY->ZY_LITROS
		xTotV := xTotV + SZY->ZY_VALOR
		
		If mv_par03 > 2
			TMP->GRUPO  := SZY->ZY_GRUPO +" - "+LEFT(fBuscaCpo("SBM",1,xFilial("SBM")+SZY->ZY_GRUPO ,"BM_DESC"),10)
		Endif
		
		If mv_par03 > 3 .and. mv_par03 < 5
			TMP->SUBGPO := SZY->ZY_SUBGPO + " - "+LEFT(fBuscaCpo("SX5",1,xFilial("SX5")+"Z6"+SZY->ZY_SUBGPO,"X5_DESCRI"),10)
		Endif
		
		MsUnLock("TMP")
		dbselectarea("SZY")
		
	Endif
	
	DbSkip()
   
End

// Montagem da Tela

DbSelectArea("TMP")
DbGoTop()
aCmp := {}
If mv_par03 > 1 .and. mv_par03 < 5
	AADD(aCmp,{"MES"   ,"Mes"      ,"99"               ,"02","00"})
EndIf
If mv_par03 < 5
	AADD(aCmp,{"ANO"   ,"Ano"      ,"9999"             ,"02","00"})
EndIf
AADD(aCmp,{"LITROS","Litros"   ,"@E 999,999,999.99","14","02"})
AADD(aCmp,{"VALOR" ,"Valor"    ,"@E 999,999,999.99","14","02"})
If mv_par03 > 2
   AADD(aCmp,{"GRUPO" ,"Grupo"    ,"@!"               ,"20","00"})
EndIf
If mv_par03 > 3 .and. mv_par03 < 5
	AADD(aCmp,{"SUBGPO","Sub-Grupo","@!"               ,"25","00"})
Endif

@ 200,001 TO 600,620 DIALOG oDlg TITLE "Acumulados - "+SA1->A1_COD+"/"+SA1->A1_LOJA+"-"+AllTrim(SA1->A1_NOME)
@ 010,005 to 175,315 browse "TMP" Fields aCmp

@ 180,005 Say "Valor Total"
@ 190,005 Say "Litragem Total"

@ 180,050 Say xTotV Picture "@E 999,999,999.99"
@ 190,050 Say xTotL Picture "@E 999,999,999.99"

@ 183,248 BMPBUTTON TYPE 06 ACTION Imprime()
@ 183,278 BMPBUTTON TYPE 01 ACTION Close(oDlg)

ACTIVATE DIALOG oDlg CENTERED

// Fechamento-Exclusao dos Arquivos
DbSelectarea("TMP")
DbCloseArea()
ferase(cArq)

Return

//Impressao
static Function Imprime()

aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
cabec1  := ""
//                   1         2         3         4         5         6         7         8         9        10        11        12   
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec2  		:=""
cabec3  		:=""
li      		:=80
m_pag   		:=1
cString 		:="SE5"
cDesc1  		:= OemToAnsi("Este programa tem como objetivo, relacionar os acumulados")
cDesc2  		:= OemToAnsi("do cliente posicionado.")
cDesc3  		:= ""
tamanho 		:="P"
aReturn 		:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog		:= wnrel   :="KFAT133B"
nLastKey		:= 0
titulo  		:="Acumulados do Cliente"
lAbortPrint := .f.
cCancel 		:= "***** CANCELADO PELO OPERADOR *****"
cPerg       := Padr("KFT133",Len(SX1->X1_GRUPO))

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.f.,tamanho)

If nLastKey == 27
    Set Filter To
    Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
    Set Filter To
    Return
Endif

RptStatus({|lAbortPrint| RptDetail() })

Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ROTINA AUXILIAR PARA IMPRESSAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Static Function RptDetail()

nLt := nVl := 0

cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)

xExcl := ""
If SA1->A1_EXCLUSI == "K"
	xExcl := "Exclusivo Kibon"
Elseif SA1->A1_EXCLUSI == "Y"
	xExcl := "Kibon / Yopa"
Elseif SA1->A1_EXCLUSI == "O"
	xExcl := "Kibon / Outros"
Elseif SA1->A1_EXCLUSI == "G"
	xExcl := "Kibon / Yopa / Outros"
Endif

/*
xPot := ""
If SA1->A1_POTENCI == "A"
	xPot := "3.001 a 6.000"
Elseif  SA1->A1_POTENCI == "B"
	xPot := "1.001 a 3.000"
Elseif  SA1->A1_POTENCI == "C"
	xPot := "500 a 1.000"
Elseif  SA1->A1_POTENCI == "D"
	xPot := "Ate 499"
Elseif  SA1->A1_POTENCI == "E"
	xPot := "Acima de 6.001"
EndIf
*/

@ Li,000 Psay "Cliente        : "+SA1->A1_COD+"/"+SA1->A1_LOJA+"-"+SA1->A1_NOME
Li := Li + 1
@ Li,000 Psay "Endereco       : "+Alltrim(SA1->A1_END)+" / "+Alltrim(SA1->A1_BAIRRO)
Li := Li + 1
@ Li,000 Psay "Cidade         : "+Alltrim(SA1->A1_MUN)
Li := Li + 1
@ Li,000 Psay "Exclusivo      : "+SA1->A1_EXCLUSI+" - "+xExcl
Li := Li + 1
@ Li,000 Psay "Potencial      : "//+SA1->A1_POTENCI+" - "+xPot
Li := Li + 1
@ Li,000 Psay "Cliente Desde  : "+dtoc(SA1->A1_DTCAD)
Li := Li + 1
@ Li,000 Psay "Primeira Compra: "+dtoc(SA1->A1_PRICOM)
Li := Li + 1
@ Li,000 Psay "Ultima Compra  : "+dtoc(SA1->A1_ULTCOM)
//Li := Li + 1
//@ Li,000 Psay "Forma de Pagto : "+SA1->A1_FORMAPG+" - "+AllTrim(Posicione("SX5",1,xFilial("SX5")+"Z4"+SA1->A1_FORMAPG,"X5_DESCRI"))
Li := Li + 1
@ Li,000 Psay "Condicao Pagto : "+SA1->A1_COND+" - "+fBuscaCpo("SE4",1,xFilial("SE4")+SA1->A1_COND,"E4_DESCRI")
Li := Li + 1
@ Li,000 Psay "Contato        : "+SA1->A1_CONTATO
Li := Li + 1
@ Li,000 Psay "Telefone       : "+SA1->A1_TEL
Li := Li + 1
@ Li,000 Psay "Vendedor       : "+ALLTRIM(SA1->A1_VEND)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+SA1->A1_VEND,"A3_NOME"))
@ Li,045 Psay "Coordenador    : "+ALLTRIM(SA1->A1_COORDE)+" - "+ALLTRIM(fBuscaCpo("SA3",1,xFilial("SA3")+SA1->A1_COORDE,"A3_NOME"))

Li  := Li + 2

@ Li,000 Psay "Conservadoras em Poder do Cliente:"
Li := Li+1

DbSelectArea("ST9")
DbSetOrder(12)
DbSeek(xFilial("ST9")+SA1->A1_COD+SA1->A1_LOJA)
Do While ST9->T9_FILIAL == xFilial("ST9") .And. ST9->T9_CLIENTE == SA1->A1_COD .And. ST9->T9_LOJACLI == SA1->A1_LOJA
   
   @ Li,000 Psay "Conservadora: "+ALLTRIM(ST9->T9_CODBEM)+" Tipo: "+ALLTRIM(TABELA("ZC",ST9->T9_CODMOD))
   Li := Li + 1
   @ Li,000 Psay " -> Marca: "+ALLTRIM(fBuscaCpo("ST7",1,xFilial("ST7")+ST9->T9_FABRICA,"T7_NOME"))
   Li := Li + 1
   
   DbSelectArea("ST9")
   DbSkip()
   
EndDo

//IMPRIME O CABECALHO CONFORME OS DADOS SELECIONADOS
_sCabec  := "Ano. Valor.......... Litros......... "
_sCabec  += iif(mv_par03>1,"Mes "  ,"....")
_sCabec  += iif(mv_par03>2	,"Grupo",".....")
_sCabec  += iif(mv_par03>3	,"/Sub-Grupo....................","..............................")                                                    

Li++
@ Li, 005 PSAY _sCabec

Li := Li + 1 
@ Li,000 Psay "Data da seleção dos dados: "+mv_par01+" a "+mv_par02
	
Li  := Li + 1
aTot:= {0,0}

DbSelectArea("TMP")
DbGoTop()

ProcRegua(reccount())
_i:=1

DbSelectArea("TMP")
DbGoTop()
do While !EOF()

	IncProc()
	
	If lAbortPrint
		Li := Li + 1 
		@ Li,000 Psay cCancel
		Exit
	Endif
	
	If Li>=60
  		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf

   If _i==1
   	@ li,005 PSAY "Ano"
      @ li,019 PSAY "Valor"
      @ li,034 PSAY "Litros"
      li:=li+1
      _i:=2
   endif     

	If mv_par03 > 1 .and. mv_par03 < 5
		@ Li,000 Psay TMP->MES
	EndIf
	@ Li,004 Psay TMP->ANO
	@ Li,009 Psay TMP->VALOR  Picture "@E 9999,999,999.99"
	@ Li,025 Psay TMP->LITROS Picture "@E 9999,999,999.99"
	If mv_par03 > 2
		@ Li,42 Psay TMP->GRUPO
	EndIf
         
	If mv_par03 > 3 .and. mv_par03 < 5
		@ Li,63 Psay TMP->SUBGPO
	Endif
	
	aTot[1] := aTot[1] + TMP->VALOR
	aTot[2] := aTot[2] + TMP->LITROS
	Li := Li + 1
	
	DbSelectArea("TMP")
	DbSkip()

Enddo

If !lAbortPrint 
	Li := Li + 1
	@ Li,000 Psay "Total"
	@ Li,009 Psay aTot[1] Picture "@E 9999,999,999.99"
	@ Li,025 Psay aTot[2] Picture "@E 9999,999,999.99"
	Li := Li + 1
Endif

If ( Li != 80 )
	roda(cbcont,cbtxt,tamanho)
EndIf

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

DbGoTop()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

	local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", " Do Ano/Mes                  ?", "",    "",	  "mv_ch1", "C", 06, 0,  0,	  "G", "",	 "mv_par01", "",				"",			  "",			    "",   "",   "",			   "",			  "",			    "",   "",   "",			      "",			     "",			       "",   "",   "",			        "",			       "",				   "",   "",   "",		"",		"",		"",	"", ""})
	AADD(_aRegs,{cPerg, "02", "Ate Ano/Mes                  ?", "",    "",	  "mv_ch2", "C", 06, 0,  0,	  "G", "",	 "mv_par02", "",				"",			  "",			    "",   "",   "",			   "",			  "",			    "",   "",   "",			      "",			     "",			       "",   "",   "",			        "",			       "",				   "",   "",   "",		"",		"",		"",	"", ""})
	AADD(_aRegs,{cPerg, "03", "Nivel                        ?", "",    "",	  "mv_ch3", "N", 01, 0,  0,	  "C", "",	 "mv_par03", "Ano",		   "",			  "",			    "",   "",   "Mes/Ano",    "",			  "",			    "",   "",   "Mes/Ano/Grupo", "",			     "",			       "",   "",   "Mes/Ano/Grp/Sbg", "",			    	 "",					"",   "",   "Grupo", "",		"",		"",	"", ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If !DbSeek (cPerg + _aRegs [_i, 2])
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
   
   restarea(_aArea)

Return