#include "rwmake.ch" 
#include "topconn.ch"
User Function VED117()
                                                    
/**********************************************************************************************************************************************************
Data...........: 24.02.2006
Descricao…: PROGRAMA IMPRESSAO DE CODIGO DE BARRAS DE FUNCIONARIOS/PRODUTOS/RECURSOS
***********************************************************************************************************************************************************/

	nLastKey     := 0
	cPerguntas   := .F.
	Public oFont, cCode, cBarraFim
	cBarraImp := space(50)
	nHeight:=15
	lBold:= .F.
	lUnderLine:= .F.
	lPixel:= .T.
	lPrint:=.F.

	oFont9		:= TFont():New( "Arial"       	,,09,,.f.,,,,,.f. )
	oFont92		:= TFont():New( "Arial"       	,,09,,.t.,,,,,.f. )
	oFont10		:= TFont():New( "Arial" 		,,10,,.t.,,,,,.f. )   
	oFont13		:= TFont():New( "Arial"       ,,13,,.t.,,,,,.f. )
	oFont14		:= TFont():New( "Arial"       ,,14,,.t.,,,,,.f. )
	
	if Pergunte("VED117",.T.)
		ImprimeRelacao()
	endif                    

Return

Static Function ImprimeRelacao()
		if MV_PAR01 == 1
			ImprimeFuncionarios()
		  else
		  		if MV_PAR01 == 2
		  			ImprimeRecursos()
		  		  else
		  		  		ImprimeProdutos()
		  		endif
		 endif	
Return                                      

Static Function ImprimeFuncionarios()
	cQry := ""
	cQry += "SELECT RA_MAT, RA_NOME, RA_APELIDO FROM SRA010 "
	cQry += "WHERE D_E_L_E_T_ <> '*' AND RA_DEMISSA = '' "
	cQry += "AND RA_MAT BETWEEN '" + MV_PAR02 + "' AND  '" + MV_PAR03 + "' "
	cQry += "ORDER BY RA_NOME "                                                                       
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	

	TCQUERY cQry NEW ALIAS "QRY"		
	DbSelectArea("QRY")
	 
	nLin   := 150
	nLinb := 0.9
	//****** PREPARANDO IMPRESSÃO
	oPrn := TMSPrinter():New()
	oPrn:Setup()
	oPrn:EndPage()
	
	oPrn:StartPage()
	oPrn:Say(0030, 0850,"Relação de Funcionários",oFont14,100) 		
	nCont := 1
	While !EOF()  
		oPrn:Say(nLin, 0100,"Matr.: " + QRY->RA_MAT,oFont10,100) 	
		oPrn:Say(nLin, 0500,"Nome: " + QRY->RA_NOME,oFont10,100) 	
		MSBAR("CODE128", nLinb , 8.0 ,SUBSTR(QRY->RA_MAT,1,10),oPrn,.f.,NIL,.T.,0.0090,0.45,NIL,oFont13,NIL,LPRINT) //0.012
		oPrn:Box (nLin+089, 0050, nLin+090, 2350) // caixa
		nLin   += 142
		nLinb += 0.6
		nCont += 1
		if nCont > 22
			nCont := 1
			nLin   := 80
			nLinb := 0.6
			oPrn:EndPage()
			oPrn:StartPage()
		endif
		DbSelectArea("QRY")
	 	DbSkip()
	Enddo		
	oPrn:EndPage() 
	oPrn:Preview()
	MS_Flush()	
Return

Static Function ImprimeRecursos()
	cQry := ""
	cQry += "SELECT H1_CODIGO, H1_DESCRI FROM SH1010 "
	cQry += "WHERE D_E_L_E_T_ <> '*' "
	cQry += "AND H1_CODIGO BETWEEN '" + MV_PAR04 + "' AND '" + MV_PAR05 + "' "
	cQry += "ORDER BY H1_DESCRI "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	

	TCQUERY cQry NEW ALIAS "QRY"		
	DbSelectArea("QRY")
	 
	nLin   := 150
	nLinb := 0.9
	//****** PREPARANDO IMPRESSÃO
	oPrn := TMSPrinter():New()
	oPrn:Setup()
	oPrn:EndPage()
	
	oPrn:StartPage()
	oPrn:Say(0030, 0850,"Relação de Recursos",oFont14,100) 		
	nCont := 1
	While !EOF()  
		oPrn:Say(nLin, 0100,"Código: " + QRY->H1_CODIGO,oFont10,100) 	
		oPrn:Say(nLin, 0500,"Descrição: " + SUBSTR(QRY->H1_DESCRI,1,60),oFont10,100) 	
		MSBAR("CODE128", nLinb , 8.0 ,QRY->H1_CODIGO,oPrn,.f.,NIL,.T.,0.0110,0.45,NIL,oFont13,NIL,LPRINT) //0.012
		oPrn:Box (nLin+089, 0050, nLin+090, 2350) // caixa
		nLin   += 142
		nLinb += 0.6
		nCont += 1
		if nCont > 22
			nCont := 1
			nLin   := 80
			nLinb := 0.6
			oPrn:EndPage()
			oPrn:StartPage()
		endif
		DbSelectArea("QRY")
	 	DbSkip()
	Enddo		
	oPrn:EndPage() 
	oPrn:Preview()
	MS_Flush()	
Return

Static Function ImprimeProdutos()
	cQry := ""
	cQry += "SELECT B1_COD, B1_DESC FROM SB1010 "
	cQry += "WHERE D_E_L_E_T_ <> '*' "
	cQry += "AND B1_COD BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "' "
	cQry += "ORDER BY B1_COD "
	
	If Select("QRY") <> 0
		dbSelectArea("QRY")
		dbCloseArea("QRY")
	Endif	
	

	TCQUERY cQry NEW ALIAS "QRY"		
	DbSelectArea("QRY")
	 
	nLin   := 150
	nLinb := 0.9
	//****** PREPARANDO IMPRESSÃO
	oPrn := TMSPrinter():New()
	oPrn:Setup()
	oPrn:EndPage()
	
	oPrn:StartPage()
	oPrn:Say(0030, 0850,"Relação de Produtos",oFont14,100) 		
	nCont := 1
	While !EOF()  
		oPrn:Say(nLin, 0050,"Código: " + QRY->B1_COD,oFont10,100) 	
		oPrn:Say(nLin, 0500,"Descrição: " + SUBSTR(QRY->B1_DESC,1,60),oFont10,100) 	
		MSBAR("CODE128", nLinb , 8.7 ,QRY->B1_COD,oPrn,.f.,NIL,.T.,0.0090,0.45,NIL,oFont13,NIL,LPRINT) //0.012
		oPrn:Box (nLin+089, 0050, nLin+090, 2350) // caixa
		nLin   += 142
		nLinb += 0.6
		nCont += 1
		if nCont > 22
			nCont := 1
			nLin   := 80
			nLinb := 0.6
			oPrn:EndPage()
			oPrn:StartPage()
		endif
		DbSelectArea("QRY")
	 	DbSkip()
	Enddo		
	oPrn:EndPage() 
	oPrn:Preview()
	MS_Flush()	
Return
