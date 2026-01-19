#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16005  ³ Autor ³ Evandro Mugnol        ³ Data ³ 29.09.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Titulos Vencidos p/ Vendedor                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom Ltda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function kd16005()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CbTxt    := ""
CbCont   := ""
wnrel    := ""
nOrdem   := ""
tamanho  := "M"
limite   := 132
titulo   := "Titulos Vencidos p/ Vendedor"
cDesc1   := "Este programa ira emitir a relacao de titulos vencidos do contas a receber"
cDesc2   := "por vendedor."
cDesc3   := ""
cString  := "SE1"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KD16005"
aLinha   := { }
nLastKey := 0
cPerg    := Padr("KD1605",Len(SX1->X1_GRUPO))

ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do cliente                            ³
//³ mv_par02              Ate o cliente                         ³
//³ mv_par03              Da loja                               ³
//³ mv_par04              Ate a loja                            ³
//³ mv_par05              Do vendedor                           ³
//³ mv_par06              Ate o vendedor                        ³
//³ mv_par07              Do vencimento                         ³
//³ mv_par08              Ate o vencimento                      ³
//³ mv_par09              Do tipo                               ³
//³ mv_par10              Ate o tipo                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCancel := "***** CANCELADO PELO OPERADOR *****"
wnrel   := nomeprog
wnrel   := SetPrint(cString,wnrel,cperg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,"",,,,.T.)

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao RptDetail                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function RptDetail
cbcont := 0
m_pag  := 1
li     := 80
cbtxt  := space(10)

cabec1 :="C L I E N T E                                      NUMERO    TP       DATA       DATA          VALOR   DIAS  JUROS  VALOR      TOTAL"
cabec2 :="                                                   TITULO          EMISSAO     VENCTO         TITULO ATRASO AO DIA  JUROS  A RECEBER"

cQuery := "SELECT E1.E1_VEND1,E1.E1_CLIENTE,E1.E1_LOJA,E1.E1_NUM,"
cQuery := cQuery + "E1.E1_PARCELA,E1.E1_TIPO,E1.E1_EMISSAO,E1.E1_VENCREA,"
cQuery := cQuery + "E1.E1_SALDO,E1.E1_VALJUR,A1.A1_NOME,A3.A3_NOME"
cQuery := cQuery + " FROM " + RetSqlName("SE1") + " E1 (NOLOCK), "
cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK) "
cQuery := cQuery + " WHERE E1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND A3.D_E_L_E_T_ <> '*' "
cQuery := cQuery + " AND E1.E1_FILIAL='"+xFilial("SE1")+"'"
cQuery := cQuery + " AND A1.A1_FILIAL='"+xFilial("SA1")+"'"
cQuery := cQuery + " AND A3.A3_FILIAL='"+xFilial("SA3")+"'"
cQuery := cQuery + " AND E1.E1_CLIENTE=A1.A1_COD AND E1.E1_LOJA=A1.A1_LOJA"
cQuery := cQuery + " AND E1.E1_VEND1=A3.A3_COD AND E1.E1_SALDO>0"
cQuery := cQuery + " AND E1.E1_CLIENTE>='"+mv_par01+"'"
cQuery := cQuery + " AND E1.E1_CLIENTE<='"+mv_par02+"'"
cQuery := cQuery + " AND E1.E1_LOJA>='"+mv_par03+"'"
cQuery := cQuery + " AND E1.E1_LOJA<='"+mv_par04+"'"
cQuery := cQuery + " AND E1.E1_VEND1>='"+mv_par05+"'"
cQuery := cQuery + " AND E1.E1_VEND1<='"+mv_par06+"'"
cQuery := cQuery + " AND E1.E1_VENCREA>='"+dtos(mv_par07)+"'"
cQuery := cQuery + " AND E1.E1_VENCREA<='"+dtos(mv_par08)+"'"
cQuery := cQuery + " AND E1.E1_TIPO>='"+mv_par09+"'"
cQuery := cQuery + " AND E1.E1_TIPO<='"+mv_par10+"'"
If mv_par11 == 1
	cQuery := cQuery + " AND E1.E1_VENCTO = E1.E1_EMISSAO"
ElseIf mv_par11 == 2
	cQuery := cQuery + " AND E1.E1_VENCTO <> E1.E1_EMISSAO"
EndIf

cQuery := cQuery + " ORDER BY E1.E1_VEND1,E1.E1_CLIENTE,E1.E1_LOJA,E1.E1_VENCREA,"
cQuery := cQuery + " E1.E1_TIPO,E1.E1_NUM"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TMP"
TCSETFIELD("TMP","E1_EMISSAO","D")
TCSETFIELD("TMP","E1_VENCREA","D")       


// cria arquivo de trabalho
aCampos := {}
	
AADD(aCampos,{"E1_VEND1"    ,"C",06,0}) 
AADD(aCampos,{"E1_CLIENTE"  ,"C",06,0}) 
AADD(aCampos,{"E1_LOJA"     ,"C",02,0}) 
AADD(aCampos,{"E1_NUM"      ,"C",06,0}) 
AADD(aCampos,{"E1_PARCELA"  ,"C",01,0}) 
AADD(aCampos,{"E1_TIPO"     ,"C",02,0}) 
AADD(aCampos,{"E1_EMISSAO"  ,"D",08,0}) 
AADD(aCampos,{"E1_VENCREA"  ,"D",08,0}) 
AADD(aCampos,{"E1_SALDO"    ,"N",12,2}) 
AADD(aCampos,{"E1_VALJUR"   ,"N",12,2}) 
AADD(aCampos,{"A1_NOME"     ,"C",40,0}) 
AADD(aCampos,{"A3_NOME"     ,"C",40,0}) 


cAlias  := "TRB1"
cArqTRB := CriaTrab(aCampos,.T.)
	
dbUseArea(.T.,,cArqTRB,cAlias,.F.)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRB1",cArqTrb,"E1_VEND1+DTOS(E1_VENCREA)")

dbselectarea("TMP")
dbgotop()
do while ! eof ()
   reclock("TRB1", .t. )
   e1_vend1   := tmp -> e1_vend1  
   e1_cliente := tmp -> e1_cliente
   e1_loja    := tmp -> e1_loja   
   e1_num     := tmp -> e1_num
   e1_parcela := tmp -> e1_parcela
   e1_tipo    := tmp -> e1_tipo
   e1_emissao := tmp -> e1_emissao
   e1_vencrea := tmp -> e1_vencrea
   e1_saldo   := tmp -> e1_saldo
   e1_valjur  := tmp -> e1_valjur
   a1_nome    := tmp -> a1_nome
   a3_nome    := tmp -> a3_nome
   msunlock()            
   dbselectarea("TMP")
   dbskip()
enddo



_xGerTit := 0
_xGerVal := 0
_xGerJur := 0
_xGerRec := 0
cCliente:="-"
SetRegua(TRB1->(LastRec()))
TRB1->(dbgotop())
Do While !TRB1->(Eof())
	   titulo:="Titulos Vencidos - Vend: "+Alltrim(TRB1->E1_VEND1)+"-"+AllTrim(TRB1->A3_NOME)+" - Entre "+Dtoc(mv_par07)+" e "+Dtoc(mv_par08)
 	   cVend :=TRB1->E1_VEND1
	_xTotTit := 0
	_xTotVal := 0
	_xTotJur := 0
	_xTotRec := 0
	//
	_xt1     := _xt2 := _xt3 := _xt4 := 0
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,if(aReturn[4]==1,15,18))
	Do While TRB1->E1_VEND1 == cVend .and. !TRB1->(Eof()) 
	
   	_cAnoMes :=  strzero(year(trb1->e1_vencrea),4) + strzero(month(trb1->e1_vencrea),2) 
      if Prow() >= 58	
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,if(aReturn[4]==1,15,18))
      endif
         
		Do While TRB1->E1_VEND1 == cVend .And. _cAnoMes == strzero(year(trb1->e1_vencrea),4)+strzero(month(trb1->e1_vencrea),2) .And. !TRB1->(Eof()) .And. Prow()<=58
         if Prow() >= 58	
	   	   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,if(aReturn[4]==1,15,18))
		   endif   
			IncRegua()
			If TRB1->E1_CLIENTE + TRB1->E1_LOJA # cCliente
				@ prow()+2, 000 PSAY TRB1->E1_CLIENTE+"/"+TRB1->E1_LOJA+"-"+TRB1->A1_NOME
				cCliente:=TRB1->E1_CLIENTE + TRB1->E1_LOJA
			Else
				@ prow()+2, 000 psay ""
			Endif
			@ prow(), 051 PSAY TRB1->E1_NUM
			@ prow(), 058 PSAY TRB1->E1_PARCELA
			@ prow(), 061 PSAY TRB1->E1_TIPO
			@ prow(), 066 PSAY TRB1->E1_EMISSAO
			@ prow(), 077 PSAY TRB1->E1_VENCREA
			@ prow(), 086 PSAY TRB1->E1_SALDO Picture "@E 999,999,999.99"
			@ prow(), 103 PSAY dDataBase-TRB1->E1_VENCREA picture "9999"
			@ prow(), 108 PSAY TRB1->E1_VALJUR Picture "@E 999.99"
			
			If dDataBase-TRB1->E1_VENCREA > 0
				_nJuros := (dDataBase-TRB1->E1_VENCREA) * TRB1->E1_VALJUR
			Else
				_nJuros := 0
			Endif
			
			@ prow(), 115 PSAY _nJuros Picture "@E 999.99"
			@ prow(), 122 PSAY TRB1->E1_SALDO + _nJuros Picture "@E 999,999.99"
			_xTotTit := _xTotTit + 1
			_xTotVal := _xTotVal + TRB1->E1_SALDO
			_xTotJur := _xTotJur + _nJuros
			_xTotRec := _xTotRec + (TRB1->E1_SALDO + _nJuros)
			_xGerTit := _xGerTit + 1
			_xGerVal := _xGerVal + TRB1->E1_SALDO
			_xGerJur := _xGerJur + _nJuros
			_xGerRec := _xGerRec + (TRB1->E1_SALDO + _nJuros)
			//
			_xt1     := _xt1 + 1
			_xt2     := _xt2 + TRB1->E1_SALDO
			_xt3     := _xt3 + _nJuros
			_xt4     := _xt4 + (TRB1->E1_SALDO + _nJuros)			
         //			
    	   TRB1->(DbSkip())
		Enddo                   

		@ prow()+1, 051 PSAY "______"
		@ prow(), 086 PSAY "______________"
		@ prow(), 115 PSAY "______"
		@ prow(), 122 PSAY "__________"
		@ prow()+1, 000 PSAY "T O T A L    MES/ANO " +substr(_cAnoMes,5,2) + "/" + substr(_cAnoMes,1,4)        
		@ prow(), 051 PSAY _xt1     Picture "@E 999999"
		@ prow(), 086 PSAY _xt2     Picture "@E 999,999,999.99"
		@ prow(), 112 PSAY _xt3     Picture "@E 99,999.99"
		@ prow(), 122 PSAY _xt4     Picture "@E 999,999.99"

      _xt1:=_xt2:=_xt3:=_xt4:=0
      		
	Enddo

   @ prow()+1, 051 PSAY "______"
 	@ prow(), 086 PSAY "______________"
	@ prow(), 115 PSAY "______"
	@ prow(), 122 PSAY "__________"
	@ prow()+1, 000 PSAY "T O T A L    V E N D E D O R    ==> "
	@ prow(), 051 PSAY _xTotTit Picture "@E 999999"
	@ prow(), 086 PSAY _xTotVal Picture "@E 999,999,999.99"
	@ prow(), 112 PSAY _xTotJur Picture "@E 99,999.99"
	@ prow(), 122 PSAY _xTotRec Picture "@E 999,999.99"

Enddo

@ prow()+2, 000 PSAY "T O T A L    G  E  R  A  L      ==> "
@ prow(), 051 PSAY _xGerTit Picture "@E 999999"
@ prow(), 086 PSAY _xGerVal Picture "@E 999,999,999.99"
@ prow(), 112 PSAY _xGerJur Picture "@E 99,999.99"
@ prow(), 122 PSAY _xGerRec Picture "@E 999,999.99"

If cCliente # "-"
	roda(cbcont,cbtxt,tamanho)
Endif

Set Device To Screen

TRB1->(DbCloseArea())
If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()


Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*************************
static Function ValidPerg
*************************

cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

AADD(aRegs,{cPerg,"01","Do Cliente         ?","Do Cliente         ?","Do Cliente         ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02","Ate Cliente        ?","Ate Cliente        ?","Ate Cliente        ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"03","Da Loja            ?","Da Loja            ?","Da Loja            ?","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Ate Loja           ?","Ate Loja           ?","Ate Loja           ?","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Do Vendedor        ?","Do Vendedor        ?","Do Vendedor        ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06","Ate Vendedor       ?","Ate Vendedor       ?","Ate Vendedor       ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07","Do Vencimento      ?","Do Vencimento      ?","Do Vencimento      ?","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ate Vencimento     ?","Ate Vencimento     ?","Ate Vencimento     ?","mv_ch8","D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Do Tipo            ?","Do Tipo            ?","Do Tipo            ?","mv_ch9","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","05",""})
AADD(aRegs,{cPerg,"10","Ate Tipo           ?","Ate Tipo           ?","Ate Tipo           ?","mv_cha","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","05",""})
AADD(aRegs,{cPerg,"11","Condicao de pagto  ?","Condicao de pagto  ?","Condicao de pagto  ?","mv_chb","N",01,0,0,"C","","mv_par03","A Vista","","","","","A Prazo","","","","","Todas","","","","","","","","","","","","","","05",""})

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