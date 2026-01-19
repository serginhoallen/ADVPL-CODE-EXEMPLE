#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR410   ºAutor ³Thagor Perfoll Meurerº Data ³  24/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VEDR413()
***********************

Local oReport

AjusteSX1()

oReport := ReportDef()
oReport:PrintDialog()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR411   ºAutor  ³Microsiga           º Data ³  09/22/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()

Local oBreak         
Local oCell         
Local cPerg	    := "VEDR413"
Local oReport
Local lVersao	:= (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() >= "R6" .Or. VAL(GetVersao(.F.))  > 11) 
Local oSection 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("VEDR413","VEDR413",cPerg, {|oReport| ReportPrint(oReport)},"importaçã custos"+" "+"teste")  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01              Invoice de                             ³
//³ mv_par02              Invoice Ate                            ³  
//³ mv_par03              Fornededor de                          ³
//³ mv_par04              Fornecedor Ate                         ³    
//³ mv_par03              Data Emissao de                        ³
//³ mv_par04              Data Emissao Ate                       ³                       
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

oSection := TRSection():New(oReport,"CUSTOS IMPORTAÇÃO",{"SWN","SB1","SD1","SA1"}) 
oSection:SetHeaderPage()
oSection:SetTotalInLine(.F.) 



TRCell():New(oSection,"WN_TEC","SWN")
TRCell():New(oSection,"W9_MOE_FOB","SW9")
TRCell():New(oSection,"WN_QUANT","SWN")
TRCell():New(oSection,"D1_TOTAL","SD1")
TRCell():New(oSection,"VALOR_REAL","SD1")  
TRCell():New(oSection,"WN_VALIPI","SWN")      
TRCell():New(oSection,"WN_VLRPIS","SWN")
TRCell():New(oSection,"WN_VLRCOF","SWN") 
TRCell():New(oSection,"TOTAL","SD1")
TRCell():New(oSection,"TOTAL_P","SWN")
TRCell():New(oSection,"A2_COD","SA2")
TRCell():New(oSection,"A2_NOME","SA2")

                                    

//oBreak 		:=TRBreak():New(oSection,oSection:Cell("D1_VALOR"),"TOTAL DO PRODUTO",.F.) //"TOTAL DO PRODUTO"
//oFunction	:=TRFunction():New(oSection:Cell("D1_VALOR"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
//oFunction1	:=TRFunction():New(oSection:Cell("WN_QUANT"),/* cID */,"SUM",oBreak1,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)
////oBreak:SetPageBreak(.T.)
///oSection:SetPageBreak(.T.)

Return(oReport)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³ Ricardo Berti 		³ Data ³25.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

Local oSection  := oReport:Section(1)
Local cAliasQRY := "SWN"
Local lQuery    := .F.
Local lFirst    := .T.
Local cCondicao := ""

dbSelectArea("SWN")
dbSetOrder(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	
	
	lQuery  := .T.
	cAliasQRY := GetNextAlias()

		BeginSql Alias cAliasQRY 
	   
	SELECT 
	      WN_TEC,
          SUM(WN_QUANT)AS WN_QUANT,
          SUM(D1_TOTAL) AS D1_TOTAL, 
          SUM(ROUND ((WN_QUANT*W8_PRECO)*W9_TX_FOB,2)) AS VALOR_REAL,
          SUM(WN_VALIPI) AS WN_VALIPI,
          SUM(WN_VLRPIS) AS WN_VLRPIS,
          SUM(WN_VLRCOF) AS WN_VLRCOF,
          SUM(D1_TOTAL+WN_VLRPIS+WN_VLRCOF) AS TOTAL,
          ROUND(SUM(D1_TOTAL+WN_VLRPIS+WN_VLRCOF)/SUM((WN_QUANT*W8_PRECO)*W9_TX_FOB),4) AS TOTAL_P,
          A2_NOME,W9_MOE_FOB,A2_COD

    FROM   %table:SWN% SWN, %table:SD1% SD1,%table:SB1% SB1, %table:SA2% SA2, %table:SW9% SW9, %table:SW8% SW8 
    
//    WHERE B1_FILIAL = %xFilial:SB1% AND
//          D1_FILIAL = %xFilial:SD1% AND
//          WN_DOC = D1_DOC AND
//          WN_SERIE = D1_SERIE AND
//          WN_FORNECE = D1_FORNECE AND 
//          WN_LOJA = D1_LOJA AND 
//          WN_PRODUTO = D1_COD AND 
//          WN_QUANT = D1_QUANT AND
//          WN_VALOR = D1_TOTAL AND
//          A2_COD = D1_FORNECE AND 
//          A2_LOJA = D1_LOJA AND
//          B1_COD = D1_COD AND
//          WN_INVOICE  >= %Exp:mv_par01% AND 
//	      WN_INVOICE  <= %Exp:mv_par02% AND
//	      A2_COD  >= %Exp:mv_par03% AND 
//	      A2_COD  <= %Exp:mv_par04% AND
//	      D1_EMISSAO  >= %Exp:mv_par05% AND 
//	      D1_EMISSAO  <= %Exp:mv_par06% AND
//	      SB1.%NotDel% AND
//	      SD1.%NotDel% AND
//	      SWN.%NotDel% AND
//	      SA2.%NotDel% AND
//	      SW8.%NotDel% AND
//	      SW9.%NotDel% AND
//	      W9_HAWB = WN_HAWB AND
//          W9_FORN = WN_FORNECE AND 
//          W9_FORLOJ = WN_LOJA AND
//          W8_HAWB = WN_HAWB AND
//          W8_FORN = WN_FORNECE AND
//          W8_FORLOJ = WN_LOJA AND
//          W8_COD_I = WN_PRODUTO AND
//          W8_TEC = WN_TEC AND
//          W8_PO_NUM = WN_PO_EIC


    WHERE B1_FILIAL =  %xFilial:SB1% AND
          D1_FILIAL =  %xFilial:SD1% AND
          WN_DOC = D1_DOC AND
          WN_SERIE = D1_SERIE AND
          WN_FORNECE = D1_FORNECE AND 
          WN_LOJA = D1_LOJA AND 
          WN_PRODUTO = D1_COD AND 
          WN_QUANT = D1_QUANT AND
          WN_VALOR = D1_TOTAL AND
          A2_COD = D1_FORNECE AND 
          A2_LOJA = D1_LOJA AND
          B1_COD = D1_COD AND
          WN_INVOICE  >= %Exp:mv_par01% AND 
	      WN_INVOICE <= %Exp:mv_par02% AND 
	      A2_COD  >= %Exp:mv_par03% AND 
	      A2_COD  <= %Exp:mv_par04% AND
	      D1_EMISSAO  >= %Exp:mv_par05% AND 
	      D1_EMISSAO  <= %Exp:mv_par06% AND
	      SB1.%NotDel% AND
	      SD1.%NotDel% AND
	      SWN.%NotDel% AND
	      SA2.%NotDel% AND
	      SW8.%NotDel% AND
	      SW9.%NotDel% AND
	      W9_HAWB = WN_HAWB AND
          W9_FORN = WN_FORNECE AND 
          W9_FORLOJ = WN_LOJA AND
          W8_HAWB = WN_HAWB AND
          W8_FORN = WN_FORNECE AND
          W8_FORLOJ = WN_LOJA AND
          W8_COD_I = WN_PRODUTO AND
          W8_TEC = WN_TEC AND
          W8_PO_NUM = WN_PO_EIC 



      GROUP BY WN_TEC, A2_NOME, W9_MOE_FOB, A2_COD
	      
	  	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                         D                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório '                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection:Print()

(cAliasQRY)->(DbCloseArea())

Return NIL


Static Function AjusteSX1()
***************************
Local cPerg := "VEDR413"

aTam := TamSX3("WN_INVOICE")

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"01",OemToAnsi("Processo de")      ,"","","mv_ch1" ,aTam[3],aTam[1],aTam[2],0,"G","","SWN","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Final " )
PutSX1(cPerg,"02",OemToAnsi("Processo ate")      ,"","","mv_ch2" ,aTam[3],aTam[1],aTam[2],0,"G","","SEN","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"03",OemToAnsi("Processo de")      ,"","","mv_ch3" ,aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Final " )
PutSX1(cPerg,"04",OemToAnsi("Processo ate")      ,"","","mv_ch4" ,aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})  

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"05",OemToAnsi("Processo de")      ,"","","mv_ch5" ,aTam[3],aTam[1],aTam[2],0,"G","","SD1","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Final " )
PutSX1(cPerg,"06",OemToAnsi("Processo ate")      ,"","","mv_ch6" ,aTam[3],aTam[1],aTam[2],0,"G","","SD1","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,{},{})


Return