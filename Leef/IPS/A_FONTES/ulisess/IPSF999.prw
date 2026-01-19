#Include "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ IPSF999 บ Autor ณ Ulisses		    บ Data ณ  06/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IPS - Desenvolvimento sigasul                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
User Function IPSF999()

Private aLinha       := {}
Private cDesc1       := "Emitir Relatorio de Segmentos"
Private cDesc2       := ""
Private cDesc3       := ""
Private cPict        := ""
Private titulo       := "Relacao de Segmentos"
Private Imprime      := .T.
Private aOrd 		 := {}
Private nLin         := 80
Private Li           := 80
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "G"
Private nomeprog     := "IPSF999" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private areturn      := { "Zebrado" , 1 , "Administracao" , 2 , 2 ,1,"",1 } //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := "IPSF99"
Private cbtxt      	 := Space(10)
Private cbcont     	 := 00
Private CONTFL     	 := 01
Private M_Pag      	 := 01
Private wnrel      	 := "IPSF99" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString      := "ZF5"
Private Cabec2       := ""
Private Cabec1       :=   "Segmento   Produto                              Quantidade          Vlr Total       Nome do Gerador/Fornecedor"
// AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA  XXXXXXXXXX XXXXXXXXXXXXXXX 99,999,999.99 999.9999999 99,999,999.99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
/*..                           0         1         2         3         4         5         6         7         8         9         10        11        12        13       14        15        16        17        18       19        20         21
0123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 123456789 12  .........*/

DbSelectArea(cString)

ValidPerg()

If !Pergunte(cPerg,.t.)
	Return
EndIf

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
//	Local nTotSub2 := nTotGer2 :=  0
//	Local nTotPlc1 := nTotPlc2 :=  0
Local aDados   := {}

DbSelectArea("ZF5")
DbSetOrder(1)

SetRegua( RecCount() )

cQuery := "SELECT * FROM " + RetSQLName("ZF6")+ " ZF6 , "  + RetSqlName("ZF5") + " ZF5 ," + RetSqlName("SA2") + " SA2 "
cQuery += " WHERE ZF6_FILIAL   = '" + xFilial("ZF6")      + "'"
cQuery += " AND ZF6_COLETA = ZF5_COLETA "
cQuery += " AND ZF6_CODFOR = A2_COD "
cQuery += " AND ZF5_DTSAID  >= '" + DtoS(Mv_Par01)        + "'"
cQuery += " AND ZF5_DTSAID  <= '" + DtoS(Mv_Par02)        + "'"
cQuery += " AND A2_SEGMENT  >= '" + Mv_Par03              + "'"
cQuery += " AND A2_SEGMENT  <= '" + Mv_Par04              + "'"
cQuery += " AND ZF6_UF      >= '" + Mv_Par05              + "'"
cQuery += " AND ZF6_UF      <= '" + Mv_Par06              + "'"
cQuery += " AND ZF6_CODMUN  >= '" + Mv_Par07              + "'"
cQuery += " AND ZF6_CODMUN  <= '" + Mv_Par08              + "'"
cQuery += " AND ZF5_STATUS   = 'S' "
cQuery += " AND ZF6.D_E_L_E_T_ <> '*' "
cQuery += " AND ZF5.D_E_L_E_T_ <> '*' "
cQuery += " AND SA2.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY ZF6_FILIAL,A2_SEGMENT,ZF6_QTDE"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"SEG1",.F.,.T.)

DbSelectArea("SEG1")                                                          


DbGoTop()
While !Eof()  // Enquanto nao for final de arquivo
	
	cSeg:= Seg1->a2_segment
	cInfo:= Posicione("SX5",1, xFilial("SX5") + "ZZ" + cSeg, "X5_DESCRI" )
	If Li > 60
		Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
	EndIf
	
	IncRegua()
	
	Li += 1
	
	@ Li ,000 PSay Seg1->a2_segment
	@ Li ,011 PSay Seg1->zf6_Codpro
	@ Li ,041 PSay Seg1->zf6_qtde      Picture "@E 999,999,999.99"
	@ Li ,061 PSay Seg1->Zf6_Total     Picture "@E 999,999,999.99"
	@ Li ,081 PSay Seg1->Zf6_Nomfor
	
	
	
	//Sub-Totais
	nTotSub1 += Seg1->Zf6_qtde
	nTotSub2 += Seg1->Zf6_Total
	//nTotSub3 += nTotSub1+nTotSub2
	
	DbSelectArea("SEG1")
	DbSkip()
	
	If cSeg <> Seg1->a2_segment
		Li += 2
		@ Li, 000 PSay "Total SEGMENTO-> " + cSeg + " - "+cInfo
		@ Li ,043 PSay nTotSub1            Picture "@E 999,999,999.99"
		@ Li ,063 PSay nTotSub2            Picture "@E 999,999,999.99"
  //		@ Li ,091 PSay nTotSub3            Picture "@E 999,999,999.99"
		Li += 1
		            //     qtde     Valor
		aADD(aDADOS,{cSeg,nTotSub1,nTotSub2,cInfo}) // Guarda no vetor
		nTotSub1 := 0   // zera as variaveis
		nTotSub2 := 0
//		nTotSub3 := 0
		
	EndIf
EndDo
SEG1->( DbCloseArea() )


nTot := 0
For nL := 1 To Len( aDados )
	nTot += aDados[nl,2]
Next

Li += 3
	@ Li, 000 PSay "Total Geral por SEGMENTOS " 

For nL := 1 To Len( aDados )
	Li += 1
	@ Li, 000 PSay "Total SEGMENTO-> " + aDados[nl,1]+" - "+aDados[nl,4] 
	@ Li ,043 PSay aDados[nl,2]        Picture "@E 999,999,999.99"
	@ Li ,063 PSay aDados[nl,3]        Picture "@E 999,999,999.99"
	@ Li ,101 PSay (aDados[nl,2]/nTot)*100        Picture "@E 999.99%"
Next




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
aAdd( aPerg , { "01", "Data Inicial    ......?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
aAdd( aPerg , { "02", "Data Final      ......?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "03", "Segmento Inicial......?", "mv_ch3", "C",  2 , 0 ,"MV_PAR03","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "04", "Segmento Final........?", "mv_ch4", "C",  2 , 0 ,"MV_PAR04","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "05", "Estado Inicial........?", "mv_ch5", "C",  2 , 0 ,"MV_PAR05","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "06", "Estado Inicial........?", "mv_ch6", "C",  2 , 0 ,"MV_PAR06","G" ,"", "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "07", "Municipio Inicial.....?", "mv_ch7", "C",  7 , 0 ,"MV_PAR07","G" ,"ZF3", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
aAdd( aPerg , { "08", "Municipio Final  .....?", "mv_ch8", "C",  7 , 0 ,"MV_PAR08","G" ,"ZF3", "    "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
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
