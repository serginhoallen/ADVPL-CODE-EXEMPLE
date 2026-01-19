#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥EV_CONEST ∫Autor  ≥Jose Vergani        ∫ Data ≥  07/12/07   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Impressao do cadastro de conservadoras do sistema com as   ∫±±
±±∫          ≥ litragens adquiridas pelos respectivos clientes            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Exclusivo para Divibom                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function EV_CONEST()

cPerg := Padr("EVESCO",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte(cPerg,.F.)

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
//≥ mv_par11              Data Litr. De     ≥
//≥ mv_par12              Data Litr. Ate    ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

cString  :="ST9"
cDesc1   := OemToAnsi("Este programa tem como objetivo, demonstrar as conservadoras")
cDesc2   := OemToAnsi("cadastradas no sistema juntamente com a litragem adquirida  ")
cDesc3   := OemToAnsi("pelos seus respectivos clientes. N√O CONSIDERANDO DEVOLU«’ES")
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "EV_CONES"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
titulo   := "Relatorio de Conservadora & Litragens"
cCancel  := "***** CANCELADO PELO OPERADOR *****"

aOrd:={"Por Conservadora","Por Cliente, Loja e Nota","Por Contrato"}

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

Return

//*******************************************
//Funcao RptDetail - Impressao do Relatorio
//*******************************************
Static Function RptDetail()

cbtxt := space(10)
xQt   := xVTot := cbcont:= 0
li    :=132
m_pag :=1
//								10			 20		  30			40			 50		  60			70			 80		  90		  100			110		 120		  130			140		 150		  160			170       180       190       200       210       220
//					01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//             X----X X-----------------------X X--------X X----------X X--X X------X X------------------------------------------------------X X----------------------------X X------X X-------X X-X   999,999,999.99  999,999,999.99
cabec1      :="Codigo Modelo                    Marca      Tipo         Pot. Dt. Cad. Cliente/Nome                                             Municipio                      Ult.Com. Idade     Rota         Ltr/TkH       Total Ltr       "
cabec2      :=""

DbSelectarea("SA1")
DbSetOrder(1)

DbSelectArea("ST9")
If ( aReturn[8]==1 )
	DbSetOrder(1)
Elseif (aReturn[8]==2 )
	DbOrderNickname("18")
Else
	DbOrderNickname("19")     //DbOrderNickname
EndIf
DbGoTop()
SetRegua(IIf(mv_par12!=2,ST9->(LastRec()),0) + IIf(mv_par12!=1,SA1->(LastRec()),0) )

_t:=0
xNm := ""
xPf := ""
xVd := ""
_cPotenci := ""
While !EOF() .And. mv_par12!=2

	IncRegua()
	
   If (mv_par11 == 1 .and. ST9->T9_SITBEM == 'I') .or. ;
      (mv_par11 == 2 .and. ST9->T9_SITBEM == 'A')
      DbSkip()
      Loop
   EndIf

	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		li:=8
	EndIf
	
	If ( ST9->T9_CODBEM >= mv_par01 .and. ST9->T9_CODBEM <= mv_par02 ) .and. ;
		( ST9->T9_CLIENTE>= mv_par03 .and. ST9->T9_CLIENTE<= mv_par04 ) .and. ;
		( ST9->T9_CODMOD >= mv_par13 .and. ST9->T9_CODMOD <= mv_par14 ) .and. ;
		IIf(Empty(mv_par05),(!empty(ST9->T9_FABRICA)),(ST9->T9_FABRICA==mv_par05))
	
		DbSelectArea("SA1")
		DbSetOrder(1)
		If Dbseek(xFilial("SA1")+ST9->T9_CLIENTE+ST9->T9_LOJACLI)
			xNm := Subs(A1_NOME,1,50)
			xPf := A1_POSFREG
			xVd := A1_VEND
			_cPotenci := Iif( SA1->A1_KPOTEN1 == '', SA1->A1_KPOTEN2, SA1->A1_KPOTEN1)
		EndIf

		DbSelectArea("ST7")
		DbSetOrder(1)
		DbSeek(xFilial("ST7")+ST9->T9_FABRICA)

		Dbselectarea("ST9")
		If xVd >= mv_par09 .and. xVd <= mv_par10
			If (mv_par06==1 .and. xPf<>"N") .or. (mv_par06==2 .and. xPf=="N") .or. (mv_par06==3)
				
				@ li,000 Psay Left(ST9->T9_CODBEM,9) //,6)
            @ li,007 Psay Left(ST9->T9_NOME,25)
				@ li,033 Psay Left(ST7->T7_NOME,10)
            @ li,044 Psay ST9->T9_MODELO //ALLTRIM(TABELA("ZC",ST9->T9_MODELO))
            @ li,057 Psay _cPotenci //SA1->A1_POTENCI
            @ li,062 Psay SA1->A1_DTCAD
            @ li,071 Psay ALLTRIM(ST9->T9_CLIENTE)+"-"+xNm
            @ li,128 Psay ALLTRIM(SA1->A1_MUN)
            @ li,159 Psay SA1->A1_ULTCOM
            
            If Empty(ST9->T9_DTCOMPR)
               @ li,168 Psay "N„o infor."
            Else
               @ li,168 Psay Transform(((dDatabase - ST9->T9_DTCOMPR)/360),"99")+" Ano(s)"
            EndIf
            
            @ li,178 Psay ALLTRIM(SA1->A1_VEND)
            
            //funcao para retornar a litragem do cliente (take home)
            _nTkHome := _LitrTk(SA1->A1_COD, SA1->A1_VEND)
            @ li,184 Psay _nTkHome Picture "@E 999,999,999.99"
            
            //funcao para retornar a litragem do cliente (total)
            _nLTotal := _LitrT(SA1->A1_COD, SA1->A1_VEND)
            @ li,200 Psay _nLTotal Picture "@E 999,999,999.99"
            
				Li := Li+1
				xQt:= xQt+1
				_t:=_t+1
			EndIf
			
		EndIf
		
	EndIf
	
	DbSkip()
End

If (Li>58)
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   li:= 8
EndIf

li:=li+1
@ li, 000 psay "TOTAL DE CONSERVADORAS ----------> "+transform(_t, "99999")
li:=li+1

If mv_par12 != 1
	SetPrc(80,0)
	
	cabec1 := 'Codigo  Nome do Cliente                           Cidade                                    Municipio        Vendedor'
	//         123456  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  123456789012345  123456
	
	DbSelectArea('SA1')
	DbSeek(xFilial('SA1') + mv_par03 , .t. )
	Do While SA1->A1_COD <= mv_par04 .and. !EOF() .and. mv_par12 <> 1
	
	   IncRegua()
	
	   If (mv_par06 == 1 .and. SA1->A1_POSFREG == 'N') .or. ;
	      (mv_par06 == 2 .and. SA1->A1_POSFREG == 'S') .or. ;
	      (SA1->A1_VEND < mv_par09 .or. SA1->A1_VEND > mv_par10)
	      DbSkip()
	      Loop
	   EndIf
	
	   DbSelectArea('ST9')
	   DbSetOrder(12) //alterado 10 para 12
	   DbSeek(xFilial('ST9') + SA1->A1_COD , .f. )
	   If EOF()
	
	      If prow()+1 > 60
	         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	      EndIf
	
	      @ prow()+1,00 pSay SA1->A1_COD + '  ' + SA1->A1_NOME + '  ' + SA1->A1_MUN + '  ' + SA1->A1_VEND
	
	   EndIf
	
	   DbSelectArea('SA1')
	   DbSkip()
	
	EndDo

EndIf

If ( Li != 132 )
	roda(cbcont,cbtxt,tamanho)
EndIf

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()
Return NIL

//
Static Function _LitrTk(_sCli, _sVend)
   
   Local _sQuery   := ""
   Local _aArea    := GetArea()
   Local cTmpAlias := GetNextAlias()
   Local _nLitr    := 0.00
         
   _sQuery := ""
	_sQuery += " SELECT SUM(D2.D2_QTSEGUM) AS LITROS "
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1, "
	_sQuery += "        "+RetSqlName("SF4")+" F4 "
	_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND F4.D_E_L_E_T_ = '' "
	_sQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
	_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
	_sQuery += "    AND D2.D2_CLIENTE = '"+_sCli+"' "
	_sQuery += "    AND D2.D2_LOJA    = '01' "
	_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
	_sQuery += "    AND F4.F4_CALCLIT = 'S' "    
//	if mv_par07 == 2
	   // venda liquida
//	   _sQuery += "    AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
//	endif
	_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR15)+"' AND '"+DTOS(MV_PAR16)+"' "
	_sQuery += "    AND A1.A1_VEND    = '"+_sVend+"' "
	_sQuery += "    AND B1.B1_GRUPO   = '0002' "
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
	If !(cTmpAlias)->(EOF())
	   _nLitr := (cTmpAlias)->LITROS
	EndIf
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
   
Return(_nLitr)

//
Static Function _LitrT(_sCli, _sVend)
   
   Local _sQuery   := ""
   Local _aArea    := GetArea()
   Local cTmpAlias := GetNextAlias()
   Local _nLitT    := 0.00
   
   _sQuery := ""
	_sQuery += " SELECT SUM(D2.D2_QTSEGUM) AS LITROS "
	_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
	_sQuery += "        "+RetSqlName("SB1")+" B1, "
	_sQuery += "        "+RetSqlName("SA1")+" A1, "
	_sQuery += "        "+RetSqlName("SF4")+" F4 "
	_sQuery += "  WHERE D2.D_E_L_E_T_ = '' "
	_sQuery += "    AND B1.D_E_L_E_T_ = '' "
	_sQuery += "    AND A1.D_E_L_E_T_ = '' "
	_sQuery += "    AND F4.D_E_L_E_T_ = '' "
	_sQuery += "    AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
	_sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
	_sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
	_sQuery += "    AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
	_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
	_sQuery += "    AND D2.D2_CLIENTE = '"+_sCli+"' "
	_sQuery += "    AND D2.D2_LOJA    = '01' "
	_sQuery += "    AND D2.D2_TES     = F4.F4_CODIGO "
	_sQuery += "    AND F4.F4_CALCLIT = 'S' "    
	_sQuery += "    AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR15)+"' AND '"+DTOS(MV_PAR16)+"' "
	_sQuery += "    AND A1.A1_VEND    = '"+_sVend+"' "
	_sQuery += "    AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' " 
	_sQuery := ChangeQuery(_sQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,_sQuery),cTmpAlias,.F.,.F.)
	If !(cTmpAlias)->(EOF())
	   _nLitT := (cTmpAlias)->LITROS
	EndIf
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
   
Return(_nLitT)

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
AADD(_aRegs,{cPerg, "01", "Conservadora De    ?          ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  "",    ""})
AADD(_aRegs,{cPerg, "02", "Conservadora Ate   ?          ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST9",  "",    ""})
AADD(_aRegs,{cPerg, "03", "Cliente De         ?          ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "",           "mv_par03", "",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1",  "",    ""})
AADD(_aRegs,{cPerg, "04", "Cliente Ate        ?          ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "",           "mv_par04",	"",		           "",	                "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA1",  "",    ""})
AADD(_aRegs,{cPerg, "05", "Fabricante         ?          ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",           "mv_par05",	"",	              "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ST7",  "",    ""})
AADD(_aRegs,{cPerg, "06", "Posicao Freguesia  ?          ", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",           "mv_par06",	"Sim",	           "",		             "",		            "",   "",	"Nao",             "",                "",                "",   "",   "Todos", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "07", "Setor De           ?          ", "",    "",    "mv_ch7", "C", 06, 0,  0,     "G", "",           "mv_par08",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "08", "Setor Ate          ?          ", "",    "",    "mv_ch8", "C", 06, 0,  0,     "G", "",           "mv_par08",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "09", "Vendedor De        ?          ", "",    "",    "mv_ch9", "C", 06, 0,  0,     "G", "",           "mv_par09",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",  "",    ""})
AADD(_aRegs,{cPerg, "10", "Vendedor Ate       ?          ", "",    "",    "mv_cha", "C", 06, 0,  0,     "G", "",           "mv_par10",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",  "",    ""})
AADD(_aRegs,{cPerg, "11", "Conservadoras      ?          ", "",    "",    "mv_chb", "N", 01, 0,  0,     "C", "",           "mv_par11",	"Ativas",           "",		             "",		            "",   "",	"Inativas",        "",                "",                "",   "",   "Todas", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "12", "Clientes X Conserv ?          ", "",    "",    "mv_chc", "N", 01, 0,  0,     "C", "",           "mv_par12",	"Possui",           "",		             "",		            "",   "",	"Nao Possui",      "",                "",                "",   "",   "Todos", "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "13", "Modelo Kibon De    ?          ", "",    "",    "mv_chd", "C", 06, 0,  0,     "G", "",           "mv_par13",	"",	              "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ZC",   "",    ""})
AADD(_aRegs,{cPerg, "14", "Modelo Kibon Ate   ?          ", "",    "",    "mv_che", "C", 06, 0,  0,     "G", "",           "mv_par14",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "ZC",   "",    ""})
AADD(_aRegs,{cPerg, "15", "Data Litr. De      ?          ", "",    "",    "mv_chf", "D", 08, 0,  0,     "G", "",           "mv_par15",	"",		           "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})
AADD(_aRegs,{cPerg, "16", "Data Litr. Ate     ?          ", "",    "",    "mv_chg", "D", 08, 0,  0,     "G", "",           "mv_par16",	"",	              "",		             "",		            "",   "",	"",                "",                "",                "",   "",   "",      "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Intervalo de Conservadoras Inicial.     ", "                                        ", "                                        "}})
AADD (_aHelps, {"02", {"Intervalo de Conservadoras Final.       ", "                                        ", "                                        "}})
AADD (_aHelps, {"03", {"Intervalo de Clientes Inicial.          ", "                                        ", "                                        "}})
AADD (_aHelps, {"04", {"Intervalo de Clientes Final.            ", "                                        ", "                                        "}})
AADD (_aHelps, {"05", {"Codigo do Fabricante.                   ", "                                        ", "                                        "}})
AADD (_aHelps, {"06", {"Posicao freguesia referente a classifi- ", " cacao do cliente em nosso cadastro.    ", "                                        "}})
AADD (_aHelps, {"07", {"Intervalo de Setores Inicial.           ", "                                        ", "                                        "}})
AADD (_aHelps, {"08", {"Intervalo de Setores Final.             ", "                                        ", "                                        "}})
AADD (_aHelps, {"09", {"Intervalo de Vendedores Inicial.        ", "                                        ", "                                        "}})
AADD (_aHelps, {"10", {"Intervalo de Vendedores Final.          ", "                                        ", "                                        "}})
AADD (_aHelps, {"11", {"Status das Conservadoras no Cadastro.   ", "                                        ", "                                        "}})
AADD (_aHelps, {"12", {"Relacao Cliente x Conservadoras.        ", "                                        ", "                                        "}})
AADD (_aHelps, {"13", {"Intervalo de Modelos Kibon Inicial.     ", "                                        ", "                                        "}})
AADD (_aHelps, {"14", {"Intervalo de Modelos Kibon Final.       ", "                                        ", "                                        "}})
AADD (_aHelps, {"15", {"Intervalo Inicial de Datas para Calculo ", "de Litragem de Clientes.                ", "                                        "}})
AADD (_aHelps, {"16", {"Intervalo Final de Data para o Calculo  ", "de Litragem de Clientes.                ", "                                        "}})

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
