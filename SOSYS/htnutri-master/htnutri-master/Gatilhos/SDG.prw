//{HT} ================================================================================
//{HT} 000006 = User Function DgCusto
//{HT} 000127 = User Function TM050TOK
//{HT} ================================================================================
#INCLUDE "fileio.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE  ENTER CHR(13)+CHR(10)

User Function TM050TOK
//=====================================================//
//NOMEAR: SDG.PRW
//NOMEFU: TM050TOK
//INICIO: 28/06/2017 - MACHADO
//APL001: para validar inclusao de documento transportado
//CHM001:
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
Local cLote  :=m->DTC_LOTNFC
Local lRet  := .T.
Local cQuery :=""
Local nt   :=0
Local tmArea :=getArea()
u_ponto("TM050TOK")
if altera
	return .T.
endif
//nOpcx - Numerico
//oDlg - Array of record
//aRatPesM3 - Array contendo dados do peso cubado do documento
//aValInf - Array contendo dados do valor informado
for nt:=1 to len(aCols)
	if !empty(aCols[nt][24])
		cQuery:="SELECT * FROM DTC010 WHERE DTC_FILIAL='"+xFilial("DTC")+"'"
		cQuery+=" AND D_E_L_E_T_=' '"
		cQuery+=" AND DTC_NFEID='"+aCols[nt][24]+"'"
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
		DBGOTOP()
		if !eof()
			Alert('A Nota '+TW1->DTC_NUMNFC+' ja está no Lote '+TW1->DTC_LOTNFC)
			lRet:=.F.
		endif
		dbselectarea("TW1")
		dbclosearea()
	endif
next
RestArea(tmArea)
Return lRet
//*************************************************************************
USER FUNCTION OUTVAL
//=====================================================//
//NOMEAR: SDG.PRW
//NOMEFU: OUTVAL
//INICIO: 10/01/18 - MACHADO
//APL001: Gera outros valores (comissões) em Custos de Transporte por placa num período.
//CHM001: browse da TMSA070 (ver TM070MNU())
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
Private cPlaca     := Space(7)
Private dFim       := CtoD(" ")
Private dIni       := CtoD(" ")
SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oGet1","oGet2","oGet3","Gera","Sai")
SetPrvt("oSay7","oSay8","oSay9","oSay10")
oDlg1      := MSDialog():New( 092,232,450,715,"Gera Outros Valores (Comissões)",,,.F.,,,,,,.T.,,,.T. )
oSay1      := TSay():New( 008,036,{||"Esta rotina gera lançamentos  013 e 014 em Custos de Transporte"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,008)
oSay2      := TSay():New( 020,008,{||"É imprescindível que os Custos Já tenham sido lançandos ANTES da execução desta rotina"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,224,008)
oSay3      := TSay():New( 032,048,{||" para que as comissões sejam calculadas corretamente."},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
oSay4      := TSay():New( 052,040,{||"Veiculo Placa:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
oSay5      := TSay():New( 052,116,{||"Considerar Viagens de:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
oSay6      := TSay():New( 064,144,{||"Até:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,012,008)
oGet1      := TGet():New( 064,040,{|u| If(PCount()>0,cPlaca:=u,cPlaca)},oDlg1,032,008,'!!!!!!!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPlaca",,)
oGet2      := TGet():New( 064,104,{|u| If(PCount()>0,dIni:=u,dIni)},oDlg1,030,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dIni",,)
oGet3      := TGet():New( 064,160,{|u| If(PCount()>0,dFim:=u,dFim)},oDlg1,030,008,'',/*{||dFim<dDatabase}*/,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dFim",,)
Gera       := TButton():New( 096,060,"Gera",oDlg1,{|| DG013014() },037,012,,,,.T.,,"",,,,.F. )
Sai        := TButton():New( 096,132,"Sai",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
/*
oSay7      := TSay():New( 120,080,{||" Inicio e Fim devem ser os mesmos"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
oSay8      := TSay():New( 132,080,{||"        usados para o acerto."} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
oSay9      := TSay():New( 144,080,{||"     Fim deve ser menor que :"}     ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
oSay10     := TSay():New( 156,080,{||"              "+dtoc(dDatabase)}    ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
*/
oDlg1:Activate(,,,.T.)

If MsgYesNo('Deseja Gera Outros Valores (Comissões) ???')
	U_Acertos()
EndIf

Return()
Static Function DG013014
Local cQuery   :=""
Local prxdgitem:=1
Local prxdgdoc :=NextNumero("SDG",1,"DG_DOC",.T.)
Local prxdgseq
Local dgfil    :=xFilial("SDG")
Local hoje     :=DDatabase
If dIni>dFim
	alert('Periodo Inválido !')
	return
endif
// RELACAO DE VIAGENS DESTA PLACA NO PERIODO.
cQuery :="SELECT DISTINCT DTQ_VIAGEM"
cQuery +=" FROM DTQ010 DTQ"
cQuery +="  INNER JOIN DTR010 DTR ON (DTQ_VIAGEM+DTQ_FILORI=DTR_VIAGEM+DTR_FILORI)"
cQuery +=" WHERE DTQ_ACERTO=''"   // EVITA QUE UMA VIAGEM ENTRE EM MAIS DE UM ACERTO.
/*
cQuery +="  AND DTQ_DATENC>='"+DTOS(dini)+"'"
cQuery +="  AND DTQ_DATENC<='"+DTOS(dfim)+"'"
*/
cQuery +="  AND DTQ_DATGER>='"+DTOS(dini)+"'"
cQuery +="  AND DTQ_DATGER<='"+DTOS(dfim)+"'"

cQuery +="  AND DTQ.D_E_L_E_T_<>'*'"
cQuery +="  AND DTR_CODVEI='"+cplaca+"'"
cQuery +="  AND DTR.D_E_L_E_T_<>'*'"
cQuery  := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM1",.T.,.T.)
dbgotop()
IF EOF()
	alert("Não localizei nenhuma viagem neste periodo !")
	dbclosearea()
	return
ENDIF
dgcodfor:=posicione("DA3",1,xFilial("DA3")+cPlaca,"DA3_CODFOR")

Do while !eof()
	
	lImprime := .T.
	cQuery:="SELECT DG_VIAGEM, SUM(DG_CUSTO1) AS CUSTO"
	cQuery+=" FROM SDG010 WHERE D_E_L_E_T_<>'*'"
	cQuery+=" AND DG_VIAGEM="+pm1->dtq_viagem
	cQuery+=" AND DG_CODDES<>'014'"
	cQuery+=" AND DG_CODDES<>'013'"
	cQuery+=" AND D_E_L_E_T_=' '"
	cQuery+=" GROUP BY DG_VIAGEM"
	cQuery  := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"DESP",.T.,.T.)
	If Eof()
		If !MsgYesNo('Não achei despesas para viagem: '+PM1->DTQ_VIAGEM+Space(10)+ENTER+'DESEJA IMPRIMIR ESSA VIAGEM ???')
			lImprime := .F.
		EndIf
	ENDIF
	IIF(Select('DESP')!=0, DESP->(DbCloseArea()), )
	
	
	
	If lImprime
		
		nValFre   :=0
		// busca os Ctes da Viagem
		cQuery :="SELECT SUM(DT6_VALFRE) AS VALFRE FROM DT6010 WHERE DT6_NUMVGA='"+pm1->dtq_viagem+"'"
		cQuery +=" AND DT6_FILORI='"+dgfil+"'"
		cQuery +=" AND D_E_L_E_T_<>'*' "
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
		DBGOTOP()
		nValFre:=TW1->valfre
		dbselectarea("TW1")
		DBCLOSEAREA()
		if nValFre==0
			alert("Nao Achei o Frete em DT6 da Viagem: "+pm1->dtq_viagem)
		endif
		// verifica CTes de complemento  // 10/08/16
		cQuery :="SELECT SUM(DT6_VALFRE) AS VALFRE FROM DT6010"
		cQuery +=" WHERE DT6_DOCDCO IN (SELECT DT6_DOC FROM DT6010 WHERE DT6_NUMVGA='"+pm1->dtq_viagem+"'AND DT6_FILORI='"+dgfil+"' AND D_E_L_E_T_=' ') "
		cQuery +=" AND DT6_FILORI='"+dgfil+"'"
		cQuery +=" AND D_E_L_E_T_<>'*' "
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
		DBGOTOP()
		if eof()
			alert('Nao achei complementos para viagem: '+pm1->dtq_viagem)
		ENDIF
		nValFre+=TW1->valfre
		dbselectarea("TW1")
		DBCLOSEAREA()
		DBSELECTAREA("SDG")
		prxdgseq:=ProxNum()
		dgtotal :=nValFre*0.05
		RecLock("SDG",.t.)
			SDG->DG_FILIAL	:=dgfil
			SDG->DG_ITEM	:=padl(prxdgitem,2,'0')
			SDG->DG_DOC		:=prxdgdoc
			SDG->DG_EMISSAO:=hoje
			SDG->DG_CODDES	:='013'
			SDG->DG_FILORI	:=dgfil
			SDG->DG_CODVEI	:=cPlaca
			SDG->DG_VIAGEM	:=pm1->dtq_viagem
			SDG->DG_TOTAL	:=dgtotal
			SDG->DG_PERC	:=100
			SDG->DG_CUSTO1	:=dgtotal
			SDG->DG_CUSTO5	:=dgtotal
			SDG->DG_VALCOB	:=dgtotal
			SDG->DG_ORIGEM	:='SDG'
			SDG->DG_TES		:='999'
			SDG->DG_STATUS	:='3'
			SDG->DG_DATVENC:=hoje
			SDG->DG_DATBAI	:=hoje
			SDG->DG_MOTBAI	:='01'
			SDG->DG_NUMSEQ	:=prxdgseq
			SDG->DG_SEQORI	:=prxdgseq
			SDG->DG_SEQMOV	:=prxdgseq
			SDG->DG_CODFOR :=dgcodfor
			SDG->DG_LOJFOR :='01'
			SDG->DG_TITGER :='2'
		MSUNLOCK()
		prxdgitem++
		
		cQuery:="SELECT DG_VIAGEM, SUM(DG_CUSTO1) AS CUSTO"
		cQuery+=" FROM SDG010 WHERE D_E_L_E_T_<>'*'"
		cQuery+=" AND DG_VIAGEM="+pm1->dtq_viagem
		cQuery+=" AND DG_CODDES<>'014'"
		cQuery+=" AND DG_CODDES<>'013'"
		cQuery+=" AND D_E_L_E_T_=' '"
		cQuery+=" GROUP BY DG_VIAGEM"
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
		if eof()
		//	alert('Não achei despesas para viagem: '+pm1->dtq_viagem)
		ENDIF
		
		DBSELECTAREA("SDG")
		prxdgseq:=ProxNum()
		dgtotal :=(nValFre-tw1->custo-dgtotal)*0.01
		reclock("SDG",.t.)
			SDG->DG_FILIAL	:=dgfil
			SDG->DG_ITEM	:=padl(prxdgitem,2,'0')
			SDG->DG_DOC		:=prxdgdoc
			SDG->DG_EMISSAO:=hoje
			SDG->DG_CODDES	:='014'
			SDG->DG_FILORI	:=dgfil
			SDG->DG_CODVEI	:=cPlaca
			SDG->DG_VIAGEM	:=pm1->dtq_viagem
			SDG->DG_TOTAL	:=dgtotal
			SDG->DG_PERC	:=100
			SDG->DG_CUSTO1	:=dgtotal
			SDG->DG_CUSTO5	:=dgtotal
			SDG->DG_VALCOB	:=dgtotal
			SDG->DG_ORIGEM	:='SDG'
			SDG->DG_TES		:='999'
			SDG->DG_STATUS	:='3'
			SDG->DG_DATVENC:=hoje
			SDG->DG_DATBAI	:=hoje
			SDG->DG_MOTBAI	:='01'
			SDG->DG_NUMSEQ	:=prxdgseq
			SDG->DG_SEQORI	:=prxdgseq
			SDG->DG_SEQMOV	:=prxdgseq
			SDG->DG_CODFOR :=dgcodfor
			SDG->DG_LOJFOR :='01'
			SDG->DG_TITGER :='2'
		MSUNLOCK()
		prxdgitem++

	ENDIF
			
	//DBSELECTAREA("TW1")
	//DBCLOSEAREA()	
	IIF(Select('TW1')!=0, TW1->(DbCloseArea()), )

	DBSELECTAREA("PM1")
	DBSKIP()
enddo


ALERT('Verifique o Documento '+prxdgdoc)
DBSELECTAREA("PM1")
DBCLOSEAREA()
alert('fim do processo')
RETURN .T.
//*************************************************************************