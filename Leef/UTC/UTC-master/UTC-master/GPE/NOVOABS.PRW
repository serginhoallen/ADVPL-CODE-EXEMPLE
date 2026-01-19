#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function RH_NOVOABS()        // incluido pelo assistente de conversao do AP5 IDE em 07/12/01

	_cAlias:=Alias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cString :="SRA"
	cDesc1  :=" Este programa tem como objetivo, a Impressao do Relatorio"
	cDesc2  :=" de absenteismo                                           "
	cDesc3  :=" "
	tamanho :="G"
	aReturn :={ "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
	aLinha  :={ }
	nLastKey:=0
	cPerg   := Padr("RELABXK",Len(SX1->X1_GRUPO))
	titulo  :="Relatorio Absenteismo"
	wnrel   :="RELABS"
	nTipo   :=0
	nTamNf  :=32

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	titulo := "Relacao Absenteismo"
	cabec1 := "Matricula Nome do Funcionario      "
	cabec2 := "                                   "
	*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
	*****                1         2         3         4         5         6         7         8         9         10        11        12
	*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


	ValidPerg()
	Pergunte(cPerg,.F.)      // Pergunta no SX1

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

	#IFDEF WINDOWS
		RptStatus({|| RptDetail()})// Substituido pelo assistente de conversao do AP5 IDE em 27/10/01 ==>    RptStatus({|| Execute(RptDetail)})
		Return
		// Substituido pelo assistente de conversao do AP5 IDE em 27/10/01 ==>    Function RptDetail
Static Function RptDetail()
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa  regua de impressao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
_xValor1:=0
_xTotal:=0
_xTotalge:=0
_xTotal2:=0
_xtotpro:=0
_xtotsal:=0
_xtothex:=0
_xtotpro1:=0
_xtotsal1:=0
_xtothex1:=0
_xTotalge1:=0
_cMatAnt:=""
_xTotPd:=0
_cPDAnt:=""
_primVez := "S"
_cMat:= ' '
_TOTAFA:=0
_afaccH := 0
_afaccD :=0
_FIM:=CHR(13)+CHR(10)
_cLin:='FILIAL;MATRICULA;NOME;CGC;CATFUNC;SITUACAO;TURNO;HORAS PREV;HORAS REAL;HORAS NAO TRABALHADAS;HORAS UTEIS;HORAS NAO UTEIS;H EXTRAS;DIAS AFAST;DIAS UTEIS AFAST;DIAS NAO UTEIS AFAST;ADMISSAO;DEMISSAO'+CRLF
//cArq:=alltrim(MV_PAR01)

cArq   := "C:\TEMP\ABSENTEISMO.CSV"
nHdl   := fCreate(cArq)


//_NtotNaoUteis:=NaozDiasUteis(mv_par07,mv_par08)

//msgalert(_totdiastrab)
//msgalert(_NtotNaoUteis)

cQuery := "SELECT * FROM " + RetSqlName('SRA') +" SRA "
cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
cQuery += " AND RA_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
cQuery += " AND RA_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
cQuery += " AND RA_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
//cQuery += " AND RA_SITFOLH <> 'D'"
//cQuery += " AND (RA_DEMISSA = ' ' OR  RA_DEMISSA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "')"
cQuery += " AND (RA_DEMISSA = ' ' OR RA_DEMISSA > '" + dtos(MV_PAR08) + "'"
cQuery += " OR  RA_DEMISSA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "')"
cQuery += " AND RA_ADMISSA <= '" + dtos(MV_PAR08) + "'"
cQuery += " AND RA_CATFUNC IN ('H','M')
cQuery += " ORDER BY RA_FILIAL, RA_MAT"
tcquery cQuery new alias _trb10

_trb10 -> (dbgotop ())

Do While !eof()

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	If _TRB10->RA_ADMISSA > dtos(MV_PAR07)
		_totdiastrab:=zDiasUteis(STOD(_TRB10->RA_ADMISSA),mv_par08)
	else
		_totdiastrab:=MV_PAR10
	ENDIF

	If _TRB10->RA_SITFOLH == 'D'.and. (STOD(_TRB10->RA_DEMISSA) <= MV_PAR08 .or. EMPTY(_TRB10->RA_DEMISSA))
		_totdiastrab:=zDiasUteis(MV_PAR07,STOD(_TRB10->RA_DEMISSA))
	ENDIF
	

//msgalert(_totdiastrab)

// AFASTAMENTOS
	_DIASAFAST:= 0
//ABONOS
	_ABONOS:= 0
//HORAS EXTRAS
	_HREXTRA:= 0
//HORAS NAO TRABALADAS
	_HRFALTA:= 0
//Horas Previstas
	_HRPREV:= 0
//Horas Realizadas
	_HRREAL:= 0

	_hrturno:=_HrDIA()

// AFASTAMENTOS
	_DIASAFAST:=_BuscaAfa(_TRB10->RA_MAT)
//ABONOS
	_ABONOS:=_BuscaAbo(_TRB10->RA_MAT)
//HORAS EXTRAS
	_HREXTRA:=_BuscaHex(_TRB10->RA_MAT)
//HORAS NAO TRABALADAS
	_HRFALTA:=_FalBusca(_TRB10->RA_MAT)
//Horas Previstas
	_HRPREV:=_HRPREV(_TRB10->RA_MAT)
//Horas Realizadas
	_HRREAL:=_HRREAL(_TRB10->RA_MAT)
//dias uteis trabalhados
//	_Duteis:=(zDiasUteis(mv_par07, mv_par08) * _hrturno)
	_Duteis:=(MV_PAR10 * _hrturno)
//dias nao uteis
	_Dnaoutil:=(MV_PAR11 *_hrturno)
	If _TRB10->RA_ADMISSA > dtos(MV_PAR07)
		_Dnaoutil:=NaozDiasUteis(STOD(_TRB10->RA_ADMISSA),mv_par08)*_hrturno
		_Duteis:=zDiasUteis(STOD(_TRB10->RA_ADMISSA),mv_par08) * _hrturno
	ENDIF

	If _TRB10->RA_SITFOLH == 'D' .and. (STOD(_TRB10->RA_DEMISSA) <= MV_PAR08 .or. EMPTY(_TRB10->RA_DEMISSA))
		_Dnaoutil:=NaozDiasUteis(MV_PAR07,STOD(_TRB10->RA_DEMISSA))*_hrturno
		_Duteis:=zDiasUteis(MV_PAR07,STOD(_TRB10->RA_DEMISSA)) * _hrturno
	ENDIF

	//HORAS REALIZADAS

	//msgalert(_hrprev)
	//msgalert(_hrfalta)
	//msgalert(_diasafast)
	//msgalert(_hrturno)
//	_nreal:=(_HRPREV-_HRFALTA - (_Diasafast * _hrturno))
	_111:=0
	_111:=_BuscaUtAfast(_TRB10->RA_MAT)

	_nreal:=(_HRPREV-_HRFALTA - (_111[1] * _hrturno))

	_admdata:=DTOC(STOD(_TRB10->RA_ADMISSA))
	_demdata:=DTOC(STOD(_TRB10->RA_DEMISSA))
	//msgalert(_admdata)
	//msgalert(dtoc(stod(_TRB10->RA_DEMISSA)))

//If _DIASAFAST > 25 
//	_cLin+=_TRB10->RA_FILIAL+";"+_TRB10->RA_MAT+";"+_TRB10->RA_NOMECMP+";"+_TRB10->RA_CC+";"+_TRB10->RA_CATFUNC+";"+_TRB10->RA_SITFOLH+";"+_TRB10->RA_TNOTRAB+";;;;;;;"+transform(_Diasafast,'@E 999')+CRLF//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
//Else 
	_cLin+=_TRB10->RA_FILIAL+";"+_TRB10->RA_MAT+";"+_TRB10->RA_NOMECMP+";"+_TRB10->RA_CC+";"+_TRB10->RA_CATFUNC+";"+_TRB10->RA_SITFOLH+";"+_TRB10->RA_TNOTRAB+";"+alltrim(str(_HrPrev))+";"+transform(_nreal,'@E 999.99')+";"+transform(_HrFalta,'@E 999.99')+";"+transform(_Duteis,'@E 999.99')+";"+transform(_Dnaoutil,'@E 999.99')+";"+transform(_HrExtra,'@E 999.99')+";"+transform(_111[3],'@E 999')+";"+transform(_111[1]*_hrturno,'@E 999.99')+";"+transform(_111[2]*_hrturno,'@E 999.99')+";"+DTOC(STOD(_TRB10->RA_ADMISSA))+";"+IIF (_TRB10->RA_DEMISSA <= DTOS(MV_PAR08),SUBSTR(_TRB10->RA_DEMISSA,7,2)+"/"+SUBSTR(_TRB10->RA_DEMISSA,5,2)+"/"+SUBSTR(_TRB10->RA_DEMISSA,1,4),"")+CRLF//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
//Endif
	fWrite(nHdl,_cLin,Len(_cLin))
	_cLin:= " "

	DBselectArea("_trb10")
	DbSkip()
ENDDO

_trb10 -> (dbclosearea ())



SetPrc(0,0)                              // (Zera o Formulario)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)

RETURN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()

	Local j := 0
	Local i := 0

	cAlias := Alias()

	Private aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","C.Custo De         ?","","","mv_ch3","C",9,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SI3",""})
	AADD(aRegs,{cPerg,"04","C.Custo Ate        ?","","","mv_ch4","C",9,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SI3",""})
	AADD(aRegs,{cPerg,"05","Matricula De       ?","","","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"06","Matricula Ate      ?","","","mv_ch6","C",6,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"07","Data De            ?","","","mv_ch7","D",8,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08","Data Ate           ?","","","mv_ch8","D",8,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"09","Categoria          ?","","","mv_ch9","C",8,0,0,"C","","mv_par09","Horista","","","","","Mensalista","","","","","Ambos","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"10","Dias Uteis         ?","","","mv_ch10","N",2,0,0,"C","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"11","Dias nao Uteis     ?","","","mv_ch11","N",2,0,0,"C","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
//HORAS DIARIAS

Static Function _HrDIA()
	_HrPrev:=0
//_totdiastrab:=zDiasUteis(mv_par07,mv_par08)

	cQuery := "SELECT (PJ_HRTOTAL - PJ_HRSINT1) AS PREVISTAS FROM " + RetSqlName('SPJ') +" SPJ "
	cQuery += " WHERE D_E_L_E_T_ <> '*'
	cQuery += " AND PJ_DIA = '3'
	cQuery += " AND PJ_TURNO = '" + _TRB10->RA_TNOTRAB + "'"
	tcquery cQuery new alias _trb1

	_Hrdia:=fconvhr(_TRB1->PREVISTAS,'D')

	_trb1 -> (dbclosearea ())

Return _Hrdia




//HORAS PREVISTAS

Static Function _HrPrev()
	_HrPrev:=0
//_totdiastrab:=zDiasUteis(mv_par07,mv_par08)

	cQuery := "SELECT (PJ_HRTOTAL - PJ_HRSINT1) AS PREVISTAS FROM " + RetSqlName('SPJ') +" SPJ "
	cQuery += " WHERE D_E_L_E_T_ <> '*'
	cQuery += " AND PJ_DIA = '3'
	cQuery += " AND PJ_TURNO = '" + _TRB10->RA_TNOTRAB + "'"
	tcquery cQuery new alias _trb1

	_HrPrev:=fCONVHR(_TRB1->PREVISTAS,'D') * _totdiastrab

	//msgalert(_trb1->previstas)
	//msgalert(_totdiastrab)
	///msgalert(_trb10->ra_tnotrab)

	_trb1 -> (dbclosearea ())

Return _HrPrev

//HORAS REALIZADAS

Static Function _Hrreal()
	_HrReal:=0
	cQuery := "SELECT * FROM " + RetSqlName('SRD') +" SRD "
	cQuery += " WHERE D_E_L_E_T_ <> '*'
	cQuery += " AND RD_MAT = '" + _TRB10->RA_MAT + "'"
	cQuery += " AND RD_DATARQ = '" + SUBSTR(DTOS(MV_PAR08),1,6) + "'"
	cQuery += " AND RD_PD = '009'
	cQuery += " ORDER BY RD_PD
	tcquery cQuery new alias _trb2

	_HrReal:=_TRB2->RD_HORAS

	_trb2 -> (dbclosearea ())

Return _HrReal

Static Function _FalBusca()
	_TOTAFAL:=0
	_cQuery := " SELECT PH_FILIAL,PH_MAT,SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
	_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
	_cQuery += " , " + RETSQLNAME ("SRA") + " SRA "
	_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
	_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_cQuery += " AND PH_MAT = '" + _TRB10->RA_MAT + "'"
	_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
	_cQuery += " AND PH_PD IN ('010','014')"
	//_cQuery += " AND PH_QTABONO = 0"
	_cQuery += " AND PH_FILIAL = RA_FILIAL"
	_cQuery += " AND PH_MAT = RA_MAT"
//	_cQuery += " AND RA_SITFOLH <> 'D'"
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
	_cQuery += " GROUP BY PH_FILIAL, RA_FILIAL,PH_MAT "
	TCQUERY _cQuery NEW ALIAS "_TRB6"

	_TOTAFAL:= _TRB6->TOTALPD
	_trb6 -> (dbclosearea ())

Return _TOTAFAL

Static Function _BuscaHex()
	_TOTAHEX:=0
	_cQuery := " SELECT PH_FILIAL,PH_MAT,SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
	_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
	_cQuery += " , " + RETSQLNAME ("SRA") + " SRA "
	_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
	_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_cQuery += " AND PH_MAT = '" + _TRB10->RA_MAT + "'"
	_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
	_cQuery += " AND PH_PD IN ('048','100','101','102','103','104','105','106','107','108','109','110','111')
	_cQuery += " AND PH_FILIAL = RA_FILIAL"
	_cQuery += " AND PH_MAT = RA_MAT"
//	_cQuery += " AND RA_SITFOLH <> 'D'"
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
	_cQuery += " GROUP BY PH_FILIAL, RA_FILIAL,PH_MAT "
	TCQUERY _cQuery NEW ALIAS "_TRB5"

	_TOTAHEX:= _TRB5->TOTALPD
	_trb5 -> (dbclosearea ())

Return _TOTAHEX

Static Function _BuscaAbo()
	_TOTALAB:= 0
	_cQuery := " SELECT PH_FILIAL,PH_MAT,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
	_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
	_cQuery += " , " + RETSQLNAME ("SRA") + " SRA "
	_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
	_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_cQuery += " AND PH_MAT = '" + _TRB10->RA_MAT + "'"
	_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
	_cQuery += " AND PH_PD IN ('010','014')"
	_cQuery += " AND PH_QTABONO > 0 "
	_cQuery += " AND PH_FILIAL = RA_FILIAL"
	_cQuery += " AND PH_MAT = RA_MAT"
//	_cQuery += " AND RA_SITFOLH <> 'D'"
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
	_cQuery += " GROUP BY PH_FILIAL, PH_FILIAL,PH_MAT "
	TCQUERY _cQuery NEW ALIAS "_TRB4"

	_TOTALAB:= _TRB4->TOTALAB
	_trb4 -> (dbclosearea ())

Return _TOTALAB

Static Function _BuscaAfa()

	_DURACAO :=0
	cQuery := "SELECT RA_FILIAL,RA_MAT,SUM(R8_DURACAO) AS DURACAO FROM " + RetSqlName('SRA') +" SRA, "+ RetSqlName('SR8') + " SR8"
	cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	cQuery += " AND SR8.D_E_L_E_T_ <> '*'
	cQuery += " AND RA_FILIAL = R8_FILIAL
	cQuery += " AND RA_MAT = R8_MAT
	cQuery += " AND R8_TIPOAFA <> '001'
//	cQuery += " AND RA_SITFOLH <> 'D'"
	cQuery += " AND (R8_DATAINI BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "'"
	cQuery += " OR R8_DATAFIM BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "')"
	cQuery += " AND R8_MAT = '" + _TRB10->RA_MAT + "'"
	cQuery += " GROUP BY RA_FILIAL,RA_MAT"

	TCQUERY cQuery NEW ALIAS "_TRB9"

	//_DESC:=POSICIONE("RCM",1,xFilial("RCM")+_TRB9->R8_TIPOAFA,"RCM_DESCRI")
	//_INI:=R8_DATAINI
	//_FIM:=R8_DATAFIM
	//MSGALERT(_INI)
	//MSGALERT(_FIM)
	_DURACAO:= 0 //_TRB9->DURACAO//datediffday(stod(_trb9->R8_DATAINI),stod(_trb9->R8_DATAFIM))//_TRB9->R8_DURACAO
	//_TIPOAFA:= substr(R8_DATAINI,7,2)+"/"+substr(R8_DATAINI,5,2)+"/"+substr(R8_DATAINI,1,4) + " - " + substr(R8_DATAFIM,7,2)+"/"+substr(R8_DATAFIM,5,2)+"/"+substr(R8_DATAFIM,1,4) + " - " + ALLTRIM(_DESC)

	//msgalert(cQuery)
	_trb9 -> (dbclosearea ())

	//TRATO LICENCA MATERNIDADE

	cQuery := "SELECT * FROM " + RetSqlName('SRA') +" SRA, "+ RetSqlName('SR8') + " SR8"
	cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	cQuery += " AND SR8.D_E_L_E_T_ <> '*'
	cQuery += " AND RA_FILIAL = R8_FILIAL
	cQuery += " AND RA_MAT = R8_MAT
	//cQuery += " AND R8_TIPOAFA IN ('004','006')
	//cQuery += " AND RA_SITFOLH = 'A'"
	cQuery += " AND (R8_DATAFIM > '" + DTOS(MV_PAR08) + "'"
	cQuery += " OR R8_DATAFIM = ' ')"
	cQuery += " AND R8_MAT = '" + _TRB10->RA_MAT + "'"
	//   cQuery += " GROUP BY RA_FILIAL,RA_MAT"
	TCQUERY cQuery NEW ALIAS "_TRB9"

	If !eof() .and. _TRB9->R8_DATAINI <= DTOS(MV_PAR08)

		//msgalert("Maternidade")

		If _trb9->r8_dataini < dtos(mv_par07)
			_DtIni:=mv_par07
		else
			_DtIni:=stod(_trb9->r8_dataini)
		Endif

		If _trb9->r8_datafim > dtos(mv_par08)
			_Dtfim:=mv_par08
		else
			_Dtfim:=stod(_trb9->r8_datafim)
		Endif

		IF empty(_trb9->r8_datafim)
			_Dtfim:=mv_par08
		endif

		_Diasafast:= datediffday(_DtIni,_DtFim)

		If _Diasafast > 0
			_DURACAO:=_Diasafast
		ENDIF
		//msgalert(_dtini)
		///msgalert(_dtfim)
		//msgalert(_DURACAO)
	ENDIF
	_trb9 -> (dbclosearea ())
Return _DURACAO


Static Function _AbonoBusca()

	_cQuery := " SELECT PH_FILIAL,PH_MAT,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
	_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
	_cQuery += " , " + RETSQLNAME ("SRA") + " SRA "
	_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
	_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_cQuery += " AND PH_MAT = '" + _TRB10->RA_MAT + "'"
	_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
	_cQuery += " AND PH_QTABONO > 0"
	_cQuery += " AND PH_FILIAL = RA_FILIAL"
	_cQuery += " AND PH_MAT = RA_MAT"
//	_cQuery += " AND RA_SITFOLH <> 'D'"
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
	_cQuery += " GROUP BY PH_FILIAL, RA_FILIAL,PH_MAT "
	TCQUERY _cQuery NEW ALIAS "_TRB6"

	_TOTAABO:= _TRB6->TOTALAB
	_trb6 -> (dbclosearea ())

Return _TOTAFAL

Static Function zDiasUteis(dDtIni, dDtFin)
	Local aArea    := GetArea()
	Local nDias    := 0
	Local dDtAtu   := sToD("")
	//Default dDtIni := dDataBase
	//Default dDtFin := dDataBase

	//Enquanto a data atual for menor ou igual a data final
	dDtAtu := dDtIni
	While dDtAtu <= dDtFin
		//Se a data atual for uma data Válida
		If dDtAtu == DataValida(dDtAtu)
			nDias++
		EndIf

		dDtAtu := DaySum(dDtAtu, 1)
	EndDo

	RestArea(aArea)
Return nDias


Static Function NaozDiasUteis(dDtIni, dDtFin)
	Local aArea    := GetArea()
	Local nDias    := 0
	Local dDtAtu   := sToD("")
	//Default dDtIni := dDataBase
	//Default dDtFin := dDataBase

	//Enquanto a data atual for menor ou igual a data final
	dDtAtu := dDtIni
	While dDtAtu <= dDtFin
		//Se a data atual for uma data Válida
		If dDtAtu <> DataValida(dDtAtu)
			nDias++
		EndIf

		dDtAtu := DaySum(dDtAtu, 1)
	EndDo

	RestArea(aArea)
Return nDias

Static Function _BuscaUtAfast(_cMat)

	_DURACAO :=0
	_Anaoutil:=0
	_Auteis:=0
	_adados:={}
	_totdaf:=0
	cQuery := "SELECT * FROM " + RetSqlName('SRA') +" SRA, "+ RetSqlName('SR8') + " SR8"
	cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	cQuery += " AND SR8.D_E_L_E_T_ <> '*'
	cQuery += " AND RA_FILIAL = R8_FILIAL
	cQuery += " AND RA_MAT = R8_MAT
	cQuery += " AND R8_TIPOAFA <> '001'
//	cQuery += " AND RA_SITFOLH <> 'D'"
	cQuery += " AND (R8_DATAINI BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "'"
	cQuery += " OR R8_DATAFIM BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "')"
	cQuery += " AND R8_MAT = '" + _cMat + "'"
	//cQuery += " GROUP BY RA_FILIAL,RA_MAT"

	TCQUERY cQuery NEW ALIAS "_TRB19"

	do while !eof()

	If stod(_trb19->r8_dataini) <= mv_par07
		_iini:=MV_PAR07
	else
		_iini:=STOD(_TRB19->R8_DATAINI)
	ENDIF

	If stod(_trb19->r8_datafim) >= mv_par08
		_fffim:=MV_PAR08
	else
		_fffim:=STOD(_TRB19->R8_DATAFIM)
	ENDIF
			

		_Anaoutil+=NaozDiasUteis(_iini,_fffim)
		_Auteis+=zDiasUteis(_iini,_fffim)

		_totdaf:=_Anaoutil+_Auteis

		DbSelectArea("_TRB19")
		DbSkip()

	enddo

	_trb19 -> (dbclosearea ())

Return ({_Auteis,_Anaoutil,_totdaf})




