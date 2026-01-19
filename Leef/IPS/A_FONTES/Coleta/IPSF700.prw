#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#DEFINE BR crh(13)+chr(10)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³u_ipsf700 ³ Autor ³ Alessandro Minussi    ³ Data ³28.09.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de entradas e saidas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 07.10.09 ³ Alessandro    ³ desenvolvimento do relatorio               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF700()

Private cDesc1       	:= "Este programa tem como objetivo imprimir relatorio "
Private cDesc2       	:= "de acordo com os parametros informados pelo usuario."
Private cDesc3       	:= "RELATÓRIO IPS"
Private cPict        	:= ""
Private titulo       	:= "RELATÓRIO IPS"
Private nLin         	:= 80

Private imprime      	:= .T.                                                                                                                            
Private aOrd 			   := {}
Private lEnd       	:= .F.
Private lAbortPrint	:= .F.
Private CbTxt      	:= ""
Private limite     	:= 132
Private tamanho    	:= "G"
Private nomeprog   	:= "IPSF700" 
Private cPerg   	:= PADR("IPSF70",10)
Private aPerg   	:= {} 
Private aDados   	:= {} 
Private nTipo      	:= 18
Private aReturn    	:= { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   	:= 0
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "IPSF700" 

Private cString 	:= "SD1"
//Local Cabec2      := "        10        20        30        40        50        60        70        80        90       100       110       120       130       140       150       160"
//Local Cabec1      := "0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 "
//Private Cabec2     	:= "| C.C.(  PLACA )              | NOTA FISCAL | REQUISIÇÃO | FORNECEDOR | PRODUTO                                | QUANTIDADE|CUSTO UNIT.|CUSTO TOTAL|   DATA   | TIPO |"    
Private Cabec2     	:= "| C.C.(  PLACA )                            | NF/REQ     | FORNECEDOR | PRODUTO                                | QUANTIDADE|CUSTO UNIT.|CUSTO TOTAL|   DATA   | TIPO |"    
Private Cabec1     	:= "" //"________________________________________________________________________________________________________________________________________________________________"

Private CabEsp := Cabec2

dbSelectArea("SD1")
dbSetOrder(1)


/////////////////////////////////////////////////////////////////////////////////////////////////
// PERGUNTAS -=================================================================================//
////////////////////////////////////////////////////////////////////////////////////////////////
/////..  Grupo    Ordem   Perguntas       		  Variavel Tipo Tam Dec  Variavel    GSC  F3     Def01        Def02        Def03     Def04   Def05
   aAdd( aPerg , { "01", "Data de:  ?          ", "mv_ch1", "D", 12, 0,  "MV_PAR01", "G", ""   	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "02", "Data Até:  ?   	   ", "mv_ch2", "D", 12, 0,  "MV_PAR02", "G", ""   	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "03", "Do Centro de Custo:? ", "mv_ch3", "C", 12, 0,  "MV_PAR03", "G", "CTTLOG"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "04", "Até Centro de Custo:?", "mv_ch4", "C", 12, 0,  "MV_PAR04", "G", "CTTLOG"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "05", "Fornecedor de:    ?  ", "mv_ch5", "C", 12, 0,  "MV_PAR05", "G", "SA2"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "06", "Fornecedor até:  ?   ", "mv_ch6", "C", 12, 0,  "MV_PAR06", "G", "SA2"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "07", "Produto de:  ?       ", "mv_ch7", "C", 12, 0,  "MV_PAR07", "G", "SB1"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "08", "Produto até:  ?      ", "mv_ch8", "C", 12, 0,  "MV_PAR08", "G", "SB1"	, ""         , ""         , ""      , ""    , "" } )
   aAdd( aPerg , { "09", "Ordenar por:  ?      ", "mv_ch9", "C", 12, 0,  "MV_PAR09", "C", ""	, "1-Centro de Custo"         , "2-Fornecedores"         , "3-Produto (cod)"      , ""    , "" } )

   Validaperg(cPerg,aPerg)

   Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport() },Titulo)
Return  


Static Function RunReport()

   Local nOrdem
 
	cQuery := " SELECT D1_CC,CTT_DESC01,D1_DOC,D1_FORNECE,D1_COD,B1_DESC,D1_QUANT,(D1_CUSTO/D1_QUANT) CUNIT,D1_CUSTO,D1_DTDIGIT "
	cQuery += " FROM " + RetSQLName("SD1") + " SD1 "
	cQuery += "	     INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD    = D1_COD	"
	cQuery += "		 INNER JOIN " + RetSQLName("CTT") + " CTT ON CTT_CUSTO = D1_CC  "
	cQuery += "	WHERE D1_FILIAL  >= '" + xFilial("SD1") + "'"
	cQuery += "	  AND D1_DTDIGIT >= '" + DtoS(MV_PAR01) + "'"
	cQuery += "	  AND D1_DTDIGIT <= '" + DtoS(MV_PAR02) + "'"
   	cQuery += "	  AND D1_CC      >= '" + MV_PAR03 + "' AND D1_CC      <= '" + MV_PAR04 + "'"
	cQuery += "	  AND D1_FORNECE >= '" + MV_PAR05 + "' AND D1_FORNECE <= '" + MV_PAR06 + "'"
	cQuery += "   AND D1_COD     >= '" + MV_PAR07 + "' AND D1_COD     <= '" + MV_PAR08 + "'"
	
	cQuery += "   AND D1_QUANT   != 0 " 
	
	cQuery += "   AND SD1.D_E_L_E_T_ <>'*'  " 	     
	cQuery += "   AND SB1.D_E_L_E_T_ <>'*'  "   	     
	cQuery += "   AND CTT.D_E_L_E_T_ <>'*'  "
	cQuery += "	ORDER BY D1_DTDIGIT ASC"		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB1",.F.,.T.)
	DBSELECTAREA("TRB1") 
	Count to nRegs
	SetRegua( nRegs )
	dbGoTop()                                   
	While !EOF()	
		
		IncRegua()
		       
		cTipo := "ENT"
	    aADD(aDados,{ TRB1->D1_CC,TRB1->CTT_DESC01,TRB1->D1_DOC,"",TRB1->D1_FORNECE,TRB1->D1_COD,TRB1->B1_DESC,TRB1->D1_QUANT,TRB1->CUNIT,TRB1->D1_CUSTO,TRB1->D1_DTDIGIT,cTipo})		
	     //                 1               2             3     4           5            6            7              8             9             10              11          12
	    
	    dbskip()
	EndDo
	DBCLOSEAREA("TRB1")	

  



	cQuery := " SELECT D3_CC,CTT_DESC01,D3_DOC,D3_COD,B1_DESC,D3_QUANT, ( D3_CUSTO1/D3_QUANT ) CUNIT, D3_CUSTO1 AS D3_CUSTO,D3_EMISSAO,D3_TM "
	cQuery += " FROM " + RetSQLName("SD3") + " SD3 "
	cQuery += "	     INNER JOIN " + RetSQLName("SB1") + " SB1 ON B1_COD    = D3_COD	"
	cQuery += "		 INNER JOIN " + RetSQLName("CTT") + " CTT ON CTT_CUSTO = D3_CC  "
	cQuery += "	WHERE D3_FILIAL  >= '" + xFilial("SD3") + "'"
	cQuery += "	  AND D3_EMISSAO >= '" + DtoS(MV_PAR01) + "'"
	cQuery += "	  AND D3_EMISSAO <= '" + DtoS(MV_PAR02) + "'"   
	cQuery += "   AND D3_QUANT   >  0 " 
   	cQuery += "	  AND D3_CC      >= '" + MV_PAR03 + "' AND D3_CC      <= '" + MV_PAR04 + "'"
	cQuery += "   AND D3_COD     >= '" + MV_PAR07 + "' AND D3_COD     <= '" + MV_PAR08 + "'"
	cQuery += "   AND SD3.D_E_L_E_T_ <>'*'  " 	     
	cQuery += "   AND SB1.D_E_L_E_T_ <>'*'  "   	     
	cQuery += "   AND CTT.D_E_L_E_T_ <>'*'  "
	cQuery += "	ORDER BY D3_EMISSAO ASC"		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB1",.F.,.T.)
	DBSELECTAREA("TRB1")       
	Count to nRegs
	SetRegua( nRegs )
	dbGoTop()                                   
	While !EOF()	
	    
	    
		If( VAL(TRB1->D3_TM) < 500 )
			cTipo :="ENT"
		Else
			cTipo :="SAIDA"
		EndIf   
				                 
		aADD(aDados,{ TRB1->D3_CC,TRB1->CTT_DESC01,TRB1->D3_DOC,"", "MOV INT",TRB1->D3_COD,TRB1->B1_DESC,TRB1->D3_QUANT,TRB1->CUNIT,TRB1->D3_CUSTO,TRB1->D3_EMISSAO,cTipo})		
		
		IncRegua()
		
	    DbSkip()
	EndDo
	DBCLOSEAREA("TRB1")	

	cTipo  		:= ""
	nTotal 		:= 0
	nSubTotal 	:= 0
	nTotalE 	:= 0
	nTotalS 	:= 0
	cLabel 		:= ""
	lIni		:= .T.
	cCompara	:= ""
	nColuna		:= 0                         






  
    // Ordenado por Conta Contabil
	  If MV_PAR09=1
	  	aSort( aDados , , , { |x,y| x[1]+x[11] < y[1]+y[11] } )  
	  EndIf
	// Ordenado por Fornecedor 
	  If MV_PAR09=2
	  	aSort( aDados , , , { |x,y| x[5]+x[11] < y[5]+y[11] } )  
	  EndIf
	// Ordenado por Produto
	  If MV_PAR09=3
	  	aSort( aDados , , , { |x,y| x[6]+x[11] < y[6]+y[11] } )  
	  EndIf  




   If MV_PAR09=1
   		cLabel 		:= "Total Centro de Custo : " + space(5)
   		nColuna		:= 1
   ElseIf MV_PAR09=2
   		cLabel 		:= "Total Fornecedor : " + space(5)
   		nColuna		:= 5  		
   ElseIf MV_PAR09=3
   		cLabel 		:= "Total Produto : " + space(5)
   		nColuna		:= 6  		
   EndIf 


SetRegua( Len(aDados)	 )	
For I:=1 To Len(aDados)	
            
	IncRegua()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 6
      @nLin,000 PSAY CabEsp
	   nLin +=2
   
   Endif



   If lIni
       	cCompara 	:= aDados[I,nColuna] 
   		lIni 		:= .F.
   EndIf       



   //Imprime SubTotal          
   If cCompara<>aDados[I,nColuna]                
       @nLin,002 PSAY cLabel //+ Transform(nSubTotal,"@e 999,999,999.99")
       @nLin,133 PSAY Transform(nSubTotal,"@e 999,999,999.99") 

	   nLin += 2 
   	   cCompara 	:= aDados[I,nColuna]           
   	   nLin 		:= nLin + 1 // Avanca a linha de impressao
   	   nSubTotal 	:= 0
   EndIf	


	@nLin,000 PSAY SubStr( Trim(aDados[I,1]) +" - "+ Trim(aDados[I,2]),1,30)
	//@nLin,031 PSAY aDados[I,3] //nf
	//@nLin,045 PSAY aDados[I,4] //requis
	@nLin,045 PSAY aDados[I,3] //nf
	@nLin,058 PSAY aDados[I,5] //forne
	@nLin,071 PSAY SubStr( Trim( aDados[I,6]) + " - "+ Trim(aDados[I,7]),1,40)
	@nLin,112 PSAY Transform(aDados[I,8] ,"@e 9999,999.99")
	@nLin,124 PSAY Transform(aDados[I,9] ,"@e 9999,999.99")
	@nLin,136 PSAY Transform(aDados[I,10],"@e 9999,999.99")
	@nLin,148 PSAY ConvDate(aDados[I,11])
	@nLin,161 PSAY aDados[I,12]
   	nLin := nLin + 1 // Avanca a linha de impressao
   	
   	
   		nTotal 		+= aDados[I,10] 
   		nSubTotal 	+= aDados[I,10]

  /*
   If MV_PAR09=1
   		nTotal 		+= aDados[I,10] 
   		nSubTotal 	+= aDados[I,10]
   ElseIf MV_PAR09=2
   		nTotal 		+= aDados[I,10] 
   		nSubTotal 	+= aDados[I,10]  		
   ElseIf MV_PAR09=3
   		nTotal 		+= aDados[I,10] 
   		nSubTotal 	+= aDados[I,10]
   EndIf 
   */
  
Next I                          

   //Imprime SubTotal do ultimo bloco          
   If nSubTotal>0                
       @nLin,002 PSAY cLabel //+ Transform(nSubTotal,"@e 999,999,999.99")
       @nLin,133 PSAY Transform(nSubTotal,"@e 999,999,999.99")
   	   cCompara 	:= aDados[I-1,nColuna]           
   	   nLin 		:= nLin + 1 // Avanca a linha de impressao
   	   nSubTotal 	:= 0
   EndIf	     
   
   //Calcula os totais de entrada e de saida
   For I:=1 To Len(aDados)
   		If Trim(aDados[I,12]) == "ENT"
   			nTotalE += aDados[I,10]
   		Else
   			nTotalS += aDados[I,10]
   		EndIf	   		
   Next I      
   
   //Total de Entradas
	nLin := nLin + 2 // Avanca a linha de impressao
	@nLin,002 PSAY "Total Entradas : " //
    @nLin,133 PSAY  Transform(nTotalE,"@e 999,999,999.99")
   	   
   
   
   //Total de Saidas
	nLin := nLin + 2 // Avanca a linha de impressao
	@nLin,002 PSAY "Total Saídas : " //
	@nLin,133 PSAY Transform(nTotalS,"@e 999,999,999.99")
   
   
   
   //Total Geral
	nLin := nLin + 3 // Avanca a linha de impressao
	@nLin,002 PSAY "Total Geral : "
    @nLin,133 PSAY Transform(nTotal,"@e 999,999,999.99")
	
SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return  


/////////////////////////////////////////////////
/// FUNCAO FEITA PARA INCLUIR A PERGUNTA ////////
/// NO SX1 CASO ELA NAO EXISTA           ////////
/////////////////////////////////////////////////
Static Function Validaperg(_cPerg,aP)

		DbSelectArea("SX1")
		DbSetOrder(1)
		For nn := 1 to Len( aP )
			If !DbSeek(_cPerg + aP[nn,1] )
				RecLock("SX1",.T.)
				X1_GRUPO   := _cPerg
				X1_ORDEM   := aP[nn,01]
				X1_PERGUNT := aP[nn,02]
				X1_VARIAVL := aP[nn,03]
				X1_TIPO    := aP[nn,04]
				X1_TAMANHO := aP[nn,05]
				X1_DECIMAL := aP[nn,06]
				X1_VAR01   := aP[nn,07]
				X1_GSC     := aP[nn,08]
				X1_F3      := aP[nn,09]
				X1_Def01   := aP[nn,10]
				X1_Def02   := aP[nn,11]
				X1_Def03   := aP[nn,12]
				X1_Def04   := aP[nn,13]
				X1_Def05   := aP[nn,14]
				MsUnlock()
			EndIf
		Next               
		
Return 


/////////////////////////////////////////////////
/// FUNCAO FEITA PARA CONVERTER DATAS    ////////
/////////////////////////////////////////////////
Static Function ConvDate(cData)
	Local dData
		cData  := StrTran(cData,"-","")
		dData  := Stod(cData)
Return PadR(StrZero(Day(dData),2)+ "/" + StrZero(Month(dData),2)+ "/" + StrZero(Year(dData),4),15)

