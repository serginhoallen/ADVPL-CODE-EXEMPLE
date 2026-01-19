#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPFS210     ºAutor  ³DENIS TSUCHIYA    º Data ³  08/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ "Recibo de NF de Transportador"                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


USER FUNCTION IPSF410()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo     := "Recibo de NF de Transportador"
cDesc1     := "Recibo de NF de Transportador"
cDesc2     := ""
cDesc3     := ""
cString    := "ZFS"
NomeProg   := "IPSF410"
wnrel      := "IPSF410"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis padrao de todos os relatorios       				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey   	:= 0
cPerg      	:= PADR("IPSF41",10) //"IPSF21"
Tamanho    	:= "M"     
// {Formulario,No de vias, Destinatario,Formato 1=Comprimido 2-Normal, Midia 1=Disco 2=Via Spool 3=Direto na Porta, Porta 1=Lpt1 4=Com1, Filtro, Ordem, Campos a processar}
aReturn   	:= { "Zebrado", 1, "Administracao", 2, 3, 1, "", 0 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as ordens do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOrdem := NIL

AJUSTASX1(cPERG)
                                                    
If !Pergunte(cPERG,.T.)
	Return
EndIf

REPDETAIL(TITULO,NomeProg)

RETURN


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AJUSTA O SX1 CASO NAO ENCONTRE O GRUPO DE PERGUNTAS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/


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


//VARIAVEIS DO LAYOUT
//LOCAL nLININI 	:= 100
//LOCAL nCOLINI 	:= 100
//LOCAL nLINFIM 	:= 3300
//LOCAL nCOLFIM 	:= 2200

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

cREPTITLE := "Recibo de NF de Transportador"     

oPrint:=TMSPrinter():New( "RECIBO" )
oPrint:SetPortrait()	//SetLandscape()


/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIO DA PESQUISA NA BASE PELOS DETALHES DO RELATÓRIO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

   
	aDados := {}
    cQuery := "SELECT A4_FILIAL,A4_COD,A4_NOME,A4_FORNECE,A4_LOJA "
	cQuery += "FROM " + RetSQLName("SA4") + " SA4 " 
	cQuery += "     WHERE A4_FILIAL   = '" + xFilial("SA4") + "'" 
	cQuery += "       AND A4_COD     >= '" + MV_PAR03       + "'" 
	cQuery += "       AND A4_COD     <= '" + MV_PAR04       + "'"
	cQuery += "       AND A4_FORNECE <> '" + Space(6)       + "'"
	cQuery += "       AND SA4.D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY A4_FILIAL,A4_COD"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
	DbGoTop()
	While !Eof()
                                      
        cCodTra := TB1->A4_COD
	 	nValNF := 0                 
	 	nTotTransp := 0
	 	adados := {}
		//verifica se tem pedido    

/*..	cQuery := "SELECT D1_DOC,D1_SERIE,SUM( D1_TOTAL) D1_TOTAL "
		cQuery += "FROM " + RetSQLName("SD1") 
		cQuery += "     WHERE D1_FILIAL   = '" + xFilial("SD1")  + "'"
		cQuery += "       AND D1_FORNECE  = '" + TB1->A4_FORNECE + "'"
		cQuery += "       AND D1_LOJA     = '" + TB1->A4_LOJA    + "'"  
		cQuery += "       AND D1_EMISSAO >= '" + DtoS(Mv_Par01)  + "'"  
		cQuery += "       AND D1_EMISSAO <= '" + DtoS(Mv_Par02)  + "'"  
		cQuery += "       AND D1_TES      = '112' "  
		cQuery += "       AND D_E_L_E_T_ <> '*' " 
		cQuery += " GROUP BY D1_DOC,D1_SERIE" 
..*/
		cQuery := "SELECT D1_DOC,D1_SERIE,SUM( D1_TOTAL) D1_TOTAL "
		cQuery += "FROM " + RetSQLName("SD1") + " SD1 , "+ RetSQLName("SF1") + " SF1 "
		cQuery += "     WHERE D1_FILIAL   = '" + xFilial("SD1")  + "'"   
		cQuery += "       AND D1_EMISSAO >= '" + DtoS(Mv_Par01)  + "'"  
		cQuery += "       AND D1_EMISSAO <= '" + DtoS(Mv_Par02)  + "'"  
		cQuery += "       AND D1_TES      = '112' "  
		cQuery += "       AND SD1.D_E_L_E_T_ <> '*' " 
	
		cQuery += "       AND D1_FORNECE  = F1_FORNECE "
		cQuery += "       AND D1_LOJA     = F1_LOJA    "  
		cQuery += "       AND D1_DOC      = F1_DOC     "
		cQuery += "       AND D1_SERIE    = F1_SERIE   "  
		cQuery += "       AND F1_TRANSP   = '" + cCodTra         + "'"
		cQuery += "       AND SF1.D_E_L_E_T_ <> '*' " 
		cQuery += " GROUP BY D1_DOC,D1_SERIE" 
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
		While !EOF()                              
		
				cDocNf := TB2->D1_Doc
				cSerNf := TB2->D1_Serie           
				nValNF := TB2->D1_Total
				aAdd( aDados,{ cDocNF , nValNF } )	
				nTotTransp += nValNF
				
		 	DbSkip()
		 EndDo	
		TB2->( DbCloseArea() )

		If nTotTransp > 0			
			IMPCABEC(aDados,cCodTra,nTotTransp)
		EndIf	
			
		DbSelectArea("TB1")
		DbSkip()
	EndDo
		

	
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

STATIC FUNCTION IMPCABEC( _aDadosAux , _cTransp , _nValTot )
	Local nI

	CabecTit()
	
	nLIN :=nLIN+50
	oPrint:BOX	(nLIN,0100,nLIN+(650*4),2200)
	
	
	nLIN :=nLIN+50
	oPrint:SAY	(nLIN,600, "RECIBO",oFONT14N)
	
	nLIN :=nLIN+100
	oPrint:SAY	(nLIN,1200, "R$ " + TransForm( _nValTot , "@E 99,999,999.99") ,oFONT12n)
	nLIN :=nLIN+100          
	                            
	cNomeTransp := Posicione("SA4",1, xFilial("SA4") + _cTransp ,"A4_NOME" )  
	cLin1 := " Recebemos de " +  cNomeTransp + " , a quantia supra " 
	cLin2 := " de (" +   Extenso( _nValTot ) + " )."
	
	oPrint:SAY	(nLIN,0150, cLin1 	, oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0150, cLin2 	, oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0150, "Correpondente a quantidade abaixo discriminada de Oleo usado e/ou contaminado, conforme as "	  , oFONT10)
	nLIN :=nLIN+50                           
	oPrint:SAY	(nLIN,0150, "Notas fiscais de Entrada citadas, no periodo de " + DtoC(Mv_Par01)  + " a " + DtoC(Mv_Par02)+"." , oFONT10)
    nLIN :=nLIN+50                                   

	lPri := .t.                                                             
	For nI := 1 to Len( _aDadosAux )
       
	     If nLin > 2500
			oPRINT:ENDPAGE()         	        
			oPRINT:STARTPAGE()
			CabecTit()    
			nLIN :=nLIN+50  
			oPrint:BOX	(nLIN,0100,nLIN+(650*4),2200)        
			nLIN :=nLIN+50                           
		EndIf
		
		If lPri 
			nLIN :=nLIN+50                           
			oPrint:SAY	(nLIN,0200, "NUMERO DA NFE" , oFONT10)
			oPrint:SAY	(nLIN,0600, "VALOR EM R$"   , oFONT10)
			nLIN :=nLIN+50                           
			lPri := .f.
	    EndIf                                        
	    //DADOS 
		nLIN := nLIN+50 
		oPrint:SAY	(nLIN,0200, _aDadosAux[nI,1]	, oFONT10)
		oPrint:SAY	(nLIN,0600, Transform( _aDadosAux[nI,2] ,"@E 99,999,999.99" ), oFONT10)   
	    
      
	Next
	
	If Len( _aDadosAux ) > 0                              
		nLIN := nLIN+70 
		oPrint:SAY	(nLIN,0200, " T O T A L -> " 	, oFONT10)
		oPrint:SAY	(nLIN,0600, Transform( _nValTot ,"@E 99,999,999.99" ), oFONT10N)   
	                                               
	EndIf
	
	nLIN :=nLIN+70                           
	oPrint:SAY	(nLIN,0200, "Pelo que damos quitacao do mesmo valor dos adiantamentos efetuados em datas anteriores."	, oFONT10)
	
	nLIN :=nLIN+70                          
	oPrint:SAY	(nLIN,600, "Alvorada, "+STRZERO(Day(dDataBase),2)+" de "+MesExtenso(dDataBase)+" de "+StrZero(Year(dDataBase),4),oFONT12 )
	nLin := nLIN+70
	oPrint:SAY	(nLIN,600, "_________________________________________",oFONT12 )
	nLin := nLIN+060		
	oPrint:SAY	(nLIN,600, "Indústria Petroquímica do Sul Ltda.",oFONT12 )		
	nLin := nLIN+060		

	oPRINT:ENDPAGE()

	nLIN := 100


Return
              
Static Function CabecTit()

    nLin := 100
	nPAG := nPAG+1    

	cREPTITLE := "RECIBO "
	//DIMENSOES DA CABEC BOX                                        
	nLinFim := 200
	//oPrint:BOX	(nLIN,0100,nLinFim,2200) //CABEC REPORT BOX 200x2100 Px
	//DADOS DA CABEC BOX                                                                                
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	nLIN += 50
	oPrint:SAY	(nLIN,0550, NomeProg+"-"+DTOC(dDATABASE), oFONT8n )
	oPrint:SAY	(nLIN,0900, "INDÚSTRIA PETROQUÍMICA SUL", oFONT12n )
	nLIN += 30
	oPrint:SAY	(nLIN,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")) , oFONT8 )
	nLIN += 30	
	oPrint:SAY	(nLIN,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN,0900, "Av. Arno Feijo, 2777 - Distrito Industrial - Alvorada - RS", oFONT8N )
	nLIN += 50	
	oPrint:SAY	(nLIN,0900, "Cep: 94836-260 - Fone:(51) 3201 6050 - www.ips.ind.br"      , oFONT8N )
	
	//oPrint:BOX	(100,0100,nLIN,2200) //CABEC REPORT BOX 200x2100 Px
Return


Static Function AJUSTASX1(cPERG)
	Local j
	Local i
	
	aAlias := Alias()
	dbSelectArea("SX1")
	cPerg := cPerg //+ SPACE(LEN(SX1->X1_GRUPO)-LEN(cPerg))
	
	dbSelectArea("SX1")
	dbSetOrder(1)
	aRegs :={}
	              
	aAdd(aRegs,{cPerg,"01","Data De ?"				,"","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"02","Data Ate ?"				,"","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"03","Do Transportador ?"		,"","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","SA4"})
	aAdd(aRegs,{cPerg,"04","Ate o Transportador ?"	,"","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","SA4"})
	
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
