#Include "PROTHEUS.CH"
#Include "FINR350A.CH"

#Define I_CORRECAO_MONETARIA     1
#Define I_DESCONTO               2
#Define I_JUROS                  3
#Define I_MULTA                  4
#Define I_VALOR_RECEBIDO         5
#Define I_VALOR_PAGO             6
#Define I_RECEB_ANT              7
#Define I_PAGAM_ANT              8
#Define I_MOTBX                  9
#Define I_VEIC                   9
#Define I_RECPAG_REAIS         	10
#Define I_LEI10925              12
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FinR350  ³ Autor ³ Adrianne Furtado      ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao dos Fornecedores 					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR530(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function IPS053()

AjustaSX1()

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()                         
	If !Empty(oReport:uParam)
		Pergunte(oReport:uParam,.F.)
	EndIf
	oReport:PrintDialog()
Else
    Return FinR350R3() // Executa versão anterior do fonte
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Adrianne Furtado      ³ Data ³27.06.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport 
Local oFornecedores
Local oTitsForn
Local oCell    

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
oReport := TReport():New("FINR350",STR0005,"FIN350", {|oReport| ReportPrint(oReport)},STR0001+" "+STR0002) //"Movimento Financeiro Diario"##"Este programa ir  emitir o resumo da Movimenta‡„o"##"Bancaria de um determinado dia."
oReport:SetTotalInLine(.F.)
oReport:SetLandScape()

oFornecedores := TRSection():New(oReport,STR0016,{"SA2"},{OemToAnsi(STR0012),OemToAnsi(STR0013) })   //Por Codigo - Por Nome
TRCell():New(oFornecedores,"A2_COD" 	,"SA2",STR0009	)
TRCell():New(oFornecedores,"A2_NOME"	,"SA2",			)		//Substr(A1_NOME,1,40)
TRCell():New(oFornecedores,"A2_NREDUZ"	,"SA2",			)

oTitsForn := TRSection():New(oFornecedores,STR0017,{"SE2","SED"})	//"Titulos
TRCell():New(oTitsForn,"E2_PREFIXO" 	,"SE2",STR0018,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| E2_PREFIXO+'-'+E2_NUM }) //"Prf Numero"
TRCell():New(oTitsForn,"E2_PARCELA"		,"SE2",STR0019	) 		//"PC"
TRCell():New(oTitsForn,"E2_TIPO"			,"SE2",STR0020	) 		//"Tip"
TRCell():New(oTitsForn,STR0021      	, 	  ,STR0021	,,16) //"Valor Original"
TRCell():New(oTitsForn,STR0022  			,    ,STR0022  ,,08) //"Emissao"
TRCell():New(oTitsForn,"E2_VENCREA"		,"SE2",STR0023	,,08) //"Vencimento"
TRCell():New(oTitsForn,STR0024			,	  ,STR0024	,,08)	//"Baixa"
TRCell():New(oTitsForn,STR0025    		,	  ,STR0025	,,13) //"Lei 10925"
TRCell():New(oTitsForn,STR0026    		,	  ,STR0026  ,,13) //"Descontos"
TRCell():New(oTitsForn,STR0027      	,	  ,STR0027  ,,13)	//"Abatimentos"
TRCell():New(oTitsForn,STR0028			,	  ,STR0028	,,13)	//"Juros"
TRCell():New(oTitsForn,STR0029			,	  ,STR0029 	,,13)	//"Multa"
//TRCell():New(oTitsForn,STR0030      	,	  ,STR0030  ,,13) //"Corr. Monet"
TRCell():New(oTitsForn,STR0031     		,	  ,STR0031  ,,16)	//"Valor Pago"
TRCell():New(oTitsForn,STR0032        	,	  ,STR0032  ,,13)	//"Pagto.Antecip"
TRCell():New(oTitsForn,STR0033      	,	  ,STR0033  ,,16)	//"Saldo Atual"
TRCell():New(oTitsForn,STR0034 			,	  ,STR0034	,,  ) //"Motivo"

oTitsForn:Cell(STR0021):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0025):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0026):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0027):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0028):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0029):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0030):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0031):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0032):SetHeaderAlign("RIGH")
oTitsForn:Cell(STR0033):SetHeaderAlign("RIGH")

If cPaisLoc != "BRA"
	oTitsForn:Cell(STR0025):Hide()
	oTitsForn:Cell(STR0025):SetTitle("")	
EndIf

oTotaisForn := TRSection():New(oTitsForn,STR0038,{"SE2","SED"})	//"Total Fornecedor
TRCell():New(oTotaisForn,"TXTTOTAL"		,    ,STR0010	,,TamSX3("E2_PREFIXO")[1]+TamSX3("E2_NUM")[1]+TamSX3("E2_PARCELA")[1]+TamSX3("E2_TIPO")[1]+4) //
TRCell():New(oTotaisForn,STR0021      	, 	  ,STR0021	,,16) //"Valor Original"
TRCell():New(oTotaisForn,STR0022  		,    ,STR0022  ,,08) //"Emissao"
TRCell():New(oTotaisForn,"E2_VENCREA"	,"SE2",STR0023	,,08) //"Vencimento"
TRCell():New(oTotaisForn,STR0024			,	  ,STR0024	,,08)	//"Baixa"
TRCell():New(oTotaisForn,STR0025    	,	  ,STR0025	,,13) //"Lei 10925"
TRCell():New(oTotaisForn,STR0026    	,	  ,STR0026  ,,13) //"Descontos"
TRCell():New(oTotaisForn,STR0027      	,	  ,STR0027  ,,13)	//"Abatimentos"
TRCell():New(oTotaisForn,STR0028			,	  ,STR0028	,,13)	//"Juros"
TRCell():New(oTotaisForn,STR0029			,	  ,STR0029 	,,13)	//"Multa"
//TRCell():New(oTotaisForn,STR0030      	,	  ,STR0030  ,,13) //"Corr. Monet"
TRCell():New(oTotaisForn,STR0031     	,	  ,STR0031  ,,16)	//"Valor Pago"
TRCell():New(oTotaisForn,STR0032      	,	  ,STR0032  ,,13)	//"Pagto.Antecip"
TRCell():New(oTotaisForn,STR0033      	,	  ,STR0033  ,,16)	//"Saldo Atual"
TRCell():New(oTotaisForn,STR0034 		,	  ,STR0034	,,  )     //"Motivo"      
oTotaisForn:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao  

oTotaisForn:Cell(STR0022):Hide()
oTotaisForn:Cell("E2_VENCREA"):Hide()
oTotaisForn:Cell(STR0024):Hide()

If cPaisLoc != "BRA"
	oTotaisForn:Cell(STR0025):Hide()
EndIf

oTotaisFilial := TRSection():New(oTitsForn,STR0037,{"SE2","SED"})	//"Titulos
TRCell():New(oTotaisFilial,"TXTTOTAL"	,    ,STR0036  	,,25) //"Total por Filial"
TRCell():New(oTotaisFilial,STR0021    	, 	 ,STR0021  	,,16) //"Valor Original"
TRCell():New(oTotaisFilial,STR0022  	,    ,STR0022  	,,08) //"Emissao"
TRCell():New(oTotaisFilial,"E2_VENCREA","SE2",STR0023  ,,08) //"Vencimento"
TRCell():New(oTotaisFilial,STR0024		,	  ,STR0024	,,08)	//"Baixa"
TRCell():New(oTotaisFilial,STR0025    	,	  ,STR0025	,,13) //"Lei 10925"
TRCell():New(oTotaisFilial,STR0026    	,	  ,STR0026  ,,13) //"Descontos"
TRCell():New(oTotaisFilial,STR0027    	,	  ,STR0027  ,,13)	//"Abatimentos"
TRCell():New(oTotaisFilial,STR0028		,	  ,STR0028	,,13)	//"Juros"
TRCell():New(oTotaisFilial,STR0029		,	  ,STR0029 	,,13)	//"Multa"
//TRCell():New(oTotaisFilial,STR0030    	,	  ,STR0030  ,,13) //"Corr. Monet"
TRCell():New(oTotaisFilial,STR0031    	,	  ,STR0031  ,,16)	//"Valor Pago"
TRCell():New(oTotaisFilial,STR0032    	,	  ,STR0032  ,,13)	//"Pagto.Antecip"
TRCell():New(oTotaisFilial,STR0033    	,	  ,STR0033  ,,16)	//"Saldo Atual"
TRCell():New(oTotaisFilial,STR0034 		,	  ,STR0034	,,10)     //"Motivo"      
oTotaisFilial:SetHeaderSection(.F.)	//Nao imprime o cabeçalho da secao  

oTotaisFilial:Cell(STR0022):Hide()
oTotaisFilial:Cell("E2_VENCREA"):Hide()
oTotaisFilial:Cell(STR0024):Hide()

If cPaisLoc != "BRA"
	oTotaisFilial:Cell(STR0025):Hide()
EndIf

If TCSrvType() <> "AS/400"
	#IFNDEF TOP
		TRPosition():New ( oTitsForn, "SA2" , 1 ,{|| xfilial("SA2")+SE2->(E2_FORNECE+E2_LOJA) } , .T. ) 
		TRPosition():New ( oTitsForn, "SED" , 1 ,{|| xfilial("SED")+SE2->(E2_NATUREZ) } , .T. ) 
	#ENDIF
Endif

Return(oReport)       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Adrianne Furtado      ³ Data ³27.06.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)
Local oFornecedores	:= oReport:Section(1)
Local oTitsForn		:= oReport:Section(1):Section(1)
Local oTotaisForn	:= oReport:Section(1):Section(1):Section(1)
Local oTotaisFilial	:= oReport:Section(1):Section(1):Section(1)
Local cAlias
Local cAliasSE2		:= "SE2"       
Local cAliasSA2 	:= "SA2"
Local cCpoEmis 	
Local cFornecedor               
Local cSql1, cSql2	:= ""
Local nDecs, nMoeda            
Local aValor 		:= {}        
Local nTotAbat              
Local cPict           
Local bPosTit		:= { || }		// Posiciona a impressao dos titulos do fornecedor
Local bWhile		:= { || }		// Condicao para impressao dos titulos do fornecedor
#IFNDEF TOP
Local cCondicao := ""
#ENDIF                       
Local cFiltSED		:=	oFornecedores:GetAdvplExp('SED')
Local cFiltSE2		:=	oFornecedores:GetAdvplExp('SE2')
Local cFiltSA2		:=	oFornecedores:GetAdvplExp('SA2')
Local lInitForn	:=	.T.
Local	lPrintForn	:=	.T.
Local cFilDe,cFilAte, cFilDeSA2,cFilAteSA2        
Local oBreak, oBreak2
Local cFiliAnt:= cFiliAtu := ""  
Local cFornAnt:= cFornAtu := ""
Local nTotFil0:= nTotForn0:=0
Local nTotFil1:= nTotForn1:=0
Local nTotFil2:= nTotForn2:=0
Local nTotFil3:= nTotForn3:=0
Local nTotFil4:= nTotForn4:=0
Local nTotFil5:= nTotForn5:=0
Local nTotFil6:= nTotForn6:=0
Local nTotFil7:= nTotForn7:=0
Local nTotFil8:= nTotForn8:=0
Local nTotFil9:= nTotForn9:=0      
Local lProcSQL := .T.
Local nRegAtu := SM0->(RecNo())
Private nRegSM0 := SM0->(Recno())

Pergunte( "FIN350", .F. )

nDecs 	:=Msdecimais(mv_par10)  
nMoeda 	:= mv_par10               

oReport:SetMeter(RecCount())            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores as variaveis ref a filiais                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par19 == 2 .or. xFilial("SE2") == ""
	cFilDe  := xFilial("SE2")
	cFilAte := xFilial("SE2")
Else
	cFilDe := mv_par20	// Todas as filiais
	cFilAte:= mv_par21                    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores as variaveis ref a filiais                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par19 == 2 .or. xFilial("SA2") == ""
	cFilDeSA2  := xFilial("SA2")
	cFilAteSA2 := xFilial("SA2")
Else
	cFilDeSA2 := mv_par20	// Todas as filiais
	cFilAteSA2:= mv_par21                    
Endif

dbSelectArea("SM0")
dbSeek(cEmpAnt+cFilDe,.T.)

oFornecedores:Init()         
oTitsForn:Init()           

TRFunction():New(oTitsForn:Cell(STR0021 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PictParent(PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0021	):nSize,MV_PAR10)),/*[ uFormula ]*/,.F.,.T.)	//"Valor Original" 
If cPaisLoc == "BRA"
	TRFunction():New(oTitsForn:Cell(STR0025 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0025	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.) 	//"Lei 10925"  
EndIf
TRFunction():New(oTitsForn:Cell(STR0026 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0026	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Descontos"     
TRFunction():New(oTitsForn:Cell(STR0027 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0027	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)  //"Abatimentos" 
TRFunction():New(oTitsForn:Cell(STR0028 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0028	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Juros"         
TRFunction():New(oTitsForn:Cell(STR0029 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0029	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Multa"         
//TRFunction():New(oTitsForn:Cell(STR0030 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0030	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Corr. Monet"  
TRFunction():New(oTitsForn:Cell(STR0031 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0031	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Valor Pago"    
TRFunction():New(oTitsForn:Cell(STR0032 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0032	):nSize,MV_PAR10),/*[ uFormula ]*/,.F.,.T.)	//"Pagto.Antecip"  
TRFunction():New(oTitsForn:Cell(STR0033 ),/*[ cID ]*/,"SUM", /*oBreak*/ ,,PictParent(PesqPict("SE2","E2_VALOR",oTitsForn:Cell(STR0033	):nSize,MV_PAR10)),/*[ uFormula ]*/,.F.,.T.)	//"Saldo Atual"         
                                        
While SM0->(!Eof()) .and. SM0->M0_CODIGO == cEmpAnt .and. SM0->M0_CODFIL <= cFilAte
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtragem do relatório                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := SM0->M0_CODFIL

	#IFDEF TOP         

		If lProcSQL
			lProcSQL := .F.
			cAlias := GetNextAlias() 
		EndIf

		bPosTit 	:= { || cFornecedor := (cAliasSA2)->( A2_COD + A2_LOJA ) } 
		bCondTit	:= { || (cAliasSE2)->( E2_FORNECE + E2_LOJA ) == cFornecedor }

		If mv_par19 == 1 .and. !Empty(xFilial("SA2"))
			cSql0 := "A2_FILIAL = '"+ SM0->M0_CODFIL +"' AND "  	
		Else
			cSql0 := "A2_FILIAL = '"+xFilial("SA2")+"' AND "  	
		Endif
		If mv_par19 == 1 .and. !Empty(xFilial("SE2"))
			cSql0 += "E2_FILIAL = '"+ SM0->M0_CODFIL + "' AND"
		Else
			cSql0 += "E2_FILIAL = '"+xFilial("SE2")+"' AND"
		Endif 
		cSql0 := "%"+cSql0+"%"   		
				
		cSql1 := If(mv_par18 == 1,"E2_EMISSAO","E2_EMIS1") + " between '" + DTOS(mv_par05)+ "' AND '" + DTOS(mv_par06) + "' AND E2_TIPO NOT IN "+FormatIn(MVABATIM,"|")+" AND "
		cSql1 := "%"+cSql1+"%"                

		cSql2 := If(mv_par18 == 1,"E2_EMISSAO","E2_EMIS1") + "<= '"+DTOS(dDataBase)+"' AND "
		If mv_par09 == 2
			cSql2 += "E2_TIPO <> '"+MVPROVIS+"' AND "  
		EndIf
		If mv_par12 == 2
			cSql2 += "E2_FATURA IN('"+Space(Len(SE2->E2_FATURA))+"','NOTFAT') AND "        
		Endif
		cSql2 := "%"+cSql2+"%"   
		If oFornecedores:GetOrder() == 1
			cOrder := "A2_FILIAL,E2_FILIAL,A2_COD,A2_NOME,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO"
			SA2->( dbSetOrder( 1 ) )
		Else
			cOrder := "A2_FILIAL,E2_FILIAL,A2_NOME,A2_COD,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO"
			SA2->( dbSetOrder( 2 ) )
		EndIf
		cOrder := "%"+cOrder+"%"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao SQL                            ³	
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MakeSqlExpr(oReport:uParam)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Query do relatório      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFornecedores:BeginQuery()	
	
		BeginSql Alias cAlias
		SELECT  A2_FILIAL,A2_COD,A2_NOME,A2_NREDUZ,A2_LOJA,SE2.*
		FROM %table:SA2% SA2,%table:SE2% SE2   
			LEFT OUTER JOIN %table:SED% SED 
			ON	(	ED_FILIAL 	= 	%xFilial:SED% AND                                  
					ED_CODIGO 	=	E2_NATUREZ AND
					SED.%NotDel% )
		WHERE %exp:cSql0%		
			E2_FORNECE 	= A2_COD 		AND 
			E2_LOJA 	= A2_LOJA		AND
			E2_FORNECE 	between %Exp:mv_par01% AND %Exp:mv_par02% AND    
			E2_LOJA 	between %Exp:mv_par03% AND %Exp:mv_par04% AND    
			%exp:cSql1%		
			E2_VENCREA 	between %Exp:DTOS(mv_par07)% AND %Exp:DTOS(mv_par08)% AND    		
			%exp:cSql2%		
			SE2.%notDel% AND
			SA2.%notDel%		

		ORDER BY %exp:cOrder%

		EndSql 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Metodo EndQuery ( Classe TRSection )                                    ³
		//³Prepara o relatório para executar o Embedded SQL.                       ³
		//³ExpA1 : Array com os parametros do tipo Range                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFornecedores:EndQuery(/*Array com os parametros do tipo Range*/)
    	
		oTitsForn:SetParentQuery()
		oTitsForn:SetParentFilter({|cParam| (cAlias)->(E2_FORNECE+E2_LOJA) == cParam}, { || (cAlias)->(A2_COD+A2_LOJA) })

		cAliasSE2	:= cAlias
		cAliasSA2 	:= cAlias
	
		(cAlias)->( dbGoTop() )
		
	#ELSE

		If mv_par19 == 1 .and. !Empty(xFilial("SE2"))
			bPosTit 	:= { || (cAliasSE2)->( MsSeek( SM0->M0_CODFIL + (cAliasSA2)->( A2_COD + A2_LOJA ) ) ) } 
		Else
			bPosTit 	:= { || (cAliasSE2)->( MsSeek( xFilial((cAliasSE2)) + (cAliasSA2)->( A2_COD + A2_LOJA ) ) ) } 
		Endif

		bCondTit	:= { || (cAliasSE2)->( E2_FORNECE + E2_LOJA ) == (cAliasSA2)->( A2_COD + A2_LOJA ) }
    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Transforma parametros Range em expressao Advpl                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		DbSelectArea("SA2")
		DbSetOrder(1)

		MakeAdvplExpr(oReport:uParam)         
		If mv_par19 == 1 .and. !Empty(xFilial("SA2"))
			cCondicao := 'SA2->A2_FILIAL == "'+ SM0->M0_CODFIL +'" .And. '  	
		Else
			cCondicao := 'SA2->A2_FILIAL == "'+xFilial("SA2")+'" .And. '  	
		Endif
		cCondicao += 'SA2->A2_COD  >= "' + mv_par01 + '" .And. SA2->A2_COD  <= "' + mv_par02 + '" .And. '
		cCondicao += 'SA2->A2_LOJA >= "' + mv_par03 + '" .And. SA2->A2_LOJA <= "' + mv_par04+'"' 
		oFornecedores:SetFilter( cCondicao, Indexkey() )                     

		DbSelectArea("SE2")
		DbSetOrder(6)          
		If mv_par19 == 1 .and. !Empty(xFilial("SE2"))
			cCondicao := 'SE2->E2_FILIAL == "'+ SM0->M0_CODFIL + '"'
		Else
			cCondicao := 'SE2->E2_FILIAL == "'+xFilial("SE2")+'"'
		Endif
		oTitsForn:SetFilter( cCondicao, Indexkey() )	
		
		oTitsForn:SetRelation( {|| xFilial((cAliasSE2))+(cAliasSA2)->(A2_COD+A2_LOJA)},cAliasSE2,6,.T.)
		oTitsForn:SetParentFilter( {|cParam| (cAliasSE2)->(E2_FORNECE+E2_LOJA) == cParam}, { || (cAliasSA2)->(A2_COD+A2_LOJA) } )
    	                           
		oFornecedores:NoUserFilter()
	#ENDIF		
	oFornecedores:SetHeaderSection(.T.)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicio da impressao do fluxo do relatório                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:SetTitle(STR0005 + " - " + GetMv("MV_MOEDA"+Str(nMoeda,1)))
	oFornecedores:SetMeter((cAliasSE2)->(LastRec())) 

	oTitsForn:Cell(STR0021	):SetPicture(Tm(0,oTitsForn:Cell(STR0021	):nSize,nDecs))  	//"Valor original"
	oTitsForn:Cell(STR0025	):SetPicture(Tm(0,oTitsForn:Cell(STR0025	):nSize,nDecs))  	//"Lei 10925"
	oTitsForn:Cell(STR0026	):SetPicture(Tm(0,oTitsForn:Cell(STR0026	):nSize,nDecs)) 	//"Descontos"    
	oTitsForn:Cell(STR0027	):SetPicture(Tm(0,oTitsForn:Cell(STR0027	):nSize,nDecs))  	//"Abatimentos"  
	oTitsForn:Cell(STR0028	):SetPicture(Tm(0,oTitsForn:Cell(STR0028	):nSize,nDecs)) 	//"Juros"   
	oTitsForn:Cell(STR0029	):SetPicture(Tm(0,oTitsForn:Cell(STR0029	):nSize,nDecs)) 	//"Multa"   
//	oTitsForn:Cell(STR0030	):SetPicture(Tm(0,oTitsForn:Cell(STR0030	):nSize,nDecs))  //"Corr. Monet"
	oTitsForn:Cell(STR0031 	):SetPicture(Tm(0,oTitsForn:Cell(STR0031	):nSize,nDecs))  //"Valor Pago"
	oTitsForn:Cell(STR0032	):SetPicture(Tm(0,oTitsForn:Cell(STR0032	):nSize,nDecs))  //"Pagto.Antecip"
	oTitsForn:Cell(STR0033	):SetPicture(Tm(0,oTitsForn:Cell(STR0033	):nSize,nDecs)) 	//"SAldo atual"

	oTotaisForn:Cell(STR0021	):SetPicture(Tm(0,oTitsForn:Cell(STR0021	):nSize,nDecs)) //"Valor original"
	oTotaisForn:Cell(STR0025	):SetPicture(Tm(0,oTitsForn:Cell(STR0025	):nSize,nDecs)) //"Lei 10925"
	oTotaisForn:Cell(STR0026	):SetPicture(Tm(0,oTitsForn:Cell(STR0026	):nSize,nDecs)) //"Descontos"    
	oTotaisForn:Cell(STR0027	):SetPicture(Tm(0,oTitsForn:Cell(STR0027	):nSize,nDecs)) //"Abatimentos"  
	oTotaisForn:Cell(STR0028	):SetPicture(Tm(0,oTitsForn:Cell(STR0028	):nSize,nDecs)) //"Juros"   
	oTotaisForn:Cell(STR0029	):SetPicture(Tm(0,oTitsForn:Cell(STR0029	):nSize,nDecs)) //"Multa"   
//	oTotaisForn:Cell(STR0030	):SetPicture(Tm(0,oTitsForn:Cell(STR0030	):nSize,nDecs)) //"Corr. Monet"
	oTotaisForn:Cell(STR0031 	):SetPicture(Tm(0,oTitsForn:Cell(STR0031	):nSize,nDecs)) //"Valor Pago"
	oTotaisForn:Cell(STR0032	):SetPicture(Tm(0,oTitsForn:Cell(STR0032	):nSize,nDecs)) //"Pagto.Antecip"
	oTotaisForn:Cell(STR0033	):SetPicture(Tm(0,oTitsForn:Cell(STR0033	):nSize,nDecs)) //"SAldo atual"

	oTotaisFilial:Cell(STR0021	):SetPicture(Tm(0,oTitsForn:Cell(STR0021	):nSize,nDecs)) //"Valor original"
	oTotaisFilial:Cell(STR0025	):SetPicture(Tm(0,oTitsForn:Cell(STR0025	):nSize,nDecs)) //"Lei 10925"
	oTotaisFilial:Cell(STR0026	):SetPicture(Tm(0,oTitsForn:Cell(STR0026	):nSize,nDecs)) //"Descontos"    
	oTotaisFilial:Cell(STR0027	):SetPicture(Tm(0,oTitsForn:Cell(STR0027	):nSize,nDecs)) //"Abatimentos"  
	oTotaisFilial:Cell(STR0028	):SetPicture(Tm(0,oTitsForn:Cell(STR0028	):nSize,nDecs)) //"Juros"   
	oTotaisFilial:Cell(STR0029	):SetPicture(Tm(0,oTitsForn:Cell(STR0029	):nSize,nDecs)) //"Multa"   
//	oTotaisFilial:Cell(STR0030	):SetPicture(Tm(0,oTitsForn:Cell(STR0030	):nSize,nDecs)) //"Corr. Monet"
	oTotaisFilial:Cell(STR0031	):SetPicture(Tm(0,oTitsForn:Cell(STR0031	):nSize,nDecs)) //"Valor Pago"
	oTotaisFilial:Cell(STR0032	):SetPicture(Tm(0,oTitsForn:Cell(STR0032	):nSize,nDecs)) //"Pagto.Antecip"
	oTotaisFilial:Cell(STR0033	):SetPicture(Tm(0,oTitsForn:Cell(STR0033	):nSize,nDecs)) //"SAldo atual"

	If mv_par15 == 1
		oFornecedores:Cell("A2_NREDUZ"):Disable()
	Else
		oFornecedores:Cell("A2_NOME"):Disable()
	EndIf

	oFornecedores:SetTotalInLine(.T.)
	oTitsForn:SetTotalInLine(.T.)
	oTitsForn:SetHeaderPage(.T.)
                     
	While !oReport:Cancel() .And. (cAliasSA2)->(!Eof())  
    
		If oReport:Cancel()
			Exit
		EndIf	

		If oFornecedores:Cancel()
			Exit
		EndIf
	
		oFornecedores:IncMeter()
		lFirst := .T.
		oFornecedores:SetTotalText("")
		oFornecedores:SetHeaderSection(.F.)	
		Eval( bPosTit )
	
		While !oReport:Cancel() .And. !(cAliasSE2)->(Eof()) .And. Eval( bCondTit )
 	
			If oReport:Cancel()
				Exit
			EndIf

			#IFNDEF TOP
				If !Fr350Skip(cAlias)
					(cAliasSE2)->(dbSkip())
					Loop
				EndIf                       
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera filtro do usuario - SE2                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cFiltSE2).And. (cAliasSE2)->(!&(cFiltSE2))
					(cAliasSE2)->(DbSkip())
					Loop
				Endif		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera filtro do usuario - SED                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cFiltSED)                       
					SED->(DbSetOrder(1))
					SED->(MsSeek(xFilial()+(cAliasSE2)->E2_NATUREZ)) 
					If SED->(!&(cFiltSED))
						(cAliasSE2)->(DbSkip())
						Loop
					Endif
				Endif		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera filtro do usuario - SA2                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cFiltSA2)                       
					SA2->(DbSetOrder(1))
					SA2->(MsSeek(xFilial()+(cAliasSE2)->E2_FORNECE+(cAliasSE2)->E2_LOJA)) 
					If SA2->(!&(cFiltSA2))
						(cAliasSA2)->(DbSkip())
						Loop
					Endif
				Endif		
			#ELSE	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ O alias SE2 eh utilizado nas funcoes Baixa() e SaldoTit() abaixo, por isso deve estar posicionado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SE2->( dbSetOrder(1) )
				SE2->( MsSeek( xFilial("SE2")+(cAliasSE2)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA ) ) )
			#ENDIF
			If mv_par14 == 1
				nSaldo :=SaldoTit((cAliasSE2)->E2_PREFIXO,(cAliasSE2)->E2_NUM,(cAliasSE2)->E2_PARCELA,(cAliasSE2)->E2_TIPO,;
								   (cAliasSE2)->E2_NATUREZA,"P",(cAliasSE2)->E2_FORNECE,nMoeda,;
						If(mv_par11==1,dDataBase,(cAliasSE2)->E2_VENCREA),,(cAliasSE2)->E2_LOJA,,If(mv_par17 == 1 ,(cAliasSE2)->E2_TXMOEDA,0))
			Else       	
				nSaldo :=xMoeda(((cAliasSE2)->E2_SALDO+(cAliasSE2)->E2_SDACRES-(cAliasSE2)->E2_SDDECRE),(cAliasSE2)->E2_MOEDA,mv_par10,,,;
						If(mv_par17 == 1,(cAliasSE2)->E2_TXMOEDA,0))
			Endif  
    	
			aValor :=Baixas((cAliasSE2)->E2_NATUREZA,(cAliasSE2)->E2_PREFIXO,(cAliasSE2)->E2_NUM,(cAliasSE2)->E2_PARCELA,(cAliasSE2)->E2_TIPO,;
					nMoeda,"P",(cAliasSE2)->E2_FORNECE,dDataBase,(cAliasSE2)->E2_LOJA)
			aValor[I_DESCONTO]+= (cAliasSE2)->E2_SDDECRE    
			aValor[I_JUROS]   += (cAliasSE2)->E2_SDACRES
            aValor[I_VEIC]    += SE2->E2_VEICULO
            
			nTotAbat:=SumAbatPag((cAliasSE2)->E2_PREFIXO,(cAliasSE2)->E2_NUM,(cAliasSE2)->E2_PARCELA,(cAliasSE2)->E2_FORNECE,;
							mv_par10,"V",,(cAliasSE2)->E2_LOJA,If(mv_par18==1,"1","2"),mv_par05,mv_par06)

			If !((cAliasSE2)->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG) .And. !( MV_PAR14 == 2 .And. nSaldo == 0 ) // nao deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
				nSaldo -= nTotAbat
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se foi gerada fatura, colocar Motbx == Faturado				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty((cAliasSE2)->E2_DTFATUR) .and. (cAliasSE2)->E2_DTFATUR <= dDataBase
				aValor[I_MOTBX]      := STR0015  //"Faturado"
				aValor[I_VALOR_PAGO] -= nTotAbat
			    aValor[I_VEIC]       :=se2->e2_veiculo
			Endif
    	
			oTitsForn:Cell(STR0022	):SetBlock({|| If(mv_par18==1, (cAliasSE2)->E2_EMISSAO,(cAliasSE2)->E2_EMIS1)}) //"Emissao"
			oTitsForn:Cell(STR0021 	):SetBlock({||xMoeda((cAliasSE2)->E2_VALOR,(cAliasSE2)->E2_MOEDA,nMoeda,If(mv_par18 == 1,(cAliasSE2)->E2_EMISSAO,(cAliasSE2)->E2_EMIS1))*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1) }) //"Valor Original
			oTitsForn:Cell(STR0024	):SetBlock({||IIf(dDataBase >= (cAliasSE2)->E2_BAIXA,IIF(!Empty((cAliasSE2)->E2_BAIXA),(cAliasSE2)->E2_BAIXA," "),"")})		          //"Baixa"	
			If cPaisLoc == "BRA"
				oTitsForn:Cell(STR0025	):SetBlock({||aValor[I_LEI10925]})  				//"Lei 10925"	
			EndIf
			oTitsForn:Cell(STR0026	):SetBlock({||aValor[I_DESCONTO]})  				//"Descontos"	
			oTitsForn:Cell(STR0027	):SetBlock({||nTotAbat})  							//"Abatimentos"
			oTitsForn:Cell(STR0028	):SetBlock({||aValor[I_JUROS]})  					//"Juros"
			oTitsForn:Cell(STR0029	):SetBlock({||aValor[I_MULTA]})  					//"Multa"	
			//oTitsForn:Cell(STR0030	):SetBlock({||aValor[I_CORRECAO_MONETARIA]})  		//"Corr. Monet"	
			oTitsForn:Cell(STR0031	):SetBlock({||If((cAliasSE2)->E2_TIPO == "PA ",aValor[I_VALOR_PAGO]*(-1),aValor[I_VALOR_PAGO])})  				//"Valor Pago"
			oTitsForn:Cell(STR0032	):SetBlock({||aValor[I_PAGAM_ANT]})  				//"Pagto.Antecip"
			oTitsForn:Cell(STR0033	):SetBlock({||nSaldo*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1)})  //"Saldo Atual"
			oTitsForn:Cell(STR0034	):SetBlock({||aValor[I_MOTBX]})  					//"Motivo"		
   			oTitsForn:Cell(STR0034  ):SetBlock({||aValor[I_VEIC]})  					//"Motivo"		
            			                                         
			nTotForn0+=xMoeda((cAliasSE2)->E2_VALOR,(cAliasSE2)->E2_MOEDA,nMoeda,If(mv_par18 == 1,(cAliasSE2)->E2_EMISSAO,(cAliasSE2)->E2_EMIS1))*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1) 
			nTotForn1+=aValor[I_LEI10925]
			nTotForn2+=aValor[I_DESCONTO]
			nTotForn3+=nTotAbat
			nTotForn4+=aValor[I_JUROS]
			nTotForn5+=aValor[I_MULTA]
			//nTotForn6+=aValor[I_CORRECAO_MONETARIA]
			nTotForn7+=If((cAliasSE2)->E2_TIPO == "PA ",aValor[I_VALOR_PAGO]*(-1),aValor[I_VALOR_PAGO])
			nTotForn8+=aValor[I_PAGAM_ANT]
			nTotForn9+=nSaldo*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1)

			nTotFil0+=xMoeda((cAliasSE2)->E2_VALOR,(cAliasSE2)->E2_MOEDA,nMoeda,If(mv_par18 == 1,(cAliasSE2)->E2_EMISSAO,(cAliasSE2)->E2_EMIS1))*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1) 
			nTotFil1+=aValor[I_LEI10925]
			nTotFil2+=aValor[I_DESCONTO]
			nTotFil3+=nTotAbat
			nTotFil4+=aValor[I_JUROS]
			nTotFil5+=aValor[I_MULTA]
			//nTotFil6+=aValor[I_CORRECAO_MONETARIA]
			nTotFil7+=If((cAliasSE2)->E2_TIPO == "PA ",aValor[I_VALOR_PAGO]*(-1),aValor[I_VALOR_PAGO])
			nTotFil8+=aValor[I_PAGAM_ANT]
			nTotFil9+=nSaldo*if(alltrim((cAliasSE2)->E2_TIPO)$"PA ,"+MV_CPNEG,-1,1)

			If lPrintForn
				oFornecedores:PrintLine()
				lPrintForn	:=	.F.
			Endif	
			oTitsForn:PrintLine()  
			oReport:IncMeter()		
			(cAliasSE2)->(dbSkip())     
			If !Eval( bCondTit )     
				oTotaisForn:Cell("TXTTOTAL"):SetBlock({||STR0010  }) //		
				oTotaisForn:Cell(STR0021   ):SetBlock({||nTotForn0 }) 	//"Valor Original
				If cPaisLoc == "BRA"
					oTotaisForn:Cell(STR0025   ):SetBlock({||nTotForn1 })  	//"Lei 10925"
				EndIf
				oTotaisForn:Cell(STR0026   ):SetBlock({||nTotForn2 })  	//"Descontos"
				oTotaisForn:Cell(STR0027   ):SetBlock({||nTotForn3 })  	//"Abatimentos"
				oTotaisForn:Cell(STR0028   ):SetBlock({||nTotForn4 })  	//"Juros"
				oTotaisForn:Cell(STR0029   ):SetBlock({||nTotForn5 })  	//"Multa"	
//				oTotaisForn:Cell(STR0030   ):SetBlock({||nTotForn6 })  	//"Corr. Monet"	
				oTotaisForn:Cell(STR0031   ):SetBlock({||nTotForn7 })  	//"Valor Pago"
				oTotaisForn:Cell(STR0032   ):SetBlock({||nTotForn8 })  	//"Pagto.Antecip"
				oTotaisForn:Cell(STR0033   ):SetBlock({||nTotForn9 })  	//"Saldo Atual"

				oTotaisForn:Init()      
				oTotaisForn:PrintLine()      			
				oReport:ThinLine()			
				oTotaisForn:Finish()    

				nTotForn0:=	nTotForn1:=	nTotForn2:=	nTotForn3:=	nTotForn4:=	nTotForn5:=	nTotForn6:=	nTotForn7:=	nTotForn8:=	nTotForn9:=0		
				
				lPrintForn	:=	.T.				
			EndIf			
		EndDo                

		//imprime os totais por fornecedor
		#IFNDEF TOP
			(cAliasSA2)->(dbSkip())	
		#ENDIF		
	EndDo
	If mv_par19 == 1 .and. SM0->(Reccount()) > 1 
		oTotaisFilial:Cell("TXTTOTAL"):SetBlock({||STR0036 + AllTrim(SM0->M0_CODFIL) + "-" + AllTrim(SM0->M0_FILIAL) }) //
		oTotaisFilial:Cell(STR0021   ):SetBlock({||nTotFil0 }) 	//"Valor Original
		If cPaisLoc == "BRA"
			oTotaisFilial:Cell(STR0025   ):SetBlock({||nTotFil1 })  	//"Lei 10925"
		EndIf
		oTotaisFilial:Cell(STR0026   ):SetBlock({||nTotFil2 })  	//"Descontos"
		oTotaisFilial:Cell(STR0027   ):SetBlock({||nTotFil3 })  	//"Abatimentos"
		oTotaisFilial:Cell(STR0028   ):SetBlock({||nTotFil4 })  	//"Juros"
		oTotaisFilial:Cell(STR0029   ):SetBlock({||nTotFil5 })  	//"Multa"	
//		oTotaisFilial:Cell(STR0030   ):SetBlock({||nTotFil6 })  	//"Corr. Monet"	
		oTotaisFilial:Cell(STR0031   ):SetBlock({||nTotFil7 })  	//"Valor Pago"
		oTotaisFilial:Cell(STR0032   ):SetBlock({||nTotFil8 })  	//"Pagto.Antecip"
		oTotaisFilial:Cell(STR0033   ):SetBlock({||nTotFil9 })  	//"Saldo Atual"
		oTotaisFilial:Init()      
		oTotaisFilial:PrintLine()      			
		oReport:ThinLine()			
		oTotaisFilial:Finish()    
		nTotFil0:= nTotFil1:= nTotFil2:= nTotFil3:= nTotFil4:= nTotFil5:= nTotFil6:= nTotFil7:= nTotFil8:= nTotFil9:=0		  			    			
	EndIf                     
	lInitForn := .T.

   nRegAtu := SM0->(RECNO())

	If Empty(xFilial("SE2")) // Tratamento para quando for compartilhado processar apenas uma vez. 
		Exit
	Endif	

	SM0->(DbSkip())	
EndDo     

SM0->(dbGoTo(nRegAtu))   // Restauro para imprimir o LOGO da ultima filial utilizada

oTitsForn:Finish() 		  						
oFornecedores:Finish()  

SM0->(dbGoTo(nRegSM0))
cFilAnt := SM0->M0_CODFIL

Return NIL          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR350  ³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao dos Fornecedores                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR350(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function FinR350R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 :=OemToAnsi(STR0001)  //"Este programa ir  emitir a posi‡„o dos fornecedores"
Local cDesc2 :=OemToAnsi(STR0002)  //"referente a data base do sistema."
Local cDesc3 :=""
Local cString:="SE2"
Local nMoeda

Private aLinha :={}
Private aReturn:={OemToAnsi(STR0003),1,OemToAnsi(STR0004),1,2,1,"",1}  //"Zebrado"###"Administracao"
Private cPerg  := PADR("FIN350",10)
Private cabec1,cabec2,nLastKey:=0,titulo,wnrel,tamanho:="G"
Private nomeprog :="FINR350"
Private aOrd :={OemToAnsi(STR0012),OemToAnsi(STR0013) }  //"Por Codigo"###"Por Nome"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo:= OemToAnsi(STR0005)  //"Posicao dos Fornecedores "

cabec1:= OemToAnsi(STR0006)  //"Prf Numero       PC Tip Valor Original Emissao   Vencto   Baixa                          P  A  G  A  M  E  N  T  O  S                                                                                     "

If cPaisLoc == "BRA"
	cabec2:= OemToAnsi(STR0007)	//"                                                                           Lei 10925    Descontos   Abatimentos         Juros         Multa   Valor Pago  Pagto.Antecip.        Saldo Atual  Motivo"
Else
	cabec2:= OemToAnsi(STR0039)	//"                                                                                        Descontos   Abatimentos         Juros         Multa   Valor Pago  Pagto.Antecip.        Saldo Atual  Motivo"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("FIN350",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                     ³
//³ mv_par01    // Do Fornecedor                     		 ³
//³ mv_par02    // Ate o Fornecedor                  		 ³
//³ mv_par03    // Da Loja                           		 ³
//³ mv_par04    // Ate a Loja                        		 ³
//³ mv_par05    // Da Emissao                        		 ³
//³ mv_par06    // Ate a Emissao                     		 ³
//³ mv_par07    // Do Vencimento                     		 ³
//³ mv_par08    // Ate o Vencimento                  		 ³
//³ mv_par09    // Imprime os t¡tulos provis¢rios    		 ³
//³ mv_par10    // Qual a moeda                      		 ³
//³ mv_par11    // Reajusta pela DataBase ou Vencto  		 ³
//³ mv_par12    // Considera Faturados               		 ³
//³ mv_par13    // Imprime Outras Moedas             		 ³
//³ mv_par14    // Considera Data Base               		 ³
//³ mv_par15    // Imprime Nome?(Raz.Social/N.Reduz.)		 ³
//³ mv_par16    // Imprime PA? Sim ou Não            		 ³
//³ mv_par17    // Conv. val. pela Data de? Hoje ou Mov 	 ³  
//| mv_par18	// Considera Data de Emissao:"Do Documento" ou "Do Sistema" 
//³ mv_par19	// Consid Filiais  ?  						 ³
//³ mv_par20	// da filial								 ³
//³ mv_par21	// a flial 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="FINR350"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nMoeda := mv_par10
Titulo += " - " + GetMv("MV_MOEDA"+Str(nMoeda,1))

RptStatus({|lEnd| Fa350Imp(@lEnd,wnRel,cString)},Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA350Imp ³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posicao dos Fornecedores                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA350Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³          ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³          ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA350Imp(lEnd,wnRel,cString)

Local CbTxt,cbCont
Local nOrdem,nTotAbat:=0
Local nTit1:=0,nTit2:=0,nTit3:=0,nTit4:=0,nTit5:=0,nTit6:=0,nTit7:=0,nTit8:=0,nTit9:=0,nTit10:=0
Local nTot1:=0,nTot2:=0,nTot3:=0,nTot4:=0,nTot5:=0,nTot6:=0,nTot7:=0,nTot8:=0,nTot9:=0,nTot10:=0
Local lContinua:=.T.,cForAnt:=Space(6),nSaldo:=0
Local aValor	:={0,0,0,0,0,0}
Local nMoeda	:=0
Local dDataMoeda
Local cCond1,cCond2,cChave,cIndex
#IFDEF TOP
	Local cOrder
	Local aStru := SE2->(dbStruct()), ni
#ENDIF	
Local cFilterUser := aReturn[7]
Local ndecs		:=Msdecimais(mv_par10)
Local cAliasSA2 := "SA2"
Local lImpPAPag	:= IiF(MV_PAR16=2, .T. ,.F.)  //Imprime PA Gerada pela Ordem de Pago.
Local nConv		:= mv_par17    
Local cCpoEmis 	:= If(mv_par18 == 1,"E2_EMISSAO","E2_EMIS1")    
Local nTotFil1:=0
Local nTotFil2:=0
Local nTotFil3:=0
Local nTotFil4:=0
Local nTotFil5:=0
Local nTotFil6:=0
Local nTotFil7:=0
Local nTotFil8:=0
Local nTotFil9:=0
Local nTotFil10:=0
Local nRegAtu   := SM0->(Recno())
Private nRegSM0 := SM0->(Recno())
PRIVATE cFilDe,cFilAte

dDataMoeda:=dDataBase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt :=Space(10)
cbcont:=00
li    :=80
m_pag :=01
nOrdem := aReturn[8]

nMoeda := mv_par10

SomaAbat("","","","P")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores as variaveis ref a filiais                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par19 == 2
	cFilDe  := cFilAnt
	cFilAte := cFilAnt
ELSE
	cFilDe := mv_par20	// Todas as filiais
	cFilAte:= mv_par21
Endif

dbSelectArea("SM0")
dbSeek(cEmpAnt+cFilDe,.T.)

While SM0->(!Eof()) .and. SM0->M0_CODIGO == cEmpAnt .and. SM0->M0_CODFIL <= cFilAte  

	dbSelectArea("SE2")
	cFilAnt := SM0->M0_CODFIL

	dbSelectArea("SE2")
	If nOrdem == 1
		dbSetOrder(6)
		cChave := IndexKey()
		dbSeek (cFilial+mv_par01+mv_par03,.t.)
		cCond1 :='SE2->E2_FORNECE+SE2->E2_LOJA <= mv_par02+mv_par04 .and. SE2->E2_FILIAL == xFilial("SE2")'
		cCond2 := "SE2->E2_FORNECE+SE2->E2_LOJA"
		#IFDEF TOP
			cOrder := SqlOrder(cChave)
		#ENDIF
	Else
		cChave  := "E2_FILIAL+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO"
		#IFDEF TOP
			If TCSrvType() == "AS/400"
				cIndex	:= CriaTrab(nil,.f.)
				dbSelectArea("SE2")
				IndRegua("SE2",cIndex,cChave,,FR350FIL(),OemToAnsi(STR0014))  //"Selecionando Registros..."
				nIndex	:= RetIndex("SE2")
				dbSetOrder(nIndex+1)
			Else
				cOrder := SqlOrder(cChave)
			EndIf
		#ELSE
			cIndex	:= CriaTrab(nil,.f.)
			dbSelectArea("SE2")
			IndRegua("SE2",cIndex,cChave,,FR350FIL(),OemToAnsi(STR0014))  //"Selecionando Registros..."
			nIndex	:= RetIndex("SE2")
			dbSetIndex(cIndex+OrdBagExt())
			dbSetOrder(nIndex+1)
		#ENDIF
		cCond1 := ".T."
		cCond2 := "SE2->E2_FORNECE+SE2->E2_LOJA"
		SE2->( dbGoTop() )
	EndIf
	SetRegua(RecCount())

	#IFDEF TOP
		If TcSrvType() != "AS/400"
			dbSelectArea("SE2")
			aStru := dbStruct()
			
			cQuery := "SELECT SE2.*,SA2.A2_COD,SA2.A2_NOME,SA2.A2_NREDUZ "
			cQuery += " FROM " + RetSqlName("SE2") +" SE2, "+ RetSqlName("SA2") +" SA2 "
			cQuery += " WHERE SE2.E2_FILIAL = '" + xFilial("SE2") + "'"
			cQuery += " AND SA2.A2_FILIAL = '" + xFilial("SA2") + "'"
			cQuery += " AND SE2.E2_FORNECE = SA2.A2_COD "
			cQuery += " AND SE2.E2_LOJA = SA2.A2_LOJA "
			cQuery += " AND SE2.E2_FORNECE between '" + mv_par01        + "' AND '" + mv_par02       + "'"
			cQuery += " AND SE2.E2_LOJA    between '" + mv_par03        + "' AND '" + mv_par04       + "'"
			cQuery += " AND SE2."+cCpoEmis+"  between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
			cQuery += " AND SE2.E2_VENCREA between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
			cQuery += " AND SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM,"|")
			cQuery += " AND SE2."+cCpoEmis+"  <=  '"     + DTOS(dDataBase) + "'"
			If mv_par09 == 2
				cQuery += " AND SE2.E2_TIPO <> '"+MVPROVIS+"'"
			EndIf
			If mv_par12 == 2
				cQuery += " AND SE2.E2_FATURA IN('"+Space(Len(E2_FATURA))+"','NOTFAT')"
			Endif
			cQuery += " AND SE2.D_E_L_E_T_ <> '*' "
			cQuery += " AND SA2.D_E_L_E_T_ <> '*' "
			cQuery += " ORDER BY " + cOrder

			cQuery := ChangeQuery(cQuery)
    	
			dbSelectArea("SE2")	
			dbCloseArea()

			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE2', .T., .T.)

			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C' .and. FieldPos(aStru[ni,1]) > 0
					TCSetField('SE2', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next

			cAliasSA2 := "SE2"

		EndIf
	#ENDIF

	While !Eof() .And. lContinua .And. &cCond1

		dbSelectArea("SE2")

		IF lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0008)  //"CANCELADO PELO OPERADOR"
			Exit
		EndIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cFilterUser).and.!(&cFilterUser)
			dbSelectArea("SE2")
			dbSkip()
			Loop
		Endif

		nCont:=1
		nTit1:=nTit2:=nTit3:=nTit4:=nTit5:=nTit6:=nTit7:=nTit8:=nTit9:=nTit10:=0
		cForAnt:= &cCond2

		While &cCond2 == cForAnt .And. lContinua .And. &cCond1 .And. !Eof()
			IF (ALLTRIM(SE2->E2_TIPO)$MV_CPNEG+","+MVPAGANT .Or. SUBSTR(SE2->E2_TIPO,3,1)=="-").and. Iif(cPaisLoc<> "BRA","FINA085" $ Upper( AllTrim( SE2->E2_ORIGEM)),.T.);
				.And. lImpPAPag // Nao imprime o PA qdo ele for gerado pela Ordem de Pago
				dbSelectArea("SE2")
				dbSkip()
				Loop
			Else
				IF lEnd
					@PROW()+1,001 PSAY OemToAnsi(STR0008)  //"CANCELADO PELO OPERADOR"
					lContinua := .F.
					Exit
				EndIF

				IncRegua()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera filtro do usuario                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cFilterUser).and.!(&cFilterUser)
					dbSelectArea("SE2")
					dbSkip()
					Loop
				Endif
    	
				If !Fr350Skip()
					dbSelectArea("SE2")
					dbSkip()
					Loop
				EndIf

				#IFDEF TOP
					If TcSrvType() == "AS/400"	
						dbSelectArea(cAliasSA2)
						dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
					Endif
				#ELSE
					dbSelectArea(cAliasSA2)
					dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
				#ENDIF

				IF li > 58     
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
				EndIF

				If nCont = 1
					@li,0 PSAY OemToAnsi(STR0009)+(cAliasSA2)->A2_COD+" "+IIF(mv_par15 == 1,(cAliasSA2)->A2_NOME,(cAliasSA2)->A2_NREDUZ)  //"FORNECEDOR : "
					li+=2
					nCont++
				Endif

				dbSelectArea("SE2")

				IF mv_par11 == 1
					dDataMoeda	:=	dDataBase
				Else
					dDataMoeda	:=	SE1->E1_VENCREA
				Endif

				aValor:=Baixas( SE2->E2_NATUREZA,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,nMoeda,"P",SE2->E2_FORNECE,dDataBase,SE2->E2_LOJA)

				If mv_par14 == 1
					nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",E2_FORNECE,nMoeda,dDataMoeda,,SE2->E2_LOJA,,If(nConv == 1 ,SE2->E2_TXMOEDA,0))
				Else
					nSaldo := xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par10,,,If(nConv == 1,SE2->E2_TXMOEDA,0))
				Endif
            
				nTotAbat:=SumAbatPag(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_FORNECE,mv_par10,"V",,SE2->E2_LOJA,If(mv_par18==1,"1","2"),;
											mv_par05,mv_par06)
				
				aValor[I_JUROS] += SE2->E2_SDACRES
				aValor[I_DESCONTO] += SE2->E2_SDDECRE
            	
				If ! (SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG) .And. ;
						! ( MV_PAR14 == 2 .And. nSaldo == 0 ) // nao deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
					nSaldo -= nTotAbat
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se foi gerada fatura, colocar Motbx == Faturado				  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SE2->E2_DTFATUR) .and. SE2->E2_DTFATUR <= dDataBase
					aValor[I_MOTBX] := STR0015  //"Faturado"
					aValor[I_VALOR_PAGO] -= nTotAbat
					aValor[I_VEIC ] := SE2->E2_VEICULO
				Endif

				@li,00 PSAY SE2->E2_PREFIXO+"-"+SE2->E2_NUM
				@li,17 PSAY SE2->E2_PARCELA
				@li,20 PSAY SE2->E2_TIPO
            	
				@li,24 PSAY SayValor(Moeda(SE2->E2_VALOR,nMoeda,"P",If(mv_par18 == 1,SE2->E2_EMISSAO,SE2->E2_EMIS1)  ),15,;
					alltrim(SE2->E2_TIPO)$"PA ,"+MV_CPNEG,nDecs)
        	
				@li,41 PSAY If(mv_par18 == 1,SE2->E2_EMISSAO,SE2->E2_EMIS1)
				@li,52 PSAY SE2->E2_VENCREA
        	
				IF dDataBase >= SE2->E2_BAIXA
					@li,63 PSAY IIF(!Empty(SE2->E2_BAIXA),SE2->E2_BAIXA," ")
				End
       
				If cPaisLoc == "BRA"
					@li, 73 PSAY aValor[I_LEI10925]           Picture PesqPict("SE2","E2_VALOR",11,MV_PAR10)
				EndIf
				@li, 84 PSAY aValor[I_DESCONTO]           Picture PesqPict("SE2","E2_VALOR",13,MV_PAR10)
				@li, 98 PSAY nTotAbat                     Picture PesqPict("SE2","E2_VALOR",13,MV_PAR10)
				@li,112 PSAY aValor[I_JUROS]    	      Picture PesqPict("SE2","E2_JUROS",13,MV_PAR10)
				@li,126 PSAY aValor[I_MULTA]              Picture PesqPict("SE2","E2_MULTA",13,MV_PAR10)
				//@li,140 PSAY aValor[I_CORRECAO_MONETARIA] Picture PesqPict("SE2","E2_VALOR",13,MV_PAR10)         
				@li,140 PSAY If(SE2->E2_TIPO == "PA ",SayValor(aValor[I_VALOR_PAGO],15,.T.,MV_PAR10),SayValor(aValor[I_VALOR_PAGO],15,.F.,MV_PAR10))
				@li,154 PSAY aValor[I_PAGAM_ANT]          Picture PesqPict("SE2","E2_VALOR",15,MV_PAR10)

				@li,170 PSAY SayValor(nSaldo,16,alltrim(SE2->E2_TIPO)$"PA ,"+MV_CPNEG,nDecs)		
				@li,188 PSAY aValor[I_MOTBX]
				@li,206 PSAY se2->e2_veiculo //aValor[I_VEIC]
				
				
				If ! ( SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG )
					nTit1+= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoeda,If(mv_par18 == 1,SE2->E2_EMISSAO,SE2->E2_EMIS1),ndecs+1,If(nConv == 1,SE2->E2_TXMOEDA,0))
					nTit9+=nSaldo
					nTit7+=aValor[I_VALOR_PAGO]
				Else
					nTit1-= xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoeda,If(mv_par18 == 1,SE2->E2_EMISSAO,SE2->E2_EMIS1)  ,ndecs+1,If(nConv == 1,SE2->E2_TXMOEDA,0))
					nTit9-=nSaldo
					nTit7-=aValor[I_VALOR_PAGO]
				Endif
				nTit2+=aValor[I_DESCONTO]
				nTit3+=nTotAbat
				nTit4+=aValor[I_JUROS]
				nTit5+=aValor[I_MULTA]
//				nTit6+=aValor[I_CORRECAO_MONETARIA]
				nTit8+=aValor[I_PAGAM_ANT]
				If cPaisLoc == "BRA"
					nTit10+=aValor[I_LEI10925]
            EndIf
				dbSelectArea("SE2")
				dbSkip()
				li++
			Endif
		Enddo
		If ( ABS(nTit1)+ABS(nTit2)+ABS(nTit3)+ABS(nTit4)+ABS(nTit5)+ABS(nTit6)+ABS(nTit7)+ABS(nTit8)+ABS(nTit9)+ABS(nTit10) > 0 )
			ImpSubTot(nTit1,nTit2,nTit3,nTit4,nTit5,nTit6,nTit7,nTit8,nTit9,nTit10)
			li++
		Endif
		nTot1+=nTit1
		nTot2+=nTit2
		nTot3+=nTit3
		nTot4+=nTit4
		nTot5+=nTit5
		nTot6+=nTit6
		nTot7+=nTit7
		nTot8+=nTit8
		nTot9+=nTit9
		nTot10+=nTit10

		nTotFil1 += nTit1
		nTotFil2 += nTit2
		nTotFil3 += nTit3
		nTotFil4 += nTit4
		nTotFil5 += nTit5
		nTotFil6 += nTit6
		nTotFil7 += nTit7
		nTotFil8 += nTit8			
		nTotFil9 += nTit9	  
		nTotFil10+= nTit10
	EndDO                    

	SE2->(DbCloseArea())		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprimir TOTAL por filial somente quan-³
	//³ do houver mais do que 1 filial.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par19 == 1 .and. SM0->(Reccount()) > 1
		ImpFil350(nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9,nTotFil10,nDecs)	
	Endif
	Store 0 To nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9
	
	If Empty(xFilial("SE2")) // Tratamento para quando for compartilhado processar apenas uma vez. 
		Exit
	Endif	
	
   nRegAtu := SM0->(Recno())
   
	SM0->(DbSkip())
EndDo

SM0->(DbGoto(nRegAtu)) // Restauro para imprimir o LOGO da ultima filial utilizada

IF li > 55 .and. li != 80
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
EndIF

IF li != 80
	ImpTotG(nTot1,nTot2,nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,nTot9,nTot10)
	roda(cbcont,cbtxt,tamanho)
EndIF

SM0->(dbGoTo(nRegSM0))
cFilAnt := SM0->M0_CODFIL

Set Device To Screen

#IFNDEF TOP
	dbSelectArea("SE2")
	dbClearFil()
	RetIndex( "SE2" )
	If !Empty(cIndex)
		FErase (cIndex+OrdBagExt())
	Endif
	dbSetOrder(1)
#ELSE
	if TcSrvType() != "AS/400"
		dbSelectArea("SE2")
		dbCloseArea()
		ChkFile("SE2")
		dbSelectArea("SE2")
		dbSetOrder(1)
	else
		dbSelectArea("SE2")
		dbClearFil()
		If Select("__SE2") <> 0
			__SE2->(dbCloseArea())
		Endif
		RetIndex( "SE2" )
		If !Empty(cIndex)
			FErase (cIndex+OrdBagExt())
		Endif
		dbSetOrder(1)
	endif
#ENDIF

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImpSubTot ³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprimir linha de SubTotal do relatorio                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ImpSubTot()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpSubTot(nTit1,nTit2,nTit3,nTit4,nTit5,nTit6,nTit7,nTit8,nTit9,nTit10)
li++
@li,000 PSAY OemToAnsi(STR0010)  //"Totais : "
@li,026 PSAY nTit1  Picture PesqPict("SE2","E2_VALOR",13,MV_PAR10)
If cPaisLoc == "BRA"
	@li,071 PSAY nTit10 PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
EndIf
@li,084 PSAY nTit2  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,098 PSAY nTit3  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,112 PSAY nTit4  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,126 PSAY nTit5  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
//@li,154 PSAY nTit6  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,140 PSAY nTit7  PicTure PesqPict("SE2","E2_VALOR",15,MV_PAR10)
@li,154 PSAY nTit8  PicTure PesqPict("SE2","E2_VALOR",15,MV_PAR10)
@li,170 PSAY nTit9  PicTure PesqPict("SE2","E2_VALOR",16,MV_PAR10)
li++
@li,  0 PSAY REPLICATE("-",220)
li++
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpTotG  ³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir linha de Total do Relatorio                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ImpTotG()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpTotg(nTot1,nTot2,nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,nTot9,nTot10)
li++
@li,000 PSAY OemToAnsi(STR0011)  //"TOTAL GERAL ---->"
@li,026 PSAY nTot1  Picture PesqPict("SE2","E2_VALOR",13,MV_PAR10)
If cPaisLoc == "BRA"
	@li,071 PSAY nTot10 PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
EndIf
@li,084 PSAY nTot2  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,098 PSAY nTot3  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,112 PSAY nTot4  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,126 PSAY nTot5  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
//@li,140 PSAY nTot6  PicTure PesqPict("SE2","E2_VALOR",13,MV_PAR10)
@li,140 PSAY nTot7  PicTure PesqPict("SE2","E2_VALOR",15,MV_PAR10)
@li,154 PSAY nTot8  PicTure PesqPict("SE2","E2_VALOR",15,MV_PAR10)
@li,170 PSAY nTot9  PicTure PesqPict("SE2","E2_VALOR",16,MV_PAR10)
li++
Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FR350FIL  ³ Autor ³ Andreia          	    ³ Data ³ 12.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FR350FIL()
Local cString
Local cCpoEmis 	:= If(mv_par18 == 1,"E2_EMISSAO","E2_EMIS1")

cString := 'E2_FILIAL="'+xFilial()+'".And.'
cString += 'dtos('+cCpoEmis+'  )>="'+dtos(mv_par05)+'".and.dtos('+cCpoEmis+'  )<="'+dtos(mv_par06)+'".And.'
cString += 'dtos(E2_VENCREA)>="'+dtos(mv_par07)+'".and.dtos(E2_VENCREA)<="'+dtos(mv_par08)+'".And.'
cString += 'E2_FORNECE>="'+mv_par01+'".and.E2_FORNECE<="'+mv_par02+'".And.'
cString += 'E2_LOJA>="'+mv_par03+'".and.E2_LOJA<="'+mv_par04+'"'

Return cString

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ AndaTRB	³ Autor ³ Emerson / Sandro      ³ Data ³ 20.09.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Movimenta area temporaria e reposiciona SE1 ou SE2 ou SE5  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³         																	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function AndaTRB(xMyAlias)
#IFDEF TOP
Local cAlias:= Alias()
	If TcSrvType() != "AS/400"
		dbSelectArea(XMyAlias)
		dbSkip()
		(cAlias)->(dbGoTo((xMyAlias)->Recno))
		dbSelectArea(cAlias)
	Else
		dbSkip()
	Endif
#ELSE
	dbSkip()
#ENDIF

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fr350Skip ³ Autor ³ Pilar S. Albaladejo   |Data  ³ 13.10.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Pula registros de acordo com as condicoes (AS 400/CDX/ADS)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR350.PRX												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fr350Skip(cAlias)
Local lRet := .T. 
Local cEmissao 
Default cAlias := "SE2"

cEmissao := If(mv_par18 == 1, (cAlias)->E2_EMISSAO, (cAlias)->E2_EMIS1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta dentro dos parametros                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF (cAlias)->E2_FORNECE < mv_par01 .OR. (cAlias)->E2_FORNECE > mv_par02 .OR. ;
		(cAlias)->E2_LOJA    < mv_par03 .OR. (cAlias)->E2_LOJA    > mv_par04 .OR. ;
		cEmissao   < mv_par05 .OR. cEmissao   > mv_par06 .OR. ;
		(cAlias)->E2_VENCREA < mv_par07 .OR. (cAlias)->E2_VENCREA > mv_par08 .OR. ;
		(cAlias)->E2_TIPO $ MVABATIM
	lRet :=  .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o t¡tulo ‚ provis¢rio                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf ((cAlias)->E2_TIPO $ MVPROVIS .and. mv_par09==2)
	lRet := .F.

ElseIF cEmissao   > dDataBase
	lRet := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o t¡tulo foi aglutinado em uma fatura            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf !Empty((cAlias)->E2_FATURA) .and. Substr((cAlias)->E2_FATURA,1,6)!="NOTFAT" .and. !Empty( (cAlias)->E2_DTFATUR ) .and. DtoS( (cAlias)->E2_DTFATUR ) <= DtoS( mv_par06 )
	lRet := IIF(mv_par12 == 1, .T., .F.)	// Considera Faturados = mv_par12

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se deve imprimir outras moedas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Elseif mv_par13 == 2 // nao imprime
	If (cAlias)->E2_MOEDA != mv_par10 //verifica moeda do campo=moeda parametro
		lret := .F.
	Endif
Endif
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SayValor  ³ Autor ³ J£lio Wittwer    	  ³ Data ³ 24.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna String de valor entre () caso Valor < 0 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR350.PRX																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SayValor(nNum,nTam,lInvert,nDecs)
Local cPicture,cRetorno
nDecs := IIF(nDecs == NIL, 2, nDecs)

cPicture := tm(nNum,nTam,nDecs)
cRetorno := Transform(nNum,cPicture)
IF nNum<0 .or. lInvert
	cRetorno := "("+substr(cRetorno,2)+")"
Endif
Return cRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AjustaSX1 ³ Autor ³ Paulo Augusto     	³ Data ³ 09.06.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria nova pergunta para tratar da taxa de conversao		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR350.PRX												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX1()
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

PutSx1("FIN350","17","Conv. mov. na moeda sel. pela?","Conv. mov. en moneda sel. por?","Conv. mov. in selec. curr. by?","mv_chh","N", 1,0,0,"C","","","","","mv_par17","Data Movimento","Fecha movimiento","Movement day","","Data de Hoje","Fecha de hoy.","Today's date","","","","","","","","","",;
      {"Selecione o metodo de conversao para a ","moeda selecionada      "},;
      {"Seleccione el metodo de conversion ","para la moneda seleccionada"},;
      {"Select the conversion method for the ","selected currency        "})     

Aadd( aHelpPor, 'Selecione "Do Sistema" para que seja	')
Aadd( aHelpPor, 'considerada a data de entrada do 	    ')
Aadd( aHelpPor, 'documento no sistema (E2_EMIS1) ou "Do ')
Aadd( aHelpPor, 'documento" para que seja considerada a ') 
Aadd( aHelpPor, 'data de emissao do documento(E2_EMISSAO)')  

Aadd( aHelpSpa, 'Seleccione "Fecha del sistema" para que')
Aadd( aHelpSpa, 'el sistema considere la fecha de 		')
Aadd( aHelpSpa, 'entrada del documento (E2_EMIS1), o    ')
Aadd( aHelpSpa, '"Del documento" para que sea      		')
Aadd( aHelpSpa, 'considerada la fecha de emisión del    ') 
Aadd( aHelpSpa, 'documento (E2_EMISSAO).                ')       

Aadd( aHelpEng, 'Select "System Date" to consider the   ')
Aadd( aHelpEng, 'system document inflow date (E2_EMIS1) ')
Aadd( aHelpEng, 'or "Document Date" to consider  the    ')
Aadd( aHelpEng, 'document issuance date (E2_EMISSAO).   ')
      
PutSx1("FIN350","18","Considera Data de Emissao","Considera Fecha de Emissao:","Considera Date de Emissao:","mv_chI","N",1,0,0,"C","","","","","mv_par18","Do Documento","Del Documento","From Document","","Do Sistema","Del Sistema","From System","","","","","","","","","",;
	   aHelpPor,aHelpEng,aHelpSpa)  

PutSx1( "FIN350", "19","Cons.Filiais abaixo ?"	,"+Considera Siguientes Suc ?"	,"Cons.Branches Below ?","mv_chj","N",1		,0		  ,2	  ,"C",""   ,""	 ,""	  ,""	,"mv_par19"	,"Sim"	,"Si"	,"Yes"	 ,""	,"Nao"	,"No"	,"No"	,""	  ,""     ,""	  ,""	,""		 ,"" 	 ,"" 	,""		,""		 ,/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,".FIN13021.")

PutSx1( "FIN350", "20","Da Filial ?"		,"De Sucursal ?"	,"From Branch ?"	,"mv_chk","C",2,0,0,"G","",""	 ,""	,"","mv_par20",""		,""			,""			 ,""		,"Nao"		,""			,""			,""			 ,""	 	,""			,""			 ,""		,""			,""			 ,""		,""			,/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,".FIN13022.")

PutSx1( "FIN350", "21","Ate a Filial ?"		,"A Sucursal ?"		,"To Branch ?"		,"mv_chl","C",2,0,0,"G","",""	 ,""	,"","mv_par21",""		,""			,""			 ,"ZZ"		,""			,""			,""			 ,""	 	,""			,""			 ,""		,""			,""			 ,""		,""			,""			 ,/*aHelpPor*/,/*aHelpEng*/,/*aHelpSpa*/,".FIN13023.")
	
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
	
Aadd( aHelpPor, 'Selecione "SIM" para compor Saldo ')
Aadd( aHelpPor, 'Retroativo ou "Nao" para nao compor')

Aadd( aHelpEng, 'Select "YES" to make the retroactive')
Aadd( aHelpEng, 'balance, otherwise "No".')

Aadd( aHelpSpa, 'Selecione "SI" para formar el Saldo')
Aadd( aHelpSpa, 'Retroactivo o "No" en caso contrario.')
	
PutSX1Help("P.FIN35014.",aHelpPor,aHelpEng,aHelpSpa)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PictNeg	³ Autor ³ Adrianne Furtado  	³ Data ³ 03.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³TRansforme uma Picture em Picture com "()"parenteses para   ³±±
±±³          ³valores negativos. 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR350.PRX												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PictParent(cPict)
Local cRet   
Local nAt := At("9",cPict)   
cRet := SubStr(cPict,1,nAt-2)+")"+SubStr(cPict,nAt-1,Len(cPict))
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ImpFil350³ Autor ³ Adrianne Furtado 	  	³ Data ³ 27.10.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprimir total do relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ImpFil130()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³																				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Generico																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function ImpFil350(nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9,nTotFil10,nDecs)

DEFAULT nDecs := Msdecimais(mv_par15)


IF (li-1) > 58
	li--
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
EndIF  

@li,000 PSAY OemToAnsi(STR0035)+" "+Iif(mv_par19==1,cFilAnt+" - " + AllTrim(SM0->M0_FILIAL),"")  //"T O T A L   F I L I A L ----> "
@li,050 PSAY nTotFil1        Picture TM(nTotFil1,14,nDecs)
If cPaisLoc == "BRA"
	@li,074 PSAY nTotFil10       Picture TM(nTotFil10,10,nDecs)
EndIf
@li,087 PSAY nTotFil2        Picture TM(nTotFil2,10,nDecs)
@li,101 PSAY nTotFil3        Picture TM(nTotFil3,10,nDecs)
@li,115 PSAY nTotFil4		  Picture TM(nTotFil4,10,nDecs)
@li,129 PSAY nTotFil5 		  Picture TM(nTotFil5,10,nDecs)
//@li,143 PSAY nTotFil6        Picture TM(nTotFil6,10,nDecs)
@li,143 PSAY nTotFil7		  Picture TM(nTotFil7,10,nDecs)
@li,159 PSAY nTotFil8 		  Picture TM(nTotFil8,10,nDecs)    
@li,175 PSAY nTotFil9 		  Picture TM(nTotFil9,10,nDecs)    

li++
@li,000 PSAY Replicate("-",220)
li+=2
Return .T.                                                                        
