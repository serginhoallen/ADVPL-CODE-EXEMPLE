#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function RH_ABSENT()        // incluido pelo assistente de conversao do AP5 IDE em 07/12/01

	_cAlias:=Alias()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//здддддддддддддддддддддддддд©
//Ё Defini┤└o dos cabe┤alhos Ё
//юдддддддддддддддддддддддддды
	titulo := "Relacao Absenteismo"
	cabec1 := "Matricula Nome do Funcionario      "
	cabec2 := "                                   "
	*****      XXXXXXXXXXXXXXXXXXXXXXXXXX--XXXXXXXXXXXXXXXXXXXX-----XX.XX.XXXX------XXXXXXXXXXXXXXXXXXXX
	*****                1         2         3         4         5         6         7         8         9         10        11        12
	*****      0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789


	ValidPerg()
	Pergunte(cPerg,.F.)      // Pergunta no SX1

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa  regua de impressao                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
/*
_cQuery := " SELECT * "
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN " + FormatIn(MV_PAR09,";")
_cQuery += " ORDER BY PH_FILIAL, PH_MAT, PH_PD"

*/

_cQuery := " SELECT PH_FILIAL, PH_CC, PH_MAT, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD, RA_MAT, RA_SITFOLH, RA_FILIAL, RA_NOME"
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " , " + RETSQLNAME ("SRA") + " SRA "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
_cQuery += " AND PH_FILIAL = RA_FILIAL"
_cQuery += " AND PH_MAT = RA_MAT"
_cQuery += " AND RA_SITFOLH <> 'D'"
If mv_par09 == 1
	_cQuery += " AND RA_CATFUNC = 'H'"
eLSEiF MV_PAR09 == 2
	_cQuery += " AND RA_CATFUNC = 'M'"
ELSE
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
ENDIF

_cQuery += " GROUP BY PH_FILIAL, RA_FILIAL, PH_CC, RA_NOME, PH_MAT, RA_MAT, PH_PD, PH_ABONO, RA_SITFOLH "
_cQuery += " ORDER BY PH_FILIAL, RA_FILIAL, PH_CC, RA_NOME, PH_MAT, RA_MAT"

tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

_cPDAnt:=_trb->PH_PD
_cCCAnt:=_trb->PH_CC
_cMatAnt:=_trb->PH_MAT


do while ! _trb -> (eof ())


	_cMat:=_TRB->PH_MAT
	_cPD :=_TRB->PH_PD
	_cCC :=_TRB->PH_CC
	_cSitfolh:=POSICIONE("SRA",1,xFilial("SRA")+_cMat,"RA_SITFOLH")

	If _cSitFolh == "D"
		DbSelectArea("_TRB")
		DbSkip()
		Loop
	EnDif

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif


	If _primVez == "S"
		li:=li + 3
		@li, 20 PSAY "C E N T R O   D E   C U S T O " + _cCC + POSICIONE("CTT",1,xFilial("CTT")+_cCC,"CTT_DESC01")
		li:=li + 3
		_primVez := "N"
	Endif

	If _cCCAnt <> _cCC

		_HrAfast:= 0
		_HrAfast:=_BuscaAfa(_cMatAnt)
		_TOTAFA+=_HrAfast
		_afaccD+=_HrAfast
		_afaccH+=_TOTAFA * 8.80
		//msgalert(_cMatAnt)
		//msgalert(_totafa)

		li:=li + 1
		@li, 05 PSAY "AFASTAMENTO ..:"
		@li, 40 PSAY alltrim(str(_HrAfast))  + " DIAS/ " + alltrim(str(_HrAfast*8.8)) + " HORAS"


		//_cQuery := " SELECT PH_FILIAL, PH_CC, PH_PD, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
		_cQuery := " SELECT PH_FILIAL, PH_CC, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
		_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
		_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
		_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
		_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
		_cQuery += " AND PH_CC = '" + _cCCAnt + "'"
		_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
		_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
		_cQuery += " GROUP BY PH_FILIAL, PH_CC, PH_PD, PH_ABONO "
		_cQuery += " ORDER BY PH_FILIAL, PH_CC"

		tcquery _cQuery new alias _trb1

		_trb1 -> (dbgotop ())

		li:=li + 2
		@li, 20 PSAY "-------------> TOTAL Centro de Custo...:" + _cCCAnt
		liant:=li
		do while ! _trb1 -> (eof ())
			_cTipoCod:=POSICIONE("SP9",1,xFilial("SP9")+_TRB1->PH_PD,"P9_TIPOCOD")
			li:=li + 1
			@li, 20 PSAY IIF(_TRB1->TOTALAB > 0,_TRB1->PH_ABONO,_TRB1->PH_PD)
			@li, 25 PSAY IIF(_TRB1->TOTALAB > 0,POSICIONE("SP6",1,xFilial("SP6")+_TRB1->PH_ABONO,"P6_DESC"),POSICIONE("SP9",1,xFilial("SP9")+_TRB1->PH_PD,"P9_DESC"))
			@li, 60 PSAY IIF(_TRB1->TOTALAB > 0,_TRB1->TOTALAB,_TRB1->TOTALPD)   Picture "@R 999,999.99"
			DbSelectArea("_TRB1")
			DbSkip()
		EndDo
		li:=li + 1
		@li, 25 PSAY "AFASTAMENTO ..:"
		@li, 60 PSAY alltrim(str(_afaccD))  + " DIAS/ " + alltrim(str(_afaccD * 8.80)) + " HORAS"
		li:=li + 2
		_afaccH := 0
		_afaccD :=0
//		li:=li + 1
		@li, 20 PSAY replicate("-",80)

		li:=li + 3
		@li, 20 PSAY "C E N T R O   D E   C U S T O " + _cCC  + POSICIONE("CTT",1,xFilial("CTT")+_cCC,"CTT_DESC01")

		_trb1 -> (dbclosearea ())

	Endif

	If _cMat <> _cMatAnt

		If _cCC == _cCCAnt .and. _primVez == "N"
			_HrAfast:= 0
			_HrAfast:=_BuscaAfa(_cMatAnt)
			_TOTAFA+=_HrAfast
			_afaccD+=_HrAfast
			_afaccH+=_TOTAFA * 8.80
			//msgalert(_cMatAnt)
			//msgalert(_totafa)

			li:=li + 1
			@li, 05 PSAY "AFASTAMENTO ..:"
			@li, 40 PSAY alltrim(str(_HrAfast))  + " DIAS/ " + alltrim(str(_HrAfast*8.8)) + " HORAS"
		ENDIF

		li:=li + 2
		@li, 00 PSAY _TRB->PH_MAT
		@li, 10 PSAY POSICIONE("SRA",1,_TRB->PH_FILIAL+_TRB->PH_MAT,"RA_NOME")
	Endif


	li:=li + 1
	@li, 00 PSAY IIF(_TRB->TOTALAB > 0,_TRB->PH_ABONO,_TRB->PH_PD)
	@li, 05 PSAY IIF(_TRB->TOTALAB > 0,POSICIONE("SP6",1,xFilial("SP6")+_TRB->PH_ABONO,"P6_DESC"),POSICIONE("SP9",1,xFilial("SP9")+_TRB->PH_PD,"P9_DESC"))
	@li, 40 PSAY IIF(_TRB->TOTALAB > 0,_TRB->TOTALAB,_TRB->TOTALPD)   Picture "@R 999,999.99"

	_xInicio:="N"
	_cMatAnt:=_TRB->PH_MAT
	_cPdAnt:=IIF(_TRB->TOTALAB > 0,_TRB->PH_ABONO,_TRB->PH_PD)
	_cCCAnt:=_trb->PH_CC

	DbSelectArea("_TRB")
	DbSkip()
EndDo

_HrAfast:= 0
_HrAfast:=_BuscaAfa(_cMatAnt)
_TOTAFA+=_HrAfast
_afaccD+=_HrAfast
_afaccH+=_TOTAFA * 8.80
//msgalert(_cMatAnt)
//msgalert(_totafa)

li:=li + 1
@li, 05 PSAY "AFASTAMENTO ..:"
@li, 40 PSAY alltrim(str(_HrAfast))  + " DIAS/ " + alltrim(str(_HrAfast*8.8)) + " HORAS"

//_cQuery := " SELECT PH_FILIAL, PH_CC, PH_PD, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
_cQuery := " SELECT PH_FILIAL, PH_CC, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC = '" + _cCCAnt + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
_cQuery += " GROUP BY PH_FILIAL, PH_CC, PH_PD, PH_ABONO "
_cQuery += " ORDER BY PH_FILIAL, PH_CC"

tcquery _cQuery new alias _trb1

_trb1 -> (dbgotop ())

li:=li + 2
@li, 25 PSAY "-------------> TOTAL Centro de Custo...:" + _cCCAnt
liant:=li
do while ! _trb1 -> (eof ())
	_cTipoCod:=POSICIONE("SP9",1,xFilial("SP9")+_TRB1->PH_PD,"P9_TIPOCOD")
	li:=li + 1
	@li, 00 PSAY IIF(_TRB1->TOTALAB > 0,_TRB1->PH_ABONO,_TRB1->PH_PD)
//	@li, 05 PSAY POSICIONE("SP9",1,xFilial("SP9")+_TRB1->PH_PD,"P9_DESC")
	@li, 05 PSAY IIF(_TRB1->TOTALAB > 0,POSICIONE("SP6",1,xFilial("SP6")+_TRB1->PH_ABONO,"P6_DESC"),POSICIONE("SP9",1,xFilial("SP9")+_TRB1->PH_PD,"P9_DESC"))
	@li, 40 PSAY IIF(_TRB1->TOTALAB > 0,_TRB1->TOTALAB,_TRB1->TOTALPD)   Picture "@R 999,999.99"
	DbSelectArea("_TRB1")
	DbSkip()
EndDo
li:=li + 1
@li, 25 PSAY "AFASTAMENTO ..:"
@li, 60 PSAY alltrim(str(_afaccD))  + " DIAS/ " + alltrim(str(_afaccD * 8.80)) + " HORAS"
li:=li + 2
_afaccH := 0
_afaccD :=0

_trb -> (dbclosearea ())
_trb1 -> (dbclosearea ())

//total geral do periodo selecionado

LI:= LI + 4
@li, 20 PSAY replicate("-",80)
LI:= LI + 1
@li, 20 PSAY "RESUMO DO PERIODO...." +dtoc(mv_par07) + " a " + dtoc(mv_par08)

//_cQuery := " SELECT PH_FILIAL, PH_PD, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
_cQuery := " SELECT PH_FILIAL, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('009','010','011','012','013','014','019','020')
_cQuery += " GROUP BY PH_FILIAL, PH_PD, PH_ABONO "
_cQuery += " ORDER BY PH_FILIAL, PH_PD, PH_ABONO"

tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

_TotHex:=0
_TotFal:=0
_TotAbo:=0
_TotHex1:=0
_TotFal2:=0
_TotAbo3:=0

Do While !eof()

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	li:=li + 1
	@li, 20 PSAY IIF(_TRB->TOTALAB > 0,_TRB->PH_ABONO,_TRB->PH_PD)
//	@li, 25 PSAY POSICIONE("SP9",1,xFilial("SP9")+_TRB->PH_PD,"P9_DESC")
	@li, 25 PSAY IIF(_TRB->TOTALAB > 0,POSICIONE("SP6",1,xFilial("SP6")+_TRB->PH_ABONO,"P6_DESC"),POSICIONE("SP9",1,xFilial("SP9")+_TRB->PH_PD,"P9_DESC"))
	@li, 60 PSAY IIF(_TRB->TOTALAB > 0,_TRB->TOTALAB,_TRB->TOTALPD)   Picture "@R 999,999.99"

	If _TRB->PH_PD$"042*043*044*048*100*101*102*103*104*105*106*107*108*109*110*111" .and. _TRB->TOTALAB == 0
		_TotHex+=_TRB->TOTALPD
	Endif

	If _TRB->PH_PD$"007*008*009*010*011*012*013*014*019*020*021" .and. _TRB->TOTALAB == 0
		_TotFal+=_TRB->TOTALPD
	Endif

	If _TRB->TOTALAB > 0
		_TotAbo+=_TRB->TOTALAB
	Endif


	DbSelectArea("_TRB")
	DbSkip()
EndDo
li:=li + 1
_DURARES:=0
_DURARES:=_AfaGeral()
@li, 25 PSAY "AFASTAMENTO ..:"
@li, 60 PSAY alltrim(str(_DURARES))  + " DIAS/ " + alltrim(str(_DURARES * 8.80)) + " HORAS"
li:=li + 2

LI:=LI + 1
@li, 20 PSAY replicate("-",80)
LI:=LI + 3
@li, 20 PSAY "Totais para a Empresa " + SM0->M0_NOMECOM
LI:=LI + 2
@li, 20 PSAY "Horas Extras"
@li, 50 PSAY _TotHex Picture "@R 9,999.99"
LI:=LI + 1

//_cQuery := " SELECT PH_FILIAL, PH_PD, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
_cQuery := " SELECT PH_FILIAL, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD"
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('042','043','044','048','100','101','102','103','104','105','106','107','108','109','110','111')"
_cQuery += " GROUP BY PH_FILIAL, PH_PD, PH_ABONO "
_cQuery += " ORDER BY PH_FILIAL, PH_PD, PH_ABONO"

tcquery _cQuery new alias _trb8

_trb8 -> (dbgotop ())

Do While !eof()

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	@li, 20 PSAY _TRB8->PH_PD
	@li, 25 PSAY POSICIONE("SP9",1,xFilial("SP9")+_TRB8->PH_PD,"P9_DESC")
	@li, 60 PSAY ((_TRB8->TOTALPD / _TotHex) * 100)   Picture "@R 999.99"
	@li, 68 PSAY "%"
	LI:=LI + 1

	DbSelectArea("_TRB8")
	DbSkip()
EndDo


_trb -> (dbclosearea ())
_trb8 -> (dbclosearea ())

//-----------------------------

LI:=LI + 1
@li, 20 PSAY "Horas Nao Trabalhadas"
@li, 50 PSAY _TotFal Picture "@R 9,999.99"
@li, 65 PSAY _TotFal / 8.48 Picture "@R 9,999.99"
@li, 75 PSAY "Dias"
LI:=LI + 1

//_cQuery := " SELECT PH_FILIAL, PH_PD, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
_cQuery := " SELECT PH_FILIAL, PH_PD,SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('007','008','009','010','011','012','013','014','019','020','021')"
_cQuery += " GROUP BY PH_FILIAL, PH_PD, PH_ABONO "
_cQuery += " ORDER BY PH_FILIAL, PH_PD, PH_ABONO"

tcquery _cQuery new alias _trb8

_trb8 -> (dbgotop ())

Do While !eof()

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	If _TRB8->TOTALAB > 0
		DbSelectArea("_TRB8")
		DbSkip()
		Loop
	Endif

	@li, 20 PSAY _TRB8->PH_PD
	@li, 25 PSAY POSICIONE("SP9",1,xFilial("SP9")+_TRB8->PH_PD,"P9_DESC")
	@li, 60 PSAY ((_TRB8->TOTALPD / _TotFal) * 100)   Picture "@R 999.99"
	@li, 68 PSAY "%"
	LI:=LI + 1

	DbSelectArea("_TRB8")
	DbSkip()
EndDo

_trb8 -> (dbclosearea ())

//-------------------------------------------

LI:=LI + 1
@li, 20 PSAY "Horas Abonadas"
@li, 50 PSAY _TotAbo Picture "@R 9,999.99"
@li, 65 PSAY _TotAbo / 8.48 Picture "@R 9,999.99"
@li, 75 PSAY "Dias"
LI:=LI + 1

//_cQuery := " SELECT PH_FILIAL, SUM(PH_QTABONO) AS TOTALAB , PH_ABONO, SUM (PH_QUANTC) AS TOTALPD"
_cQuery := " SELECT PH_FILIAL, SUM(CAST(PH_QTABONO AS INTEGER) + (((PH_QTABONO - CAST(PH_QTABONO AS INTEGER))*100)/60))  AS TOTALAB, PH_ABONO, SUM(CAST(PH_QUANTC AS INTEGER) + (((PH_QUANTC - CAST(PH_QUANTC AS INTEGER))*100)/60)) AS TOTALPD
_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
_cQuery += " AND PH_PD IN ('007','008','009','010','011','012','013','014','019','020','021')"
_cQuery += " AND PH_ABONO > '000'"
_cQuery += " GROUP BY PH_FILIAL, PH_ABONO "
_cQuery += " ORDER BY PH_FILIAL, PH_ABONO"

tcquery _cQuery new alias _trb8

_trb8 -> (dbgotop ())

Do While !eof()

	If li>56
		cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
	Endif

	If _TRB8->TOTALAB == 0
		DbSelectArea("_TRB8")
		DbSkip()
		Loop
	Endif

	@li, 20 PSAY _TRB8->PH_ABONO
	@li, 25 PSAY POSICIONE("SP6",1,xFilial("SP6")+_TRB8->PH_ABONO,"P6_DESC")
	@li, 60 PSAY ((_TRB8->TOTALAB / _TotAbo) * 100)   Picture "@R 999.99"
	@li, 68 PSAY "%"
	LI:=LI + 1

	DbSelectArea("_TRB8")
	DbSkip()
EndDo

_trb8 -> (dbclosearea ())

li:=li + 1
_DURARES:=0
_DURARES:=_AfaGeral()
@li, 25 PSAY "AFASTAMENTO ..:"
@li, 60 PSAY alltrim(str(_DURARES))  + " DIAS/ " + alltrim(str(_DURARES * 8.80)) + " HORAS"
li:=li + 2


//------------------------------------------

//TURNOVER

//No. de demissoes + No. de Admissoes
//___________________________________
//                2
//___________________________________
//   No. de funcionarios Ativos


LI:=LI + 1
@li, 20 PSAY "TURNOVER"
LI:=LI + 2

_cQuery := " SELECT COUNT(RA_MAT) AS DEM"
_cQuery += " FROM " + RETSQLNAME ("SRA") + " SRA "
_cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RA_DEMISSA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
If mv_par09 == 1
	_cQuery += " AND RA_CATFUNC = 'H'"
eLSEiF MV_PAR09 == 2
	_cQuery += " AND RA_CATFUNC = 'M'"
ELSE
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
ENDIF

tcquery _cQuery new alias _trb9

_nDem:=_trb9->DEM

_trb9 -> (dbgotop ())


_cQuery := " SELECT COUNT(RA_MAT) AS ADM"
_cQuery += " FROM " + RETSQLNAME ("SRA") + " SRA "
_cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RA_ADMISSA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
If mv_par09 == 1
	_cQuery += " AND RA_CATFUNC = 'H'"
eLSEiF MV_PAR09 == 2
	_cQuery += " AND RA_CATFUNC = 'M'"
ELSE
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
ENDIF

tcquery _cQuery new alias _trb10

_nAdm:=_trb10->ADM

_trb10 -> (dbgotop ())

_cQuery := " SELECT COUNT(RA_MAT) AS ATI"
_cQuery += " FROM " + RETSQLNAME ("SRA") + " SRA "
_cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
_cQuery += " AND RA_SITFOLH NOT IN ('D','A')
_cQuery += " AND RA_ADMISSA <= '" + DTOS(MV_PAR07) + "'"
If mv_par09 == 1
	_cQuery += " AND RA_CATFUNC = 'H'"
eLSEiF MV_PAR09 == 2
	_cQuery += " AND RA_CATFUNC = 'M'"
ELSE
	_cQuery += " AND RA_CATFUNC IN ('H','M')"
ENDIF

tcquery _cQuery new alias _trb11

_nAti:=_trb11->ATI

_trb11 -> (dbgotop ())


If li>56
	cabec(titulo,cabec1,cabec2,wnrel,tamanho,nTipo)
Endif

@li, 60 PSAY (((_nDem + _nAdm)/2)/_nAti)*100 Picture "@R 999.99"
@li, 68 PSAY "%"
LI:=LI + 1

//------------------------------------------


//UN_GRAF()

SetPrc(0,0)                              // (Zera o Formulario)

Set Device To Screen

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() //Libera fila de relatorios em spool (Tipo Rede Netware)


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria Perguntas no SX1                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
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
	AADD(aRegs,{cPerg,"09","Categoria          ?","","","mv_ch9","C",8,0,0,"C","","mv_par08","Horista","","","","","Mensalista","","","","","Ambos","","","","","","","","","","","","","","",""})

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


//Grafico


Static Function UN_GRAF()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de Variaveis                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local aDados := {}
	Local nz:=0
	Local dData
	Local oRadio := {"Diario","Mensal","Anual"}
	Local oDlg2
	Private cTitulo:="R.H. - "
//Private cPerg := padr("FTGR01",len(SX1->X1_GRUPO)," ")
//Private mv_par03:= 1
	Private aGraph := {} // DATA, VALOR


	cTitulo+="Evento X Qte Horas" +" - "+AllTrim(SM0->M0_NOME)+"/"+SM0->M0_FILIAL

	MsgRun("Selecionando os Registros, Aguarde...","",{|| CursorWait(), DADOS(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,MV_PAR08) ,CursorArrow()})

// Chama funcao generica para montagem de grafico
/*
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Funcao generica para montagem de dialog com grafico        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                            Ё╠╠
╠╠Ё        01Ё ExpC1 = Titulo da Janela                                   Ё╠╠
╠╠Ё        02Ё ExpL1 = Flag indicando se inicializa grafico em 3 dimensoesЁ╠╠
╠╠Ё        03Ё ExpL2 = Flag indicando se mostra menu para mudar caracterisЁ╠╠
╠╠Ё          Ё ticas do grafico como tipo e numero de dimensoes (2 ou 3)  Ё╠╠
╠╠Ё        04Ё ExpL3 = Indica se muda a cor em cada barra ou faixa de vlr Ё╠╠
╠╠Ё        05Ё ExpN1 = Indica o tipo inicial do grafico                   Ё╠╠
╠╠Ё        06Ё ExpN2 = Indica a cor inicial dos valores apresentados      Ё╠╠
╠╠Ё        07Ё ExpA1 = Array com os dados a serem apresentados. Dimensoes:Ё╠╠
╠╠Ё          Ё [1] Nome a ser colocado no eixo x (Caracter)               Ё╠╠
╠╠Ё          Ё [2] Valor do eixo y (Numerico)                             Ё╠╠
╠╠Ё        08Ё ExpC2 = Alias do arquivo de trabalho que contem os dados   Ё╠╠
╠╠Ё        09Ё ExpA2 = Array com os campos que devem ter o conteudo lido  Ё╠╠
╠╠Ё          Ё [1] Nome do campo que tem os dados do eixo x (Caracter)    Ё╠╠
╠╠Ё          Ё [2] Nome do campo que tem os valores do eixo y (Caracter)  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
*/

	MatGraph(cTitulo,.T.,.T.,.T.,2,5,aGraph)

Return

//SQL DE DADOS

Static Function DADOS(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06,MV_PAR07,MV_PAR08)


	_cQuery := " SELECT PH_FILIAL, PH_PD, SUM (PH_QUANTC) AS TOTALPD, PH_ABONO, SUM(PH_QTABONO) AS TOTALAB"
	_cQuery += " FROM " + RETSQLNAME ("SPH") + " SPH "
	_cQuery += " WHERE SPH.D_E_L_E_T_ <> '*'"
	_cQuery += " AND PH_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	_cQuery += " AND PH_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
	_cQuery += " AND PH_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	_cQuery += " AND PH_DATA BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08) + "'"
	_cQuery += " AND PH_PD IN ('105','106','107','116','120','121','437','462','463','466','503')"
	_cQuery += " GROUP BY PH_FILIAL, PH_PD ,PH_ABONO"
	_cQuery += " ORDER BY PH_FILIAL"


	tcquery _cQuery new alias _trb4

	_trb4 -> (dbgotop ())

	Do While !eof()

		_nEvent:=IIF(_TRB4->TOTALAB > 0,POSICIONE("SP6",1,xFilial("SP6")+_TRB4->PH_ABONO,"P6_DESC"),POSICIONE("SP9",1,xFilial("SP9")+_TRB4->PH_PD,"P9_DESC"))

		If TOTALAB > 0
//	aAdd(aGraph,{_TRB4->PH_ABONO, TOTALAB})
			aAdd(aGraph,{_nEvent, TOTALAB})
		Else
//	aAdd(aGraph,{_TRB4->PH_PD, TOTALPD})
			aAdd(aGraph,{_nEvent, TOTALPD})
		Endif

		dbSkip()
	End
	dbCloseArea("_TRB4")
Return

Static Function _BuscaAfa(_cmatAnt)

	_DURACAO :=0
	cQuery := "SELECT RA_FILIAL,RA_MAT,RA_NOME,R8_DATAINI,R8_DATAFIM, R8_TIPOAFA, R8_DURACAO FROM " + RetSqlName('SRA') +" SRA, "+ RetSqlName('SR8') + " SR8"
	cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	cQuery += " AND SR8.D_E_L_E_T_ <> '*'
	cQuery += " AND RA_FILIAL = R8_FILIAL
	cQuery += " AND RA_MAT = R8_MAT
	cQuery += " AND R8_TIPOAFA <> '001'
	cQuery += " AND RA_SITFOLH <> 'D'"
	cQuery += " AND (R8_DATAINI BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "'"
	cQuery += " OR R8_DATAFIM BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "')"
	cQuery += " AND R8_MAT = '" + _cmatAnt + "'"

	TCQUERY cQuery NEW ALIAS "_TRB9"

	_DESC:=POSICIONE("RCM",1,xFilial("RCM")+_TRB9->R8_TIPOAFA,"RCM_DESCRI")
	_INI:=R8_DATAINI
	_FIM:=R8_DATAFIM
	_DURACAO:=_TRB9->R8_DURACAO
	_TIPOAFA:= substr(R8_DATAINI,7,2)+"/"+substr(R8_DATAINI,5,2)+"/"+substr(R8_DATAINI,1,4) + " - " + substr(R8_DATAFIM,7,2)+"/"+substr(R8_DATAFIM,5,2)+"/"+substr(R8_DATAFIM,1,4) + " - " + ALLTRIM(_DESC)

	//msgalert(cQuery)
	_trb9 -> (dbclosearea ())

Return _DURACAO



Static Function _AfaGeral()

	_DURACAO :=0
	cQuery := "SELECT RA_FILIAL,RA_MAT,RA_NOME,R8_DATAINI,R8_DATAFIM, R8_TIPOAFA, R8_DURACAO FROM " + RetSqlName('SRA') +" SRA, "+ RetSqlName('SR8') + " SR8"
	cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'
	cQuery += " AND SR8.D_E_L_E_T_ <> '*'
	cQuery += " AND RA_FILIAL = R8_FILIAL
	cQuery += " AND RA_MAT = R8_MAT
	cQuery += " AND R8_TIPOAFA <> '001'
	cQuery += " AND RA_SITFOLH <> 'D'"
	cQuery += " AND R8_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	cQuery += " AND R8_MAT BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "'"
	cQuery += " AND RA_CC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	cQuery += " AND (R8_DATAINI BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "'"
	cQuery += " OR R8_DATAFIM BETWEEN '" + DTOS(MV_PAR07) + "' AND '" + DTOS(MV_PAR08)+ "')"
//	cQuery += " AND R8_MAT = '" + _cmatAnt + "'"

	TCQUERY cQuery NEW ALIAS "_TRB9"

	_DESC:=POSICIONE("RCM",1,xFilial("RCM")+_TRB9->R8_TIPOAFA,"RCM_DESCRI")
	_INI:=R8_DATAINI
	_FIM:=R8_DATAFIM
	_DURACAO:=_TRB9->R8_DURACAO
	_TIPOAFA:= substr(R8_DATAINI,7,2)+"/"+substr(R8_DATAINI,5,2)+"/"+substr(R8_DATAINI,1,4) + " - " + substr(R8_DATAFIM,7,2)+"/"+substr(R8_DATAFIM,5,2)+"/"+substr(R8_DATAFIM,1,4) + " - " + ALLTRIM(_DESC)

	//msgalert(cQuery)
	_trb9 -> (dbclosearea ())

Return _DURACAO
