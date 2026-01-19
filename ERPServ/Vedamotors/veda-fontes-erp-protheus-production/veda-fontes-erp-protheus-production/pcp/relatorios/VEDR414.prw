#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VEDR410   ºAutor ³Thagor Perfoll Meurerº Data ³  08/10/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VEDR414()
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
±±ºPrograma  ³VEDR414   ºAutor  ³Microsiga           º Data ³  09/22/15   º±±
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
Local cPerg	    := "VEDR414"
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
oReport := TReport():New("VEDR414","VEDR414",cPerg, {|oReport| ReportPrint(oReport)},"Lucratividade"+" "+"Vedamotors")  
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

oSection := TRSection():New(oReport,"Lucratividade",{"SD2","SB1","SF2","SA1","CT1"}) 
oSection:SetHeaderPage()
oSection:SetTotalInLine(.F.) 



TRCell():New(oSection,"D2_COD","SD2")
TRCell():New(oSection,"B1_DESC","SB1")
TRCell():New(oSection,"D2_UM","SD2")
TRCell():New(oSection,"D2_GRUPO","SD2")
TRCell():New(oSection,"D2_QUANT","SD2")
TRCell():New(oSection,"D2_TOTAL","SD2")
TRCell():New(oSection,"D2_VALFRE","SD2")  
TRCell():New(oSection,"T_DESPESA","SD2")      
//TRCell():New(oSection,"CUSTO_STD","SD2")
TRCELL():NEW(oSection, "CUSTO_STD", , "Custo Std"				,cPict						, nTamanho				)
TRCell():New(oSection,"Lucro_R","SD2") 
TRCell():New(oSection,"Lucro_P","SD2")
//TRCell():New(oSection,"LUCRO_%","SD2")                                   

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
Local cAliasQRY := "SD2"
Local lQuery    := .F.
Local lFirst    := .T.
Local cCondicao := ""

dbSelectArea("SD2")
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
	
	SELECT CONVERT(DATE, D2_EMISSAO, 103) AS D2_EMISSAO, D2_UM, B1_GRUPO, RTRIM(D2_COD) D2_COD, B1_DESC,D2_QUANT,
           D2_TOTAL, D2_VALFRE,D2_VALIMP5,D2_VALIMP6,D2_VALICM, D2_UM, F2_CLIENTE, A1_NOME, D2_LOJA,
           (B1_CUSTD*D2_QUANT) 'CUSTO_STD',
           D2_CUSTO1 'CUSTO_MEDIO',
           D2_COMIS1,
           ((D2_TOTAL/100)*D2_COMIS1) AS 'COMISSAO_ITEM',
 
   CASE WHEN A1_EST = 'EX'
             THEN (((D2_VALFRE+D2_TOTAL)/100) * 20.45)
  	         ELSE (((D2_VALFRE+D2_TOTAL)/100) * 18.45)
            END AS 'OUTRAS_DESPESAS',
          A1_EST,

   ROUND((D2_VALIMP5+D2_VALIMP6+ D2_VALICM)+((D2_TOTAL/100)*D2_COMIS1)+ CASE WHEN A1_EST = 'EX'
             THEN (((D2_VALFRE+D2_TOTAL)/100)* 20.45)
             ELSE (((D2_VALFRE+D2_TOTAL)/100)* 18.45) 
            END,2) AS 'T_DESPESA',
   
   RTRIM(D2_TOTAL+D2_VALFRE)-(D2_VALIMP6+D2_VALIMP5+D2_VALICM)-(CASE WHEN A1_EST = 'EX'
             THEN (((D2_VALFRE+D2_TOTAL)/100)* 20.45)
             ELSE (((D2_VALFRE+D2_TOTAL)/100)* 18.45)
            END) -((D2_TOTAL/100)*D2_COMIS1)-((D2_QUANT *B1_CUSTD)) AS 'Lucro_R',
 
   ROUND(((D2_TOTAL+D2_VALFRE)-(D2_VALIMP6+D2_VALIMP5+D2_VALICM)-(CASE WHEN A1_EST = 'EX'
             THEN (((D2_VALFRE+D2_TOTAL)/100)* 20.45)
             ELSE (((D2_VALFRE+D2_TOTAL)/100)* 18.45)
            END)-((D2_TOTAL/100)*D2_COMIS1)-(D2_QUANT *B1_CUSTD))/(D2_TOTAL+D2_VALFRE),4)*100 AS 'Lucro_P',
 
        D2_PEDIDO,D2_DOC,CT1_DESC01
FROM  %table:SD2% SD2, %table:SF2% SF2, %table:SB1% SB1, %table:SA1% SA1, %table:CT1% CT1 

WHERE	D2_COD = B1_COD 
	AND D2_FILIAL =  %xFilial:SD2% /// Correção Fabricio 21/11/2017
	AND F2_DOC = D2_DOC 
	AND F2_SERIE = D2_SERIE 
	AND F2_FILIAL = D2_FILIAL 
	AND D2_CLIENTE = F2_CLIENT 
	AND D2_LOJA = F2_LOJA
	AND A1_COD = F2_CLIENT 
	AND A1_LOJA = F2_LOJA 
	AND A1_CTAREC = CT1_CONTA
	AND SD2.D_E_L_E_T_ = ''
	AND	SF2.D_E_L_E_T_ = '' 
	AND	SB1.D_E_L_E_T_ = ''
	AND	SA1.D_E_L_E_T_ = ''
	AND	CT1.D_E_L_E_T_ = ''
	AND	B1_FILIAL =  %xFilial:SB1%
 	AND F2_EMISSAO  >= %Exp:mv_par01% 
 	AND F2_EMISSAO  <= %Exp:mv_par02%
	AND CT1_DESC01  >= %Exp:mv_par03% 
    AND F2_CLIENT  >= %Exp:mv_par04% 
 	AND F2_CLIENT  <= %Exp:mv_par05%                   
	AND F2_TIPO = 'N'
	AND	F2_DUPL <> ''
	AND B1_CUSTD >0
	
	      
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
Local cPerg := "VEDR414"

aTam := TamSX3("D2_COD")

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"01",OemToAnsi("Data Emissao de?")      ,"","","mv_ch1" ,aTam[3],aTam[1],aTam[2],0,"G","","SWN","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Final " )
PutSX1(cPerg,"02",OemToAnsi("Data Emissao ate?")      ,"","","mv_ch2" ,aTam[3],aTam[1],aTam[2],0,"G","","SEN","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"03",OemToAnsi("Mercado")      ,"","","mv_ch3" ,aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Final " )
PutSX1(cPerg,"04",OemToAnsi("Cliente de?")      ,"","","mv_ch4" ,aTam[3],aTam[1],aTam[2],0,"G","","SA2","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})  

aHelpPor := {}
Aadd( aHelpPor, "Informe o numero do processo Inicial " )
PutSX1(cPerg,"05",OemToAnsi("Cliente até")      ,"","","mv_ch5" ,aTam[3],aTam[1],aTam[2],0,"G","","SD1","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,{},{})

//aHelpPor := {}
//Aadd( aHelpPor, "Informe o numero do processo Final " )
//PutSX1(cPerg,"06",OemToAnsi("Processo ate")      ,"","","mv_ch6" ,aTam[3],aTam[1],aTam[2],0,"G","","SD1","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,{},{})


Return