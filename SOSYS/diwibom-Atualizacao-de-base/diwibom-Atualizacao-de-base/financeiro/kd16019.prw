#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16019  ³ Autor ³ Silvio Cazela         ³ Data ³09/11/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Indenizacoes Pagas                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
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
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
user function kd16019()
///////////////////////

cPerg := Padr("KD1619",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

cString	:= "SZ5"
cDesc1	:= "Este programa tem como objetivo, demonstrar as"
cDesc2   := "indenizacoes pagas."
cDesc3   := ""
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KD16019"
wnrel	   := nomeprog
aLinha   := { }
nLastKey := 0
titulo   := "Relatorio de Indenizacoes Pagas"
cCancel  := "***** CANCELADO PELO OPERADOR *****"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Da Data                               ³
//³ mv_par02              Ate Data                              ³
//³ mv_par03              Seleciona analitico/sintetico         ³
//³ mv_par04              Valor litro                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|| RptDetail() })

Return NIL

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
static Function RptDetail
/////////////////////////

cbcont:=0
cbtxt:= space(10)

If mv_par03==1
	cabec1:="Data.... Data.Ind. Doc... Tp Produto........................................... Qtd... Valor..... Litros...."
Else
	cabec1:="                                                                                Qtd... Valor..... Litros...."
Endif
cabec2    :=""
//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789

li:=155 //80
m_pag:=1


//Preparando os Arquivos
//************************

dbselectarea("SA1")
dbsetorder(1)
dbselectarea("SZD")
dbsetorder(1)
DbGoTop()

cQuery := "SELECT ZD.ZD_CLIENTE,ZD.ZD_LOJA,ZD.ZD_DATA,ZD.ZD_DTPGIND,ZD.ZD_NUMNF,"
cQuery := cQuery + " D2.D2_COD,D2.D2_DESCRI,D2.D2_QUANT,D2.D2_TOTAL,A1.A1_VEND,D2.D2_DESIND "
cQuery := cQuery + " FROM " + RetSqlName("SZD") + " ZD, " + RetSqlName("SA1") + " A1, " + RetSqlName("SD2") + " D2"
cQuery := cQuery + " WHERE A1.A1_FILIAL = '" + xfilial("SA1") + "' "
cQuery := cQuery + " AND ZD.ZD_FILIAL = '" + xfilial("SZD") + "' "
cQuery := cQuery + " AND D2.D2_FILIAL = '" + xfilial("SD2") + "' "
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND ZD.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND D2.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND A1.A1_COD  = ZD.ZD_CLIENTE"
cQuery := cQuery + " AND A1.A1_LOJA = ZD.ZD_LOJA"
cQuery := cQuery + " AND ZD.ZD_NUMNF <> ''"
cQuery := cQuery + " AND ZD.ZD_NUMNF = D2.D2_DOC "
cQuery := cQuery + " AND ZD_DTPGIND BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'"
cQuery := cQuery + " ORDER BY A1_VEND,ZD_CLIENTE,ZD_LOJA,ZD_DTPGIND+ZD_NUMNF"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TMP"

TcSetField("TMP","ZD_DATA"   ,"D")
TcSetField("TMP","ZD_DTPGIND","D")

SetRegua(LastRec())

xChave:= ""
nCnt  := 0
qtot  := 0
vtot  := 0
qtotg := 0
vtotg := 0
vtotl := 0
vtotlg:= 0

xQuebra := Space(6)
aTotVen := {0,0,0}

While ( !eof() )
	
	DbSelectArea("TMP")
	
	IncRegua()
	
	If li>=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
	If A1_VEND <> xQuebra
		li := li + 1
		@ li,000 psay "Vendedor: "+A1_VEND+"/"+Posicione("SA3",1,xFilial("SA3")+A1_VEND,"A3_NOME")
		xQuebra := A1_VEND
		li := li + 1
	EndIf
	
	If xChave<>ZD_Cliente+ZD_Loja
		dbselectarea("SA1")
		dbseek(xFilial("SA1")+TMP->ZD_CLIENTE+TMP->ZD_LOJA)
		dbselectarea("TMP")
		@ li,000 psay "Cliente: "+ZD_Cliente+"/"+ZD_Loja+"-"+SA1->A1_NOME
		If mv_par03==1
			li := li + 1
		Endif
		xChave:=ZD_Cliente+ZD_Loja
	EndIf
	
	If mv_par03==1
		@ li,000 psay ZD_DATA
		@ li,009 psay ZD_DTPGIND
		@ li,019 psay ZD_NUMNF
		@ li,029 psay alltrim(D2_PRODUTO)+"-"+alltrim(D2_DESCRI)
		@ li,076 psay D2_QUANT  Picture "@E 99,999"
		@ li,083 psay D2_DESIND Picture "@E 999,999.99"
		@ li,094 psay D2_DESIND/mv_par04 Picture "@E 999,999.99"
		li 	:= li + 1
	EndIf
	
	nCnt 	:= nCnt  + 1
	qtot 	:= qtot  + D2_QUANT
	vtot 	:= vtot  + D2_DESIND
	vtotl := vtotl + D2_DESIND/mv_par04
	aTotVen[1] := aTotVen[1] + D2_QUANT
	aTotVen[2] := aTotVen[2] + D2_DESIND
	aTotVen[3] := aTotVen[3] + D2_DESIND/mv_par04
	dbskip()
	
	If xChave<>ZD_CLIENTE+ZD_LOJA
		If mv_par03==1
			@ li,000 psay "Total do Cliente"
		Endif
		@ li,076 psay qtot Picture "@E 99,999"
		@ li,083 psay vtot Picture "@E 999,999.99"
		@ li,094 psay vtotl Picture "@E 999,999.99"
		If	mv_par03==1
			li := li + 1
		Endif
		li := li + 1
		qtotg	:= qtotg + qtot
		vtotg := vtotg + vtot
		vtotlg:= vtotlg+ vtotl
		qtot 	:= 0
		vtot	:= 0
		vtotl := 0
	Endif
	
	If A1_VEND <> xQuebra
		@ li,000 psay "Total do Vendedor"
		@ li,076 psay aTotVen[1] Picture "@E 99,999"
		@ li,083 psay aTotVen[2] Picture "@E 999,999.99"
		@ li,094 psay aTotVen[3] Picture "@E 999,999.99"
		li := li + 1
		aTotVen := {0,0,0}
	Endif
End

li:=li+1
@ li,000 psay "Total Geral"
@ li,076 psay qtotg Picture "@E 99,999"
@ li,083 psay vtotg Picture "@E 999,999.99"
@ li,094 psay vtotlg Picture "@E 999,999.99"
li:=li+1

If ( Li != 80 )
	roda(cbcont,cbtxt,tamanho)
EndIf

DbSelectArea("TMP")
DbCloseArea()

If ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return NIL


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
static Function _ValidPerg()
/////////////////////////
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Data  de           ?","Data  de           ?","Data  de           ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate           ?","Data ate           ?","Data ate           ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Selecione          ?","Selecione          ?","Selecione          ?","mv_ch3","N",01,0,0,"C","","mv_par03","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Valor litro        ?","Valor litro        ?","Valor litro        ?","mv_ch4","N",12,2,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

