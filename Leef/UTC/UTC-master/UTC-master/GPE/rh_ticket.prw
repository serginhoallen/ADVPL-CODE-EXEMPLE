#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"

User Function rh_ticket()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

	private aRadio := {"Efetivo","Safrista"}
	private nRadio := 1

	cPerg   :=Padr("EXP346",Len(SX1->X1_GRUPO))
	ValidPerg()
	Pergunte(cPerg,.F.)      // Pergunta no SX1


	@ 0  ,0   TO    280, 400 DIALOG oDlg1 TITLE "                      ***** GERACAO AQUIVOS *****"
	@ 16 ,36  TO    110, 170 TITLE "  Selecione um relatorio"
	@ 23 ,40  RADIO aRadio   VAR nRadio
	@ 120,50  BMPBUTTON TYPE 1 ACTION Continua()
	@ 120,090 BMPBUTTON TYPE 5 ACTION Pergunte("EXP346")
	@ 120,130 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
	ACTIVATE  DIALOG oDlg1 CENTERED

Return


// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function Continua
Static Function Continua()
	Close(oDlg1)
	Processa( {|| _GTicket() } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==>     Processa( {|| Execute(RunProc) } ) // Monta janela de percentual de processamento (Somente Windows) e chama a rotina RunProc()
Return

Static Function _GTicket()

	cArq:=alltrim(MV_PAR01)

	_nHdl = fcreate(cArq,0)
	cArq1   := "C:\TEMP\TICKET.CSV"
	nHdl1   := fCreate(cArq1)

	_nHdl1 = fcreate(cArq,0)
	cArq2   := "C:\TEMP\LOG.TICKET.CSV"
	nHdl2   := fCreate(cArq2)

	_xInicio:=""
	_xFIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
	_FIM:=CHR(13)+CHR(10)       // Caracteres para final de linha
	_cLIN:=""
	_xDelim:=";"
	_qteTotal:=0
	_nValor:=0


	//	CONTRATO
	//%	000013718916	%
	//	NOME DO USUÁRIO	CPF	DATA DE NASCIMENTO	CÓDIGO DE SEXO	VALOR	TIPO DE LOCAL ENTREGA	LOCAL DE ENTREGA	MATRÍCULA

	_cLin1:=" "+';'+"CONTRATO"+_Fim
	_cLin1+="%"+';'+"000013718916"+';'+"%"+_Fim
	_cLin1+=" "+';'+"NOME DO USUÁRIO"+';'+ "CPF"+';'+"DATA DE NASCIMENTO"+';'+"CODIGO DE SEXO"+';'+"VALOR"+';'+"TIPO DE LOCAL ENTREGA"+';'+"LOCAL DE ENTREGA"+';'+"MATRÍCULA"+_Fim
	_cLin1+=_Fim
	fWrite(nHdl1,_cLin1,Len(_cLin1))
	_cLin1:= " "


	If nRadio == 1

		_dInicio   :=dtos(firstday(ddatabase))
		_dFim      :=dtos(ultimodia(ddatabase))
		_dtIni      :=dtos(firstday(ddatabase))
		_dtFim      :=dtos(ultimodia(ddatabase))


		_cQuery := " SELECT * FROM " + RETSQLNAME ("SRA") + " SRA "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'"
		If mv_par12 == 1 //gero semente para demitidos
			_cQuery += " AND RA_SITFOLH <> 'A'"
			_cQuery += " AND RA_DEMISSA BETWEEN '"+ DTOS(MV_PAR13) +"' AND '"+ DTOS(MV_PAR14) +"'"
			_cQuery += " AND RA_VA_TNH = 'S'"
			_cQuery += " AND RA_MAT BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"'"
			_cQuery += " AND RA_FILIAL BETWEEN '"+ MV_PAR04 +"' AND '"+ MV_PAR05 +"'"
			_cQuery += " AND RA_PROCES = '" + mv_par06 + "'"
			If mv_par15 == 1
				_cQuery += " AND RA_CATFUNC = 'H'"
			eLSEiF MV_PAR15 == 2
				_cQuery += " AND RA_CATFUNC = 'M'"
			ELSE
				_cQuery += " AND RA_CATFUNC IN ('H','M')"
			ENDIF
			_cQuery += " ORDER BY RA_NOME"
		Else
			_cQuery += " AND RA_SITFOLH <> 'D'"
			_cQuery += " AND RA_VA_TNH = 'S'"
			_cQuery += " AND RA_MAT BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"'"
			_cQuery += " AND RA_FILIAL BETWEEN '"+ MV_PAR04 +"' AND '"+ MV_PAR05 +"'"
			_cQuery += " AND RA_PROCES = '" + mv_par06 + "'"
			_cQuery += " AND RA_ADMISSA <= '" + dtos(mv_par09) + "'"
			If mv_par15 == 1
				_cQuery += " AND RA_CATFUNC = 'H'"
			eLSEiF MV_PAR15 == 2
				_cQuery += " AND RA_CATFUNC = 'M'"
			ELSE
				_cQuery += " AND RA_CATFUNC IN ('H','M')"
			ENDIF
			_cQuery += " ORDER BY RA_NOME"
		Endif

		tcquery _cQuery new alias _trb

		_trb -> (dbgotop ())


		nProds  := RecCount()
		ProcRegua(nProds)

		If substr(_trb->ra_admissa,1,6) == substr(dtos(mv_par09),1,6)
			_cMat:=_trb->ra_mat
			_qteTotal:= Ceiling(((GETMV("MV_GPE002") / 30) * (mv_par09 - stod(_trb->ra_admissa)+1)))

		Else
			_qteTotal:= GETMV("MV_GPE002")
		Endif

		Do While !Eof()

			incproc()

			If substr(_trb->ra_admissa,1,6) == substr(dtos(mv_par09),1,6)
				_cMat:=_trb->ra_mat
				_qteTotal:= Ceiling(((GETMV("MV_GPE002") / 30) * (mv_par09 - stod(_trb->ra_admissa)+ 1)))
			Else
				_qteTotal:= GETMV("MV_GPE002")
			Endif

			//	NOME DO USUÁRIO	CPF	DATA DE NASCIMENTO	CÓDIGO DE SEXO	VALOR	TIPO DE LOCAL ENTREGA	LOCAL DE ENTREGA	MATRÍCULA

			//			_cLin1:=_trb->ra_filial+";"+_trb->ra_mat+";"+_trb->ra_nome+";"+alltrim(str(_qteTotal))+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
			_cLin1:="%"+';'+_trb->ra_nomecmp+";"+strzero(val(_trb->ra_cic),11,0)+";"+SUBSTR(_trb->ra_nasc,7,2)+"/"+SUBSTR(_trb->ra_nasc,5,2)+"/"+SUBSTR(_trb->ra_nasc,1,4)+';'+_trb->ra_sexo+';'+alltrim(str(_qteTotal))+";"+"FI"+';'+"132"+';'+strzero(val(_trb->ra_mat),6,0)+';'+DTOC(STOD(_TRB->RA_ADMISSA))+';'+DTOC(STOD(_TRB->RA_DEMISSA))+';'+_TRB->RA_CC+';'+"%"+";"+_Fim//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
			fWrite(nHdl1,_cLin1,Len(_cLin1))
			_cLin1:= " "


			DbSelectArea("_TRB")
			DBSkip()
		EndDo
		_TRB->(DBCLOSEAREA())

	Else

		_dInicio   :=dtos(firstday(ddatabase))
		_dFim      :=dtos(ultimodia(ddatabase))
		_dtIni     :=dtos(firstday(ddatabase))
		_dtFim     :=dtos(ultimodia(ddatabase))

		//admitidos no mes anterior calcular proporcinal 115/30 X dias do mes
		//considerar faltas sobre este valor
		_cQuery := " SELECT * FROM " + RETSQLNAME ("SRA") + " SRA "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'"
		If mv_par12 == 1 //gero semente para demitidos
			_cQuery += " AND RA_SITFOLH <> 'A'"
			_cQuery += " AND RA_DEMISSA BETWEEN '"+ DTOS(MV_PAR13) +"' AND '"+ DTOS(MV_PAR14) +"'"
			_cQuery += " AND RA_VA_TNH = 'S'"
			_cQuery += " AND RA_MAT BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"'"
			_cQuery += " AND RA_FILIAL BETWEEN '"+ MV_PAR04 +"' AND '"+ MV_PAR05 +"'"
			_cQuery += " AND RA_PROCES = '" + mv_par06 + "'"
			_cQuery += " AND RA_RESCRAI <> '21'"
			If mv_par15 == 1
				_cQuery += " AND RA_CATFUNC = 'H'"
			eLSEiF MV_PAR15 == 2
				_cQuery += " AND RA_CATFUNC = 'M'"
			ELSE
				_cQuery += " AND RA_CATFUNC IN ('H','M')"
			ENDIF
			//	_cQuery += " AND RA_ADMISSA <= '" + dtos(mv_par09) + "'"
			_cQuery += " ORDER BY RA_NOME"
		Else
			//	_cQuery += " AND RA_SITFOLH NOT IN ('A','D')"
			_cQuery += " AND RA_SITFOLH <> 'D'"
			_cQuery += " AND RA_VA_TNH = 'S'"
			_cQuery += " AND RA_MAT BETWEEN '"+ MV_PAR02 +"' AND '"+ MV_PAR03 +"'"
			_cQuery += " AND RA_FILIAL BETWEEN '"+ MV_PAR04 +"' AND '"+ MV_PAR05 +"'"
			_cQuery += " AND RA_PROCES = '" + mv_par06 + "'"
			_cQuery += " AND RA_ADMISSA <= '" + dtos(mv_par09) + "'"
			If mv_par15 == 1
				_cQuery += " AND RA_CATFUNC = 'H'"
			eLSEiF MV_PAR15 == 2
				_cQuery += " AND RA_CATFUNC = 'M'"
			ELSE
				_cQuery += " AND RA_CATFUNC IN ('H','M')"
			ENDIF
			_cQuery += " ORDER BY RA_NOME"
		Endif
		tcquery _cQuery new alias _trb

		_trb -> (dbgotop ())


		nProds  := RecCount()
		ProcRegua(nProds)
		_Afast:=.F.

		Do While !Eof()

			incproc()

			//--------------INCLUIDO DIA 10/05/2017 PARA TRATAMENTODE AFASTADOS
			If _TRB->RA_SITFOLH == "A"
				_cMat:=_trb->ra_mat
				_sQuery := ""
				_sQuery += "SELECT *"
				_sQuery += " FROM "+RETSQLName("SR8")+" SR8 "
				_sQuery += " WHERE D_E_L_E_T_ <> '*'"
				_sQuery += " AND R8_TIPOAFA NOT IN ('021','001','003')"
				_sQuery += " AND R8_MAT = '" + _cMat + "'"
				_sQuery += " AND (R8_DATAFIM BETWEEN '" + DTOS(mv_par07) + "' AND '" + DTOS(mv_par08)+ "'"
				_sQuery += " OR R8_DATAINI BETWEEN '" + DTOS(mv_par07) + "' AND '" + DTOS(mv_par08)+ "'"
				_sQuery += " OR R8_DATAFIM = ' '
				_sQuery += " OR R8_DATAFIM > '" + DTOS(mv_par08)+ "')"

				tcquery _sQuery new alias _TRB2

				_trb2 -> (dbgoTop ())

				If !eof()

						if _trb->ra_mat == '011703'
						MSGALERT("afastado")
						msgalert(_trb->ra_sitfolh)
						Endif
					_Afast:=.T.
					_qteDir:= _FaltasRet(_trb->ra_mat)

					If substr(_trb2->r8_DATAFIM,1,6) == substr(dtos(mv_par09),1,6)
						_cMat:=_trb->ra_mat
						_qteTotal:= Ceiling(((_qteDir / 30) * (mv_par09 - stod(_trb2->r8_DATAFIM))))
					ElseIf substr(_trb2->r8_DATAINI,1,6) == substr(dtos(mv_par09),1,6)
						_cMat:=_trb->ra_mat
						_qteTotal:= Ceiling(((_qteDir / 30) * (mv_par09 - stod(_trb2->r8_DATAINI))))
					Endif
					If empty(_trb2->r8_datafim)
						_qtetotal:=0
					endif
					If stod(_trb2->r8_dataini) < mv_par07 .and. stod(_trb2->r8_datafim) > mv_par09
						_qtetotal:=0
					endif

				else
//					_qteDir:= _FaltasRet(_trb->ra_mat)
					_qteTotal:= _BuscaFaltas(_cMat)
					If substr(_trb->ra_admissa,1,6) == substr(dtos(mv_par09),1,6)
						_cMat:=_trb->ra_mat
						//_qteTotal:= Ceiling(((GETMV("MV_GPE002") / 30) * (mv_par09 - stod(_trb->ra_admissa)+1)))
						_qteTotal:= Ceiling((_BuscaFaltas(_cMat)/30) * (mv_par09 - stod(_trb->ra_admissa)+1))
						//msgalert(_qtetotal)
					Else
						_cMat:=_trb->ra_mat
						//        _VlrTic:= _BuscaFaltas(_cMat)
						If _trb -> ra_sitfolh <> "A"
							_qteTotal :=0
							_qteTotal:= _BuscaFaltas(_cMat)
							
						Endif

					Endif
					
					//_qteTotal:= GETMV("MV_GPE002")
				ENDIF

				_trb2 -> (dbclosearea ())

			Endif

			///----------------------------------

			DbSelectArea("_TRB")

			If !_Afast

						if _trb->ra_mat == '011703'
						MSGALERT("nao afastado")
						Endif

				If substr(_trb->ra_admissa,1,6) == substr(dtos(mv_par09),1,6)
					_cMat:=_trb->ra_mat
					//_qteTotal:= Ceiling(((GETMV("MV_GPE002") / 30) * (mv_par09 - stod(_trb->ra_admissa)+1)))
					_qteTotal:= Ceiling((_BuscaFaltas(_cMat)/30) * (mv_par09 - stod(_trb->ra_admissa)+1))
					//msgalert(_qtetotal)
				Else
					_cMat:=_trb->ra_mat
					//        _VlrTic:= _BuscaFaltas(_cMat)
					If _trb -> ra_sitfolh <> "A"
						_qteTotal :=0
						_qteTotal:= _BuscaFaltas(_cMat)
						if _trb->ra_mat == '011703'
						MSGALERT(_QTETOTAL)
						Endif
					Endif

				Endif

				///MSGALERT(_qtetotal)


				If mv_par12 == 1 //gero semente para demitidos Alterado - Paulo - 20180820

					_qteTotal:= _FaltasHorasRet(_trb->ra_mat)

				Endif

			ENDIF

			_cLin1:="%"+';'+_trb->ra_nomecmp+";"+_trb->ra_cic+";"+SUBSTR(_trb->ra_nasc,7,2)+"/"+SUBSTR(_trb->ra_nasc,5,2)+"/"+SUBSTR(_trb->ra_nasc,1,4)+';'+_trb->ra_sexo+';'+str(_qteTotal)+";"+"FI"+';'+"132"+';'+strzero(val(_trb->ra_mat),6,0)+';'+DTOC(STOD(_TRB->RA_ADMISSA))+';'+DTOC(STOD(_TRB->RA_DEMISSA))+';'+_TRB->RA_CC+';'+"%"+";"+_Fim//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
			fWrite(nHdl1,_cLin1,Len(_cLin1))
			_cLin1:= " "

			_Afast:=.F.

			DbSelectArea("_TRB")
			DBSkip()
		EndDo
		_TRB->(DBCLOSEAREA())

	Endif

	fClose(_nHdl)
	fClose(nHdl1)
	fClose(_nHdl1)
	fClose(nHdl2)

	Close(oDlg1)


	winexec ("cmd /c start " + alltrim(cArq1))

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 08/10/01 ==> Function ValidPerg
Static Function ValidPerg()
	Local I
	Local J
	cAlias := Alias()
	aRegs  :={}

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

	AADD(aRegs,{cPerg,"01","Arq. a Exportar    ?","","","mv_ch1" ,"C",40,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","DIR",""})
	AADD(aRegs,{cPerg,"02","Matricula De       ?","","","mv_ch2" ,"C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"03","Matricula Ate      ?","","","mv_ch3" ,"C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	AADD(aRegs,{cPerg,"04","Filial De          ?","","","mv_ch4" ,"C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"05","Filial Ate         ?","","","mv_ch5" ,"C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	AADD(aRegs,{cPerg,"06","Processo           ?","","","mv_ch6" ,"C",06,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"07","Periodo Ponto De   ?","","","mv_ch7" ,"D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08","Periodo Ponto Ate  ?","","","mv_ch8" ,"D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"09","Referencia Admis   ?","","","mv_ch9" ,"D",08,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"10","Movimento          ?","","","mv_cha" ,"C",01,0,0,"C","","mv_par10","Mensal","","","","","Acumulado","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"11","Dias Proporcionais ?","","","mv_chb" ,"N",02,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"12","Somente Demitidos  ?","","","mv_chc" ,"C",01,0,0,"C","","mv_par12","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"13","Data Demissao De   ?","","","mv_chd" ,"D",08,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"14","Data Demissao Ate  ?","","","mv_che" ,"D",08,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"15","Categoria          ?","","","mv_che" ,"C",01,0,0,"C","","mv_par15","HORISTA","","","","","Mensalista","","","","","Ambos","","","","","","","","","","","","","","",""})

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

Static Function _BuscaFaltas(_cMat)

	If mv_par10 == 2
		_nTotFaltas:= 0
		//_cQuery := " SELECT RD_FILIAL, RD_MAT, RD_DATA,SUM(RD_HORAS) AS TOTFALTAS FROM " + RETSQLNAME ("SRD") + " SRD "
		_cQuery := " SELECT PH_FILIAL,PH_MAT, SUM(PH_QUANTC)QUANT FROM " + RETSQLNAME ("SPH") + " SPH "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PH_MAT = '" + _cMat + "'"
		_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PH_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PH_FILIAL,PH_MAT

		tcquery _cQuery new alias _trb1

		_trb1 -> (dbgotop ())

		_nqtedias:=0
		_nValor:= 0

		//Do while !eof()

		// de 2 a 9 desconta
		//If _trb1->QUANT <= 2
		//	_nValor :=150
		//ElseIf _trb1->QUANT > 2 .and. _trb1->QUANT <= 9
		//	_nValor:= 100
		//ElseIf _trb1->QUANT > 9.01 .and. _trb1->QUANT <= 18
		//	_nValor:= 50
		//ElseIf _trb1->QUANT > 18
		//_nValor:= 0
		//Endif

		// Alterado para  o valor certo
		If _trb1->QUANT <= 2
			_nValor := GETMV("MV_GPE002")
		ElseIf _trb1->QUANT > 2 .and. _trb1->QUANT <= 9

			_nValor:=  Ceiling( GETMV("MV_GPE002")/3*2 )
		ElseIf _trb1->QUANT > 9.01 .and. _trb1->QUANT <= 18
			_nValor:=  Ceiling( GETMV("MV_GPE002")/3*1 )

		ElseIf _trb1->QUANT > 18
			_nValor:= 0

		Endif

		_cLin2:=POSICIONE("SRA",1,_TRB1->ph_filial+_trb1->ph_mat,"RA_NOMECMP")+";"+alltrim(str(_trb1->QUANT))+";"+_Fim//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
		fWrite(nHdl2,_cLin2,Len(_cLin2))
		_cLin2:= " "

		//	DbSelectArea("_TRB1")
		//	DbSkip()
		//EndDo

		_Trb1 -> (dbclosearea ())

	Else

		_nTotFaltas:= 0
		//_cQuery := " SELECT RD_FILIAL, RD_MAT, RD_DATA,SUM(RD_HORAS) AS TOTFALTAS FROM " + RETSQLNAME ("SRD") + " SRD "
		_cQuery := " SELECT PC_FILIAL,PC_MAT,SUM(PC_QUANTC) AS QUANT FROM " + RETSQLNAME ("SPC") + " SPC "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PC_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PC_MAT = '" + _cMat + "'"
		_cQuery += " AND PC_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PC_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PC_FILIAL,PC_MAT

		tcquery _cQuery new alias _trb1

		_trb1 -> (dbgotop ())

		_nqtedias:=0

		_nValor:= 0

		//Do while !eof()
		//If _trb1->QUANT <= 2
		//	_nValor := 150
		//ElseIf _trb1->QUANT > 2 .and. _trb1->QUANT <= 9
		//	_nValor:= 100
		//ElseIf _trb1->QUANT > 9.01 .and. _trb1->QUANT <= 18
		//_nValor:= 50
		//ElseIf _trb1->QUANT > 18
		//	_nValor:= 0
		//Endif

		//PAULO 20180820



		If _trb1->QUANT <= 2
			_nValor := GETMV("MV_GPE002")
		ElseIf _trb1->QUANT > 2 .and. _trb1->QUANT <= 9
			_nValor:=  Ceiling( GETMV("MV_GPE002")/3*2 )
		ElseIf _trb1->QUANT > 9.01 .and. _trb1->QUANT <= 18
			_nValor:=  Ceiling( GETMV("MV_GPE002")/3*1 )
		ElseIf _trb1->QUANT > 18
			_nValor:= 0
		Endif

		_cLin2:=POSICIONE("SRA",1,_TRB1->pc_filial+_trb1->pc_mat,"RA_NOMECMP")+";"+alltrim(str(_trb1->QUANT))+";"+_Fim//+";"+SUBSTR(_dtIni,7,2)+"/"+SUBSTR(_dtini,5,2)+"/"+SUBSTR(_dtIni,1,4)+";"+SUBSTR(_dtFim,7,2)+"/"+SUBSTR(_dtFim,5,2)+"/"+SUBSTR(_dtFim,1,4)+";"+_Fim
		fWrite(nHdl2,_cLin2,Len(_cLin2))
		_cLin2:= " "

		//	DbSelectArea("_TRB1")
		//	DbSkip()
		//EndDo

		_Trb1 -> (dbclosearea ())

	Endif

Return _nValor

///----------------------------------------------------

Static Function _FaltasRet(_cMat)

	If mv_par10 == 2
		_nTotFaltas:= 0
		//_cQuery := " SELECT RD_FILIAL, RD_MAT, RD_DATA,SUM(RD_HORAS) AS TOTFALTAS FROM " + RETSQLNAME ("SRD") + " SRD "
		_cQuery := " SELECT PH_FILIAL,PH_MAT, SUM(PH_QUANTC)QUANT FROM " + RETSQLNAME ("SPH") + " SPH "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PH_MAT = '" + _cMat + "'"
		_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PH_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PH_FILIAL,PH_MAT

		tcquery _cQuery new alias _trb3

		_trb3 -> (dbgotop ())

		_nqtedias:=0
		_nValor:= 0
		_nFaltas:=_trb3->QUANT

		If _trb3->QUANT <= 2
			_nFaltas := GETMV("MV_GPE002")
		ElseIf _trb3->QUANT > 2 .and. _trb3->QUANT <= 9
			_nFaltas :=  Ceiling( GETMV("MV_GPE002")/3*2 )
		ElseIf _trb3->QUANT > 9.01 .and. _trb3->QUANT <= 18
			_nFaltas :=   Ceiling( GETMV("MV_GPE002")/3*1 )
		ElseIf _trb3->QUANT > 18
			_nFaltas := 0
		Endif

		_Trb3 -> (dbclosearea ())

	Else

		_nTotFaltas:= 0
		//_cQuery := " SELECT RD_FILIAL, RD_MAT, RD_DATA,SUM(RD_HORAS) AS TOTFALTAS FROM " + RETSQLNAME ("SRD") + " SRD "
		_cQuery := " SELECT PC_FILIAL,PC_MAT,SUM(PC_QUANTC) AS QUANT FROM " + RETSQLNAME ("SPC") + " SPC "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PC_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PC_MAT = '" + _cMat + "'"
		_cQuery += " AND PC_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PC_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PC_FILIAL,PC_MAT

		tcquery _cQuery new alias _trb3

		_trb3 -> (dbgotop ())

		_nqtedias:=0
		_nValor:= 0

		If _trb3->QUANT <= 2
			_nFaltas := GETMV("MV_GPE002")
		ElseIf _trb3->QUANT > 2 .and. _trb3->QUANT <= 9
			_nFaltas :=  Ceiling( GETMV("MV_GPE002")/3*2)
		ElseIf _trb3->QUANT > 9.01 .and. _trb3->QUANT <= 18
			_nFaltas :=  Ceiling( GETMV("MV_GPE002")/3*1 )
		ElseIf _trb3->QUANT > 18
			_nFaltas := 0
		Endif

		_Trb3 -> (dbclosearea ())

	Endif

Return _nFaltas

Static Function _FaltasHorasRet(_cMat)
	_nValor=GETMV("MV_GPE002")

	If mv_par10 == 2

		_cQuery := " SELECT PH_FILIAL,PH_MAT, SUM(PH_QUANTC) AS QUANT FROM " + RETSQLNAME ("SPH") + " SPH "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PH_MAT = '" + _cMat + "'"
		_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PH_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PH_FILIAL,PH_MAT


	else

		_cQuery := " SELECT PC_FILIAL,PC_MAT,SUM(PC_QUANTC) AS QUANT FROM " + RETSQLNAME ("SPC") + " SPC "
		_cQuery += " WHERE D_E_L_E_T_ <> '*'
		_cQuery += " AND PC_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " AND PC_MAT = '" + _cMat + "'"
		_cQuery += " AND PC_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PC_ABONO IN ('009','   ')"
		_cQuery += " GROUP BY PC_FILIAL,PC_MAT""

	Endif

	TCQUERY _cQuery NEW ALIAS "_SPH"
	_SPH->(DBGotop())



	// Alterado para  o valor certo
	If _SPH->QUANT <= 2
		_fatorCov:=1
	ElseIf _SPH->QUANT > 2 .and. _SPH->QUANT<= 9
		_fatorCov:=0.66
	ElseIf _SPH->QUANT> 9.01 .and. _SPH->QUANT <= 18
		_fatorCov:=0.33
	ElseIf _SPH->QUANT> 18
		_fatorCov:= 0

	Endif

	//msgalert("Nome "+cValToChar(_fatorCov ))

	_SPH->(DBSkip())
	_SPH->(DBCloseArea())
	_nValor:=Ceiling(((_nValor/ 30) * mv_par11)*_fatorCov)
	// msgalert("Nome "+cValToChar(_nValor ))
Return _nValor

