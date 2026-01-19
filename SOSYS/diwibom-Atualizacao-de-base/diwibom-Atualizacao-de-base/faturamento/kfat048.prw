#include 'rwmake.ch'
#include 'topconn.ch'

// 	Programa		KFAT048
//	Autor 			ALEXANDRE DALPIAZ
//	Data 			14/07/03
//	Descricao  		Relatorio de Descontos Promocionais

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
User function KFAT048()
///////////////////////

cString	 := "SD2"
cDesc1	 := "Este programa tem como objetivo, emitir relatorio com"
cDesc2	 := "os descontos concedidos em notas fiscais emitidas."
cDesc3	 := ""
tamanho	 := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KFAT048"
aLinha   := { }
nLastKey := 0

cPerg	 := "KFT036"
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Da Emissao                            ³
//³ mv_par02              Ate Emissao                           ³
//³ mv_par03              Do Cliente                            ³
//³ mv_par04              Ate Cliente                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Descontos Concedidos"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel	:= nomeprog
aOrd	:= {"Cliente+Emissao","Nota Fiscal"}

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.t.,aOrd,.t.,tamanho)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Processa({|| GeraArq() })

RptStatus({|| RptDetail() })

Return NIL

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function GeraArq()
/////////////////////////

cQuery := "SELECT DISTINCT D2.D2_SERIE, D2.D2_DOC, D2.D2_EMISSAO, D2.D2_TOTAL, D2.D2_CLIENTE, "
cQuery += " D2.D2_LOJA, D2.D2_DESIND, D2.D2_DESPRM, D2.D2_DESCLI, C5.C5_PARTBKB, "
cQuery += " C5.C5_PARTBDT, D2.D2_ITEM, D2.D2_COD "
cQuery += " FROM " + RetSqlName("SC5") + " C5, " 
cQuery +=          + RetSqlName("SD2") + " D2  "
cQuery += " WHERE D2.D2_PEDIDO = C5.C5_NUM"
cQuery += "   AND D2.D_E_L_E_T_ <> '*'"
cQuery += "   AND C5.D_E_L_E_T_ <> '*'"
cQuery += "   AND C5.C5_FILIAL = '" + xFilial("SC5") + "'"
cQuery += "   AND D2.D2_FILIAL = '" + xFilial("SD2") + "'"
cQuery += "   AND D2.D2_CLIENTE BETWEEN '" + mv_par03       + "' AND '" + mv_par04 + "'"
cQuery += "   AND D2.D2_EMISSAO BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) +"'"
cQuery += "   AND D2.D2_DESCLI + D2.D2_DESIND + D2.D2_DESPRM > 0"
cQuery += "   AND NOT EXISTS "
cQuery += " (SELECT * FROM " + RetSqlName("SD1") + " D1 "
cQuery += " WHERE D1.D_E_L_E_T_<> '*'"
cQuery += "   AND D2.D2_DOC   = D1.D1_NFORI"
cQuery += "   AND D2.D2_SERIE = D1.D1_SERIORI"
cQuery += "   AND D2.D2_ITEM  = D1.D1_ITEMORI)"           
If ( aReturn[8] == 1 )
	cQuery += " ORDER BY D2.D2_CLIENTE, D2.D2_LOJA, D2.D2_EMISSAO, D2.D2_DOC, D2.D2_ITEM"
Elseif ( aReturn[8] == 2 )
	cQuery += " ORDER BY D2.D2_DOC"
EndIf

cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"QUERY",.f.,.f.)
TcSetField("QUERY","D2_EMISSAO","D")

Return NIL

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function RptDetail()
///////////////////////////

cbcont := 0
cbtxt  := space(10)

cabec1 := "      Nota  Emissao   Desconto     Descontos Promocionais      Total Desc      Total  Nr  Codigo"
cabec2 := "                       Cliente      Kibon         Distrib     Promocional     Nt Fis  It  Produto"
//          1  		  2			3			 4			  5			6			 7			  8			9			 0			  1			2			 3			  4			5
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
li	   := 155 
m_pag  := 1

dbselectarea("SA1")
dbsetorder(1)

dbselectarea("QUERY")

SetRegua(LastRec())

qCliente := ""
qNFAnt   := ""

xTotCli  := 0
xTotDesc := 0
xTotkibo := 0

yTotCli  := 0
yTotDesc := 0
yTotkibo := 0

Do While !eof()
	IncRegua()
	
	If li>=60
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	Endif
	
   
   _cSerNot := query -> d2_serie        
   _cNumNot := query -> d2_doc
   
   dbselectarea("SZD")
   dbsetorder(3)
   if dbseek(xFilial("SZD") + _cSerNot + _cNumNot )
   
      _cCodigo := szd -> zd_codigo
      
      dbselectarea("SZB")
      dbsetorder(1)
      if dbseek(xFilial("SZB") + _cCodigo )
         
         if szb -> zb_motind < "006"
            dbselectarea("QUERY")
            dbskip()
            loop
         endif
      endif      

   endif

	DbSelectArea("QUERY")

	If ( aReturn[8] == 1 )
		If ( qCliente <> D2_CLIENTE+D2_LOJA )
			dbselectarea("SA1")
			If dbseek(xFilial("SA1")+QUERY->D2_CLIENTE+QUERY->D2_LOJA)
				xNm := SA1->A1_NOME
			Else
				xNm := "Cliente Nao Localizado"
			Endif                  
			
			dbselectarea("QUERY")
			@ ++li,000 psay "Cliente: " + QUERY->D2_CLIENTE + " / " + QUERY->D2_LOJA + " - " + alltrim(xNm)
			++li
			qCliente := QUERY->D2_CLIENTE + QUERY->D2_LOJA
			
		Endif
		
		xDKi := QUERY->D2_DESPRM * QUERY->C5_PARTBKB / 100
		xDDt := QUERY->D2_DESPRM - xDKi
		
		@ li,000 psay QUERY->D2_Serie + "-" + QUERY->D2_Doc + ' ' + dtoc (QUERY->D2_Emissao) + ' ' + ;
		tran(QUERY->D2_DESCLI	,	"@E 999,999.99") + ' ' + ;
		tran(xDKi				,	"@E 999,999.99") + ' ' + ;
		tran(QUERY->C5_PARTBKB	, 	"999") + '% ' + ;
		tran(xDDt				,	"@E 999,999.99") + ' ' + ;
		tran(QUERY->C5_PARTBDT	, 	"999") + '% ' + ;
		tran(QUERY->D2_DESPRM	,	"@E 999,999.99") + ' ' + ;
		tran(QUERY->D2_DESPRM + QUERY->D2_DESCLI, "@E 999,999.99") + '  ' + ;
		QUERY->D2_ITEM + '  ' + ;
		QUERY->D2_COD
		++li
		
		xTotCli  += QUERY->D2_DESCLI
		xTotDesc += QUERY->D2_DESCLI + QUERY->D2_DESPRM
		xTotkibo += xDKi
		
		yTotCli  += QUERY->D2_DESCLI
		yTotDesc += QUERY->D2_DESCLI + QUERY->D2_DESPRM
		yTotkibo += xDKi
		
		DbSkip()
		
	Else
		
		DbSelectArea("QUERY")
		
		xDKi := QUERY->D2_DESPRM * QUERY->C5_PARTBKB / 100
		xDDt := QUERY->D2_DESPRM - xDKi
		
		yTotCli  += QUERY->D2_DESCLI
		yTotDesc += QUERY->D2_DESCLI + QUERY->D2_DESPRM
		yTotkibo += xDKi
		
		_cSerieDoc := QUERY->D2_Serie + "-" + QUERY->D2_doc
		_dEmissao  := QUERY->D2_Emissao
		
		DbSkip()
		
		If ( qNFAnt <> QUERY->D2_doc )
			
			@ li,000 psay  _cSerieDoc + ' ' + dtoc(_dEmissao) + ' ' +;
			tran(yTotCli			, "@E 999,999.99") + ' ' +;
			tran(yTotKibo           , "@E 999,999.99") + ' ' +;
			tran(yTotDesc-yTotKibo	, "@E 999,999.99") + ' ' +;
			tran(yTotDesc           , "@E 999,999.99") + ' ' +;
			tran(yTotDesc+yTotCli   , "@E 999,999.99")
			
			++li
			
			yTotCli  := 0
			yTotDesc := 0
			yTotkibo := 0
			
		Endif
		
		qNFAnt   := QUERY->D2_Doc
		
		xTotCli  += QUERY->D2_DESCLI
		xTotDesc += QUERY->D2_DESCLI + QUERY->D2_DESPRM
		xTotkibo += xDKi
		
	Endif
	
	//Sub-total / Ordem = Cliente+loja
	If ( aReturn[8] == 1 )
	
		If ( qCliente <> D2_CLIENTE+D2_LOJA )
	
			@ li,010 psay "Sub-Total " + ;
			tran(yTotCli			, "@E 999,999.99") + ' ' +;
			tran(yTotKibo			, "@E 999,999.99") + '      ' +;
			tran(yTotDesc-yTotKibo 	, "@E 999,999.99") + '      ' +;
			tran(yTotDesc			, "@E 999,999.99")
			
			yTotCli  := 0
			yTotDesc := 0
			yTotkibo := 0
			
			++li
	
		Endif
	
	Endif
	
EndDo

// Total geral
@ ++li,014 psay "Total " + ;
tran(xTotCli			, "@E 999,999.99") + ' ' +;
tran(xTotKibo			, "@E 999,999.99") + '      ' +;
tran(xTotDesc-xTotKibo 	, "@E 999,999.99") + '      ' +;
tran(xTotDesc			, "@E 999,999.99")

roda(cbcont,cbtxt,tamanho)

If ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

dbselectarea("QUERY")
dbclosearea("QUERY")

Return NIL

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function ValidPerg()
///////////////////////////
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Data inicio        ?","Data inicio        ?","Data inicio        ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data final         ?","Data final         ?","Data final         ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Cliente de         ?","Cliente de         ?","Cliente de         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"04","Cliente ate        ?","Cliente ate        ?","Cliente ate        ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
//AADD(aRegs,{cPerg,"05","Tipo de desconto   ?","Tipo de desconto   ?","Tipo de desconto   ?","mv_ch5","N",01,0,0,"C","","mv_par05","Indenizacoes","","","","","Cliente","","","","","Promocionais","","","","","Cliente+Promoc","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	RecLock("SX1",!DbSeek(cPerg+aRegs[i,2]))
	For j:=1 to FCount()
		If j<=Len(aRegs[i]) .and. !(left(FieldName(j),6) $ 'X1_CNT/X1_DEF')
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
Next
DbSelectArea(cAlias)
Return
