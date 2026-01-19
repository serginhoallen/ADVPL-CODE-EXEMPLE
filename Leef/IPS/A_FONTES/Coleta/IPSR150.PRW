#Include 'Protheus.Ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR150   ³ Autor ³Joao Mattos            ³ Data ³31.03.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ào ³Relatorio de Gerador Mensal                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
User Function IPSR150()

Private cString     := "ZF6"
Private m_pag       := 1
Private aOrd        := {}
Private cDesc1      := "Este Relatorio tem como objetivo imprimir Gerador Mensal."
Private cDesc2      := "" 
Private cDesc3      := ""
Private tamanho     := "G"
Private nomeprog    := "IPSR150"
Private aReturn     := { "Normal" , 1, "Compras"      , 2, 2, 1, "",1}

Private nLastKey    := 0
Private aPerg       := {}
Private cPerg       := Pad("IPSR150",Len(SX1->X1_GRUPO))
Private Li          := 1
Private titulo      := "Gerador Mensal"                            
Private Cabec1      := "Gerador                                      Equipamento                       Janeiro  Fevereiro      Marco      Abril       Maio      Junho      Julho     Agosto   Setembro    Outubro   Novembro   Dezembro      Total"
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
//                      XXXXXXXXXXxxxxxxxxxxXXXXXXXXXXxxxxx (XXXXXX) XXXXXXXXXXxxxxxxxxxxXXXXXXXXXX 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999  
Private cTraco      := "--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//                      Total G e r a l ----------------------------------------------------->      99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999 99,999,999
//      cTraco          --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
Private Cabec2      := ""
Private wnrel       := "IPSR150"
Private nTipo       := 18

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

//                           1        2                                 3       4     5   6       7       8    9          10     11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 Variavel  Tipo  Tam Dec   Variavel  GSC   F3       Def01  Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Gerador de?"             		, "mv_ch1", "C",  6 , 0 ,"MV_PAR01" ,"G" ,"SA2"   , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"02", "Gerador Ate?"            		, "mv_ch2", "C",  6 , 0 ,"MV_PAR02" ,"G" ,"SA2"   , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"03", "Data de?"                		, "mv_ch3", "D",  8 , 0 ,"MV_PAR03" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"04", "Data ate?"                		, "mv_ch4", "D",  8 , 0 ,"MV_PAR04" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"05", "Geradores?"               		, "mv_ch5", "N",  1 , 0 ,"MV_PAR05" ,"C" ,"   "   , "Com Equipamento" ,"Sem Equipamento","Todos","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"06", "Estado De?"                		, "mv_ch6", "C",  2 , 0 ,"MV_PAR06" ,"G" ,"12"    , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"07", "Estado Ate?"                		, "mv_ch7", "C",  2 , 0 ,"MV_PAR07" ,"G" ,"12"    , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"08", "Municipio De?"              		, "mv_ch8", "C",  7 , 0 ,"MV_PAR08" ,"G" ,"ZF3"   , "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"09", "Municipio Ate?"             		, "mv_ch9", "C",  7 , 0 ,"MV_PAR09" ,"G" ,"ZF3"   , "  " ,"   "," ","   ","    "  ,  ""      } )

DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
		MsUnlock()
	End
Next

Pergunte(cPerg,.f.)  

wnrel := SetPrint(cString,WNREL,cPerg, titulo,cDesc1,cDesc2,cDesc3,.F.,""  ,.f.,tamanho,,.f.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| RunReport(aOrd,@lEnd,wnRel,titulo,Tamanho)},titulo)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RunReport³ Autor ³ Joao Mattos           ³ Data ³ 31/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(aOrd,lEnd,WnRel,titulo,Tamanho)

Local aArea     := GetArea()
Local cQuery    := ""
Local aDados    := {}
Local cCodGer   := ""
Local nScan     := 0
Local aTotQtde  := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total geral
Local lInicio   := .t.
Local cGerDe    := ""
Local cGerAte   := ""
Local dDataDe   := Ctod('')
Local dDataAt   := Ctod('')
Local nTotLinha := 0
Local nColuna   := 0
Local nX        := 0
Local nZ        := 0

Pergunte(cPerg,.f.)
cGerDe  := Mv_Par01
cGerAte := Mv_Par02
dDataDe := Mv_Par03
dDataAt := Mv_Par04
cEstDe  := Mv_Par06
cEstAt  := Mv_Par07
cMunDe  := Mv_Par08
cMunAt  := Mv_Par09
                      

If Year(dDataDe) <> Year(dDataAt)
	Alert("Atenção! Nao podem ser informados anos diferentes no periodo!")
	RestArea(aArea)
	Return Nil
EndIf

titulo += " - Periodo de: " + Dtoc(dDataDe) + " Ate " + Dtoc(dDataAt)

@ 00,000 pSay &cCompac

cQuery := " SELECT ZF6_CNPJ, MAX(A2_NOME) AS GERADOR, SUBSTRING(ZF6_DATA,1,6) AS ANO_MES, SUM(ZF6_QTDE) AS QUANTIDADE, MAX(A2_EQUIP) AS EQUIPAMENTO, MAX(ZF6_CODFOR) AS ZF6_CODFOR
cQuery += " FROM " + RetSqlName("ZF6") + " ZF6 " 
cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON A2_FILIAL = '" + xFilial("SA2") + "' AND A2_CGC = ZF6_CNPJ AND A2_MUNCOL BETWEEN ('" + cMunDe + "') AND ('" + cMunAt + "')  AND A2_EST BETWEEN ('" + cEstDe + "') AND ('" + cEstAt + "') "
cQuery += " WHERE ZF6_FILIAL = '" + xFilial("ZF6") + "' " 
cQuery += "   AND ZF6_CODFOR BETWEEN ('" + cGerDe        + "') AND ('" + cGerAte       + "') " 
cQuery += "   AND ZF6_DATA   BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAt) + "') "       
//filtra no cadastro do fornecedor/gerador
//cQuery += "   AND ZF6_UF     BETWEEN ('" + cEstDe + "') AND ('" + cEstAt + "') " 
//cQuery += "   AND ZF6_CODMUN BETWEEN ('" + cMunDe + "') AND ('" + cMunAt + "') " 
If     Mv_Par05 == 1 // Com equipamento
	cQuery += "   AND A2_EQUIP   <> ' ' "
ElseIf Mv_Par05 == 2 // Sem equipamento
	cQuery += "   AND A2_EQUIP   =  ' ' "
EndIf

cQuery += "   AND ZF6.ZF6_STATUS = 'S' "
cQuery += "   AND ZF6.D_E_L_E_T_ = ' ' "
cQuery += "   AND SA2.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY ZF6_CNPJ, SUBSTRING(ZF6_DATA,1,6) "
cQuery += " ORDER BY MAX(A2_NOME) "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery( cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")

Count to nRegs

SetRegua(nRegs)
DbGoTop()
While !Eof()

	IncRegua()

	If (nScan := Ascan( aDados, { |X| X[1] == TRABA->ZF6_CNPJ } )) == 0

		//                                                                     Meses (Qtde)      
		//                   1                     2        3  4  5  6  7  8  9 10 11 12 13 14  15                16
		//               Gerador            Nome Gerador    1  2  3  4  5  6  7  8  9 10 11 12  Equipamento       cod.gerador
		aAdd ( aDados, { TRABA->ZF6_CNPJ, TRABA->GERADOR, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, TRABA->EQUIPAMENTO, TRABA->ZF6_CODFOR    } )
		nScan := Len(aDados)
	EndIf

	//Quantidade
	aDados[nScan][03] += Iif(Substring(TRABA->ANO_MES,5,2)=="01",TRABA->QUANTIDADE,0)
	aDados[nScan][04] += Iif(Substring(TRABA->ANO_MES,5,2)=="02",TRABA->QUANTIDADE,0)
	aDados[nScan][05] += Iif(Substring(TRABA->ANO_MES,5,2)=="03",TRABA->QUANTIDADE,0)
	aDados[nScan][06] += Iif(Substring(TRABA->ANO_MES,5,2)=="04",TRABA->QUANTIDADE,0)
	aDados[nScan][07] += Iif(Substring(TRABA->ANO_MES,5,2)=="05",TRABA->QUANTIDADE,0)
	aDados[nScan][08] += Iif(Substring(TRABA->ANO_MES,5,2)=="06",TRABA->QUANTIDADE,0)
	aDados[nScan][09] += Iif(Substring(TRABA->ANO_MES,5,2)=="07",TRABA->QUANTIDADE,0)
	aDados[nScan][10] += Iif(Substring(TRABA->ANO_MES,5,2)=="08",TRABA->QUANTIDADE,0)
	aDados[nScan][11] += Iif(Substring(TRABA->ANO_MES,5,2)=="09",TRABA->QUANTIDADE,0)
	aDados[nScan][12] += Iif(Substring(TRABA->ANO_MES,5,2)=="10",TRABA->QUANTIDADE,0)
	aDados[nScan][13] += Iif(Substring(TRABA->ANO_MES,5,2)=="11",TRABA->QUANTIDADE,0)
	aDados[nScan][14] += Iif(Substring(TRABA->ANO_MES,5,2)=="12",TRABA->QUANTIDADE,0)

	DbSelectArea("TRABA")
	DbSkip()
EndDo
DbSelectArea("TRABA")
DbCloseArea()

If  Mv_Par05 == 1 // Com equipamento
	cQuery := " SELECT * "
	cQuery += " FROM " + RetSqlName("SA2") + " SA2 " 
	cQuery += " WHERE A2_FILIAL = '" + xFilial("SA2") + "' "                                       
	cQuery += "   AND A2_COD    BETWEEN ('" + cGerDe + "') AND ('" + cGerAte+ "') " 
	cQuery += "   AND A2_MUNCOL BETWEEN ('" + cMunDe + "') AND ('" + cMunAt + "') "
	cQuery += "   AND A2_EST    BETWEEN ('" + cEstDe + "') AND ('" + cEstAt + "') "
	cQuery += "   AND A2_EQUIP   <> ' ' "
	cQuery += "   AND SA2.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
	Count to nRegs
	SetRegua(nRegs)
	DbGoTop()
	While !Eof()
	
		If (nScan := Ascan( aDados, { |X| X[1] == TRABA->A2_CGC } )) == 0
	
			//                                                                     Meses (Qtde)      
			//                   1                     2        3  4  5  6  7  8  9 10 11 12 13 14  15                16
			//               Gerador            Nome Gerador    1  2  3  4  5  6  7  8  9 10 11 12  Equipamento       cod.gerador
			aAdd ( aDados, { TRABA->A2_CGC, TRABA->A2_NOME    , 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, TRABA->A2_EQUIP, TRABA->A2_COD    } )
		EndIf
	
		DbSelectArea("TRABA")
		DbSkip()
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()

EndIf
	
aSort(aDados,,,{|x,y| x[2] < y[2] })

//             Meses (1 a 12)  
aTotQtde := { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 } //total geral
cCodGer  := ""

SetRegua(Len(aDados))
For nX := 1 to Len(aDados)

	IncRegua()

	If Prow() > 60 .Or. m_pag == 1
		Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )
	EndIf

	@ Prow()+1,000 PSAY Trim(Left(aDados[nX][2],35)) + " (" + Trim(Left(aDados[nX][16],6)) + ")"
	@ Prow()  ,045 PSAY Left(aDados[nX][15],30)
	
	nTotLinha := 0
	nColuna   := 65
	For nZ := 1 to 12
	
		nColuna += 11
		@ Prow()  , nColuna PSAY aDados[nX][nZ+2] Picture "@E 99,999,999" //quantidade
		nTotLinha += aDados[nX][nZ+2]

		aTotQtde[nZ] += aDados[nX][nZ + 02] // acumula para o total geral
	Next nZ
	
	//total da linha
	nColuna += 11
	@ Prow()  , nColuna PSAY nTotLinha Picture "@E 99,999,999"

Next nX

If Len(aDados) > 0

	//descarrega total geral
	@ Prow()+1,000 PSAY cTraco
	
	@ Prow()+1,000 PSAY "Total G e r a l ----------------------------------------------------->"
	nTotLinha := 0
	nColuna   := 65
	For nZ := 1 to Len(aTotQtde)
		
		nColuna += 11
		@ Prow()  , nColuna PSAY aTotQtde[nZ] Picture "@E 99,999,999"				
		nTotLinha += aTotQtde[nZ]
	Next nZ
	
	//total da linha
	nColuna += 11
	@ Prow()  , nColuna PSAY nTotLinha Picture "@E 99,999,999"
	
	@ Prow()+1,000 PSAY cTraco
EndIf

Set Device to Screen

If aReturn[5]==1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea(aArea)

Return Nil
