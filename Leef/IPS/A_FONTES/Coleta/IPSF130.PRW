#INCLUDE "Protheus.ch"
#DEFINE CRLF ( chr(13)+chr(10) )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ IPSF110  º Autor ³ Fabio Briddi       º Data ³  28/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta Certificados de Coletados                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IPS - ndustria Petroquimica do Sul                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSF130()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Private aSays     := {}
	Private aButtons  := {}
	Private cCadastro := "Consulta de Certificados de Coletados"
	Private nOpca     := 0
	Private cPerg	:= PADR("PSC130N2",10)
	Public _oCDExcelApp_
	
	//..  Grupo Ordem Perguntas                      Var     Tip Tm  Dc    GSC Vl F3           Variavel  01 02 03 04 05
	PutSx1(cPerg,"01","Do Certificado .....:","","","mv_ch1","C",006,00,00,"G","","ZF7","","","MV_PAR01","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"02","Até Certificado ....:","","","mv_ch2","C",006,00,00,"G","","ZF7","","","MV_PAR02","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"03","Data De ............:","","","mv_ch3","D",008,00,00,"G","",""   ,"","","MV_PAR03","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"04","Data Até ...........:","","","mv_ch4","D",008,00,00,"G","",""   ,"","","MV_PAR04","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"05","Do Motorista .......:","","","mv_ch5","C",006,00,00,"G","","FORIPS","","","MV_PAR05","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"06","Até Motorista ......:","","","mv_ch6","C",006,00,00,"G","","FORIPS","","","MV_PAR06","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"07","Da Transportadora...:","","","mv_ch7","C",006,00,00,"G","","SA4","","","MV_PAR07","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"08","Até Transportadora..:","","","mv_ch8","C",006,00,00,"G","","SA4","","","MV_PAR08","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"09","Ordem por...........:","","","mv_ch9","N",001,00,00,"C","",""   ,"","","MV_PAR09","Motorista","","","","","Transportador","","","","","Produto","","","","","Estado","","","","","Municipio","","","","","","","","","","","","")		
	PutSx1(cPerg,"10","Do Fornecedor Oleo..:","","","mv_cha","C",006,00,00,"G","","FORLOG","","","MV_PAR10","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"11","Até Fornecedor Oleo.:","","","mv_chb","C",006,00,00,"G","","FORLOG","","","MV_PAR11","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"12","Do Estado ..........:","","","mv_chc","C",002,00,00,"G","","12 ","","","MV_PAR12","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"13","Até o Estado .......:","","","mv_chd","C",002,00,00,"G","","12 ","","","MV_PAR13","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"14","Do Municipio........:","","","mv_che","C",007,00,00,"G","","ZF3","","","MV_PAR14","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"15","Até o Municipio.....:","","","mv_chf","C",007,00,00,"G","","ZF3","","","MV_PAR15","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"16","CGC Fornec De ......:","","","mv_chg","C",014,00,00,"G","","SA2002","","","MV_PAR16","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"17","CGC Fornec Até .....:","","","mv_chh","C",014,00,00,"G","","SA2002","","","MV_PAR17","","","","","","","","","","","","","","","","","")

	If !Pergunte(cPerg,.T.)
		Return
	EndIf

	aAdd(aSays,OemToAnsi(' Este programa tem como objetivo gerar uma interface grafica, ') )
	aAdd(aSays,OemToAnsi(' mostrando os Certificados Coletados por Motorista e Geral.') )
	
	aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )               
	
	FormBatch( cCadastro, aSays, aButtons )
	
	If nOpca == 1
		Processa  ({|| U_IPS130C() }, 'Consultando...')
	Endif
	
Return

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/

User Function IPS130C()

	Local 	oDlgAlt
	Local 	cTitulo  := "Consulta Certificados Coletados"
	Private oLbx  
	Private aProd    := {}
	
	cQuery := "SELECT ZF5_CODMOT, ZF5_NOMMOT, ZF5_CODTRA, ZF5_NOMTRA, ZF5_PLVEIC, "	
	cQuery += "       ZF6_CERTIF, ZF6_DESPRO, ZF5_DTSAID, ZF6_DATA, ZF6_QTDE, ZF6_TOTAL, ZF6_NOMFOR,    "
	cQuery += "       ZF6_NOMMUN, ZF6_UF, ZF6_SELECA, ZF6_CODPRO,ZF6_COLETA,ZF6_NF,ZF6_CODFOR,ZF6_CNPJ  "
	cQuery += "FROM " + RetSqlName("ZF5") + " ZF5, "
	cQuery +=           RetSqlName("ZF6") + " ZF6 "
	cQuery += "WHERE ZF5_FILIAL       = '" + xFilial("ZF5") + "' "
	cQuery += "AND   ZF5_CODMOT      >= '" +      MV_PAR05  + "' "
	cQuery += "AND   ZF5_CODMOT      <= '" +      MV_PAR06  + "' "
	cQuery += "AND   ZF5_CODTRA      >= '" +      MV_PAR07  + "' "
	cQuery += "AND   ZF5_CODTRA      <= '" +      MV_PAR08  + "' "
	cQuery += "AND   ZF5.D_E_L_E_T_   = ' ' "
	cQuery += "AND   ZF6_FILIAL       = '" + xFilial("ZF6") + "' "
	cQuery += "AND   ZF6_COLETA       = ZF5_COLETA "
	cQuery += "AND   ZF6_CERTIF      >= '" +      MV_PAR01  + "' "
	cQuery += "AND   ZF6_CERTIF      <= '" +      MV_PAR02  + "' "
	cQuery += "AND   ZF5_DTSAID        >= '" + DToS(MV_PAR03) + "' "
	cQuery += "AND   ZF5_DTSAID        <= '" + DToS(MV_PAR04) + "' "   
	cQuery += "AND   ZF6_CODFOR      >= '" +      MV_PAR10  + "' "
	cQuery += "AND   ZF6_CODFOR      <= '" +      MV_PAR11  + "' "
	cQuery += "AND   ZF6_UF          >= '" +      MV_PAR12  + "' "
	cQuery += "AND   ZF6_UF          <= '" +      MV_PAR13  + "' "
	cQuery += "AND   ZF6_CODMUN      >= '" +      MV_PAR14  + "' "
	cQuery += "AND   ZF6_CODMUN      <= '" +      MV_PAR15  + "' "
	
	cQuery += "AND   ZF6_CNPJ        >= '" +      MV_PAR16  + "' " 	// <--- Filtro novo - 16/12/2015				
	cQuery += "AND   ZF6_CNPJ        <= '" +      MV_PAR17  + "' "
	
	cQuery += "AND   ZF6_STATUS       = 'S' " 
	cQuery += "AND   ZF6.D_E_L_E_T_   = ' ' "
	IF MV_PAR09 == 1
		cQuery += "ORDER BY ZF5_CODMOT, ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 2
		cQuery += "ORDER BY ZF5_CODTRA, ZF5_DTSAID, ZF6_CERTIF "
	ELSEIF MV_PAR09 == 3
		cQuery += "ORDER BY ZF5_CODPRO, ZF5_DTSAID, ZF6_CERTIF "		
	ELSEIF MV_PAR09 == 4
		cQuery += "ORDER BY ZF6_UF    , ZF5_DTSAID, ZF6_CERTIF "		
	ELSEIF MV_PAR09 == 5
		cQuery += "ORDER BY ZF6_NOMMUN, ZF5_DTSAID, ZF6_CERTIF "		
	ENDIF 
	cQuery := ChangeQuery(cQuery)
	MemoWrite("IPSF130.SQL",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB01",.F.,.T.)
	
	TcSetField("TRB01", "ZF5_DTSAID", "D")
	TcSetField("TRB01", "ZF6_DATA", "D")
	
	DbSelectArea("TRB01")
	Count To nRecno
	DbGotop()
	
	ProcRegua(nRecno)
	
	aList := {}
	If !Eof()
		***********************
		//Seleção por motorista
		***********************
		IF MV_PAR09 == 1
	
			cMotAnt := TRB01->ZF5_CODMOT
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				
				IncProc()     
                
				
				If TRB01->ZF5_CODMOT <> cMotAnt
					AAdd(aList,{"","Total Motorista","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})
					          // 1    2              3                4                                  5                            6  7  8  9  10 11 12 13
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","","","",""})
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF5_CODMOT
				EndIf                                            
				
				AAdd(aList,{IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF ) ,;      //1
							TRB01->ZF6_DESPRO,;                                                      //2
							DToC(TRB01->ZF6_DATA),;												 //3	
							TransForm(TRB01->ZF6_QTDE,"@E 999,999,999.99"),;                         //4   	
							TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;                        //5
							TRB01->ZF5_NOMMOT,;                                                     //6
							TRB01->ZF6_NOMFOR,;                                                     //7
							TransForm( TRB01->ZF6_CNPJ , If( Len(TRB01->ZF6_CNPJ) == 14 , "@R 99.999.999/9999-99", "@R 999.999.999-99" )  ) ,;//8
							TRB01->ZF6_NOMMUN,;														//9	
							TRB01->ZF6_UF,;                                                         //10
							TRB01->ZF6_COLETA,;                                                     //11
							TRB01->ZF5_CODTRA,;                                                     //12
							TRB01->ZF5_NOMTRA ,;                                                     //13
							TRB01->ZF5_PLVEIC  })                                                     //14
	
				nQtdMot += TRB01->ZF6_QTDE
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				
				DbSelectArea("TRB01")
				DbSkip()
			EndDo
			AAdd(aList,{"","Total Motorista","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})         
			          // 1    2              3                4                                  5                            6  7  8  9  10 11 12 13			
			AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","","","",""})
			AAdd(aList,{"","Total Geral"    ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","","","",""})
		
		****************************
		//Seleção por Transportadora
		****************************
		ElseIF MV_PAR09 == 2
		
			cTraAnt := TRB01->ZF5_CODTRA
			nQtdTot := 0
			nVlrTot := 0
			nQtdTra := 0
			nVlrTra := 0
			Do While !Eof()
				IncProc()                     
				
				
				If TRB01->ZF5_CODTRA <> cTraAnt
					AAdd(aList,{"","Total Tranportadora","",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","","","",""})
							  // 1    2                  3                4                                  5                            6  7  8  9  10 11 12 13								
					AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","","","",""})                                 
							  // 1    2               3                4                                  5                            6  7  8  9  10 11 12 13								
					nQtdTra := nVlrTra := 0
					cTraAnt := TRB01->ZF5_CODTRA
				EndIf

				AAdd(aList,{IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF ) ,;      //1
							TRB01->ZF6_DESPRO,;                                                      //2
							DToC(TRB01->ZF6_DATA),;												 //3	
							TransForm(TRB01->ZF6_QTDE,"@E 999,999,999.99"),;                         //4   	
							TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;                        //5
							TRB01->ZF5_NOMMOT,;                                                     //6
							TRB01->ZF6_NOMFOR,;                                                     //7
							TransForm( TRB01->ZF6_CNPJ , If( Len(TRB01->ZF6_CNPJ) == 14 , "@R 99.999.999/9999-99", "@R 999.999.999-99" )  ) ,;//8
							TRB01->ZF6_NOMMUN,;														//9	
							TRB01->ZF6_UF,;                                                         //10
							TRB01->ZF6_COLETA,;                                                     //11
							TRB01->ZF5_CODTRA,;                                                     //12
							TRB01->ZF5_NOMTRA,;                                                     //13
							TRB01->ZF5_PLVEIC  })                                                     //14
							
				nQtdTra += TRB01->ZF6_QTDE
				nVlrTra += TRB01->ZF6_TOTAL
				nQtdTot += TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				DbSelectArea("TRB01")
				DbSkip()
			EndDo      
			AAdd(aList,{"","Total Transportadora","",TransForm(nQtdTra,"@E 999,999,999.99"),TransForm(nVlrTra,"@E 999,999,999.99"),"","","","","","","","",""})
					  // 1    2                   3                4                                  5                             6  7  8  9 10 11 12 13								
			AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","","","",""})

			AAdd(aList,{"","Total Geral"    ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","","","",""})

		*********************
		//Seleção por Produto
		*********************
		ElseIF MV_PAR09 == 3
		
			cPROAnt := TRB01->ZF6_CODPRO
			nQtdTot := 0
			nVlrTot := 0
			nQtdPRO := 0
			nVlrPRO := 0
			Do While !Eof()
				IncProc()
				
				If TRB01->ZF6_CODPRO <> cPROAnt
					AAdd(aList,{"","Total Produto","",TransForm(nQtdPRO,"@E 999,999,999.99"),TransForm(nVlrPRO,"@E 999,999,999.99"),"","","","","","" ,"","",""}) 
					          // 1    2            3                4                                  5                            6  7  8  9  10  11 12 13
					AAdd(aList,{"",""             ,"",""                                    ,""                                    ,"","","","","","","","",""})
					          // 1    2            3                4                                  5                            6  7  8  9  10  11 12 13
					nQtdPRO := nVlrPRO := 0
					cPROAnt := TRB01->ZF6_CODPRO
				EndIf
				
				AAdd(aList,{IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF ) ,;      //1
							TRB01->ZF6_DESPRO,;                                                      //2
							DToC(TRB01->ZF6_DATA),;												 //3	
							TransForm(TRB01->ZF6_QTDE,"@E 999,999,999.99"),;                         //4   	
							TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;                        //5
							TRB01->ZF5_NOMMOT,;                                                     //6
							TRB01->ZF6_NOMFOR,;                                                     //7
							TransForm( TRB01->ZF6_CNPJ , If( Len(TRB01->ZF6_CNPJ) == 14 , "@R 99.999.999/9999-99", "@R 999.999.999-99" )  ) ,;//8
							TRB01->ZF6_NOMMUN,;														//9	
							TRB01->ZF6_UF,;                                                         //10
							TRB01->ZF6_COLETA,;                                                     //11
							TRB01->ZF5_CODTRA,;                                                     //12
							TRB01->ZF5_NOMTRA,;                                                     //13
							TRB01->ZF5_PLVEIC  })                                                     //14
							
				nQtdPRO += TRB01->ZF6_QTDE
				nVlrPRO += TRB01->ZF6_TOTAL
				nQtdTot += TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
	
				// Agrupa pelo tipo de Produto
				cTpProd := Posicione( "SB1",1, xfilial("SB1") + TRB01->ZF6_CODPRO , "B1_AUTOIND" )
				
	            cTpProd := If( cTpProd == "B" , "O" , cTpProd )
	             
				nPos := aScan(aProd,{|x| x[1]== cTpProd })               
				If nPos <= 0				
					aAdd( aProd , { cTpProd , 0 } )
					nPos := Len( aProd )
				EndIf
			    aProd[nPos,2] += TRB01->ZF6_QTDE
				
				DbSelectArea("TRB01")
				DbSkip()
			EndDo      
			
			AAdd(aList,{"","Total Produto","",TransForm(nQtdPRO,"@E 999,999,999.99"),TransForm(nVlrPRO,"@E 999,999,999.99"),"","","","","","","","",""})
			          // 1    2            3                4                                  5                            6  7  8  9  10 11 12 13
			AAdd(aList,{"",""             ,"",""                                    ,""                                    ,"","","","","","","","",""})
			          // 1    2            3                4                                  5                            6  7  8  9  10 11 12 13
			AAdd(aList,{"","Total Geral"  ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","","","",""})
			          // 1    2            3                4                                  5                            6  7  8  9  10 11 12 13
         	
         	For nI := 1 To Len( aProd )
         	    
         	    If nI == 1
	         	    AAdd(aList,{"",""             ,"",""                                    ,""                                    ,"","","","","","","","",""})                       
   	    			          // 1    2            3                4                                  5                            6  7  8  9  10 11 12 13
    			EndIf     		
         	
         		cDesc := If( aProd[nI,1] == "A" , "Oleo Automotivo" , If( aProd[nI,1] == "I" , "Oleo Industrial" , "Outros" ))
         		
				AAdd(aList,{"",cDesc   ,"",TransForm(aProd[nI,2],"@E 999,999,999.99"),"","","","","","","","","",""})
				          // 1    2     3                4                            5  6  7  8  9  10 11 12 13
				
            Next
                            
        **** por estado
		ElseIf MV_PAR09 == 4
	
			cMotAnt := TRB01->ZF6_UF
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				IncProc()
				
				If TRB01->ZF6_UF <> cMotAnt
					AAdd(aList,{"","Total do Estado","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})
					          // 1    2              3                4                                  5                            6  7  8  9  10 11 12 13
					AAdd(aList,{"",""              ,"",""                                    ,""                                    ,"","","","","","","","",""})
					          // 1    2              3                4                                  5                            6  7  8  9  10 11 12 13
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF6_UF
				EndIf

				AAdd(aList,{IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF ) ,;      //1
							TRB01->ZF6_DESPRO,;                                                      //2
							DToC(TRB01->ZF6_DATA),;												 //3	
							TransForm(TRB01->ZF6_QTDE,"@E 999,999,999.99"),;                         //4   	
							TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;                        //5
							TRB01->ZF5_NOMMOT,;                                                     //6
							TRB01->ZF6_NOMFOR,;                                                     //7
							TransForm( TRB01->ZF6_CNPJ , If( Len(TRB01->ZF6_CNPJ) == 14 , "@R 99.999.999/9999-99", "@R 999.999.999-99" )  ) ,;//8
							TRB01->ZF6_NOMMUN,;														//9	
							TRB01->ZF6_UF,;                                                         //10
							TRB01->ZF6_COLETA,;                                                     //11
							TRB01->ZF5_CODTRA,;                                                     //12
							TRB01->ZF5_NOMTRA,;                                                     //13
							TRB01->ZF5_PLVEIC  })                                                     //14
	
				nQtdMot += TRB01->ZF6_QTDE
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				DbSelectArea("TRB01")
				DbSkip()
			EndDo
			AAdd(aList,{"","Total do Estado ","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})
			          // 1    2               3                4                                  5                            6  7  8  9  10 11 12 13
			AAdd(aList,{"",""               ,"",""                                    ,""                                    ,"","","","","","","","",""})
			          // 1    2               3                4                                  5                            6  7  8  9  10 11 12 13 
			AAdd(aList,{"","Total Geral"   ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","","","",""})
			          // 1    2              3                4                                  5                            6  7  8  9  10 11 12 13


        **** por municipio
		ElseIf MV_PAR09 == 5
	
			cMotAnt := TRB01->ZF6_NOMMUN
			nQtdTot := 0
			nVlrTot := 0
			nQtdMot := 0
			nVlrMot := 0
			Do While !Eof()
				IncProc()
				
				If TRB01->ZF6_NOMMUN <> cMotAnt
					AAdd(aList,{"","Total do Municipio","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})
					          // 1    2                 3                4                                  5                            6  7  8  9  10 11 12 13
					AAdd(aList,{"",""                  ,"",""                                    ,""                                    ,"","","","","","","","",""})
					          // 1    2                 3                4                                  5                            6  7  8  9  10 11 12 13
					nQtdMot := nVlrMot := 0
					cMotAnt := TRB01->ZF6_NOMMUN
				EndIf

				AAdd(aList,{IF(Empty(TRB01->ZF6_CERTIF) , TRB01->ZF6_NF ,TRB01->ZF6_CERTIF ) ,;      //1
							TRB01->ZF6_DESPRO,;                                                      //2
							DToC(TRB01->ZF6_DATA),;												 //3	
							TransForm(TRB01->ZF6_QTDE,"@E 999,999,999.99"),;                         //4   	
							TransForm(TRB01->ZF6_TOTAL,"@E 999,999,999.99"),;                        //5
							TRB01->ZF5_NOMMOT,;                                                     //6
							TRB01->ZF6_NOMFOR,;                                                     //7
							TransForm( TRB01->ZF6_CNPJ , If( Len(TRB01->ZF6_CNPJ) == 14 , "@R 99.999.999/9999-99", "@R 999.999.999-99" )  ) ,;//8
							TRB01->ZF6_NOMMUN,;														//9	
							TRB01->ZF6_UF,;                                                         //10
							TRB01->ZF6_COLETA,;                                                     //11
							TRB01->ZF5_CODTRA,;                                                     //12
							TRB01->ZF5_NOMTRA,;                                                     //13
							TRB01->ZF5_PLVEIC  })                                                     //14
							
				nQtdMot += TRB01->ZF6_QTDE
				nVlrMot += TRB01->ZF6_TOTAL
				nQtdTot += TRB01->ZF6_QTDE
				nVlrTot += TRB01->ZF6_TOTAL
				DbSelectArea("TRB01")
				DbSkip()
			EndDo
			AAdd(aList,{"","Total do Municipio ","",TransForm(nQtdMot,"@E 999,999,999.99"),TransForm(nVlrMot,"@E 999,999,999.99"),"","","","","","","","",""})     
			          // 1    2                  3                4                                  5                            6  7  8  9  10 11 12 13
			AAdd(aList,{"",""                ,"",""                                    ,""                                    ,"","","","","","","","",""})
			          // 1    2                3               4                                  5                            6  7  8  9  10 11 12 13
			AAdd(aList,{"","Total Geral"     ,"",TransForm(nQtdTot,"@E 999,999,999.99"),TransForm(nVlrTot,"@E 999,999,999.99"),"","","","","","","","",""})
			          // 1    2               3                4                                  5                            6  7  8  9  10 11 12 13
		EndIf	

	Else
		Iw_MsgBox("Não há Dados para esta Seleção","","INFO")
		DbCloseArea()
		Return
	EndIf
	DbCloseArea()
	
	If Len( aList ) <= 0
		Iw_MsgBox("Não há Dados para esta Seleção","","INFO")
		Return
	EndIf
	
	Define MsDialog oDlgAlt Title cTitulo From 0,0 To 560,1000 Pixel of oMainWnd
	   
		@ 255,190 	Button "Ok"                    Size 060,15 Of oDlgAlt Pixel Action(lOk:=.T. ,oDlgAlt:End())
		@ 255,260 	Button "Imprime"               Size 060,15 Of oDlgAlt Pixel Action(U_Imprime(aList),oDlgAlt:End())
		@ 255,340 	Button "Exp Excel"             Size 060,15 Of oDlgAlt Pixel Action(U_ExpExcel(aList),oDlgAlt:End())
		
		@ 010,010 	ListBox oLbx;
					Fields 	Header 	"Certificado/Nf",;
									"Produto",;
									"Data",;
									"Qtde",;
									"Valor",;
									"Motorista",;
									"Fornecedor",;
									"CNPJ/CPF",;
									"Cidade",;
									"UF",;
									"Num Coleta",;
									"Cod Transp",;
									"Nome Trans",;
									"Placa",;
					Size 	480,220;
					Of 		oDlgAlt;
					Pixel
		
		oLbx:SetArray( aList )
		oLbx:Align := 3
	
		oLbx:bLine := {|| {	AllTrim(aList[oLbx:nAt,01]),;
							AllTrim(aList[oLbx:nAt,02]),;
							AllTrim(aList[oLbx:nAt,03]),;
							AllTrim(aList[oLbx:nAt,04]),;
							AllTrim(aList[oLbx:nAt,05]),;
							AllTrim(aList[oLbx:nAt,06]),;
							AllTrim(aList[oLbx:nAt,07]),;
							AllTrim(aList[oLbx:nAt,08]),;
							AllTrim(aList[oLbx:nAt,09]),;
							AllTrim(aList[oLbx:nAt,10]),;
							AllTrim(aList[oLbx:nAt,11]),;
							AllTrim(aList[oLbx:nAt,12]),;
							AllTrim(aList[oLbx:nAt,13]),;
							AllTrim(aList[oLbx:nAt,14]) }}
	
	Activate MsDialog oDlgAlt Centered

Return()

/*
---------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IPSF130   ºAutor  ³Microsiga           º Data ³  12/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Imprime(aList)

//VARIAVEIS DO LAYOUT
LOCAL nLININI 	:= 100
LOCAL nCOLINI 	:= 100
LOCAL nLINFIM 	:= 2200
LOCAL nCOLFIM 	:= 3300

//FONTES DO LAYOUT
Private oFont8n  	:= TFont():New("Arial"			,9,08,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont8		:= TFont():New("Arial"			,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont9n  	:= TFont():New("Arial"			,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont9		:= TFont():New("Arial"			,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont10n 	:= TFont():New("Arial"			,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont10  	:= TFont():New("Arial"			,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont11n 	:= TFont():New("Arial"			,9,11,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont11  	:= TFont():New("Arial"			,9,11,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont12n 	:= TFont():New("Arial"			,9,12,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont12  	:= TFont():New("Arial"			,9,12,.T.,.F.,5,.T.,5,.T.,.F.)
Private oFont14n 	:= TFont():New("Arial"			,9,14,.T.,.T.,5,.T.,5,.T.,.F.)
Private oFont14  	:= TFont():New("Arial"			,9,14,.T.,.F.,5,.T.,5,.T.,.F.) 
Private oLuci10		:= TFont():New("Lucida Console"	,9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Private oLuci10n	:= TFont():New("Lucida Console"	,9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Private oLuci09		:= TFont():New("Lucida Console"	,9,09,.T.,.F.,5,.T.,5,.T.,.F.)
Private oLuci09n	:= TFont():New("Lucida Console"	,9,09,.T.,.T.,5,.T.,5,.T.,.F.)
Private oLuci08		:= TFont():New("Lucida Console"	,9,08,.T.,.F.,5,.T.,5,.T.,.F.)
Private oLuci08n	:= TFont():New("Lucida Console"	,9,08,.T.,.T.,5,.T.,5,.T.,.F.)



PRIVATE nLIN 		:= 100	
PRIVATE nPAG		:= 1
PRIVATE cREPTITLE	:= ""
PRIVATE cBITMAP 	:= "IPSLOGO.bmp"

cREPTITLE := "CONTRL. DE REC. DE ÓLEO DA COL.:"     

oPrint:=TMSPrinter():New( "CONTROLE" )
oPrint:SetLandscape() //SetPortrait()	//
oPRINT:STARTPAGE()
CABEC(nPag)

For nC := 1 To Len(aList)
	
	IF nLIN >= 2000
	    nPag += 1
		CABEC(nPag)
	ENDIF

	**************************************************************
	//Uso esta condição para imprimir em Negrito os valores totais
	**************************************************************
	IF	"Total" $ aLIST[nC,02]
		//oPrint:SAY	(nLIN,0100, aLIST[nC,01] ,oFONT8)
		oPrint:SAY	(nLIN,0225, SUBSTR(aLIST[nC,02],1,30) ,oFONT8n)
		//oPrint:SAY	(nLIN,0700, aLIST[nC,03] ,oFONT8)
		oPrint:SAY	(nLIN,0725, aLIST[nC,04] ,oLUCI08n)
		oPrint:SAY	(nLIN,0925, aLIST[nC,05] ,oLUCI08n)
		//oPrint:SAY	(nLIN,1300, SUBSTR(aLIST[nC,06],1,30) ,oFONT8)
		//oPrint:SAY	(nLIN,1850, SUBSTR(aLIST[nC,07],1,30) ,oFONT8)
		//oPrint:SAY	(nLIN,2450, aLIST[nC,09] ,oFONT8)
		//oPrint:SAY	(nLIN,2750, aLIST[nC,10] ,oFONT8)
		//oPrint:SAY	(nLIN,2800, aLIST[nC,10] ,oFONT8)
		//oPrint:SAY	(nLIN,2900, aLIST[nC,11] ,oFONT8)
		//oPrint:SAY	(nLIN,2800, SUBSTR(aLIST[nC,13],1,30) ,oFONT8)
		nLIN := nLIN+50
	ELSE
		oPrint:SAY	(nLIN,0100, aLIST[nC,01] ,oFONT8)
		oPrint:SAY	(nLIN,0225, SUBSTR(aLIST[nC,02],1,25) ,oFONT8)
		oPrint:SAY	(nLIN,0650, aLIST[nC,03] ,oFONT8)
		oPrint:SAY	(nLIN,0750, aLIST[nC,04] ,oLUCI08)
		oPrint:SAY	(nLIN,0950, aLIST[nC,05] ,oLUCI08)
		oPrint:SAY	(nLIN,1250, SUBSTR(aLIST[nC,06],1,25) ,oFONT8)
		oPrint:SAY	(nLIN,1750, SUBSTR(aLIST[nC,07],1,25) ,oFONT8)
		
		oPrint:SAY	(nLIN,2250,  aLIST[nC,08]             ,oFONT8)
		
		oPrint:SAY	(nLIN,2550, aLIST[nC,09] ,oFONT8)
		oPrint:SAY	(nLIN,2825, aLIST[nC,10] ,oFONT8)
		//oPrint:SAY	(nLIN,2800, aLIST[nC,10] ,oFONT8)
		//oPrint:SAY	(nLIN,2900, aLIST[nC,11] ,oFONT8)
		oPrint:SAY	(nLIN,2900, SUBSTR(aLIST[nC,13],1,25) ,oFONT8)
		nLIN := nLIN+50	
	ENDIF
Next


oPrint:ENDPAGE()   	// Inicia uma nova página
oPRINT:PREVIEW()


Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CABEC   ºAutor  ³Microsiga           º Data ³  12/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho relatorio                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Cabec( _nPag )

LOCAL NomeProg := "IPSF130"
nLIN := 100    

		//GRADE DE IMPRESSAO
		/*
		FOR nV := 0 TO 3300 STEP 100
			oPrint:SAY (1,nV,TRANSFORM(nV,"@E 9999"), oFONT8)
		NEXT
		
		FOR nH := 0 TO 2200 STEP 50
			oPrint:SAY (nH,0,TRANSFORM(nH,"@E 9999"), oFONT8)
		NEXT
		*/


	If _nPAG > 1

		oPrint:ENDPAGE()   	// Inicia uma nova página
		oPRINT:STARTPAGE()
    EndIf
		
	cREPTITLE:="CONSULTA DE CERTIFICADOS COLETADOS "
	IF MV_PAR09 == 1
		cORDEM := "POR MOTORISTA"
	ELSEIF MV_PAR09 == 2
		cORDEM := "POR TRANSPORTADORA"
	ELSEIF MV_PAR09 == 3
		cORDEM := "POR PRODUTO"	
	ELSEIF MV_PAR09 == 4
		cORDEM := "POR ESTADO"	
	ELSEIF MV_PAR09 == 5
		cORDEM := "POR MUNICIPIO"	

	ENDIF
	
	//DIMENSOES DA CABEC BOX
	oPrint:BOX	(nLIN   ,0100,nLIN+200,3300) //CABEC REPORT BOX 200x2100 Px
	oPrint:BOX	(nLIN+10,0110,nLIN+190,3290)
	//DADOS DA CABEC BOX
	oPrint:SAYBITMAP(nLIN+10,0110,cBITMAP,0450,0180 ) //LOGOTIPO: LININI, COLINI, LOGO.BMP, LARG, ALTURA
	oPrint:SAY	(nLIN+050,0550, NomeProg+"-"+DTOC(dDATABASE), oFONT8n )
	oPrint:SAY	(nLIN+080,0550, "Pag: "+ALLTRIM(TRANSFORM(nPAG,"@E 999")), oFONT8 )
	oPrint:SAY	(nLIN+110,0550, TIME(), oFONT8n )
	oPrint:SAY	(nLIN+050,0900, "INDÚSTRIA PETROQUÍMICA SUL", oFONT8n )
	oPrint:SAY	(nLIN+100,0900, cREPTITLE+cORDEM, oFONT12N ) 
	nLIN := 350
	
	//IMPRIME O SEGUNDO CABEÇALHO
	oPrint:SAY	(nLIN,0100, "CERTIF/NF", oFONT8n )		//1
	oPrint:SAY	(nLIN,0250, "PRODUTO", oFONT8n )        //2
	oPrint:SAY	(nLIN,0650, "DATA", oFONT8n )           //3
	oPrint:SAY	(nLIN,0875, "QTDE", oFONT8n )           //4
	oPrint:SAY	(nLIN,1075, "VALOR", oFONT8n )          //5
	oPrint:SAY	(nLIN,1250, "MOTORISTA", oFONT8n )      //6
	oPrint:SAY	(nLIN,1750, "FORNECEDOR", oFONT8n )     //7
	oPrint:SAY	(nLIN,2250, "CNPJ/CPF", oFONT8n )     //8
	oPrint:SAY	(nLIN,2550, "CIDADE", oFONT8n )         //9
	oPrint:SAY	(nLIN,2825, "UF", oFONT8n )             //10
	oPrint:SAY	(nLIN,2900, "TRANSPORTADORA", oFONT8n )   //13
	nLIN := nLIN+50
	oPrint:LINE	(nLIN,0100,nLIN,3300 )
	nLIN := nLIN+50	


RETURN()
        


User Function ExpExcel(aList)



	cArquivo := "C:\temp\IPSF130" + '-' + (StrZero(Year(ddatabase),4) + '-' + StrZero(Month(ddatabase),2) + '-' + StrZero(Day(ddatabase),2)) + '-' + SUBSTR(TIME(),1,2) + '-' + SUBSTR(TIME(),4,2) + '-' + SUBSTR(TIME(),7,2) + ".csv"
	nhdl := fcreate( cArquivo )
	If nhdl < 0
		Aviso( "Atenção!","Erro na criacao do arquivo. Talvez arquivo esteja aberto por outro aplicativo ou nao tenha a unidade C:\temp\ .", { "OK" } )
		Return ( Nil )
	EndIf

	
	cCSV := ""	
    //cabecalho
	cCSV += "CERTIF/NF ; "
	cCSV += "PRODUTO ; "
	cCSV += "DATA ; "
	cCSV += "QTDE ; "
	cCSV += "VALOR ; "
	cCSV += "MOTORISTA ; "
	cCSV += "FORNECEDOR ; " 
	cCSV += "CPNJ/CGC ; " 
	cCSV += "CIDADE ; "
	cCSV += "UF ; "
	cCSV += "NOME TRANSP ;"
	cCSV += "PLACA "+ CRLF
		          
	fwrite( nhdl, cCSV ) // grava o cabecalho
	
	For nC := 1 To Len(aList)
	
		cCSV :=  aLIST[nC,01] + " ; " 
		cCSV +=  SUBSTR(aLIST[nC,02],1,30) + " ; " 
		cCSV +=  aLIST[nC,03] + " ; " 
		cCSV +=  aLIST[nC,04] + " ; " 
		cCSV +=  aLIST[nC,05] + " ; " 
		cCSV +=  SUBSTR(aLIST[nC,06],1,30) + " ; " 
		cCSV +=  SUBSTR(aLIST[nC,07],1,30) + " ; " 
		cCSV +=  aLIST[nC,08]+ " ; " 
		cCSV +=  aLIST[nC,09]+ " ; " 
		cCSV +=  aLIST[nC,10]+ " ; " 
		cCSV +=  SUBSTR(aLIST[nC,13],1,30) + " ; "
		cCSV +=  aLIST[nC,14] + CRLF

		fwrite( nhdl, cCSV ) // grava o itens
	Next    
	
    
	fclose(nhdl) // fecha arquivo texto
    
	

	If !ApOleClient( 'MsExcel' )
	 	MsgStop( 'Execel não instalado' )
	Else			

		If _oCDExcelApp_ <> NIL
			_oCDExcelApp_:Quit()
			_oCDExcelApp_:Destroy()
		EndIf
			
		_oCDExcelApp_ := MsExcel():New()
		_oCDExcelApp_:WorkBooks:Open( cArquivo )
		_oCDExcelApp_:SetVisible(.T.)

    EndIf


Return()
