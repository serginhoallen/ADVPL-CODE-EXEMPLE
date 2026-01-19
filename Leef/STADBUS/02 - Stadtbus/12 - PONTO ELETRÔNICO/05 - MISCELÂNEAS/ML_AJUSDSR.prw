#include "rwmake.ch"
#include "topconn.ch"
//#include "protheus.ch"
//#include "TBICONN.CH"

/*/{Protheus.doc} RH_AJUSDSR
Este Programa Tem Como Objetivo Realizar o Ajuste dos dias considerados DSR
@author Stadtbus
@since 28/03/2017
@version 1.0
/*/User Function RH_AJUSDSR()

cPerg:=Padr("AJUDSR",Len(SX1->X1_GRUPO))
_ValidPerg()

Pergunte(cPerg,.T.)

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Ajuste DSR Motorsitas/Cobradores"
@ 015, 002 To 080, 248
@ 025, 023 Say "Este Programa Tem Como Objetivo Realizar o Ajuste dos dias considerados"
@ 040, 023 Say "DSR"
@ 055, 023 Say ""
@ 070, 023 Say ""
@ 100, 160 BmpButton Type 1 Action (Processa({||RH_AJUDSR()},"Processando ..."),oDlg1:End())
@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
ACTIVATE DIALOG oDlg1 centered

Return

Static Function RH_AJUDSR()

/*
SELECT RA_FILIAL, RA_MAT, RA_NOME, PC_DATA,PC_TPMARCA,PC_PD,PC_PDI,PC_ABONO,PC_QUANTC FROM SRA010 SRA, SPC010 SPC
WHERE SRA.D_E_L_E_T_ = ''
AND SPC.D_E_L_E_T_ = ''
AND RA_FILIAL = PC_FILIAL
AND RA_MAT = PC_MAT
AND PC_PD = '503'
AND PC_PDI =''
AND PC_MAT = '001015'
AND RA_CODFUNC IN ('00029','00030')
ORDER BY PC_FILIAL, PC_TPMARCA,PC_DATA
*/

//	_sQuery := "SELECT *"
_sQuery :=" SELECT RA_FILIAL, RA_MAT, RA_NOME, PC_DATA,PC_TPMARCA,PC_PD,PC_PDI,PC_ABONO,PC_QUANTC, PC_CC" // FROM SRA010 SRA, SPC010 SPC
_sQuery +=" FROM " + retsqlname ("SPC") + " SPC, " + retsqlname ("SRA") + " SRA"
_sQuery +=" WHERE SRA.D_E_L_E_T_ = ''"
_sQuery +=" AND SPC.D_E_L_E_T_ = ''"
_sQuery +=" AND PC_FILIAL = RA_FILIAL"
_sQuery +=" AND PC_MAT = RA_MAT"
_sQuery +=" AND PC_PD = '503'"
_sQuery +=" AND PC_PDI =''"
_sQuery +=" AND PC_ABONO =''"
_sQuery +=" AND RA_CODFUNC IN ('00029','00030')"
_SQuery +=" AND PC_DATA BETWEEN '"+ DTOS(MV_PAR01) +"' AND '"+ DTOS(MV_PAR02) +"'"
_SQuery +=" AND PC_MAT BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR04 +"'"

tcquery _sQuery new alias _TRB1

dbSelectArea("_TRB1")
DbGoTop()

While !Eof()
	
	_cMat := _trb1->ra_mat
	
	//    PC_FILIAL+PC_MAT+PC_PD+DTOS(PC_DATA)+PC_TPMARCA+PC_CC+PC_DEPTO+PC_POSTO+PC_CODFUNC
	
	DbSelectArea("SPC")
	DbSetOrder(1)
	DbSeek(_trb1->ra_filial+_trb1->ra_mat+_trb1->pc_pd+_trb1->pc_data+_trb1->pc_tpmarca,.f.)
	
	If Found()
		Reclock("SPC",.F.)
		SPC->PC_ABONO := "003"
		SPC->PC_QTABONO := _TRB1->PC_QUANTC
		Msunlock()
		
		//PJ_FILIAL+PJ_TURNO+PJ_SEMANA+PJ_DIA
		
		DbSelectArea("_TRB1")
		
		_cTurno:=Posicione("SRA",1,_trb1->ra_filial+_cMat,"RA_TNOTRAB")
		_nHoraIni := fConvHr(Posicione("SPJ",1,_trb1->ra_filial+_cTurno+"01"+"2","PJ_ENTRA1"),'D')
		_nHrabono:=fConvHr(_TRB1->PC_QUANTC,'D') //PARA CENTESIMAL
		_nHrFim:=(_nHoraIni + _nHrabono)
		
		
		dbSelectArea("SPK")
		DbSetOrder(1)
		DbSeek(_trb1->ra_filial+_cMat+_trb1->pc_data+'003'+str(_nHoraIni,5,2)+_TRB1->PC_TPMARCA,.f.)
		
		//PK_FILIAL+PK_MAT+DTOS(PK_DATA)+PK_CODABO+STR(PK_HORINI,5,2)+PK_TPMARCA+PK_CC+PK_DEPTO+PK_POSTO+PK_CODFUNC
		
		if found()
			msgalert("achei")
			RecLock("SPK",.F.)
			DbDelete()
			MsUnLock()
			msgalert("deletei")
		endif
		RecLock('SPK',.T.)
		SPK->PK_FILIAL  := _trb1->ra_filial
		SPK->PK_MAT     := _cMat
		SPK->PK_CODABO  := "003"
		SPK->PK_CODEVE  := '503'
		SPK->PK_DATA    := STOD(_trb1->PC_DATA)
		SPK->PK_HRSABO  := _TRB1->PC_QUANTC
		SPK->PK_HORINI  := Posicione("SPJ",1,_trb1->ra_filial+_cTurno+"01"+"2","PJ_ENTRA1")
		SPK->PK_HORFIM  := fConvHr(_nHrFim,'C')
		SPK->PK_CC      := _trb1->PC_CC
		SPK->PK_TPMARCA := _TRB1->PC_TPMARCA
		SPK->PK_FLAG    := "I"
		SPK->(MsUnLock())
		
	Else
		msgalert("Nใo encontre registro referente ao dia ")// + stod(_trb1->pc_data) + " do funcionario " + _trb1->ra_mat)
	Endif
	
	DbSelectArea("_TRB1")
	DbSkip()
EndDo

_trb1 -> (dbclosearea ())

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
AADD (_aRegs,{cPerg,"05","Filial De ?                    ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", ""          , "mv_par05", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SM0", "S",   ""    ,""})
AADD (_aRegs,{cPerg,"06","Filial Ate ?                   ", "",    "",    "mv_ch6", "C", 06, 0,  0,     "G", "NaoVazio()", "mv_par06", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "SM0", "S",   ""    ,""})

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


// ADICIONAL INTERVALO

User Function RH_ADCINT()

cPerg:=Padr("ADCINT",Len(SX1->X1_GRUPO))
_ValidPerg()

Pergunte(cPerg,.T.)

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Adicional de Intervalo"
@ 015, 002 To 080, 248
@ 025, 023 Say "Este Programa Tem Como Objetivo Calcular o Adicional de Intervalo"
@ 040, 023 Say ""
@ 055, 023 Say ""
@ 070, 023 Say ""
@ 100, 160 BmpButton Type 1 Action (Processa({||_GeraValor()},"Processando ..."),oDlg1:End())
@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
ACTIVATE DIALOG oDlg1 centered

Return

Static Function _GeraValor

_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha
cArq   := "C:\temp\adicionalintervalo.csv"
nHdl   := fCreate(cArq)
_cLin := " "


_sQuery :=" SELECT * "
_sQuery +=" FROM " + retsqlname ("SRA") + " SRA"
_sQuery +=" WHERE D_E_L_E_T_ <> '*'" 
_sQuery +=" AND RA_SITFOLH <> 'D'"
_sQuery +=" AND RA_CODFUNC IN ('00029','00030')"
_sQuery +=" AND RA_MAT BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_sQuery +=" AND RA_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"

tcquery _sQuery new alias _TRB2

dbSelectArea("_TRB2")
DbGoTop()

While !Eof()

    _ramat:=_trb2->ra_mat
    RH_GRADIC(_ramat)


	DbSelectArea("_TRB2")
	DbSkip()
EndDo

Msgalert("Processo Concluido")

fClose(nHdl)

winexec ("cmd /c start " + alltrim(cArq))

Return


Static Function RH_GRADIC()


aCampos := {}
AADD(aCampos,{"FILIAL"  ,"C",6,0})
AADD(aCampos,{"MAT"  ,"C",6,0})
AADD(aCampos,{"DDATA"  ,"D",08,0})
AADD(aCampos,{"HORA"  ,"N",15,02})
AADD(aCampos,{"_RECNO"  ,"N",10,0})
AADD(aCampos,{"ORDEM"  ,"C",2,0})
AADD(aCampos,{"NUMERO"  ,"C",2,0})
AADD(aCampos,{"QUANT"  ,"N",2,0})

cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"

DbSelectArea(cArqTra)
Index on ORDEM+ALLTRIM(_RECNO) to &cArqTra1

_sQuery :=" SELECT P8_FILIAL,P8_DATA, P8_MAT,P8_HORA,P8_ORDEM,R_E_C_N_O_ "
_sQuery +=" FROM " + retsqlname ("SP8") + " SP8"
_sQuery +=" WHERE D_E_L_E_T_ <> '*'
_sQuery +=" AND P8_MAT = '" + _ramat + "'"
_sQuery +=" AND P8_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_sQuery +=" AND P8_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
_sQuery +=" AND P8_ORDEM <> ''"
//_sQuery +=" AND P8_TIPOREG <> 'O'"
_sQuery +=" AND P8_TPMCREP <> 'D'
//_sQuery +=" ORDER BY  P8_FILIAL,P8_MAT,P8_DATA,P8_ORDEM,R_E_C_N_O_
_sQuery +=" ORDER BY  P8_FILIAL,P8_MAT,P8_DATA,P8_ORDEM,P8_HORA

tcquery _sQuery new alias _TRB1

dbSelectArea("_TRB1")
DbGoTop()

MATANT := "000000"

While !Eof()
	
	
	If _trb1->p8_mat+_trb1->p8_ordem <> MATANT
		_Numero:="00"
	Endif
	
	_nFilial:=_trb1->P8_FILIAL
	_cMat   :=_trb1->p8_mat
	_dData  := stod(_trb1->p8_data)
	_nHoras := fConvHr(_trb1->p8_hora,'D') // _trb1->p8_hora
	_Recno  := recno()
	_Ordem  := _trb1->p8_ordem
	_NUMERO := soma1(_numero)
	
	
	
	IF _NUMERO$('02*03')
		
		DbSelectArea(cArqTra)
		reclock(cArqTra,.t.)
		
		FILIAL :=_nFilial
		MAT    :=_cMat
		DDATA  :=_dData
		HORA   :=_nHoras
		_RECNO :=_Recno
		ORDEM  :=_Ordem
		NUMERO :=_NUMERO
		MsUnlock()
		
	ENDIF
	
	//    msgalert("aqui")
	
	//	_cLin+= FILIAL+";"+MAT+";"+dtos(DDATA)+";"+ALLTRIM(strtran(STR(VALOR),".",","))+";"+_Fim
	
	//	fWrite(nHdl,_cLin,Len(_cLin))
	//	_cLin:= " "
	
	//Endif
	
	
	DbSelectArea("_TRB1")
	MATANT := _trb1->p8_mat+_trb1->p8_ordem
	DbSkip()
EndDo

//msgalert(stod(_ddata))

_trb1 -> (dbclosearea ())

DbSelectArea(cArqTra)
DbGotop()
//u_RH_showtrb(cARQTRA)

_Valor2e:= 0
_Valor1s:= 0
_Valor3s:= 0
_Valor4:= 0
DDATAANT := CTOD("  /  /  ")
MATOUTRA := MAT
While !Eof()
	
	
	If DDATA <> DDATAANT
		If ((_Valor2e - _Valor1s) - 2) > 0
			
		   _Valor3s:= ((_Valor2e - _Valor1s) - 2)
		   
//		   If _Valor3s >= 3.5
//		      _Valor3s := 3.5
//		   Else
//		      _Valor3s
//		   Endif
		      
			_cLin+= FILIAL+";"+MAT+";"+dtos(DDATAANT)+";"+ALLTRIM(strtran(STR(_Valor2e),".",","))+";"+ALLTRIM(strtran(STR(_valor1s),".",","))+";"+ ALLTRIM(strtran(STR((_Valor2e - _Valor1s) - 2),".",","))+";"+ALLTRIM(strtran(STR(_Valor3s),".",","))+";"+_Fim
			
            _xF:=FILIAL
            _cM:=MAT
            _d:=DDATAANT
	        _nHspc := fConvHr(_Valor3s,'H') //converto para hora 60 antes de gravas no SPC
            
			fWrite(nHdl,_cLin,Len(_cLin))
			_cLin:= " "
			

            //implemento a tabela SPC de apontamentos, para atender a impressao do adicional no espelho do ponto
            // INDICE 1 - PC_FILIAL+PC_MAT+PC_PD+DTOS(PC_DATA)+PC_TPMARCA+PC_CC+PC_DEPTO+PC_POSTO+PC_CODFUNC
              DbSelectArea("SPC")
              DbSEtOrder(1)
              DbSeek(_xF+_cM+"127"+DTOS(_d),.F.)
              
              If Found()
   				//msgalert("achei")
				RecLock("SPC",.F.)
				DbDelete()
				MsUnLock()
              Endif
              
				RecLock('SPC',.T.)
				SPC->PC_FILIAL  := _xF
				SPC->PC_MAT     := _cM
				SPC->PC_DATA    := _d
				SPC->PC_PD      := '127'
				SPC->PC_QUANTC  := _nHspc        
                SPC->PC_CC      := POSICIONE("SRA",1,_xF+_cM,"RA_CC")
				SPC->(MsUnLock())
            //

//			If MAT <> MATOUTRA
//			_cLin:= " "
//			_cLin+= ";"+";"+";"+";"+";"+";"+";"+";"+_Fim
//			_cLin:= " "
//			eNDIF
			
			_Valor2e:= 0
			_Valor1s:= 0
//            _Valor4 += _Valor3s

		Endif
	Endif
	
	
	
	If NUMERO = '03'
		_Valor2e:= HORA
	Endif
	
	If NUMERO = '02'
		_Valor1s:= HORA
	Endif
	
	
	DbSelectArea(cArqTra)
	DDATAANT := DDATA
//	MATOUTRA := MAT
	DbSkip()
EndDo


//-------------------------------------------
//ณ Deleta o Arquivo de Trabalho                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea(cArqTra)
DbCloseArea()
cDelArq:=cArqTra+".DBF"
Ferase(cDelArq)
cDelArq:=cArqTra1+".CDX"
Ferase(cDelArq)



//Msgalert("Processo Concluido")

//fClose(nHdl)

//winexec ("cmd /c start " + alltrim(cArq))

Return

// Programa...: Showtrb
// Autor......: Robert Koch
// Data.......: 21/06/2003
// Cliente....: Generico
// Descricao..: Visualizacao de arquivo em browse.
// Parametros.: _sAlias  -> alias do arquivo a exibir
//              _sMsg    -> Mensagem a ser mostrada no titulo da janela.
//              _aCampos -> vetor com o nome dos campos a exibir. Se nao
//                          informado, mostra todos os campos
//
// Historico de alteracoes:
// 13/07/2005 - Robert - Perdia filtro anterior do arquivo.
// 09/08/2005 - Robert - Implementada rotina de edicao do arquivo.
// 17/08/2005 - Robert - Eliminacao da include rwmake.ch
// 13/07/2010 - Robert - Criado botao de exportacao para Excel
// 22/11/2010 - Robert - Verifica se tem interface com o usuario antes de executar a rotina.
// 16/09/2011 - Robert - Nao editava os campos corretos quando recebia array de campos a mostrar.
//

#include "protheus.ch"   // Habilitar para versao 8.11 e superiores

// --------------------------------------------------------------------------
user function RH_ShowTRB (_sAlias, _sMsg, _aCampos)
local _aCpos      := {}
local _aEstrut    := {}
local _nCampo     := 0
local _oShowTrb   := NIL
local _nIndOrig   := (_sAlias) -> (indexord ())
local _sFiltrAnt  := (_sAlias) -> (dbfilter ())
local _sChave     := space (100)
local _sFiltro    := space (100)
local _aArea      := getarea ()
local _nIndice    := 0
local _aIndices   := {}

//u_logIni ()
if type ("oMainWnd") != "O"  // Se nao tem interface com o usuario
	u_help ("Funcao " + procname () + " nao pode ser executada sem interface com o usuario.")
	return
endif

_sMsg := iif (_sMsg == NIL, "", _sMsg)

if select (_sAlias) == 0
	msgalert (procname () + ": alias '" + _sAlias + "' nao existe.")
	return
endif

if _sAlias == NIL
	msgAlert ("Funcao _ShowTrb: informe o alias do arquivo a visualizar.")
	return
endif

// Monta lista de campos a visualizar
if _aCampos == NIL
	_aEstrut = (_sAlias) -> (dbstruct ())
	for _nCampo = 1 to len (_aEstrut)
		aadd (_aCpos, {_aEstrut [_nCampo, 1], _aEstrut [_nCampo, 1]})
	next
else
	for _nCampo = 1 to len (_aCampos)
		//         aadd (_aCpos, {_aCampos [_nCampo], _aCampos [_nCampo]})
		aadd (_aCpos, {_aCampos [_nCampo, 1], _aCampos [_nCampo, 1]})
	next
endif

// Monta lista de indices (quero fazer um combo box depois...)
_nIndice = 1
_aIndices = {}
do while ! empty (indexkey (_nIndice))
	aadd (_aIndices, cValToChar (_nIndice) + " - " + indexkey (_nIndice))
	_nIndice ++
enddo
_nIndice = _nIndOrig

define MSDialog _oShowTrb from 0,0 to oMainWnd:nClientHeight - 30 , oMainWnd:nClientwidth - 10 of oMainWnd pixel title "Arquivo " + _sAlias + " " + _sMsg
(_sAlias) -> (dbgotop ())
_oBrwTrb := IW_Browse (0, 0, (_oShowTrb:nClientHeight / 2 - 60), (_oShowTrb:nClientWidth / 2), _sAlias, "", "", _aCpos)
TSay ():New (_oShowTrb:nClientHeight / 2 - 55, 5,   {||"Indice:"},    _oShowTrb, "",  ,     .F.,   .F.,    .F.,  .T.)  // Para mais opcoes veja include protheus.ch
TSay ():New (_oShowTrb:nClientHeight / 2 - 55, 60,  {||indexkey ()},  _oShowTrb, "",  ,     .F.,   .F.,    .F.,  .T.)  // Para mais opcoes veja include protheus.ch
TSay ():New (_oShowTrb:nClientHeight / 2 - 42, 5,   {||"Filtro:"},    _oShowTrb, "",  ,     .F.,   .F.,    .F.,  .T.)  // Para mais opcoes veja include protheus.ch
TSay ():New (_oShowTrb:nClientHeight / 2 - 55, 200, {||"Pesquisar:"}, _oShowTrb, "",  ,     .F.,   .F.,    .F.,  .T.)  // Para mais opcoes veja include protheus.ch
@ _oShowTrb:nClientHeight / 2 - 57, 35  get _oGetInd    var _nIndice size 20,  8 of _oShowTrb pixel valid _Indice (_nIndice)
@ _oShowTrb:nClientHeight / 2 - 45, 35  get _oGetFiltro var _sFiltro size 100, 8 of _oShowTrb pixel valid _Filtra (_sFiltro)
@ _oShowTrb:nClientHeight / 2 - 57, 230 get _oGetChave  var _sChave  size 100, 8 of _oShowTrb pixel valid _Pesquisa (_sChave)
TButton ():New(_oShowTrb:nClientHeight / 2 - 55, _oShowTrb:nClientWidth / 2 - 100, "Set deleted on",  _oShowTrb, {|| _SetDel ("ON")},  40, 10,,,, .T.)
TButton ():New(_oShowTrb:nClientHeight / 2 - 40, _oShowTrb:nClientWidth / 2 - 100, "Set deleted off", _oShowTrb, {|| _SetDel ("OFF")}, 40, 10,,,, .T.)
TButton ():New(_oShowTrb:nClientHeight / 2 - 55, _oShowTrb:nClientWidth / 2 - 50,  "Excel", _oShowTrb, {|| U_Trb2XLS (_sAlias)}, 40, 10,,,, .T.)
SButton():New (_oShowTrb:nClientHeight / 2 - 40, _oShowTrb:nClientWidth / 2 - 50,  1, {|| _oShowTrb:End ()},, .T.)
_oBrwTrb:oBrowse:bLDblClick := {|| _edita (_aCpos)}
activate msdialog _oShowTrb centered

set order to (_nIndOrig)
set filter to &(_sFiltrAnt)
set deleted on
restarea (_aArea)
//u_logFim ()
return



// --------------------------------------------------------------------------
static function _SetDel (_sQueFazer)
if _sQueFazer == "ON"
	set deleted on
else
	set deleted off
endif
_oBrwTrb:oBrowse:Refresh ()
return



// --------------------------------------------------------------------------
static function _Indice (_nIndice)
if empty (indexkey (_nIndice))
	msgalert ("Indice nao existe")
	return
endif
set order to (_nIndice)
_oGetInd:Refresh ()
_oBrwTrb:oBrowse:Refresh ()
return .T.



// --------------------------------------------------------------------------
static function _Filtra (_sFiltro)
set filter to &(_sFiltro)
_oBrwTrb:oBrowse:Refresh ()
return .T.



// --------------------------------------------------------------------------
static function _Pesquisa (_sChave)
dbseek (_sChave, .T.)
_oBrwTrb:oBrowse:Refresh ()
return .T.



// --------------------------------------------------------------------------
// Abre celula para edicao. Como esta classe nao possui os metodos lEditCol e
// nem lEditCell (ateh a versao 8.11), fiz um get na posicao correspondente.
// Funcao montada c/exemplo do prog. PSAL.PRW de Cristina Ogura (Microsiga SP)
static function _Edita (_aCpos)
//   local _sCampo  := FieldName (_oBrwTrb:oBrowse:nColPos)
local _sCampo  := _aCpos [_oBrwTrb:oBrowse:nColPos, 1]
local _xVar    := &(_sCampo)
local _oDlg    := NIL
local _oBtn    := NIL
local _sPict   := ""
local _aEstrut := dbstruct ()
local _nCampo  := ascan (_aEstrut, {|_aVal| _aVal [1] == _sCampo})
local _xValAnt := (alias ()) -> &(_sCampo)

// Monta picture conforme o campo sendo lido
do case
	case valtype (&(_sCampo)) == "N"
		if _aEstrut [_nCampo, 4] > 0
			_sPict = padl ("." + replicate ("9", _aEstrut [_nCampo, 4]), _aEstrut [_nCampo, 3], "9")
		else
			_sPict = replicate ("9", _aEstrut [_nCampo, 3])
		endif
	case valtype (&(_sCampo)) == "C"
		_sPict = ""
	case valtype (&(_sCampo)) == "D"
		_sPict = "@D"
endcase

// Obtem as coordenadas da celula (lugar onde a janela de edicao deve ficar)
oRect := tRect():New(0,0,0,0)
_oBrwTrb:oBrowse:GetCellRect(_oBrwTrb:oBrowse:nColPos,,oRect)
aDim  := {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}

// Monta dialogo de tamanho 0, para ter onde colocar o get.
DEFINE MSDIALOG _oDlg OF _oBrwTrb:oBrowse:oWnd FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL

// Gera get sobre a celula, dando a impressao que a mesma estah sendo editada.
@ 0,0 GET oGet1 VAR _xVar SIZE 0,0 OF _oDlg picture _sPict PIXEL
oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )

// Botao de tamanho 0 para pegar o 'enter'.
@ 0, 0 BUTTON _oBtn PROMPT "ze" SIZE 0,0 OF _oDlg
_oBtn:bGotFocus := {|| _oDlg:nLastKey := VK_RETURN, _oDlg:End(0)}
ACTIVATE MSDIALOG _oDlg ON INIT _oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])

// Grava o novo valor no arquivo.
reclock (alias (), .F.)
&(_sCampo) := _xVar
msunlock ()
u_log ("RECNO", transform ((alias ()) -> (recno ()), "9999999999"), "campo", _sCampo, "Valor anterior:", _xValAnt, "novo valor:", _xVar)

// Atualiza o browse em tela.
_oBrwTrb:oBrowse:Refresh ()
return



//ADICIONAL DE INTERVALO MATRIZ


// ADICIONAL INTERVALO

User Function RH_ADCMTZ()

cPerg:=Padr("ADCINT",Len(SX1->X1_GRUPO))
_ValidPerg()

Pergunte(cPerg,.T.)

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Adicional de Intervalo Matriz"
@ 015, 002 To 080, 248
@ 025, 023 Say "Este Programa Tem Como Objetivo Calcular o Adicional de Intervalo"
@ 040, 023 Say "Stadtbus - MATRIZ"
@ 055, 023 Say ""
@ 070, 023 Say ""
@ 100, 160 BmpButton Type 1 Action (Processa({||_GeraIntMtz()},"Processando ..."),oDlg1:End())
@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
ACTIVATE DIALOG oDlg1 centered

Return

Static Function _GeraIntMtz

_Fim := CHR(13)+CHR(10)       // Caracter(es) para final de linha
cArq   := "C:\temp\adicionalinterMatriz.csv"
nHdl   := fCreate(cArq)
_cLin := " "


_sQuery :=" SELECT * "
_sQuery +=" FROM " + retsqlname ("SRA") + " SRA"
_sQuery +=" WHERE D_E_L_E_T_ <> '*'" 
_sQuery +=" AND RA_SITFOLH <> 'D'"
_sQuery +=" AND RA_CC IN ('20222','20204','20250')"
_sQuery +=" AND RA_MAT BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_sQuery +=" AND RA_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"

tcquery _sQuery new alias _TRB2

dbSelectArea("_TRB2")
DbGoTop()

While !Eof()

    _ramat:=_trb2->ra_mat
    RH_INTERMAT(_ramat)


	DbSelectArea("_TRB2")
	DbSkip()
EndDo

Msgalert("Processo Concluido")

fClose(nHdl)

winexec ("cmd /c start " + alltrim(cArq))

Return


Static Function RH_INTERMAT()


aCampos := {}
AADD(aCampos,{"FILIAL"  ,"C",6,0})
AADD(aCampos,{"MAT"  ,"C",6,0})
AADD(aCampos,{"DDATA"  ,"D",08,0})
AADD(aCampos,{"HORA"  ,"N",15,02})
AADD(aCampos,{"_RECNO"  ,"N",10,0})
AADD(aCampos,{"ORDEM"  ,"C",2,0})
AADD(aCampos,{"NUMERO"  ,"C",2,0})
AADD(aCampos,{"QUANT"  ,"N",2,0})

cArqTra := CriaTrab(aCampos)
DbUseArea( .T.,, cArqTra,cArqTra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7)+"1"

DbSelectArea(cArqTra)
//Index on ORDEM+ALLTRIM(_RECNO) to &cArqTra1
//Index on ORDEM+ALLTRIM(STR(_RECNO)) to &cArqTra1    
Index on ORDEM+STRZERO(_RECNO,10) to &cArqTra1

_sQuery :=" SELECT P8_FILIAL,P8_DATA, P8_MAT,P8_HORA,P8_ORDEM,R_E_C_N_O_ "
_sQuery +=" FROM " + retsqlname ("SP8") + " SP8"
_sQuery +=" WHERE D_E_L_E_T_ <> '*'
_sQuery +=" AND P8_MAT = '" + _ramat + "'"
_sQuery +=" AND P8_FILIAL BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_sQuery +=" AND P8_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
_sQuery +=" AND P8_ORDEM <> ''"
//_sQuery +=" AND P8_TIPOREG <> 'O'"
_sQuery +=" AND P8_TPMCREP <> 'D'
//_sQuery +=" ORDER BY  P8_FILIAL,P8_MAT,P8_DATA,P8_ORDEM,R_E_C_N_O_
_sQuery +=" ORDER BY  P8_FILIAL,P8_MAT,P8_DATA,P8_ORDEM,P8_HORA

tcquery _sQuery new alias _TRB1

dbSelectArea("_TRB1")
DbGoTop()

MATANT := "000000"

While !Eof()
	
	
	If _trb1->p8_mat+_trb1->p8_ordem <> MATANT
		_Numero:="00"
	Endif
	
	_nFilial:=_trb1->P8_FILIAL
	_cMat   :=_trb1->p8_mat
	_dData  := stod(_trb1->p8_data)
	_nHoras := fConvHr(_trb1->p8_hora,'D') // _trb1->p8_hora
	_Recno  := recno()
	_Ordem  := _trb1->p8_ordem
	_NUMERO := soma1(_numero)
	
	
	
	IF _NUMERO$('02*03*04*05')
		
		DbSelectArea(cArqTra)
		reclock(cArqTra,.t.)
		
		FILIAL :=_nFilial
		MAT    :=_cMat
		DDATA  :=_dData
		HORA   :=_nHoras
		_RECNO :=_Recno
		ORDEM  :=_Ordem
		NUMERO :=_NUMERO
		MsUnlock()
		
	ENDIF
	
	//    msgalert("aqui")
	
	//	_cLin+= FILIAL+";"+MAT+";"+dtos(DDATA)+";"+ALLTRIM(strtran(STR(VALOR),".",","))+";"+_Fim
	
	//	fWrite(nHdl,_cLin,Len(_cLin))
	//	_cLin:= " "
	
	//Endif
	
	
	DbSelectArea("_TRB1")
	MATANT := _trb1->p8_mat+_trb1->p8_ordem
	DbSkip()
EndDo

//msgalert(stod(_ddata))

_trb1 -> (dbclosearea ())

DbSelectArea(cArqTra)
DbGotop()
//u_RH_showtrb(cARQTRA)

_Valor2e:= 0
_Valor1s:= 0
_Valor3s:= 0
_Valor4:= 0
_Inter3s:= 0
_Inter3e:= 0
_Valtotg:=0
DDATAANT := CTOD("  /  /  ")
MATOUTRA := MAT
While !Eof()
	
	
	If DDATA <> DDATAANT
//		If ((_Valor2e - _Valor1s) - 4) > 0 .or. ((_Inter3s - _Inter3e) - 4) > 0
//		If ((_Valor2e - _Valor1s)  + (_Inter3s - _Inter3e)) > 4
		If (_Valor2e - _Valor1s) > 0 .or. (_Inter3s - _Inter3e) > 0
			
		   _Valor3s:= (_Valor2e - _Valor1s)
		   
		   If (_Inter3s - _Inter3e) < 0  //zero as variaveis porque tericoamente nใo existiu 2 intervalos
		      _Valor4s:= 0
              _Inter3s:= 0
              _Inter3e:= 0	
		   Else
		      _Valor4s:= (_Inter3s - _Inter3e)
		   Endif
		      
		   If ((_Valor3s + _Valor4s)-4) < 0  //se o valor apurado for menor que 4 horas nใo existe o porque demonstrar
		       _Valtotg:=0
		   Else    
		   _Valtotg:=((_Valor3s + _Valor4s)-4) 
		   Endif
		      
            _xF:=FILIAL
            _cM:=MAT
            _d:=DDATAANT

			_cLin+= FILIAL+";"+MAT+";"+dtos(DDATAANT)+";"+ALLTRIM(strtran(STR(_Valor2e),".",","))+";"+ALLTRIM(strtran(STR(_valor1s),".",","))+";"+ALLTRIM(strtran(STR(_Valor3s),".",","))+";"+ALLTRIM(strtran(STR(_Inter3s),".",","))+";"+ALLTRIM(strtran(STR(_Inter3e),".",","))+";"+ALLTRIM(strtran(STR(_Valor4s),".",","))+";"+ALLTRIM(strtran(STR(_Valtotg),".",","))+";"+_Fim
			

			fWrite(nHdl,_cLin,Len(_cLin))
			_cLin:= " "
			
            //implemento a tabela SPC de apontamentos, para atender a impressao do adicional no espelho do ponto
            // INDICE 1 - PC_FILIAL+PC_MAT+PC_PD+DTOS(PC_DATA)+PC_TPMARCA+PC_CC+PC_DEPTO+PC_POSTO+PC_CODFUNC
              DbSelectArea("SPC")
              DbSEtOrder(1)
              DbSeek(_xF+_cM+"127"+DTOS(_d),.F.)
              
              If Found()
   				//msgalert("achei")
				RecLock("SPC",.F.)
				DbDelete()
				MsUnLock()
              Endif
              
				RecLock('SPC',.T.)
				SPC->PC_FILIAL  := _xF
				SPC->PC_MAT     := _cM
				SPC->PC_DATA    := _d
				SPC->PC_PD      := '127'
				SPC->PC_QUANTC  := fConvHr(_Valtotg,'H')       
                SPC->PC_CC      := POSICIONE("SRA",1,_xF+_cM,"RA_CC")
				SPC->(MsUnLock())
			

			_Valor2e:= 0
			_Valor1s:= 0
            _Inter3s:= 0
            _Inter3e:= 0
            _Valor3s:= 0
            _Valor4s:= 0

		Endif
	Endif
	
	
	
	If NUMERO = '03'
		_Valor2e:= HORA
	Endif
	
	If NUMERO = '02'
		_Valor1s:= HORA
	Endif
	
	If NUMERO = '04'
		_Inter3e:= HORA
	Endif
	
	If NUMERO = '05'
		_Inter3s:= HORA
	Endif

	DbSelectArea(cArqTra)
	DDATAANT := DDATA
//	MATOUTRA := MAT
	DbSkip()
EndDo


//-------------------------------------------
//ณ Deleta o Arquivo de Trabalho                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea(cArqTra)
DbCloseArea()
cDelArq:=cArqTra+".DBF"
Ferase(cDelArq)
cDelArq:=cArqTra1+".CDX"
Ferase(cDelArq)



//Msgalert("Processo Concluido")

//fClose(nHdl)

//winexec ("cmd /c start " + alltrim(cArq))

Return

User Function _limiQuinq()

If SRA->RA_SINDICA $ "02*04*09*10*08" .and. SRA->RA_ADMISSA > CTOD("01/06/2014") .and. SRA->RA_SALARIO > 12.70 .and. SRA->RA_CATFUNC == 'H'
   
   NADTSERV := 2793.21 
   
ElseIf SRA->RA_SINDICA $ "02*04*09*10*08" .and. SRA->RA_ADMISSA > CTOD("01/06/2014") .and. SRA->RA_SALARIO > 2793.21 .and. SRA->RA_CATFUNC == 'M'
   
   NADTSERV := 2793.21 
Endif

Return NADTSERV                                                                                                                                                                                                                                                       


                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                          

