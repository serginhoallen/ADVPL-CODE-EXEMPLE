#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณJose Vergani        บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFechamento Mensal do Banco de Horas - Ajusta o banco de ho- บฑฑ
ฑฑบ          ณras do usuario conforme parametros selecionados             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Exclusivo Cliente Stadtbus                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
// Historico de alteracoes:
// 08/11/2006 - Robert Koch - Ajuste formula gravacao excedente horas no SPI
// 24/10/2007 - Robert/Claudioir - Habilitada gravacao do SPB.
//

/*/{Protheus.doc} ML_FEPO1
Fechamento Mensal do Banco de Horas - Ajusta o banco de horas do usuario conforme parametros selecionados   
@author Stadtbus
@since 10/11/06
@version 1.0
/*/User Function ML_FEPO1()

cPerg:=Padr("MLFEFT",Len(SX1->X1_GRUPO))
_ValidPerg()

Pergunte(cPerg,.T.)

// Para depuracao
private _sArqLog := procname () + "_" + alltrim (cUserName) + ".log"
delete file (_sArqLog)
//U_LogID ()

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Ajuste de Verbas para funcionarios"
@ 015, 002 To 080, 248
@ 025, 023 Say "Este Programa Tem Como Objetivo Realizar a Geracao do Fechamento do Ban-"
@ 040, 023 Say "co Quadrimentral"
@ 055, 023 Say ""
@ 070, 023 Say ""
@ 100, 160 BmpButton Type 1 Action (Processa({||ML_FEPO1()},"Processando ..."),oDlg1:End())
@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
ACTIVATE DIALOG oDlg1 centered

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณMicrosiga           บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ML_FEPO1()
U_LogIni ()
_xtotbh:=0
_xPD:="108" //้ fixo sim.....

DbSelectArea("SRA")
DbSetOrder(1)
DbSeek(xFilial("SRA")+mv_par03,.T.)
Do While !Eof() .And. xFilial("SRA")== SRA->RA_FILIAL .and. SRA->RA_MAT >= mv_par03 .And. SRA->RA_MAT <= mv_par04
	
	U_LogIni (sra -> ra_mat)
	_xMat:=SRA->RA_MAT
	_xCC:=SRA->RA_CC
	_xtotbh:=0
	
	DbSelectArea("SZC")
	DbSetOrder(1)
	DbSeek(xFilial("SZC")+_xMat,.F.)
	Do while !eof() .AND. xFilial("SZC")== SZC->ZC_FILIAL .and. szc->zc_mat == _xMat
		
		If szc->zc_data < mv_par01 .or. szc->zc_data > mv_par02
			DbSelectArea("SZC")
			DbSkip()
			Loop
		Endif
		
		If SZC->ZC_SALDO < 0
			_xfepo:=SZC->ZC_SALDO * (-1)
			_xtotbh:=_xtotbh + ((int(_xfepo) + (((_xfepo - INT(_xfepo)) /60) * 100))*(-1))
		Else
			_xtotbh:=_xtotbh + int(szc->zc_saldo) + (((SZC->ZC_SALDO - INT(SZC->ZC_SALDO)) /60) * 100)
		Endif
		//				_xtotbh:= _xtotbh + _Convert(SZC->ZC_SALDO)
		
		DbSelectArea("SZC")
		DbSkip()
	EnDDo
	DbSelectArea("SZD")
	DbSetOrder(1)
//	DbSeek(xFilial("SZD")+_xMat+DTOS(mv_par01-1))
	DbSeek(xFilial("SZD")+_xMat+DTOS(mv_par05))
	If Found() .and. SZD->ZD_MAT==_xMat
		If SZD->ZD_DATA == mv_par05 .and. SZD->ZD_SALDO < 0
			_xfepo:=SZD->ZD_SALDO * (-1)
			_xtotbh:=_xtotbh + ((int(_xfepo) + (((_xfepo - INT(_xfepo)) /60) * 100))*(-1))
		EndIf
	EndIf
	u_log ("_xTotBH = " + cvaltochar (_xTotBH))
	
	// Se sobrou saldo positivo, entao esse saldo serah pago para o funcionario atraves da tabela de resultados.
	If _xtotbh > 0
		
		DbSelectArea("SPB")
		DbSetOrder(1)
		DbSeek(xfilial("SPB")+_xMat+_xpd,.f.)
		
		If Found()
			RECLOCK("SPB",.F.)
		Else
			RECLOCK("SPB",.T.)
		Endif
		SPB->PB_FILIAL := xFilial("SPB")
		SPB->PB_MAT    := _xMat
		SPB->PB_DATA   := mv_par02
		SPB->PB_TIPO1  := "H"
		SPB->PB_PD     := _xPD
		SPB->PB_CC     := _xCC
		SPB->PB_HORAS  := _xtotbh
		SPB->PB_TIPO2  := "G"
		MsUnlock("SPB")
		u_log ("Gravei SPB com PB_DATA = " + cvaltochar (spb -> pb_data) + " e PB_HORAS = " + cvaltochar (spb -> pb_horas))
		
		// Se sobrou saldo negativo (o funcionario ficou devendo horas para a empresa), esse saldo entra negativo como inicial
		// para o proximo quadrimestre.
	else
		
	    _nValNeg:=0
		DbSelectArea("SZD")
		DbSetOrder(1)
		DbSeek(xfilial("SZD")+_xMat+DTOS(MV_PAR02))
		If Found()
			RECLOCK("SZD",.F.)
		Else
			RECLOCK("SZD",.T.)
		Endif

		SZD->ZD_FILIAL := xFilial("SZD")
		SZD->ZD_MAT    := _xMat
		SZD->ZD_DATA   := mv_par02
//		SZD->ZD_SALDO  := int(_xtotbh) + (((_xtotbh - INT(_xtotbh)) * .60) / 100) //retornado dia 29/01 - cfe solicitacao
        _nValNeg:= _xtotbh * (-1) 
		SZD->ZD_SALDO  := _nValNeg *(-1) //retornado dia 29/01 - cfe solicitacao
		//      SZD->ZD_SALDO  := int(_xtotbh) + (((_xtotbh - INT(_xtotbh)) * 60) / 100)
		//      SZD->ZD_SALDO  := 0   //SOLICITADO EM 13/01 PARA QUE QUANDO O SALDO FOSSE NEGATIVO GRAVASSE ZERADO NO FECHAMENTO
		MsUnlock("SZD")
		u_log ("Gravei SZD com ZD_DATA = " + cvaltochar (szd -> zd_data) + " e ZD_SALDO = " + cvaltochar (szd -> zd_saldo))
	Endif
	_xtotbh:=0
	
	U_LogFim (sra -> ra_mat)
	DbSelectArea("SRA")
	DbSkip()
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_FEPO   บAutor  ณMicrosiga           บ Data ณ  10/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01          DEFSPA1 DEFENG1 CNT01 VAR02 DEF02         DEFSPA2 DEFENG2 CNT02 VAR03 DEF03    DEFSPA3 DEFENG3 CNT03 VAR04 DEF04      DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     PYME   GRPSXG HELP          PICTURE
AADD (_aRegs,{cPerg,"01","Data Fechamento De ?           ", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", 'NaoVazio()', "mv_par01", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,""})
AADD (_aRegs,{cPerg,"02","Data fechamento Ate ?          ", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "NaoVazio()", "mv_par02", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,""})
AADD (_aRegs,{cPerg,"03","Matricula De ?                 ", "",    "",    "mv_ch3", "C", 06, 0,  0,     "G", ""          , "mv_par03", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SRA", "S",   ""    ,".RHMATD.  "})
AADD (_aRegs,{cPerg,"04","Matricula Ate ?                ", "",    "",    "mv_ch4", "C", 06, 0,  0,     "G", "NaoVazio()", "mv_par04", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SRA", "S",   ""    ,".RHMATA.  "})
AADD (_aRegs,{cPerg,"05","Data Ultimo Fechamento ?       ", "",    "",    "mv_ch5", "D", 08, 0,  0,     "G", "NaoVazio()", "mv_par05", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
// Alguns parametros jah usam help padrao.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890   1234567890123456789012345678901234567890
//aadd (_aHelps, {"13", {"Informe o tipo de horas que deseja      ", "imprimir: Calculadas, Informadas, ambas", "ou nenhuma.                            "}})  // ... pode-se criar mais linhas, se necessario.
//aadd (_aHelps, {"14", {"Informe o tipo de horas que deseja      ", "imprimir: Autorizadas, nao autorizadas ", "ou ambas.                              "}})  // ... pode-se criar mais linhas, se necessario.
//aadd (_aHelps, {"15", {"Numero de copias do relatorio a serem   ", "impressas.                             "}})
//aadd (_aHelps, {"16", {"Informe se deseja imprimir o funcionario", "que nao tem marcacao.                  "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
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

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
next

restarea (_aArea)
Return



// --------------------------------------------------------------------------
Static Function _Convert(campo)

Local _sHora

If Len(cvaltochar(campo)) == 3
	_sHora := strzero (int (campo), 2) + ":" + IIF(cvaltochar(campo) == '1', "00", RIGHT(cvaltochar(campo), 1)+"0")
Else
	_sHora := strzero (int (campo), 2) + ":" + IIF(cvaltochar(campo) == '1', "00", RIGHT(cvaltochar(campo), 2))
EndIf

Return(_sHora)



// --------------------------------------------------------------------------
static function _S2C (_nTempo)
local _nDec := (_nTempo - int (_nTempo)) * 100
return int (_nTempo) + _nDec / 60



// --------------------------------------------------------------------------
static function _C2S (_nTempo)
local _nDec := _nTempo - int (_nTempo)
return int (_nTempo) + round (_nDec * 60, 0) / 100
