#Include 'Protheus.Ch'

#DEFINE cEol ( chr(13)+chr(10) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IPSw260   ³ Autor ³ fernando mazzarolo           ³ Data ³25.06.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ào ³Relatorio de Acompanhamento certificado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

User Function IPSW260()

local nn 
Private cString     := "ZW1"
Private m_pag       := 1
Private aOrd        := {}
Private cDesc1      := "Este Relatorio tem como objetivo imprimir oS Apontamentos de certificados Web."
Private cDesc2      := "" 
Private cDesc3      := ""
Private tamanho     := "M"
Private nomeprog    := "IPSW260"
Private aReturn     := {"Normal"  , 1, "Compras/Coleta",     2, 2, 1, "",1}
Private nLastKey    := 0
Private aPerg       := {}
Private cPerg       := Pad("IPSW260",Len(SX1->X1_GRUPO))
Private Li          := 1
Private titulo      := "Apontamento certificado web"                            

Private Cabec1      := "Motorista             Data       Certificado  Quantidade  Valor Unit   Valor Total Sts Fornecedor        Nome Fornecedor"
//                      XXXXXXXXxxxxxxxxxxxxx xx.xx.xxxx XXXXXX       99,999,999  999,999.99 99,999,999.99  A  99999999999       XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//                      012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//                                1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22

Private cTraco      := "-------------------------------------------------------------------------------------------------------------------------------------"
Private Cabec2      := ""

Private wnrel       := "IPSW260"
Private nTipo       := 18

aDriver := LeDriver()
cCompac := aDriver[1]
cNormal := aDriver[2]

//                           1        2                                 3       4     5   6       7       8    9          10     11    12    13    14     15
//.. Perguntas-- Grupo    Ordem    Perguntas                  		 Variavel  Tipo  Tam Dec   Variavel  GSC   F3       Def01  Def02 Def03 Def04 Def05  Valid
aAdd( 		aPerg , { 		"01", "Motorista De?"	           		, "mv_ch1", "C",  6 , 0 ,"MV_PAR01" ,"G" ,"FOR   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"02", "Motorista Ate?"	           		, "mv_ch2", "C",  6 , 0 ,"MV_PAR02" ,"G" ,"FOR   ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"03", "Data de?"                		, "mv_ch3", "D",  8 , 0 ,"MV_PAR03" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"04", "Data ate?"                		, "mv_ch4", "D",  8 , 0 ,"MV_PAR04" ,"G" ,"      ", "  " ,"   "," ","   ","    "  ,  ""      } )
aAdd( 		aPerg , { 		"05", "Status ?"                		, "mv_ch5", "N",  1 , 0 ,"MV_PAR05" ,"C" ,"      ", "Ambos" ,"Apontados","Importados","   ","    "  ,  ""      } )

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

wnrel := SetPrint(cString,WNREL,cPerg, titulo,cDesc1,cDesc2,cDesc3,.F.,"",.f.,tamanho,,.f.)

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
±±³Fun‡…o    ³ RunReport³ Autor ³ Joao Mattos           ³ Data ³ 29/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSR160                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RunReport(aOrd,lEnd,WnRel,titulo,Tamanho)

Local aArea       := GetArea()
Local cQuery      := ""
Local cVeicDe     := ""
Local cVeicAte    := ""
Local dDataDe     := Ctod("")
Local dDataAte    := Ctod("")
Local aDados      := {}
Local nQtdeLitros := 0
Local nValColetad := 0
Local nTotCapaci  := 0
Local nTotQtLitr  := 0
Local nTotSdFisi  := 0
Local nTotValCol  := 0
Local nRegistros  := 0
Local aRr         := {}

Private cNewDtDe
Private cNewDtAte

Pergunte(cPerg,.f.)
cMotDe   := Mv_Par01
cMotAte  := Mv_Par02
dDataDe  := Mv_Par03
dDataAte := Mv_Par04

//@ 00,000 pSay &cCompac


nVolMot := 0
nValMot := 0
nVolTot := 0
nValTot := 0
cMotor  := "XX"

cQuery := " SELECT * " + cEol
cQuery += " FROM " + RetSqlName("ZW1") + " ZW1 " + cEol
cQuery += " WHERE ZW1_FILIAL = '" + xFilial("ZW1") + "' "  + cEol
cQuery += "   AND ZW1_CODMOT BETWEEN ('" + cMotDe + "') AND ('" + cMotAte + "')
cQuery += "   AND ZW1_DATA   BETWEEN ('" + DtoS(dDataDe) + "') AND ('" + DtoS(dDataAte) + "')
If Mv_Par05 == 2
	cQuery += "   AND ZW1_STATUS = 'A' "  + cEol
ELSEIF  	Mv_Par05 == 3
	cQuery += "   AND ZW1_STATUS = 'I' "  + cEol
ENDIF
cQuery += "   AND D_E_L_E_T_ = ' ' "  + cEol
cQuery += " ORDER BY ZW1_DATA ASC, ZW1_CODMOT " + cEol

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa query                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery( cQuery )
MEMOWRIT("D:\SQL\IPSW260.SQL", cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRABA")
Count to nRegistros
SetRegua( nRegistros )
DbGoTop()
While !Eof()

	IncRegua()
	
	If Prow() > 55 .Or. m_pag == 1
		Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )
	EndIf

	
	IF cMotor <> TRABA->ZW1_CODMOT .And. nVolMot > 0 
		//total
		@ Prow()+1,000 PSAY cTraco
		@ Prow()+1,000 PSAY "Total Motorista ------->"
		@ Prow()  ,045 PSAY nVolMot    Picture "@E 999,999,999" 		// Total Capacidade
		@ Prow()  ,068 PSAY nValMot    Picture "@E 999,999,999.99" 		// Total Volume Coletado
		@ Prow()+1,000 PSAY ""

		nVolMot := 0 
		nValMot := 0
	EndIf 

	@ Prow()+1,000 PSAY posicione("SA2",1,xfilial("SA2") + TRABA->ZW1_CODMOT, "A2_NREDUZ")
	@ Prow()  ,023 PSAY dtoc(StoD( TRABA->ZW1_DATA )) 
	@ Prow()  ,035 PSAY TRABA->ZW1_CERTIF  		    			// Certif
	@ Prow()  ,046 PSAY TRABA->ZW1_VOLUME  Picture "@E 99,999,999" 						// Volume Coletado
	@ Prow()  ,058 PSAY Round(TRABA->ZW1_VALOR/TRABA->ZW1_VOLUME,2)   Picture "@E 999,999.99" 	// vlr unit
	@ Prow()  ,068 PSAY TRABA->ZW1_VALOR   Picture "@E 999,999,999.99" 					// Valor Coletado

	@ Prow()  ,084 PSAY TRABA->ZW1_STATUS  		    			// Certif

	If Len(TRABA->ZW1_CNPJ) > 11 
		@ Prow()  ,087 PSAY TRABA->ZW1_CNPJ   Picture "@R 99.999.999/9999-99" 					// Valor Coletado
	else 
		@ Prow()  ,087 PSAY TRABA->ZW1_CNPJ   Picture "@E 999.999.999-99" 					// Valor Coletado
	END	

	@ Prow() ,107 PSAY posicione("SA2",3,xfilial("SA2") + TRABA->ZW1_CNPJ , "A2_NREDUZ")

	nVolMot += TRABA->ZW1_VOLUME
	nValMot += TRABA->ZW1_VALOR
	nVolTot += TRABA->ZW1_VOLUME
	nValTot += TRABA->ZW1_VALOR
	cMotor  := TRABA->ZW1_CODMOT 
	
	DbSelectArea("TRABA")
	DbSkip()
EndDo
DbSelectArea("TRABA")
DbCloseArea()

If nValMot  > 0

	@ Prow()+1,000 PSAY cTraco
	@ Prow()+1,000 PSAY "Total Motorista ------->"
	@ Prow()  ,045 PSAY nVolMot    Picture "@E 999,999,999" 		// Total Capacidade
	@ Prow()  ,068 PSAY nValMot    Picture "@E 999,999,999.99" 		// Total Volume Coletado
	@ Prow()+1,000 PSAY ""

EndIf

If nValTot  > 0

	@ Prow()+1,000 PSAY cTraco

	@ Prow()+1,000 PSAY "Total Geral ----------->"
	@ Prow()  ,045 PSAY nVolTot  Picture "@E 999,999,999" 		// Total Capacidade
	@ Prow()  ,068 PSAY nValTot  Picture "@E 999,999,999.99" 	// Total Valor Coletado

	
EndIf


Set Device to Screen

If aReturn[5]==1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

RestArea ( aArea )

Return Nil
