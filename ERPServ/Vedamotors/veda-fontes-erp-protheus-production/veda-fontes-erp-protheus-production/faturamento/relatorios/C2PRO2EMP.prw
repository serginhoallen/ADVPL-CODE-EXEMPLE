#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"

/**
* Função			: C2PROEMP
* Autor				: Crele Cristina da Costa
* Data				: 26/08/2012
* Descrição			: Relatório Pró-Emprego
*
* Parâmetros		: n/a
*
* Retorno			: n/a
*                        
* Observações		: 
*/

User Function C2PRO2EMP()
Local  	oReport          
Local 	oSection1                       
Local  	cTitulo     := 	""
Local  	cDescricao 	:=	""  
Local 	nTamData 	:= 	IIF(__SetCentury(),10,8)  
Local	cPerg		:=	'C2PRO2EMP'

oReport := ReportDef()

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
cTitulo := "Relatório ProEmprego"
cDescricao := "Relatório ProEmprego"    
oReport := TReport():New(cPerg,cTitulo,cPerg, {|oReport| ReportPrint(oReport,oSection1)},cDescricao)	
oReport:SetLandscape() 
oReport:SetTotalInLine(.F.)

CriaSx1(cPerg)
Pergunte(oReport:uParam,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSection1 := TRSection():New(oReport,/*Descricao da Sessão*/,{"cAlias"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//TRCell():New(oSection2,'B1_DESC' 	,'SB1',"Descricao"   ,PesqPict('SB1','B1_DESC')   ,30 ,/*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/)

//TRCell():New(oSection1,"dEmis"			,"cAlias","EMISSÃO"	   			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)

TRCell():New(oSection1,"dEmis"			,"cAlias","EMISSÃO"	   			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cDoc"			,"cAlias","NR.DOC"			   	,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cCod"			,"cAlias","COD.PRODUTO"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cDesc"			,"cAlias","DESCRIÇÃO PRODUTO"	,/*Picture*/,100,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cGrTr"			,"cAlias","GTRIB"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cCfop"			,"cAlias","CFOP"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nQuant"			,"cAlias","QTDE"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPruni"			,"cAlias","VL. UNIT"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nTotal"			,"cAlias","VL. TOTAL"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nBasIc"			,"cAlias","VL. BASE"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nValIc"			,"cAlias","VL. ICMS"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPerIc"			,"cAlias","% ICMS"				,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nValIp"			,"cAlias","VL. IPI"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPerIp"			,"cAlias","% IPI"				,/*Picture*/,09,.F.,/*{|| code-block de impressao }*/)

oSection1 :SetTotalText("T O T A I S : ")

oSection1:Cell("nQuant"):SetHeaderAlign("RIGHT")
oSection1:Cell("nPruni"):SetHeaderAlign("RIGHT")
oSection1:Cell("nTotal"):SetHeaderAlign("RIGHT")
oSection1:Cell("nBasIc"):SetHeaderAlign("RIGHT")
oSection1:Cell("nValIc"):SetHeaderAlign("RIGHT")
oSection1:Cell("nValIp"):SetHeaderAlign("RIGHT")

oReport:PrintDialog()
Return ()
         
Static Function ReportPrint(oReport,oSection1)
Local	cAlias 		:= 	GetNextAlias()
Local	nTotRegs	:=	0             
Local	nPos		:=	0
Local _x
//Tabela % de credito
aCred := {{7,4},{12,9}}

oReport:Section(1):BeginQuery()

BeginSql Alias cAlias    

SELECT
    SD2.D2_COD, SD2.D2_QUANT, SD2.D2_PRCVEN, SD2.D2_TOTAL, SD2.D2_VALIPI, SD2.D2_VALICM, SD2.D2_CF, SD2.D2_IPI, SD2.D2_PICM, SD2.D2_DOC, 
	SD2.D2_EMISSAO, SD2.D2_BASEICM, SD2.D2_GRTRIB,
    SB1.B1_DESC

FROM
    %Table:SD2% SD2 
	INNER JOIN %Table:SB1% SB1 ON SD2.D2_COD = SB1.B1_COD AND SB1.%notdel%

WHERE
    SD2.D2_EMISSAO BETWEEN %Exp:DTOS(MV_PAR01)% AND %Exp:DTOS(MV_PAR02)%
	AND SD2.D2_PICM BETWEEN 6.99 AND 12.01 
	AND SD2.%notdel%
	AND SD2.D2_GRTRIB IN ('002', '003') 
	AND SD2.D2_CF IN ('5101', '5107', '5401', '5402', '5910', '6101', '6107', '6109', '6401', '6402', '6910')

ORDER BY
    SD2.D2_PICM, SD2.D2_EMISSAO, SD2.D2_COD
EndSql                    

oReport:section(1):EndQuery()  

TcSetField(cAlias,'D2_EMISSAO'	,"D", TamSx3("D2_EMISSAO")[1], TamSx3("D2_EMISSAO")[2] )
TcSetField(cAlias,'D2_QUANT'	,"N", TamSx3("D2_QUANT")[1], TamSx3("D2_QUANT")[2] )
TcSetField(cAlias,'D2_PRCVEN'	,"N", TamSx3("D2_PRCVEN")[1], TamSx3("D2_PRCVEN")[2] )
TcSetField(cAlias,'D2_TOTAL'	,"N", TamSx3("D2_TOTAL")[1], TamSx3("D2_TOTAL")[2] )
TcSetField(cAlias,'D2_VALIPI'	,"N", TamSx3("D2_VALIPI")[1], TamSx3("D2_VALIPI")[2] )
TcSetField(cAlias,'D2_VALICM'	,"N", TamSx3("D2_VALICM")[1], TamSx3("D2_VALICM")[2] )
TcSetField(cAlias,'D2_IPI'		,"N", TamSx3("D2_IPI")[1], TamSx3("D2_IPI")[2] )
TcSetField(cAlias,'D2_PICM'		,"N", TamSx3("D2_PICM")[1], TamSx3("D2_PICM")[2] )
TcSetField(cAlias,'D2_BASEICM'	,"N", TamSx3("D2_BASEICM")[1], TamSx3("D2_BASEICM")[2] )

nTotRegs += (cAlias)->(LastRec())

	oReport:SetMeter(nTotRegs)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicio da impressao do fluxo do relatório                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aTotBs := {}
	nTotBs := 0
	nTotIp := 0
	
	oReport:Section(1):Init() 
	(cAlias)->(dbGoTop())
	While !oReport:Cancel() .And. !((cAlias)->(Eof()))        
		oSection1:Cell("dEmis"			):SetValue(dtoc((cAlias)->D2_EMISSAO))
		oSection1:Cell("cDoc"			):SetValue((cAlias)->D2_DOC)
		oSection1:Cell("cCod"			):SetValue((cAlias)->D2_COD)
		oSection1:Cell("cDesc"			):SetValue((cAlias)->B1_DESC)
		oSection1:Cell("cGrTr"			):SetValue((cAlias)->D2_GRTRIB)
		oSection1:Cell("cCfop"			):SetValue((cAlias)->D2_CF)
		oSection1:Cell("nQuant"			):SetValue(Transform((cAlias)->D2_QUANT,"@E 99,999.99"))
		oSection1:Cell("nPruni"			):SetValue(Transform((cAlias)->D2_PRCVEN,"@E 99,999.99"))
		oSection1:Cell("nTotal"			):SetValue(Transform((cAlias)->D2_TOTAL,"@E 999,999,999.99"))
		oSection1:Cell("nBasIc"			):SetValue(Transform((cAlias)->D2_BASEICM,"@E 999,999,999.99"))
		oSection1:Cell("nValIc"			):SetValue(Transform((cAlias)->D2_VALICM,"@E 99,999.99"))
		oSection1:Cell("nPerIc"			):SetValue(Transform((cAlias)->D2_PICM,"@E 999.99"))
		oSection1:Cell("nValIp"			):SetValue(Transform((cAlias)->D2_VALIPI,"@E 99,999.99"))
		oSection1:Cell("nPerIp"			):SetValue(Transform((cAlias)->D2_IPI,"@E 999.99"))
		
		//Efetua o totalizador do relatorio
		nTotBs += (cAlias)->D2_BASEICM
		nTotIp += (cAlias)->D2_VALIPI
		
		nPos := aScan(aTotBs,{|x| x[1] == (cAlias)->D2_PICM}) 
		if empty(nPos)
			aadd(aTotBs,{(cAlias)->D2_PICM, (cAlias)->D2_BASEICM, (cAlias)->D2_VALICM})
		else
			aTotBs[nPos][2] += (cAlias)->D2_BASEICM
			aTotBs[nPos][3] += (cAlias)->D2_VALICM
		endif
		
		oSection1:PrintLine()
		oReport:IncMeter()
		(cAlias)->(dbSkip())
		If oReport:Cancel()
			Exit
		EndIf   
	EndDo     
                 
	oReport:ThinLine()
	oReport:Section(1):Finish() 	

	oReport:SkipLine()
	oReport:PrintText("   VALOR TOTAL BASE: R$"+Transform(nTotBs,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("      VALOR TOTAL IPI: R$"+Transform(nTotIp,"@E 999,999,999.99"),oReport:Row())
	oReport:SkipLine()
	oReport:SkipLine()
	
	nTot1 := 0
	nTot2 := 0
	nTot3 := 0
	nTot4 := 0
	for _x:= 1 to Len(aTotBs)
		oReport:PrintText("   TOTAL BASE "+str(aTotBs[_x][1],3)+"%   R$"+Transform(aTotBs[_x][2],"@E 999,999,999.99"),oReport:Row())
		oReport:PrintText("      TOTAL ICMS "+str(aTotBs[_x][1],3)+"%   R$"+Transform(aTotBs[_x][3],"@E 999,999,999.99"),oReport:Row())
		
		//Procura o % de credito referente ao $ de ICMS
		nPCred := 0
		nCred  := 0
		nPos := aScan(aCred,{|x| x[1] == aTotBs[_x][1]}) 
		if !empty(nPos)
			nPCred := aCred[nPos][2]
			nCred  := NoRound(aTotBs[_x][2] * (aCred[nPos][2]/100))
		endif
		oReport:PrintText("      TOTAL ICMS "+str(nPCred,6,2)+"%   R$"+Transform(nCred,"@E 999,999,999.99"),oReport:Row())
		oReport:PrintText("      SALDO A PAGAR    R$"+Transform(aTotBs[_x][3] - nCred,"@E 999,999,999.99"),oReport:Row())
		
		oReport:SkipLine()
		
		nTot1 += aTotBs[_x][2]
		nTot2 += aTotBs[_x][3]
		nTot3 += nCred
		nTot4 += (aTotBs[_x][3] - nCred)
	next
	oReport:SkipLine()
	oReport:ThinLine()
	oReport:SkipLine()
	oReport:PrintText("   BASE TOTAL        R$"+Transform(nTot1,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("      ICMS TOTAL        R$"+Transform(nTot2,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("      TOTAL CREDITO        R$"+Transform(nTot3,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("      SALDO TOTAL      R$"+Transform(nTot4,"@E 999,999,999.99"),oReport:Row())
	oReport:SkipLine()

	oReport:SkipLine()
	//oReport:PrintText("   FUNDO DEFESA CIVIL R$"+Transform((nTot1 * 0.05)/100,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("   FUNDO EDUC. SUPERIOR R$"+Transform((nTot3 * 2)/100,"@E 999,999,999.99"),oReport:Row())
	oReport:PrintText("   FUNDO PRO EMPREGO R$"+Transform((nTot3 * 2.5)/100,"@E 999,999,999.99"),oReport:Row())
	oReport:SkipLine()

	oReport:SkipLine()
	oReport:ThinLine()

	oReport:EndPage(.T.) 
(cAlias)->(dbCloseArea())
Return()
                     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1   º Autor ³ FABIO SPESSOTTO    º Data ³  08/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Objetivo desta funcao e verificar se existe o grupo de      º±±
±±º          ³perguntas, se nao existir a funcao ira cria-lo.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³cPerg -> Nome com  grupo de perguntas em questão.           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function CriaSx1(cPerg)

Local aRegs
Local aHelp			:= Array(2,1)
Local aRegs 		:= {}
Local nI 			:= 0
Local nJ 			:= 0                    
Local nH			:= 0

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))

Aadd(aRegs,{cPerg,"01","Data de?"	 		 ,"","","mv_ch1","D",08,0,0,"G","" ,"MV_PAR01","",""			,""		,"","",""           ,"" ,"" ,"","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"02","Data até?"  		 ,"","","mv_ch2","D",08,0,0,"G","" ,"MV_PAR02","",""			,""		,"","",""           ,"" ,"" ,"","","","","","","","","","","","","","","","","","","",""})

For nI:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[nI,2])
		RecLock("SX1",.T.)
		For nJ:=1 to FCount()
			If nJ <= Len(aRegs[nI])
				FieldPut(nJ,aRegs[nI,nJ])
			Endif
		Next
		MsUnlock()
	Endif
Next

Return Nil