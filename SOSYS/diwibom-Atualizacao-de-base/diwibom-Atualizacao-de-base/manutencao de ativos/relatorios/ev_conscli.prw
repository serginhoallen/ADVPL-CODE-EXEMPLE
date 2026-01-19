#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥EV_CONSCLI ∫Autor  ≥Microsiga          ∫ Data ≥  07/31/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Relatorio de Conservadoras por Cliente                      ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

User Function EV_CONSCLI()

cString  := "ST9"
cDesc1   := OemToAnsi("Este programa tem como objetivo, demostrar as conservadoras")
cDesc2   := OemToAnsi("cadastradas no sistema.")
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 2,"Administracao", 1, 2, 1, "",1 }
nomeprog := "EV_CONSCLI"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Relatorio de Conservadora por cliente"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
cPerg    := PADR("EV_CCL",Len(SX1->X1_GRUPO))

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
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
//≥ mv_par14              Gera ordem servico≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
_ValidPerg()
Pergunte(cPerg,.f.)

aOrd:={"CÛdigo","Raz„o Social"}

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

//CONTROLE PARA A GERACAO DE ORDENS DE SERVICO DE CONSERVADORA
If mv_par14 == 1
   If MsgYesNo("VOCE SELECIONOU O PARAMETRO PARA A GERACAO DE ORDENS DE SERVICO AUTOMATICAMENTE."+CHR(10)+CHR(13)+"TEM CERTEZA QUE DESEJA GERAR AS ORDENS DE SERVICO?")
      RptStatus({|| RptDetail() })
   EndIf
Else
   RptStatus({|| RptDetail() })
EndIf

Return

//*******************************************
//Funcao RptDetail - Impressao do Relatorio
//*******************************************
Static Function RptDetail()

cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    := 132
m_pag := 1
_ct:= 0
xQc:= 0
_pCliente := "######"

//				            1			 2			  3			4			 5			  6			7			 8			  9			0			 1			  2			3			 4			  5			6			 7         8         9         0         1         2   
//	            0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cabec1      :=" Codigo    Razao Social                                  Cidade                            Potencial                                              Litr/2014  Litr/2015  Litr/2016                               Dt.Cadastro"
cabec2      :="           Ativo Fixo                                    Tipo                              Marca                                 Nfc              Ult Compra                                                                         "

_aArea    := GetArea()
cAliasTmp := GetNextAlias()
_sQuery   := ""
_sQuery += " SELECT SA1.A1_POSFREG, "
_sQuery += "        SA1.A1_VEND, "
_sQuery += "        SA1.A1_NOME, "
_sQuery += "        SA1.A1_COD, "
_sQuery += "        SA1.A1_LOJA, "
_sQuery += "        SA1.A1_MUN, "
_sQuery += "        SA1.A1_KPOTEN1, "
_sQuery += "        SA1.A1_KPOTEN2, "
_sQuery += "        SA1.A1_KNVPOTE, "
_sQuery += "        SA1.A1_LITRAGD, "
_sQuery += "        SA1.A1_LITRAGE, "
_sQuery += "        SA1.A1_LITRAGF, " 
_sQuery += "        SA1.A1_LITRAGG, "
_sQuery += "        SA1.A1_LITRAGH, "
_sQuery += "        SA1.A1_LITRAGI, "
_sQuery += "        SA1.A1_LITRAGJ, "
_sQuery += "        SA1.A1_LITRAGK, "
_sQuery += "        SA1.A1_LITRAGL, "
_sQuery += "        SA1.A1_DTCAD, " 
_sQuery += "        SA1.A1_ULTCOM, "
_sQuery += "        ST7.T7_NOME, "
_sQuery += "        ST9.T9_CCUSTO, "
_sQuery += "        ST9.T9_CLIENTE, "
_sQuery += "        ST9.T9_LOJACLI, "
_sQuery += "        ST9.T9_NOTA, " //T9_NFENTR
_sQuery += "        ST9.T9_MODELO, "
_sQuery += "        ST9.T9_CODBEM "
_sQuery += "   FROM "+RetSqlName("SA1")+" SA1, "
_sQuery += "        "+RetSqlName("ST7")+" ST7, "
_sQuery += "        "+RetSqlName("ST9")+" ST9 "
_sQuery += "  WHERE SA1.D_E_L_E_T_ = '' "
_sQuery += "    AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
If !Empty(mv_par13)
	_sQuery += "    AND SA1.A1_MUN     = '"+ALLTRIM(mv_par13)+"' "
EndIf
_sQuery += "    AND SA1.A1_VEND    BETWEEN '"+mv_par09+"' AND '"+mv_par10+"' "
If mv_par06 == 1
	_sQuery += "    AND SA1.A1_POSFREG = 'S' "
ElseIf mv_par06 == 2
	_sQuery += "    AND SA1.A1_POSFREG = 'N' "
EndIf
_sQuery += "    AND ST7.D_E_L_E_T_ = '' "
_sQuery += "    AND ST7.T7_FILIAL  = '"+xFilial("ST7")+"' "
_sQuery += "    AND ST7.T7_FABRICA = ST9.T9_FABRICA "
_sQuery += "    AND ST9.D_E_L_E_T_ = '' "
_sQuery += "    AND ST9.T9_FILIAL  = '"+xFilial("ST9")+"' "
_sQuery += "    AND ST9.T9_CLIENTE = SA1.A1_COD "
_sQuery += "    AND ST9.T9_LOJACLI = SA1.A1_LOJA "
_sQuery += "    AND ST9.T9_CLIENTE BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += "    AND ST9.T9_CODBEM  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
If mv_par11 == 1
	_sQuery += "    AND ST9.T9_SITBEM = 'A' "
ElseIf mv_par11 == 2
	_sQuery += "    AND ST9.T9_SITBEM = 'I' "
EndIf
If !Empty(mv_par05)
	_sQuery += "    AND ST9.T9_FABRICA = '"+mv_par05+"' "
EndIf
//Ordenacao do relatorio
If aReturn[8] == 1
   _sQuery += " ORDER BY SA1.A1_COD "
ElseIf aReturn[8] == 2
   _sQuery += " ORDER BY SA1.A1_NOME " 
//ElseIf aReturn[8] == 3
  // _sQuery += " ORDER BY SA1.A1_LITRAGF "
EndIf
memowrite("c:\query.txt", _sQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp,.F.,.F.)
TcSetField(cAliasTmp, "A1_DTCAD", "D") 
TcSetField(cAliasTmp, "A1_ULTCOM", "D")
Do While !(cAliasTmp)->(Eof()) .And. mv_par12 != 2
	
	IncProc()
	
	If(li>58)
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	If _pCliente <> (cAliasTmp)->T9_CLIENTE
		                                        
		li++
		@ li,000 PSAY (cAliasTmp)->A1_COD+"-"+(cAliasTmp)->A1_LOJA
		@ li,011 PSAY SUBSTR((cAliasTmp)->A1_NOME,1,40)
		@ li,057 PSAY SUBSTR((cAliasTmp)->A1_MUN,1,30)
		//@ li,091 PSAY IIF(EMPTY((cAliasTmp)->A1_KPOTEN1), (cAliasTmp)->A1_KPOTEN2, (cAliasTmp)->A1_KPOTEN1)
		@ li,091 PSAY (cAliasTmp)->A1_KNVPOTE
		//@ li,145 PSAY (cAliasTmp)->A1_LITRAGF picture "@E 999,999.99"
		//@ li,156 PSAY (cAliasTmp)->A1_LITRAGG picture "@E 999,999.99"
		//@ li,167 PSAY (cAliasTmp)->A1_LITRAGH picture "@E 999,999.99"
		
		@ li,145 PSAY (cAliasTmp)->A1_LITRAGI picture "@E 999,999.99"
		@ li,156 PSAY (cAliasTmp)->A1_LITRAGJ picture "@E 999,999.99"
		@ li,167 PSAY (cAliasTmp)->A1_LITRAGK picture "@E 999,999.99"
		
		
		@ li,209 PSAY DTOC((cAliasTmp)->A1_DTCAD)
		li++
		
		_pCliente := (cAliasTmp)->T9_CLIENTE
		xQc++
	EndIf
	
	@ li,011 PSAY "ATIVO: "+TRIM((cAliasTmp)->T9_CODBEM)
	@ li,057 PSAY "TIPO: "+ALLTRIM((cAliasTmp)->T9_MODELO)
	@ li,091 PSAY "MARCA: "+ALLTRIM((cAliasTmp)->T7_NOME)
	@ li,125 PSAY "NFC: "+ALLTRIM((cAliasTmp)->T9_NOTA)  
	@ li,145 PSAY "ULTCOMP: "+DTOC((cAliasTmp)->A1_ULTCOM) 
	li++
	
	xQt++
	
	//CASO SEJA SELECIONADO GERA AS ORDENS DE SERVICO AUTOMATICAMENTE
	If mv_par14 == 1 .AND. _VerOS((cAliasTmp)->T9_CODBEM)
		
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		//≥ cria novos registros ORDEM SERVICO CONSERVADORAS ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		DbSelectArea("STJ")
		DbSetOrder(1)
		DbGoBottom()
		_cPrxcodi := GETSXENUM("STJ", "TJ_ORDEM")   //strzero(val(STJ->TJ_ORDEM)+1,6)
		recLock("STJ",.T.)
		STJ->TJ_FILIAL  := xFilial('STJ')
		STJ->TJ_TIPO    := 'C03'
		STJ->TJ_ORDEM   := _cPrxcodi
		STJ->TJ_DTORIGI := dDataBase
		STJ->TJ_CODBEM  := (cAliasTmp)->T9_CODBEM
		STJ->TJ_CLIENTE := (cAliasTmp)->T9_CLIENTE
		STJ->TJ_LOJA    := (cAliasTmp)->T9_LOJACLI
		STJ->TJ_SITUACA := 'L'
		STJ->TJ_TERMINO := 'N'
		STJ->TJ_USUARIO := SUBSTR(cUsuario,7,15)
		STJ->TJ_PRIORID := 'ZZZ'
		STJ->TJ_PLANO   := '000000'
		STJ->TJ_SERVICO := GetMv("ML_OSCORRE")
		STJ->TJ_OBSERVA := " ** OS GERADA AUTOMATICAMENTE PELO RELATORIO 'CONSERVADORA POR CLIENTE' - USUARIO RESPONSAVEL: "+UPPER(SUBSTR(cUsuario,7,15))+" **"
		STJ->TJ_TIPOOS  := "B"
		Msunlock("STJ")
		CONFIRMSX8()
		
		DbSelectArea("SC2")
		DbSetOrder(1)
		DbGoBottom()
		recLock("SC2",.T.)
		SC2->C2_FILIAL  := xFilial("STJ")
		SC2->C2_NUM     := _cPrxcodi
		SC2->C2_ITEM    := "OS"
		SC2->C2_SEQUEN  := "001"
		SC2->C2_PRODUTO := "MANUTENCAO"
		SC2->C2_LOCAL   := "01"
		SC2->C2_CC      := (cAliasTmp)->T9_CCUSTO
		SC2->C2_QUANT   := 1.00
		SC2->C2_UM      := "UN"
		SC2->C2_DATPRI  := DDATABASE
		SC2->C2_DATPRF  := DDATABASE
		SC2->C2_OBS     := "PLANO 000000"
		SC2->C2_EMISSAO := DDATABASE
		SC2->C2_PRIOR   := "500"
		SC2->C2_STATUS  := "U"
		SC2->C2_DESTINA := "E"
		SC2->C2_DATAJI  := DDATABASE
		SC2->C2_DATAJF  := DDATABASE
		SC2->C2_TPOP    := "F"
		SC2->C2_SEQPAI  := "000"
		MsUnlock("SC2")
		
		_ct:=_ct+1
		
	EndIf

	(cAliasTmp)->(dbskip())
	
EndDo
(cAliasTmp)->(DbCloseArea())
RestArea(_aArea)

//IMPRESSAO DO RESUMO APOS A IMPRESSAO DO RELATORIO
If mv_par15 == 1
	
	If li < 58
	 li := 80
	EndIf
	
	cabec1 := "                                          RESUMO                                                    "
	cabec2 := "Codigo  Nome do Cliente                           Cidade                                    Vendedor"
	//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456
	
	If(li>58)
		Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	Endif
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+mv_par03+"01",.T.)
	Do While !EOF()
	
	   If(li>58)
			Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		Endif
	   
	   If SA1->A1_COD < mv_par03 .And. SA1->A1_COD > mv_par04
	      DbSelectArea("SA1")
	      DbSkip()
	      Loop
	   EndIf
		
		If (mv_par06 == 1 .and. SA1->A1_POSFREG == 'N') .Or. ;
			(mv_par06 == 2 .and. SA1->A1_POSFREG == 'S') .Or. ;
			(SA1->A1_VEND < mv_par09 .or. SA1->A1_VEND > mv_par10)
			DbSelectArea("SA1")
			DbSkip()
			Loop
		Endif
		
		If !Empty(mv_par13)
			If ALLTRIM(SA1->A1_MUN) != ALLTRIM(mv_par13)
				DbSelectArea("SA1")
				DbSkip()
				Loop
			EndIf
		EndIf
		
		dbselectarea("ST9")
		dbsetorder(12)
		dbseek(xFilial("ST9")+SA1->A1_COD+"01")		
		If !Eof()
			@ li,00 PSAY SA1->A1_COD + '  ' + SA1->A1_NOME + '  ' + SA1->A1_MUN + '  ' + SA1->A1_VEND
			li++
			DbSelectArea("ST9")
			DbSkip()
		EndIf
		
		DbSelectArea("SA1")
		DbSkip()
		
	EndDo
	
EndIf

If(li>58)
	Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	li:=8
Endif
li++
@ li, 000 psay "Total de clientes ....." + strzero(xQc, 5)
li++
@ li, 000 psay "Total de conservadoras." + strzero(xQt, 5)

If mv_par14 == 1  .And. _ct > 0
	MSGINFO("Total de ordens de serviÁo geradas --> "+strzero(_ct,5), "Aviso" )
EndIf

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_FLUSH()

Return


Static Function _VerOS(_cBem)
Local _lRet := .T.          
Local _cQuery := ""

_cQuery := "SELECT 1 FROM "+RetSqlName("STJ")+" STJ "
_cQuery += " WHERE "
_cQuery += RetSqlCond("STJ")
_cQuery += " AND STJ.TJ_CODBEM = '"+_cBem+"' "
_cQuery += " AND STJ.TJ_DTORIGI >= '"+dtos(ddatabase-90)+"' "
TcQuery _cQuery New Alias _VER
_VER->(DbGoTop())
If !_VER->(Eof())
	_lRet := .F.
Endif
_VER->(DbCloseArea())

Return _lRet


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
AADD(_aRegs,{cPerg, "13", "Municipio          ?          ", "",    "",    "mv_chd", "C", 29, 0,  0,     "G", "",           "mv_par13", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "CC2",  "",    ""})
AADD(_aRegs,{cPerg, "14", "Gera Ordem Servico ?          ", "",    "",    "mv_che", "N", 01, 0,  0,     "C", "",           "mv_par14", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "15", "Imprime Resumo     ?          ", "",    "",    "mv_chf", "N", 01, 0,  0,     "C", "",           "mv_par15", "Sim",              "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Conservadora inicial.                   ", "                                        ", "                                        "}})
AADD (_aHelps, {"02", {"Conservadora final.                     ", "                                        ", "                                        "}})
AADD (_aHelps, {"03", {"Cliente inicial.                        ", "                                        ", "                                        "}})
AADD (_aHelps, {"04", {"Cliente final.                          ", "                                        ", "                                        "}})
AADD (_aHelps, {"05", {"Codigo do fabricante.                   ", "                                        ", "                                        "}})
AADD (_aHelps, {"06", {"Posicao freguesia referente a classifi- ", " cacao do cliente em nosso cadastro.    ", "                                        "}})
AADD (_aHelps, {"07", {"Setor inicial.                          ", "                                        ", "                                        "}})
AADD (_aHelps, {"08", {"Setor final.                            ", "                                        ", "                                        "}})
AADD (_aHelps, {"09", {"Vendedor inicial.                       ", "                                        ", "                                        "}})
AADD (_aHelps, {"10", {"Vendedor final.                         ", "                                        ", "                                        "}})
AADD (_aHelps, {"11", {"Status das conservadoras no cadastro.   ", "                                        ", "                                        "}})
AADD (_aHelps, {"12", {"Relacao cliente - conservadoras.        ", "                                        ", "                                        "}})
AADD (_aHelps, {"13", {"Nome do municipio conforme o que esta   ", " informado no cadastro de clientes.     ", "                                        "}})
AADD (_aHelps, {"14", {"Indica se gerara automaticamente Ordens ", " de ServiÁo. ATENCAO COM ESSE PARAMETRO!", "                                        "}})
AADD (_aHelps, {"15", {"Indica se imprimira no final do relato- ", "rio o resumo de clientes e conservadoras", "geradas.                                "}})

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