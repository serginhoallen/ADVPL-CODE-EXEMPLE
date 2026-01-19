#include 'protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPSR130   บAutor  ณValerio Precht      บ Data ณ  02/28/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao grafica dos certificados de coleta de oleo        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica / IPS                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function IPSR130()

Local lPrint    := .t.
Private cPerg       := PADR("IPSR13",10) //"CERTI"

ValidPerg()

If !Pergunte(cPerg, .t.)
	Return
Endif

nHeight09  := 09
nHeight10  := 10
nHeight12  := 12
nHeight15  := 15
nHeight18  := 18
lBold	   := .T.
lUnderLine := .T.
oFont0  := TFont():New( "Arial",,nHeight09,,lBold,,,,,!lUnderLine )
oFont1  := TFont():New( "Arial",,nHeight09,,!lBold,,,,,!lUnderLine )
oFont2  := TFont():New( "Arial",,nheight10,,lBold,,,,,!lUnderLine )
oFont3  := TFont():New( "Arial",,nHeight10,,!lBold,,,,,!lUnderLine )
oFont4  := TFont():New( "Arial",,nheight12,,lBold,,,,,!lUnderLine )
oFont5  := TFont():New( "Arial",,nheight12,,!lBold,,,,,!lUnderLine )
oFont6  := TFont():New( "Arial",,nheight15,,lBold,,,,,!lUnderLine )
oFont7  := TFont():New( "Arial",,nheight15,,!lBold,,,,,!lUnderLine )

oPrn := TMSPrinter():New()
oPrn:SetPortrait()

Processa( {|| FormImp() },'Impressao do Formulario.', "Aguarde....." )

oFont0:End()
oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()
oFont6:End()
oFont7:End()
oPrn:End()

Return


//------------Impressao ------------------//
Static Function FormImp()
Local nI
local i

Private nLin := 50

cNumCertif := ""
cNumDeb    := ""
cCodCli    := ""     


cBitMap 	:= "logoanp.bmp"
cAmarelo  	:= "amarelo.bmp" 
CCCNPJ   	:= "92.678.432/0001-74"   
CCINSCRICAO := "165/0017526"
CCDATA   	:= DTOC(dDataBAse)

CabecTit()

nLinBox1 := nLin - 10
nLinBox2 := nLin
oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,060 )
oPrn:Say  (nLin,0050 ,"Razao Social :"	,oFont4)
oPrn:Say  (nLin,0350 ,"Industria Petroquimica do Sul Ltda"			,oFont4)

nLin := nLin + 40
oPrn:Say  (nLin,0050 ,"Endereco: Av. Arno da Silva Feijo, 2777 " 	,oFont4)
oPrn:Say  (nLin,1000 ,"Bairro : Distrito Industrial " 				,oFont4)

nLin := nLin + 40
oPrn:Say  (nLin,0050 ,"Alvorada - RS  " 							,oFont4)
oPrn:Say  (nLin,1000 ,"Cep : 94.836-260" 							,oFont4)

nLin := nLin + 40
oPrn:Say  (nLin,0050 ,"Cnpj :"+CCCNPJ								,oFont4)
oPrn:Say  (nLin,1000 ,"Inscricao Estadual :"+CCINSCRICAO			,oFont4)

nLinBox2 := nLin + 60
oPrn:Box(nLinBox1,030,nLinBox2,2150)  // Box das linhas acima

If MV_PAR04 = 1
	nLin := nLin + 190
	oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
	oPrn:Box(nLin-10,030,nLin+60,2150)
	oPrn:Say  (nLin,0090 ,"Data"	,oFont5)
	oPrn:Say  (nLin,0600 ,"Estado"	,oFont5)
	oPrn:Say  (nLin,1100 ,"Certificado/Nf"	,oFont5)
	oPrn:Say  (nLin,1800 ,"Quantidade"	,oFont5)
Endif

aGrupos := {}
aDados  := {}

cQuebra := "" //TMP1->ZF0_UF
cRegiao := "" //Trim(TMP1->X5_DESCRI)
nTotEst := 0
nTotReg := 0
nTotGer := 0



//Vendas de Nota debito ligado ao Registro de Coleta(ZF5 e ZF6 )
cQuery := "SELECT X5_DESCRI,ZF0_UF,ZF0_CERTIF,ZF6_DATA,ZF0_QTDVEN,ZF9_CODCLI,ZF9_NUMCER,ZF9_NUMTIT,B1_AUTOIND,ZF6_NF FROM " 
cQuery +=   RetSqlName("ZF0") + " ZF0, " 
cQuery +=   RetSqlName("ZF5") + " ZF5, "  
cQuery +=   RetSqlName("SB1") + " SB1, "
cQuery +=   RetSqlName("ZF9") + " ZF9,  "
cQuery +=   RetSqlName("ZF6") + " ZF6, "
cQuery +=   RetSqlName("SX5") + " SX5  "
cQuery += "WHERE  ZF5_FILIAL  = '" + xFilial("ZF5")	+ "' AND "
cQuery +=       " ZF0_COLETA  =  ZF5_COLETA 			 AND "
cQuery +=       " ZF5_CODPRO  =  B1_COD  				 AND "
cQuery +=       " ZF0_CODSEL  =  ZF9_CODSEL 			 AND "
cQuery +=       " ZF9_CODCLI  = '" + MV_PAR01       + "' AND "
cQuery +=       " ZF9_DTATE  >= '" + (Mv_Par02+Mv_Par03+"01") + "' AND "
cQuery +=       " ZF9_DTATE  <= '" + (Mv_Par02+Mv_Par03+"31") + "' AND "
cQuery +=       " ZF0_COLETA  =  ZF6_COLETA 			 AND "
cQuery +=       " ZF0_CERTIF  =  ZF6_CERTIF 			 AND "
cQuery +=       " ZF0_UF      =  ZF6_UF     			 AND " 
cQuery +=       " X5_FILIAL  = '" + xFilial("SX5")	+ "' AND "
cQuery +=       " X5_TABELA = 'Z2' AND "
cQuery +=       " SUBSTRING(SX5.X5_DESCENG,1,2) = ZF0.ZF0_UF AND "
cQuery +=		" ZF9.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" ZF5.D_E_L_E_T_ <> '*'	  				 AND "
cQuery +=		" ZF6.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" SX5.D_E_L_E_T_ <> '*'   				 AND "
cQuery +=		" SB1.D_E_L_E_T_ <> '*'  				     "
cQuery += " ORDER BY X5_DESCRI, ZF0_UF, ZF0_CERTIF "    
cQuery := ChangeQuery(cQuery)
MemoWrite("IPSR130.SQL",cQuery)
DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
TCSETFIELD("TMP1", "ZF6_DATA", "D", 8, 0)

DBSELECTAREA("TMP1")
DBGOTOP()
While !Eof()

	cNumDeb := TMP1->ZF9_NUMTIT    
	cRegiao := Trim(TMP1->X5_DESCRI)
	cNF_Cert := If ( !Empty( TMP1->ZF0_CERTIF ), TMP1->ZF0_CERTIF , TMP1->ZF6_NF )

	aAdd( aDados, { TMP1->ZF6_DATA , TMP1->ZF0_UF , cNF_Cert , TMP1->ZF0_QTDVEN , cRegiao , TMP1->B1_AUTOIND } )
		
	DbSkip()
EndDo
TMP1->( DbCloseArea() )




//Vendas de Nota debito ligado ao CDC
cQuery := "SELECT DISTINCT X5_DESCRI,ZK2_UF,ZK2_CERTIF,ZK2_DTCERT,ZK2_QUANT,ZF0_QTDVEN FROM " 
cQuery +=   RetSqlName("ZF0") + " ZF0, " 
cQuery +=   RetSqlName("ZK1") + " ZK1, "  
cQuery +=   RetSqlName("ZF9") + " ZF9,  "
cQuery +=   RetSqlName("ZK2") + " ZK2, "
cQuery +=   RetSqlName("SX5") + " SX5  "
cQuery += "WHERE  ZF9_FILIAL  = '" + xFilial("ZF9")	+ "' AND "
cQuery +=       " ZF0_CODSEL  =  ZK2_CODSEL 			 AND "
cQuery +=       " ZF0_CDC     =  ZK2_NUM    			 AND "    
cQuery +=       " ZF0_CDCSEQ  =  ZK2_SEQ    			 AND "    
cQuery +=       " ZF9_CODCLI  = '" + MV_PAR01       + "' AND "
cQuery +=       " ZF9_DTATE  >= '" + (Mv_Par02+Mv_Par03+"01") + "' AND "
cQuery +=       " ZF9_DTATE  <= '" + (Mv_Par02+Mv_Par03+"31") + "' AND "
cQuery +=       " ZF0_UF      =  ZK2_UF     			 AND " 
cQuery +=       " X5_FILIAL  = '" + xFilial("SX5")	+ "' AND "
cQuery +=       " X5_TABELA = 'Z2' AND "
cQuery +=       " SUBSTRING(SX5.X5_DESCENG,1,2) = ZF0.ZF0_UF AND "
cQuery +=		" ZF9.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" ZF0.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" ZK1.D_E_L_E_T_ <> '*'	  				 AND "
cQuery +=		" ZK2.D_E_L_E_T_ <> '*'  				 AND "
cQuery +=		" SX5.D_E_L_E_T_ <> '*'   				     "
cQuery += " ORDER BY X5_DESCRI, ZK2_UF, ZK2_CERTIF "    
cQuery := ChangeQuery(cQuery)
MemoWrite("IPSR130_b.SQL",cQuery)
DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP2', .F., .T.)
TCSETFIELD("TMP2", "ZK2_DTCERT", "D", 8, 0)

DBSELECTAREA("TMP2")
DBGOTOP()
While !Eof()
    
	aAdd( aDados, { TMP2->ZK2_DTCERT , TMP2->ZK2_UF , TMP2->ZK2_CERTIF , TMP2->ZF0_QTDVEN ,  Trim(TMP2->X5_DESCRI) , "A" } )
		
	DbSkip()
EndDo
TMP2->( DbCloseArea() )
                       
aSort(aDados,,,{|X,Y| X[5]+X[2]+X[3] < Y[5]+Y[2]+Y[3] })

If Len( aDados) > 0 
	cQuebra := aDados[1,2]  //TMP1->ZF0_UF        
	cRegiao := aDados[1,5]  //Trim(TMP1->X5_DESCRI)
EndIf	
	

///Impressao
For nI := 1 To Len( aDados )

	If MV_PAR04 = 1
		
		If nLin > 2600
			oPrn:EndPage()
			nLin := 200 
			CabecTit()

		Endif
		
		If aDados[nI,2] <> cQuebra 
			nLin := nLin + 85
			oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
			oPrn:Box(nLin-10,030,nLin+60,2150)
			oPrn:Say  (nLin,1100 ,"Total " + cQuebra							,oFont5)
			oPrn:Say  (nLin,1800 ,Transform(nTotEst, "@E 999,999.99")			,oFont5)
			nTotEst := 0
		Endif
		
		If aDados[nI,5] <> cRegiao
			nLin := nLin + 85
			oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
			oPrn:Box(nLin-10,030,nLin+60,2150)
			oPrn:Say  (nLin,1100 ,"Total Regiใo " + cRegiao						,oFont5)
			oPrn:Say  (nLin,1800 ,Transform(nTotReg, "@E 999,999.99")			,oFont5)
			nTotReg := 0
		Endif

		nLin := nLin + 85
		oPrn:Box(nLin-10,030,nLin+60,2150)
		oPrn:Say  (nLin,0090 ,Dtoc( aDados[nI,1] )								,oFont5)
		oPrn:Say  (nLin,0600 ,aDados[nI,2] 										,oFont5)   
		oPrn:Say  (nLin,1100 ,aDados[nI,3] 										,oFont5)
		oPrn:Say  (nLin,1800 ,Transform(aDados[nI,4], "@E 999,999.99")			,oFont5)
	Endif
	
	nTotEst := nTotEst + aDados[nI,4] //TMP1->ZF0_QTDVEN
	nTotReg := nTotReg + aDados[nI,4] //TMP1->ZF0_QTDVEN
	nTotGer := nTotGer + aDados[nI,4] //TMP1->ZF0_QTDVEN
	cQuebra := aDados[nI,2] //TMP1->ZF0_UF
	cRegiao := aDados[nI,5] //Trim(TMP1->X5_DESCRI)
	
	//nPos := aScan(aGrupos,{|X| X[1] == TMP1->ZF0_UF .And.  X[2] == TMP1->B1_AUTOIND .And.  X[4] == cRegiao })
	nPos := aScan(aGrupos,{|X| X[1] == aDados[nI,2] .And.  X[2] == aDados[nI,6]  .And.  X[4] == aDados[nI,5] })
	If nPos <= 0
		aAdd(aGrupos, {aDados[nI,2], aDados[nI,6] , 0, aDados[nI,5]  } )
		nPos := Len( aGrupos)		
	EndIf
	
	aGrupos[nPos,3] += aDados[nI,4] //TMP1->ZF0_QTDVEN
		
	
Next



If MV_PAR04 = 1

	nLin := nLin + 85
	oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
	oPrn:Box(nLin-10,030,nLin+60,2150)
	oPrn:Say  (nLin,1100 ,"Total " + cQuebra							,oFont5)
	oPrn:Say  (nLin,1800 ,Transform(nTotEst, "@E 999,999.99")			,oFont5)
	nTotEst := 0
	
	nLin := nLin + 85
	oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
	oPrn:Box(nLin-10,030,nLin+60,2150)
	oPrn:Say  (nLin,1100 ,"Total Geral"    								,oFont5)
	oPrn:Say  (nLin,1800 ,Transform(nTotGer, "@E 999,999.99")			,oFont5)
Endif


//--------- Imprime resumo--------------------------//
If nLin > 2300 //0If MV_PAR04 = 1
	oPrn:EndPage()
	nLin := 200  
	cabecTit()
	//oPrn:StartPage()
Endif

nLin  := nLin + 190
nLinq := nLin
oPrn:SayBitmap(nLin-10,030,cAmarelo,2130,080 )
oPrn:Box(nLin-10,030,nLin+60,2150)
oPrn:Say  (nLin,0090 ,"Descricao de volume coletado por Estado"	,oFont5)


Quebra  := "*"
cRegiao := "*"

nTot1   := 0
nTot2   := 0
nTot3   := 0
nTot1R  := 0
nTot2R  := 0
nTot3R  := 0
nPri    := 0

aSort(aGrupos,,,{|x,y|x[4]+x[1]+x[2] < y[4]+y[1]+y[2]})

If Len( aGrupos ) > 0

	Quebra := aGrupos[1,1]
	cRegiao:= aGrupos[1,4]
	
EndIf

For i = 1 to Len(aGrupos)
	If aGrupos[i,1] <> Quebra
		oPrn:Box(nLinq-10,030,nLin+60,2150)
		oPrn:Say  (nLin,0090 ,Quebra										,oFont5)
		nPri := 0
	Endif

	If aGrupos[i,4] <> cRegiao

		//-------------Totais Regiao -------------//
		nLin  := nLin + 85
		nLinq := nLin
		oPrn:SayBitmap(nLinq-10,030,cAmarelo,2130,240 )
		
		oPrn:Box(nLin-10,590,nLin+60,2150)
		oPrn:Say  (nLin,0090 ,"Regiใo"										,oFont5)
		oPrn:Say  (nLin,0600 ,"Oleo Automotivo"										,oFont5)
		oPrn:Say  (nLin,1400 ,Transform(nTot1R, "@E 999,999,999.99")		,oFont5)
		oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)
		
		nLin := nLin + 85
		oPrn:Box(nLin-10,590,nLin+60,2150)
		oPrn:Say  (nLin,0090 ,cRegiao										,oFont5)
		oPrn:Say  (nLin,0600 ,"Oleo Industrial"										,oFont5)
		oPrn:Say  (nLin,1400 ,Transform(nTot2R, "@E 999,999,999.99")		,oFont5)
		oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)
		
		nLin := nLin + 85
		oPrn:Box(nLin-10,590,nLin+60,2150)
		oPrn:Say  (nLin,0600 ,"Outros"										,oFont5)
		oPrn:Say  (nLin,1400 ,Transform(nTot3R, "@E 999,999,999.99")		,oFont5)
		oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

		oPrn:Box(nLinq-10,030,nLin+60,2150)
		oPrn:Say  (nLin,090  ,"Soma "		,oFont5)
		oPrn:Say  (nLin,300 ,Transform(nTot1R+nTot2R+nTot3R, "@E 999,999,999.99")		,oFont5)


		nTot1R := 0
		nTot2R := 0
		nTot3R := 0
		nPri := 0
	Endif

	nLin := nLin + 85
	oPrn:Box(nLin-10,590,nLin+60,2150)
	cNome := ""
	nPri := nPri + 1
	If nPri = 1
		nLinq := nLin
	Endif


	If aGrupos[i,2] = "A"
		cNome := "Oleo Automotivo"
		nTot1 := nTot1 + aGrupos[i,3]
		nTot1R := nTot1R + aGrupos[i,3]
	ElseIf aGrupos[i,2] = "I"
		cNome := "Oleo Industrial"
		nTot2 := nTot2 + aGrupos[i,3]
		nTot2R := nTot2R + aGrupos[i,3]
	ElseIf !(aGrupos[i,2] $ "AI")
		cNome := "Outros"
		nTot3 := nTot3 + aGrupos[i,3]
		nTot3R := nTot3R + aGrupos[i,3]
	Endif
	oPrn:Say  (nLin,0600 ,cNome										,oFont5)
	oPrn:Say  (nLin,1400 ,Transform(aGrupos[i,3], "@E 999,999,999.99")		,oFont5)
	oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)
	Quebra := aGrupos[i,1]
	cRegiao:= aGrupos[i,4]
Next

oPrn:Box(nLinq-10,030,nLin+60,2150)
oPrn:Say  (nLin,0090 ,Quebra										,oFont5)

//-------------Totais Regiao -------------//
nLin  := nLin + 85
nLinq := nLin
oPrn:SayBitmap(nLinq-10,030,cAmarelo,2130,240 )

oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,0090 ,"Regiใo"										,oFont5)
oPrn:Say  (nLin,0600 ,"Oleo Automotivo"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot1R, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

nLin := nLin + 85
oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,0090 ,cRegiao										,oFont5)
oPrn:Say  (nLin,0600 ,"Oleo Industrial"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot2R, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

nLin := nLin + 85
oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,0600 ,"Outros"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot3R, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

oPrn:Box(nLinq-10,030,nLin+60,2150)
oPrn:Say  (nLin,090  ,"Soma "		,oFont5)
oPrn:Say  (nLin,300 ,Transform(nTot1R+nTot2R+nTot3R, "@E 999,999,999.99")		,oFont5)


//-------------Totais -------------------//
nLin  := nLin + 85
nLinq := nLin
oPrn:SayBitmap(nLinq-10,030,cAmarelo,2130,240 )

oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,0600 ,"Oleo Automotivo"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot1, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

nLin := nLin + 85
oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,090  ,"TOTAL GERAL "		,oFont5)
oPrn:Say  (nLin,0600 ,"Oleo Industrial"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot2, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)

nLin := nLin + 85
oPrn:Box(nLin-10,590,nLin+60,2150)
oPrn:Say  (nLin,0600 ,"Outros"										,oFont5)
oPrn:Say  (nLin,1400 ,Transform(nTot3, "@E 999,999,999.99")		,oFont5)
oPrn:Say  (nLin,1900 ,"Litros"		,oFont5)


//oPrn:SayBitmap(nLinq-10,030,cAmarelo,2130,240 )

oPrn:Box(nLinq-10,030,nLin+60,2150)
oPrn:Say  (nLin,090  ,"Soma "		,oFont5)
oPrn:Say  (nLin,300 ,Transform(nTot1+nTot2+nTot3, "@E 999,999,999.99")		,oFont5)



//--------- Imprime resumo--------------------------//
If nLin > 2300 //0If MV_PAR04 = 1
	oPrn:EndPage()
	nLin := 200  
	cabecTit()
	//oPrn:StartPage()
Endif



//------------Linhas finais ------------------------//  
                                                                                   

cDtIni := "01/"+ Mv_Par03 + "/"+Mv_Par02
cDtFim := cValtoChar( LastDay( CtoD("01/"+Mv_Par03 + "/"+Mv_Par02) ) ) 


nLin := nLIn + 140        
oPrn:Say  (nLin,050  ,"Periodo: " +  cDtIni + " a " + cDtFim  ,oFont5)


//oPrn:Say  (nLin,050  ,"Certificamos que no periodo entre " + cDtIni + " a " + cDtFim + " foram coletados o volume acima discriminado de " ,oFont5)
                                                   
cCodCli  := MV_Par01

cNomeCli := Posicione("SA1",1,xFilial("SA1") + cCodCli , "A1_NOME")                                                          

nLin := nLIn + 85
oPrn:Say  (nLin,050  ,"Produtor Contratante: " + cNomeCli,oFont5)

nLin := nLIn + 85
oPrn:Say  (nLin,050  ,"Nota de Debito: " + cNumDeb,oFont5)
                 

nLin := nLIn + 140
oPrn:Say  (nLin,050  ,"Certificamos que no perํodo listado foram coletados o(s) volume(s) acima discriminado de ๓leo usado ou " ,oFont5)
                                                                                                     
nLin := nLIn + 85                                                                                    
oPrn:Say  (nLin,050  ,"contaminado, em conformidade com as Resolu็๕es ANP: 18,19 e 20 do dia 18 de Junho de 2009."  ,oFont5)

//oPrn:Say  (nLin,050  ,"oleo usado ou contaminado para " + Alltrim(cNomeCli) + ", relativo a Nota de Debito " + cNumDeb + " em conformi-"  ,oFont5)

nLin := nLIn + 85                                                                                    
//oPrn:Say  (nLin,050  ,"dade com as Resolu็๕es ANP: 18,19 e 20 do dia 18 de Junho de 2009."		,oFont5)



nLin := nLIn + 200 
oPrn:SAY(nLIN,0550, "_____________________________", oFONT5 )
nLin := nLin + 50
oPrn:Say (nLin,550  ,"Responsavel pelo Rerrefinador"	,oFont5)

oPrn:EndPage()

oPrn:Preview()

Return



Static Function CabecTit()

	oPrn:StartPage()	// INICIO DE PAGINA
	
	oPrn:SayBitmap(105,060,cBITMAP,300,210 )
	oPrn:SayBitmap(0177,1080,cAmarelo,1068,060 )
	oPrn:Box(163,001080,0420,2150) //,0090)
	
	//oPrn:Say      (0180,1100 ,"CERTIFICADO DE RECEBIMENTO DE ำLEO USADO"	,oFont5)
	oPrn:Say      (0180,1100 ,"CERTIFICADO DE RECEBIMENTO DE ำLEO USADO"	,oFont3)

	//oPrn:Say      (0220,1100 ,"Numero: " + cNumCertif						,oFont5)
	oPrn:Say      (0260, 1100 ,"Cnpj:"    + CCCNPJ							,oFont5)
	oPrn:Say      (0300, 1100 ,"Local: Alvorada - RS    " 					,oFont5)
	oPrn:Say      (0300, 1800 ,"Data: "	+ CCDATA							,oFont5)
	oPrn:Say      (0340, 1100 ,"Registro ANP N. 74 " 		         		,oFont5)

	oPrn:Say  	  (0180, 0600 ,"Fone  : 51 3201.6050"			   			,oFont4)
	oPrn:Say  	  (0220, 0600 ,"Email : ips@ips.ind.br "					,oFont4)
	                    
	nLin := 480
	
Return













/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Fernando Mazzarolo  บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "Cliente ..............?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA1", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "Ano Competencia ......?", "mv_ch2", "C",  4 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Mes Competencia ......?", "mv_ch3", "C",  2 , 0 ,"MV_PAR03","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "04", "Analitico/Sintetico...?", "mv_ch4", "N",  1 , 0 ,"MV_PAR04","C" ,""   , "Analitico","Sintetico"  ,"   		 " ,"   	   " ," ", " " ,""   ,""   })		
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
					X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()
		End
	Next
	
Return
