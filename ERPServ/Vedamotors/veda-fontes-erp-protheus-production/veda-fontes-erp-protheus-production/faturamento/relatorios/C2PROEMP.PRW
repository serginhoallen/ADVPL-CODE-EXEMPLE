#INCLUDE "PROTHEUS.CH"
#include "topconn.ch"

/**
* Fun��o			: C2PROEMP
* Autor				: Crele Cristina da Costa
* Data				: 26/08/2012
* Descri��o			: Relat�rio Pr�-Emprego
*
* Par�metros		: n/a
*
* Retorno			: n/a
*                        
* Observa��es		: 
*/

User Function C2PROEMP()
Local  	oReport          
Local 	oSection1                       
Local  	cTitulo     := 	""
Local  	cDescricao 	:=	""  
Local 	nTamData 	:= 	IIF(__SetCentury(),10,8)  
Local	cPerg		:=	'C2PROEMP'
Local _x
//oReport := ReportDef()

//������������������������������������������������������������������������Ŀ
//�Criacao do componente de impressao                                      �
//�                                                                        �
//�TReport():New                                                           �
//�ExpC1 : Nome do relatorio                                               �
//�ExpC2 : Titulo                                                          �
//�ExpC3 : Pergunte                                                        �
//�ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  �
//�ExpC5 : Descricao                                                       �
//�                                                                        �
//��������������������������������������������������������������������������
cTitulo := "Relat�rio Detalhamento: Itens x Grupo Tributacao x % ICMS"
cDescricao := "Relat�rio que ira imprimir o detalhamento de Itens x Grupo Tributacao x Perc.ICMS."    
oReport := TReport():New(cPerg,cTitulo,cPerg, {|oReport| ReportPrint(oReport,oSection1)},cDescricao)	
oReport:SetLandscape() 
oReport:SetTotalInLine(.F.)

CriaSx1(cPerg)
Pergunte(oReport:uParam,.F.)

//������������������������������������������������������������������������Ŀ
//�Criacao da secao utilizada pelo relatorio                               �
//�                                                                        �
//�TRSection():New                                                         �
//�ExpO1 : Objeto TReport que a secao pertence                             �
//�ExpC2 : Descricao da se�ao                                              �
//�ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   �
//�        sera considerada como principal para a se��o.                   �
//�ExpA4 : Array com as Ordens do relat�rio                                �
//�ExpL5 : Carrega campos do SX3 como celulas                              �
//�        Default : False                                                 �
//�ExpL6 : Carrega ordens do Sindex                                        �
//�        Default : False                                                 �
//�                                                                        �
//��������������������������������������������������������������������������

oSection1 := TRSection():New(oReport,"Regime Especial",{"cAlias"},/*{Array com as ordens do relat�rio}*/,/*Campos do SX3*/,/*Campos do SIX*/)	

//������������������������������������������������������������������������Ŀ
//�Criacao da celulas da secao do relatorio                                �
//�                                                                        �
//�TRCell():New                                                            �
//�ExpO1 : Objeto TSection que a secao pertence                            �
//�ExpC2 : Nome da celula do relat�rio. O SX3 ser� consultado              �
//�ExpC3 : Nome da tabela de referencia da celula                          �
//�ExpC4 : Titulo da celula                                                �
//�        Default : X3Titulo()                                            �
//�ExpC5 : Picture                                                         �
//�        Default : X3_PICTURE                                            �
//�ExpC6 : Tamanho                                                         �
//�        Default : X3_TAMANHO                                            �
//�ExpL7 : Informe se o tamanho esta em pixel                              �
//�        Default : False                                                 �
//�ExpB8 : Bloco de c�digo para impressao.                                 �
//�        Default : ExpC2                                                 �
//�                                                                        �
//��������������������������������������������������������������������������

//TRCell():New(oSection2,'B1_DESC' 	,'SB1',"Descricao"   ,PesqPict('SB1','B1_DESC')   ,30 ,/*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign*/,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/)

//TRCell():New(oSection1,"dEmis"			,"cAlias","EMISS�O"	   			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
//
TRCell():New(oSection1,"dEmis"			,"cAlias","EMISS�O"	   			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cDoc"			,"cAlias","NR.DOC"			   	,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cCod"			,"cAlias","COD.PRODUTO"			,/*Picture*/,18,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cDesc"			,"cAlias","DESCRI��O PRODUTO"	,/*Picture*/,85,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cGrTr"			,"cAlias","GTRIB"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cGrTrCli"		,"cAlias","GRUPO CLIENTE"		,/*Picture*/,15,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cCfop"			,"cAlias","CFOP"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"cTes"			,"cAlias","TES"					,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nQuant"			,"cAlias","QTDE"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPruni"			,"cAlias","VL. UNIT"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nTotal"			,"cAlias","VL. TOTAL"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nBasIc"			,"cAlias","VL. BASE"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nValIc"			,"cAlias","VL. ICMS"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPerIc"			,"cAlias","% ICMS"				,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nValIp"			,"cAlias","VL. IPI"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nPerIp"			,"cAlias","% IPI"				,/*Picture*/,09,.F.,/*{|| code-block de impressao }*/)      
  
//TRCell():New(oSection1,"dEmis"			,"cAlias","EMISS�O"	   			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cDoc"			,"cAlias","NR.DOC"			   	,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cCod"			,"cAlias","COD.PRODUTO"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cDesc"			,"cAlias","DESCRI��O PRODUTO"	,/*Picture*/,100,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cGrTr"			,"cAlias","GTRIB"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"cCfop"			,"cAlias","CFOP"				,/*Picture*/,08,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nQuant"			,"cAlias","QTDE"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nPruni"			,"cAlias","VL. UNIT"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nTotal"			,"cAlias","VL. TOTAL"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nBasIc"			,"cAlias","VL. BASE"			,/*Picture*/,20,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nValIc"			,"cAlias","VL. ICMS"			,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nPerIc"			,"cAlias","% ICMS"				,/*Picture*/,10,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nValIp"			,"cAlias","VL. IPI"				,/*Picture*/,12,.F.,/*{|| code-block de impressao }*/)
//TRCell():New(oSection1,"nPerIp"			,"cAlias","% IPI"				,/*Picture*/,09,.F.,/*{|| code-block de impressao }*/)
  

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
Local aCred := {}
Local aCred2:={}
//Tabela % de credito

//	AND SD2.D2_PICM BETWEEN 6.99 AND 12.01 

oReport:Section(1):BeginQuery()

If(FWCodEmp()=='01')
	
	aCred := {{4,3},{10,6.4},{12,8.4},{17, 13.4},{7,3.4}}
	
	BeginSql Alias cAlias    

	SELECT
		SD2.D2_COD, SD2.D2_QUANT, SD2.D2_PRCVEN, SD2.D2_TOTAL, SD2.D2_VALIPI, SD2.D2_VALICM, SD2.D2_CF, SD2.D2_IPI, SD2.D2_PICM, SD2.D2_DOC, 
		SD2.D2_EMISSAO, SD2.D2_BASEICM, SD2.D2_GRTRIB,SD2.D2_TES,
		SB1.B1_DESC,
		SA1.A1_GRPTRIB
	FROM
		%Table:SD2% SD2 
	////	INNER JOIN %Table:SB1% SB1 ON SD2.D2_COD = SB1.B1_COD AND SD2.D2_FILIAL = SB1.B1_FILIAL AND SB1.%notdel%
		INNER JOIN %Table:SB1% SB1 ON SD2.D2_COD = SB1.B1_COD AND B1_FILIAL = %xFilial:SB1%  AND SB1.%notdel%
		INNER JOIN %Table:SA1% SA1 ON SD2.D2_CLIENTE = SA1.A1_COD AND SD2.D2_LOJA = SA1.A1_LOJA AND SA1.%notdel%

	WHERE
		SD2.D2_EMISSAO BETWEEN %Exp:DTOS(MV_PAR01)% AND %Exp:DTOS(MV_PAR02)%
		AND SD2.D2_PICM BETWEEN 3.99 AND 17.01 
		AND SD2.%notdel%
		AND SD2.D2_GRTRIB IN ('002', '003','012','013','007','017') 
		AND SD2.D2_CF IN ('5101', '5107', '5401', '5402', '5910', '6101', '6107', '6109', '6401', '6402', '6910')
	//	AND SA1.A1_PESSOA <>'F'      
		AND NOT (SA1.A1_EST = 'SC' AND SA1.A1_PESSOA  = 'F')

	ORDER BY
		SD2.D2_PICM, SD2.D2_EMISSAO, SD2.D2_COD
	EndSql                   

ElseIf(FWCodEmp()=='02')

	aCred := {{4,1.40},{12,4.40},{7,2.40},{17, 9.40}}
	aCred05 := {{4,3},{12,8.4},{7,3.40},{17, 13.40}}
	
	BeginSql Alias cAlias    

	SELECT
		SD2.D2_COD, SD2.D2_QUANT, SD2.D2_PRCVEN, SD2.D2_TOTAL, SD2.D2_VALIPI, SD2.D2_VALICM, SD2.D2_CF, SD2.D2_IPI, SD2.D2_PICM, SD2.D2_DOC, 
		SD2.D2_EMISSAO, SD2.D2_BASEICM, SD2.D2_GRTRIB,SD2.D2_TES,
		SB1.B1_DESC,
		SA1.A1_GRPTRIB
	FROM
		%Table:SD2% SD2 
	////	INNER JOIN %Table:SB1% SB1 ON SD2.D2_COD = SB1.B1_COD AND SD2.D2_FILIAL = SB1.B1_FILIAL AND SB1.%notdel%
		INNER JOIN %Table:SB1% SB1 ON SD2.D2_COD = SB1.B1_COD AND B1_FILIAL = %xFilial:SB1%  AND SB1.%notdel%
		INNER JOIN %Table:SA1% SA1 ON SD2.D2_CLIENTE = SA1.A1_COD AND SD2.D2_LOJA = SA1.A1_LOJA AND SA1.%notdel%

	WHERE
		SD2.D2_EMISSAO BETWEEN %Exp:DTOS(MV_PAR01)% AND %Exp:DTOS(MV_PAR02)%
		AND SD2.D2_PICM BETWEEN 3.99 AND 17.01 
		AND SD2.%notdel%
		AND SD2.D2_GRTRIB IN ('002', '001','005') 
		AND SD2.D2_CF IN ('5102', '5108', '5405', '5403', '5910', '6102', '6108', '6110', '6405', '6403', '6910','5904','6904','5917','6917')
	//	AND SA1.A1_PESSOA <>'F'      
		AND NOT (SA1.A1_EST = 'SC' AND SA1.A1_PESSOA  = 'F')

	ORDER BY
		SD2.D2_PICM, SD2.D2_EMISSAO, SD2.D2_COD
	EndSql  

EndIf

 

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

	//������������������������������������������������������������������������Ŀ
	//�Inicio da impressao do fluxo do relat�rio                               �
	//��������������������������������������������������������������������������
	
	aTotBs := {}
	nTotBs := 0
	nTotIp := 0

	aTotBs05 := {}
	nTotBs05 := 0
	nTotIp05 := 0
	
	oReport:Section(1):Init() 
	(cAlias)->(dbGoTop())
	While !oReport:Cancel() .And. !((cAlias)->(Eof()))        
		oSection1:Cell("dEmis"			):SetValue(dtoc((cAlias)->D2_EMISSAO))
		oSection1:Cell("cDoc"			):SetValue((cAlias)->D2_DOC)
		oSection1:Cell("cCod"			):SetValue((cAlias)->D2_COD)
		oSection1:Cell("cDesc"			):SetValue((cAlias)->B1_DESC)
		oSection1:Cell("cGrTr"			):SetValue((cAlias)->D2_GRTRIB)
		oSection1:Cell("cGrTrCli"		):SetValue((cAlias)->A1_GRPTRIB)
		oSection1:Cell("cCfop"			):SetValue((cAlias)->D2_CF)
		oSection1:Cell("cTes"			):SetValue((cAlias)->D2_TES)
		oSection1:Cell("nQuant"			):SetValue(Transform((cAlias)->D2_QUANT,"@E 99,999.99"))
		oSection1:Cell("nPruni"			):SetValue(Transform((cAlias)->D2_PRCVEN,"@E 99,999.99"))
		oSection1:Cell("nTotal"			):SetValue(Transform((cAlias)->D2_TOTAL,"@E 999,999,999.99"))
		oSection1:Cell("nBasIc"			):SetValue(Transform((cAlias)->D2_BASEICM,"@E 999,999,999.99"))
		oSection1:Cell("nValIc"			):SetValue(Transform((cAlias)->D2_VALICM,"@E 99,999.99"))
		oSection1:Cell("nPerIc"			):SetValue(Transform((cAlias)->D2_PICM,"@E 999.99"))
		oSection1:Cell("nValIp"			):SetValue(Transform((cAlias)->D2_VALIPI,"@E 99,999.99"))
		oSection1:Cell("nPerIp"			):SetValue(Transform((cAlias)->D2_IPI,"@E 999.99"))
		
		//Efetua o totalizador do relatorio
		If(FWCodEmp()=='01')
			nTotBs += (cAlias)->D2_BASEICM
			nTotIp += (cAlias)->D2_VALIPI
			
			nPos := aScan(aTotBs,{|x| x[1] == (cAlias)->D2_PICM}) 
			if empty(nPos)
				aadd(aTotBs,{(cAlias)->D2_PICM, (cAlias)->D2_BASEICM, (cAlias)->D2_VALICM})
			else
				aTotBs[nPos][2] += (cAlias)->D2_BASEICM
				aTotBs[nPos][3] += (cAlias)->D2_VALICM
			endif
		ElseIf(FWCodEmp()=='02')

			If((cAlias)->D2_GRTRIB<>'005')
				nTotBs += (cAlias)->D2_BASEICM
				nTotIp += (cAlias)->D2_VALIPI
				
				nPos := aScan(aTotBs,{|x| x[1] == (cAlias)->D2_PICM}) 
				if empty(nPos)
					aadd(aTotBs,{(cAlias)->D2_PICM, (cAlias)->D2_BASEICM, (cAlias)->D2_VALICM})
				else
					aTotBs[nPos][2] += (cAlias)->D2_BASEICM
					aTotBs[nPos][3] += (cAlias)->D2_VALICM
				endif
			Else
				nTotBs05 += (cAlias)->D2_BASEICM
				nTotIp05 += (cAlias)->D2_VALIPI
				
				nPos := aScan(aTotBs05,{|x| x[1] == (cAlias)->D2_PICM}) 
				if empty(nPos)
					aadd(aTotBs05,{(cAlias)->D2_PICM, (cAlias)->D2_BASEICM, (cAlias)->D2_VALICM})
				else
					aTotBs05[nPos][2] += (cAlias)->D2_BASEICM
					aTotBs05[nPos][3] += (cAlias)->D2_VALICM
				endif
			endif

		EndIF
		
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
   	// oReport:PrintText("   FUNDO PRO EMPREGO R$"+Transform((((nTot1 * 0.4)/100) - ((nTot1 * 0.05)/100) - ((nTot3 * 2)/100))/2,"@E 999,999,999.99"),oReport:Row())
  	//  oReport:PrintText("   FUNDO SOCIAL      R$"+Transform((((nTot1 * 0.4)/100) - ((nTot1 * 0.05)/100) - ((nTot3 * 2)/100))/2,"@E 999,999,999.99"),oReport:Row())
  	oReport:PrintText("   FUNDO SOCIAL      R$"+Transform((((nTot1 * 0.4)/100) - ((nTot3 * 2)/100)),"@E 999,999,999.99"),oReport:Row()) // alterado Thagor
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:ThinLine()

	If(FWCodEmp()=='02')
		If(Len(aTotBs05)>0)
			oReport:ThinLine()
			oReport:Section(1):Finish() 	

			oReport:SkipLine()
			oReport:PrintText("   GRUPO 005 - PRODUTOS IMPORTADOS TTD 409 CARGA MENOS GRAVOSA",oReport:Row())
			oReport:SkipLine()
			oReport:SkipLine()
			oReport:PrintText("   VALOR TOTAL BASE: R$"+Transform(nTotBs05,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("      VALOR TOTAL IPI: R$"+Transform(nTotIp05,"@E 999,999,999.99"),oReport:Row())
			oReport:SkipLine()
			oReport:SkipLine()
			
			nTot105 := 0
			nTot205 := 0
			nTot305 := 0
			nTot405 := 0
			for _x:= 1 to Len(aTotBs05)
				oReport:PrintText("   TOTAL BASE "+str(aTotBs05[_x][1],3)+"%   R$"+Transform(aTotBs05[_x][2],"@E 999,999,999.99"),oReport:Row())
				oReport:PrintText("      TOTAL ICMS "+str(aTotBs05[_x][1],3)+"%   R$"+Transform(aTotBs05[_x][3],"@E 999,999,999.99"),oReport:Row())
				
				//Procura o % de credito referente ao $ de ICMS
				nPCred05 := 0
				nCred05  := 0
				nPos := aScan(aCred05,{|x| x[1] == aTotBs05[_x][1]}) 
				if !empty(nPos)
					nPCred05 := aCred05[nPos][2]
					nCred05  := NoRound(aTotBs05[_x][2] * (aCred05[nPos][2]/100))
				endif
				oReport:PrintText("      TOTAL ICMS "+str(nPCred05,6,2)+"%   R$"+Transform(nCred05,"@E 999,999,999.99"),oReport:Row())
				oReport:PrintText("      SALDO A PAGAR    R$"+Transform(aTotBs05[_x][3] - nCred05,"@E 999,999,999.99"),oReport:Row())
				
				oReport:SkipLine()
				
				nTot105 += aTotBs05[_x][2]
				nTot205 += aTotBs05[_x][3]
				nTot305 += nCred05
				nTot405 += (aTotBs05[_x][3] - nCred05)
			next

			oReport:SkipLine()
			oReport:ThinLine()
			oReport:SkipLine()
			oReport:PrintText("   BASE TOTAL        R$"+Transform(nTot105,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("      ICMS TOTAL        R$"+Transform(nTot205,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("      TOTAL CREDITO        R$"+Transform(nTot305,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("      SALDO TOTAL      R$"+Transform(nTot405,"@E 999,999,999.99"),oReport:Row())
			oReport:SkipLine()

			oReport:SkipLine()
			//oReport:PrintText("   FUNDO DEFESA CIVIL R$"+Transform((nTot1 * 0.05)/100,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("   FUNDO EDUC. SUPERIOR R$"+Transform((nTot305 * 2)/100,"@E 999,999,999.99"),oReport:Row())
			// oReport:PrintText("   FUNDO PRO EMPREGO R$"+Transform((((nTot1 * 0.4)/100) - ((nTot1 * 0.05)/100) - ((nTot3 * 2)/100))/2,"@E 999,999,999.99"),oReport:Row())
			//  oReport:PrintText("   FUNDO SOCIAL      R$"+Transform((((nTot1 * 0.4)/100) - ((nTot1 * 0.05)/100) - ((nTot3 * 2)/100))/2,"@E 999,999,999.99"),oReport:Row())
			oReport:PrintText("   FUNDO SOCIAL      R$"+Transform((((nTot105 * 0.4)/100) - ((nTot305 * 2)/100)),"@E 999,999,999.99"),oReport:Row()) // alterado Thagor
			oReport:SkipLine()
			oReport:SkipLine()
			oReport:ThinLine()
		EndIf
	EndIf

	oReport:EndPage(.T.) 
(cAlias)->(dbCloseArea())
Return()
                     

/*/
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �CriaSX1   � Autor � FABIO SPESSOTTO    � Data �  08/11/10   ���
�������������������������������������������������������������������������͹��
���Descricao �Objetivo desta funcao e verificar se existe o grupo de      ���
���          �perguntas, se nao existir a funcao ira cria-lo.             ���
�������������������������������������������������������������������������͹��
���Uso       �cPerg -> Nome com  grupo de perguntas em quest�o.           ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������/*/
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
Aadd(aRegs,{cPerg,"02","Data at�?"  		 ,"","","mv_ch2","D",08,0,0,"G","" ,"MV_PAR02","",""			,""		,"","",""           ,"" ,"" ,"","","","","","","","","","","","","","","","","","","",""})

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
