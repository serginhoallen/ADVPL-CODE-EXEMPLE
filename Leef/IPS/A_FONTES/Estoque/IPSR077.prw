#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"
#Define  CRLF    (chr(13)+chr(10))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_IPSR077 ³ Autor ³ Joao Mattos           ³ Data ³27.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Coleta de Oleo Lubrificante                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_IPSR077()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function IPSR077()

Private Titulo    := 'Relatorio de Coleta de Oleo Lubrificante'
Private Tamanho   := "M"
Private Cdesc1    := OemToAnsi("Relatorio de Coleta de Oleo Lubrificante")
Private Cdesc2    := OemToAnsi("")
Private Cdesc3    := OemToAnsi("")
Private aReturn   := {"Zebrado",1,"SD2"  , 1 ,1, 1,"",1}
Private nLastKey  := 0
Private cString   := "SD2"
Private wnrel     := "IPSR077"
Private NomeProg  := "IPSR077"
Private aDriver   := LeDriver()
Private cCompac   := aDriver[1]
Private cNormal   := aDriver[2]
Private aPerg     := {}
Private cPerg     := PADR("IPSR77NEW",10)
Private wnrel     := Setprint(cstring,wnrel,cPerg,Titulo ,cdesc1,cdesc2,cdesc3,.F.,,.f.,Tamanho,,.f.)
Private Cabec1    := ""
Private Cabec2    := ""

// Cria grupo de perguntas
IPSR077PERG(cPerg)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Pergunte(cPerg,.f.)

RptStatus( { || Remessas(cPerg)  },"Imprimindo Coleta de Oleo Lubrificante...","Aguarde")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³REMESSAS  ³ Autor ³ Joao Mattos           ³ Data ³27.11.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Coleta de Oleo Lubrificante                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ REMESSAS()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Petroquimica                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Remessas()  

Local aArea          := GetArea()
Local aDados         := {}
Local aColetores     := {}
Local cSelect        := "" 
Local dDataDe        := Ctod('')
Local dDataAte       := Ctod('')
Local cGruColeta     := "'" + Strtran(GetMv("IP_COLETA"),"/","','") + "'" // grupos dos PRODUTOS DE COLETA
Local nX             := 0
Local nTotQtde       := 0
Local nTotColetar    := 0
Local cLinha         := ""

Private m_pag   := 1

Pergunte(cPerg,.f.)
dDataDe        := Mv_Par01 // Data de
dDataAte       := Mv_Par02 // Data Ate

titulo += " - De: " + Dtoc(dDataDe) + " ate " + Dtoc(dDataAte)

//                                        Relatorio de Coleta de Oleo Lubrificante - De 01/11/2007 a 30/11/2007
Cabec1   := "Produto                                                                     Litros         Coletar"
//           XXXXXXXXXXXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 999,999,999,999 999,999,999,999
//           Total Geral -----------------------------------------------------> 999,999,999,999 999,999,999,999 
cLinha:=    "--------------------------------------------------------------------------------------------------" 
//           01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                     1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

// Query NOTAS FISCAIS DE FORNECEDORES 
// Original
/*
cSelect := " SELECT  X5_DESCRI,D2_EST,D2_COD, B1_DESC, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "'        AND F4_CODIGO = D2_TES "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "'        AND B1_COD    = D2_COD "  
cSelect += " INNER JOIN " + RetSqlName("SX5") + " SX5 ON SUBSTRING(SX5.X5_DESCENG,1,2)  = SD2.D2_EST AND X5_TABELA = 'Z2'   "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
cSelect += " AND SB1.B1_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque
cSelect += " AND SD2.D2_TIPO    = 'N' "      
cSelect += " AND SD2.D2_EST    <> 'EX' "      
If Mv_Par03 == 2 //coleta 
	cSelect += " AND SB1.B1_COLETA = 'S' " // Coleta igual a sim
ElseIf Mv_Par03 == 3 //nao coleta 
	cSelect += " AND SB1.B1_COLETA = 'N' " // Coleta igual a nao
EndIf
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SB1.D_E_L_E_T_ = ' ' "   
cSelect += " AND SX5.D_E_L_E_T_ = ' ' "   
cSelect += " GROUP BY X5_DESCRI,D2_EST,D2_COD,B1_DESC "
*/

**********************
***** TRS\FABRICA
**********************
cSelect := " SELECT  X5_DESCRI,D2_EST,D2_COD, B1_DESC, SUM(D2_QUANT*B1_VOLUME) AS QUANTIDADE FROM " + RetSqlName("SD2") + " SD2 "
cSelect += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON F4_FILIAL = '" + xFilial("SF4") + "'        AND F4_CODIGO = D2_TES "
cSelect += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_FILIAL = '" + xFilial("SB1") + "'        AND B1_COD    = D2_COD "  
cSelect += " INNER JOIN " + RetSqlName("SX5") + " SX5 ON SUBSTRING(SX5.X5_DESCENG,1,2)  = SD2.D2_EST AND X5_TABELA = 'Z2'   "
cSelect += " WHERE "
cSelect += "     SD2.D2_FILIAL = '" + xFilial("SD2") + "' " 
cSelect += " AND SD2.D2_EMISSAO BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAte) + "') "
cSelect += " AND SD2.D2_GRUPO IN (" + cGruColeta + ")" 
cSelect += " AND SD2.D2_TIPO = 'N' "

If Mv_Par03 == 2 //coleta 
	cSelect += " AND SB1.B1_COLETA = 'S' " // Coleta igual a sim
ElseIf Mv_Par03 == 3 //nao coleta 
	cSelect += " AND SB1.B1_COLETA = 'N' " // Coleta igual a nao
EndIf

cSelect += " AND SD2.D2_EST   <> 'EX' "
cSelect += " AND SF4.F4_ESTOQUE = 'S' " // Conforme Petroquimica - Vendas é tudo que atualiza estoque
cSelect += " AND SB1.D_E_L_E_T_ = ' ' "
cSelect += " AND SD2.D_E_L_E_T_ = ' ' "
cSelect += " AND SF4.D_E_L_E_T_ = ' ' "
cSelect += " AND SX5.D_E_L_E_T_ = ' ' "   
cSelect += " GROUP BY X5_DESCRI,D2_EST,D2_COD,B1_DESC "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query do relatorio.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cSelect)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
nReg := 0
Count to nReg

SetRegua(nreg)         

cUf     := TRABA->D2_EST
cRegiao := TRABA->X5_DESCRI
nTotUf  := 0
nTotReg := 0          
nPerc := 0
lPri    := .f.
DbGoTop()
While !Eof() 

	IncRegua()

	If Prow() >= 60 .or. M_Pag == 1
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,18)                                                            
	EndIf
     
    
    
	If cUf <> TRABA->D2_EST   .And. lPri 
	
		@Prow()+2  , 000 PSAY "Total UF: " + cUf
		@Prow()    , 067 PSAY nTotUf    Picture "@E 999,999,999,999" 
		@Prow()    , 083 PSAY ((nTotUf*nPerc)/100) Picture "@E 999,999,999,999" 
		@Prow()+1  , 000 PSAY ""
		nTotUf := 0                                
    EndIf

    If cRegiao <> TRABA->X5_DESCRI  .And. lPri 
		@Prow()+1  , 000 PSAY "Total REGIAO: " + AllTrim(cRegiao)
		@Prow()    , 067 PSAY nTotReg    Picture "@E 999,999,999,999" 
		@Prow()    , 083 PSAY ((nTotReg*nPerc)/100) Picture "@E 999,999,999,999" 
		@Prow()+1  , 000 PSAY cLinha
		@Prow()+1  , 000 PSAY ""
		nTotReg := 0
	EndIf                                      
	
	lPri := .t.
	nPerc := 1
    
   	cUf     := TRABA->D2_EST
	cRegiao := TRABA->X5_DESCRI
    
    If Upper(AllTrim(cRegiao)) == "NORDESTE" 
    	nPerc := MV_Par04
    ElseIf Upper(AllTrim(cRegiao)) == "NORTE" 
    	nPerc := MV_Par05
    ElseIf Upper(AllTrim(cRegiao)) == "CENTRO OESTE" 
    	nPerc := MV_Par06
    ElseIf Upper(AllTrim(cRegiao)) == "SUDESTE" 
    	nPerc := MV_Par07
    ElseIf Upper(AllTrim(cRegiao)) == "SUL" 
    	nPerc := MV_Par08
    EndIf	
	
	
	@Prow()+1  , 000 PSAY Left(TRABA->D2_COD,15) 
	@Prow()    , 015 PSAY '-'
	@Prow()    , 016 PSAY Left(TRABA->B1_DESC,40) 
	@Prow()    , 067 PSAY TRABA->QUANTIDADE Picture "@E 999,999,999,999" 
	@Prow()    , 083 PSAY ((TRABA->QUANTIDADE*nPerc )/100) Picture "@E 999,999,999,999" 
	nTotQtde    += TRABA->QUANTIDADE
	nTotColetar += ((TRABA->QUANTIDADE* nPerc )/100)
    
 	nTotUf  += TRABA->QUANTIDADE
 	nTotReg += TRABA->QUANTIDADE


	
	DbSelectArea("TRABA")
	DbSkip()
EndDo
            
DbSelectArea("TRABA")
DbCloseArea()
    

If nTotUf > 0 
	@Prow()+2  , 000 PSAY "Total UF: " + cUf
	@Prow()    , 067 PSAY nTotUf    Picture "@E 999,999,999,999" 
	@Prow()    , 083 PSAY ((nTotUf*nPerc)/100) Picture "@E 999,999,999,999" 
	@Prow()+1  , 000 PSAY ""
	nTotUf := 0
EndIf
If 	nTotReg > 0
	@Prow()+1  , 000 PSAY "Total REGIAO: " + AllTrim(cRegiao)
	@Prow()    , 067 PSAY nTotReg    Picture "@E 999,999,999,999" 
	@Prow()    , 083 PSAY ((nTotReg*nPerc)/100) Picture "@E 999,999,999,999"    
	@Prow()+1  , 000 PSAY cLinha
	@Prow()+1  , 000 PSAY ""
	nTotReg := 0
EndIf

If nTotQtde + nTotColetar > 0
	@Prow()+1  , 000 PSAY cLinha
	@Prow()+1  , 000 PSAY "Total Geral ----------------------------------------------------->"
	@Prow()    , 067 PSAY nTotQtde    Picture "@E 999,999,999,999" 
	@Prow()    , 083 PSAY nTotColetar Picture "@E 999,999,999,999" 
	@Prow()+1  , 000 PSAY cLinha
EndIf

If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSR077PERG³Autor ³ Joao Mattos           ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria grupo de perguntas do programa IPSR077                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPSR077PERG(ExpC1)				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do grupo de perguntas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para Petroquimica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function IPSR077PERG(cPerg)

Local aPergs   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

// Atualiza arquivo de parametros SX1
// aPergs := { 1.PERGUNT,2.PERSPA,3.PERENG,4.VARIAVL,5.TIPO,6.TAMANHO,7.DECIMAL,8.PRESEL,9.GSC,10.VALID,11.VAR01,12.DEF01,13.DEFSPA1,14.DEFENG1,15.CNT01,16.VAR02,17.DEF02,18.DEFSPA2,19.DEFENG2,20.CNT2,
//             21.VAR03,22.DEF03,23.DEFSPA3,24.DEFENG3,25.CNT3,26.VAR04,27.DEF04,28.DEFSPA4,29.DEFENG4,30.CNT4,31.VAR05,32.DEF05,33.DEFSPA5,34.DEFENG5,35.CNT5,36.F3,37.PYME,38.GRPSXG,39.HELPPORT,40.HELPING,41.HELPESP}


aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe o periodo inicial.")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Periodo de?  "       ,"","","mv_ch1","D", 8,0,0,"G",""           ,"mv_par01",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe o periodo final.")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Periodo Ate?  "       ,"","","mv_ch2","D", 8,0,0,"G",""           ,"mv_par02",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Todos, seleciona todos os produtos") 
aAdd(aHelpPor,"Coleta, seleciona prod.para coleta") 
aAdd(aHelpPor,"Sem Coleta, seleciona prod.sem coleta") 
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Produtos?","","","mv_ch3","N", 1,0,0,"C",""          ,"mv_par03","Todos"      ,"","","","","Coleta"      ,"","","","",  "Sem Coleta","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa} )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Perc Reg Nordeste ?  ","","","mv_ch4","N", 6,2,0,"G","" ,"mv_par04",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )


aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Perc Reg Norte ?  ","","","mv_ch5","N", 6,2,0,"G","" ,"mv_par05",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )
                                                                              
aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Perc Reg Centro Oeste ?  ","","","mv_ch6","N", 6,2,0,"G","" ,"mv_par06",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Perc Reg Sudeste ?  ","","","mv_ch7","N", 6,2,0,"G","" ,"mv_par07",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

aHelpPor := {} 
aHelpEng := {} 
aHelpSpa := {}
aAdd(aHelpPor,"Informe percentual de Coleta")
aHelpEng := aClone(aHelpPor)
aHelpSpa := aClone(aHelpPor)
aAdd(aPergs,{ "Perc Reg Sul ?  ","","","mv_ch8","N", 6,2,0,"G","" ,"mv_par08",""          ,"","","","",""              ,"","","","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa } )

AjustaSx1(cPerg,aPergs)

Return Nil

