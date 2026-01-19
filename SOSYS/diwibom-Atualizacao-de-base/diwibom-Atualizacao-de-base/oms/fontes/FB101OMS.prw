#Include 'rwmake.ch'
#Include 'topconn.ch'

User Function FB101OMS()
Local cCadastro := "Exportação CSV"
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Private cPerg     := PADR("FB101OMS",LEN(SX1->X1_GRUPO))

ValidPerg()
                 
AADD(aSays," ")
AADD(aSays,"  Este programa tem como objetivo exportar dados para WAY DATA SOLUTION. ")
AADD(aSays,"                                                                         ")
AADD(aSays," ")

pergunte(cPerg,.F.)

AADD(aButtons, { 5,.T.,{|| pergunte(cPerg,.T.)}} )
AADD(aButtons, { 1,.T.,{|| nOpca := 1,FechaBatch()  }})
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

//Bloco para seleção dos vendedores a processar
If nOpca == 1
	Processa({||_Gera()})
Endif
Return

Static Function _Gera()
Local _cQuery := ""
Local _cPula := CHR(13)+CHR(10)
Local _cStr := ""//1000000;0;0;N"+_cPula


//_cQuery := "SELECT C5_CLIENTE, C5_VOLUME1 FROM "
_cQuery := "SELECT C5_CLIENTE, C5_NUM, C5_PBRUTO , SUM(C6_QTDVEN) as VOLUMES , SUM(C6_VALOR) AS VALOR FROM "
_cQuery += RetSqlName("SC5")+" SC5, "
_cQuery += RetSqlName("SC6")+" SC6 "  //incluido
_cQuery += " WHERE "+RetSqlCond("SC5")  
//_cQuery += "  "+RetSqlCond("SC6") 
_cQuery += " AND SC5.D_E_L_E_T_='' "
_cQuery += " AND SC6.D_E_L_E_T_='' "
_cQuery += " AND C5_CLIENT=C6_CLI " 
_cQuery += " AND C5_LOJACLI=C6_LOJA "        
_cQuery += " AND C5_NUM=C6_NUM "
_cQuery += " AND C6_CF IN ('5405', '5102', '5910') "
_cQuery += " AND C5_VEND1 BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
_cQuery += " AND C5_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
_cQuery += " AND C5_NUM BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "


/*_cQuery += " AND ( (C5_NUM  BETWEEN '968825' and '968949'  ) "
_cQuery += " OR  (C5_NUM  BETWEEN '968970' and '969076'  ) " 
_cQuery += " OR  (C5_NUM  BETWEEN '969608' and '969627' ) )	 "*/


//_cQuery += " GROUP BY C5_CLIENTE, C5_VOLUME1 "
_cQuery += " GROUP BY C5_CLIENTE, C5_NUM, C5_PBRUTO "
_cQuery += " ORDER BY C5_CLIENTE "

//TODO - 
TcQuery _cQuery new Alias _TRB
_TRB->(dbgoTop())
Count to _nRec
ProcRegua(_nRec)
_TRB->(dbgoTop())
Do While !_TRB->(EOF())
	IncProc()
 	//_cStr += _TRB->C5_CLIENTE+";"+TRANSFORM(_TRB->C5_VOLUME1*100,"@E 999999999")+";0;N"+_cPula
 	_cStr += _TRB->C5_CLIENTE+";"+;
 			_TRB->C5_NUM+";"+;
 			Alltrim(TRANSFORM(_TRB->VOLUMES,"@E 999999.999"))+";"+;
 			Alltrim(TRANSFORM(_TRB->C5_PBRUTO,"@E 999999.999"))+";"+;
 			Alltrim(TRANSFORM(_TRB->VALOR,"@E 999999.99"))+_cPula
	_TRB->(dbskip())
Enddo
_TRB->(dbclosearea())
//_cStr += "1000000;0;0;N"+_cPula

Memowrite("\roteiros\way\WAYEXP.CSV",_cStr)


Return()


Static Function ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02          DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   		DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3    GRPSXG
AADD(_aRegs,{cPerg, "01", "Emissão de:                   ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "", 			   "mv_par01", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "02", "Emissão até:                  ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "", 			   "mv_par02", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     ""})
AADD(_aRegs,{cPerg, "03", "Vendedor de:                  ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", "", 			   "mv_par03", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",     ""})
AADD(_aRegs,{cPerg, "04", "Vendedor até:                 ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "", 			   "mv_par04", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA3",     ""})
AADD(_aRegs,{cPerg, "05", "Pedido de:                    ", "",    "",    "mv_ch5", "C", 09, 0,  0,     "G", "", 			   "mv_par05", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SC5",     ""})
AADD(_aRegs,{cPerg, "06", "Pedido até:                   ", "",    "",    "mv_ch6", "C", 09, 0,  0,     "G", "", 			   "mv_par06", "",    		   	"",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     		"",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SC5",     ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}    //               1         2         3         4             1         2         3         4             1         2         3         4
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"Informar Data Inicial         ","",""}})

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
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return