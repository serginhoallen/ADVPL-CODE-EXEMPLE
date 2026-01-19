#include 'protheus.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPSR520   บAutor  ณValerio Precht      บ Data ณ  02/28/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDistribuicao de contratos de coleta                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Fabrica / IPS                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

User Function IPSR520()

Local lPrint    := .t.
Private cPerg   := PADR("IPSR52",10)

ValidPerg( cPerg )

If ! Pergunte(cPerg, .t.)
	Return
Endif

cDataDE  := Mv_Par01 + Mv_Par02 + "01"  
cDataAtE := Mv_Par01 + Mv_Par02 + "31" 
                
nHeight08  := 08
nHeight09  := 09
nHeight10  := 10
nHeight12  := 12
nHeight15  := 15
nHeight18  := 18
lBold	   := .T.
lUnderLine := .T.                                              

oFont8    := TFont():New( "Arial",,8,,!lBold,,,,,!lUnderLine )
oFont8n   := TFont():New( "Arial",,8,,lBold,,,,,!lUnderLine )
oFont12n  := TFont():New( "Arial",,12,,lBold,,,,,!lUnderLine )


oFont0  := TFont():New( "Arial",,nHeight09,,lBold,,,,,!lUnderLine )
oFont1  := TFont():New( "Arial",,nHeight09,,!lBold,,,,,!lUnderLine )
oFont2  := TFont():New( "Arial",,nheight10,,lBold,,,,,!lUnderLine )
oFont3  := TFont():New( "Arial",,nHeight10,,!lBold,,,,,!lUnderLine )
oFont4  := TFont():New( "Arial",,nheight12,,lBold,,,,,!lUnderLine )
oFont5  := TFont():New( "Arial",,6,,!lBold,,,,,!lUnderLine )
oFont6  := TFont():New( "Arial",,nheight15,,lBold,,,,,!lUnderLine )
oFont7  := TFont():New( "Arial",,nheight15,,!lBold,,,,,!lUnderLine )

oPrn := TMSPrinter():New()
oPrn:SetLandscape()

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
PRIVATE cBITMAP 	:= "IPSLOGO.bmp"
cAmarelo  	:= "amarelo.bmp"

//aMes := {"Janeiro", "Fevereiro", "Marco", "Abril", "Maio", "Junho", "Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}
cMes := MesExtenso(Mv_Par02) + " " + Mv_Par01

aCabEstado := {}   	// Guarda o cabecalho dos estados
aAntEstado := {}   	// Guarda saldo anterior

aAtuEstado := {}   	// Guarda saldo atual  ZF6   

aAtuCDCEst := {}   // Guarda saldo atual CDC ZK2

aCliEstado := {}   	// Guarda valores para cada linha de cliente

aSub1      := {}
aSub2	   := {}


BuscaEst1()   		// Busca os estados que existem na ZF6 ( COLETA )
BuscaEst2()   		// Busca os estados que existem na ZF0 ( NOTA DEBITO )
BuscaEst3()   		// Busca os estados que existem na ZK2 ( CDC )

SaldoAnt()
SaldoMes()
   
nPag := 0
nLin := 0	   
   
IPSR520Cab()
	              
nTamCol1   := 250
nTamColEst := 150	
	
nLin += 100
nCol := nTamCol1 //400

// Cabecalho
For i = 1 To Len(aCabEstado)
	nCol := nCol + nTamColEst
	oPrn:Say(nLin,nCol, aCabEstado[i]					,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
Next

nCol := nCol + nTamColEst
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, "Saldo Total"						,oFont5)


// Anterior
nLin := nLin + 55
nCol := nTamCol1 //350 //400
nTotAnt := 0

oPrn:Say(nLin,025, "Saldo da coleta do mes anterior"	,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)
For i = 1 To Len(aAntEstado)
	nCol := nCol + nTamColEst   //200 //230
	oPrn:Say  (nLin,nCol, Transform(aAntEstado[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotAnt := nTotAnt + aAntEstado[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotAnt, "@E 999,999,999.99")	,oFont5)


// Atual
nLin := nLin + 50
nCol := nTamCol1 //350 //400
nTotAtu := 0

oPrn:Say(nLin,025, "Volume coletado em " + cMes		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)
For i := 1 To Len(aAtuEstado)
	nCol := nCol + nTamColEst //t200 //230
	oPrn:Say  (nLin,nCol, Transform(aAtuEstado[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotAtu := nTotAtu + aAtuEstado[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotAtu, "@E 999,999,999.99")					,oFont5)


************ CDC 
// Atual CDC
nLin := nLin + 50
nCol := nTamCol1 //350 //400
nTotAtu := 0

oPrn:Say(nLin,025, "Volume CDC em " + cMes		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)
For i := 1 To Len(aAtuCDCEst)
	nCol := nCol + nTamColEst //t200 //230
	oPrn:Say  (nLin,nCol, Transform(aAtuCDCEst[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotAtu := nTotAtu + aAtuCDCEst[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotAtu, "@E 999,999,999.99")					,oFont5)
**************


// Subtotal
nLin := nLin + 50 //75
nCol := nTamCol1 
nTotSub := 0

oPrn:Say(nLin,025, "Sub Total " 		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)
For i = 1 To Len(aAtuEstado)
	nCol := nCol + nTamColEst 
	oPrn:Say  (nLin,nCol, Transform(aAtuEstado[i,2]+aAntEstado[i,2] +aAtuCDCEst[i,2] , "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotSub := nTotSub + aAtuEstado[i,2] + aAntEstado[i,2] +aAtuCDCEst[i,2]
Next
nCol := nCol + nTamColEst 
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotSub, "@E 999,999,999.99")		,oFont5)


// Clientes
nLin := nLin + 50
oPrn:Say(nLin,025, "Volume distribuido p/ contratado" 		,oFont5)


For i = 1 to Len(aCliEstado)
	aCliEstado[i,2] := 0
Next
          

// Vendas do mes
VendaCli()
Dbselectarea("TMP1")
Dbgotop()
Quebra := TMP1->ZF9_CODCLI
while !Eof() 

	If TMP1->ZF9_CODCLI <> Quebra
		
		nLin := nLin + 50 //75
		nCol := nTamCol1 //Est 350 //400
		nTotCli := 0
		
		cNomeCli := Left( Posicione("SA1",1,xFilial("SA1" ) + quebra ,"A1_NOME" ) , 30 )
		oPrn:Say(nLin,025,cNomeCli 		,oFont5)
		oPrn:Box(nLin-10,015,nLin+40,3250)
		For i = 1 To Len(aAtuEstado)
			nCol := nCol + nTamColEst //200 //230
			oPrn:Say  (nLin,nCol, Transform(aCliEstado[i,2], "@E 99,999,999.99")		,oFont5)
			oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
			nTotCli := nTotCli + aCliEstado[i,2]
		Next
		nCol := nCol + nTamColEst //200 //230
		oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
		oPrn:Say  (nLin,nCol, Transform(nTotCli, "@E 999,999,999.99")					,oFont5)
		For i = 1 to Len(aCliEstado)
			aCliEstado[i,2] := 0
		Next
	Endif
	For i = 1 to Len(aCliEstado)
		If aCliEstado[i,1] = TMP1->ZF0_UF
			aCliEstado[i,2] := aCliEstado[i,2] + TMP1->ZF0_QTDVEN
			aSub2[i,2] = aSub2[i,2] + TMP1->ZF0_QTDVEN
		Endif
	Next
   Quebra := TMP1->ZF9_CODCLI
   
   If nLin > 1800
	   IPSR520Cab()
   EndIf
    
	Dbskip()
Enddo

//alert( "linha: "+ cvaltochar( nLin ) ) //1985

nLin := nLin + 50 //75
nCol := nTamCol1 //Est350 //400
nTotCli := 0
cNomeCli := Left( Posicione("SA1",1,xFilial("SA1" ) + quebra ,"A1_NOME" ), 30 )
oPrn:Say(nLin,025, cNomeCli		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)
For i = 1 To Len(aAtuEstado)
	nCol := nCol + nTamColEst //200 //230
	oPrn:Say  (nLin,nCol, Transform(aCliEstado[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotCli := nTotCli + aCliEstado[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotCli, "@E 999,999,999.99")					,oFont5)

nLin := nLin + 50 //75
oPrn:Say(nLin,025, "Total Distribuido p/ Estado" 		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)

nCol := nTamCol1 //Est350 //400
nTotEst := 0
For i = 1 to Len(aSub2)
	nCol := nCol + nTamColEst //200 //230
	oPrn:Say  (nLin,nCol, Transform(aSub2[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotEst := nTotEst + aSub2[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotEst, "@E 999,999,999.99")					,oFont5)


// Final
nLin := nLin + 85 //120
oPrn:Say(nLin,025, "Saldo de coleta para mes seguinte" 		,oFont5)
oPrn:Box(nLin-10,015,nLin+40,3250)

nCol := nTamCol1 //Est350 //400
nTotEst := 0
For i = 1 to Len(aSub2)
	nCol := nCol + nTamColEst //200 //230
	oPrn:Say  (nLin,nCol, Transform(aSub1[i,2]-aSub2[i,2], "@E 99,999,999.99")		,oFont5)
	oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
	nTotEst := nTotEst + aSub1[i,2] - aSub2[i,2]
Next
nCol := nCol + nTamColEst //200 //230
oPrn:Box(nLin-10,nCol-5,nLin+40,3250)
oPrn:Say  (nLin,nCol, Transform(nTotEst, "@E 999,999,999.99")					,oFont5)



oPrn:EndPage()

oPrn:Preview()
dbselectarea("TMP1")
dbclosearea()

Return





Static Function IPSR520Cab()

   If nPag > 0
   	oPrn:EndPage()
	EndIf
	   
	oPrn:StartPage()	// INICIO DE PAGINA
	nLin := 100
   nPag += 1

	oPrn:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA

	nLIN += 50
	oPrn:SAY	(nLIN,0550, "IPSR520 - "+DTOC(dDATABASE), oFONT8n )
	oPrn:SAY	(nLIN,0900, "INDฺSTRIA PETROQUอMICA SUL", oFONT12n )
	nLIN += 30
	oPrn:SAY	(nLIN,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")) , oFONT8 )
	nLIN += 30	
	oPrn:SAY	(nLIN,0550, TIME(), oFONT8n )
	oPrn:SAY	(nLIN,0900, "Av. Arno Feijo, 2777 - Distrito Industrial - Alvorada - RS", oFONT8N )
	nLIN += 50	
	oPrn:SAY	(nLIN,0900, "Cep: 94836-260 - Fone:(51) 3201 6050 - www.ips.ind.br"      , oFONT8N )
	     
	
	nLIN += 100
	oPrn:Say(nLin,0700 ,"Distribuicao dos Contratos de Coleta de " + cMes 	,oFont6)
	
Return





/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ValidPerg   บAutor  ณMicrosiga           บ Data ณ  04/12/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCRIACAO DE PERGUNTAS NO SX1                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg( cPerg )

Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
//cPerg := PADR( cPerg, 10 )

//          Grupo/Ordem/Pergunta/                           Variavel/Tipo/Tam/Dec/Pres/GSC/ Valid/       Var01/      Def01________/ Cnt01/Var02/Def02_________/ Cnt02/ Var03/Def03___________/Cnt03/ Var04/Def04_______/Cnt04/ Var05/Def05_______/Cnt05/F3
aAdd(aRegs,{cPerg,"01","Ano ?         	    ","","","mv_ch1","C",04,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Mes ?          	    ","","","mv_ch2","C",02,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.t.)
		For j:=1 to len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next

Return( .T. )






//--------------------------------------------//
// Calcula saldo anterior dos estados         //
//--------------------------------------------//
Static Function SaldoAnt()
   

	cQuery := "SELECT ZF6_UF,SUM(ZF6_QTDE) ZF6_QTDE "
	cQuery += " FROM "  + RetSqlName("ZF5")  	+ " ZF5, " 
	cQuery +=             RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF5_FILIAL       = '" + xFilial("ZF5")		+ "' AND "
	cQuery +=       " ZF5_DTSAID       < '" + cDataDe        		+ "' AND "
	cQuery +=       " ZF5_STATUS       = 'S'  							 AND "
	cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
	cQuery +=       " ZF6_COLETA       = ZF5_COLETA  					 AND "
	cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
	cQuery +=       " ZF6_QTDE         > 0                               AND "
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "               
	cQuery  += " GROUP BY ZF6_UF "
	cQuery  += " ORDER BY ZF6_UF "
	
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
	    
		nPos  := aScan( aCabEstado , TMP1->ZF6_UF )
			
		aAntEstado[nPos,2] += TMP1->ZF6_QTDE //TMP1->ZF6_SALDO
		aSub1[nPos,2]      += TMP1->ZF6_QTDE //TMP1->ZF6_SALDO
		
		/*
	   //	VENDIDO  COM  O SALDO ANTERIOR                                                                      
		cQuery := " SELECT ZF0_UF, SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
		cQuery += " FROM " + RetSqlName("ZF9")  	+ " ZF9, "
		cQuery +=            RetSqlName("ZF0")  	+ " ZF0,  "
		cQuery +=            RetSqlName("ZF5")  	+ " ZF5  "
		cQuery += " WHERE ZF9_FILIAL        = '" + xFilial("ZF9")		+ "' AND "
		cQuery +=       " ZF9_DTATE        >= '" + cDataDE 	    		+ "' AND "
		cQuery +=		" ZF9.D_E_L_E_T_  <> '*'                             AND "
		cQuery +=       " ZF0_CODSEL       = ZF9_CODSEL                     AND " 
		CQuery +=       " ZF0_UF           = '" +TMP1->ZF6_UF   		+ "' AND "		
		cQuery +=		" ZF0.D_E_L_E_T_  <> '*'   AND  "
		cQuery +=       " ZF0_COLETA       = ZF5_COLETA                     AND " 
		CQuery +=       " ZF5_DTSAID       < '" + cDataDE 	    		+ "' AND "
		cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  "
		cQuery  += " GROUP BY ZF0_UF "
		*/
		
		cQuery := " SELECT ZF0_UF, SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
		cQuery += " FROM " + RetSqlName("ZF9")  	+ " ZF9, "
		cQuery +=            RetSqlName("ZF0")  	+ " ZF0,  "
		cQuery +=            RetSqlName("ZF5")  	+ " ZF5  "
		cQuery += " WHERE ZF9_FILIAL        = '" + xFilial("ZF9")		+ "' AND "
		cQuery +=       " ZF9_DTATE        <  '" + cDataDE 	    		+ "' AND "
		cQuery +=		" ZF9.D_E_L_E_T_  <> '*'                             AND "
		cQuery +=       " ZF0_CODSEL       = ZF9_CODSEL                     AND " 
		CQuery +=       " ZF0_UF           = '" +TMP1->ZF6_UF   		+ "' AND "		
		cQuery +=		" ZF0.D_E_L_E_T_  <> '*'   AND  "
		cQuery +=       " ZF0_COLETA       = ZF5_COLETA                     AND " 
		cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  "
		cQuery  += " GROUP BY ZF0_UF "
		
		cQuery := ChangeQuery(cQuery)
		DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP2', .F., .T.)
		If !EOF()
					     
			aAntEstado[nPos,2] -= TMP2->ZF0_QTDVEN
			aSub1[nPos,2]      -= TMP2->ZF0_QTDVEN 
		
		EndIf
		TMP2->( DbCloseArea() )
		
		
		
		
		
		
		
		Dbselectarea("TMP1")
		Dbskip()
	Enddo   
	TMP1->( Dbclosearea() )



   //cdc
	cQuery := "SELECT ZK2_UF,SUM(ZK2_QUANT) ZK2_QUANT "
	cQuery += " FROM "  + RetSqlName("ZK1")  	+ " ZK1, " 
	cQuery +=             RetSqlName("ZK2")  	+ " ZK2  "
	cQuery += " WHERE ZK1_FILIAL       = '" + xFilial("ZK1")		+ "' AND "
	cQuery +=       " ZK1_STATUS       = 'E'  							 AND "
	cQuery +=		" ZK1.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZK1_DTEFET      < '" + cDataDe        		+ "' AND "

	cQuery +=       " ZK2_FILIAL       = '" + xFilial("ZK2")		+ "' AND "
	cQuery +=       " ZK1_NUM          = ZK2_NUM     					 AND "
	//cQuery +=       " ZK2_DTCERT       < '" + cDataDe        		+ "' AND "
	
	cQuery +=		" ZK2.D_E_L_E_T_  <> '*'  "               
	cQuery  += " GROUP BY ZK2_UF "
	cQuery  += " ORDER BY ZK2_UF "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP3', .F., .T.)
	Dbselectarea("TMP3")
	Dbgotop()
	While !Eof()
	    
		nPos  := aScan( aCabEstado , TMP3->ZK2_UF )
			
		aAntEstado[nPos,2] += TMP3->ZK2_QUANT  //TMP1->ZF6_SALDO
		aSub1[nPos,2]      += TMP3->ZK2_QUANT //TMP1->ZF6_SALDO
		
		
		Dbselectarea("TMP3")
		Dbskip()
	Enddo 
	TMP3->( Dbclosearea() )





Return


//--------------------------------------------//
// Calcula saldo atual dos estados            //
//--------------------------------------------//
Static Function SaldoMes()

	cQuery := "SELECT ZF6_UF,SUM(ZF6_QTDE) ZF6_QTDE " //FROM "          + RetSqlName("ZF6")  	+ " ZF6 "
	cQuery += " FROM "  + RetSqlName("ZF5")  	+ " ZF5, " 
	cQuery +=             RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF5_FILIAL       = '" + xFilial("ZF5")		+ "' AND "
//	cQuery +=       " ZF5_DTSAID      >= '" + Dtos(MV_PAR01)		+ "' AND "
//	cQuery +=       " ZF5_DTSAID      <= '" + Dtos(MV_PAR02)		+ "' AND "
	cQuery +=       " ZF5_DTSAID      >= '" + cDataDE       		+ "' AND "
	cQuery +=       " ZF5_DTSAID      <= '" + cDataATE      		+ "' AND "
	cQuery +=       " ZF5_STATUS       = 'S'  							 AND "
	cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
	cQuery +=       " ZF6_COLETA       = ZF5_COLETA  					 AND "
	cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
	cQuery +=       " ZF6_QTDE         > 0                               AND "
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
	cQuery += " GROUP BY ZF6_UF "
	cQuery += " ORDER BY ZF6_UF "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
	
		nPos  := aScan( aCabEstado , TMP1->ZF6_UF )
		aAtuEstado[nPos,2] += TMP1->ZF6_QTDE
		aSub1[nPos,2]      += TMP1->ZF6_QTDE
	
		Dbskip()
	Enddo
	TMP1->( Dbclosearea() )




	//CDC     
	cQuery := "SELECT ZK2_UF,SUM(ZK2_QUANT) ZK2_QUANT " 
	cQuery += " FROM "  + RetSqlName("ZK1")  	+ " ZK1, " 
	cQuery +=             RetSqlName("ZK2")  	+ " ZK2  "
	cQuery += " WHERE ZK1_FILIAL       = '" + xFilial("ZK1")		+ "' AND "
	cQuery +=       " ZK1_STATUS       = 'E'  							 AND "
	cQuery +=		" ZK1.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZK1_DTEFET      >= '" + cDataDe        		+ "' AND "
	cQuery +=       " ZK1_DTEFET      <= '" + cDataAte       		+ "' AND "
	
	cQuery +=       " ZK2_FILIAL       = '" + xFilial("ZK2")		+ "' AND "
	cQuery +=       " ZK2_NUM          = ZK1_NUM    					 AND "
	//cQuery +=       " ZK2_DTCERT     >= '" + cDataDE       		+ "' AND "
	//cQuery +=       " ZK2_DTCERT      <= '" + cDataATE      		+ "' AND "
	cQuery +=		" ZK2.D_E_L_E_T_  <> '*'  "
	cQuery += " GROUP BY ZK2_UF "
	cQuery += " ORDER BY ZK2_UF "          
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
	
		nPos  := aScan( aCabEstado , TMP1->ZK2_UF )
		aAtuCDCEst[nPos,2] += TMP1->ZK2_QUANT
		aSub1[nPos,2]      += TMP1->ZK2_QUANT
	
		Dbskip()
	Enddo
	TMP1->( Dbclosearea() )
	
Return



//--------------------------------------------//
// Calcula venda por cliente                  //
//--------------------------------------------//
Static Function VendaCli()

	cQuery := " SELECT ZF9_CODCLI,ZF0_UF, SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
	cQuery += " FROM " + RetSqlName("ZF9")  	+ " ZF9, "
	cQuery +=            RetSqlName("ZF0")  	+ " ZF0  "
	cQuery += " WHERE ZF9_FILIAL       = '" + xFilial("ZF9")		+ "' AND "
//	cQuery +=       " ZF9_DTEMIS       >= '" + Dtos(MV_PAR01)		+ "' AND "
//	cQuery +=       " ZF9_DTEMIS       <= '" + Dtos(MV_PAR02)		+ "' AND "
	cQuery +=       " ZF9_DTATE        >= '" + cDataDE 	    		+ "' AND "
	cQuery +=       " ZF9_DTATE        <= '" + cDataAte 			+ "' AND "
	cQuery +=		" ZF9.D_E_L_E_T_  <> '*'                             AND "
	cQuery +=       " ZF0_CODSEL       = ZF9_CODSEL                     AND "
	cQuery +=		" ZF0.D_E_L_E_T_  <> '*'  "
	cQuery  += " GROUP BY ZF9_CODCLI,ZF0_UF "
	cQuery  += " ORDER BY ZF9_CODCLI,ZF0_UF "
	cQuery := ChangeQuery(cQuery)
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()                    

Return





//--------------------------------------------//
// Busca estados para cabecalho   (coletas)   //
//--------------------------------------------//
Static Function BuscaEst1()

	cQuery := "SELECT DISTINCT ZF6_UF " //FROM "          + RetSqlName("ZF6")  	+ " ZF6 "
	cQuery += " FROM "  + RetSqlName("ZF5")  	+ " ZF5, " 
	cQuery +=             RetSqlName("ZF6")  	+ " ZF6  "
	cQuery += " WHERE ZF5_FILIAL       = '" + xFilial("ZF5")		+ "' AND "
	cQuery +=       " ZF5_DTSAID      <= '" + cDataATE      		+ "' AND "
	cQuery +=       " ZF5_STATUS       = 'S'  							 AND "
	cQuery +=		" ZF5.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZF6_FILIAL       = '" + xFilial("ZF6")		+ "' AND "
	cQuery +=       " ZF6_COLETA       = ZF5_COLETA  					 AND "
	cQuery +=       " ZF6_STATUS       = 'S'   	                         AND "
	cQuery +=       " ZF6_QTDE         > 0                               AND "
	cQuery +=		" ZF6.D_E_L_E_T_  <> '*'  "
	cQuery += "ORDER  BY ZF6_UF "
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
		aadd(aCabEstado, TMP1->ZF6_UF  )
		aadd(aAntEstado, {TMP1->ZF6_UF , 0 } )
		aadd(aAtuEstado, {TMP1->ZF6_UF , 0 } )
		aadd(aAtuCDCEst, {TMP1->ZF6_UF , 0 } )		
		aadd(aCliEstado, {TMP1->ZF6_UF , 0 } )
		aadd(aSub1, {TMP1->ZF6_UF, 0 } )
		aadd(aSub2, {TMP1->ZF6_UF, 0 } )
		Dbskip()
	Enddo
	TMP1->( Dbclosearea() )
	
Return




//--------------------------------------------//
// Busca estados para cabecalho (vendas)      //
//--------------------------------------------//
Static Function BuscaEst2()           

	cQuery := "SELECT DISTINCT ZF0_UF FROM "          + RetSqlName("ZF0")  	+ " ZF0, "
	cQuery += RetSqlName("ZF9")  	+ " ZF9 "
	cQuery += "WHERE  ZF9_FILIAL                 = '" + xFilial("ZF9")		+ "' AND "
//	cQuery += "       ZF9_DTEMIS                >= '" + Dtos(MV_PAR01)		+ "' AND "
//	cQuery += "       ZF9_DTEMIS                <= '" + Dtos(MV_PAR02)		+ "' AND "
	cQuery +=       " ZF9_DTATE        >= '" + cDataDE		+ "' AND "
	cQuery +=       " ZF9_DTATE        <= '" + cDataATE 	+ "' AND "
	cQuery += "       ZF0_FILIAL                 = '" + xFilial("ZF0")		+ "' AND "
	cQuery += "       ZF0_CODSEL                 = ZF9_CODSEL                    AND "
	cQuery += "       ZF9.D_E_L_E_T_            <> '*'  AND "
	cQuery += "       ZF0.D_E_L_E_T_            <> '*'  "
	cQuery += "ORDER  BY ZF0_UF "
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
	
		nPos  := aScan( aCabEstado , TMP1->ZF0_UF )
		
		If nPos <= 0
			aadd(aCabEstado, TMP1->ZF0_UF  )
			aadd(aAntEstado, {TMP1->ZF0_UF , 0 } )
			aadd(aAtuEstado, {TMP1->ZF0_UF , 0 } )
			aadd(aCliEstado, {TMP1->ZF0_UF , 0 } )
			aadd(aSub1     , {TMP1->ZF0_UF , 0 } )
			aadd(aSub2     , {TMP1->ZF0_UF , 0 } )
		Endif
		Dbskip()
	Enddo
	TMP1->( Dbclosearea() )
	
Return



//--------------------------------------------//
// Busca estados para cabecalho ( CDC )      //
//--------------------------------------------//
Static Function BuscaEst3()           

/*..

	cQuery := "SELECT DISTINCT ZK2_UF " //FROM "          + RetSqlName("ZF6")  	+ " ZF6 "
	cQuery += " FROM "  + RetSqlName("ZK1")  	+ " ZK1, " 
	cQuery +=             RetSqlName("ZK2")  	+ " ZK2  "
	cQuery += " WHERE ZK1_FILIAL       = '" + xFilial("ZK1")		+ "' AND "
	cQuery +=       " ZK1_STATUS       = 'E'  							 AND "
	cQuery +=		" ZK1.D_E_L_E_T_  <> '*'  							 AND "
	cQuery +=       " ZK2_FILIAL       = '" + xFilial("ZK2")		+ "' AND "
	cQuery +=       " ZK1_NUM          = ZK2_NUM     					 AND "
	cQuery +=       " ZK2_DTCERT      <= '" + cDataATE      		+ "' AND "
	cQuery +=		" ZK2.D_E_L_E_T_  <> '*'  "
	cQuery += "ORDER  BY ZK2_UF "
	DBUSEAREA(.T.,'TOPCONN', TCGenQry(,,cQuery),'TMP1', .F., .T.)
	Dbselectarea("TMP1")
	Dbgotop()
	While !Eof()
	
		nPos  := aScan( aCabEstado , TMP1->ZK2_UF )
		
		If nPos <= 0
			aadd(aCabEstado, TMP1->ZK2_UF  )
			aadd(aAntEstado, {TMP1->ZK2_UF , 0 } )
			aadd(aAtuEstado, {TMP1->ZK2_UF , 0 } )
			aadd(aCliEstado, {TMP1->ZK2_UF , 0 } )
			aadd(aSub1     , {TMP1->ZK2_UF , 0 } )
			aadd(aSub2     , {TMP1->ZK2_UF , 0 } )
		Endif
		Dbskip()
	Enddo
	TMP1->( Dbclosearea() )

..*/	

Return



