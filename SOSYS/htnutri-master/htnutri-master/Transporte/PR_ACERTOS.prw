//{HT} ================================================================================
//{HT} 000014 = User Function Acertos
//{HT} 000054 = STATIC FUNCTION EXCACE
//{HT} 000121 = STATIC FUNCTION GERA
//{HT} 000447 = STATIC FUNCTION IMPACE
//{HT} 000500 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000674 = static function testafim(pnlin)
//{HT} 000694 = User function excVia
//{HT} 000731 = static function excvia2
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function Acertos
//=====================================================//
//MODULO: TMS
//NOMEAR: ACERTOS.PRW
//NOMEFU: ACERTOS
//INICIO: 02/06/10
//APL001: Coleta dados e gera acertos de viagem. Permite impressao dos acertos gerados.
//CHM001: Menu principal
//DEP001: Gera(); ImpAce(); ExcAce();
//PAR001:
//ALT001:
//=====================================================//
Private cPlaca     := Space(7)
Private dFim       := CtoD(" ")
Private dIni       := CtoD(" ")
SetPrvt("oGeraAcerto","oGrp1","oSay1","oSay2","oSay3","oPlaca","oIni","oFim","oBtn1","oGrp2","oBtn2")
SetPrvt("oSay4","oSay5","oSay6","oSay7")
SetPrvt("oBrw1")

oGeraAcert :=  MSDialog():New( 088,232,699,927,"Acertos de Viagem-ACERTOS",,,.F.,,,,,,.T.,,,.T. )

oGrp1      :=  TGroup():New( 004,004,060,340,"Gera Acerto",oGeraAcerto,CLR_BLACK,CLR_WHITE,.T.,.F. )
oSay1      :=  TSay():New( 020,016,{||"Placa"}  ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oSay2      :=  TSay():New( 032,016,{||"Data Inicio"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oSay3      :=  TSay():New( 044,016,{||"Data Fim"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
oPlaca     :=  TGet():New( 016,048,{|u| If(PCount()>0,cPlaca:=u,cPlaca)} ,oGrp1,060,008,   '!!!!!!!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPlaca",,)
oIni       :=  TGet():New( 028,048,{|u| If(PCount()>0,dIni:=u,dIni)}  ,oGrp1,060,008,'',,CLR_BLACK,   CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dIni",,)
oFim       :=  TGet():New( 040,048,{|u| If(PCount()>0,dFim:=u,dFim)}  ,oGrp1,060,008,'',/*{||dFim<dDatabase}*/,CLR_BLACK,   CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dFim",,)
oBtn1      :=  TButton():New( 016,132,"GERA",oGrp1,{|| GERA() },037,012,,,,.T.,,"",,,,.F. )

//   oSay4      :=  TSay():New( 016,200,{||" Inicio e Fim devem ser os mesmos"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
//   oSay5      :=  TSay():New( 028,200,{||"usados para o cálculo de comissão"} ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
//   oSay6      :=  TSay():New( 040,200,{||"     Fim deve ser menor que :"}     ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)
//   oSay7      :=  TSay():New( 052,200,{||"              "+dtoc(dDatabase)}    ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,150,008)

oGrp2      :=  TGroup():New( 064,004,300,340,"Acertos Encerrados",oGeraAcerto,CLR_BLACK,CLR_WHITE,.T.,.F. )


oBtn2      :=  TButton():New( 280,120,"Imprime" ,oGrp2,{|| IMPACE()},037,012,,,,.T.,,"",,,,.F. )
oBtn3      :=  TButton():New( 280,192,"Exclui" ,oGrp2, {|| EXCACE()},037,012,,,,.T.,,"",,,,.F. )

DbSelectArea("ZFA")
DBOrderNickname("ZFA03")

oBrw1      := MsSelect():New( "ZFA","","",{{"ZFA_NUM","","NUMERO",""},{"ZFA_DATA","","EMISSAO",""},;
							{ "ZFA_PLACA1","","CAVALO",""},{"ZFA_DESMOT","","MOTORISTA",""}},.F.,,{072,008,276,336},,, oGrp2 )

oGeraAcerto:Activate(,,,.T.)


Return

//**************************************************************************
STATIC FUNCTION EXCACE
//=====================================================//
//MODULO: TMS
//NOMEAR: ACERTOS.PRW
//NOMEFU: EXCACE
//INICIO: 02/06/10
//APL001: Exclui acertos de viagem
//TABELA: ZFA; ZFB; ZFC; DTQ;
//CHM001: de onde e chamada
//DEP001: quais funcoes chama
//PAR001: quais parametros usa
//ALT001: alteracoes feitas
//=====================================================//
IF !MSGYesNo("Cancelar o acerto :"+zfa->zfa_num+" ?","Cancelamento")
	RETURN .T.
ENDIF
// EXCLUI AS DESPESAS
DBSELECTAREA("ZFC")
DBOrderNickname("ZFC01")
DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
DO WHILE !EOF() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFc->ZFc_FILIAL+ZFc->ZFc_NUMERO
	RECLOCK("ZFC",.F.)
		DELETE
	DBSKIP()
ENDDO
MSUNLOCK()

// LIBERA AS VIAGENS ACERTADAS
DBSELECTAREA("ZFB")
DBOrderNickname("ZFB01")
DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
Do While !Eof() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFB->ZFB_FILIAL+ZFB->ZFB_NUMERO
	DBSELECTAREA("DTQ")
	DBSETORDER(2)
	DBSEEK(XFILIAL("DTQ")+ZFB->ZFB_FILIAL+ZFB->ZFB_VIAGEM)
	IF !FOUND()
		ALERT("ERRO NA LIBERAÇÃO DAS VIAGENS EM DTQ !")
	ELSE
		RECLOCK("DTQ",.F.)
			DTQ->DTQ_ACERTO := ""
		MSUNLOCK()
	ENDIF
	DBSELECTAREA("ZFB")
	DBSKIP()
ENDDO
// EXCLUI AS RECEITAS
DBSELECTAREA("ZFB")
DBOrderNickname("ZFB01")
DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
DO WHILE !EOF() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFB->ZFB_FILIAL+ZFB->ZFB_NUMERO
	RECLOCK("ZFB",.F.)
	DELETE
	DBSKIP()
ENDDO
MSUNLOCK()
// EXCLUI DO ALMOXARIFADO
zbfqry:="UPDATE ZBF010 SET D_E_L_E_T_='*' WHERE ZBF_MOTIV='"+PADR("ACERTO",35)+"' "
zbfqry+=" AND ZBF_ORIGDE='"+PADR(ZFA->ZFA_NUM,25)+"'"
TcSqlExec(zbfqry)
DBSELECTAREA("ZFA")
RECLOCK("ZFA",.F.)
DELETE
MSUNLOCK()
DBSETORDER(3)
DBGOTOP()
ALERT("ACERTO EXCLUIDO")
RETURN .T.
//**************************************************************************
STATIC FUNCTION GERA()
//=====================================================//
//MODULO: TMS
//NOMEAR: ACERTOS.PRW
//NOMEFU: GERA
//INICIO: 02/06/10
//APL001: Coleta dados referentes ao acerto e grava tabelas xxx
//TABELA: DA3; ZFA; ZFA; ZFB; ZFC; DTQ;
//CHM001: Acertos() via botao
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
Local nOrdem
Private aProcessa := {}

if empty(dini)
	return .t.
endif
if dfim<dini
	return .t.
endif

DBSELECTAREA("DA3")
DBSETORDER(1)
DBSEEK(XFILIAL("DA3")+CPLACA)
IF !FOUND()
	ALERT("VEICULO NAO CADASTRADO !")
	DBSELECTAREA("ZFA")
	DBOrderNickname("ZFA03")
	DBGOTOP()
	RETURN .T.
ENDIF
// RELACAO DE VIAGENS DESTA PLACA NO PERIODO.
cQuery :="SELECT DTQ_FILORI, DTQ_VIAGEM, DTQ_DATGER,"
cQuery +="  DTR_CODVEI, DTR_CODRB1, DTR_CODRB2, DTR_ADIFRE, DTR_VLRREC,"
cQuery +="  DUV_ODOSAI, DUV_ODOENT,"
cQuery +="  DT6_DOC, DT6_CDRORI, DT6_CDRDES, DT6_SERIE, DT6_VALFRE, DT6_SERIE, DT6_LOTNFC"
cQuery +=" FROM DTQ010 DTQ"
cQuery +="  INNER JOIN DTR010 DTR ON (DTQ_VIAGEM+DTQ_FILORI=DTR_VIAGEM+DTR_FILORI)"
cQuery +="  INNER JOIN DUV010 DUV ON (DTQ_VIAGEM+DTQ_FILORI=DUV_VIAGEM+DUV_FILORI)"
cQuery +="  INNER JOIN DT6010 DT6 ON (DTQ_VIAGEM+DTQ_FILORI=DT6_NUMVGA+DT6_FILORI)"
cQuery +=" WHERE DTQ.D_E_L_E_T_<>'*'"
cQuery +="  AND DTR.D_E_L_E_T_<>'*'"
cQuery +="  AND DUV.D_E_L_E_T_<>'*'"
cQuery +="  AND DT6.D_E_L_E_T_<>'*'"
//cQuery +="  AND DTQ_STATUS<>3"
cQuery +="  AND DTQ_ACERTO=''"   // EVITA QUE UMA VIAGEM ENTRE EM MAIS DE UM ACERTO.
/*
cQuery +="  AND DTQ_DATENC>='"+DTOS(dini)+"'"
cQuery +="  AND DTQ_DATENC<='"+DTOS(dfim)+"'"
*/
cQuery +="  AND DTQ_DATGER>='"+DTOS(dini)+"'"
cQuery +="  AND DTQ_DATGER<='"+DTOS(dfim)+"'"

cQuery +="  AND DTR_CODVEI='"+cplaca+"'"
cQuery +=" ORDER BY DTQ_VIAGEM, DUV_ODOSAI"
cQuery  := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM1",.T.,.T.)
dbgotop()
IF pm1->duv_ODOSAI==0
	ALERT("NAO HA MOVIMENTO PARA ESTES PARAMETROS OU AS VIAGENS JA FORAM TODAS ACERTADAS ! ")
	DBSELECTAREA("PM1")
	DBCLOSEAREA()
	DBSELECTAREA("ZFA")
	DBOrderNickname("ZFA03")
	DBGOTOP()
	RETURN .T.
ENDIF

/*
VODOSAI	 := 999999999    // inicial da primeira viagem
vodoent  := 0
cNumAcer := PM1->DTQ_VIAGEM
dDatAcer :=	StoD(PM1->DTQ_DATGER)
Do While !Eof()
	vodosai	:=	Min(vodosai,pm1->duv_odosai)
	vodoent	:=	Max(vodoent,pm1->duv_odoent)
	dDAtAcer:=	Max(dDatAcer,stod(pm1->dtq_datger))
	Dbskip()
EndDo
*/

DbSelectArea("PM1");DbGoTop()
DbSelectArea("DUP");DbSetOrder(1)
Dbseek(xFilial("DUP")+pm1->dtq_filori+pm1->dtQ_viagem)
DbSelectArea("DA4");DbSetOrder(1)
Dbseek(xFilial("DA4")+dup->dup_codmot)

// DEFINE O NUMERO DO PROXIMO ACERTO
cQuery := "SELECT MAX(ZFA_NUM) NUMERO FROM ZFA010 WHERE ZFA_FILIAL='" + xFilial("ZFA") + "' AND D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQuery),"TEMP", .F., .T.)
DbSelectArea("TEMP")
NZFANUM:= PADL(VAL(Temp->numero)+1,6,"0")
DBSELECTAREA("TEMP")
DbCloseArea()


// REGISTRA ACERTO
DbSelectArea("ZFA")
DbOrderNickname("ZFA01")
RecLock("ZFA", .T.)
	ZFA->ZFA_FILIAL	:=	XFILIAL("ZFA")
	ZFA->ZFA_NUM 	:=	NZFANUM
	ZFA->ZFA_DATA 	:=	dDataBase
	ZFA->ZFA_PLACA1	:=	PM1->DTR_CODVEI
	ZFA->ZFA_PLACA2	:=	PM1->DTR_CODRB1
	ZFA->ZFA_PLACA3	:=	PM1->DTR_CODRB2
	ZFA->ZFA_CODMOT	:=	DUP->DUP_CODMOT
	ZFA->ZFA_DESMOT	:=	DA4->DA4_NOME
	ZFA->ZFA_DTINIV	:=	DINI
	ZFA->ZFA_DTFIMV	:=	DFIM
	//ZFA->ZFA_ODOINI	:=	VODOSAI
	//ZFA->ZFA_ODOFIM	:=	VODOENT
	ZFA->ZFA_ORDEM 	:=	99999999-(VAL(DTOS(DATE()))+VAL(NZFANUM))   // PROVOCA UMA ORDEM DECRESCENTE.
MSUNLOCK()

// GRAVA RECEITAS
aComplemento:={} // armazenará cte de complemento se houver

VODOSAI	 := 999999999    // inicial da primeira viagem
vodoent  := 0

DbSelectArea("PM1");DbGoTop()
cNumAcer := PM1->DTQ_VIAGEM
dDatAcer :=	StoD(PM1->DTQ_DATGER)

Do While !Eof()
	

	If MsgYesNo('PROCESSA VIAGEM: '+PM1->DTQ_VIAGEM+' ???')
		Aadd(aProcessa, AllTrim(PM1->DTQ_VIAGEM))


		vodosai	:=	Min(vodosai,pm1->duv_odosai)
		vodoent	:=	Max(vodoent,pm1->duv_odoent)
		dDAtAcer:=	Max(dDatAcer,stod(pm1->dtq_datger))

		
		dbselectarea("DTC")
		dbsetorder(1)
		dbseek(xFILIAL("DTC")+pm1->dtq_filori+pm1->dt6_lotnfc)
		DCHEGAD:=dtc->dtc_eminfc // DATA DO DOCUMENTO DO CLIENTE PARA ACERTOS.
		if dtc->dtc_devfre="2" // nomdes
			VSACADO:=posicione("SA1",1,XfILIAL("SA1")+DTC->DTC_CLIDES,"A1_NOME")
		ELSEIF DTC->DTC_DEVFRE=="1"
			VSACADO:=posicione("SA1",1,XfILIAL("SA1")+DTC->DTC_CLIREM,"A1_NOME")
		ELSE
			VSACADO:="SAC INDEF"
		ENDIF
		CORIGEM:=posicione("DUY",1,xFILIAL("DUY")+pm1->dt6_cdrori,"DUY_DESCRI") // origem
		CDESTIN:=posicione("DUY",1,xFILIAL("DUY")+pm1->dt6_cdrdes,"DUY_DESCRI") // destino
		DBSELECTAREA("ZFB")
		RECLOCK("ZFB",.T.)
			ZFB->ZFB_FILIAL:=ZFA->ZFA_FILIAL
			ZFB->ZFB_NUMERO:=ZFA->ZFA_NUM
			ZFB->ZFB_VIAGEM:=PM1->DTQ_VIAGEM
			ZFB->ZFB_DOCUM :=PM1->DT6_DOC
			ZFB->ZFB_ORIGEM:=CORIGEM
			ZFB->ZFB_DESTIN:=CDESTIN
			ZFB->ZFB_DTCHEG:=DCHEGAD
			ZFB->ZFB_SACADO:=VSACADO
			ZFB->ZFB_KMPERC:=PM1->DUV_ODOENT-PM1->DUV_ODOSAI
			ZFB->ZFB_VALFRE:=PM1->DT6_VALFRE
			ZFB->ZFB_TIPO  :=substr("ARECPROPRETO",AT(pm1->dt6_serie,"0   Z   Y   "),4)  // era "UN  Z   Y   " até 09/07/12 - machado
			ZFB->ZFB_SERIE :=PM1->DT6_SERIE
		MSUNLOCK()
		// VERIFICA COMPLEMENTOS // 10/08/16
		cQuery :="SELECT DT6_DOC, DT6_CDRORI, DT6_CDRDES, DT6_SERIE, DT6_VALFRE, DT6_SERIE"
		cQuery +=" FROM DT6010 DT6 WHERE DT6.D_E_L_E_T_=' ' AND DT6_DOCDCO='"+PM1->DT6_DOC+"'"
		cQuery  := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM2",.T.,.T.)
		dbgotop()
		do while !eof()
			DBSELECTAREA("ZFB")
			RECLOCK("ZFB",.T.)
				ZFB->ZFB_FILIAL:=ZFA->ZFA_FILIAL
				ZFB->ZFB_NUMERO:=ZFA->ZFA_NUM
				ZFB->ZFB_VIAGEM:=PM1->DTQ_VIAGEM
				ZFB->ZFB_DOCUM :=PM2->DT6_DOC
				ZFB->ZFB_ORIGEM:=CORIGEM
				ZFB->ZFB_DESTIN:=CDESTIN
				ZFB->ZFB_DTCHEG:=DCHEGAD
				ZFB->ZFB_SACADO:=VSACADO
				ZFB->ZFB_KMPERC:=0
				ZFB->ZFB_VALFRE:=PM2->DT6_VALFRE
				ZFB->ZFB_TIPO  :=substr("ARECPROPRETO",AT(pm1->dt6_serie,"0   Z   Y   "),4)
				ZFB->ZFB_SERIE :=PM2->DT6_SERIE
			MSUNLOCK()
			
			Aadd(aComplemento,{PM2->DT6_DOC, PM2->DT6_SERIE, PM2->DT6_VALFRE})
			dbselectarea("PM2")
			dbskip()
		EndDo
	
	EndIf
	
	//dbselectarea("PM2");dbclosearea()
	IIF(Select('PM2')!=0, PM2->(DbCloseArea()), )
		
	DbSelectArea("PM1")
	DbSkip()
EndDo




// GRAVA DESPESAS
dbselectarea("PM1")
dbgotop()
vdespep  :=0
vdespea  :=0
vcomvlr  :=0
vcomvlr2 :=0
vqtdlitrs:=0
JAFOI   :=""
ZBFVAL  :=0  // PARA LANCAMENTO DE DESPESAS NO ZBF

Do While !Eof()
	                                
	//	Aadd(aProcessa, PM1->DTQ_VIAGEM)
	If PM1->DTQ_VIAGEM $ JAFOI .Or. Ascan(aProcessa, AllTrim(PM1->DTQ_VIAGEM)) == 0
		DbSelectArea("PM1")
		DbSkip()
		Loop
	EndIf
	JAFOI += PM1->DTQ_VIAGEM+","
	
	dbselectarea("SDG")
	dbsetorder(5) // filial+filori+viagem
	dbseek(xFilial("SDG")+pm1->dtq_filori+pm1->dtq_viagem)
	do while !eof() .and. ((pm1->dtq_filori+pm1->dtq_viagem)==(sdg->dg_filori+sdg->dg_viagem))
		if ALLTRIM(sdg->dg_coddes)=="013"
			vcomvlr+=sdg->dg_custo1
		ELSEIF ALLTRIM(SDG->DG_CODDES)=="014"
			vcomvlr2+=sdg->dg_custo1
		ELSE
			CDSDESP:=posicione("DT7",1,xFILIAL("DT7")+SDG->DG_CODDES,"DT7_DESCRI")
			DBSELECTAREA("ZFC")
			RECLOCK("ZFC",.T.)
				ZFC->ZFC_FILIAL	:=	ZFA->ZFA_FILIAL
				ZFC->ZFC_NUMERO	:=	ZFA->ZFA_NUM
				ZFC->ZFC_EMISSA	:=	SDG->DG_EMISSAO
				ZFC->ZFC_CDDESP	:=	SDG->DG_CODDES
				ZFC->ZFC_DSDESP	:=	CDSDESP
				ZFC->ZFC_VALOR 	:=	SDG->DG_CUSTO1
				ZFC->ZFC_SITUAC	:=	if(sdg->dg_situac=="1","PAGO",if(empty(sdg->dg_situac),"INDEF","A PAG"))
				ZFC->ZFC_LITROS	:=	SDG->DG_QTDLTRS
				ZFC->ZFC_VIAGEM	:=	PM1->DTQ_VIAGEM
			MSUNLOCK()
			if sdg->dg_situac=="1"
				vdespep+=sdg->dg_custo1           // 26
			elseif sdg->dg_situac=="2"
				vdespea+=sdg->dg_custo1           // 27
			endif
			vqtdlitrs+=sdg->dg_qtdltrs
		endif
		IF SDG->DG_CODDES<>'001'  // ABASTECIMENTO INTERNO
			ZBFVAL+=SDG->DG_CUSTO1
		ENDIF
		dbselectarea("SDG")
		dbskip()
	enddo
	dbselectarea("PM1")
	dbskip()
enddo

DBSELECTAREA("PM1")
DBGOTOP()
vreceir:=0
vreceia:=0
vreceit:=0
vsaldoa:=0
vchepre:=0
DO WHILE !EOF()

//	APENAS VIAGENS QUE USER DEU "OK"
	If Ascan(aProcessa, AllTrim(PM1->DTQ_VIAGEM)) > 0
		dbselectarea("SE1")
		dbsetorder(1) // FILIAL+PREFIXO+NUMERO+PARCELA+TIPO
		dbseek(xFilial("SE1")+pm1->dt6_serie+pm1->dt6_doc+"  NF ")
		if alltrim(pm1->dt6_serie)=="Y"
			vreceir+=(SE1->E1_VALOR-SE1->E1_SALDO)
			VRECEIA+=SE1->E1_SALDO
		elseif alltrim(pm1->dt6_serie)=="0"
			vreceia+=pm1->dt6_valfre
		endif
		vreceit+=pm1->dt6_valfre
		vchepre+=pm1->dtr_vlrrec

	EndIf
	
	DBSELECTAREA("PM1")
	Dbskip()

ENDDO

// TRATA COMPLEMENTOS 10/08/16
if len(aComplemento)>0
	for ac:=1 to len(aComplemento)
		dbselectarea("SE1")
		dbsetorder(1) // FILIAL+PREFIXO+NUMERO+PARCELA+TIPO
		dbseek(xFilial("SE1")+aComplemento[ac][2]+aComplemento[ac][1]+"  NF ")
		if alltrim(aComplemento[ac][2])=="Y"
			vreceir+=(SE1->E1_VALOR-SE1->E1_SALDO)
			VRECEIA+=SE1->E1_SALDO
		elseif alltrim(aComplemento[ac][2])=="0"
			vreceia+=aComplemento[ac][3]
		endif
		vreceit+=aComplemento[ac][3]
	next
endif
vmedlit:=(vodoent-vodosai)/vqtdlitrs
vdespet:=vdespea+vdespep
vliqvia:=vreceit-vdespet-vcomvlr
// GRAVA OS TOTAIS NO CABECARIO
DBSELECTAREA("ZFA")
RECLOCK("ZFA",.F.)
	ZFA->ZFA_RECEIR	:=	VRECEIR
	ZFA->ZFA_RECEIA	:=	VRECEIA
	ZFA->ZFA_RECEIT	:=	VRECEIT
	ZFA->ZFA_DESPEP	:=	VDESPEP
	ZFA->ZFA_DESPEA	:=	VDESPEA
	ZFA->ZFA_DESPET	:=	VDESPET
	ZFA->ZFA_COMVLR	:=	VCOMVLR
	ZFA->ZFA_COMVL2	:=	VCOMVLR2
	ZFA->ZFA_LIQVIA	:=	VLIQVIA
	//ZFA->ZFA_SLDACE:=VRECEIR-VDESPEP-(VCOMVLR+VCOMVLR2)-VCHEPRE  homero/hermes não descontar recebido do saldo 17/08/17 - machado
	ZFA->ZFA_SLDACE	:=	0-VDESPEP-(VCOMVLR+VCOMVLR2)-VCHEPRE
	ZFA->ZFA_MEDLIT	:=	VMEDLIT
	ZFA->ZFA_CHEPRE	:=	VCHEPRE
	ZFA->ZFA_ODOINI	:=	VODOSAI
	ZFA->ZFA_ODOFIM	:=	VODOENT
MSUNLOCK()
//*******************************
// MARCA VIAGENS COMO ACERTADAS -  15/03/18
DBSELECTAREA("PM1")
DBGOTOP()
DO WHILE !EOF()
	DBSELECTAREA("DTQ")
	DBSETORDER(2)
	DBSEEK(XFILIAL("DTQ")+PM1->DTQ_FILORI+PM1->DTQ_VIAGEM)
	IF !FOUND()
		ALERT("ERRO NA MARCAÇÃO DE ACERTOS EM DTQ !")
	ELSE
		If Ascan(aProcessa, AllTrim(PM1->DTQ_VIAGEM)) > 0
			RECLOCK("DTQ",.F.)
				DTQ->DTQ_ACERTO:=ZFB->ZFB_NUMERO
			MSUNLOCK()
		EndIf
		
	ENDIF
	DBSELECTAREA("PM1")
	DBSKIP()
ENDDO
DBSELECTAREA("PM1")
DBCLOSEAREA()
// DEFINE O NUMERO DO PROXIMO movimento e proximo registro em ZBF
cQuery := "SELECT MAX(ZBF_OPERA) AS NUMERO, MAX(R_E_C_N_O_) AS MAXREC FROM ZBF010"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T.,"TOPCONN", TCGENQRY(,,cQuery),"TEMP", .F., .T.)
DbSelectArea("TEMP")
vOpera:= Temp->numero+1
vrec := temp->maxrec+1
Dbselectarea("TEMP")
DbCloseArea()
zbfusu:="HERMES"    //USRRETNAME(RETCODUSR())
// REGISTRA NO ALMOXARIFADO
zbfqry:="INSERT INTO ZBF010 (ZBF_FILIAL, ZBF_TM, ZBF_FORIG, ZBF_FDEST, ZBF_QTD, ZBF_DATA, ZBF_HORA, ZBF_MOTIV,"
zbfqry+=" ZBF_ORIGDE, ZBF_VLRMOV, ZBF_FOPER, ZBF_FRESP, ZBF_PRODUT, ZBF_OPERA, ZBF_NRESP, ZBF_ARMAZ, ZBF_PDESC,"
zbfqry+=" ZBF_CCC, ZBF_DCC, ZBF_UM, R_E_C_N_O_) VALUES ('','S','01','01',1,'"+DTOS(DDATABASE)+"', '"+TIME()+"',"
zbfqry+=" 'ACERTO','"+ZFA->ZFA_NUM+"',"+TRANSFORM(ZBFVAL,"999999.99")+",'PROTHEUS','TMS','S011009',"
zbfqry+=" "+str(vopera,9,0)+", '"+zbfusu+"', '02-TRANSP', '"+LEFT(posicione("SB1",1,xfilial("SB1")+"S011009","B1_ESPECIF"),30)+"',"
zbfqry+=" '"+ZFA->ZFA_PLACA1+"', '"+posicione("ZBD",1,xfilial("ZBD")+ZFA->ZFA_PLACA1,"ZBD_DESC")+"', 'UN',"+alltrim(STR(vrec,9,0))+")"
TcSqlExec(zbfqry)
// MARCA VIAGENS COMO ACERTADAS - CODIGO SUBSTITUIDO PELO ACIMA EM 15/08/18
//DBSELECTAREA("ZFB")
//DBOrderNickname("ZFB01")
//DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
//do while !eof() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFB->ZFB_FILIAL+ZFB->ZFB_NUMERO
//   DBSELECTAREA("DTQ")
//   DBSETORDER(2)
//   DBSEEK(XFILIAL("DTQ")+ZFB->ZFB_FILIAL+ZFB->ZFB_VIAGEM)
//   IF !FOUND()
//      ALERT("ERRO NA MARCAÇÃO DE ACERTOS EM DTQ !")
//   ELSE
//      RECLOCK("DTQ",.F.)
//      DTQ->DTQ_ACERTO:=ZFB->ZFB_NUMERO
//      MSUNLOCK()
//   ENDIF
//   DBSELECTAREA("ZFB")
//   DBSKIP()
//ENDDO





ALERT("Acerto Gerado")
dbselectarea("ZFA")
DBOrderNickname("ZFA03")
dbgotop()
RETURN .T.
//******************************************************************
STATIC FUNCTION IMPACE
//=====================================================//
//MODULO:
//NOMEAR: ACERTOS.PRW
//NOMEFU: IMPACE
//INICIO: 00/00/00
//APL001: o que a funcao faz
//CHM001: de onde e chamada
//DEP001: quais funcoes chama
//PAR001: quais parametros usa
//ALT001: alteracoes feitas
//=====================================================//
Local cDesc1         := "Imprime acerto.: " +zfa->zfa_num
Local cDesc2         := "Motorista......: " +zfa->zfa_desmot
Local cDesc3         := "Acerto de Viagem"
Local cPict          := ""
Local imprime       := .T.
Local aOrd     := {}
Private lEnd         := .F.
Private lAbortPrint := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "P"
Private nomeprog     := "ACERTO"
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "ACERTO"
Private cPerg   := "ACERTO"
Private cString   := ""
Private titulo       := "Acerto de Viagem"
Private Cabec1       := "Relatório nº :  Motorista, Cavalo, Carreta, Reboque"
Private Cabec2       := "Odometro Inicial, Final, Km Percorrido"
Private nLin     := 80
wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif
nTipo := If(aReturn[4]==1,15,18)
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
dbselectarea("ZFA")
DBOrderNickname("ZFA03")
dbgotop()
Return
//***************************************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//=====================================================//
//MODULO:
//NOMEAR: ACERTOS.PRW
//NOMEFU: RUNREPORT(CABE
//INICIO: 00/00/00
//APL001: o que a funcao faz
//CHM001: de onde e chamada
//DEP001: quais funcoes chama
//PAR001: quais parametros usa
//ALT001: alteracoes feitas
//=====================================================//
Local nOrdem
Titulo :="Acerto de Viagem - Nº "+ZFA->ZFA_NUM
cabec1 :="Emissao: "+dtoc(ZFA->ZFA_DATA)+"  Motorista: "+ZFA->ZFA_CODMOT+"-"+ZFA->ZFA_DESMOT
cabec2 :="Placas.: ["+ZFA->ZFA_PLACA1+"/"+ZFA->ZFA_PLACA2+"/"+ZFA->ZFA_PLACA3+"] Odômetro.: "+;
transform(ZFA->ZFA_ODOFIM,"999999")+"-"+transform(ZFA->ZFA_ODOINI,"999999")+"="+transform(ZFA->ZFA_ODOFIM-ZFA->ZFA_ODOINI,"999999")+" Km"
Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 9
@nlin, 015 psay "R E C E I T A -  DE "+dtoc(ZFA->ZFA_DTINIV)+" ATE "+dtoc(ZFA->ZFA_DTFIMV)
nlin+=1
@nlin, 000 psay replicate("-",080)
nlin+=1
@nlin, 000 psay "Viagem  Origem                             Chegada     Sacado"
nlin+=1
@nlin, 000 psay "Documen Destino                            Km Perc     Valor       Tipo   Serie"
//      88/88/88   123456789012345678901234567890  88/88/88
//      123456789  123456789012345678901234567890  999999   999.999.99  AREC  123456/123
//      01234567890123456789012345678901234567890123456789012345678901234567890123456789
//                1         2         3         4         5         6         7
nlin+=1
@nlin, 000 psay replicate("-",080)
nlin+=1
dbselectarea("ZFB")
DBOrderNickname("ZFB01")
DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
do while !eof() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFB->ZFB_FILIAL+ZFB->ZFB_NUMERO
	if nlin>60
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	endif
	@nlin, 000 psay ZFB->ZFB_VIAGEM
	@nlin, 011 psay ZFB->ZFB_ORIGEM
	@nlin, 043 psay ZFB->ZFB_DTCHEG
	@nlin, 052 psay ZFB->ZFB_SACADO
	nlin+=1
	@nlin, 000 psay ZFB->ZFB_DOCUM
	@nlin, 011 psay ZFB->ZFB_DESTIN
	@nlin, 043 psay ZFB->ZFB_KMPERC picture "99999"
	@nlin, 052 psay ZFB->ZFB_VALFRE picture "999,999.99"
	@nlin, 064 psay ZFB->ZFB_TIPO
	@nlin, 070 psay ZFB->ZFB_SERIE
	nlin+=2
	dbskip()
enddo
nlin-=1
if nlin>=50
	@57,00 psay padc("Continua na pagina seguinte",80,"*")
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
endif
//************************************
@nlin, 000 psay replicate("=",080)
nlin+=1
@nlin, 015 psay "D E S P E S A S -  DE "+dtoc(ZFA->ZFA_DTINIV)+" ATE "+dtoc(ZFA->ZFA_DTFIMV)
nlin+=1
@nlin, 000 psay replicate("-",080)
nlin+=1
@nlin, 000 psay "Data      Historico                            Valor       Situ  Litros   Viagem"
//      88/88/88  123 123456789012345678901234567890   999,999.99  PAGO  9999.99  123456
//      01234567890123456789012345678901234567890123456789012345678901234567890123456789
//                1         2         3         4         5         6         7
nlin+=1
@nlin, 000 psay replicate("-",080)
nlin+=1
dbselectarea("ZFC")
DBOrderNickname("ZFC01")
DBSEEK(ZFA->ZFA_FILIAL+ZFA->ZFA_NUM)
td001:=0
td002:=0
do while !eof() .AND. ZFA->ZFA_FILIAL+ZFA->ZFA_NUM==ZFC->ZFC_FILIAL+ZFC->ZFC_NUMERO
	if nlin>60
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
		@nlin, 034 psay "D E S P E S A S"
		nlin+=1
		@nlin, 000 psay replicate("-",130)
		nlin+=1
		@nlin, 000 psay "Data      Historico                           Valor       Situ   Litros   Viagem"
		//      88/88/88  123 123456789012345678901234567890  999,999.99  A PAG  9999.99  123456
		//      01234567890123456789012345678901234567890123456789012345678901234567890123456789
		//                1         2         3         4         5         6         7
		nlin+=1
		@nlin, 000 psay replicate("-",080)
		nlin+=1
	endif
	@nlin, 000 psay ZFC->ZFC_EMISSA
	@nlin, 010 psay ZFC->ZFC_CDDESP
	@nlin, 014 psay ZFC->ZFC_DSDESP
	@nlin, 046 psay ZFC->ZFC_VALOR  picture "999,999.99"
	@nlin, 058 psay ZFC->ZFC_SITUAC
	@nlin, 065 psay ZFC->ZFC_LITROS picture "9999.99"
	if zfc->zfc_cddesp='001'
		td001+=ZFC->ZFC_LITROS
	elseif zfc->zfc_cddesp='002'
		td002+=ZFC->ZFC_LITROS
	endif
	@nlin, 074 psay ZFC->ZFC_VIAGEM
	NLIN+=1
	dbselectarea("ZFC")
	dbskip()
enddo
if nlin>60
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nlin:=9
endif
@nLin, 000 psay replicate("=",080)
nlin+=1
DBSELECTAREA("ZFA")
if nlin>=40
	@57,00 psay padc("Continua na pagina seguinte",80,"*")
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
endif
@nLin, 002 psay "Transportadora"
@nLin, 040 psay "|  Financeiro/Contabilidade (*)";nlin:=testafim(nlin)
@nLin, 002 psay "Receitas Recebidas: "   +transform(ZFA->ZFA_RECEIR,"999,999.99")
@nLin, 040 psay "|  Receitas Recebidas: "+transform(ZFA->ZFA_RECEIR,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "         A Receber: "   +transform(ZFA->ZFA_RECEIA,"999,999.99")
@nLin, 040 psay "|           A Receber: "+transform(ZFA->ZFA_RECEIA,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "Total de Receitas.: "   +transform(ZFA->ZFA_RECEIT,"999,999.99")
@nLin, 040 psay "|  Total de Receitas.: "+transform(ZFA->ZFA_RECEIT,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "Despesas Pagas....: "   +transform(ZFA->ZFA_DESPEP,"999,999.99")
@nLin, 040 psay "|  Despesas Pagas....: "+transform(ZFA->ZFA_DESPEP,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "         A Pagar..: "   +transform(ZFA->ZFA_DESPEA,"999,999.99")
@nLin, 040 psay "|           A Pagar..: "+transform(ZFA->ZFA_DESPEA,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "Total de Despesas.: "   +transform(ZFA->ZFA_DESPET,"999,999.99")
@nLin, 040 psay "|  Total de Despesas.: "+transform(ZFA->ZFA_DESPET,"999,999.99");nlin:=testafim(nlin)
@nLin, 000 psay replicate("=",080);nlin:=testafim(nlin)
//*******************************
@nLin, 002 psay "Total Receita.....: " +transform(ZFA->ZFA_RECEIT,"999,999.99")+"   Outros Valores1: "+transform(ZFA->ZFA_COMVLR,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "..................: " +transform(0      ,"999,999.99")+"   Sub Total......: "+transform(ZFA->ZFA_LIQVIA,"999,999.99");nlin:=testafim(nlin)
@nLin, 035 psay "Outros Valores2: "  +transform(ZFA->ZFA_COMVL2,"999,999.99");nlin:=testafim(nlin)
@nLin, 035 psay "Total..........: "  +transform(ZFA->ZFA_LIQVIA-ZFA->ZFA_COMVL2,"999,999.99");nlin:=testafim(nlin)
@nLin, 002 psay "..................: " +transform(0  ,"999,999.99")+"   Consumo Medio..: "+transform(ZFA->ZFA_MEDLIT,"999,999.99 Km/Lt");nlin:=testafim(nlin)
nlin:=testafim(nlin)
@nLin, 002 psay "Acerto Com Motorista";nlin:=testafim(nlin)
@nLin, 002 psay "Total Receita.: "+transform(ZFA->ZFA_RECEIT,"999,999.99")+" (+)"
@nlin, 040 psay "Desp 001 Total : "+transform(TD001,"99,999.99 Litros");nlin:=testafim(nlin)
@nLin, 002 psay "Total.Desp.Pag: "+transform(ZFA->ZFA_DESPEP,"999,999.99")+" (-)"
@nlin, 040 psay "Desp 002 Total : "+transform(TD002,"99,999.99 Litros");nlin:=testafim(nlin)
@nLin, 002 psay "Outros Valores: "+transform(ZFA->ZFA_COMVLR+ZFA->ZFA_COMVL2,"999,999.99")+" (-)";nlin:=testafim(nlin)
@nLin, 002 psay "Receita a Rece: "+transform(ZFA->ZFA_RECEIA,"999,999.99")+" (-)";nlin:=testafim(nlin)
@nLin, 002 psay "Total Recebido: "+transform(ZFA->ZFA_CHEPRE,"999,999.99")+" (-)"
@nLin, 046 psay "(*) Na contabilidade os descontos";nlin:=testafim(nlin)
@nLin, 002 psay "Saldo Acerto..: "+transform(ZFA->ZFA_SLDACE,"999,999.99")+" (=)"
@nLin, 036 psay if(ZFA->ZFA_SLDACE>=0,"A RECEBER","A PAGAR  ")
@nLin, 046 psay "    sao tratados como receita.";nlin:=testafim(nlin)
@nLin, 000 psay replicate("=",79);nlin:=testafim(nlin)
nlin+=1
@nLin, 010 psay replicate("_",30)
@nLin, 050 psay replicate("_",30);nlin:=testafim(nlin)
@nLin, 010 psay padc(alltrim(ZFA->ZFA_DESMOT),30," ")
@nLin, 050 psay padc("NOME DA TRANSPORTADORA",30," ");nlin:=testafim(nlin)
nLin := nLin + 1
SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return
//***************************************************************************
static function testafim(pnlin)
//=====================================================//
//MODULO:
//NOMEAR: ACERTOS.PRW
//NOMEFU: TESTAFIM(PNLIN
//INICIO: 00/00/00
//APL001: o que a funcao faz
//CHM001: de onde e chamada
//DEP001: quais funcoes chama
//PAR001: quais parametros usa
//ALT001: alteracoes feitas
//=====================================================//
if pnlin>60
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	rnlin:=9
else
	rnlin:=pnlin+1
endif
return rnlin
//***************************************************************************
User function excVia
//=====================================================//
//MODULO: TMS
//NOMEAR: ACERTOS.PRW
//NOMEFU: EXCVIA
//INICIO: 06/05/11
//APL001: exclui viagem
//CHM001: chamada de menu principal
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
Private cMemo
Private cViagem    := Space(6)
cMemo:="Só funciona se não tiver acerto ou se ele já tiver sido excluido."+chr(13)+chr(10)
cMemo+="Só funciona se as despesas estiverem em aberto."+chr(13)+chr(10)
cMemo+=" "+chr(13)+chr(10)
cMemo+="- Apaga SE2 = financeiro A PAGAR (Despesas)"+chr(13)+chr(10)
cMemo+="- Apaga SDG = despesas de viagem "+chr(13)+chr(10)
cMemo+="- Apaga DTR = Veículos amarrados na viagem"+chr(13)+chr(10)
cMemo+="- Apaga DUV = Odômetros"+chr(13)+chr(10)
cMemo+="- Apaga DTW = Operações de transporte"+chr(13)+chr(10)
cMemo+="- Apaga DTA = Carregamento"+chr(13)+chr(10)
cMemo+="- Apaga DTQ = Viagem."+chr(13)+chr(10)
cMemo+="- Limpa DUD = Movimento da Viagem."+chr(13)+chr(10)
cMemo+="não mexe no conhecimento nem no lote nem no documento transportado."
SetPrvt("oDlg1","oSay1","oMGet1","oBtn1","oGet1")
oDlg1      := MSDialog():New( 174,280,491,975,"Exclusão de Viagem-EXCVIA",,,.F.,,,,,,.T.,,,.T. )
oSay1      := TSay():New( 136,068,{||"Nº da Viagem :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
oMGet1     := TMultiGet():New( 008,008,{|u| If(PCount()>0,cMemo:=u,cMemo)},oDlg1,324,120,,,CLR_BLACK,;
CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
oBtn1      := TButton():New( 136,200,"Exclui",oDlg1,{||excvia2()},037,012,,,,.T.,,"",,,,.F. )
oGet1      := TGet():New( 136,112,{|u| If(PCount()>0,cViagem:=u,cViagem)},oDlg1,060,008,'999999',,;
CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cViagem",,)
oDlg1:Activate(,,,.T.)
Return
static function excvia2
//=====================================================//
//MODULO: TMS
//NOMEAR: ACERTOS.PRW
//NOMEFU: EXCVIA
//INICIO: 06/05/11
//APL001: exclui viagem
//CHM001: chamada de menu principal
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
cviagem:=padl(alltrim(cviagem),6,"0")
// VERIFICA SE EH LOTE ELETRONICO  - 28/06/12
DBSELECTAREA("DTQ")
DBSETORDER(1)
DBSEEK(XFILIAL("DTQ")+CVIAGEM)
DBSELECTAREA("DT6")
DBSETORDER(1)
DBSEEK("0101"+DTQ->DTQ_CTR)
DBSELECTAREA("DTP")
DBSETORDER(1)
DBSEEK(XFILIAL("DTP")+DT6->DT6_LOTNFC)
IF DTP->DTP_TIPLOT=="3"
	ALERT("LOTE ELETRONICO, NÃO PODE SER EXCLUIDO !")
	RETURN .T.
ENDIF
dbselectarea("DTR")
dbsetorder(1)  // filial+filori+viagem
dbseek(xfilial("DTR")+cFilAnt+cViagem)
if !found()
	Alert("Não Localizei a Viagem !")
	return .t.
endif
If !MsgYesNo( "Viagem : "+dtr->dtr_viagem+" Placa : "+dtr->dtr_codvei+"  Confirma Exclusão ?")
	return .t.
endif
dbselectarea("DTQ")
dbsetorder(2)  // filial+filori+viagem
dbseek(xfilial("DTQ")+cFilAnt+cViagem)
if !empty(dtq->dtq_acerto)
	alert("Existe acerto ativo, exclua o acerto primeiro !")
	return .t.
endif
dbselectarea("SDG")
dbsetorder(5) // filial+filori+viagem
chave:=xfilial("SDG")+cFilAnt+cViagem
dbseek(chave)
lok:=.t.
do while !eof() .and. chave==sdg->dg_filial+sdg->dg_filori+sdg->dg_viagem
	if sdg->dg_situac=='1'
		dbselectarea("SE2")
		dbsetorder(1)
		dbseek(sdg->dg_filial+"TMS"+sdg->dg_doc)
		if found() .and. se2->e2_saldo<se2->e2_valor
			lok:=.f.
			exit
		endif
	endif
	dbselectarea("SDG")
	dbskip()
enddo
if !lok
	alert("Algumas despesas já foram baixadas em E2. Estorne primeiro.")
	return .t.
endif
// apaga SE2
dbselectarea("SDG")
dbsetorder(5) // filial+filori+viagem
dbseek(chave)
do while !eof() .and. chave==sdg->dg_filial+sdg->dg_filori+sdg->dg_viagem
	if sdg->dg_situac=='1'
		dbselectarea("SE2")
		dbsetorder(1)
		dbseek(sdg->dg_filial+"TMS"+sdg->dg_doc)
		if found()
			reclock("SE2",.f.)
			dbdelete()
			msunlock()
		endif
	endif
	dbselectarea("SDG")
	dbskip()
enddo
// APAGA SDG
dbselectarea("SDG")
dbsetorder(5) // filial+filori+viagem
dbseek(chave)
do while !eof() .and. chave==sdg->dg_filial+sdg->dg_filori+sdg->dg_viagem
	reclock("SDG",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
// APAGA DTR
dbselectarea("DTR")
dbsetorder(1) // filial+filori+viagem
chave:=xfilial("DTR")+cFilAnt+cViagem
dbseek(chave)
do while !eof() .and. chave==DTR->DTR_filial+DTR->DTR_filori+DTR->DTR_viagem
	reclock("DTR",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
// APAGA DUV
dbselectarea("DUV")
dbsetorder(1) // filial+filori+viagem
chave:=xfilial("DUV")+cFilAnt+cViagem
dbseek(chave)
do while !eof() .and. chave==DUV->DUV_filial+DUV->DUV_filori+DUV->DUV_viagem
	reclock("DUV",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
// APAGA DUD
dbselectarea("DUD")
dbsetorder(2) // filial+filDOC+doc+serie
chave:=xfilial("DUD")+cFilAnt+cViagem
dbseek(chave)
reclock("DUD",.f.)
DUD->DUD_VIAGEM:=""
DUD->DUD_FILDCA:=""
DUD->DUD_SEQUEN:=""
DUD->DUD_STATUS:="1"
DUD->DUD_STROTA:=""
msunlock()
dbskip()
// APAGA DTW
dbselectarea("DTW")
dbsetorder(1) // filial+filori+viagem
chave:=xfilial("DTW")+cFilAnt+cViagem
dbseek(chave)
do while !eof() .and. chave==DTW->DTW_filial+DTW->DTW_filori+DTW->DTW_viagem
	reclock("DTW",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
// APAGA DTA
dbselectarea("DTA")
dbsetorder(2) // filial+filori+viagem
chave:=xfilial("DTA")+cFilAnt+cViagem
dbseek(chave)
do while !eof() .and. chave==DTA->DTA_filial+DTA->DTA_filori+DTA->DTA_viagem
	reclock("DTA",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
// APAGA DTQ
dbselectarea("DTQ")
dbsetorder(1) // filial+viagem
chave:=xFilial("DTQ")+cViagem
dbseek(chave)
do while !eof() .and. chave==dtq->dtq_filial+dtq->dtq_viagem
	reclock("DTQ",.f.)
	dbdelete()
	msunlock()
	dbskip()
enddo
alert("A viagem foi Apagada. O Conhecimento Permanece.")
return .t.
//***************************************************************************