#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User function kd16017()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16017  ³ Autor ³ Marcelo Cardoso       ³ Data ³18.10.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rel. Comparativo de Vendas e Metas entre periodos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Jan/2006 ³ Jeferson Rech ³ otimizacao do relatorio                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // ..........                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SZN"
cDesc1  := "Este programa ira emitir relatorio comparativo entre as litragens e"
cDesc2  := "metas de dois periodos distintos, para os representantes solicitados."
cDesc3  := "Especifico para a distribuidora Divibon."
tamanho := "M"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := "KX1617"
titulo  := "Comparativo de Vendas e Metas entre periodos "
wnrel   := "KD16017"
nTipo   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no Arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return
Static Function RptDetail()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de impressao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 := "                         PERIODO ANTERIOR: " + dtoc(mv_par01)+"-"+dtoc(mv_par02) + "   -*-    PERIODO ATUAL: " + dtoc(mv_par03)+"-"+dtoc(mv_par04)
If mv_par07 == 1
	cabec2 := "REPRESENTANTE                      LITROS     % PART                           LITROS      % PART        META     % ATING    % CRESC"
	titulo := "Comparativo de Vendas e Metas entre periodos - Litros "
Else
	cabec2 := "REPRESENTANTE                          R$     % PART                               R$      % PART        META     % ATING    % CRESC"
	titulo := "Comparativo de Vendas entre periodos - R$ "
EndIf
*****      X-------------------------X    XX,XXX.XX      XXX.XX      XX               XX,XXX.XX       XXX.XX     XX       XXX.XX       XXX.XX
*****                1         2         3         4         5         6         7         8         9         0         1         2         3
*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012

cCancel     := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
_nTotAnt    := 0
_nTotAtu    := 0

_xDATE  := SubStr(Dtos(Date()),3,6)     // AAMMDD
_xTIME  := StrTran(Time(),":","")       // HHMMSS

_sTexto := " Inicio do Processo: "+_xDATE+" "+_xTIME
_Log ( _sTexto )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Levantamento de Dados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aGrupos :={}
_aTAntG  :={}
_aTAtuG  :={}
_aTMetG  :={}

cQuery := " SELECT BM_GRUPO, BM_DESC "
cQuery += " FROM "+RetSqlName("SBM")
cQuery += " WHERE BM_FILIAL = '" + xFilial("SBM") + "'"
cQuery += " AND BM_GRUPO between '" + mv_par08 + "' AND '" + mv_par09 +"' "
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRA', .F., .T.)

DbSelectArea("TRA")
DbGoTop()
Do While !Eof()
	aAdd(_aGrupos,{TRA->BM_GRUPO, Left(TRA->BM_DESC,20)})
	aAdd(_aTAntG, 0)
	aAdd(_aTAtuG, 0)
	aAdd(_aTMetG, 0)
	DbSelectArea("TRA")
	DbSkip()
Enddo

DbSelectArea("TRA")
TRA->(DbCloseArea())


cAliasSD2 := GetNextAlias()
aStruSD2  := SD2->( DbStruct() )

cBetI     := "D2.D2_EMISSAO BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' "
cBetF     := "D2.D2_EMISSAO BETWEEN '" + dtos(mv_par03) + "' AND '" + dtos(mv_par04) + "' "

cMesAno1I := substr(dtos(mv_par01),5,2) + left(dtos(mv_par01),4) // Inicio  Periodo 1
cMesAno1F := substr(dtos(mv_par02),5,2) + left(dtos(mv_par02),4) // Termino Periodo 1
cMesAno2I := substr(dtos(mv_par03),5,2) + left(dtos(mv_par03),4) // Inicio  Periodo 2
cMesAno2F := substr(dtos(mv_par04),5,2) + left(dtos(mv_par04),4) // Termino Periodo 2

cQuery  := "SELECT A3.A3_COD, A3.A3_NOME,  "

If mv_par07 == 1
	// Litragem por grupo do periodo inicial
	For _nI := 1 to len(_aGrupos)
		cQuery += "SUM (CASE WHEN D2.D2_GRUPO = '" + _aGrupos[_nI,1] + "' AND " + cBetI + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTI" + str(_nI,1) + ", "
	Next
	cQuery += "SUM (CASE WHEN D2.D2_GRUPO BETWEEN '" + _aGrupos[1,1] + "' AND '" + _aGrupos[len(_aGrupos),1] + "' AND " + cBetI + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTIT, "
	
	// Litragem por grupo do periodo final
	For _nI := 1 to len(_aGrupos)
		cQuery += "SUM (CASE WHEN D2.D2_GRUPO = '" + _aGrupos[_nI,1] + "' AND " + cBetF + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTF" + str(_nI,1) + ", "
	Next
	cQuery += "SUM (CASE WHEN D2.D2_GRUPO BETWEEN '" + _aGrupos[1,1] + "' AND '" + _aGrupos[len(_aGrupos),1] + "' AND " + cBetF + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTFT, "
Else
	// valores por grupo do periodo inicial
	For _nI := 1 to len(_aGrupos)
		cQuery += "SUM (CASE WHEN D2.D2_GRUPO = '" + _aGrupos[_nI,1] + "' AND " + cBetI + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTI" + str(_nI,1) + ", "
	Next
	cQuery += "SUM (CASE WHEN D2.D2_GRUPO BETWEEN '" + _aGrupos[1,1] + "' AND '" + _aGrupos[len(_aGrupos),1] + "' AND " + cBetI + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTIT, "
	
	// valores por grupo do periodo final
	For _nI := 1 to len(_aGrupos)
		cQuery += "SUM (CASE WHEN D2.D2_GRUPO = '" + _aGrupos[_nI,1] + "' AND " + cBetF + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTF" + str(_nI,1) + ", "
	Next
	cQuery += "SUM (CASE WHEN D2.D2_GRUPO BETWEEN '" + _aGrupos[1,1] + "' AND '" + _aGrupos[len(_aGrupos),1] + "' AND " + cBetF + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTFT, "
EndIf

// Meta do periodo inicial
cQuery += "(SELECT SUM(ZN.ZN_TOTAL) FROM " + RetSQLName("SZN") + " ZN " + " WHERE ZN.ZN_MESANO BETWEEN '"+cMesAno1I+"' AND '"+cMesAno1F+"' "
cQuery += "AND ZN.D_E_L_E_T_ = ' ' AND ZN.ZN_VENDE = A3.A3_COD AND ZN.ZN_FILIAL = '" + xfilial("SZN") + "' ) AS META1, "

// Meta do periodo final
cQuery += "(SELECT SUM(ZN.ZN_TOTAL) FROM " + RetSQLName("SZN") + " ZN " + " WHERE ZN.ZN_MESANO BETWEEN '"+cMesAno2I+"' AND '"+cMesAno2F+"' "
cQuery += "AND ZN.D_E_L_E_T_ = ' ' AND ZN.ZN_VENDE = A3.A3_COD AND ZN.ZN_FILIAL = '" + xfilial("SZN") + "' ) AS META2  "
cQuery += "FROM "
cQuery += RetSQLName("SA1") + " A1, "
cQuery += RetSQLName("SA3") + " A3, "
cQuery += RetSQLName("SF4") + " F4, "
cQuery += RetSQLName("SD2") + " D2  "
cQuery += "WHERE A1.A1_FILIAL = '"+xfilial("SA1")+"' "
cQuery += "AND A3.A3_FILIAL = '"+xfilial("SA3")+"' "
cQuery += "AND F4.F4_FILIAL = '"+xfilial("SF4")+"' "
cQuery += "AND D2.D2_FILIAL = '"+xfilial("SD2")+"' "
cQuery += "AND A1.D_E_L_E_T_ = ' ' "
cQuery += "AND A3.D_E_L_E_T_ = ' ' "
cQuery += "AND F4.D_E_L_E_T_ = ' ' "
cQuery += "AND D2.D_E_L_E_T_ = ' ' "
cQuery += "AND D2.D2_TES = F4.F4_CODIGO "
cQuery += "AND F4.F4_CALCLIT='S' "
cQuery += "AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "AND D2.D2_LOJA = A1.A1_LOJA "
cQuery += "AND A1.A1_VEND = A3.A3_COD  "
cQuery += "AND A3.A3_COD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "GROUP BY A3.A3_COD, A3.A3_NOME "
cQuery += "ORDER BY A3.A3_COD"
cQuery := ChangeQuery(cQuery)

MsAguarde({|| DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD2)}, "Selecionando Registros...")

For nLoop := 1 To Len( aStruSD2 )
	If aStruSD2[ nLoop, 2 ] <> "C"
		TcSetField( cAliasSD2, aStruSD2[nLoop,1],aStruSD2[nLoop,2],aStruSD2[nLoop,3],aStruSD2[nLoop,4])
	EndIf
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizando as litragens           			                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
If mv_par07 == 1
	cQuery += "SUM (CASE WHEN " + cBetI + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTT1, "
	cQuery += "SUM (CASE WHEN " + cBetF + " THEN D2.D2_QTSEGUM ELSE 0 END) AS LTT2  "
Else
	cQuery += "SUM (CASE WHEN " + cBetI + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTT1, "
	cQuery += "SUM (CASE WHEN " + cBetF + " THEN (D2.D2_TOTAL-D2.D2_DESCON) ELSE 0 END) AS LTT2  "
EndIf
cQuery += "FROM "
cQuery += RetSQLName("SA1") + " A1, "
cQuery += RetSQLName("SA3") + " A3, "
cQuery += RetSQLName("SF4") + " F4, "
cQuery += RetSQLName("SD2") + " D2  "
cQuery += "WHERE D2.D_E_L_E_T_ = ' ' "
cQuery += "AND A3.D_E_L_E_T_ = ' ' "
cQuery += "AND F4.D_E_L_E_T_ = ' ' "
cQuery += "AND A1.D_E_L_E_T_ = ' ' "
cQuery += "AND D2.D2_FILIAL = '" + xfilial("SD2") + "' "
cQuery += "AND A3.A3_FILIAL = '" + xfilial("SA3") + "' "
cQuery += "AND A1.A1_FILIAL = '" + xfilial("SA1") + "' "
cQuery += "AND F4.F4_FILIAL = '" + xfilial("SF4") + "' "
cQuery += "AND D2.D2_TES = F4.F4_CODIGO "
cQuery += "AND F4.F4_CALCLIT='S' "
cQuery += "AND D2.D2_CLIENTE = A1.A1_COD  "
cQuery += "AND D2.D2_LOJA    = A1.A1_LOJA "
cQuery += "AND A1.A1_VEND    = A3.A3_COD  "
cQuery += "AND D2.D2_GRUPO BETWEEN '" + _aGrupos[1,1] + "' AND '" + _aGrupos[len(_aGrupos),1] + "' "
cQuery += "AND A3.A3_COD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "

// Soma devolucao = N
If ( MV_PAR10 == 2 )
	cQuery += " AND D2.D2_QTDEDEV = 0"
EndIf

cQuery := ChangeQuery(cQuery)
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"TRB",.f.,.f.)
DbSelectArea("TRB")
_nTotAnt := TRB->LTT1
_nTotAtu := TRB->LTT2
DbCloseArea()

_nTAntMe := _nTAtuMe :=	0
_nTAntG1 := _nTAtuG1 := _nTAntG2 := _nTAtuG2 := _nTAntG3 := 0
_nTAtuG3 := _nTAntG4 := _nTAtuG4 := _nTAntG5 := _nTAtuG5 := 0

DbSelectArea(cAliasSD2)
DbGoTop()
Do While !Eof()
	IncRegua()
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

        _xCOD   := A3_COD
        _xNOME  := A3_NOME
        _xMETA1 := META1
        _xMETA2 := META2
        _xLTIT  := LTIT
        _xLTFT  := LTFT

        @ li,000 pSay allTrim(_xCOD) +"   "+ _xNOME
	
	For _nI := 1 to len(_aGrupos)
		If li>58
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		
		li:=li+1
		@ li, 000 PSAY _aGrupos[_nI,1]
		@ li, 006 PSAY _aGrupos[_nI,2]
		@ li, 031 PSAY FieldGet(FieldPos('LTI' + str(_nI,1)))  Picture "@E 999,999.99"
		@ li, 075 PSAY FieldGet(FieldPos('LTF' + str(_nI,1)))  Picture "@E 999,999.99"
		
		_mesmet:=iif(month(mv_par03)<10,"0"+str(month(mv_par03),1), str(month(mv_par03),2) )
		_anomet:=str(year(mv_par03),4)
		dbselectarea("SZN")
		dbsetorder(1)
                if dbseek(xFilial("SZN")+_mesmet+_anomet+_xCOD+_aGrupos[_nI,1])
			@ li, 099 PSAY SZN->ZN_TOTAL Picture "@E 999,999.99"
		endif
		dbselectarea(cAliasSD2)
		
		if SZN->ZN_TOTAL > 0
			_metati:=( (FieldGet(FieldPos('LTF' + str(_nI,1))) * 100)/SZN->ZN_TOTAL )
			@ li, 115 PSAY _metati  Picture "999.99"
		endif
		
		_aTAntG[_nI] := _aTAntG[_nI] + FieldGet(FieldPos('LTI' + str(_nI,1)))
		_aTAtuG[_nI] := _aTAtuG[_nI] + FieldGet(FieldPos('LTF' + str(_nI,1)))
		_aTMetG[_nI] := _aTMetG[_nI] + SZN->ZN_TOTAL
		
	Next _nI
	
        _nTAntMe := _nTAntMe + _xMETA1
        _nTAtuMe := _nTAtuMe + _xMETA2
	
	li:=li+1
	@ li, 006 PSAY "** Total ==>"
        @ li, 031 PSAY  _xLTIT                   Picture "@E 999,999.99"
        @ li, 046 PSAY (_xLTIT * 100) /_nTotAnt  Picture "@E 999.99"
        @ li, 073 PSAY  _xLTFT                   Picture "@E 9,999,999.99"
        @ li, 091 PSAY (_xLTFT * 100) /_nTotAtu  Picture "@E 999.99"
        _nAcres := 100-((_xLTFT)*100)/(_xLTIT)
	@ li, 124 PSAY _nAcres * -1                 Picture "@E 99999.99"
	
	If mv_par07 == 1
		li:=li+1
		@ li, 006 PSAY "** Meta  ==>"
                @ li, 029 PSAY _xMETA1                     Picture "@E 9,999,999.99"
                @ li, 046 PSAY (_xLTIT * 100) / _xMETA1 Picture "@E 999.99"
                @ li, 073 PSAY _xMETA2                     Picture "@E 9,999,999.99"
                @ li, 091 PSAY (_xLTFT * 100) / _xMETA2 Picture "@E 999.99"
	EndIf
	
	li:=li+1
	@ li, 001 PSAY Replicate("-",132)
	li:=li+1
	
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	
	DbSelectArea(cAliasSD2)
	DbSkip()
EndDo

If !lAbortPrint
	
	li:=li+1
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	@ li, 015 PSAY "--- RESUMO ---"
	li:=li+1
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	@ li, 000 PSAY "Representantes"
	@ li, 030 PSAY _nTotAnt                               Picture "@E 9,999,999.99"
	@ li, 074 PSAY _nTotAtu                               Picture "@E 9,999,999.99"
	
	For _nI := 1 to len(_aGrupos)
		li:=li+1
		If li>58
			cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
		Endif
		@ li, 000 PSAY _aGrupos[_nI,1]
		@ li, 006 PSAY _aGrupos[_nI,2]
		@ li, 030 PSAY _aTAntG[_nI]                        Picture "@E 9,999,999.99"
		@ li, 074 PSAY _aTAtuG[_nI]                        Picture "@E 9,999,999.99"
		@ li, 097 PSAY _aTMetG[_nI]                        Picture "@E 9,999,999.99"
		@ li, 115 PSAY ( (_aTAtuG[_nI]*100)/_aTMetG[_nI] ) Picture "999.99"
		
		// calculo do % de crescimento
		@ li, 126 PSAY (((_aTAtuG[_nI] * 100)/_aTAntG[_nI])) Picture "@EZ 9999.99"
	Next _nI
	
	li:=li+1
	If li>58
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif
	@ li, 000 PSAY "Metas"
	@ li, 030 PSAY _nTAntMe                               Picture "@E 9,999,999.99"
	@ li, 046 PSAY (_nTotAnt*100)/_nTAntMe                Picture "@E 999.99"
	@ li, 074 PSAY _nTAtuMe                               Picture "@E 9,999,999.99"
	@ li, 091 PSAY (_nTotAtu*100)/_nTAtuMe                Picture "@E 999.99"
	
	Eject
	
Else
	li:=li+1
	@ li,000 psay cCancel
EndIf

DbSelectArea(cAliasSD2)
DbCloseArea()

_xDATE  := SubStr(Dtos(Date()),3,6)     // AAMMDD
_xTIME  := StrTran(Time(),":","")       // HHMMSS

_sTexto := " Fim do Processo: "+_xDATE+" "+_xTIME
_Log ( _sTexto )

SetPrc(0,0)       // (Zera o Formulario)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()   //Libera fila de relatorios em spool (Tipo Rede Netware)

// Fim

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Indice Principal do Arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA3")
RetIndex("SA3")
DbSelectArea("SA1")
RetIndex("SA1")
DbSelectArea("SF4")
RetIndex("SF4")
DbSelectArea("SD2")
RetIndex("SD2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()

cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Data inicial 1     ?","Data inicial 1     ?","Data inicial 1     ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data final   1     ?","Data final   1     ?","Data final   1     ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Data inicial 2     ?","Data inicial 2     ?","Data inicial 2     ?","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Data final   2     ?","Data final   2     ?","Data final   2     ?","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Representante  de  ?","Representante  de  ?","Representante  de  ?","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06","Representante ate  ?","Representante ate  ?","Representante ate  ?","mv_ch6","C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07","Litros/Reais       ?","Litros/Reais       ?","Litros/Reais       ?","mv_ch7","N",01,0,0,"C","","mv_par07","Litros","","","","","Reais","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Grupo produtos  de ?","Grupo produtos  de ?","Grupo produtos  de ?","mv_ch8","C",04,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"09","Grupo produtos ate ?","Grupo produtos ate ?","Grupo produtos ate ?","mv_ch9","C",04,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"10","Considera devolucao?","Considera devolucao?","Considera devolucao?","mv_chA","N",01,0,0,"C","","mv_par10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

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

// --------------------------------------------------------------------------
// Grava arquivo de log para conferencia
Static function _Log (_sTexto)
local _nHdl    := 0
local _sArqLog := "kd16017.log"
if file (_sArqLog)
	_nHdl = fopen(_sArqLog, 1)
else
	_nHdl = fcreate(_sArqLog, 0)
endif
fseek (_nHdl, 0, 2)  // Encontra final do arquivo
fwrite (_nHdl, _sTexto + chr (13) + chr (10))
fclose (_nHdl)
return
