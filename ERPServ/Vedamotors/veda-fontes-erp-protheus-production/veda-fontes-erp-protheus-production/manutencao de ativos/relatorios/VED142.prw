#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE IMP_SPOOL 2

#xTranslate bSetGet(<uVar>) =>  {|u| If(PCount() == 0, <uVar>, <uVar> := u)}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED142    บAutor  ณFabricio Cargnin    บ Data ณ  08/05/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressใo da Ordem de Servi็o de Manuten็ใo                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function VED142(cOS)
*************************
Local cQuery := ""
Local cPerg  := "VED142"
Default cOS:=""

If Empty(cOS)
	fAjustSX1(cPerg)
	if !Pergunte(cPerg,.T.)
		Return
	Endif
Else
	Pergunte(cPerg,.F.)
	MV_PAR01:=MV_PAR02:=cOS
Endif

cQuery := "SELECT TJ_ORDEM, TJ_CODBEM, T9_NOME , T9_CCUSTO, CTT_DESC01, TJ_DTORIGI , T4_NOME , TD_NOME, TJ_USUARIO, STJ.R_E_C_N_O_ AS REG "
cQuery += "FROM " + RetSqlTab("STJ")
cQuery += "JOIN " + RetSqlTab("ST9") + " ON "
cQuery += " 	T9_FILIAL = '" + xFilial("ST9") + "' "
cQuery += "		AND T9_CODBEM = TJ_CODBEM "
cQuery += "		AND ST9.D_E_L_E_T_ <> '*' "

cQuery += "JOIN " + RetSqlTab("ST4") + " ON "
cQuery += " 	T4_FILIAL = '" + xFilial("ST4") + "' "
cQuery += "		AND T4_SERVICO = TJ_SERVICO "
cQuery += "		AND ST4.D_E_L_E_T_ <> '*' "

cQuery += "JOIN " + RetSqlTab("STD") + " ON "
cQuery += " 	TD_FILIAL = '" + xFilial("STD") + "' "
cQuery += "		AND TD_CODAREA = TJ_CODAREA "
cQuery += "		AND STD.D_E_L_E_T_ <> '*' "

cQuery += "JOIN " + RetSqlTab("CTT") + " ON "
cQuery += " 	CTT_FILIAL = '" + xFilial("CTT") + "' "
cQuery += "		AND CTT_CUSTO = T9_CCUSTO "
cQuery += "		AND CTT.D_E_L_E_T_ <> '*' "

cQuery += "WHERE "
cQuery += "	TJ_FILIAL = '" + xFilial("STJ") + "' "
cQuery += "	AND TJ_ORDEM BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "	AND STJ.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY TJ_ORDEM "

if Select("QRY") <> 0
	QRY->(dbCloseArea())
Endif

TCQuery cQuery Alias "QRY" New

Private oPrn := FWMSPrinter():New("ORDEMS", IMP_SPOOL)

oPrn:SetPortrait()//SetPortrait() //SetLansCape()

Processa({|| fGeraRel() },"Gerando relat๓rio...")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED142    บAutor  ณMicrosiga           บ Data ณ  05/08/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fGeraRel()
**************************
Local nLinMax := oPrn:nVertRes()-300
Local nColMax := oPrn:nHorzRes()-170
Local nLin := nLinMax+1
Local cStartPath	:= GetSrvProfString('Startpath','')
Local cFileLogo	:= cStartPath + 'lgrl01MNT.bmp'  /// 197,36
Local aPrint := {}
Local oFont14 := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
Local oFont16 := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Local oFont19 := TFont():New("Arial",19,19,,.T.,,,,.T.,.F.)
Local oFont21 := TFont():New("Arial",21,21,,.T.,,,,.T.,.F.)
Local oFont23 := TFont():New("Arial",23,23,,.T.,,,,.T.,.F.)
Local oFont25 := TFont():New("Arial",25,25,,.T.,,,,.T.,.F.)
Local oFont30 := TFont():New("Arial",30,30,,.T.,,,,.T.,.F.)
Local nPagina := 0
Local lRecurso:=.F.

While QRY->(!EOF())
	
	IncProc("Imprimindo OS: " + QRY->TJ_ORDEM)

	lRecurso:=Right(alltrim(QRY->TJ_CODBEM),1)=="R"
	
	oPrn:StartPage()
	
	nLin:=015
	
	oPrn:SayBitmap(nLin,900,cFileLogo, 400,72) // 560,350)
	
	nLin := 100
	
	oPrn:Say(nLin,200,"VEDAMOTORS",oFont30)
	
	nLin += 120
	
	oPrn:Box(nLin-70,060 , nLin + 20, 1600)
	
	oPrn:Box(nLin-70,1600 , nLin + 20, nColMax)
	
	If !lRecurso
		oPrn:Say(nLin,070," ORDEM DE SERVIวO - MANUTENวรO DE FERRAMENTAS ",oFont19)
	Else
		oPrn:Say(nLin,070," ORDEM DE SERVIวO - MANUTENวรO DE RECURSOS ",oFont19)
	Endif
	
	oPrn:SayAlign(nLin-70, 1600 ,"OS : " + QRY->TJ_ORDEM,oFont19,nColMax-1600,80,,1,0)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 800)
	
	oPrn:Box(nLin-60,800 , nLin + 20, nColMax)

	oPrn:Say(nLin, 070 ," Emissใo : "+ DTOC(STOD(QRY->TJ_DTORIGI)),oFont19)
	
	oPrn:Say(nLin, 800 ," Operador : " + QRY->TJ_USUARIO ,oFont19)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, nColMax)

	If !lRecurso
		oPrn:Say(nLin, 070 ," Ferramenta : "+ QRY->TJ_CODBEM+" "+QRY->T9_NOME ,oFont19)
    Else
		oPrn:Say(nLin, 070 ," Recurso : "+ QRY->TJ_CODBEM+" "+QRY->T9_NOME ,oFont19)
    Endif

	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 1400)
	
	oPrn:Box(nLin-60,1400 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Defeito : "+ QRY->T4_NOME ,oFont19)
	
	oPrn:Say(nLin,1400 ," Destino : "+ SUBS(QRY->TD_NOME,1,20) ,oFont19)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Descri็ใo do Defeito : "+ QRY->T4_NOME ,oFont19)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Setor : "+ QRY->CTT_DESC01 ,oFont19)
	
	If !lRecurso
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," Urg๊ncia"		,oFont19)
		
		oPrn:Say(nLin,  700 ," Manuten็ใo"  	,oFont19)
		
		oPrn:Say(nLin, 1200 ," Vazado"		,oFont19)
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 060)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," 01 (  ) IMEDIATA "		,oFont19)
		
		oPrn:Say(nLin,  700 ," 1 ( ) PREVENTIVA "  	,oFont19)
		
		oPrn:Say(nLin, 1200 ," 1 ( ) SECO "		,oFont19)
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 060)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," 02 (  ) 03 DIAS "		,oFont19)
		
		oPrn:Say(nLin,  700 ," 2 ( ) CORRETIVA  "  	,oFont19)
		
		oPrn:Say(nLin, 1200 ," 2 ( ) PASSANTE" ,oFont19)
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 060)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," 03 (  ) 05 DIAS "		,oFont19)
		
		oPrn:Say(nLin,  700 ," 3 ( ) REINCIDENTE"  	,oFont19)
		
		oPrn:Say(nLin, 1200 ," 9 ( ) OUTROS  " ,oFont19)
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 060)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," 04 (  ) 10 DIAS "		,oFont19)
		
		oPrn:Say(nLin,  700 ," 4 ( ) NOVA  "  	,oFont19)
		
		nLin += 80
		
		oPrn:Box(nLin-60,060 , nLin + 20, 060)
		
		oPrn:Box(nLin-60,700 , nLin + 20, 700)
		
		oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
		
		oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
		
		oPrn:Say(nLin,  070 ," 04 (  ) 20 DIAS "		,oFont19)
		
		oPrn:Say(nLin,  700 ," 5 ( ) MELHORIA"  	,oFont19)
		
	Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Fabricante : " ,oFont19)
	
	oPrn:Say(nLin,1200 ," Material : " ,oFont19)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 800)
	
	oPrn:Box(nLin-60,800 , nLin + 20, 1400)
	
	oPrn:Box(nLin-60,1400 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Dt.Conserto : ",oFont16)
	
	oPrn:Say(nLin, 800 ," Manutentor : "  ,oFont16)
	
	oPrn:Say(nLin, 1400 ," Dt.Libera็ใo : ",oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 070 ," Solu็ใo",oFont16)
	
	oPrn:Say(nLin, 300 ," 01( ) CALวADO A FACA "		,oFont16)
	
	oPrn:Say(nLin, 900 ," 07( ) TROCA DE BORRACHAS"		,oFont16)
	
	oPrn:Say(nLin, 1500 ," Hr.Inicial:" ,oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 300 ," 02( ) TROCA DA FACA"		,oFont16)
	
	oPrn:Say(nLin, 900 ," 08( ) LIMPEZA NO SACADOR"		,oFont16)
	
	oPrn:Say(nLin, 1500 ," Hr.Final  :" ,oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 300 ," 03( ) TROCA DO VAZADOR "		,oFont16)
	
	oPrn:Say(nLin, 900 ," 09( ) RETIFICA          "		,oFont16)
	
	oPrn:Say(nLin, 1500 ," Custo R$  :" ,oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Say(nLin, 300 ," 04( ) CONS.DIยMETRO INT."		,oFont16)
	
	oPrn:Say(nLin, 900 ," 10( ) FIXADO VAZADOR    "		,oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Say(nLin, 300 ," 05( ) CONS.DIยMETRO EXT."		,oFont16)
	
	oPrn:Say(nLin, 900 ," 11( ) FERRAMENTA NOVA   "		,oFont16)
	
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,300 , nLin + 20, 300)
	
	oPrn:Box(nLin-60,1500 , nLin + 20, 1500)
	
	oPrn:Box(nLin + 20 ,060 , nLin + 20, nColMax)
	
	oPrn:Say(nLin, 300 ," 06( ) CONSERTO DA FACA "		,oFont16)
	
	oPrn:Say(nLin, 900 ," 11( ) OUTROS            "		,oFont16)
	
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," Tipo Servi็o"		,oFont19)
	
	oPrn:Say(nLin,  700 ," Motivo"  	,oFont19)
	
	oPrn:Say(nLin, 1200 ," Observa็ใo"		,oFont19)

    STJ->(DbGoto(QRY->REG))

	If NGCADICBASE("TJ_MMSYP","A","STJ",.F.)
		cObs := NGMEMOSYP(STJ->TJ_MMSYP)
	Else
	   	cObs := STJ->TJ_OBSERVA
	EndIf     

    aObserva:=fAjustOBS(cObs)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 1( ) FRESA"		,oFont16)
	
	oPrn:Say(nLin,  700 ," 1( ) DESG.NATURAL "  	,oFont16)
	
    If len(aObserva)>=1
		oPrn:Say(nLin,  1201 ,	aObserva[1]	,oFont16)
    Endif
    
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 2( ) TORNO   "		,oFont16)
	
	oPrn:Say(nLin,  700 ," 2( ) DESG.PREMAT. "  	,oFont16)

    If len(aObserva)>=2
		oPrn:Say(nLin,  1201 ,	aObserva[2]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 3( ) RETอFICA"		,oFont16)
	
	oPrn:Say(nLin,  700 ," 3( ) FACA TORTA   "  	,oFont16)
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 4( ) SOLDA   "		,oFont16)
	
	oPrn:Say(nLin,  700 ," 4( ) FACA DESENC. "  	,oFont16)

    If len(aObserva)>=3
		oPrn:Say(nLin,  1201 ,	aObserva[3]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 5( ) MATERIAIS"	,oFont16)
	
	oPrn:Say(nLin,  700 ," 5( ) VAZADOR GASTO"  	,oFont16)

    If len(aObserva)>=4
		oPrn:Say(nLin,  1201 ,	aObserva[4]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 6( ) SERVIวOS "	,oFont16)
	
	oPrn:Say(nLin,  700 ," 6( ) VAZADOR QUEBR."  	,oFont16)

    If len(aObserva)>=5
		oPrn:Say(nLin,  1201 ,	aObserva[5]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 7( ) PC.NOVA  "	,oFont16)
	
	oPrn:Say(nLin,  700 ," 7( ) COLOC.BORRAC."  	,oFont16)

    If len(aObserva)>=6
		oPrn:Say(nLin,  1201 ,	aObserva[6]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 8( ) SERV.INTER."	,oFont16)
	
	oPrn:Say(nLin,  700 ," 8( ) UTILIZ.INADEQ."  	,oFont16)

    If len(aObserva)>=7
		oPrn:Say(nLin,  1201 ,	aObserva[7]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 9( ) MELHORIA "	,oFont16)
	
	oPrn:Say(nLin,  700 ," 9( ) MELHORIA"  	,oFont16)

    If len(aObserva)>=8
		oPrn:Say(nLin,  1201 ,	aObserva[8]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 20, 060)
	
	oPrn:Box(nLin-60,700 , nLin + 20, 700)
	
	oPrn:Box(nLin-60,1200 , nLin + 20, 1200)
	
	oPrn:Box(nLin-60,nColMax , nLin + 20, nColMax)
	
	oPrn:Box(nLin+20,60 , nLin + 20, nColMax)
	
	oPrn:Say(nLin,  070 ," 0( ) OUTROS"	,oFont16)
	
	oPrn:Say(nLin,  700 ," 0( ) OUTROS"  	,oFont16)

    If len(aObserva)>=9
		oPrn:Say(nLin,  1201 ,	aObserva[9]	,oFont16)
    Endif
	
	nLin += 80
	
	oPrn:Box(nLin-60,060 , nLin + 60, 500)
	
	oPrn:Box(nLin-60,500 , nLin + 60, 800)
	
	oPrn:Box(nLin-60,800 , nLin + 60, 1100)
	
	oPrn:Box(nLin-60,1100 , nLin + 60, 1500)
	
	oPrn:Box(nLin-60,1500 , nLin + 60, nColMax)
	
	oPrn:Say(nLin-30, 500 ," Aprovado ",oFont14)
	
	oPrn:Say(nLin-30, 800 ," Reprovado ",oFont14)
	
	oPrn:Say(nLin-30, 1100 ," Data ",oFont14)
	
	oPrn:Say(nLin-30, 1500," Responsแvel ",oFont14)
	
	nLin += 10
	
	oPrn:Say(nLin, 070 ," Eficแcia da Manuten็ใo ",oFont14)
	
	nLin -= 10
	
	nLin += 80
	
	oPrn:Box(nLin-20,060 , nLin + 80, 500)
	
	oPrn:Box(nLin-20,500 , nLin + 80, 800)
	
	oPrn:Box(nLin-20,800 , nLin + 80, 1100)
	
	oPrn:Box(nLin-20,1100 , nLin + 80, 1500)
	
	oPrn:Box(nLin-20,1500 , nLin + 80, nColMax)
	
	oPrn:Say(nLin+10, 500 ," Aprovado ",oFont14)
	
	oPrn:Say(nLin+10, 800 ," Reprovado ",oFont14)
	
	oPrn:Say(nLin+10, 1100 ," Data ",oFont14)
	
	oPrn:Say(nLin+10, 1500," Responsแvel ",oFont14)
	
	nLin += 20
	
	oPrn:Say(nLin, 070 ," Eficแcia da Manuten็ใo ",oFont14)
	
	nLin -= 10
	
	nLin += 100
	
	oPrn:Box(nLin-30,060 , nLin + 80, 500)
	
	oPrn:Box(nLin-30,500 , nLin + 80, 800)
	
	oPrn:Box(nLin-30,800 , nLin + 80, 1100)
	
	oPrn:Box(nLin-30,1100 , nLin + 80, 1500)
	
	oPrn:Box(nLin-30,1500 , nLin + 80, nColMax)
	
	oPrn:Say(nLin, 500 ," Aprovado ",oFont14)
	
	oPrn:Say(nLin, 800 ," Reprovado ",oFont14)
	
	oPrn:Say(nLin, 1100 ," Data ",oFont14)
	
	oPrn:Say(nLin, 1500," Responsแvel ",oFont14)
	
	nLin += 20
	
	oPrn:Say(nLin, 070 ," Eficแcia da Manuten็ใo ",oFont14)
	
	nLin -= 10
	
	nLin += 100
	
	oPrn:Box(nLin-30,060 , nLin + 80, 500)
	
	oPrn:Box(nLin-30,500 , nLin + 80, 800)
	
	oPrn:Box(nLin-30,800 , nLin + 80, 1100)
	
	oPrn:Box(nLin-30,1100 , nLin + 80, 1500)
	
	oPrn:Box(nLin-30,1500 , nLin + 80, nColMax)
	
	oPrn:Say(nLin, 500 ," Aprovado ",oFont14)
	
	oPrn:Say(nLin, 800 ," Reprovado ",oFont14)
	
	oPrn:Say(nLin, 1100 ," Data ",oFont14)
	
	oPrn:Say(nLin, 1500," Responsแvel ",oFont14)
	
	nLin += 20
	
	oPrn:Say(nLin, 070 ," Eficแcia da Manuten็ใo ",oFont14)
	
	QRY->(dbSkip())
	
End

oPrn:Preview()

Ms_Flush()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED142    บAutor  ณFabricio Cargnin    บ Data ณ  05/09/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Configuracao de perguntas                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAjustSX1(cPerg)
********************************
PutSX1(cPerg, "01", "Orderm de Servico De"    ,"","","MV_CH1","C",6,0,0,"G","","STF","","","MV_PAR01","","","","","","","","","","","","","","","","",)
PutSX1(cPerg, "02", "Orderm de Sefvi็o Ate"   ,"","","MV_CH2","C",6,0,0,"G","","STF","","","MV_PAR02","","","","","","","","","","","","","","","","",)
///PutSx1(cPerg, "03", "LayOut"				  ,"","","mv_ch3","N",01  ,0,1,"C","",""	  ,"","","mv_par01","Ferramentas","","","","Recursos","","","","","","","","","","","",{"Formato do relatorio"},{""},{""})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED142    บAutor  ณFabricio Cargnin    บ Data ณ  05/09/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Quebra do texto da observa็ใo                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function fAjustOBS(cObs)
Local aObserva	:={}
Local c			:=1
Local nLim		:=50

cObs:=Alltrim(cObs)

If !Empty(Alltrim(cObs))
	While c<len(cObs)
	    aadd(aObserva,Alltrim(Subs(cObs,c,nLim)))
	    c+=nLim
	End
Endif

Return aObserva

User Function VED142MN()
************************

U_VED142(STJ->TJ_ORDEM)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED142    บAutor  ณFabricio Cargnin    บ Data ณ  05/12/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ PE para adicionar chamada da impressao em a็๕es relaciona- บฑฑ
ฑฑบ          ณ das                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MNTA420I()
************************
Local aRot := aClone(ParamIXB[1])

Aadd(aRot,{"OS VedaMotors", "U_VED142MN()" , 0 , 8,0})  

Return aRot