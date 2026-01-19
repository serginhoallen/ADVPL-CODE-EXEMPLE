#include "rwmake.ch"

// Programa: ML_VLCAN
// Autor...: Alexandre Dalpiaz
// Data....: 10/11/03
// Função..: listar volume de vendas por canal de distribuiçao

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
User Function ml_vlcan()
////////////////////////

cPerg    := Padr("VOLCAN",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)
_aFech  := {left(mv_par01, 4) , right(mv_par01, 4)}
_aAbert := {left(mv_par02, 4) , right(mv_par02, 4)}

cbcont      := 0
li          := 80
m_pag       := 01
tamanho     :="G"
cString     := "SF2"
wnrel       := 'ML_VLCAN'
nomeprog    := wnrel
titulo      := "Estrategia de canais - Volume por canal"
cDesc1      := "Relatorio de Estrategia de canais - Volume por canal."
cDesc2      := " "
cDesc3      := "Especifico Kibon"
_c1Fecha    := iif(empty(_aFech[1]),"","Volume Ano | ") + iif(empty(_aFech[2]),"","Volume Ano | ")
_c2Fecha    := iif(empty(_aFech[1]),"",_aFech[1] + " Total | ") + iif(empty(_aFech[2]),"",_aFech[2] + " Total | ")
cabec2      := "|           Canal                               | " + _c2Fecha + " Janeiro | Fevereiro |    Marco |    Abril |     Maio |    Junho |    Julho |   Agosto | Setembro |  Outubro | Novembro | Dezembro |      Total |"
//             "|           12345678901234567890123456789012345 |                 9123,456 |   123,456 | 9123,456 | 9123,456 | 9123,456 | 9123,456 | 9123,456 | 1923,456 |  123,456 | 9123,456 |  123,456 |  123,456 | 99,999,999 |"

aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
wnrel       :=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
lAbortPrint := .F.
cCancel     := "*** Cancelado Pelo Operador ***"

If nLastKey == 27
	Return
Endif

fErase(__RelDir + wnrel + ".##r")

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

_lTemDados := .f.

MsAguarde( { || _GeraInf() } , 'Buscando Informacoes')

If _lTemDados
	RptStatus({|lAbortPrint|_ImpEst()})
EndIf

TRA->(DbCloseArea())
TRB->(DbCloseArea())
TRC->(DbCloseArea())
TRD->(DbCloseArea())

If ( aReturn[5]==1 )
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
Static Function _GeraInf
////////////////////////

_cQuery := "SELECT SUBSTRING(X5_DESCRI,1,35) DESCRI, X5_CHAVE CANAL,"
_cQuery += " ISNULL(LITROS_A,0) LITROS_A"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_A, SUM(ZY_LITROS) LITROS_A"
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aFech[1] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_ANO) A"
_cQuery += " ON X5_CHAVE = CANAL_A"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL"

MsProcTxt('Selecionando periodo de ' + _aFech[1])
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRA',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf
	
_cQuery := "SELECT X5_CHAVE CANAL,"
_cQuery += " ISNULL(LITROS_B,0) LITROS_B"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_B, SUM(ZY_LITROS) LITROS_B"
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aFech[2] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_ANO) B"
_cQuery += " ON X5_CHAVE = CANAL_B"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL"

MsProcTxt('Selecionando periodo de ' + _aFech[2])
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRB',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf

_cQuery := "SELECT X5_CHAVE CANAL,"
_cQuery += " ISNULL(LITROS_C,0) LITROS_C"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_C, SUM(ZY_LITROS) LITROS_C"
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aAbert[1] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_ANO) C"
_cQuery += " ON X5_CHAVE = CANAL_C"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL"

MsProcTxt('Selecionando periodo de ' + _aAbert[1] + ' Sintetico')
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRC',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf

_cQuery := " SELECT X5_CHAVE CANAL, ISNULL(ZY_MES,0) ZY_MES,"
_cQuery += " ISNULL(LITROS_C,0) LITROS_C"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_C, ZY_MES, SUM(ZY_LITROS) LITROS_C "
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aAbert[1] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_MES) C"
_cQuery += " ON X5_CHAVE = CANAL_C"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL, ZY_MES"

MsProcTxt('Selecionando periodo de ' + _aAbert[1] + ' Analitico')
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRC1',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf                 

_cQuery := "SELECT X5_CHAVE CANAL,"
_cQuery += " ISNULL(LITROS_D,0) LITROS_D"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_D, SUM(ZY_LITROS) LITROS_D"
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aAbert[2] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_ANO) D"
_cQuery += " ON X5_CHAVE = CANAL_D"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL"

MsProcTxt('Selecionando periodo de ' + _aAbert[2] + ' Sintetico')
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRD',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf

_cQuery := " SELECT X5_CHAVE CANAL, ISNULL(ZY_MES,0) ZY_MES,"
_cQuery += " ISNULL(LITROS_D,0) LITROS_D"
_cQuery += " FROM " + RetSqlName("SX5") + " X5 "
_cQuery += " LEFT JOIN (SELECT A1_CODCAN CANAL_D, ZY_MES, SUM(ZY_LITROS) LITROS_D"
_cQuery += " FROM " + RetSqlName("SA1") + " A1, " + RetSqlName("SZY") + " ZY"
_cQuery += " WHERE A1.D_E_L_E_T_ <> '*'"
_cQuery += " AND A1_FILIAL = '" + xFilial('SA1') + "'"
_cQuery += " AND ZY.D_E_L_E_T_ <> '*'"
_cQuery += " AND ZY_CLI = A1_COD"
_cQuery += " AND ZY_LOJA = A1_LOJA"
_cQuery += " AND ZY_ANO = '" + _aAbert[2] + "'"
_cQuery += " AND ZY_FILIAL = '" + xFilial('SZY') + "'"
_cQuery += " GROUP BY A1_CODCAN, ZY_MES) D"
_cQuery += " ON X5_CHAVE = CANAL_D"
_cQuery += " WHERE X5.D_E_L_E_T_ <> '*'"
_cQuery += " AND X5_TABELA = 'ZE'"
_cQuery += " AND X5_FILIAL = '" + xFilial('SX5') + "'"
_cQuery += " ORDER BY CANAL, ZY_MES"

MsProcTxt('Selecionando periodo de ' + _aAbert[2] + ' Analitico')
DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery),'TRD1',.f.,.f.)
If !eof()
	_lTemDados := .t.
EndIf

Return(.T.)



///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
Static Function _ImpEst
///////////////////////

DbSelectArea("TRA")
count to _nLastRec
DbSelectArea("TRC1")
count to _nLastRec1
DbSelectArea("TRD1")
count to _nLastRec2

SetRegua(_nLastRec * 2 + _nLastRec1 + _nLastRec2)

For _nI := 1 to iif(empty(_aAbert[2]), 1, 2)
	
	_cAno  := _aAbert[_nI]
	cabec1 := "|                                               | " + _c1Fecha + "               V O L U M E   M E N S A L   D E   V E N D A S   D O   C A N A L    -    A N O   " + _cAno + "                                             |"
	_aTot := {0,0,0,0,0,0,0,0,0,0,0,0}
	_nTAno := 0
	_nFec1 := 0
	_nFec2 := 0
	
	TRA->(DbGoTop())
	TRB->(DbGoTop())
	TRC->(DbGoTop())
	TRC1->(DbGoTop())
	TRD->(DbGoTop())
	TRD1->(DbGoTop())
		
	Do While !EOF()
		
		IncRegua()
		
		If lAbortPrint
			@ ++Li,000 psay cCancel
			exit
		EndIf
		
		If Li>65
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			--li
		Endif
		
		If TRA->LITROS_A + TRB->LITROS_B + TRC->LITROS_C + TRD->LITROS_D == 0
			TRA->(DbSkip())
			TRB->(DbSkip())
			TRC->(DbSkip())
			TRD->(DbSkip())
			loop
		EndIf
		
		_cLinha := '|           ' + TRA->DESCRI + ' | '
		_cLinha += iif(empty(_aFech[1]),"",tran(TRA->LITROS_A,'@E 99,999,999') + " | ")
		_cLinha += iif(empty(_aFech[2]),"",tran(TRB->LITROS_B,'@E 99,999,999') + " | ")

		If _nI == 1
			DbSelectArea('TRC1')
			Do While val(TRC1->ZY_MES) == 0 .and. !eof()
				//IncRegua()
				if !eof()
				   DbSkip()
				endif   
			EndDo
			
			For _nJ := 1 to 12
				If val(TRC1->ZY_MES) == _nJ
					_cLinha += tran(TRC1->LITROS_C,iif(_nJ == 2,'@E 9,999,999','@E 9999,999')) + ' | '
					_aTot[_nJ] += TRC1->LITROS_C
					//IncRegua()
					if !eof()
                       DbSkip()
                    endif                          
				Else
					_cLinha += space(iif(_nJ == 2,9,8)) + ' | '
				EndIf
			Next

			_cLinha += iif(empty(_aAbert[1]),"",tran(TRC->LITROS_C,'@E 99,999,999') + " |")
			_nTAno  += TRC->LITROS_C
			
		Else   
		
			DbSelectArea('TRD1')
			Do While val(TRD1->ZY_MES) == 0 .and. !eof()
				//IncRegua()
				if !eof()
				  DbSkip()
				endif
			EndDo                     
			
			For _nJ := 1 to 12
				If val(TRD1->ZY_MES) == _nJ
					_cLinha += tran(TRD1->LITROS_D,iif(_nJ == 2,'@E 9,999,999','@E 9999,999')) + ' | '
					_aTot[_nJ] += TRD1->LITROS_D
					//IncRegua()
					if !eof()
					   DbSkip()
					endif   
				Else
					_cLinha += space(iif(_nJ == 2,9,8)) + ' | '
				EndIf
			Next
			_cLinha += iif(empty(_aAbert[1]),"",tran(TRD->LITROS_D,'@E 99,999,999') + " |")
			_nTAno  += TRD->LITROS_D
		
		EndIf

		@ ++li,00 pSay _cLinha
		
		_nFec1 += iif(empty(_aFech[1]), 0, TRA->LITROS_A)
		_nFec2 += iif(empty(_aFech[2]), 0, TRB->LITROS_B)
		
		TRA->(DbSkip())
		TRB->(DbSkip())
		TRC->(DbSkip())
		TRD->(DbSkip())
		DbSelectArea('TRA')
		
	EndDo
	
	@ ++li, 0 psay __PrtThinLine()
	
	_cLinha := "|          T O T A L                            | "
	_cLinha += iif(empty(_aFech[1]),"",tran(_nFec1,'@E 99,999,999') + " | ")
	_cLinha += iif(empty(_aFech[2]),"",tran(_nFec2,'@E 99,999,999') + " | ")
	_cLinha += tran(_aTot[01],'@E 9999,999')   + " | " + tran(_aTot[02],'@E 9,999,999') + " | "
	_cLinha += tran(_aTot[03],'@E 9999,999')   + " | " + tran(_aTot[04],'@E 9999,999')  + " | "
	_cLinha += tran(_aTot[05],'@E 9999,999')   + " | " + tran(_aTot[06],'@E 9999,999')  + " | "
	_cLinha += tran(_aTot[07],'@E 9999,999')   + " | " + tran(_aTot[08],'@E 9999,999')  + " | "
	_cLinha += tran(_aTot[09],'@E 9999,999')   + " | " + tran(_aTot[10],'@E 9999,999')  + " | "
	_cLinha += tran(_aTot[11],'@E 9999,999')   + " | " + tran(_aTot[12],'@E 9999,999')  + " | "
	_cLinha += tran(_nTAno,'@E 99,999,999') + " |"
	
	@ ++li,00 pSay _cLinha
	
	@ ++li, 0 psay __PrtThinLine()
	
	li := 100
Next

Return

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
User Function _VlPer(_xPar)
/////////////////////////
_lRet := .t.

_aFech  := {left(mv_par01, 4) , right(mv_par01, 4)}
_aAbert := {left(mv_par02, 4) , right(mv_par02, 4)}
If _aFech[1] >= _aFech[2] .and. _xPar == 1 .and. !empty(mv_par01) .and. !empty(right(mv_par01,4))
	MsgBox('Periodo fechado inicial maior ou igual ao periodo fechado final','Verifique parametros!!','STOP')
	_lRet := .f.
EndIf
If _aAbert[1] >= _aAbert[2]  .and. _xPar == 2 .and. !empty(mv_par02) .and. !empty(right(mv_par02,4))
	MsgBox('Periodo aberto inicial maior ou igual ao periodo aberto final','Verifique parametros!!','STOP')
	_lRet := .f.
EndIf

If aScan(_aFech,_aAbert[1]) + aScan(_aFech,_aAbert[2]) > 0 .and. !empty(mv_par01) .and. !empty(mv_par02) .and. !empty(right(mv_par01,4)) .and. !empty(right(mv_par02,4))
	MsgBox('Existe(m) periodo(s) repetido(s) entre abertos e fechados','Verifique parametros!!','STOP')
	_lRet := .f.
EndIf

Return(_lRet)

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
static Function ValidPerg
/////////////////////////
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Periodos fechados  ?","","","mv_ch1","C",09,0,0,"G","U__VlPer(1)","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Periodos abertos   ?","","","mv_ch2","C",09,0,0,"G","U__VlPer(2)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
//AADD(aRegs,{cPerg,"03","Canal inicial      ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","ZE",""})
//AADD(aRegs,{cPerg,"04","Canal final        ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","ZE",""})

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
