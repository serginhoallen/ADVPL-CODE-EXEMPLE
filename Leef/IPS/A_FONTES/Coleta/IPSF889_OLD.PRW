#Include "PROTHEUS.CH" 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF889 บ Autor ณ Ulisses		    บ Data ณ  06/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Relatorio de GeradorXColetor                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento sigasul                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF889()

Private aLinha       := {}
Private cDesc1       := "Emitir Relatorio de GeradorXColetor"
Private cDesc2       := ""
Private cDesc3       := ""
Private cPict        := ""
Private titulo       := "Relacao de GeradorXColetor"
Private Imprime      := .T.
Private aOrd 		 := {}
Private nLin         := 80
Private Li           := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "G"
Private nomeprog     := "IPSF889" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := PADR("IPSF89",10)
Private cbtxt      	 := Space(10)
Private cbcont     	 := 00
Private CONTFL     	 := 01
Private M_Pag      	 := 01
Private wnrel      	 := "IPSF89" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "ZF5"
Private Cabec2       := ""
Private Cabec1       :=   "Nome do Gerador/Fornecedor                          Cidade               Endereco                                           Bairro           Est Telefone     Dt Ult Col   Nr Cert   Quantidade   Motorista"
                        // AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA XXXXXXXXXXAAAAAAAAAA XXXXXXXXXXXXXXXAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA ZAAAAAAAAAAAAAAA XXX XX XXXXXXXXX 99/99/9999   9999999  9,999,999.99  xxxxxxxxxxxxxxxxxxxxxxxxxxxxx
                     /*..  0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15        16        17        18       19        20         21
                           0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/


DbSelectArea(cString)

ValidPerg()

If !Pergunte(cPerg,.t.)
	Return
EndIf


titulo += " - De: " + DtoC(Mv_Par01)+ " a "+ DtoC(Mv_Par02)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RptStatus({|| FImpre() },"Imprimindo.. ","Aguarde.." )


If aReturn[5] == 1
	ourspool(wnrel) //Chamada do Spool de Impressao
Endif
MS_FLUSH() //Libera fila de relatorios em spool

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FIMPRE   บ Autor ณ Ulisses            บ Data ณ  11/05/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina Principal de Impressao                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FImpre()


Local cCodigo  := ""
Local cLoja    := ""
Local nTotSub1 := nTotSub2 :=  0
Local nTot :=  0
Local aDados   := {}
DbSelectArea("ZF5")
DbSetOrder(1)

SetRegua( RecCount() )
//cQuery := ""
//cQuery := "SELECT * FROM " + RetSQLName("ZF6")+ " ZF6 , "  + RetSqlName("ZF5") + " ZF5 ," + RetSqlName("SA2") + " SA2 "

cQuery := " SELECT ZF5_CODMOT,ZF6_CODMUN,ZF6_NOMMUN, ZF6_CODFOR,ZF6_NOMFOR,ZF6_CODPRO,A2_END,A2_BAIRRO,A2_EST,A2_MUN,A2_DDD,A2_TEL,"
cQuery += "    COUNT(*) AS NRVEZ, "
cQuery += "    MAX(ZF6_DATA) AS DATA, "
cQuery += "    SUM(ZF6_QTDE) AS QUANTIDADE, "
cQuery += "    SUM(ZF6_TOTAL)AS TOTAL"       //Max(ZF6_CODMUN) " 
cQuery += " FROM " + RetSQLName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5, " + RetSqlName('SA2') + " SA2 "
cQuery += " WHERE ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
cQuery += " AND ZF6_COLETA = ZF5_COLETA "
cQuery += " AND A2_COD = ZF6_CODFOR "  
cQuery += " AND A2_CGC = ZF6_CNPJ "
cQuery += " AND A2_MSBLQL <> '1' " // !BLOQUEADO 
cQuery += " AND ZF5_DTSAID  >= '" + DtoS(Mv_Par01)        + "'"
cQuery += " AND ZF5_DTSAID  <= '" + DtoS(Mv_Par02)        + "'"
cQuery += " AND ZF6_CODPRO  >= '" + Mv_Par03              + "'"
cQuery += " AND ZF6_CODPRO  <= '" + Mv_Par04              + "'"
cQuery += " AND ZF6_UF      >= '" + Mv_Par05              + "'"
cQuery += " AND ZF6_UF      <= '" + Mv_Par06              + "'"
cQuery += " AND ZF6_CODMUN  >= '" + Mv_Par07              + "'"
cQuery += " AND ZF6_CODMUN  <= '" + Mv_Par08              + "'"
cQuery += " AND ZF5_CODMOT  >= '" + Mv_Par09              + "'"
cQuery += " AND ZF5_CODMOT  <= '" + Mv_Par10              + "'"
cQuery += " AND ZF5_STATUS   = 'S' "
cQuery += " AND ZF6.D_E_L_E_T_ = ' ' "
cQuery += " AND ZF5.D_E_L_E_T_ = ' ' "
cQuery += " AND SA2.D_E_L_E_T_ = ' ' "             
cQuery += " GROUP BY ZF5_CODMOT,ZF6_CODMUN,ZF6_NOMMUN, ZF6_CODFOR,ZF6_NOMFOR,ZF6_CODPRO,A2_END,A2_BAIRRO,A2_EST,A2_MUN,A2_DDD,A2_TEL"
cQuery += " ORDER BY SUM(ZF6_QTDE)DESC,ZF6_CODMUN "

//CODMUN,ZF6_CODFOR,ZF6_CODPRO"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"RKG",.F.,.T.)

DbSelectArea("RKG")                                                          
DbGoTop()
cChave:= ZF6_CODMUN //CODFOR+ZF6_LOJA
nTotSub1 := 0   // zera as variaveis
While !Eof()  // Enquanto nao for final de arquivo
	
 //	cMun:= RKG->ZF6_CODMUN
  //cInfo:= Posicione("SX5",1, xFilial("SX5") + "ZZ" + RKG->A2_SEGMENT, "X5_DESCRI" )
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
	EndIf
	
	IncRegua()

	Li += 1
	
  	@ Li ,000 PSay Left( RKG->ZF6_NOMFOR , 50 )
	@ Li ,052 PSay Left( RKG->ZF6_NOMMUN , 20 )
	@ Li ,072 PSay Left( RKG->A2_END     , 50 ) 
	@ Li ,124 PSay Left( RKG->A2_BAIRRO  , 15 )    
	@ Li ,141 PSay RKG->A2_EST
	@ Li ,145 PSay Left(RKG->A2_DDD,3) + Trim(Left(RKG->A2_TEL,9))                  
	@ Li ,158 PSay DtoC(StoD(RKG->DATA))  /////Left(RKG->ZF6_CODPRO,15)
	@ Li ,171 PSay RKG->NRVEZ           Picture "@E 9,999"
	@ Li ,180 PSay RKG->QUANTIDADE      Picture "@E 9,999,999.99"
		
	@ Li ,194 PSay Posicione( "SA2",1,xfilial("SA2") + RKG->ZF5_CODMOT , "A2_NREDUZ" )    
	

	//Sub-Totais
	nTotSub1 += RKG->QUANTIDADE
	
	DbSelectArea("RKG")
	DbSkip()
EndDo
RKG->( DbCloseArea() )


If nTotSub1 > 0            

	Li += 2
	@ Li ,020 PSay "TOTAL GERAL -> "	
	@ Li ,188 PSay nTotSub1      Picture "@E 999,999,999.99"
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บ Autor ณ Ulisses            บ Data ณ  11/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Perguntas Dicionario SX1		                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidPerg()

Local nn
Local aPerg :={}

//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Valida็ao
aAdd( aPerg , { "01", "Data Inicial    ......?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"", "       "  ,"          " ,"          " ,""           ," ", " " ,""   ,""   })
aAdd( aPerg , { "02", "Data Final      ......?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "03", "Produto Inicial ......?", "mv_ch3", "C",  15, 0 ,"MV_PAR03","G" ,"SB1", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "04", "Produto Final ........?", "mv_ch4", "C",  15, 0 ,"MV_PAR04","G" ,"SB1", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "05", "Estado Inicial........?", "mv_ch5", "C",  2 , 0 ,"MV_PAR05","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "06", "Estado Inicial........?", "mv_ch6", "C",  2 , 0 ,"MV_PAR06","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "07", "Municipio Inicial.....?", "mv_ch7", "C",  7 , 0 ,"MV_PAR07","G" ,"ZF3", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "08", "Municipio Final  .....?", "mv_ch8", "C",  7 , 0 ,"MV_PAR08","G" ,"ZF3", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "09", "Motorista Inicial.....?", "mv_ch9", "C",  6 , 0 ,"MV_PAR09","G" ,"SA2", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "10", "Motorista Final.......?", "mv_cha", "C",  6 , 0 ,"MV_PAR10","G" ,"SA2", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })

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
