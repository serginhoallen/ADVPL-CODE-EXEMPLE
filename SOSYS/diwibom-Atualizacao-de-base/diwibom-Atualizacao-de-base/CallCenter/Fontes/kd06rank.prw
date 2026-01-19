#include 'rwmake.ch'
#include 'topconn.ch'

//	Programa		KD06RANK
//	Autor			ALEXANDRE DALPIAZ
//	Data 			14/07/03
//	Descricao	Relatorio de Ranking de clientes por periodo

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
User Function KD06RANK()

cPerg := Padr("KD06RK",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

Li         := 66
cString    := "SA1"
cDesc1     := "Este programa tem como objetivo, demonstrar as compras dos"
cDesc2     := "clientes por ordem de ranking."
cDesc3     := "Especifico Kibon."
tamanho    := "MG"
aReturn    := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog   := "KD06RANK"
wnrel      := nomeprog
aLinha     := { }
nLastKey   := 0
cCancel    := "*** CANCELADO PELO OPERADOR ***"
lAbortprin := .F.
_cGrupo    := iif(mv_par12==1,'IMPULSE',iif(mv_par12==2,'TAKE HOME',iif(mv_par12==3,'SCOOPING',iif(mv_par12==4,'SECA',iif(mv_par12==5,"TAZZA D'ORO","CARTE DOR"))))) 
 //_cGrupo    := iif(mv_par12==1,'IMPULSE',iif(mv_par12==2,'TAKE HOME',iif(mv_par12==3,'SCOOPING',iif(mv_par12==4,'SECA',iif(mv_par12==5,"TAZZA D'ORO"))))) 
//_cGrupo    := iif(mv_par12==1,'IMPULSE',iif(mv_par12==2,'TAKE HOME',iif(mv_par12==3,'SCOOPING',iif(mv_par12==4,'SECA',iif(mv_par12==5,'TAZZA D ORO',iif(mv_par12==6,'CARTE DOR'))))))
_cGrupos   := ''
_cGrupos   := _cGrupos + iif(mv_par12 == 1, 'Impulse',"")
_cGrupos   := _cGrupos + iif(mv_par13 == 1, iif(len(_cGrupos)<>0,", ","") + 'Take Home',"")
_cGrupos   := _cGrupos + iif(mv_par14 == 1, iif(len(_cGrupos)<>0,", ","") + 'Scooping',"")
_cGrupos   := _cGrupos + iif(mv_par15 == 1, iif(len(_cGrupos)<>0,", ","") + 'Seca',"")
_cGrupos   := _cGrupos + iif(mv_par16 == 1, iif(len(_cGrupos)<>0,", ","") + "Tazza d'oro","")
_cGrupos   := _cGrupos + iif(mv_par17 == 1, iif(len(_cGrupos)<>0,", ","") + 'Carte Dor',"")

titulo     :="Ranking de Clientes: Grupos - " + _cGrupos

cabec1     := "Periodo: " + right(mv_par01,2)+'/'+left(mv_par01,4) + "  a  " + right(mv_par02,2)+'/'+left(mv_par02,4) + space(59) + "| P: " + right(mv_par03,2)+'/'+left(mv_par03,4) + " a " + right(mv_par04,2)+'/'+left(mv_par04,4) + " | P: " + right(mv_par05,2)+'/'+left(mv_par05,4) + " a " + right(mv_par06,2)+'/'+left(mv_par06,4)
cabec2     := "Cliente   Nome/Razao Social                   Rota Exc  Pot Canal Litros         Valor | Litros         Valor | Litros         Valor"
cbcont     := 0
_cTabTemp  := _cTabTemp2 := _cTabTemp3 := 0

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + '.##r')
SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

bBloco := {|lAbortPrin|_GeraInfo()}
MsAguarde(bBloco,"Aguarde","Montando arquivos de trabalho ...",.T.)

DbSelectArea("TMP1")
count to _nLastRec1
DbGoTop()

RptStatus({|lAbortPrint| RptDet_1() })

If ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

DbSelectArea("TMP1")
DbCloseArea()
//TcSqlExec('DROP TABLE ' + _cTabtemp )

DbSelectArea("TMP2")
DbCloseArea()
fErase(_cTabTemp2)

DbSelectArea("TMP3")
DbCloseArea()
fErase(_cTabTemp3)

Return .T.

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function RptDet_1()
//////////////////////////

SetRegua(_nLastRec1)

cbtxt  := space(10)
xCompr := IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM"))
li     := 80
m_pag  := 1
nReg   := 1

_xTotCli := 0
_xTotLit1 := 0
_xTotVal1 := 0
_xTotLit2 := 0
_xTotVal2 := 0
_xTotLit3 := 0
_xTotVal3 := 0
_lPvez := .t.

DbSelectArea('TMP1')
DbGoTop()

Do While !TMP1->(EOF()) .and. !lAbortPrint
	
	If prow()+1 > 58 .or. _lPvez
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,xCompr)
		_lPvez := .f.
	EndIf
	
	@ prow()+1,000 psay TMP1->A1_COD+"/"+TMP1->A1_LOJA + ' ' +;
	                    Substr(TMP1->A1_NOME,1,35) + ' ' + Alltrim(TMP1->A1_VEND) +' '+;
							  TMP1->A1_EXCLUSI + '  ' + /*TMP1->A1_POTENCI +*/ '    ' +;
							  TMP1->A1_CODCAN + '     '+ TRAN(TMP1->LITROS,"@E 99,999") + ' ' +;
							  TRAN(TMP1->VALOR,"@E 99,999,999.99") + ' |'
	_xTotCli++
	_xTotLit1 := _xTotLit1 + TMP1->LITROS
	_xTotVal1 := _xTotVal1 + TMP1->VALOR
	
	DbSelectArea('TMP2')
	DbSeek(TMP1->A1_COD+TMP1->A1_LOJA,.f.)
	If found()
		
		@ prow(),089 psay tran(TMP2->LITROS,"@E 99,999") + ' ' + tran(TMP2->VALOR,"@E 99,999,999.99") + ' |'
		
		_xTotLit2 := _xTotLit2 + TMP2->LITROS
		_xTotVal2 := _xTotVal2 + TMP2->VALOR
		
	Else
		
		@ prow(),110 pSay '|'
		
	EndIf
	
	DbSelectArea('TMP3')
	DbSeek(TMP1->A1_COD+TMP1->A1_LOJA,.f.)
	If found()
		
		@ prow(),112 psay tran(TMP3->LITROS,"@E 99,999") + ' ' + tran(TMP3->VALOR,"@E 99,999,999.99")
		
		_xTotLit3 := _xTotLit3 + TMP3->LITROS
		_xTotVal3 := _xTotVal3 + TMP3->VALOR
		
	EndIf
	
	DbSelectArea('TMP1')
	TMP1->(DbSkip())
	IncRegua()
	
EndDo

@ prow()+2,52 psay "T O T A L ==>"

@ prow(), 66 psay tran(_xTotLit1,"@E 9999999") + ' ' + tran(_xTotVal1,"@E 999,999,999.99") + ' | ' +;
tran(_xTotLit2,"@E 9999999") + ' ' + tran(_xTotVal2,"@E 999,999,999.99") + ' | ' +;
tran(_xTotLit3,"@E 9999999") + ' ' + tran(_xTotVal3,"@E 999,999,999.99")

@ prow()+2, 52 psay "Total de Clientes Compradores ==> " +tran(_xTotCli,"@E 9999999")


Return(.t.)

/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function _GeraInfo()
///////////////////////////

// ********************
// SELECIONA PERIODO 01
// ********************

_cGrupos := "("
_cGrupos := _cGrupos + iif(mv_par12 == 1, '0001','')
_cGrupos := _cGrupos + iif(mv_par13 == 1, iif(len(_cGrupos)<>1,',','') + '0002','')
_cGrupos := _cGrupos + iif(mv_par14 == 1, iif(len(_cGrupos)<>1,',','') + '0003','')
_cGrupos := _cGrupos + iif(mv_par15 == 1, iif(len(_cGrupos)<>1,',','') + '0004','')
_cGrupos := _cGrupos + iif(mv_par16 == 1, iif(len(_cGrupos)<>1,',','') + '0005','')
_cGrupos := _cGrupos + iif(mv_par17 == 1, iif(len(_cGrupos)<>1,',','') + '0006','')
_cGrupos := _cGrupos + iif(len(_cGrupos)<>1,")","'')")
_cTabTemp:= upper(CriaTrab(,.f.))

cQuery := ""
cQuery := "SELECT TOP "+alltrim(str(mv_par07,6))
cQuery += "       SA1.A1_COD, "
cQuery += "       SA1.A1_LOJA, "
cQuery += "       SA1.A1_VEND, "
cQuery += "       MAX(SA1.A1_NOME) A1_NOME, "
cQuery += "       MAX(SA1.A1_EXCLUSI) A1_EXCLUSI, "
//cQuery += "       MAX(SA1.A1_POTENCI) A1_POTENCI,"
cQuery += "       MAX(SA1.A1_DTCANC) A1_DTCANC, "
cQuery += "       MAX(SA1.A1_CODCAN) A1_CODCAN, "
cQuery += "       SUM(SZY.ZY_LITROS) AS LITROS, "
cQuery += "       SUM(SZY.ZY_VALOR) AS VALOR "
cQuery += "  INTO "+_cTabTemp
cQuery += "  FROM "+RetSqlName("SA1") + " SA1, "
cQuery += "       "+RetSqlName("SZY") + " SZY "
cQuery += " WHERE SA1.D_E_L_E_T_ = '' "
cQuery += "   AND SZY.D_E_L_E_T_ = '' "
If mv_par09 == 1
   cQuery += "   AND SA1.A1_DTCANC = ' ' "
ElseIf mv_par09 == 2
   cQuery += "   AND SA1.A1_DTCANC <> ' ' "
Endif
cQuery += "   AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery += "   AND SZY.ZY_FILIAL = '"+xFilial("SZY")+"' "
cQuery += "   AND SZY.ZY_CLI    = SA1.A1_COD "
cQuery += "   AND SZY.ZY_LOJA   = SA1.A1_LOJA "
cQuery += "   AND SA1.A1_CODCAN  BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' "
cQuery += "   AND SA1.A1_VEND   BETWEEN '"+mv_par18+"' AND '"+mv_par19+"' " 
cQuery += "   AND SA1.A1_COORDE   BETWEEN '"+mv_par20+"' AND '"+mv_par21+"' "
cQuery += "   AND SA1.A1_WTIPNEG  BETWEEN '"+mv_par22+"' AND '"+mv_par23+"' "
cQuery += "   AND SA1.A1_CANAL   BETWEEN '"+mv_par24+"' AND '"+mv_par25+"' "
cQuery += "   AND SZY.ZY_ANO+SZY.ZY_MES BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "   AND SZY.ZY_GRUPO IN " + _cGrupos
cQuery += " GROUP BY SA1.A1_COD, "
cQuery += "          SA1.A1_LOJA, "
cQuery += "          SA1.A1_VEND "
If mv_par08 == 1
cQuery += " ORDER BY LITROS DESC"
Else
cQuery += " ORDER BY VALOR DESC"
Endif
cQuery  := ChangeQuery(cQuery)

//MemoWrit("C:\QUERYA",cQuery)

_nRet := TcSqlExec(cQuery)

cQuery := ""
cQuery := "SELECT TOP "+alltrim(str(mv_par07,6))
cQuery += "       SA1.A1_COD, "
cQuery += "       SA1.A1_LOJA, "
cQuery += "       SA1.A1_VEND, "
cQuery += "       MAX(SA1.A1_NOME)    A1_NOME, "
cQuery += "       MAX(SA1.A1_EXCLUSI) A1_EXCLUSI, "
//cQuery += "       MAX(SA1.A1_POTENCI) A1_POTENCI, "
cQuery += "       MAX(SA1.A1_DTCANC)  A1_DTCANC, 
cQuery += "       MAX(SA1.A1_CODCAN)   A1_CODCAN, "
cQuery += "       SUM(SZY.ZY_LITROS)  AS LITROS, "
cQuery += "       SUM(SZY.ZY_VALOR)   AS VALOR "
cQuery += "  FROM "+RetSqlName("SA1")+" SA1, "
cQuery += "       "+RetSqlName("SZY")+" SZY "
cQuery += " WHERE SA1.D_E_L_E_T_ = '' "
cQuery += "   AND SZY.D_E_L_E_T_ = '' "
If mv_par09 == 1
   cQuery += "   AND SA1.A1_DTCANC  = ' ' "
ElseIf mv_par09 == 2
   cQuery += "   AND SA1.A1_DTCANC  <> ' ' "
Endif
cQuery += "   AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery += "   AND SZY.ZY_FILIAL = '"+xFilial("SZY")+"' "
cQuery += "   AND SZY.ZY_CLI    = SA1.A1_COD "
cQuery += "   AND SZY.ZY_LOJA   = SA1.A1_LOJA"
cQuery += "   AND SA1.A1_CODCAN  BETWEEN '"+mv_par10+"' AND '"+mv_par11+"' "
cQuery += "   AND SA1.A1_VEND   BETWEEN '"+mv_par18+"' AND '"+mv_par19+"' "  
cQuery += "   AND SA1.A1_COORDE   BETWEEN '"+mv_par20+"' AND '"+mv_par21+"' "
cQuery += "   AND SA1.A1_WTIPNEG  BETWEEN '"+mv_par22+"' AND '"+mv_par23+"' "
cQuery += "   AND SA1.A1_CANAL   BETWEEN '"+mv_par24+"' AND '"+mv_par25+"' "
cQuery += "   AND SZY.ZY_ANO+SZY.ZY_MES BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "   AND SZY.ZY_GRUPO IN " + _cGrupos
cQuery += " GROUP BY SA1.A1_COD, "
cQuery += "          SA1.A1_LOJA, "
cQuery += "       SA1.A1_VEND "
If mv_par08 == 1
   cQuery += " ORDER BY LITROS DESC"
Else
   cQuery += " ORDER BY VALOR DESC"
Endif
cQuery  := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP1",.f.,.t.)


// ********************
// SELECIONA PERIODO 02
// ********************
//If !Empty(mv_par03) .And. !Empty(mv_par04)
	cQuery := ""
	cQuery := "SELECT SA1.A1_COD, "
	cQuery += "       SA1.A1_LOJA, "
	cQuery += "       SUM(SZY.ZY_LITROS) AS LITROS, "
	cQuery += "       SUM(SZY.ZY_VALOR) AS VALOR "
	cQuery += "  FROM "+_cTabTemp+" SA1, "
	cQuery += "       "+RetSqlName("SZY")+" SZY "
	cQuery += " WHERE SZY.D_E_L_E_T_ = '' "
	cQuery += "   AND SZY.ZY_FILIAL  = '"+xFilial("SZY")+"' "
	cQuery += "   AND SZY.ZY_CLI     = SA1.A1_COD "
	cQuery += "   AND SZY.ZY_LOJA    = SA1.A1_LOJA "
	cQuery += "   AND SZY.ZY_ANO + SZY.ZY_MES BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
	cQuery += "   AND SZY.ZY_GRUPO IN " + _cGrupos
	cQuery += " GROUP BY A1_COD, A1_LOJA "
	cQuery  := ChangeQuery(cQuery)
	DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.f.,.t.)
	_cTabTemp2 := CriaTrab(,.f.)
	copy to &_cTabTemp2
	DbCloseArea()
	DbUseArea(.t.,,_cTabTemp2,"TMP2",.f.,.t.)
	IndRegua("TMP2",CriaTrab(,.f.),'A1_COD+A1_LOJA',,,"Indexando Segundo Periodo ..." )
//EndIf


// ********************
// SELECIONA PERIODO 03
// ********************
//If !Empty(mv_par05) .And. !Empty(mv_par06)
	cQuery := "" 
	cQuery := "SELECT SA1.A1_COD, "
	cQuery += "       SA1.A1_LOJA, "
	cQuery += "       SUM(ZY_LITROS) AS LITROS, "
	cQuery += "       SUM(ZY_VALOR) AS VALOR "
	cQuery += "  FROM "+_cTabTemp+" SA1, "
	cQuery += "       "+RetSqlName("SZY")+" SZY "
	cQuery += " WHERE SZY.D_E_L_E_T_ = '' "
	cQuery += "   AND SZY.ZY_FILIAL  = '" + xFilial("SZY") + "' "
	cQuery += "   AND SZY.ZY_CLI     = SA1.A1_COD "
	cQuery += "   AND SZY.ZY_LOJA    = SA1.A1_LOJA "
	cQuery += "   AND SZY.ZY_ANO + SZY.ZY_MES BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
	cQuery += "   AND SZY.ZY_GRUPO IN "+_cGrupos
	cQuery += " GROUP BY SA1.A1_COD, "
	cQuery += "          SA1.A1_LOJA "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP3",.f.,.t.)
	_cTabTemp3 := CriaTrab(,.f.)
	copy to &_cTabTemp3
	DbCloseArea()
	DbUseArea(.t.,,_cTabTemp3,"TMP3",.f.,.t.)
	IndRegua("TMP3",CriaTrab(,.f.),'A1_COD+A1_LOJA',,,"Indexando Terceiro Periodo ..." )
//EndIf

Return


/////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////
Static Function _ValidPerg()
///////////////////////////
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Ano/mes per 01 de  ?","Ano/mes per 01 de  ?","Ano/mes per 01 de  ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ano/mes per 01 ate ?","Ano/mes per 01 ate ?","Ano/mes per 01 ate ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Ano/mes per 02 de  ?","Ano/mes per 02 de  ?","Ano/mes per 02 de  ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Ano/mes per 02 ate ?","Ano/mes per 02 ate ?","Ano/mes per 02 ate ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Ano/mes per 03 de  ?","Ano/mes per 03 de  ?","Ano/mes per 03 de  ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Ano/mes per 03 ate ?","Ano/mes per 03 ate ?","Ano/mes per 03 ate ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Quantidade clientes?","Quantidade clientes?","Quantidade clientes?","mv_ch7","N",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ordena por         ?","Ordena por         ?","Ordena por         ?","mv_ch8","N",01,0,0,"C","","mv_par08","Litros","","","","","Valor","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Clientes           ?","Clientes           ?","Clientes           ?","mv_ch9","N",01,0,0,"C","","mv_par09","Ativos","","","","","Inativos","","","","","Ambos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Canal inicial      ?","Canal inicial      ?","Canal inicial      ?","mv_cha","C",06,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","ZE",""})
AADD(aRegs,{cPerg,"11","Canal final        ?","Canal final        ?","Canal final        ?","mv_chb","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","ZE",""})
AADD(aRegs,{cPerg,"12","Impulse            ?","Impulse            ?","Impulse            ?","mv_chc","N",01,0,0,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Take Home          ?","Take Home          ?","Take Home          ?","mv_chd","N",01,0,0,"C","","mv_par13","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"14","Scooping           ?","Scooping           ?","Scooping           ?","mv_che","N",01,0,0,"C","","mv_par14","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"15","Seca               ?","Seca               ?","Seca               ?","mv_chf","N",01,0,0,"C","","mv_par15","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"16","Tazza d´oro        ?","Tazza d´oro        ?","Tazza d´oro        ?","mv_chg","N",01,0,0,"C","","mv_par16","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"17","Carte Dor          ?","Carte Dor          ?","Carte Dor          ?","mv_chh","N",01,0,0,"C","","mv_par17","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"18","Vendedor inicial   ?","Vendedor inicial   ?","Vendedor inicial   ?","mv_chi","C",06,0,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"19","Vendedor final     ?","Vendedor final     ?","Vendedor final     ?","mv_chj","C",06,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})     
AADD(aRegs,{cPerg,"20","Coord inicial      ?","Coord inicial      ?","Coord inicial      ?","mv_chk","C",06,0,0,"G","","mv_par20","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"21","Coord final        ?","Coord final        ?","Coord final        ?","mv_chl","C",06,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"22","Segmento Inicial   ?","Segmento Inicial   ?","Segmento Inicial   ?","mv_chm","C",04,0,0,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"23","Segmento Final     ?","Segmento Final     ?","Segmento Final     ?","mv_chn","C",04,0,0,"G","","mv_par23","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"24","Tp. Negocio Inical ?","Tp. Negocio Inical ?","Tp. Negocio Inical ?","mv_cho","C",03,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","","","","","","","","ZI",""})
AADD(aRegs,{cPerg,"25","Tp. Negócio Final  ?","Tp. Negócio Final  ?","Tp. Negócio Final  ?","mv_chp","C",03,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","ZI",""})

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

