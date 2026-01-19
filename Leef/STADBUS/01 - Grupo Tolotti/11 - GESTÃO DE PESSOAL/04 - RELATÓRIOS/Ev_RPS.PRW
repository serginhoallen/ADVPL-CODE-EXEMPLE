#INCLUDE "rwmake.ch"
#include "topconn.ch"

#include "totvs.ch"
#include "protheus.ch"
#include "fileio.ch"
#Include "MsmgAdd.ch"

* ------------------------------------------------------------------------- *
* Programa..: EV_RPS.PRW                                                    *
* Data......: Junho, 2009                                                   *
* Nota......: Recibo de Pagamento - Grafico                                 *
* Uso.......: Stadtbus Transportes Ltda.                                    *
* ------------------------------------------------------------------------- *

User Function EV_RPS()

Private _sQuery    := ""
Private _aBases    := ""
Private _aAreaQry  := {}
Private _aAreaQry2 := {}
Private cPerg      := Padr("EV_RPS",Len(SX1->X1_GRUPO))
// Maximo de 'linhas' (pontos) por folha, para testar o momento de gerar quebra de folha.
Private _nMaxLin   := 1450 //2360
Private	_cDtaSrc   :=	""
Private _cCCusto   :=	""
Private MENSAG1    :=	""
Private MENSAG2    :=	""
Private MENSAG3    :=	""
Private aLanca := {}
Private aProve := {}
Private aDesco := {}
Private aBases := {}
Private aInfo  := {}
Private aCodFol:= {}

cFilialAnt := "  "

cBitmap := " "

if SUBSTR(cFILANT,1,4) == '0101' //fixo pois deveria imprimir o logo dos relatorio, mas este não esta configurado, desta forma criei um logo proprio
cBitmap := "\system\logoStad.bmp"
elseif SUBSTR(cFILANT,1,4) == '0201'
cBitmap := "\system\logoCone.bmp"
elseif SUBSTR(cFILANT,1,4) == '1301'
cBitmap := "\system\logoVls.bmp"
endif

//cBitmap := "\system\lgrl"+CFILANT+".bmp"

li := _nMaxLin + 1  // Para obrigar a fazer uma quebra de folha logo de inicio.

// Objetos para tamanho e tipo das fontes
oArial6   := TFont():New("Arial",,06,,.F.,,,,,.F.)
oArial6N  := TFont():New("Arial",,06,,.T.,,,,,.F.)
oArial8   := TFont():New("Arial",,08,,.F.,,,,,.F.)
oArial8N  := TFont():New("Arial",,08,,.T.,,,,,.F.)
oArial10  := TFont():New("Arial",,10,,.F.,,,,,.F.)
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
oPrn:Setup()            // Impressora Padrão
//oPrn:SetLandScape()     // ou SetPortrait()
oPrn:SetPortrait()

//CHAMA A FUNCAO QUE CRIA AS PERGUNTAS
_ValidPerg()
do while Pergunte(cPerg, .T.)
	if mv_par03 == 2 .and. empty (mv_par05)
		msgalert ("Para dados anuais deve ser informado o ano e mes no formato AAAAMM")
		loop
	endif
	exit
enddo
Mensag1    := mv_par09
Mensag2    := mv_par10
Mensag3    := mv_par11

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
_sQuery += "        SRJ.RJ_CODCBO, "
_sQuery += "        SA6.A6_COD, "
_sQuery += "        SA6.A6_NOME, "
_sQuery += "        SA6.A6_AGENCIA "
_sQuery += "   FROM "+RETSQLName("SRJ")+" SRJ, "
_sQuery += "        "+RETSQLName("SRA")+" SRA "
_sQuery += "        LEFT JOIN "+RETSQLName("SA6")+" SA6 "+" ON ( SA6.A6_FILIAL  = '"+xFilial("SA6")+"' "
_sQuery += "                                                 AND SA6.D_E_L_E_T_ = ' ' "
_sQuery += "                                                 AND SA6.A6_COD     = SUBSTRING(SRA.RA_BCDEPSA,1,3) "
_sQuery += "                                                 AND SA6.A6_AGENCIA = SUBSTRING(SRA.RA_BCDEPSA,4,5) "
_sQuery += "                                                 AND SA6.A6_MODULO  = 'GPE' )"
_sQuery += "  WHERE SRJ.D_E_L_E_T_ = ' ' "
_sQuery += "    AND SRJ.RJ_FILIAL  = '"+xFilial("SRJ")+"' "
_sQuery += "    AND SRA.D_E_L_E_T_ = ' ' "
_sQuery += "    AND SRA.RA_FILIAL  = '"+xFilial("SRA")+"'"
_sQuery += "    AND SRA.RA_CC  BETWEEN '"+mv_par07+"' AND '"+mv_par08+"' "
_sQuery += "    AND SRA.RA_MAT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "    AND SRJ.RJ_FUNCAO  = SRA.RA_CODFUNC "
_sQuery += " ORDER BY SRA.RA_CC,SRA.RA_NOME,SRA.RA_MAT "
DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sQry', .F., .T.)
DbSelectArea('_sQry')
DbGoTop()


Do While !_sQry -> (Eof())
	
	//verifica se o funcionário foi demitido dentro do mês
	If (_sQry->RA_SITFOLH == "D") // .and. (Substr(_sQry->RA_DEMISSA,1,6) <> AllTrim(GETMV("MV_FOLMES")))
		DbSelectArea('_sQry')
		_sQry -> (DbSkip())
		Loop
	Endif
	
	_cCCusto	:=	Alltrim(_sQry->RA_CC)+" - "+AllTrim(Posicione("CTT",1,xFilial("CTT")+_sQry->RA_CC,"CTT_DESC01"))
	
	If _sQry->RA_Filial #cFilialAnt
		If ! Fp_CodFol(@aCodFol,_sQry->Ra_Filial) .Or. ! fInfo(@aInfo,_sQry->Ra_Filial)
			Exit
		Endif
		// MENSAGENS
		DESC_MSG1:= DESC_MSG2:= DESC_MSG3:= Space(01)
		If MENSAG1 #SPACE(1)
			If FPHIST82(SRA->RA_FILIAL,"06",SRA->RA_FILIAL+MENSAG1)
				DESC_MSG1 := Left(SRX->RX_TXT,30)
			ElseIf FPHIST82(SRA->RA_FILIAL,"06","  "+MENSAG1)
				DESC_MSG1 := Left(SRX->RX_TXT,30)
			Endif
		Endif
		
		If MENSAG2 #SPACE(1)
			If FPHIST82(SRA->RA_FILIAL,"06",SRA->RA_FILIAL+MENSAG2)
				DESC_MSG2 := Left(SRX->RX_TXT,30)
			ElseIf FPHIST82(SRA->RA_FILIAL,"06","  "+MENSAG2)
				DESC_MSG2 := Left(SRX->RX_TXT,30)
			Endif
		Endif
		
		If MENSAG3 #SPACE(1)
			If FPHIST82(SRA->RA_FILIAL,"06",SRA->RA_FILIAL+MENSAG3)
				DESC_MSG3 := Left(SRX->RX_TXT,30)
			ElseIf FPHIST82(SRA->RA_FILIAL,"06","  "+MENSAG3)
				DESC_MSG3 := Left(SRX->RX_TXT,30)
			Endif
		Endif
		
		dbSelectArea("SRA")
		cFilialAnt := _sQry->RA_FILIAL
	Endif
	
	// Verifica se precisa quebrar pagina
	If li >= _nMaxLin
	nLin := 0000
	Dados_Func()
	nLin := 1750
	Dados_Func()
	EndIf
	
	//SELECIONA OS DADOS MENSAIS OU ACUMULADOS CONFORME A SELECAO DO USUARIO
	_aAreaQry2 := getArea()
	_sQuery := ""

/****************************************************************************************************/
/* ALTERADO POR: DARIO JR EM 17/10/2018 *************************************************************/
/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE SALÁRIO - PARA RECIBO QUE NÃO É ADIANTAMENTO	*/
If	MV_PAR06 <> 1  // Adiantamento de Salário.
	_sQuery1	:=	""
	If mv_par03 == 1	//	****************** ALTERADO POR DARIO JR EM 05/12/2018 OBJETIVO: APRESENTAR DADOS DE FOLHA FECHADA
		_sQuery1 += "    AND			SRC.RC_PD		NOT IN	(SELECT		RC_PD	"
		_sQuery1 += "										FROM		" + RetSqlName("SRC") + "	SRC,	"
		_sQuery1 += "													" + RetSqlName("SRV") + "	SRV	"
		_sQuery1 += "										WHERE		SRV.D_E_L_E_T_	!=	'*'	"
		_sQuery1 += "										AND			SRV.RV_COD		=	SRC.RC_PD	"
		_sQuery1 += "										AND			SRV.RV_FILIAL	=	'" + xFilial("SRV") + "'	"
		_sQuery1 += "										AND			SRC.D_E_L_E_T_	!=	'*'
		_sQuery1 += "										AND			SRC.RC_SEMANA	=	'" + MV_PAR04 + "'	"
		_sQuery1 += "										AND			SRC.RC_DATA	LIKE	'" + MV_PAR05 + "%" +"'	"
		If	MV_PAR06 = 2	//	Folha
			_sQuery1 += "										AND			SRC.RC_ROTEIR	<>	'FOL'	"
		ElseIf	MV_PAR06 = 3	//	1ª Parc. 13º
			_sQuery1 += "										AND			SRC.RC_ROTEIR	<>	'131'	"
		ElseIf	MV_PAR06 = 4	//	2ª Parc. 13º
			_sQuery1 += "										AND			SRC.RC_ROTEIR	<>	'132'	"
		ElseIf	MV_PAR06 = 5	//	Vlr Extra
			_sQuery1 += "										AND			SRC.RC_ROTEIR	IN	('FOL','131','132','AUT')	"
		EndIf
		_sQuery1 += "										AND			SRC.RC_MAT		=	'" + _sQry->RA_MAT + "'	"
		_sQuery1 += "										AND			SRC.RC_FILIAL	=	'" + xFilial("SRC") + "'	"
		_sQuery1 += "										AND			SRC.RC_TIPO2	=	'A'	"
		_sQuery1 += "										AND			SRV.RV_TIPOCOD	=	'1')	"
	Else
		_sQuery1 += "    AND			SRD.RD_PD		NOT IN	(SELECT		RD_PD	"
		_sQuery1 += "										FROM		" + RetSqlName("SRD") + "	SRD,	"
		_sQuery1 += "													" + RetSqlName("SRV") + "	SRV	"
		_sQuery1 += "										WHERE		SRV.D_E_L_E_T_	!=	'*'	"
		_sQuery1 += "										AND			SRV.RV_COD		=	SRD.RD_PD	"
		_sQuery1 += "										AND			SRV.RV_FILIAL	=	'" + xFilial("SRV") + "'	"
		_sQuery1 += "										AND			SRD.D_E_L_E_T_	!=	'*'	"
		_sQuery1 += "										AND			SRD.RD_SEMANA	=	'" + MV_PAR04 + "'	"
		_sQuery1 += "										AND			SRD.RD_DATARQ	=	'" + MV_PAR05 + "'	"
		If	MV_PAR06 = 2	//	Folha
			_sQuery1 += "										AND			SRD.RD_ROTEIR	<>	'FOL'	"
		ElseIf	MV_PAR06 = 3	//	1ª Parc. 13º
			_sQuery1 += "										AND			SRD.RD_ROTEIR	<>	'131'	"
		ElseIf	MV_PAR06 = 4	//	2ª Parc. 13º
			_sQuery1 += "										AND			SRD.RD_ROTEIR	<>	'132'	"
		ElseIf	MV_PAR06 = 5	//	Vlr Extra
			_sQuery1 += "										AND			SRD.RD_ROTEIR	IN	('FOL','131','132','AUT')	"
		EndIf
		_sQuery1 += "										AND			SRD.RD_MAT		=	'" + _sQry->RA_MAT + "'	"
		_sQuery1 += "										AND			SRD.RD_FILIAL	=	'" + xFilial("SRD") + "'	"
		_sQuery1 += "										AND			SRD.RD_TIPO2	=	'A'	"
		_sQuery1 += "										AND			SRV.RV_TIPOCOD	=	'1')	"
	EndIf
EndIf
/****************************************************************************************************/
	/* ALTERADO POR: DARIO JR EM 17/12/2018 *************************************************************/
	/* CONSIDERAR SRC AO INVÉS DE SRI	*****************************************************************/
	if mv_par06 == 4  // 2a parcela do 13o.
		If mv_par03 == 1
			_sQuery += " SELECT SRC.RC_PD Verba, "
			_sQuery += "        SRC.RC_VALOR Valor, "
			_sQuery += "        '  ' Semana, "
			_sQuery += "        SRC.RC_HORAS Horas, "
			_sQuery += "        ' ' Tipo2, "
			_sQuery += "        SRC.RC_DATA DataPagto, "
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC, "
			_sQuery += "        SRV.RV_FILIAL "
			_sQuery += "   FROM "+RETSQLName("SRC")+" SRC, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_ != '*' "
			_sQUery += "    AND SRV.RV_COD      = SRC.RC_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRC.D_E_L_E_T_ != '*'"
			_sQuery += "    AND SRC.RC_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRC.RC_FILIAL   = '" + xFilial("SRC") + "'"
			_sQuery += "	AND	SRC.RC_ROTEIR	=	'132'	"
			/****************************************************************************************************/
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 17/10/2018 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE SALÁRIO - PARA RECIBO QUE NÃO É ADIANTAMENTO	*/
			_sQuery += _sQuery1
			/****************************************************************************************************/
			_sQuery += " ORDER BY SRC.RC_PD "
		Else
			_sQuery += " SELECT SRD.RD_PD Verba, "
			_sQuery += "        SRD.RD_VALOR Valor, "
			_sQuery += "        SRD.RD_SEMANA Semana, "
			_sQuery += "        SRD.RD_HORAS Horas, "
			_sQuery += "        SRD.RD_TIPO2 Tipo2, "
			_sQuery += "        SRD.RD_DATPGT DataPagto, "
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC, "
			_sQuery += "        SRV.RV_FILIAL "
			_sQuery += "   FROM "+RETSQLName("SRD")+" SRD, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_ != '*' "
			_sQUery += "    AND SRV.RV_COD      = SRD.RD_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRD.D_E_L_E_T_ != '*'"
			_sQuery += "    AND SRD.RD_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRD.RD_DATARQ   = '" + MV_PAR05 + "'"
			_sQuery += "    AND SRD.RD_FILIAL   = '" + xFilial("SRD") + "'"
			_sQuery += "	AND	SRD.RD_ROTEIR	=	'132'	"
			/****************************************************************************************************/
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 17/10/2018 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE SALÁRIO - PARA RECIBO QUE NÃO É ADIANTAMENTO	*/
			_sQuery += _sQuery1
			/****************************************************************************************************/
			_sQuery += " ORDER BY SRD.RD_PD "
		EndIf
	else
		If mv_par03 == 1
			_sQuery += " SELECT SRC.RC_PD Verba, "
			_sQuery += "        SRC.RC_VALOR Valor, "
			_sQuery += "        SRC.RC_SEMANA Semana, "
			_sQuery += "        SRC.RC_HORAS Horas, "
			_sQuery += "        SRC.RC_TIPO2 Tipo2, "
			_sQuery += "        SRC.RC_DATA DataPagto, "
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC, "
			_sQuery += "        SRV.RV_FILIAL "
			_sQuery += "   FROM "+RETSQLName("SRC")+" SRC, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_ != '*' "
			_sQUery += "    AND SRV.RV_COD      = SRC.RC_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRC.D_E_L_E_T_ != '*'"
			_sQUery += "    AND SRC.RC_SEMANA   = '" + mv_par04 + "'"
			_sQuery += "    AND SRC.RC_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRC.RC_FILIAL   = '" + xFilial("SRC") + "'"
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 17/10/2018 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE SALÁRIO - PARA RECIBO QUE NÃO É ADIANTAMENTO	*/
			_sQuery += _sQuery1
			/****************************************************************************************************/
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 07/11/2020 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE 13º - PARA RECIBO QUE NÃO É DE 13º			*/
			If	MV_PAR06 = 2	//	Folha
				_sQuery += "										AND			SRC.RC_ROTEIR	IN	('FOL','AUT')	"
			ElseIf	MV_PAR06 = 3	//	1ª Parc. 13º
				_sQuery += "										AND			SRC.RC_ROTEIR	=	'131'	"
			ElseIf	MV_PAR06 = 4	//	2ª Parc. 13º
				_sQuery += "										AND			SRC.RC_ROTEIR	=	'132'	"
			ElseIf	MV_PAR06 = 5	//	Vlr Extra
				_sQuery1 += "								AND			SRC.RC_ROTEIR	NOT IN	('FOL','131','132')	"
			EndIf
			/****************************************************************************************************/			
			_sQuery += " ORDER BY SRC.RC_PD "
		Else
			_sQuery += " SELECT SRD.RD_PD Verba, SRD.RD_VALOR Valor, SRD.RD_SEMANA Semana, SRD.RD_HORAS Horas, SRD.RD_TIPO2 Tipo2, SRD.RD_DATPGT DataPagto,"
			_sQuery += "        SRV.RV_TIPOCOD, "
			_sQuery += "        SRV.RV_DESC, "
			_sQuery += "        SRV.RV_FILIAL "
			_sQuery += "   FROM "+RETSQLName("SRD")+" SRD, "
			_sQuery += "        "+RETSQLName("SRV")+" SRV "
			_sQuery += "  WHERE SRV.D_E_L_E_T_ != '*' "
			_sQUery += "    AND SRV.RV_COD      = SRD.RD_PD "
			_sQuery += "    AND SRV.RV_FILIAL   = '" + xFilial("SRV") + "'"
			_sQuery += "    AND SRD.D_E_L_E_T_ != '*'"
			_sQUery += "    AND SRD.RD_SEMANA   = '" + mv_par04 + "'"
			_sQUery += "    AND SRD.RD_DATARQ   = '" + mv_par05 + "'"
			_sQuery += "    AND SRD.RD_MAT      = '" + _sQry->ra_mat + "'"
			_sQuery += "    AND SRD.RD_FILIAL   = '" + xFilial("SRD") + "'"
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 17/10/2018 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE SALÁRIO - PARA RECIBO QUE NÃO É ADIANTAMENTO	*/
			_sQuery += _sQuery1
			/****************************************************************************************************/
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 07/11/2020 *************************************************************/
			/* DESCONSIDERAR VERBA DE PROVENTO DE ADIANTAMENTO DE 13º - PARA RECIBO QUE NÃO É DE 13º			*/
			If	MV_PAR06 = 2	//	Folha
				_sQuery += "										AND			SRD.RD_ROTEIR	IN	('FOL','AUT')	"
			ElseIf	MV_PAR06 = 3	//	1ª Parc. 13º
				_sQuery += "										AND			SRD.RD_ROTEIR	=	'131'	"
			ElseIf	MV_PAR06 = 4	//	2ª Parc. 13º
				_sQuery += "										AND			SRD.RD_ROTEIR	=	'132'	"
			ElseIf	MV_PAR06 = 5	//	Vlr Extra
				_sQuery1 += "								AND			SRD.RD_ROTEIR	NOT IN	('FOL','131','132','AUT')	"
			EndIf

			/****************************************************************************************************/
			_sQuery += "    ORDER BY SRD.RD_PD "
		EndIf
	endif
	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), '_sQryD', .F., .T.)
	DbSelectArea('_sQryD')
	DbGoTop()
	aLanca := {}
	aProve := {}
	aDesco := {}
	_aBases := "000*706*731*740*776"
	aBases := {}
	Aadd(aBases,{"000 SALARIO BASE",0.00,_sQry->RA_SALARIO })
	TOTPROV := TOTDESC := 0
	Do While !_sQryD->(Eof())
		If !(mv_par06 == 3 .and. (_sQryD->Verba != aCodFol[22,1]))																							//*** Verificar retorno da função Fp_CodFol, e tratar isso no array aCodFol
			If (mv_par06 == 1) .And. (_sQryD->Verba == aCodFol[7,1])      // Desconto de Adto
				fSomaPd("P",aCodFol[6,1],_sQryD->HORAS,_sQryD->VALOR)
				TOTPROV += _sQryD->VALOR
			Elseif (mv_par06 == 1) .And. (_sQryD->Verba == aCodFol[12,1])
				fSomaPd("D",aCodFol[9,1],_sQryD->HORAS,_sQryD->VALOR)
				TOTDESC += _sQryD->VALOR
			Elseif (mv_par06 == 1) .And. (_sQryD->Verba == aCodFol[8,1])
				fSomaPd("P",aCodFol[8,1],_sQryD->HORAS,_sQryD->VALOR)
				TOTPROV += _sQryD->VALOR
			Else
				If PosSrv(_sQryD->Verba , _sQryD->RV_FILIAL , "RV_TIPOCOD" ) == "1"
					If (mv_par06 #1) .Or. (mv_par06 == 1 .And. PosSrv(_sQryD->Verba,_sQryD->RV_FILIAL,"RV_ADIANTA") == "S")
						fSomaPd("P",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
						TOTPROV += _sQryD->Valor
					Endif
				Elseif PosSrv( _sQryD->Verba ,_sQryD->RV_FILIAL, "RV_TIPOCOD" ) == "2"
					If (mv_par06 #1) .Or. (mv_par06 == 1 .And. PosSrv(_sQryD->Verba,_sQryD->RV_FILIAL,"RV_ADIANTA") == "S")
						fSomaPd("D",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
						TOTDESC += _sQryD->Valor
					Endif
				Elseif PosSrv( _sQryD->Verba , _sQryD->RV_FILIAL , "RV_TIPOCOD" ) == "3"
					If (mv_par06 #1) .Or. (mv_par06 == 1 .And. PosSrv(_sQryD->Verba,_sQryD->RV_FILIAL,"RV_ADIANTA") == "S")
						fSomaPd("B",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
					Endif
				Endif
			Endif
		Endif
		If	mv_par06 == 3 .and. PosSrv(_sQryD->Verba,_sQryD->RV_FILIAL,"RV_REF13") == "S" .and. (_sQryD->Verba != aCodFol[22,1])
			If PosSrv(_sQryD->Verba , _sQryD->RV_FILIAL , "RV_TIPOCOD" ) == "1"
				fSomaPd("P",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
				TOTPROV += _sQryD->Valor
			Elseif PosSrv( _sQryD->Verba ,_sQryD->RV_FILIAL, "RV_TIPOCOD" ) == "2"
				fSomaPd("D",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
				TOTDESC += _sQryD->Valor
			Elseif PosSrv( _sQryD->Verba , _sQryD->RV_FILIAL , "RV_TIPOCOD" ) == "3"
				fSomaPd("B",_sQryD->Verba,_sQryD->HORAS,_sQryD->VALOR)
			Endif
		EndIf
		DbSelectArea('_sQryD')
		_sQryD -> (DbSkip())
	EndDo
	nTermina := Max(Max(LEN(aProve),LEN(aDesco)),LEN(aBases))
	For nCont := 1 To nTermina
		IF nCont <= LEN(aProve)
			nLin := 0000+(nCont*50)
			/****************************************************************************************************/
			/* ALTERADO POR: DARIO JR EM 02/08/2012 *************************************************************/
			/* ALTERAÇÃO DO MODO DE IMPRESSÃO DE RODAPÉ, PARA NÃO SOBREPOR ITENS QUANDO SÃO MAIS DE 15  *********/
			If Len(aProve) > 16
				nLin	:=	nLin + 25
				oPrn:Say(nLin+0330, 0030, aProve[nCont,1]                           , oArial6, 100)
				oPrn:Say(nLin+0330, 0455, TRANSFORM(aProve[nCont,2],'999.99')       , oArial6, 100)
				oPrn:Say(nLin+0330, 0585, TRANSFORM(aProve[nCont,3],"@E 999,999.99"), oArial6N, 100)
				nLin := 1750+(nCont*50)
				oPrn:Say(nLin+0330, 0030, aProve[nCont,1]                           , oArial6, 100)
				oPrn:Say(nLin+0330, 0455, TRANSFORM(aProve[nCont,2],'999.99')       , oArial6, 100)
				oPrn:Say(nLin+0330, 0585, TRANSFORM(aProve[nCont,3],"@E 999,999.99"), oArial6N, 100)				
			Else
				oPrn:Say(nLin+0355, 0030, aProve[nCont,1]                           , oArial8, 100)
				oPrn:Say(nLin+0355, 0455, TRANSFORM(aProve[nCont,2],'999.99')       , oArial8, 100)
				oPrn:Say(nLin+0355, 0585, TRANSFORM(aProve[nCont,3],"@E 999,999.99"), oArial8N, 100)
				nLin := 1750+(nCont*50)
				oPrn:Say(nLin+0355, 0030, aProve[nCont,1]                           , oArial8, 100)
				oPrn:Say(nLin+0355, 0455, TRANSFORM(aProve[nCont,2],'999.99')       , oArial8, 100)
				oPrn:Say(nLin+0355, 0585, TRANSFORM(aProve[nCont,3],"@E 999,999.99"), oArial8N, 100)			
			Endif
			/****************************************************************************************************/
		ENDIF               
		IF nCont <= LEN(aDesco)
			nLin := 0000+(nCont*50)
			oPrn:Say(nLin+0355, 0765, aDesco[nCont,1]                           , oArial8, 100)
			oPrn:Say(nLin+0355, 1185, TRANSFORM(aDesco[nCont,2],'999.99')       , oArial8, 100)
			oPrn:Say(nLin+0355, 1355, TRANSFORM(aDesco[nCont,3],"@E 999,999.99"), oArial8N, 100)
			nLin := 1750+(nCont*50)
			oPrn:Say(nLin+0355, 0765, aDesco[nCont,1]                           , oArial8, 100)
			oPrn:Say(nLin+0355, 1185, TRANSFORM(aDesco[nCont,2],'999.99')       , oArial8, 100)
			oPrn:Say(nLin+0355, 1355, TRANSFORM(aDesco[nCont,3],"@E 999,999.99"), oArial8N, 100)
		ENDIF
		IF nCont <= LEN(aBases)
			If substr((aBases[nCont,1]),1,3)$_aBases
				nLin := 0000+(nCont*50)
				oPrn:Say(nLin+0355, 1515, aBases[nCont,1]                           , oArial8, 100)
				oPrn:Say(nLin+0355, 2055, TRANSFORM(aBases[nCont,2],'999.99')       , oArial8, 100)
				oPrn:Say(nLin+0355, 2140, TRANSFORM(aBases[nCont,3],"@E 999,999.99"), oArial8N, 100)
				nLin := 1750+(nCont*50)
				oPrn:Say(nLin+0355, 1515, aBases[nCont,1]                           , oArial8, 100)
				oPrn:Say(nLin+0355, 2055, TRANSFORM(aBases[nCont,2],'999.99')       , oArial8, 100)
				oPrn:Say(nLin+0355, 2140, TRANSFORM(aBases[nCont,3],"@E 999,999.99"), oArial8N, 100)
			Endif
		Endif
	Next
	
	nLin := 0000
	oPrn:Say(nLin+1250, 0500, TRANS (TOTPROV         ,"@E 999,999,999.99"), oArial10N, 100)
	oPrn:Say(nLin+1250, 1290, TRANS (TOTDESC         ,"@E 999,999,999.99"), oArial10N, 100)
	oPrn:Say(nLin+1250, 2080, TRANS((TOTPROV-TOTDESC),"@E 999,999,999.99"), oArial10N, 100)
	nLin := 1750
	oPrn:Say(nLin+1250, 0500, TRANS (TOTPROV         ,"@E 999,999,999.99"), oArial10N, 100)
	oPrn:Say(nLin+1250, 1290, TRANS (TOTDESC         ,"@E 999,999,999.99"), oArial10N, 100)
	oPrn:Say(nLin+1250, 2080, TRANS((TOTPROV-TOTDESC),"@E 999,999,999.99"), oArial10N, 100)
	_sQryD -> (DbCloseArea())
	restArea(_aAreaQry2)
	
	_sQry -> (DbSkip())
	oPrn:EndPage()
	oPrn:StartPage()
End Do
_sQry -> (DbCloseArea())
restArea(_aAreaQry)

// Encerra pagina
oPrn:EndPage()

//MOSTRA NA TELA
oPrn:Preview()

Return

// --------------------------------------------------------------------------
//IMPRIME O CORPO DO COMPROVANTE
Static Function Dados_Func()

//LOGOTIPO DA EMPRESA
oPrn:SayBitmap(nLin+0015 ,0025 ,CBitmap ,400 ,080)

//BOX DO TITULO lin col lin col
oPrn:Line(nLin+0015, 0015, nLin+1650, 0015) // linha vertical
oPrn:Line(nLin+0015, 2300, nLin+1650, 2300) // linha vertical
oPrn:Line(nLin+0015, 0015, nLin+0015, 2300) // linha horizontal
oPrn:Line(nLin+0100, 0015, nLin+0100, 2300) // linha horizontal
oPrn:Line(nLin+0320, 0015, nLin+0320, 2300) // linha horizontal
oPrn:Line(nLin+0400, 0015, nLin+0400, 2300) // linha horizontal
oPrn:Line(nLin+0400, 0750, nLin+1300, 0750) // linha vertical
oPrn:Line(nLin+0400, 1500, nLin+1400, 1500) // linha vertical
oPrn:Line(nLin+1200, 0015, nLin+1200, 2300) // linha horizontal
oPrn:Line(nLin+1300, 0015, nLin+1300, 2300) // linha horizontal
oPrn:Line(nLin+1400, 0015, nLin+1400, 2300) // linha horizontal
oPrn:Line(nLin+1500, 0015, nLin+1500, 2300) // linha horizontal
oPrn:Line(nLin+1650, 0015, nLin+1650, 2300) // linha horizontal

//CABECALHO
oPrn:Say(nLin+0040, 1000, 'RECIBO DE PAGAMENTO'													, oArial10N	, 100 ) // TITULO
oPrn:Say(nLin+0130, 0025, 'Empresa'             												, oArial8	, 100 ) // TITULO
oPrn:Say(nLin+0126, 0150, alltrim(SM0->M0_NOMECOM)												, oArial10N , 100 )	// RAZAO SOCIAL
oPrn:Say(nLin+0130, 1000, 'CNPJ'                												, oArial8	, 100 ) // TITULO
oPrn:Say(nLin+0126, 1200, transform(SM0->M0_CGC, "@R 99.999.999/9999-99")						, oArial10N , 100 )	// CNPJ EMPRESA
oPrn:Say(nLin+0130, 1800, SM0->M0_CIDCOB														, oArial8	, 100 )	// CIDADE DA EMPRESA
oPrn:Say(nLin+0180, 0025, 'C Custo'             												, oArial8	, 100 ) // TITULO
oPrn:Say(nLin+0180, 0150, _cCCusto																, oArial8	, 100 ) // CENTRO DE CUSTO
If mv_par03 == 2
	oPrn:Say(nLin+0180, 1800, AllTrim(MesExtenso(Val(Substr(mv_par05,5,2))))+" / "+Substr(mv_par05,1,4)	, oArial10, 100 ) // DATA DA IMPRESSAO
Else
	oPrn:Say(nLin+0180, 1800, AllTrim(MesExtenso(dDataBase))+" / "+AllTrim(Str(Year(dDataBase),4))	, oArial10, 100 ) // DATA DA IMPRESSAO
EndIf
oPrn:Say(nLin+0230, 0025, 'Matricula'															, oArial8	, 100 ) // INFORMACOES DO FUNCIONARIO
oPrn:Say(nLin+0230, 0400, 'Nome'																, oArial8	, 100 )
oPrn:Say(nLin+0280, 0025, 'Funcao'																, oArial8	, 100 )
oPrn:Say(nLin+0280, 1800, 'C.B.O.'																, oArial8	, 100 )
oPrn:Say(nLin+0355, 0030, 'P R O V E N T O S'													, oArial8	, 100 )
oPrn:Say(nLin+0355, 0765, 'D E S C O N T O S'													, oArial8	, 100 )
oPrn:Say(nLin+0355, 1515, 'B A S E S'                  											, oArial8	, 100 )
oPrn:Say(nLin+1250, 0030, 'TOTAL BRUTO'															, oArial6	, 100 )
oPrn:Say(nLin+1250, 0765, 'TOTAL DESCONTOS'  													, oArial6	, 100 )
oPrn:Say(nLin+1250, 1515, 'LIQUIDO A RECEBER'        											, oArial6 	, 100 )
oPrn:Say(nLin+1350, 0030, 'CREDITO'																, oArial6	, 100 )
oPrn:Say(nLin+1350, 1515, 'CONTA'																, oArial6	, 100 )
oPrn:Say(nLin+1600, 0025, 'Recebi o valor acima em _________ / _________ / _________  _______________________________________________________________________________', oArial8, 100 )

//IMPRESSAO DAS INFORMACOES DO FUNCIONARIO
oPrn:Say(nLin+0230, 0200, _sQry->ra_mat														, oArial8N  , 100 ) //MATRICULA
oPrn:Say(nLin+0230, 0500, alltrim(_sQry->ra_nome)											, oArial8N  , 100 ) //NOME
oPrn:Say(nLin+0280, 0200, alltrim(_sQry->rj_desc)											, oArial8N  , 100 ) //FUNCAO
oPrn:Say(nLin+0280, 1950, _sQry->rj_codcbo													, oArial8N  , 100 ) //C.B.O.
If !Empty(_sQry->ra_ctdepsa)
	oPrn:Say(nLin+1350, 0200, _sQry->a6_cod+"/"+_sQry->a6_agencia+" - "+alltrim(_sQry->a6_nome)	, oArial8N  , 100 ) //BANCO+AGENCIA
	oPrn:Say(nLin+1350, 1700, alltrim(_sQry->ra_ctdepsa)										, oArial10N , 100 ) //CONTA CORRENTE
EndIf
oPrn:Say(nLin+1450, 0030, alltrim(DESC_MSG1)+" "+alltrim(DESC_MSG2)+" "+alltrim(DESC_MSG3)  , oArial8   , 100 ) //MENSAGEM

Return

// --------------------------------------------------------------------------
Static Function fSomaPd(cTipo,cPd,nHoras,nValor)

Local Desc_paga
//Desc_paga := DescPd(cPd,Sra->Ra_Filial)  // mostra como pagto

//Alert("Desc_paga: " + Desc_paga)

//If Empty(Desc_paga)
	dbSelectArea("SRV")
	dbSetOrder(1)
	dbGoTop()
	If dbSeek(xFilial("SRV") + cPd,.F.)
		Desc_paga	:=	SRV->RV_DESC
	EndIf
	
//EndIf
If cTipo #'B'
	nPos := Ascan(aLanca,{ |X| X[2] = cPd })
	If nPos == 0
		Aadd(aLanca,{cTipo,cPd,Desc_Paga,nHoras,nValor})
	Else
		aLanca[nPos,4] += nHoras
		aLanca[nPos,5] += nValor
	Endif
Else
	If !(cPd $ _aBases)
		Return
	EndIf
Endif

If cTipo = 'P'
	cArray := "aProve"
Elseif cTipo = 'D'
	cArray := "aDesco"
Elseif cTipo = 'B'
	cArray := "aBases"
Endif

nPos := Ascan(&cArray,{ |X| X[1] = cPd })
If nPos == 0
	Aadd(&cArray,{cPd+" "+Desc_Paga,nHoras,nValor })
Else
	&cArray[nPos,2] += nHoras
	&cArray[nPos,3] += nValor
Endif

Return

// --------------------------------------------------------------------------
//Static Function Transforma(dData)
//Return(StrZero(Day(dData),2) +"/"+ StrZero(Month(dData),2) +"/"+ Right(Str(Year(dData)),4))

// --------------------------------------------------------------------------
//CRIA AS PERGUNTAS DO RELATORIO
Static Function _ValidPerg ()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                  PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1   DEFENG1   CNT01 VAR02 DEF02          DEFSPA2        DEFENG2   CNT02 VAR03 DEF03          DEFSPA3        DEFENG3        CNT03 VAR04 DEF04 DEFSPA4 DEFENG4  CNT04 VAR05 DEF05 DEFSPA5  DEFENG5  CNT05 F3     GRPSXG
AADD(_aRegs,{cPerg, "01", "Matricula De        ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "SRA", ""})
AADD(_aRegs,{cPerg, "02", "Matricula Ate       ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "SRA", ""})
AADD(_aRegs,{cPerg, "03", "Pgto. Mensal/Anual  ?", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",   "mv_par03", "Mensal", "", "", "", "", "Anual", "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", ""   , ""})
AADD(_aRegs,{cPerg, "04", "Semana              ?", "",    "",    "mv_ch4", "C", 02, 0,  0,     "G", "",   "mv_par04", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", ""   , ""})
AADD(_aRegs,{cPerg, "05", "AAAAMM (quando anual)", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",   "mv_par05", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", ""   , ""})
AADD(_aRegs,{cPerg, "06", "Tipo de folha       ?", "",    "",    "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Adto"  , "", "", "", "", "Folha", "", "", "", "", "1a.parc.13o.", "", "", "", "", "2a.parc.13o.", "", "", "", "", "Vlr Extra", "", "", "", ""   , ""})
AADD(_aRegs,{cPerg, "07", "Centro Custo De     ?", "",    "",    "mv_ch7", "C", 09, 0,  0,     "G", "",   "mv_par07", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "CTT", ""})
AADD(_aRegs,{cPerg, "08", "Centro Custo Ate    ?", "",    "",    "mv_ch8", "C", 09, 0,  0,     "G", "",   "mv_par08", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "CTT", ""})
AADD(_aRegs,{cPerg, "09", "Mensagem 1          ?", "",    "",    "mv_ch9", "C", 01, 0,  0,     "G", "",   "mv_par09", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "", ""})
AADD(_aRegs,{cPerg, "10", "Mensagem 2          ?", "",    "",    "mv_cha", "C", 01, 0,  0,     "G", "",   "mv_par10", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "", ""})
AADD(_aRegs,{cPerg, "11", "Mensagem 3          ?", "",    "",    "mv_chb", "C", 01, 0,  0,     "G", "",   "mv_par11", ""      , "", "", "", "", ""     , "", "", "", "", ""            , "", "", "", "", ""            , "", "", "", "", ""         , "", "", "", "", ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}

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
