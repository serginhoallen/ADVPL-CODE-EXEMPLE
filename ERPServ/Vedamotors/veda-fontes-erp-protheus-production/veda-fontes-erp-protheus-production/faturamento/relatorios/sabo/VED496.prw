#include "protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc} nomeFunction
(Rotina responsavel por gerar o packing list da empresa Sabó)
@type user function
@author Willian Wamser
@since 31/10/2024
@version 1.0.0
/*/

User Function VED496()
	**********************
	Local oReport
	Local cPerg	:= 'VED496'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
	Local oReport

	Local oSection1
	Local oSection2

	oReport := TReport():New('VED496',"Packing List Sabo",,{|oReport| PrintReport(oReport)},"Packing List Sabo")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Dados",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

//monta opção sintetico
	TRCell():New(oSection1,"Z06_PALLET"		,"QRY","Pallet"	   		    ,,5,.F.,/*{|| code-block de impressao }*/)
	
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

	oSection2 := TRSection():New(oReport,"Testes",{"QRY2"},/*Ordem*/)

	TRCell():New(oSection2,"Z06_PRODUT"			,"QRY2","Código"	   		    	    ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"QTDE_CAIXA"		    ,"QRY2","Qtde. Caixa"	   		        ,"@E 99,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection2,"B5_EAN14"		    ,"QRY2","Qtde. Padrão"	   		        ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"Z06_QTLIB"		    ,"QRY2","Qtde. Total"	   		        ,"@E 999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    
	oSection2:SetTotalInLine(.F.)
	oSection2:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1) //PASSO A PRIMEIRA SESSÃO PARA A VARIAVEL oSection1
	Local oSection2 := oReport:Section(2)
	Local cQuery:=""
	Local cQuery2:=""

	cQuery+=" SELECT "
    cQuery+="   Z06_PALLET "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z06")+" Z06 "
    
    cQuery+=" 	INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
    cQuery+=" 		B1_COD=Z06_PRODUT AND SB1.D_E_L_E_T_<>'*' AND B1_FILIAL='"+xFilial("SB1")+"' "
    
    cQuery+=" 	LEFT JOIN "+RetSqlName("SB5")+" SB5 ON "
    cQuery+=" 		B5_COD = B1_COD AND B5_FILIAL = B1_FILIAL AND SB5.D_E_L_E_T_<>'*' AND B5_FILIAL='"+xFilial("SB5")+"'"
       
    cQuery+=" WHERE "
    cQuery+="  Z06.D_E_L_E_T_<>'*' "
    cQuery+="  AND Z06_NF in ('"+Alltrim(mv_par01)+"') "
    cQuery+="  AND Z06_FILIAL='"+xFilial("Z06")+"'"
    
    cQuery+=" GROUP BY "
    cQuery+="  Z06_PALLET "
    
    cQuery+=" ORDER BY  "
    cQuery+="  Z06_PALLET "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

	//seta os campos sinteticos

	TCSetField("QRY","Z06_PALLET","C")

	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()
	While QRY->(!Eof()).AND. QRY->(!BOF())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		cQuebra := ''

		oReport:SetMeter(RecCount())

		cQuebra := ""

		cQuery2:=""
    
        cQuery2+="  SELECT "
        cQuery2+="       Z06_PRODUT,"
		cQuery2+=" 		 Z06_QTLIB,"
		cQuery2+=" 		  (Z06_QTLIB/
		cQuery2+=" 		  (CASE 
		cQuery2+=" 		  WHEN B5_EAN141B = 2 THEN B5_EAN141
		cQuery2+=" 		  WHEN B5_EAN142B = 2 THEN B5_EAN142
		cQuery2+=" 		  WHEN B5_EAN143B = 2 THEN B5_EAN143
		cQuery2+=" 		  WHEN B5_EAN144B = 2 THEN B5_EAN144
		cQuery2+=" 		  WHEN B5_EAN145B = 2 THEN B5_EAN145
		cQuery2+=" 		  WHEN B5_EAN146B = 2 THEN B5_EAN146
		cQuery2+=" 		  WHEN B5_EAN147B = 2 THEN B5_EAN147
		cQuery2+=" 		  WHEN B5_EAN148B = 2 THEN B5_EAN148
		cQuery2+=" 		  END)) QTDE_CAIXA,"
		cQuery2+=" 		  (CASE 
		cQuery2+=" 		  WHEN B5_EAN141B = 2 THEN B5_EAN141
		cQuery2+=" 		  WHEN B5_EAN142B = 2 THEN B5_EAN142
		cQuery2+=" 		  WHEN B5_EAN143B = 2 THEN B5_EAN143
		cQuery2+=" 		  WHEN B5_EAN144B = 2 THEN B5_EAN144
		cQuery2+=" 		  WHEN B5_EAN145B = 2 THEN B5_EAN145
		cQuery2+=" 		  WHEN B5_EAN146B = 2 THEN B5_EAN146
		cQuery2+=" 		  WHEN B5_EAN147B = 2 THEN B5_EAN147
		cQuery2+=" 		  WHEN B5_EAN148B = 2 THEN B5_EAN148
		cQuery2+=" 		  END) B5_EAN14
        cQuery2+="   FROM "
        cQuery2+="    "+RetSqlName("Z06")+" Z06"
        
        cQuery2+="   	INNER JOIN "+RetSqlName("SB1")+" SB1 ON "
        cQuery2+="   		SB1.B1_COD=Z06.Z06_PRODUT AND SB1.D_E_L_E_T_<>'*' "
        
        cQuery2+="   	LEFT JOIN "+RetSqlName("SB5")+" SB5 ON "
        cQuery2+="   		SB5.B5_COD = SB1.B1_COD AND SB5.B5_FILIAL = SB1.B1_FILIAL "
        
        cQuery2+="   	INNER JOIN "+RetSqlName("SC5")+" SC5 ON "
        cQuery2+="   		C5_NUM = Z06_PEDIDO AND SC5.D_E_L_E_T_<>'*' AND C5_FILIAL = Z06_FILIAL "
        
        cQuery2+="   WHERE "
        cQuery2+="    Z06.D_E_L_E_T_<>'*' "
        cQuery2+="    AND Z06_NF in ('"+AllTrim(mv_par01)+"') "
        cQuery2+="    AND Z06_FILIAL='"+xFilial("Z06")+"' "
        cQuery2+="    AND Z06_PALLET='"+cValToChar(QRY->Z06_PALLET)+"' "
                
        cQuery2+="   GROUP BY "
        cQuery2+="    Z06_PALLET,Z06_PRODUT,Z06_QTLIB,B5_EAN141,B5_EAN141B,B5_EAN142B,"
 		cQuery2+="	  B5_EAN143B,B5_EAN144B,B5_EAN145B,B5_EAN146B,B5_EAN147B,B5_EAN148B,"
 		cQuery2+="    B5_EAN141,B5_EAN142,B5_EAN143,B5_EAN144,B5_EAN145,B5_EAN146,B5_EAN147,B5_EAN148 "
        
        cQuery2+="   ORDER BY "
        cQuery2+="    Z06_PALLET,Z06_PRODUT "

		If Select("QRY2") > 0
			dbSelectARea("QRY2")
			dbCloseArea()
		Endif

		cQuery2 := ChangeQuery(cQuery2)
		TCQUERY cQuery2 NEW ALIAS "QRY2"

		oSection2:Init()

		TCSetField("QRY2","Z06_PRODUT","C")
        TCSetField("QRY2","QTDE_CAIXA","C")
		TCSetField("QRY2","B5_EAN14","C")
		TCSetField("QRY2","Z06_QTLIB","C")

		While QRY2->(!Eof())
			//coloca os registros na tela

			If oReport:Cancel()
				Exit
			ENDIF

			oSection2:PrintLine()

			QRY2->(dbSkip())

		EndDo
		
		oSection2:Finish()

		QRY->(dbSkip())
		//oReport:EvalBreak(.T.,.T.,oSection2)

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
	U_XPutSx1(cPerg,"01","Nota"	 	 	,"","","mv_ch1","C",6,0,1,"G","","SD1","","","mv_par01","","","","","","","","","","","","","","","","",{"Número da nota"},{""},{""})
	
Return
