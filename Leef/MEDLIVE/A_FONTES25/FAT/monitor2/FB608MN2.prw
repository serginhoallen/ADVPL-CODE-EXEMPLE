#Include "Protheus.ch"

User Function FB608MN2( aDados, nTotal, nMargem, nValMarg, nContrib, nValCont )
	Local oReport := nil
	
	Private _aDados := aClone( aDados )
	Private _nTotal := nTotal
	Private _nMargem := nMargem
	Private _nValMarg := nValMarg
	Private _nContrib := nContrib
	Private _nValCont := nValCont
	
	
	If Empty( AllTrim( _aDados[1][1] ) )
	
		Return
	
	Endif
	
	oReport := ReportDef()
	
	oReport:PrintDialog()

Return

Static Function ReportDef()
	Local oSection1 := nil
	Local oSection2 := nil
	Local oReport := nil
	
	oReport := TReport():New( "FB608FAT", "Monitor de Margens2", ,{|oReport| PrintReport( oReport ) } )
	
	oReport:nFontBody := 7 
	oReport:HideParamPage()	
	oReport:SetTotalInLine(.F.)
	
	oSection1 := TRSection():New( oReport,"View" )
	oSection1:SetTotalInLine( .F. )
	oSection1:SetHeaderPage()
	oSection1:lAutoSize := .T.
	
	TRCell():New( oSection1, "COD"  , , "Codigo", "@!", 25, )
	TRCell():New( oSection1, "LOJA" , , "Loja", "@!",10 )
	TRCell():New( oSection1, "NOME" , , "Nome", "@!",60 )
	TRCell():New( oSection1, "TOTAL", , "Total", "@E 999,999,999.99999", 25 )
	TRCell():New( oSection1, "LUCRO", , "%Lucro", "@E 999.99999", 20 )
	TRCell():New( oSection1, "LVALOR", , "R$Lucro", "@E 999,999,999.99999", 25 )
	TRCell():New( oSection1, "CONTRI", , "%Contribuicao", "@E 999.99999", 20 )
	TRCell():New( oSection1, "CVALOR", , "R$Contribuicao", "@E 999,999,999.99999",25 )
	
	oSection2 := TRSection():New( oReport,"Totais" )
  //oSection2:SetTotalInLine( .. )
	oSection2:SetHeaderSection()
	oSection2:lAutoSize := .T.
	
	TRCell():New( oSection2, "TOTAL", , "Total", "@E 999,999,999.99999", 25 )
	TRCell():New( oSection2, "LUCRO", , "Total %Lucro", "@E 999.99999", 20 )
	TRCell():New( oSection2, "LVALOR", , "Total R$Lucro", "@E 999,999,999.99999", 25 )
	TRCell():New( oSection2, "CONTRI", , "Total %Contribuicao", "@E 999.99999", 20 )
	TRCell():New( oSection2, "CVALOR", , "Total R$Contribuicao", "@E 999,999,999.99999",25 )	

Return oReport

Static Function PrintReport( oReport )
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local nI := 0
		
	oSection1:Init()
	
	For nI := 1 To Len( _aDados ) 
				
		oSection1:Cell( "CODIGO" ):SetValue( _aDados[nI][1] )
		oSection1:Cell( "LOJA" ):SetValue( _aDados[nI][2] )
		oSection1:Cell( "NOME" ):SetValue( _aDados[nI][3] )
		oSection1:Cell( "TOTAL" ):SetValue( _aDados[nI][4] )
		oSection1:Cell( "LUCRO" ):SetValue( _aDados[nI][5] )
		oSection1:Cell( "LVALOR" ):SetValue( _aDados[nI][6] )
		oSection1:Cell( "CONTRI" ):SetValue( _aDados[nI][7] )
		oSection1:Cell( "CVALOR" ):SetValue( _aDados[nI][8] )
		    	
    	oSection1:PrintLine()
       
	Next nI
     
    oSection1:Finish()

	oSection2:Init()

	oSection2:Cell( "TOTAL" ):SetValue( _nTotal )
	oSection2:Cell( "LUCRO" ):SetValue( _nMargem )
	oSection2:Cell( "LVALOR" ):SetValue( _nValMarg )
	oSection2:Cell( "CONTRI" ):SetValue( _nContrib )
	oSection2:Cell( "CVALOR" ):SetValue( _nValCont )
		    	
    oSection2:PrintLine()

     
    oSection2:Finish()     

Return

