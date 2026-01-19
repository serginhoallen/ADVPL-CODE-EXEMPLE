#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPFS210     บAutor  ณDENIS TSUCHIYA    บ Data ณ  08/22/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ CONTROLE DE CERTIFICADO                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - COLETA                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
USER FUNCTION IPSF220( _cMvPar01 ,_cMvPar02 ,_cMvPar03 ,_cMvPar04 ,_nMvPar05 , _nMvPar06 , _nMvPar07,_nMvPar08   )     

	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Titulo     := "Impressao dos Certificados de Coleta"
cDesc1     := "Impressao dos Certificados de Coleta e ou dos blocos"
cDesc2     := ""
cDesc3     := ""
cString    := "ZF7"
NomeProg   := "IPSF220"
wnrel      := "IPSF220"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis padrao de todos os relatorios       				 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nLastKey   	:= 0
cPerg      	:= PADR("IPSF22",10)
Tamanho    	:= "L"     
// {Formulario,No de vias, Destinatario,Formato 1=Comprimido 2-Normal, Midia 1=Disco 2=Via Spool 3=Direto na Porta, Porta 1=Lpt1 4=Com1, Filtro, Ordem, Campos a processar}
aReturn   	:= { "Zebrado", 1, "Administracao", 2, 3, 1, "", 0 }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define as ordens do relatorio                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aOrdem := NIL

//AjustaSx1( cPerg )                                                                                        


ValidPerg()

If _cMvPar01 == Nil 

	//Se cancelado pelo user, sai da rotina!
	If !Pergunte(cPERG,.T.)
		Return
	EndIf
Else     
	Pergunte(cPERG,.f.)
	
	Mv_Par01 := _cMvPar01 
	Mv_Par02 := _cMvPar02 
	Mv_Par03 := _cMvPar03 
	Mv_Par04 := _cMvPar04 
	Mv_Par05 := _nMvPar05 
	Mv_Par06 := _nMvPar06 
	Mv_Par07 := _nMvPar07  
	Mv_Par08 := _nMvPar08  
	
EndIf	

REPDETAIL(TITULO,NomeProg)

RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIPSF220   บAutor  ณMicrosiga           บ Data ณ  08/25/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION REPDETAIL(TITULO,NomeProg)

LOCAL cCODOLD
LOCAL cCODATU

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
PRIVATE aDADOS		:= {}          
PRIVATE aDADOSint   := {}    

cREPTITLE := "Bloco de Certificados "

oPrint:=TMSPrinter():New( "BLOCO DE CERTIFICADOS" )
oPrint:SetPortrait()	//SetLandscape()
oPRINT:SETUP()

/*BEGINDOC
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณINICIO DA PESQUISA NA BASE PELOS DETALHES DO RELATำRIOณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ENDDOC*/
                      
    cStatus := IF( MV_PAR05 == 2 , "A" , IF(  MV_PAR05 == 3, "E", IF(  MV_PAR05 == 4 , "C" , "" ) ) )

	cQuery := "SELECT 	*	"
	cQuery += "FROM " + RetSQLName("ZF7") + " ZF7 " 
	cQuery += "     WHERE ZF7_BLOCO  >= '" + MV_PAR01 + "'"
	cQuery += "       AND ZF7_BLOCO  <= '" + MV_PAR02 + "'"
	cQuery += "       AND ZF7_CODMOT >= '" + MV_PAR03 + "'"
	cQuery += "       AND ZF7_CODMOT <= '" + MV_PAR04 + "'"
	If MV_PAR05 > 1
		cQuery += "   AND ZF7_STATUS = '" + cStatus + "'"                                                                 
	EndIf	
	cQuery += "       AND ZF7.D_E_L_E_T_ <> '*' "         
	If Mv_Par08 == 1 //POR MOTORISTA
		cQuery += " ORDER BY ZF7_CODMOT, ZF7_BLOCO,ZF7_NUMCER "
	Else
		cQuery += " ORDER BY ZF7_BLOCO,ZF7_NUMCER "
	EndIf	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
	TcSetField("TB2","ZF7_DTSAID","D",8,0)
	TcSetField("TB2","ZF7_DTENTR","D",8,0)
	DbGoTop()
             
    cCODOLD := TB2->ZF7_CODMOT
    cBLOCO  := TB2->ZF7_BLOCO
    lCABEC	:= .T.             
    WHILE !EOF("TB2")
		
		If Mv_Par08 == 1 //POR MOTORISTA
		
			nRECNO	:= RECNO()                                  
			cCODATU := TB2->ZF7_CODMOT
				
			IF cCODATU == cCODOLD 
				
				aADD(aDADOS,{TB2->ZF7_BLOCO,TB2->ZF7_NUMCER,TB2->ZF7_DTENTR,TB2->ZF7_NOMMOT,TB2->ZF7_DTSAID,TB2->ZF7_MOTCAN,TB2->ZF7_DTCANC,TB2->ZF7_STATUS,TB2->ZF7_CODMOT,TB2->ZF7_LOJMOT })
				//					1		    2               3                 4               5               6                7              8        
				DBSKIP()
				LOOP
			ELSE
				cCODOLD := TB2->ZF7_CODMOT
				REPDADOS(aDADOS)
				aDADOS := {}
				DBGOTO(nRECNO)
			ENDIF  
		Else
		    
		    aADD(aDADOS,{TB2->ZF7_BLOCO,TB2->ZF7_NUMCER,TB2->ZF7_DTENTR,TB2->ZF7_NOMMOT,TB2->ZF7_DTSAID,TB2->ZF7_MOTCAN,TB2->ZF7_DTCANC,TB2->ZF7_STATUS,TB2->ZF7_CODMOT,TB2->ZF7_LOJMOT })
			//					1		    2               3                 4               5               6                7              8        
			DBSKIP()
		EndIF	
		
	ENDDO							

    REPDADOS(aDADOS)
    TB2->( DbCloseArea() )
    DBSELECTAREA("ZF7")
 
     oPRINT:PREVIEW()

RETURN()


STATIC FUNCTION REPDADOS(aDADOS)

LOCAL nI,nj
LOCAL lCABEC := .T.
Local aSint := {}

FOR nI := 1 TO LEN(aDADOS)
    
	//O CABECALHO VEM NA FRENTE
	IF lCABEC //TESTO SE E PARA IMPRIMIR!!
		
		oPRINT:STARTPAGE()
		oPRINT:BOX(0100,0100,300,2200)
		oPRINT:SAYBITMAP(0110,0110,cBITMAP,0450,0190)
		nLIN := 150
		oPRINT:SAY(nLIN,0550,TIME(),oFONT10)
		oPRINT:SAY(nLIN,1000,"INDUSTRIA PETROQUIMICA DO SUL LTDA",oFONT10)
		nLIN := nLIN+050 //200
		oPRINT:SAY(0200,1000,"CONTROLE DE RECEBIMENTO DE BLOCOS",oFONT12n)
		nLIN := nLIN+100 //300
		oPRINT:LINE(nLIN,0100,nLIN,2200)
		nLIN := nLIN + 50 //450

		If Mv_Par07 == 1 //analitico
		    oPRINT:SAY(nLIN,0130,"Bloco"             , oFONT10N)
			oPRINT:SAY(nLIN,0300,"Certif "       , oFONT10N)
			oPRINT:SAY(nLIN,0490,"Motorista"         , oFONT10N)
			oPRINT:SAY(nLIN,0700,"Nome do Motorista" , oFONT10N)
			oPRINT:SAY(nLIN,1400,"Dt Saida"          , oFONT10N)
			oPRINT:SAY(nLIN,1580,"Dt Entrega"        , oFONT10N)
			oPRINT:SAY(nLIN,1760,"Status"            , oFONT10N)
		EndIf
	/*	
		Else                  
			//Sintetico
			oPRINT:SAY(nLIN,0130,"Bloco"             , oFONT10N)
			oPRINT:SAY(nLIN,0300,"Cert Ini"    , oFONT10N)
			oPRINT:SAY(nLIN,0490,"Cert Final"      , oFONT10N)
			oPRINT:SAY(nLIN,0700,"Motorista"         , oFONT10N)
			oPRINT:SAY(nLIN,0900,"Nome do Motorista" , oFONT10N)
			//oPRINT:SAY(nLIN,1580,"Dt Saida"          , oFONT10N)
			//oPRINT:SAY(nLIN,1760,"Dt Entrega"        , oFONT10N)
			oPRINT:SAY(nLIN,1850,"Status"            , oFONT10N)
		
		EndIf
		*/
		lCABEC := .F. //DIGO PARA NAO IMPRIMIR MAIS!!!
		nLIN := 500
	EndIf                
	
	
	If Mv_Par07 == 1 //analitico
	
		//IMPRIMO OS DADOS DO REGISTRO
		oPRINT:SAY(nLIN,0130, aDADOS[nI,1], oFONT10N) //bloco
		oPRINT:SAY(nLIN,0310, aDADOS[nI,2], oFONT10N)  //certificado
		oPRINT:SAY(nLIN,0490, aDADOS[nI,9]+"/"+aDADOS[nI,10], oFONT10N) //codigo e loja
		oPRINT:SAY(nLIN,0700, Left(aDADOS[nI,4],30)         , oFONT10N) // Motorista
		oPRINT:SAY(nLIN,1400, DtoC(aDADOS[nI,5] )           , oFONT10N) //dt saida
		oPRINT:SAY(nLIN,1580, DtoC(aDADOS[nI,3] )           , oFONT10N) //dt entrega
		
		cStatus  := If( aDADOS[nI,8] == "A" ,"A=Aberto" , If( aDADOS[nI,8] == "C", "C=Cancelado"   ,"E=Encerrado" )) 
		oPRINT:SAY(nLIN,1760, cStatus         , oFONT10N)
		nLIN := nLIN+50
	    
		If nLin > 3200
			oPRINT:ENDPAGE()
			lCabec := .t.
		EndIf
	Else
		
		//Sintetico
		nPos := aScan( aSint ,{|x| x[1]== aDados[nI,1]  })
		
		If nPos <= 0
			aAdd( aSint , { aDados[nI,1] , 	aDados[nI,2] , ""  , aDADOS[nI,9]+"/"+aDADOS[nI,10] ,  Left(aDADOS[nI,4],30) , aDADOS[nI,8] , aDADOS[nI,5] } )   
			nPos := Len(aSint)
		EndIf                 

		If aDADOS[nI,8] == "A" //Verifica se Tiver um Certificado que nao foi entregue ou cancelado coloca o bloco todo como aberto
			aSint[nPos, 6 ] := aDados[nI,8]
		EndIf		
	
		aSint[nPos,3 ] := aDados[nI,2]
		
	EndIf
	
Next    


For nJ := 1 To Len( aSint )


	//O CABECALHO VEM NA FRENTE
	IF lCABEC //TESTO SE E PARA IMPRIMIR!!
		
		oPRINT:STARTPAGE()
		oPRINT:BOX(0100,0100,300,2200)
		oPRINT:SAYBITMAP(0110,0110,cBITMAP,0450,0190)
		nLIN := 150
		oPRINT:SAY(nLIN,0550,TIME(),oFONT10)
		oPRINT:SAY(nLIN,1000,"INDUSTRIA PETROQUIMICA DO SUL LTDA",oFONT10)
		nLIN := nLIN+050 //200
		oPRINT:SAY(0200,1000,"CONTROLE DE RECEBIMENTO DE BLOCOS",oFONT12n)
		nLIN := nLIN+100 //300
		oPRINT:LINE(nLIN,0100,nLIN,2200)
		nLIN := nLIN + 50 //450

		If Mv_Par07 == 2 //Sintetico
			oPRINT:SAY(nLIN,0130,"Bloco"             , oFONT10N)
			oPRINT:SAY(nLIN,0300,"Cert Ini"    , oFONT10N)
			oPRINT:SAY(nLIN,0490,"Cert Final"      , oFONT10N)
			oPRINT:SAY(nLIN,0700,"Motorista"         , oFONT10N)
			oPRINT:SAY(nLIN,0900,"Nome do Motorista" , oFONT10N)  
			oPRINT:SAY(nLIN,1580,"Dt Saida"          , oFONT10N)
			oPRINT:SAY(nLIN,1850,"Status"            , oFONT10N)
		
		EndIf
		lCABEC := .F. //DIGO PARA NAO IMPRIMIR MAIS!!!
		nLIN := 500
	EndIf                
	
	//IMPRIMO OS DADOS DO REGISTRO
	oPRINT:SAY(nLIN,0130, aSint[nJ,1] , oFONT10N ) //bloco
	oPRINT:SAY(nLIN,0310, aSint[nJ,2] , oFONT10N ) //certificado
	oPRINT:SAY(nLIN,0490, aSint[nJ,3] , oFONT10N ) //certificado
	oPRINT:SAY(nLIN,0700, aSint[nJ,4] , oFONT10N) //codigo e loja
	oPRINT:SAY(nLIN,0900, aSint[nJ,5] , oFONT10N) // Motorista       
	oPRINT:SAY(nLIN,1580, DtoC(aSint[nJ,7] )  , oFONT10N) //dt saida
		
	cStatus  := If( aSint[nJ,6] == "A" ,"A=Aberto" , If( aSint[nJ,6] == "C", "C=Cancelado"   ,"E=Encerrado" )) 
	oPRINT:SAY(nLIN,1850, cStatus         , oFONT10N)
	nLIN := nLIN+50
	
	If nLin > 3200
		oPRINT:ENDPAGE()
		lCabec := .t.
	EndIf
	
Next



If Mv_Par07 == 1 //Analitico
	
	
	IF MV_PAR06 = 2 //SE RECEBIMENTO ENTAO IMPRIMO RECIBO
		nLIN := nLIN+50
		oPRINT:LINE(nLIN,0100,nLIN,2200)
		nLIN := nLIN+50
		oPRINT:BOX(nLIN,0100,nLIN+450, 2200)
		nLIN := nLIN+50
		
		oPRINT:SAY(nLIN,0150,"Recebi o(s) bloco(s) de Certificados acima relacionado(s) em ______/______/______ ,  em deposito da empresa "       , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"INDUSTRIA PETROQUIMICA DO SUL LTDA,  o(s) Certificado(s) de Coleta, destinados exclusivamente a coleta "       , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"de oleos usados(materia-prima), com a numeracao dos certificado listados acima."    , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"Assumimos a responsabilidade de ap๓s o uso devolver os referido(s) bloco(s) de Certificados, por se tratarem de "   , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"documentos de natureza fiscal, nao cabendo qualquer justificativa pela nao devolucao.", oFONT10N)
		nLIN := nLIN+80
		oPRINT:SAY(nLIN,0700,"_________________________________________________", oFONT10N)
		
	ElseIf MV_PAR06 = 3 //Enrega
		
		nLIN := nLIN+50
		oPRINT:LINE(nLIN,0100,nLIN,2200)
		nLIN := nLIN+50
		oPRINT:BOX(nLIN,0100,nLIN+300, 2200)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"Entreguei o(s) bloco(s) de Certificados acima relacionado(s) em ______/______/______", oFONT10N)
		nLIN := nLIN+50
		nLIN := nLIN+50
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0500,"_________________________________________________", oFONT10N)
		nLIN := nLIN+50
		
	ENDIF
	
Else
	//sintetico
	
	IF MV_PAR06 = 2 //SE RECEBIMENTO ENTAO IMPRIMO RECIBO
		
		
		nQtdTalao := Len( aSint )
		cQtdTalao := cValtoChar( nQtdTalao )
		cQtdExten := Extenso( nQtdTalao ,.t.)
		
		nLIN := nLIN+50
		oPRINT:LINE(nLIN,0100,nLIN,2200)
		nLIN := nLIN+50
		oPRINT:BOX(nLIN,0100,nLIN+450, 2200)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"Recebi o(s) bloco(s) de Certificados acima relacionado(s) em ______/______/______ ,  em deposito da empresa "       , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"INDUSTRIA PETROQUIMICA DO SUL LTDA,  " + cQtdtalao + " ( "+ cQtdExten + " ) Talao de Certificado de Coleta, "       , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"destinados exclusivamente a coleta de oleos usados(materia-prima), com a numeracao dos certificado listados acima." , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"Assumimos a responsabilidade de ap๓s o uso devolver os referido(s) bloco(s) de Certificados, por se tratarem de "   , oFONT10N)
		nLIN := nLIN+50
		oPRINT:SAY(nLIN,0150,"documentos de natureza fiscal, nao cabendo qualquer justificativa pela nao devolucao.", oFONT10N)
		nLIN := nLIN+80
		oPRINT:SAY(nLIN,0700,"_________________________________________________", oFONT10N)
		
	EndIf
	
EndIf

oPRINT:ENDPAGE()

RETURN()
       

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

	//..             Grupo    Ordem    Perguntas       Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
	aAdd( aPerg , { "01", "N๚mero Bloco De  ?"        , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
	aAdd( aPerg , { "02", "N๚mero Bloco Ate ?"        , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "03", "Motorista De  ?"           , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "04", "Motorista Ate ?"           , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"SA2", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	aAdd( aPerg , { "05", "Status        ?"           , "mv_ch5", "N",  1 , 0 ,"MV_PAR05","C" ,"   ", "Todos"   ,"Aberto"      ,"Encerrado"    ,"Cancelado"  ," ", " " ,""   ,""   })
    aAdd( aPerg , { "06", "Recebimento/Entrega/Lista?", "mv_ch6", "N",  1 , 0 ,"MV_PAR06","C" ,"   ", "Lista"   ,"Recebimento" ,"Entrega"      ,""           ," ", " " ,""   ,""   })	
    aAdd( aPerg , { "07", "Analitico/Sintetico?"      , "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,"   ", "Analitico","sintetico"  ,""             ,""           ," ", " " ,""   ,""   })	
	aAdd( aPerg , { "08", "Por Motorista/Numero ?"    , "mv_ch8", "N",  1 , 0 ,"MV_PAR08","C" ,"   ", "Motorista","Numero"     ,""             ,""           ," ", " " ,""   ,""   })		
	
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
                                                                                       
