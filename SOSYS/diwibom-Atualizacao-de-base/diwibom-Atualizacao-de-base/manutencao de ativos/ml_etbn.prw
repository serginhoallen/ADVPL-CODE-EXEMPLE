#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PrtNfeSef ³ Autor ³Claudio H. Ferreira    ³ Data ³04.07.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ml_etbn ()

local _sComando := ""
local _nHdl     := 0   // "Handle" para arquivo
Local _cCmd		:= ""
Local _cArquivo  := "etibn.txt"
local _nEtq := 1
private cPerg   := PADR("MLETBN", LEN(SX1->X1_GRUPO), " ")

ValidPerg ()
Pergunte(cPerg,.T.)
// Enquanto o usuario confirmar os parametros, imprime.
//do while pergunte (cPerg, .T.)
cQuery := "SELECT T9_CODBEM, T9_DTCOMPR"
cQuery += "  FROM "+RetSQLName("ST9")+" ST9 "
cQuery += " WHERE ST9.T9_FILIAL  = '"+xfilial("ST9")+"' "
cQuery += "   AND ST9.D_E_L_E_T_ = '' "
cQuery += "   AND ST9.T9_CODBEM BETWEEN '"+mv_par01+"' AND '"+ mv_par02+"' "
cQuery += "   AND ST9.T9_DTCOMPR >= '"+DTOS(mv_par03)+"' AND ST9.T9_DTCOMPR <= '"+ DTOS(mv_par04)+"' "
cQuery += " ORDER BY ST9.T9_CODBEM "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"TRB",.f.,.f.)

DbSelectArea("TRB")


nHdl := fCreate(_cArquivo)
If nHdl==-1
	#IFDEF WINDOWS
		MsgAlert("Arquivo de nome "+_cArquivo+" nao pode ser executado! ","Atencao!")
	#ENDIF
	Return
Endif


while !(EOF())
	// Montagem da etiqueta com EPL-Eltron's Programming Language.
	
		_sComando := chr (13) + chr (10)
		_sComando += "N" + chr (13) + chr (10)  // Limpa o buffer da impressora
		_sComando += "ZT" + chr (13) + chr (10)  // 'De pe' para a impressora
		_sComando += "R0,0" + chr (13) + chr (10)  // Zera coordenadas
		_sComando += "D15" + chr (13) + chr (10)  // Densidade / temperatura: de 1 a 15 (default 10)
		_sComando += "Q200,24" + chr (13) + chr (10)  // Tamanho da etiq.: altura etq. / altura picote, em dots (1 mm = 8 dots)
		_sComando += 'A055,020,0,4,1,1,N,"BEM: '+alltrim(TRB->T9_CODBEM)+'"' + chr (13) + chr (10)
		_sComando += 'A040,020,1,4,1,1,N,"DIWIBOM"' + chr (13) + chr (10)
		_sComando += 'A055,055,0,4,1,1,N,"DT COMP.: '+DtoC( StoD( TRB->T9_DTCOMPR) )+'"' + chr (13) + chr (10)
		_sComando += 'B150,120,0,2,3,3,50,B,"'+alltrim(TRB->T9_CODBEM)+'"' + chr (13) + chr (10)
		
	TRB->(dbskip())
	
	if !(EOF()) 
		_sComando += 'A485,020,0,4,1,1,N,"BEM: '+alltrim(TRB->T9_CODBEM)+'"' + chr (13) + chr (10)   
		_sComando += 'A470,020,1,4,1,1,N,"DIVIBOM"' + chr (13) + chr (10)
		_sComando += 'A485,055,0,4,1,1,N,"DT COMP.: '+DtoC( StoD( TRB->T9_DTCOMPR) )+'"' + chr (13) + chr (10)
		_sComando += 'B570,120,0,2,3,3,50,B,"'+alltrim(TRB->T9_CODBEM)+'"' + chr (13) + chr (10)
	endif
		_sComando += "P1" + chr (13) + chr (10)  // Imprime o buffer da impressora em uma etiqueta
		_sComando += "N" + chr (13) + chr (10)  // Limpa o buffer da impressora
	
	If fWrite(nHdl,_sComando,Len(_sComando)) != Len(_sComando)
		MsgAlert("Ocorreu um erro na gravacao do arquivo " + _cArquivo,"Atencao!")
	Endif
	_sComando :=""
	TRB->(dbskip())
enddo
fclose (nHdl)
TRB->(dbclosearea())

//2013 - _cCmd := "COMMAND.COM /C \\172.16.1.241\totvs\erp\protheus10\protheus_data\ML_ETBN.bat"
//_cCmd := "COMMAND.COM /C \\172.16.1.249\totvs\erp\protheus11\protheus_data\ML_ETBN.bat"
_cCmd := "COMMAND.COM /C \\172.16.1.249\totvs\erp\protheus12\protheus_data\ML_ETBN.bat"
WinExec(_cCmd)


return
// --------------------------------------------------------------------------
// Cria Perguntas no SX1
static function validperg()
local _cAlias := Alias ()
local _aRegs  := {}
local _i      := 0
local _j      := 0

//           GRUPO  ORDEM PERGUNT                 PERSPA PERENG VARIAVL   TIPO TAMANHO DECIMAL PRESEL GSC  VALID               VAR01       DEF01        DEFSPA1 DEFENG1 CNT01 VAR02 DEF02     DEFSPA2 DEFENG2 CNT02 VAR03 DEF03 DEFSPA3 DEFENG3 CNT03 VAR04 DEF04 DEFSPA4 DEFENG4 CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05 F3     GRPSXG
AADD(_aRegs,{cPerg, "01", "Bem Incial         ?", "",    "",    "mv_ch1", "C", 08,     0,      0,     "G", "",                 "mv_par01", "",          "",     "",     "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "ST9",    ""})
AADD(_aRegs,{cPerg, "02", "Bem Final          ?", "",    "",    "mv_ch2", "C", 08,     0,      0,     "G", "",                 "mv_par02", "",          "",     "",     "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "ST9",    ""})
AADD(_aRegs,{cPerg, "03", "Data de Compra de  ?", "",    "",    "mv_ch3", "D", 08,     0,      0,     "G", "",                 "mv_par03", "",          "",     "",     "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",    ""})
AADD(_aRegs,{cPerg, "04", "Data de Compra Até ?", "",    "",    "mv_ch4", "D", 08,     0,      0,     "G", "",                 "mv_par04", "",          "",     "",     "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "", ""})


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
do while ! eof () .and. x1_grupo == Alltrim(cPerg)
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo
DbSelectArea (_cAlias)
Return
