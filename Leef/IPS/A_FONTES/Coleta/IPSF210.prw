//#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPFS210     ºAutor  ³DENIS TSUCHIYA    º Data ³  08/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ CONTROLE DE RECEBIMENTO DE OLEO                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER FUNCTION IPSF210(cCOLETA)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo     := "RELATÓRIO DE COLETA DE ÓLEO"
cDesc1     := "Controle de Recebimento de Óleo IPS"
cDesc2     := ""
cDesc3     := ""
cString    := "ZFS"
NomeProg   := "IPSF210"
wnrel      := "IPSF210"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis padrao de todos os relatorios       				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey   	:= 0
cPerg      	:= PADR("IPSF2X",10) //"IPSF21"
Tamanho    	:= "L"     
// {Formulario,No de vias, Destinatario,Formato 1=Comprimido 2-Normal, Midia 1=Disco 2=Via Spool 3=Direto na Porta, Porta 1=Lpt1 4=Com1, Filtro, Ordem, Campos a processar}
aReturn   	:= { "Zebrado", 1, "Administracao", 2, 3, 1, "", 0 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as ordens do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOrdem := NIL
                                                    
IF CCOLETA==NIL
AjustaSx1( cPerg )
//Se cancelado pelo user, sai da rotina!
If !Pergunte(cPERG,.T.)
	Return
EndIf
ELSE
MV_PAR01:=CTOD("  /  /  ")
MV_PAR02:=CTOD("31/12/40")
MV_PAR03:=CCOLETA
MV_PAR04:=CCOLETA  

ENDIF
REPDETAIL(TITULO,NomeProg)

RETURN


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AJUSTA O SX1 CASO NAO ENCONTRE O GRUPO DE PERGUNTAS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
Static Function AJUSTASX1(cPERG)
aAlias := Alias()
dbSelectArea("SX1")
cPerg := cPerg //+ SPACE(LEN(SX1->X1_GRUPO)-LEN(cPerg))

dbSelectArea("SX1")
dbSetOrder(1)
aRegs :={}
              
aAdd(aRegs,{cPerg,"01","Data De ?"				,"","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Ate ?"				,"","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Coleta de ?"			,"","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Coleta Ate ?"			,"","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(aAlias)

Return .T.
//FIM DE AJUSTASX1


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REPDETAIL ºAutor  ³DENIS TSUCHIYA      º Data ³  08/13/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³DETALHES DO CONTROLE                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION REPDETAIL(TITULO,NomeProg)

//VARIAVEIS DO RELATORIO
LOCAL cPRODDE	:= MV_PAR01
LOCAL cPRODATE	:= MV_PAR02
LOCAL cTRANSPDE	:= MV_PAR03
LOCAL cTRANSPATE:= MV_PAR04
LOCAL cMOTORDE	:= MV_PAR05
LOCAL cMOTORATE	:= MV_PAR06
LOCAL cDATADE	:= MV_PAR07
LOCAL cDATAATE	:= MV_PAR08

//VARIAVEIS DO LAYOUT
LOCAL nLININI 	:= 100
LOCAL nCOLINI 	:= 100
LOCAL nLINFIM 	:= 3300
LOCAL nCOLFIM 	:= 2200

//FONTES DO LAYOUT
Private oFont8n  	:= TFont():New("Arial"		,9,08,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont8		:= TFont():New("Arial"		,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont9n  	:= TFont():New("Arial"		,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont9		:= TFont():New("Arial"		,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont10n 	:= TFont():New("Arial"		,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont10  	:= TFont():New("Arial"		,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont11n 	:= TFont():New("Arial"		,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont11  	:= TFont():New("Arial"		,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont12n 	:= TFont():New("Arial"		,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont12  	:= TFont():New("Arial"		,9,12,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont14n 	:= TFont():New("Arial"		,9,14,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont14  	:= TFont():New("Arial"		,9,14,.T.,.F.,5,.T.,5,.T.,.F.)
PRIVATE nLIN 		:= 100	
PRIVATE nPAG		:= 1
PRIVATE cREPTITLE	:= ""
PRIVATE cBITMAP 	:= "IPSLOGO.bmp"

cREPTITLE := "CONTRL. DE REC. DE ÓLEO DA COL.:"     
cREPTITLE += MV_PAR03   //SUBSTR(DTOS(MV_PAR01),7,2)+"/"+SUBSTR(DTOS(MV_PAR01),5,2)+"/"+SUBSTR(DTOS(MV_PAR01),1,4)
cREPTITLE += " ATE COL.:"
cREPTITLE += MV_PAR04   //SUBSTR(DTOS(MV_PAR02),7,2)+"/"+SUBSTR(DTOS(MV_PAR02),5,2)+"/"+SUBSTR(DTOS(MV_PAR02),1,4)

oPrint:=TMSPrinter():New( "CONTROLE" )
oPrint:SetPortrait()	//SetLandscape()


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIO DA PESQUISA NA BASE PELOS DETALHES DO RELATÓRIO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/


    cQuery := "SELECT * "
	cQuery += "FROM " + RetSQLName("ZF5") + " ZF5 " 
	cQuery += "     WHERE ZF5_COLETA >='"+MV_PAR03+"'  AND  ZF5_COLETA<='"+MV_PAR04+"' "
	cQuery += "       AND ZF5_DTSAID BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' "
	cQuery += "       AND ZF5.D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY ZF5_COLETA, ZF5_DTSAID

	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
	//TcSetField("TB1","ZF5_DTSAID","D",8,0)
	DbGoTop()

	DO WHILE !EOF("TB1")
		IMPCABEC()
		DBSELECTAREA("TB1")
		DBSKIP()
	ENDDO
	
	oPrint:ENDPAGE()   	// Inicia uma nova página
	oPRINT:PREVIEW()
	
	DBSELECTAREA("TB1")
	DBCLOSEAREA()
	
RETURN()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF210   ºAutor  ³Microsiga           º Data ³  08/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION IMPCABEC()

//IF nLIN >= 3000
	//oPRINT:ENDPAGE()
	//oPRINT:STARTPAGE()
	//nLIN := 100
//ELSE

/*		                                         
	cREPTITLE:="REGISTRO DE COLETA N. "+TB1->ZF5_COLETA
	//DIMENSOES DA CABEC BOX
	oPrint:BOX	(nLIN,0100,nLIN+200,2200) //CABEC REPORT BOX 200x2100 Px
	//DADOS DA CABEC BOX
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	oPrint:SAY	(nLIN+050,0550, NomeProg+"-"+DTOC(dDATABASE), oFONT8n )
	oPrint:SAY	(nLIN+080,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")) + "/"+"ATE", oFONT8 )
	oPrint:SAY	(nLIN+110,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN+050,0900, "INDÚSTRIA PETROQUÍMICA SUL", oFONT8n )
	oPrint:SAY	(nLIN+100,0900, cREPTITLE, oFONT12N )
  */
  
	CabecTit()
	
	//nLIN :=nLIN+250
	oPrint:BOX	(nLIN,0100,nLIN+(650*4),2200)
	
	
	nLIN :=nLIN+50
	oPrint:SAY	(nLIN,0150, "LOGISTICA",oFONT9N)
	
	nLIN :=nLIN+50
	oPrint:SAY	(nLIN,0150, "No. Col.: "	+TB1->ZF5_COLETA	,oFONT8)
	oPrint:SAY	(nLIN,0450, "Tipo: "		+TB1->ZF5_TPCOL		,oFONT8)
	oPrint:SAY	(nLIN,0750, "Dt. Saída: "	+SUBSTR(TB1->ZF5_DTSAID,7,2)+"/";
											+SUBSTR(TB1->ZF5_DTSAID,5,2)+"/";
											+SUBSTR(TB1->ZF5_DTSAID,1,4),oFONT8)
	//oPrint:SAY	(nLIN,1050, "Nome Mot.: "	+TB1->ZF6_NOMFOR	,oFONT8)     
	oPrint:SAY	(nLIN,1050, "Nome Mot.: "	+TB1->ZF5_NOMMOT	,oFONT8)
	oPrint:SAY	(nLIN,1850, "Placa: "		+TB1->ZF5_PLVEIC	,oFONT8)
	
	//DADOS DO COLETOR 2a LINHA.
	nLIN := nLIN+50
	oPrint:SAY	(nLIN,0150, "Transp.:  "	+TB1->ZF5_NOMTRA	, oFONT8)  
	
	DbSelectArea("DA3")
	DbSetOrder(1)
	DbSeek( xFilial("DA3") + TB1->ZF5_PLVEIC )
	oPrint:SAY	(nLIN,1850, "Capac.Max:  "	+ Transform(DA3->DA3_CAPACM,"@E 999,999,999.99")	, oFONT8)  
	

	//DADOS DO COLETOR 3a LINHA
	nLIN := nLIN+50 //500
	oPrint:SAY	(nLIN,0150, "Final:  "		+TB1->ZF5_STATUS	, oFONT8)
	oPrint:SAY	(nLIN,0450, "Atual: "		+TB1->ZF5_ATUAL		, oFONT8)   

	cPed := ""
	//verifica se tem pedido    
    cQuery := "SELECT C7_NUM "
	cQuery += "FROM " + RetSQLName("SC7") 
	cQuery += "     WHERE C7_COLETA = '"+TB1->ZF5_COLETA  + "'"
	cQuery += "       AND D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
	If !EOF()
		cPed := TB2->C7_Num
	EndIf
	TB2->( DbCloseArea() )
	

	cDocNf := ""
	cSerNf := ""
	If !Empty( cPed )
		//verifica se tem pedido    
	    cQuery := "SELECT D1_DOC,D1_SERIE "
		cQuery += "FROM " + RetSQLName("SD1") 
		cQuery += "     WHERE D1_PEDIDO = '" + cPed + "'"
		cQuery += "       AND D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
		If !EOF()
			cDocNf := TB2->D1_Doc
			cSerNf := TB2->D1_Serie
		EndIf
		TB2->( DbCloseArea() )
	EndIf	
		
    DbSelectArea("TB1")
	oPrint:SAY	(nLIN,0750, "Pedido:  "	 + cPed	, oFONT8)
	oPrint:SAY	(nLIN,1050, "Documento: "+ cSerNf + "   " + cDocNf, oFONT8)      
	oPrint:SAY	(nLIN,1450, "Nome User.: "+TB1->ZF5_NOMCOL	, oFONT8)    


	//////INCLUSAO NOVA
	nLIN := nLIN+50 //500
	oPrint:SAY	(nLIN,0100, "Qtd Apurad: " + ALLTRIM(TRANSFORM(TB1->ZF5_QTOTAL,"@E 999,999,999.99"))    , oFONT8)
	oPrint:SAY	(nLIN,0400, "Vlr Unit: "   + ALLTRIM(TRANSFORM(TB1->ZF5_VLRUN ,"@E 999,999,999.9999"))	, oFONT8)
	oPrint:SAY	(nLIN,0700, "Vlr Parc: "   + ALLTRIM(TRANSFORM(TB1->ZF5_VLRPAR,"@E 999,999,999.99"))	, oFONT8)
	oPrint:SAY	(nLIN,1000, "Vlr Dif.: "   + ALLTRIM(TRANSFORM(TB1->ZF5_DIFFRT,"@E 999,999,999.99"))    , oFONT8)
	oPrint:SAY	(nLIN,1300, "Vlr Desp.: "  + ALLTRIM(TRANSFORM(TB1->ZF5_DESPVI ,"@E 999,999,999.99"))	, oFONT8)
	oPrint:SAY	(nLIN,1600, "Vlr Bonif: "  + ALLTRIM(TRANSFORM(TB1->ZF5_BONIF  ,"@E 999,999,999.99"))	, oFONT8)	
	//oPrint:SAY	(nLIN,0750, "Qtd.Cert.Col :  "	+ALLTRIM(TRANSFORM(TB1->ZF5_QTCERT,"@E 999,999,999.99")), oFONT8)    
	
	nLIN := nLIN+50 //500
	oPrint:SAY	(nLIN,0100, "Tot c/Diesel: "+ ALLTRIM(TRANSFORM(TB1->ZF5_TOTDIE,"@E 999,999,999.99"))   , oFONT10n)    
	oPrint:SAY	(nLIN,0450, "Vlr Diesel: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_VLDIES ,"@E 999,999,999.99"))	, oFONT8)    
	
	oPrint:SAY	(nLIN,0700, "Vlr Total Carga: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_VLRTOT ,"@E 999,999,999.99"))	, oFONT10n)    
	oPrint:SAY	(nLIN,1300, "Prc Med Lit: " + ALLTRIM(TRANSFORM(TB1->ZF5_PRCLIT ,"@E 999,999,999.9999")), oFONT10n)    
	                                                                                                                   
	
	oPrint:SAY	(nLIN,1600, "Litros/KM Rod: " + ALLTRIM(TRANSFORM(TB1->ZF5_LITKMR ,"@E 99,999.99")), oFONT10n)    
	
	//////INCLUSAO NOVA
	nLIN := nLIN+50 //500
	oPrint:SAY	(nLIN,0100, "Observacao: "	+TB1->ZF5_OBS	, oFONT8)    
	nLIN := nLIN+50 //500
	oPrint:SAY	(nLIN,0100, "Obs. Financ: "	+TB1->ZF5_OBSFIN, oFONT8)    

	
	
	//Divide a area de detalhe
	//separando os dados do coletor
	//e os dados do produto
	nLIN := nLIN+50 //550
	
	
	oPRINT:LINE(nLIN,0100,nLIN,2200)
	nLIN :=nLIN+50
	oPrint:SAY	(nLIN,0150, "LABORATORIO:",oFONT9N)
	                             
	
	
	//DADOS DO PRODUTO 1a LINHA
	nLIN := nLIN+50 //600
	//ZF5_DESPRO, ZF5_BRUTA, ZF5_QDRENA, ZF5_QLIQUI
	oPrint:SAY	(nLIN,0150, "Desc. Prod.: "	+ALLTRIM(TB1->ZF5_CODPRO)+"-"+TB1->ZF5_DESPRO			, oFONT8)
	oPrint:SAY	(nLIN,1650, "Ociosidade: "	+ALLTRIM(TRANSFORM( ( DA3->DA3_CAPACM - TB1->ZF5_QBRUTA),"@E 999,999,999.99"))    		, oFONT8)
	nLIN := nLIN+50 //600
	oPrint:SAY	(nLIN,0150, "Classe : "		+TB1->ZF5_CLASSE, oFONT8)
	oPrint:SAY	(nLIN,0450, "Qtde Óleo: "	+ALLTRIM(TRANSFORM(TB1->ZF5_QBRUTA,"@E 999,999,999.99")), oFONT8)
	oPrint:SAY	(nLIN,0750, "Drenag.: "		+ALLTRIM(TRANSFORM(TB1->ZF5_QDRENA,"@E 999,999,999.99")), oFONT8)
	oPrint:SAY	(nLIN,1050, "Base Calc: "	+ALLTRIM(TRANSFORM(TB1->ZF5_BSCALC,"@E 999,999,999.99")), oFONT8)
	oPrint:SAY	(nLIN,1650, "Qtde Liq.: "	+ALLTRIM(TRANSFORM(TB1->ZF5_QLIQUI,"@E 999,999,999.99")), oFONT8)
	
	//DADOS DO PRODUTO 2a LINHA
	nLIN := nLIN+50 //650
	//ZF5_PERUMI, ZF5_TOLUMI, ZF5_QBUMI, ZF5_QTDAPU, ZF5_DTANAL    
	cInd := If( TB1->ZF5_INDUMI  == " " ,"    ", If( TB1->ZF5_INDUMI == "1" ,"DESC","ACRESC") )
	oPrint:SAY	(nLIN,0150, "% Umd.  : "	+ ALLTRIM(TRANSFORM(TB1->ZF5_PERUMI,"@E 999.99"))		, oFONT8)
	oPrint:SAY	(nLIN,0450, "Tot Umd.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_TOLUMI,"@E 999.99"))		, oFONT8)
	oPrint:SAY	(nLIN,0750, "Qb Umd. : "	+ ALLTRIM(TRANSFORM(TB1->ZF5_QBUMI ,"@E 999.99"))		, oFONT8)
	oPrint:SAY	(nLIN,1050, "Acr/Desc Umd: "+ cInd												    , oFONT8)
	oPrint:SAY	(nLIN,1350, "Liq.Umd : "	+ ALLTRIM(TRANSFORM(TB1->ZF5_LIQUMI,"@E 999,999.99")) 	, oFONT8)
	
	nLIN := nLIN+50 //700
	cInd := If( TB1->ZF5_INDBOR  == " " ,"    ", If( TB1->ZF5_INDBOR == "1" ,"DESC","ACRESC") )
	oPrint:SAY	(nLIN,0150, "% Bor.: "		+ ALLTRIM(TRANSFORM(TB1->ZF5_PERBOR,"@E 999.99"))	  , oFONT8)
	oPrint:SAY	(nLIN,0450, "Tot Bor.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_TOLBOR,"@E 999.99"))	  , oFONT8)
	oPrint:SAY	(nLIN,0750, "%Qb Bor.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_QBBOR, "@E 999.99"))	  , oFONT8)
	oPrint:SAY	(nLIN,1050, "Acr/Dec.Bor: " + cInd                                                , oFONT8)
	oPrint:SAY	(nLIN,1350, "Liq.Borra: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_LIQBOR, "@E 999,999.99")), oFONT8)
	
	//oPrint:SAY	(nLIN,1750, "Sim: "	, oFONT8)
	
	nLIN := nLIN + 50                                                                          
	cInd := If( TB1->ZF5_INDDIL  == " " ,"    ", If( TB1->ZF5_INDDIL == "1" ,"DESC","ACRESC") )
	oPrint:SAY	(nLIN,0150, "% Dil.: "		+ ALLTRIM(TRANSFORM(TB1->ZF5_PERDIL,"@E 999.99"))        , oFONT8)
	oPrint:SAY	(nLIN,0450, "Tot Dil.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_TOLDIL,"@E 999.99"))        , oFONT8)
	oPrint:SAY	(nLIN,0750, "% Qb.Dil.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_QBDIL, "@E 999.99"))        , oFONT8)
	oPrint:SAY	(nLIN,1050, "Acr/Dec.Dil: "	+ cInd                                                   , oFONT8)
	oPrint:SAY	(nLIN,1350, "Liq.Dil: "		+ALLTRIM(TRANSFORM(TB1->ZF5_LIQDIL,"@E 999,999.99"))     , oFONT8)
	
	
	nLIN := nLIN + 50                               
	cInd := If( TB1->ZF5_INDOIL  == " " ,"    ", If( TB1->ZF5_INDOIL == "1" ,"DESC","ACRESC") )
	oPrint:SAY	(nLIN,0150, "% Ol.Veg:  "		+ ALLTRIM(TRANSFORM(TB1->ZF5_PERVEG ,"@E 999.99")) 		 , oFONT8)
	oPrint:SAY	(nLIN,0450, "% Tot Veg: "   	+ ALLTRIM(TRANSFORM(TB1->ZF5_TOLVEG ,"@E 999.99")) 		  , oFONT8)
    oPrint:SAY	(nLIN,0750, "% Qbr.Veg : "	    + ALLTRIM(TRANSFORM(TB1->ZF5_QBVEG  ,"@E 999.99")) 		  , oFONT8)
    oPrint:SAY	(nLIN,1050, "Acr/Desc.Veg: "	+ cInd                                                    , oFONT8)
	oPrint:SAY	(nLIN,1350, "Liq.O.Ve: "		+ ALLTRIM(TRANSFORM(TB1->ZF5_LIQOIL, "@E 999,999,999.99")), oFONT8)
	
	nLIN := nLIN + 50
	
	
	oPrint:SAY	(nLIN,0150, "Densidade: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_DENSID, "@E 999.99"))   , oFONT8)
	oPrint:SAY	(nLIN,0450, "Pes.Liq: "		+ ALLTRIM(TRANSFORM(TB1->ZF5_PCALC, "@E 999,999.99")), oFONT8)
	oPrint:SAY	(nLIN,0750, "Pes.Cal.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_PCORR, "@E 999,999.99")), oFONT8)
	oPrint:SAY	(nLIN,1050, "Nom.Lab: "	    + ALLTRIM(TB1->ZF5_NOMLAB), oFONT8)
	oPrint:SAY	(nLIN,1450, "Hora.Lab: "	+ ALLTRIM(TB1->ZF5_HORLAB), oFONT8)
	oPrint:SAY	(nLIN,1750, "Dt Análise: "	+SUBSTR(TB1->ZF5_DTANAL,7,2)+"/";
											+SUBSTR(TB1->ZF5_DTANAL,5,2)+"/";
											+SUBSTR(TB1->ZF5_DTANAL,1,4), oFONT8)

   
	
	//ZF5_PERDIL, ZF5_TOLDIL, ZF5_QBDIL
	
    nLIN :=nLIN+50
	

	oPRINT:LINE(nLIN,0100,nLIN,2200)
	nLIN :=nLIN+50
	
	oPrint:SAY	(nLIN,0150, "PESAGEM:",oFONT9N)
	      
	oPrint:SAY	(nLIN,1050, "Km Saida: "	+ALLTRIM(TRANSFORM(TB1->ZF5_KMSAI,"@E 999,999,999"))	, oFONT8)
	oPrint:SAY	(nLIN,1350, "KM Retorno: "	+ALLTRIM(TRANSFORM(TB1->ZF5_KMRET,"@E 999,999,999"))	, oFONT8)
	oPrint:SAY	(nLIN,1650, "KM Rodado: "	+ALLTRIM(TRANSFORM(TB1->ZF5_KMROD,"@E 999,999,999"))	, oFONT8)
	
	//DADOS DO PRODUTO 5a LINHA
	nLIN := nLIN+50 //800
	//ZF6_CERTIF, ZF6_DATA, SF5_HPESAG, SF5_PESENT, SF5_PESSAI
	oPrint:SAY	(nLIN,0150, "Nr. Reg.: "	+TB1->ZF5_RPESAG	, oFONT8)
	oPrint:SAY	(nLIN,0450, "Data Ent: "	+SUBSTR(TB1->ZF5_DPESAG,7,2)+"/";
	  										+SUBSTR(TB1->ZF5_DPESAG,5,2)+"/";
	  										+SUBSTR(TB1->ZF5_DPESAG,1,4), oFONT8)
	oPrint:SAY	(nLIN,0750, "Hora Ent: "		+ALLTRIM(TB1->ZF5_HPESAG )	, oFONT8)
	oPrint:SAY	(nLIN,1050, "Peso Ent.: "	+ALLTRIM(TRANSFORM(TB1->ZF5_PESENT,"@E 999,999,999.99"))	, oFONT8)
	oPrint:SAY	(nLIN,1350, "Peso Sai.: "	+ALLTRIM(TRANSFORM(TB1->ZF5_PESSAI,"@E 999,999,999.99"))	, oFONT8)



	nLIN := nLIN+50 //800
	//ZF6_CERTIF, ZF6_DATA, SF5_HPESAG, SF5_PESENT, SF5_PESSAI
	oPrint:SAY	(nLIN,0150, "Pes.Calc.: "	+ ALLTRIM(TRANSFORM(TB1->ZF5_PCALCP,"@E 999,999,999.99"))	, oFONT8)
	oPrint:SAY	(nLIN,0450, "Nom.Pesag.:"   + TB1->ZF5_NOMPES, oFONT8)
	
	oPrint:SAY	(nLIN,1350, "Data Saida: "	+ SUBSTR(TB1->ZF5_DATAS,7,2)+"/";
	  										+ SUBSTR(TB1->ZF5_DATAS,5,2)+"/";
	  										+ SUBSTR(TB1->ZF5_DATAS,1,4), oFONT8)
	oPrint:SAY	(nLIN,1750, "Hora.Saida: "	+ ALLTRIM(TB1->ZF5_HRSAID), oFONT8)

	
    
    **********************
    //DETALHES DA PESSAGEM
    //Denis 16/12/2008
    **********************
    nLIN :=nLIN+50
	oPRINT:LINE(nLIN,0100,nLIN,2200)
	nLIN :=nLIN+50
	
	//oPrint:SAY	(nLIN,0150, "DETALHES:",oFONT9N)
	//nLIN := nLIN+50 
	oPrint:SAY	(nLIN,0110, "CERTIFICADO/NF",oFONT9N)
	oPrint:SAY	(nLIN,0500, "QUANTIDADE" ,oFONT9N)
	oPrint:SAY	(nLIN,0700, "VALOR TOTAL",oFONT9N)
	oPrint:SAY	(nLIN,0900, "VALOR UNIT.",oFONT9N)
	oPrint:SAY	(nLIN,1100, "FORNECEDOR" ,oFONT9N)
	oPrint:SAY	(nLIN,1600, "LOCALIDADE" ,oFONT9N)
	nLIN := nLIN+50 
   
	nQtdLit := 0
	nValTot := 0
    DbSelectArea("ZF6") 
    DbSetOrder(1)
    DbSeek( xFilial("ZF6") + TB1->ZF5_COLETA )
    While !Eof() .And. Zf6_Filial+ Zf6_Coleta == xFilial("ZF6") + TB1->ZF5_COLETA
    
		nLIN := nLIN+50                     
		cCertNF := ZF6->Zf6_Certif +" - " + ZF6->Zf6_NF
		oPrint:SAY	(nLIN,0110, cCertNF  ,oFONT8 )
		oPrint:SAY	(nLIN,0500, ALLTRIM(TRANSFORM(ZF6->Zf6_Qtde  ,"@E 999,999.99"))  ,oFONT8 )
		oPrint:SAY	(nLIN,0700, ALLTRIM(TRANSFORM(ZF6->Zf6_Total ,"@E 999,999.99"))  ,oFONT8 )
		oPrint:SAY	(nLIN,0900, ALLTRIM(TRANSFORM(ZF6->Zf6_PrUnit,"@E 999.9999999"))  ,oFONT8 )
		oPrint:SAY	(nLIN,1100, Left(ZF6->Zf6_NomFor,30)  ,oFONT8 )
		oPrint:SAY	(nLIN,1600, AllTrim(ZF6->Zf6_NomMun) +"/"+ZF6->Zf6_UF  ,oFONT8 )
		
		nQtdLit += ZF6->Zf6_Qtde
		nValTot += ZF6->Zf6_Total
        	
        If nLin > 2800
			oPRINT:ENDPAGE()         	        
			CabecTit()      
			oPrint:BOX	(nLIN,0100,nLIN+(650*4),2200)
			nLIN := nLIN+50 

			oPrint:SAY	(nLIN,0110, "CERTIFICADO/NF",oFONT9N)
			oPrint:SAY	(nLIN,0500, "QUANTIDADE" ,oFONT9N)
			oPrint:SAY	(nLIN,0700, "VALOR TOTAL",oFONT9N)
			oPrint:SAY	(nLIN,0900, "VALOR UNIT.",oFONT9N)
			oPrint:SAY	(nLIN,1100, "FORNECEDOR" ,oFONT9N)
			oPrint:SAY	(nLIN,1600, "LOCALIDADE" ,oFONT9N)

			nLIN := nLIN+50 
		
        EndIf 
        DbSelectArea("ZF6") 
		DbSkip()
    EndDo
    
    If nValTot > 0
	    nLIN := nLIN+80 
		oPrint:SAY	(nLIN,0500, ALLTRIM(TRANSFORM(nQtdLit ,"@E 999,999.99"))  ,oFONT8 )
		oPrint:SAY	(nLIN,0700, ALLTRIM(TRANSFORM(nValTot ,"@E 999,999.99"))  ,oFONT8 )
	EndIf
	
	DbSelectArea("TB1") 

	
	nLIN   := nLIN+300  //1100
	//FIM DO DATALHE

	nLIN := 5000    ///FORÇO UM POR PAGINA

	oPRINT:ENDPAGE()
	oPRINT:STARTPAGE()
	nLIN := 100

//ENDIF
              
Static Function CabecTit()

    nLin := 100
	nPAG := nPAG+1    

	cREPTITLE:="REGISTRO DE COLETA N. "+TB1->ZF5_COLETA
	//DIMENSOES DA CABEC BOX
	oPrint:BOX	(nLIN,0100,nLIN+200,2200) //CABEC REPORT BOX 200x2100 Px
	//DADOS DA CABEC BOX
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	oPrint:SAY	(nLIN+050,0550, NomeProg+"-"+DTOC(dDATABASE), oFONT8n )
	oPrint:SAY	(nLIN+080,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")) , oFONT8 )
	oPrint:SAY	(nLIN+110,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN+050,0900, "INDÚSTRIA PETROQUÍMICA SUL", oFONT8n )
	oPrint:SAY	(nLIN+100,0900, cREPTITLE, oFONT12N ) 
	nLin += 250
Return
