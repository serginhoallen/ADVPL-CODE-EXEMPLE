#include "protheus.ch"
#INCLUDE "colors.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KLLA001   ³ Autor ³ SOLUTIO César Mussi   ³ Data ³01/04/2019³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera parametros MV_ULMES e MV_DBLQMOV                     ³±±
±±³                                                                        ³±±
±±³                                  								       ³±±
±±³ 															           ³±±
±±³																	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ KLL         					                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Alterado: 000000 - Analista - 99/99/9999 - Motivo da Alteracao
*/
User Function KLLA001()

	Local _lRet	:= .T.
	Local _cTitTela	:= "Alteração de parametros de Datas"

	Private aarray  := pswret()
	Private aHeader := {}
	Private aCols   :=  {}
	Private cDescpar := ""
	Private cDescpa1 := ""
	Private cDescpa2 := ""
	Private cTip     := ""
	Private _dDtnew  := ""
	Private _dDtatu  := ""
	Private cAliasX6 := GetNextAlias()

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX6,"SX6",Nil,.F.)

	dbSelectArea(cAliasX6)
	(cAliasX6)->(dbSetOrder(1))

	DbSeek(xFilial("SX6")+"MV_DATAFIN")

	cDescpar := (cAliasX6)->X6_DESCRIC
	cDescpa1 := (cAliasX6)->X6_DESC1
	cDescpa2 := (cAliasX6)->X6_DESC2
	cTip     := (cAliasX6)->X6_TIPO
	cConteu  := (cAliasX6)->X6_CONTEUD
	_dDtatu  := GetMV("MV_DATAFIN")

	aAdd(aHeader,{ "Parâmetro", "X6_VAR", "@E"	, 010,  0,  ".F." ,  " ",  "C",  " " ,    	,		,		,} )

	aAdd(aCols,{"MV_DATAFIN",.F.})
	aAdd(aCols,{"MV_DATAFIS",.F.})
	aAdd(aCols,{"MV_DBLQMOV",.F.})
	aAdd(aCols,{"MV_ULMES",  .F.})
	aAdd(aCols,{"MV_PRELAN", .F.})
	aAdd(aCols,{"MV_ALTLCTO",.F.})
	n:=0
	lgrpcont := .T.

	If substr(aarray[3][34],3,1) <> "X" .or. lgrpcont //Se usuario tiver acesso ao modulo de contabilidade

		DEFINE MSDIALOG oDlgConf TITLE _cTitTela FROM 001,001 TO 271,500 PIXEL

		oGetVis  := MsNewGetDados():New(05, 05, 105, 105,1 , "AllwaysTrue","AllwaysTrue",;
			"",{},0,0,"AllwaysTrue","AllwaysFalse","AllwaysTrue",oDlgconf,aHeader,aCols)

		oGetVis:oBrowse:LHSCROLL := .F.
		oGetVis:oBrowse:LNOHSCROLL := .F.
		@ 005,110 SAY "Valor Atual" SIZE 050,010 PIXEL OF oDlgConf
		@ 005,150 SAY _dDtatu SIZE 050,010 PICTURE "@!" PIXEL OF oDlgConf
		@ 020,110 SAY "Informe a nova Valor" SIZE 050,010 PIXEL OF oDlgConf
		@ 019,170 MSGET o_nMesAlt	VAR _dDtnew 	SIZE 040,8 PICTURE "@!" WHEN .T. PIXEL OF oDlgConf
		@ 034,110 SAY cDescpar SIZE 300,010    PIXEL OF oDlgConf
		@ 044,110 SAY cDescpa1 SIZE 300,010    PIXEL OF oDlgConf
		@ 054,110 SAY cDescpa2 SIZE 300,010    PIXEL OF oDlgConf
		@ 115,015 Button "&Carrega !"	Size 030,012 PIXEL OF oDlgConf Action(CARREGA(oGetVis:oBrowse:NROWPOS))
		@ 115,065 Button "&Atualizar !"	Size 030,012 PIXEL OF oDlgConf Action(iIf(A101ALT(@_dDtnew,acols[oGetVis:oBrowse:NROWPOS][1],oGetVis:oBrowse:NROWPOS),(_lRet:=.T.),Nil))
		@ 115,115 Button "&Sair" 		Size 030,012 PIXEL OF oDlgConf Action(oDlgConf:End())

		ACTIVATE MSDIALOG oDlgConf CENTERED

	Else
		ApMsgInfo("Seu usuário não possui permissão para efetuar as alterações nos Parâmetros.","ATENÇÃO - "+ProcName())
	EndIf

Return(_lRet)

static function CARREGA(nPos)

	Private _aArea   	:= GetArea()
	Private aAreaSX6    := SX6->(GetArea())
	cDescpar := ""
	oDlgConf:refresh()
	dbSelectArea(cAliasX6)
	(cAliasX6)->(dbSetOrder(1))

	IF DbSeek(cfilant+(acols[npos][1]))
	   cTip := (cAliasX6)->X6_TIPO
	else
	   DbSeek(xFilial("SX6")+(acols[npos][1]))
	   cTip := (cAliasX6)->X6_TIPO
    endif
	if cTip =="D"
		_dDtatu  := GetMV(acols[npos][1])
		_dDtnew  := dDatabase
	else
		_dDtatu  := GetMV(acols[npos][1])
		_dDtnew  := " "
	Endif
	cDescpar := SX6->X6_DESCRIC
	cDescpa1 := SX6->X6_DESC1
	cDescpa2 := SX6->X6_DESC2

	oDlgConf:refresh()
	restarea(_aArea)
	restarea(aAreaSX6)
return

Static Function A101ALT(_dDtnew,_cpar,npos)

	Local _lRet		:= .T.
	Local _cIMD101	:= GetArea()

	If ApMsgYesNo("Deseja confirmar a alteração do Parâmetros"+_cPAr,"ATENÇÃO - "+ProcName())
		if cTip =="D"
			PutMV(_cPar,dtos(_dDtnew))//Data limite p/ realizacao de operacoes financeiras
		else
			PutMV(_cPar,Cvaltochar(_dDtnew))
	    Endif
	
		Alert("Parametro Alterado com sucesso","Alteração")
		CARREGA(nPos)
		if cTip =="D"
			_dDtnew := dDatabase
		else
			_dDtnew := " "
		Endif
		oDlgConf:refresh()
	Else
		_lRet	:= .F.
	EndIf

	RestArea(_cIMD101)

Return (_lRet)
