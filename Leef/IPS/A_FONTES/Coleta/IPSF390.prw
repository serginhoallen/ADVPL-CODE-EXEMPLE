#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPFS210     ºAutor  ³DENIS TSUCHIYA    º Data ³  08/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatório Mensal de Coleta de Oleo Usado                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


USER FUNCTION IPSF390()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo     := "RELATÓRIO MENSAL DE Certificados Contratados"
cDesc1     := "Controle de Recebimento de Óleo IPS"
cDesc2     := ""
cDesc3     := ""
cString    := "ZFS"
NomeProg   := "IPSF390"
wnrel      := "IPSF390"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis padrao de todos os relatorios       				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLastKey   	:= 0
cPerg      	:= PADR("IPSF39",10) //"IPSF21"
Tamanho    	:= "L"     
// {Formulario,No de vias, Destinatario,Formato 1=Comprimido 2-Normal, Midia 1=Disco 2=Via Spool 3=Direto na Porta, Porta 1=Lpt1 4=Com1, Filtro, Ordem, Campos a processar}
aReturn   	:= { "Zebrado", 1, "Administracao", 2, 3, 1, "", 0 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as ordens do relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOrdem := NIL
                                                    
AjustaSx1( cPerg )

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
Static Function AJUSTASX1(cPERG)

local i
local j

aAlias := Alias()
dbSelectArea("SX1")
cPerg := cPerg //+ SPACE(LEN(SX1->X1_GRUPO)-LEN(cPerg))

dbSelectArea("SX1")
dbSetOrder(1)
aRegs :={}
             
aAdd(aRegs,{cPerg,"01","Cliente ?"				,"","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Loja ?"					,"","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Mes/Ano (Ex: MMAAAA) ?"	,"","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Lista Estados        ?"	,"","","mv_ch4","N",01,0,0,"C","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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
local Ni
local nx

//VARIAVEIS DO RELATORIO
LOCAL cCliente	:= MV_PAR01
LOCAL cLoja		:= MV_PAR02
LOCAL cMes		:= Substr(MV_PAR03,1,2)
LOCAL cxMes		:= Substr(MV_PAR03,1,2)
LOCAL cAno		:= Substr(MV_PAR03,3,4)

//VARIAVEIS DO LAYOUT
//LOCAL nLIN 	:= 100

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

oPrint:=TMSPrinter():New( "CONTROLE" )
oPrint:SetPortrait()	//SetLandscape()
oPRINT:STARTPAGE()
           

//CABEÇALHO
oPrint:BOX	(nLIN,0100,nLIN+200,2200)
oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0190 ); 	nLin := nLin + 50
oPrint:SAY	(nLIN,0550, "Av. Arno da Silva Feijo, 2777 - Distrito Industrial - Alvorada - RS", oFONT8n );nLin := nLin + 30
oPrint:SAY	(nLIN,0550, "Caixa Postal 69 - CEP 94836-260 - Fone PABX: 0++ 51 3201-6050", oFONT8n ); nLin := nLin + 30
oPrint:SAY	(nLIN,0550, "Fax: (51) 3201-6100 - E-Mail: ips@ips.ind.br", oFONT8n );nLin := nLin + 30
oPrint:SAY	(nLIN,0550, "www.ips.ind.br", oFONT8n )

//TITULO                                           
nLin := nLin + 150
oPrint:SAY	(nLIN,0300, "Relatório Mensal de Coleta de Óleo Usado ou Contaminado por Estado", oFONT14n )
nLin := nLin + 50
oPrint:SAY	(nLIN,0300, "(Conforme Resoluções ANP: 18,19 e 20 do dia 18 de Junho de 2009, Artigo 19.)", oFONT10n )
                   
cQuery := "SELECT * "
cQuery += "FROM " + RetSQLName("ZF9") + " ZF9 " 
cQuery += "     WHERE ZF9_CODCLI = '" + MV_PAR01 + "' "
cQuery += "       AND ZF9_LOJCLI = '" + MV_PAR02 + "' "
cQuery += "       AND ZF9_DTATE BETWEEN '" + (cANO+cMES+"01") + "' AND '" + (cANO+cMES+"31") + "' "
cQuery += "       AND ZF9.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
DbGoTop()
DBSELECTAREA("TB1")
cNOMECLI:= ""
cQTDE	:= ""   
NQTDE   := 0
cCodSel := ""  
pRIVATE aRet := {}
pRIVATE aRetEst := {}      
private aTpoleo := {}
WHILE !EOF()

	cNOMECLI := TB1->ZF9_NOMCLI
	NQTDE	 += TB1->ZF9_QTDE //TRANSFORM(TB1->ZF9_QTDE,"@E 999,999,999.99")
	cCodSel  := TB1->ZF9_CODSEL
	//cNumTit  := TB1->ZF9_NUMTIT
	aTpOleo := RetTipoOleo( cCodSel ) //Funcao que verifica os Tipo de oleo vendido               
	aRetEst := RetEstOleo( cCodSel ) //Funcao que verifica os Estados de oleo vendido               
	
	DBSELECTAREA("TB1")
	DBSKIP()	
EndDO
TB1->( DbCloseArea() )

cMES     := MesExtenso(cMes) //"Dezembro"
	
CQTDE := TRANSFORM(nQTDE,"@E 999,999,999")

//DATALHES
nLin := nLin + 150
oPrint:SAY	(nLIN,0300, "Produtor Contratante: ", oFONT10 )
oPrint:SAY	(nLIN,0700, ALLTRIM(cNOMECLI)      , oFONT11n )
nLin := nLin + 50
oPrint:SAY	(nLIN,0300, "Coletor Autorizado:   ", oFONT10 )
oPrint:SAY	(nLIN,0700, " ANP No. 74 - Indústria Petroquímica do Sul Ltda.", oFONT11n )
nLin := nLin + 50
oPrint:SAY	(nLIN,0300, "Mês de Competência: "  , oFONT10 )
oPrint:SAY	(nLIN,0700, ALLTRIM(cMES)+ " de " + cAno, oFONT14 ,,CLR_RED )
nLin := nLin + 150
                                                         
cDiaIni := "01" 
cDiaFim := cValtoChar( Day(LastDay( CtoD("01/"+cxMes+"/"+cAno) )))

oPrint:SAY	(nLIN,0300, "Certificamos que no período de 01 a " + cDiaFim + " de " + Alltrim(cMes)+" de "+cANO+", foram coletados " + Alltrim(cQTDE)+" litros de óleo", oFONT11 )
nLin := nLin + 50

oPrint:SAY	(nLIN,0300, "usado ou contaminado" + If( Mv_Par04 == 1 , ", sendo nos Estados abaixo indicados: "  , "." )  , oFONT11 )
nLin := nLin + 100
cLinEst := ""
aLinEst := {}

If Mv_Par04 == 1 //Lista os Estados
	
     
    For nI := 1 To Len( aRetEst )
    	cLinEst += aRetEst[nI,1] + " - "+ AllTrim(TRANSFORM(aRetEst[nI,2],"@E 999,999,999")) + IF( nI < Len( aRetEst) ,"  ,  " , "" )
    Next 
    
    cVar := SubStr( cLinEst ,1,100 ) 
    aAdd( aLinEst ,  cVar )
    
	DescP := Substr(cLinEst,101)
    While Len(DescP) > 0
	    cVar := SubStr( DescP ,1,100 ) 
    	aAdd( aLinEst ,  cVar )
        DescP:= Substr(DescP,101)
    End


	For nX := 1 to Len( aLinEst )
		oPrint:SAY	(nLIN,0300, aLinEst[nX] , oFONT11N )
		nLin := nLin + 50
	Next
	
EndIf

                                                                             
	nLin := nLin + 50                                                                  
	
	aLin := {}
	
                                     
   //	cLinProd := "A Coleta acima efetuada representa as seguintes origens: " 
   // For nI := 1 To Len( aTpOleo )  
		
	//    cTpOleo := If( aTpOleo[nI,1] == "A" , " de Origem Automotiva" , If( aTpOleo[nI,1] == "I" , " de Origem Industrial" , " de Outras Origens" ) )                                                           
    //	cLinProd += AllTrim(TRANSFORM(aTpOleo[nI,2],"@E 999,999,999"))+ cTpOleo + ", " 
    //Next 
    
    
    //cLinProd += " cuja coleta foi contratada pela " + Alltrim(cNomeCli) + "."
    
    //cVar := SubStr( cLinProd ,1,104 ) 
    //aAdd( aLin , cVar )
    
	//DescP := Substr(cLinProd,105)
    //While Len(DescP) > 0
	//    cVar := SubStr( DescP ,1,104 ) 
    //	aAdd( aLin ,  cVar )
    //    DescP:= Substr(DescP,105)
    //End


	//For nX := 1 to Len( aLin )
	//	oPrint:SAY	(nLIN,0300, aLin[nX] , oFONT11 )
	//	nLin := nLin + 50
	//Next
	


//oPrint:SAY	(nLIN,0300, " cuja coleta foi contratada pela " , oFONT11 )
//oPrint:SAY	(nLIN,0900, Alltrim(cNomeCli)                   , oFONT11n )
nLin := nLin + 200


cVar = "Alvorada, " + STRZERO(Day(dDataBase),2) + " de " + MesExtenso(dDataBase) + " de " + StrZero(Year(dDataBase),4) +"."

oPrint:SAY	(nLIN,0550, cVAR , oFONT11n )
 nLin := nLin + 100
oPrint:SAY	(nLIN,0550, "Ind. Petroquímica do Sul Ltda.", oFONT11n )
 nLin := nLin + 100
oPrint:SAY	(nLIN,0550, "_____________________________", oFONT11n )
 //nLin := nLin + 50
//oPrint:SAY	(nLIN,0700, "Administrador", oFONT11n )
// nLin := nLin + 50

oPRINT:ENDPAGE()
oPRINT:PREVIEW()

RETURN()

                                                                               



***************************************************************
******* Funcao que verifica os Tipo de oleo vendido
***************************************************************
Static Function RetTipoOleo( _cCodSel ) 
              
	
	cQuery := " SELECT ZF5_CODPRO , SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
	cQuery += " FROM " + RetSQLName("ZF0") + " ZF0 , " 
	cQuery +=            RetSQLName("ZF5") + " ZF5   "
    cQuery += " WHERE ZF0_CODSEL = '" + _cCodSel       + "'"
    cQuery += "   AND ZF5_FILIAL = '" + xFilial("ZF5") + "'"
    cQuery += "   AND ZF0_COLETA = ZF5_COLETA "
    cQuery += "   AND ZF0.D_E_L_E_T_ <> '*' "
    cQuery += "   AND ZF5.D_E_L_E_T_ <> '*' "
    cQuery += " GROUP BY ZF5_CODPRO"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)
	While !Eof()
	                  
		cTpOleo := Posicione( "SB1",1, xFilial("SB1") + TB2->ZF5_CODPRO , "B1_AUTOIND" )

		nPos := aScan( aRet,{|x| x[1] == cTpOleo })
		If nPos <= 0		
		    aAdd( aRet,{ cTpOleo , TB2->ZF0_QTDVEN } )
		Else
		   aRet[nPos,2] +=  TB2->ZF0_QTDVEN
	    EndIf        

		DbSkip()    
    EndDo
    TB2->( DbCloseArea() )
    
    // Classifica por Razao Social
	aSort( aRet,,,{ |X,Y| X[1] < y[1] } )
	
Return( aRet )


***************************************************************
******* Funcao que verifica os Estados de oleo vendido
***************************************************************
Static Function RetEstOleo( _cCodSel ) 
              
	
	cQuery := " SELECT ZF0_UF , SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
	cQuery += " FROM " + RetSQLName("ZF0") + " ZF0 " 
    cQuery += " WHERE ZF0_CODSEL = '" + _cCodSel       + "'"
    cQuery += "   AND ZF0.D_E_L_E_T_ <> '*' "
    cQuery += " GROUP BY ZF0_UF"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB3",.F.,.T.)
	While !Eof()
	                  
		nPos := aScan( aRetEst,{|x| x[1] == TB3->ZF0_UF })
		If nPos <= 0		
		    aAdd( aRetEst,{ TB3->ZF0_UF , TB3->ZF0_QTDVEN } )
		Else
		   aRetEst[nPos,2] +=  TB3->ZF0_QTDVEN
	    EndIf        

		DbSkip()    
    EndDo
    TB3->( DbCloseArea() )
    
Return( aRetEst )



