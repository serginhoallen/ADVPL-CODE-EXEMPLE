#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_RPS    บAutor  ณJose Vergani        บ Data ณ  28/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecido de Pagamento de Salario                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
User Function ML_RPS()

Local nSalBase:= 0

Private  _sQuery    := ""
Private  _aAreaQry  := {}
Private  _aAreaQry2 := {}
Private  cPerg      := Padr("ML_RPS",Len(SX1->X1_GRUPO))
// Maximo de 'linhas' (pontos) por folha, para testar o momento de gerar quebra de folha.
Private   _nMaxLin  := 2360
Private	_cDtaSrc	:=	""
Private _cCCusto	:=	""

li := _nMaxLin + 1  // Para obrigar a fazer uma quebra de folha logo de inicio.

// Objetos para tamanho e tipo das fontes
oArial6   := TFont():New("Arial",,06,,.F.,,,,,.F.)
oArial6N  := TFont():New("Arial",,06,,.T.,,,,,.F.)
oArial8   := TFont():New("Arial",,08,,.F.,,,,,.F.)
oArial8N  := TFont():New("Arial",,08,,.T.,,,,,.F.)
oArial10N := TFont():New("Arial",,10,,.T.,,,,,.F.)

oTimes6   := TFont():New("Times New Roman",,06,,.F.,,,,,.F.)
oTimes8   := TFont():New("Times New Roman",,08,,.F.,,,,,.F.)
oTimes8N  := TFont():New("Times New Roman",,08,,.F.,,,,,.F.)
oTimes10  := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
oTimes10N := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
oTimes16  := TFont():New("Times New Roman",,16,,.F.,,,,,.F.)
oTimes12N := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
oTimes14N := TFont():New("Times New Roman",,14,,.T.,,,,,.F.)
oTimes18N := TFont():New("Times New Roman",,18,,.T.,,,,,.F.)
oTimes12  := TFont():New("Times New Roman",,12,,.F.,,,,,.F.)
oTimes16N := TFont():New("Times New Roman",,16,,.T.,,,,,.F.)

oPrn:=TMSPrinter():New(" Relatorio de Pagamento de Salario ")
oPrn:Setup()            // Impressora Padrใo
oPrn:SetLandScape()     // ou SetPortrait()
oPrn:SetpaperSize(9) // <==== AJUSTE PARA PAPEL a4

//CHAMA A FUNCAO QUE CRIA AS PERGUNTAS
_ValidPerg()
Do While Pergunte(cPerg, .T.)
	if mv_par03 == 2 .and. empty (mv_par05)
		msgalert ("Para dados anuais deve ser informado o ano e mes no formato AAAAMM")
		loop
	endif
	exit
enddo

//MONTA A QUERY
_aAreaQry := getArea()
_sQuery := ""
_sQuery += " SELECT SRA.RA_FILIAL, "
_sQuery += "        SRA.RA_MAT,  "
_sQuery += "        SRA.RA_NOME, "
_sQuery += "        SRA.RA_BCDEPSA, "
_sQuery += "        SRA.RA_RG, "
_sQuery += "        SRA.RA_SITFOLH, "
_sQuery += "        SRA.RA_DEMISSA, "
_sQuery += "        SRA.RA_CTDEPSA, "
_sQuery += "        SRA.RA_CC, "
_sQuery += "        SRA.RA_SALARIO, "
_sQuery += "        SRJ.RJ_DESC, "
_sQuery += "        SA6.A6_COD, "
_sQuery += "        SA6.A6_NOME, "
_sQuery += "        SA6.A6_AGENCIA, "
_sQuery += "        SA6.A6_NUMCON "
_sQuery += "   FROM "+RETSQLName("SRJ")+" SRJ, "
_sQuery += "        "+RETSQLName("SRA")+" SRA "
_sQuery += "        LEFT JOIN "+RETSQLName("SA6")+" SA6 "+" ON ( SA6.A6_FILIAL  = '"+xFilial("SA6")+"' "
_sQuery += "                                                 AND SA6.D_E_L_E_T_ = ' ' "
_sQuery += "                                                 AND SA6.A6_COD     = SUBSTRING(SRA.RA_BCDEPSA,1,3) "
_sQuery += "                                                 AND SA6.A6_AGENCIA = SUBSTRING(SRA.RA_BCDEPSA,4,5) )"
_sQuery += "  WHERE SRJ.D_E_L_E_T_ = ' ' "
_sQuery += "    AND SRJ.RJ_FILIAL  = '"+xFilial("SRJ")+"' "
_sQuery += "    AND SRA.D_E_L_E_T_ = ' ' "
_sQuery += "    AND SRA.RA_FILIAL  = '"+xFilial("SRA")+"'"
_sQuery += "    AND SRA.RA_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SRJ.RJ_FUNCAO  = SRA.RA_CODFUNC "
//_sQuery += " ORDER BY SRA.RA_MAT "


 //Alterado por Clแudio H. Ferreira - 04/07/2011
if mv_par09 == 1
	_sQuery += " ORDER BY SRA.RA_NOME "
else 
	_sQuery += " ORDER BY SRA.RA_MAT "
endif                            


DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sQry', .F., .T.)
DbSelectArea('_sQry')
DbGoTop()
Do While !_sQry -> (Eof())
	
	//Imprime os funcionarios demitidos conforme a selecao do usuario
	If mv_par07 == 2
		//verifica se o funcionแrio foi demitido dentro do m๊s
		If (_sQry->RA_SITFOLH == "D") .and. (Substr(_sQry->RA_DEMISSA,1,6) <> AllTrim(GETMV("MV_FOLMES")))
			DbSkip()
			Loop
		Endif
	EndIf
	
	_cCCusto	:=	AllTrim(Posicione("CTT",1,xFilial("CTT")+_sQry->RA_CC,"CTT_DESC01"))
	// Verifica se precisa quebrar pagina
	If li >= _nMaxLin
		Base()
		Base2()
	EndIf
	
	//IMPRESSAO DAS INFORMACOES DO FUNCIONARIO
	oPrn:Say(0135+30, 0020, _sQry->ra_mat, oArial8N, 100) //MATRICULA
	oPrn:Say(0135+30, 0140, alltrim(_sQry->ra_nome), oArial8N, 100) //NOME
	oPrn:Say(0135+30, 0800, alltrim(_sQry->rj_desc), oArial8N, 100) //FUNCAO
	oPrn:Say(0135+30, 1310, _sQry->ra_filial, oArial8N, 100) //FILIAL
	
	//IMPRESSAO DAS INFORMACOES DO FUNCIONARIO NA SEGUNDA FOLHA
	oPrn:Say(0135+30, 1760, _sQry->ra_mat, oArial8N, 100) //MATRICULA
	oPrn:Say(0135+30, 1885, alltrim(_sQry->ra_nome), oArial8N, 100) //NOME
	oPrn:Say(0135+30, 2540, alltrim(_sQry->rj_desc), oArial8N, 100) //FUNCAO
	oPrn:Say(0135+30, 3045, _sQry->ra_filial, oArial8N, 100) //FILIAL
	
	//SELECIONA OS DADOS MENSAIS OU ACUMULADOS CONFORME A SELECAO DO USUARIO
	_aAreaQry2 := getArea()
	_sQuery := ""
	if mv_par06 == 3  // 2a parcela do 13o.
		_sQuery += " SELECT SRI.RI_PD Verba, "
		_sQuery += "        SRI.RI_VALOR Valor, "
		_sQuery += "        '  ' Semana, "
		_sQuery += "        SRI.RI_HORAS Horas, "
		_sQuery += "        ' ' Tipo2, "
		_sQuery += "        SRI.RI_DATA DataPagto, "
		_sQuery += "        SRV.RV_TIPOCOD, "
		_sQuery += "        SRV.RV_DESC "
		_sQuery += "   FROM "+RETSQLName("SRI")+" SRI, "
		_sQuery += "        "+RETSQLName("SRV")+" SRV "
		_sQuery += "  WHERE SRV.D_E_L_E_T_ != '*' "
		_sQUery += "    AND SRV.RV_COD      = SRI.RI_PD "
		_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
		_sQuery += "    AND SRI.D_E_L_E_T_ != '*'"
		_sQuery += "    AND SRI.RI_MAT      = '" + _sQry->ra_mat + "'"
		_sQuery += "    AND SRI.RI_FILIAL   = '" + xFilial("SRI") + "'"
		_sQuery += " ORDER BY SRI.RI_PD "
	else
		If mv_par03 == 1
			_sQuery += " SELECT SRC.RC_PD Verba, "
			_sQuery += "        SUM(SRC.RC_VALOR) Valor, "
			_sQuery += "        SRC.RC_SEMANA Semana, "
			_sQuery += "        SRC.RC_HORAS Horas, "
			_sQuery += "        SRC.RC_TIPO2 Tipo2, "
			_sQuery += "        SRC.RC_DATA DataPagto, "
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC "
			_sQuery += "   FROM "+RETSQLName("SRC")+" SRC, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_  = '' "
			_sQUery += "    AND SRV.RV_COD      = SRC.RC_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRC.D_E_L_E_T_  = ''"
			_sQUery += "    AND SRC.RC_SEMANA   = '" + mv_par04 + "'"
			_sQuery += "    AND SRC.RC_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRC.RC_FILIAL   = '" + xFilial("SRC") + "'"
			_sQuery += "    AND SRC.RC_PD      <> '001' "
			_sQuery += " GROUP BY SRC.RC_PD, "
			_sQuery += "          SRC.RC_SEMANA, "
			_sQuery += "          SRC.RC_HORAS, "
			_sQuery += "          SRC.RC_TIPO2, "
			_sQuery += "          SRC.RC_DATA, "
			_sQuery += "          SRV.RV_TIPOCOD, "
			_sQuery += "          SRV.RV_DESC "
			_sQuery += " ORDER BY SRC.RC_PD "
		Else
			_sQuery += " SELECT SRD.RD_PD Verba, "
			_sQuery += "        SUM(SRD.RD_VALOR) Valor, "
			_sQuery += "        SRD.RD_SEMANA Semana, "
			_sQuery += "        SRD.RD_HORAS Horas, "
			_sQuery += "        SRD.RD_TIPO2 Tipo2, "
			_sQuery += "        SRD.RD_DATPGT DataPagto,"
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC "
			_sQuery += "   FROM "+RETSQLName("SRD")+" SRD, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_  = '' "
			_sQUery += "    AND SRV.RV_COD      = SRD.RD_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRD.D_E_L_E_T_  = ''"
			_sQUery += "    AND SRD.RD_SEMANA   = '" + mv_par04 + "'"
			_sQUery += "    AND SRD.RD_DATARQ   = '" + mv_par05 + "'"
			_sQuery += "    AND SRD.RD_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRD.RD_FILIAL   = '" + xFilial("SRD") + "'"
			_sQuery += "    AND SRD.RD_PD      <> '001' "
			_sQuery += " GROUP BY SRD.RD_PD, "
			_sQuery += "        SRD.RD_SEMANA, "
			_sQuery += "        SRD.RD_HORAS, "
			_sQuery += "        SRD.RD_TIPO2, "
			_sQuery += "        SRD.RD_DATPGT, "
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC "
			_sQuery += "    ORDER BY SRD.RD_PD "
		EndIf
	endif
	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sQryD', .F., .T.)
	DbSelectArea('_sQryD')
	DbGoTop()
	
	_xLIN:=30
	_xTOTPROV:=0
	_xTOTDESC:=0
	_nBaseINSS := 0
	_nBaseFGTS := 0
	_nBaseIRRF := 0
	_nValLiq   := 0
	_nFGTSMes  := 0
	Do While !_sQryD->(Eof())
		If (mv_par06 == 1 .Or. mv_par06 == 3) //.And. _sQryD->Tipo2 $ "P/I" // FOLHA NORMAL
		   If VAL(ALLTRIM(_sQryD->Verba)) < 700
				oPrn:Say(0240+_xLIN, 0030, _sQryD->Verba, oArial8, 100)
				oPrn:Say(0240+_xLIN, 1780, _sQryD->Verba, oArial8, 100) //SEGUNDA FOLHA
				oPrn:Say(0240+_xLIN, 0120, _sQryD->RV_DESC, oArial8, 100)
				oPrn:Say(0240+_xLIN, 1855, _sQryD->RV_DESC, oArial8, 100) //SEGUNDA FOLHA
				oPrn:Say(0240+_xLIN, 0780, transform(_sQryD->Horas,"@E 9999.99"), oArial8, 100)
				oPrn:Say(0240+_xLIN, 2500, transform(_sQryD->Horas,"@E 9999.99"), oArial8, 100) //SEGUNDA FOLHA
				If _sQryD->RV_TIPOCOD=="1"
					oPrn:Say(0240+_xLIN, 1000, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100)
					oPrn:Say(0240+_xLIN, 2750, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100) //SEGUNDA FOLHA
					_xTOTPROV+=_sQryD->Valor
				Else // DESCONTOS
					oPrn:Say(0240+_xLIN, 1200, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100)
					oPrn:Say(0240+_xLIN, 2950, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100) //SEGUNDA FOLHA
					_xTOTDESC+=_sQryD->Valor
				EndIf
		   EndIf
		ElseIf mv_par06 == 2 .And. _sQryD->Tipo2 == "P" .And. _sQryD->Verba $ ("137/300/797/768") //PRIMEIRA PARCELA DO DECIMO TERCEIRO
		   oPrn:Say(0240+_xLIN, 0030, _sQryD->Verba, oArial8, 100)
			oPrn:Say(0240+_xLIN, 1780, _sQryD->Verba, oArial8, 100) //SEGUNDA FOLHA
			oPrn:Say(0240+_xLIN, 0120, _sQryD->RV_DESC, oArial8, 100)
			oPrn:Say(0240+_xLIN, 1855, _sQryD->RV_DESC, oArial8, 100) //SEGUNDA FOLHA
		   oPrn:Say(0240+_xLIN, 0780, transform(_sQryD->Horas * 2,"@E 9999.99"), oArial8, 100)
			oPrn:Say(0240+_xLIN, 2500, transform(_sQryD->Horas * 2,"@E 9999.99"), oArial8, 100) //SEGUNDA FOLHA
			If _sQryD->RV_TIPOCOD=="1"
				oPrn:Say(0240+_xLIN, 1000, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100)
				oPrn:Say(0240+_xLIN, 2750, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100) //SEGUNDA FOLHA
				_xTOTPROV+=_sQryD->Valor
			Else // DESCONTOS
				oPrn:Say(0240+_xLIN, 1200, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100)
				oPrn:Say(0240+_xLIN, 2950, transform(_sQryD->Valor,"@E 999,999,999.99"), oArial8, 100) //SEGUNDA FOLHA
				_xTOTDESC+=_sQryD->Valor
			EndIf
		EndIf
		
		_cDtaSrc := Substr(_sQryD->DataPagto,7,2)+"/"+Substr(_sQryD->DataPagto,5,2)+"/"+Substr(_sQryD->DataPagto,1,4)
		
		// Acumula totais para rodape da pagina
		If (mv_par06 == 1 .and. Semana == "  " .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '721/722')                 .or. ;   // Folha normal
		   (mv_par06 == 2 .and. Semana == "  " .and. _sQryD->Tipo2 == "P" .and. _sQryD->Verba $ '797')                     .or. ;   // 1a parc. 13o.
			(mv_par06 == 3 .and.                                                 _sQryD->Verba $ '779')                              // 2a parc. 13o.
			_nBaseINSS += _sQryD->Valor
		endif
		If (mv_par06 == 1 .and. Semana == "  " .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '731/916')                 .or. ;   // Folha normal
			(mv_par06 == 2 .and. Semana == "  "                            .and. _sQryD->Verba $ '300/797/768')             .or. ;   // 1a parc. 13o.
			(mv_par06 == 3 .and.                                                 _sQryD->Verba $ '768')                              // 2a parc. 13o.
			_nBaseFGTS += _sQryD->Valor
		endif
		If (mv_par06 == 1 .and. Semana == "  " .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '740/766/918')             .or. ;   // Folha normal
			(mv_par06 == 3 .and.                                                 _sQryD->Verba $ '797')                              // 2a parc. 13o.
			_nFGTSMes  += _sQryD->Valor
		endif
		If (mv_par06 == 2 .and. Semana == "  "                            .and. _sQryD->Verba $ '300/797')                          // 1a parc. 13o.
			_nFGTSMes  += _sQryD->Valor * 0.08
		endif
		If (mv_par06 == 1 .and. Semana == "  " .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '799')                     .or. ;   // Folha normal
			(mv_par06 == 1 .and. Semana == "01" .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '309/601/390/307/308/317') .or. ;   // PPR
			(mv_par06 == 2 .and. Semana == "  " .and. _sQryD->Tipo2 == "P" .and. _sQryD->Verba $ '137/300/797')             .or. ;   // 1a parc. 13o.
			(mv_par06 == 3 .and.                                                 _sQryD->Verba $ '730')                              // 2a parc. 13o.
			_nValLiq += _sQryD->Valor
		endif
		If  mv_par06 == 1 .and. Semana == "01" .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '515/410/517'                       // PPR
			_nValLiq -= _sQryD->Valor
		endif
		If (mv_par06 == 1 .and. Semana == "  " .and. _sQryD->Tipo2 != "P" .and. _sQryD->Verba $ '706/707')                 .or. ;   // Folha normal
			(mv_par06 == 1 .and. Semana == "01" .and.                            _sQryD->Verba $ '309/307/308/317')         .or. ;   // PPR
			(mv_par06 == 3 .and.                                                 _sQryD->Verba $ '704')                              // 2a parc. 13o.
			_nBaseIRRF += _sQryD->Valor
		endif
		
		_xLIN+=35
		_sQryD -> (DbSkip())
	EndDo
	
	//IMPRIME AS INFORMACOES BANCARIAS DE CADA USUARIO
	oPrn:Say(1815, 0100, alltrim(_sQry->a6_nome), oTimes8, 100) //BANCO
	oPrn:Say(1815, 1825, alltrim(_sQry->a6_nome), oTimes8, 100) //FOLHA 2
	
	oPrn:Say(1980, 0100, alltrim(_sQry->RA_CTDEPSA), oTimes8, 100) //CONTA CORRENTE
	oPrn:Say(1980, 1825, alltrim(_sQry->RA_CTDEPSA), oTimes8, 100) //FOLHA 2
	
	oPrn:Say(1815, 0560, alltrim(_sQry->a6_agencia), oTimes8, 100) //AGENCIA
	oPrn:Say(1815, 2280, alltrim(_sQry->a6_agencia), oTimes8, 100) //FOLHA 2
	
	oPrn:Say(1980, 0480, alltrim(_sQry->ra_rg), oTimes8, 100) // RG DO FUNCIONARIO
	oPrn:Say(1980, 2260, alltrim(_sQry->ra_rg), oTimes8, 100) //FOLHA 2
	
	// Imprime totais do funcionario no rodape da pagina.
	oPrn:Say(1900, 1000, TRANSFORM(_xTOTPROV, "999,999.99"), oArial6, 100)
	oPrn:Say(1900, 1250, TRANSFORM(_xTOTDESC, "999,999.99"), oArial6, 100)
	
	oPrn:Say(1900, 2750, TRANSFORM(_xTOTPROV, "999,999.99"), oArial6, 100)
	oPrn:Say(1900, 3000, TRANSFORM(_xTOTDESC, "999,999.99"), oArial6, 100)
	
	oPrn:Say(2050, 0325, _cDtaSrc, oArial10N, 100)
	oPrn:Say(2050, 2150, _cDtaSrc, oArial10N, 100)
	
	oPrn:Say(2020, 1250, TRANSFORM(_nValLiq, "999,999.99"), oArial6, 100)
	oPrn:Say(2020, 3000, TRANSFORM(_nValLiq, "999,999.99"), oArial6, 100)
	
	//oPrn:Say(2160, 0100, TRANSFORM(_sQry->RA_SALARIO, "999,999.99"), oArial6, 100)
	//oPrn:Say(2160, 1900, TRANSFORM(_sQry->RA_SALARIO, "999,999.99"), oArial6, 100)
	
	nSalBase:= GetSalBase(_sQry->ra_mat)
	If Empty(nSalBase)
		oPrn:Say(2160, 0100, TRANSFORM(_sQry->RA_SALARIO, "999,999.99"), oArial6, 100)
		oPrn:Say(2160, 1900, TRANSFORM(_sQry->RA_SALARIO, "999,999.99"), oArial6, 100)
	Else
		oPrn:Say(2160, 0100, TRANSFORM(GetSalBase(_sQry->ra_mat), "999,999.99"), oArial6, 100)
		oPrn:Say(2160, 1900, TRANSFORM(GetSalBase(_sQry->ra_mat), "999,999.99"), oArial6, 100)
	EndIf
	
	oPrn:Say(2160, 0450, TRANSFORM(_nBaseINSS, "999,999.99"), oArial6, 100)
	oPrn:Say(2160, 2170, TRANSFORM(_nBaseINSS, "999,999.99"), oArial6, 100)
	
	oPrn:Say(2160, 0700, TRANSFORM(_nBaseFGTS, "999,999.99"), oArial6, 100)
	oPrn:Say(2160, 2410, TRANSFORM(_nBaseFGTS, "999,999.99"), oArial6, 100)
	
	oPrn:Say(2160, 0980, TRANSFORM(_nFGTSMes, "999,999.99"), oArial6, 100)
	oPrn:Say(2160, 2700, TRANSFORM(_nFGTSMes, "999,999.99"), oArial6, 100)
	
	oPrn:Say(2160, 1250, TRANSFORM(_nBaseIRRF, "999,999.99"), oArial6, 100)
	oPrn:Say(2160, 3000, TRANSFORM(_nBaseIRRF, "999,999.99"), oArial6, 100)
	
	_sQryD -> (DbCloseArea())
	restArea(_aAreaQry2)
	
	_sQry -> (DbSkip())
	oPrn:EndPage()
	oPrn:StartPage()
	oPrn:SetpaperSize(9) // <==== AJUSTE PARA PAPEL a4

End Do
_sQry -> (DbCloseArea())
restArea(_aAreaQry)

// Encerra pagina
oPrn:EndPage()

//MOSTRA NA TELA
oPrn:Preview()

Return

//IMPRIME O CORPO DO COMPROVANTE
Static Function Base()
_xCOL1:=30

//LOGOTIPO DA EMPRESA
oPrn:Say(_xCOL1, 0025, alltrim(SM0->M0_NOMECOM), oArial8, 100 )

//TITULO
oPrn:Say(0010+_xCOL1, 0885, 'Recibo de Pagamento de Salario', oArial10N, 100 )

//BOX DO TITULO
oPrn:Line(0010+_xCOL1, 0858, 0050+_xCOL1, 0858) // linha vertical
oPrn:Line(0010+_xCOL1, 1400, 0050+_xCOL1, 1400) // linha vertical
oPrn:Line(0010+_xCOL1, 0858, 0010+_xCOL1, 1400) // linha horizontal
oPrn:Line(0050+_xCOL1, 0858, 0050+_xCOL1, 1400) // linha horizontal

//FUNCAO OU CARGO
oPrn:Say(0035+_xCOL1, 0025, _cCCusto, oArial8, 100)

//CGC EMPRESA
oPrn:Say(0065+_xCOL1, 0025, transform(SM0->M0_CGC, "@R 99.999.999/9999-99"), oArial8, 100)

//CIDADE DA EMPRESA
oPrn:Say(0065+_xCOL1, 0285, SM0->M0_CIDCOB, oArial8, 100)

//ESTADO DA EMPRESA
oPrn:Say(0065+_xCOL1, 0830, 'RS', oArial8, 100)

//DATA DA IMPRESSAO
oPrn:Say(0065+_xCOL1, 1190, AllTrim(MesExtenso(dDataBase))+" / "+AllTrim(Str(Year(dDataBase),4)), oArial8, 100)

//IMPRIME BOX DAS INFORMACOES DO FUNCIONARIO
oPrn:Box(0100+_xCOL1, 0010, 0185+_xCOL1, 1390)

//INFORMACOES DO FUNCIONARIO
oPrn:Say(0105+_xCOL1, 0025, 'Codigo', oArial6, 100)
oPrn:Say(0105+_xCOL1, 0140, 'Nome do Funcionario', oArial6, 100)
oPrn:Say(0105+_xCOL1, 1000, 'Funcao', oArial6, 100)
oPrn:Say(0105+_xCOL1, 1300, 'Filial', oArial6, 100)

//IMPRIME BOX DAS INFORMACOES DE PAGAMENTO
oPrn:Box(0200+_xCOL1, 0010, 0230+_xCOL1, 1390)

//IMPRIME AS LINHAS DE SEPARACAO
oPrn:Line(0200+_xCOL1, 0100, 0230+_xCOL1, 0100) // linha vertical
oPrn:Line(0200+_xCOL1, 0730, 0230+_xCOL1, 0730) // linha vertical
oPrn:Line(0200+_xCOL1, 0980, 0230+_xCOL1, 0980) // linha vertical
oPrn:Line(0200+_xCOL1, 1247, 0230+_xCOL1, 1247) // linha vertical

//INFORMACOES DO PAGAMENTO
oPrn:Say(0209+_xCOL1, 0030, 'Codigo',      oArial6, 100)
oPrn:Say(0209+_xCOL1, 0380, 'Descricao',   oArial6, 100)
oPrn:Say(0209+_xCOL1, 0750, 'Referencia',  oArial6, 100)
oPrn:Say(0209+_xCOL1, 1000, 'Vencimentos', oArial6, 100)
oPrn:Say(0209+_xCOL1, 1250, 'Descontos',   oArial6, 100)

//IMPRIME O BOX DAS INFORMACOES BANCARIAS
oPrn:Box(1800, 0010, 2190, 1390)

//IMPRIME AS INFORMACOES DE CABECALHO
oPrn:Say(1820, 0900, 'Total dos Vencimentos', oArial6, 100)
oPrn:Say(1820, 1145, 'Total dos Descontos'  , oArial6, 100)
oPrn:Say(2020, 0920, 'Valor Liquido'        , oArial8N, 100)

//IMPRIME AS LINHAS SEPARADORAS
oPrn:Line(1800, 0900, 2100, 0900) //linha do valor liquido - vertical
oPrn:Line(1960, 0900, 1960, 1390) //linha separadora - horizontal
oPrn:Line(1800, 1130, 2100, 1130) //linha do total de descontos - vertical
oPrn:Line(2100, 0010, 2100, 1390) //linha superior dos valores - horizontal 

//IMPRIME MENSGEM DE FINAL DE ANO
If mv_par08 == 1
	oPrn:Say(1725, 0045, " Para que seu Natal seja ainda mais delicioso, estamos presenteando", oTimes10N, 100)
	oPrn:Say(1755, 0045, "                   voc๊ com um b๔nus de R$ 115,00 em seu Visa Vale.", oTimes10N, 100)
EndIf

//IMPRIME AS INFORMACOES DE CABECALHO
oPrn:Say(1815, 0045, 'Bco.', oTimes8, 100)
oPrn:Say(1980, 0045, 'C/C', oTimes8, 100)
oPrn:Say(1815, 0500, 'Ag.', oTimes8, 100)
oPrn:Say(1980, 0400, 'RG', oTimes8, 100)
oPrn:Say(2050, 0045, 'Data do Pagamento:', oTimes8, 100)

oPrn:Say(2115, 0110, 'Salario Base', oArial6, 100)
oPrn:Say(2115, 0420, 'Base INSS', oArial6, 100)
oPrn:Say(2115, 0650, 'Base Calc. FGTS', oArial6, 100)
oPrn:Say(2115, 0940, 'FGTS do Mes', oArial6, 100)
oPrn:Say(2115, 1210, 'Base Calc. IRRF', oArial6, 100)

oPrn:Line(2100, 0300, 2190, 0300) //linha do salario base - vertical
oPrn:Line(2100, 0570, 2190, 0570) //linha do INSS - vertical
oPrn:Line(2100, 0840, 2190, 0840) //linha do FGTS - vertical
oPrn:Line(2100, 1100, 2190, 1100) //linha do IRRF - vertical

Return

Static Function Base2()
_xCOL1:=30
oPrn:Say(_xCOL1, 1765, alltrim(SM0->M0_NOMECOM), oArial8, 100 )

//TITULO
oPrn:Say(0010+_xCOL1, 2615, 'Recibo de Pagamento de Salario', oArial10N, 100 )

//BOX DO TITULO
oPrn:Line(0010+_xCOL1, 2598, 0050+_xCOL1, 2598) // linha vertical
oPrn:Line(0010+_xCOL1, 3150, 0050+_xCOL1, 3150) // linha vertical
oPrn:Line(0010+_xCOL1, 2598, 0010+_xCOL1, 3150) // linha horizontal
oPrn:Line(0050+_xCOL1, 2598, 0050+_xCOL1, 3150) // linha horizontal

oPrn:Say(0035+_xCOL1, 1765, _cCCusto, oArial8, 100)

//DATA DA IMPRESSAO
oPrn:Say(0065+_xCOL1, 2940, AllTrim(MesExtenso(dDataBase))+" / "+AllTrim(Str(Year(dDataBase),4)), oArial8, 100)

//CGC EMPRESA
oPrn:Say(0065+_xCOL1, 1765, transform(SM0->M0_CGC, "@R 99.999.999/9999-99"), oArial8, 100)

//CIDADE DA EMPRESA
oPrn:Say(0065+_xCOL1, 2025, SM0->M0_CIDCOB, oArial8, 100)

//ESTADO DA EMPRESA
oPrn:Say(0065+_xCOL1, 2570, 'RS', oArial8, 100)

//IMPRIME BOX DAS INFORMACOES DO FUNCIONARIO
oPrn:Box(0100+_xCOL1, 1750, 0185+_xCOL1, 3130)

//INFORMACOES DO FUNCIONARIO
oPrn:Say(0105+_xCOL1, 1765, 'Codigo', oArial6, 100)
oPrn:Say(0105+_xCOL1, 1880, 'Nome do Funcionario', oArial6, 100)
oPrn:Say(0105+_xCOL1, 2740, 'Funcao', oArial6, 100)
oPrn:Say(0105+_xCOL1, 3040, 'Filial', oArial6, 100)

//IMPRIME BOX DAS INFORMACOES DE PAGAMENTO
oPrn:Box(0200+_xCOL1, 1750, 0230+_xCOL1, 3130)

//IMPRIME AS LINHAS DE SEPARACAO
oPrn:Line(0200+_xCOL1, 1840, 0230+_xCOL1, 1840) // linha vertical
oPrn:Line(0200+_xCOL1, 2470, 0230+_xCOL1, 2470) // linha vertical
oPrn:Line(0200+_xCOL1, 2720, 0230+_xCOL1, 2720) // linha vertical
oPrn:Line(0200+_xCOL1, 2987, 0230+_xCOL1, 2987) // linha vertical

//INFORMACOES DO PAGAMENTO
oPrn:Say(0206+_xCOL1, 1770, 'Codigo',      oArial6, 100)
oPrn:Say(0206+_xCOL1, 2120, 'Descricao',   oArial6, 100)
oPrn:Say(0206+_xCOL1, 2490, 'Referencia',  oArial6, 100)
oPrn:Say(0206+_xCOL1, 2740, 'Vencimentos', oArial6, 100)
oPrn:Say(0206+_xCOL1, 2990, 'Descontos',   oArial6, 100)

//IMPRIME O BOX DAS INFORMACOES BANCARIAS
oPrn:Box(1800, 1750, 2190, 3130)

//IMPRIME AS INFORMACOES DE CABECALHO
oPrn:Say(1820, 2640, 'Total dos Vencimentos', oArial6, 100)
oPrn:Say(1820, 2885, 'Total dos Descontos'  , oArial6, 100)
oPrn:Say(2020, 2660, 'Valor Liquido'        , oArial8N, 100)

//IMPRIME AS LINHAS SEPARADORAS
oPrn:Line(1800, 2640, 2100, 2640) //linha do valor liquido - vertical
oPrn:Line(1960, 2640, 1960, 3130) //linha separadora - horizontal
oPrn:Line(1800, 2870, 2100, 2870) //linha do total de descontos - vertical
oPrn:Line(2100, 1750, 2100, 3130) //linha superior dos valores - horizontal

oPrn:Say(1815, 1770, 'Bco.', oTimes8, 100)
oPrn:Say(1980, 1770, 'C/C', oTimes8, 100)
oPrn:Say(1815, 2240, 'Ag.', oTimes8, 100)
oPrn:Say(1980, 2140, 'RG', oTimes8, 100)
oPrn:Say(2050, 1770, 'Data do Pagamento:', oTimes8, 100)

oPrn:Say(2115, 1850, 'Salario Base', oArial6, 100)
oPrn:Say(2115, 2160, 'Base INSS', oArial6, 100)
oPrn:Say(2115, 2390, 'Base Calc. FGTS', oArial6, 100)
oPrn:Say(2115, 2680, 'FGTS do Mes', oArial6, 100)
oPrn:Say(2115, 2950, 'Base Calc. IRRF', oArial6, 100)

oPrn:Line(2100, 2040, 2190, 2040) //linha do salario base - vertical
oPrn:Line(2100, 2310, 2190, 2310) //linha do INSS - vertical
oPrn:Line(2100, 2580, 2190, 2580) //linha do FGTS - vertical
oPrn:Line(2100, 2840, 2190, 2840) //linha do IRRF - vertical

//IMPRIME O BOX DA ASSINATURA
oPrn:Box(2200, 1750, 2350, 3130)

//IMPRIME OS CAMPOS PARA ASSINATURA
oPrn:Say(2215, 2090, "DECLARO TER RECEBIDO A IMPORTANCIA LIQUIDA DISCRIMINADA NESTE RECIBO", oArial6, 100) //1430
oPrn:Say(2265, 1780, "          /          /          ", oTimes6, 100)
oPrn:Say(2278, 1780, "_________________________", oTimes6, 100)
oPrn:Say(2300, 1780, "           DATA          ", oTimes6, 100)
oPrn:Say(2278, 2310, "________________________________________________________________________", oTimes6, 100)
oPrn:Say(2300, 2490, "                        ASSINATURA DO FUNCIONARIO                       ", oTimes6, 100)

Return

// --------------------------------------------------------------------------
//CRIA AS PERGUNTAS DO RELATORIO
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03          DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05    F3     PYME   GRPSXG   HELP  PICTURE     IDFIL
AADD(_aRegs,{cPerg, "01", "Matricula De ?                ", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SRA",  "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "02", "Matricula Ate ?               ", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SRA",  "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "03", "Pgto. Mensal/Anual ?          ", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",           "mv_par03", "Mensal",           "",                 "",                 "",   "",   "Anual",           "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "04", "Semana ?                      ", "",    "",    "mv_ch4", "C", 02, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "05", "AAAAMM (quando anual)         ", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "06", "Tipo de folha ?               ", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",           "mv_par06", "Mensal", 	        "",                 "",                 "",   "",   "13o.1a.parc",     "",                "",                "",   "",   "13o.2a.parc",   "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "07", "Imprime Demitidos ?           ", "",    "",    "mv_ch7", "N", 01, 0,  0,     "C", "",           "mv_par07", "Sim",    	        "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "08", "Imprime Msg Final de Ano ?    ", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",           "mv_par08", "Sim",    	        "",                 "",                 "",   "",   "Nao",             "",                "",                "",   "",   "",              "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
AADD(_aRegs,{cPerg, "09", "Ordena็ใo ?                   ", "",    "",    "mv_ch9", "N", 01, 0,  0,     "C", "",           "mv_par09", "Nome", 	           "",                 "",                 "",   "",   "Matricula",       "",                "",                "",   "",   "",   			  "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",     "",    "",      "",   "",         "" })
// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//AADD (_aHelps, {"01", {"Nota fiscal inicial.                    ", "                                        ", "                                        "}})
//AADD (_aHelps, {"02", {"Nota fiscal final.                      ", "                                        ", "                                        "}})
//AADD (_aHelps, {"03", {"Informe a s้rie a ser considerada       ", "                                        ", "                                        "}})
//AADD (_aHelps, {"04", {"Qual o tipo de opera็ใo.                ", "                                        ", "                                        "}})
//AADD (_aHelps, {"05", {"Qual o tipo de visualiza็ใo.            ", "                                        ", "                                        "}})
//AADD (_aHelps, {"06", {"Imprime no verso da pagina o restante   ", "dos itens da dafe.                      ", "                                        "}})
//AADD (_aHelps, {"07", {"Data da saํda da nota fiscal.           ", "                                        ", "                                        "}})
//AADD (_aHelps, {"08", {"Hora da saํda da nota fiscal.           ", "                                        ", "                                        "}})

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetSalBaseบAutor  ณEzequiel Pianegonda บ Data ณ  27/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o salario base na data conforme tabela SR3          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GetSalBase(cMat)
Local nRet:= 0
Local cQuery:= ""
Local aArea:= GetArea()
Local cAli:= GetNextAlias()

cQuery:= " SELECT TOP 1 R3_VALOR "
cQuery+= " FROM  "+RetSqlTab("SR3") 
cQuery+= " WHERE "+RetSqlFil("SR3")+" AND "
cQuery+= "       SUBSTRING(R3_DATA, 1, 6) <= '"+MV_PAR05+"' AND  "
cQuery+= "       R3_MAT = '"+cMat+"' AND "
cQuery+= "       "+RetSqlDel("SR3")
cQuery+= " ORDER BY R3_DATA DESC"

TCQuery ChangeQuery(cQuery) New Alias &(cAli)
nRet:= &(cAli)->(R3_VALOR)
&(cAli)->(dbCloseArea())

RestArea(aArea)
Return nRet