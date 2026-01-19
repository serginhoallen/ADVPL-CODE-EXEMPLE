#include "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPSM120  ³ Autor ³ fernando          ³ Data ³ 06-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alterar a Origem do Certificados vendidos, Tipo produto       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Coleta IPS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function IPSM120() 

Private cPerg       := PADR("IPSM120",10) 

ValidPerg()

Pergunte(cPerg, .F.)

Private aDados    := {}
Private aSays     := {}
Private aButtons  := {} 
Private cCadastro := OemToAnsi("Altera Origem(Tipo do Oleo) dos Certificados Vendidos por Estado(UF) " ) 
Private nOpca     := 0

aAdd(aSays,OemToAnsi(' Este programa tem como objetivo alterar as quantidades dos certificados vendidos ' )) 
aAdd(aSays,OemToAnsi(' por Tipo do Oleo e Estado(UF). '))
	
aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)  }} )
aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1

	Processa( {|| Atualiza() },'Verificando Venda...', "Aguarde....." )
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Atualiza ³ Autor ³ Joao Mattos           ³ Data ³ 06-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alterar a Origem do Certificados vendidos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Coleta IPS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Atualiza()

Local aArea    := GetArea()
Local oBut
Local cQuery   := ""
Local cNomEst  := ""
Local cSelecao := ""
Local nTotQtde := 0
Local oNovaQtd
Local oDlg

Private nNovaQtd := 0

aHeader  := {}
aCols    := {}
n        := 1

Pergunte(cPerg, .F.)
cSelecao := MV_PAR01

//-- Configura variaveis do aHeader do aCols
aAdd(aHeader,{"Cod Est"          ,"ZZ0_CODEST","@!"               ,02,00,".f."         	,".F.","C","","R" } )
aAdd(aHeader,{"Tipo Oleo"        ,"B1_AUTOIND","@!"               ,01,00,".f."         	,".F.","C","","R" } )
aAdd(aHeader,{"Qtde Vendida"     ,"ZZ0_QDISPO","@E 999,999,999.99",12,02,".f."         	,".F.","N","","R" } ) 
aAdd(aHeader,{"Novo Tipo Oleo"   ,"B1_AUTOIND","@!"               ,01,00,".T."         	,".T.","C","","R" } )
aAdd(aHeader,{"Nova Qtde Oleo"   ,"ZZ0_QSELEC","@E 999,999,999.99",12,02,"U_SLDEST()"	,".T.","N","","R" } )


cQuery := "SELECT B1_AUTOIND ,ZF0_UF, SUM( ZF0_QTDVEN ) ZF0_QTDVEN " 
cQuery += "  FROM ZF0010 ZF0 ," 
cQuery += "       ZF5010 ZF5 ,"
cQuery += "       SB1010 SB1  "
cQuery += "    WHERE ZF0_CODSEL = '"  + MV_PAR01 +"'" 
cQuery += "      AND ZF0_COLETA = ZF5_COLETA " 
cQuery += "      AND ZF5_CODPRO = B1_COD   " 
cQuery += "      AND ZF0.D_E_L_E_T_ <> '*' " 
cQuery += "      AND ZF5.D_E_L_E_T_ <> '*' " 
cQuery += "    GROUP BY B1_AUTOIND,ZF0_UF" 
cQuery := ChangeQuery(cQuery)
dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
DbGoTop()
Do While !Eof()

	
	AAdd(aCols,{ TRB01->ZF0_UF , TRB01->B1_AUTOIND , TRB01->ZF0_QTDVEN, TRB01->B1_AUTOIND , TRB01->ZF0_QTDVEN , .F. }) 
	nTotQtde += TRB01->ZF0_QTDVEN


	
	DbSkip()
EndDo
DbSelectArea("TRB01")
DbCloseArea()



aLista := {} 

cQuery := "SELECT B1_AUTOIND, SUM( ZF0_QTDVEN ) ZF0_QTDVEN " 
cQuery += "  FROM ZF0010 ZF0 ," 
cQuery += "       ZF5010 ZF5 ,"
cQuery += "       SB1010 SB1  "
cQuery += "    WHERE ZF0_CODSEL = '"  + MV_PAR01 +"'" 
cQuery += "      AND ZF0_COLETA = ZF5_COLETA " 
cQuery += "      AND ZF5_CODPRO = B1_COD   " 
cQuery += "      AND ZF0.D_E_L_E_T_ <> '*' " 
cQuery += "      AND ZF5.D_E_L_E_T_ <> '*' " 
cQuery += "    GROUP BY B1_AUTOIND" 
cQuery := ChangeQuery(cQuery)
dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
DbGoTop()
Do While !Eof()

	cDesc := If( TRB01->B1_AUTOIND == "A" , "Automotivo"  ,If( TRB01->B1_AUTOIND == "I" , "Industria"  , If( TRB01->B1_AUTOIND == "O" , "Outros"  ,"Basico" )   )  )
	
	aAdd(aLista,{ TRB01->B1_AUTOIND +"-"+ cDesc , TRB01->ZF0_QTDVEN  }) 
	
	DbSkip()
EndDo
DbSelectArea("TRB01")
DbCloseArea()



//Caso não encontre quantidade vendida para esta selecao
If Len(aCols) == 0

	Alert("Nao foi encontrado nenhuma quantidade vendida para esta selecao!")

	RestArea(aArea)
	Return Nil
EndIf

DbSelectArea("ZF0")
DbSetOrder(1)

nNovaQtd := nTotQtde

Define MsDialog oDlg Title "Alteracao da Quantidade Vendida Por Tipo de Oleo dentro do Estado" From 0,0 To 500,800 Pixel Of oMainWnd  

@ 005, 010 Say 'Codigo Selecao:'      	 									Size 050, 8 			   	Of oDlg Pixel
@ 005, 060 MsGet cSelecao													Size 050, 8 	When .f. 	Of oDlg Pixel

@ 005, 120 Say 'Total Qtde Vendida:'										Size 050, 8 			   	Of oDlg Pixel
@ 005, 170 MsGet nTotQtde			Picture "@E 999,999,999.99"		 		Size 050, 8 	When .f. 	Of oDlg Pixel

@ 005, 230 Say 'Nova  Qtde Vendida:'										Size 050, 8 			   	Of oDlg Pixel
@ 005, 280 MsGet oNovaQtd VAR nNovaQtd	Picture "@E 999,999,999.99"	 		Size 050, 8 	When .f. 	Of oDlg Pixel
          

@020,010  LISTBOX oList FIELDS HEADER 'Tipo de Oleo','Quantidade'  SIZE 200,60  PIXEL OF oDlg 

oList:SetArray(aLista)
oList:bLine:={|| {   aLista[oList:nAt,01] , Transform( aLista[oList:nAt,02],"@E 999,999,999.99") } }
oList:Refresh()


oMulti := IW_MultiLine( 100,010,200,390,.T.,.T., {|| LinGetDad( oDlg, aCols, oNovaQtd ) } )
oMulti :nMax:= Len(aCols)             
                                  
Define sButton oBut From 220,150 Type 01 Enable Of oDlg Pixel Action ( Sair( oDlg, aCols, nNovaQtd, oNovaQtd, nTotQtde  ) )
Define sButton oBut From 220,250 Type 02 Enable Of oDlg Pixel Action ( oDlg:End() )
Activate MsDialog oDlg Centered

RestArea( aArea )

Return ( Nil )
                               


User Function SLDEST()

	Local aArea   := GetArea()
	Local nQtde   := &(ReadVar())
	Local lRet    := .t.     
	Local _nQtdEst := 0
	Local _nQtdVend  := 0
	Local _nQtdSaldo := 0
	Local _cEst      := aCols[ N ,1 ] //pega o estado posicionado...
	Local _cTpNew    := aCols[ N ,4 ] //pega o novo tipo de oleo posicionado...
	///soma as ja vendidas na tela
	For nJ := 1 To Len( aCols)   
		If nJ <> N .And. aCols[nJ,1] == _cEst
			_nQtdEst += aCols[nJ,5]
		EndIf			
	Next
	
	cQuery := " SELECT ZF0_UF , SUM( ZF0_QTDVEN ) ZF0_QTDVEN "
	cQuery += " FROM " + RetSQLName("ZF0") + " ZF0 " 
    cQuery += " WHERE ZF0_CODSEL = '" + MV_PAR01    + "'"
    cQuery += "   AND ZF0_UF     = '" + _cEst       + "'"
    cQuery += "   AND ZF0.D_E_L_E_T_ <> '*' "
    cQuery += " GROUP BY ZF0_UF"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB3",.F.,.T.)
	While !Eof() 
	
	    _nQtdVend +=  TB3->ZF0_QTDVEN
	    
		DbSkip()    
    EndDo
    TB3->( DbCloseArea() )
        
	If ( nQtde +_nQtdEst ) > _nQtdVend
	
		Aviso("Atenção!","A Soma das Quantidade Vendida(" + Transform(( nQtde +_nQtdEst ), "@E 999,999,999.99") + ") para este estado é diferente da quantidade total vendida" + Transform(_nQtdVend, "@E 999,999,999.99") + ").", { "OK" } )
		lRet := .f.
		
	EndIf

    If lRet                                  
    
	    cQuery := " SELECT B1_AUTOIND, ZF6_UF, SUM( ZF6_SALDO ) AS ZF6_SALDO  "
	    cQuery += "  FROM  ZF6010 ZF6 ,   ZF5010  ZF5, SB1010 SB1    "
	    cQuery += " WHERE ZF6_COLETA = ZF5_COLETA  "
	    cQuery += "   AND ZF5_CODPRO = B1_COD "
	    cQuery += "	  AND ZF6_UF     = '" + _cEst       + "'"
	    cQuery += "	  AND B1_AUTOIND = '" + _cTpNew     + "'"
	    cQuery += "	  AND ZF6_SALDO > 0 "
	    cQuery += "   AND SB1.D_E_L_E_T_ <> '*'  "
	    cQuery += "   AND ZF6.D_E_L_E_T_ <> '*'  "
	    cQuery += "   AND ZF5.D_E_L_E_T_ <> '*' " 
	    cQuery += " GROUP BY B1_AUTOIND,ZF6_UF "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB4",.F.,.T.)
		While !Eof() 
		
		    _nQtdSaldo  +=  TB4->ZF6_SALDO
		    
			DbSkip()    
	    EndDo
	    TB4->( DbCloseArea() )
	   
		If ( nQtde  ) > _nQtdSaldo
		
			Aviso("Atenção!","A Soma das Quantidade Vendida(" + Transform(( nQtde ), "@E 999,999,999.99") + ") para este estado nesse Tipo de Oleo é maior que a quantidade total de SALDO:" + Transform( _nQtdSaldo, "@E 999,999,999.99") + ").", { "OK" } )
			lRet := .f.
			
		EndIf                      
		
	EndIf		
	
	If lRet //Tudo Certo
	
	   //tira do que estava                                 
	    cDesc := If(aCols[ N ,2 ] == "A" , "Automotivo"  ,If( aCols[ N ,2 ] == "I" , "Industria"  , If( aCols[ N ,2 ] == "O" , "Outros"  ,"Basico" )   )  )   
		cAutoInd := aCols[ N ,2 ] + "-"+ cDesc
	    
		nPos := aScan( aLista , {|x| x[1] == cAutoInd })
		If nPos > 0
			aLista[nPos,2] -= aCols[ N, 5 ]
		EndIf 
	                                       
	
	    cDesc := If(aCols[ N , 4 ] == "A" , "Automotivo"  ,If( aCols[ N , 4 ] == "I" , "Industria"  , If( aCols[ N , 4 ] == "O" , "Outros"  ,"Basico" )   )  )   
		cAutoInd := aCols[ N , 4 ] + "-"+ cDesc
		nPos := aScan( aLista , {|x| x[1] == cAutoInd })
		If nPos > 0
			aLista[nPos,2] += nQtde
		EndIf 


		oList:SetArray(aLista)
		oList:bLine:={|| {   aLista[oList:nAt,01] , Transform( aLista[oList:nAt,02],"@E 999,999,999.99") } }
		oList:Refresh()
					
	
	EndIf               
	
	RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Sair      ³ Autor ³ Joao Mattos           ³ Data ³ 06-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Encerra tela                                                  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSM100                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Sair( oDlg, aCols, nNovaQtd, oNovaQtd, nTotQtde )

Local aArea   := GetArea()
Local nX      := 0
Local nQtde   := 0
Local lOk     := .t.
Local nSALDO  := 0
Local nQtdSel := 0

// Atualiza o total na tela
LinGetDad( oDlg, aCols, oNovaQtd  )

// Valida a nova quantidade vendida em relacao a anterior
For nX := 1 to Len(aCols)

	nQtde += aCols[nX][5]
Next nX
     
If nQtde <> nTotQtde 

	Aviso("Atenção!","A nova quantidade vendida(" + Transform(nQtde, "@E 999,999,999.99") + ") é diferente da quantidade total vendida" + Transform(nTotQtde, "@E 999,999,999.99") + ").", { "OK" } )
	Return Nil
EndIf

// Fecha tela
oDlg:End()

// Atualiza ZF0 e ZF6
Begin Transaction
	
	ProcRegua(Len(aCols))

	For nX := 1 to Len(aCols)
	
		IncProc("Estado: " + aCols[nX][1])
		
		If ( aCols[nX][3] <> aCols[nX][5] ) .Or. ( aCols[nX][2] <> aCols[nX][4] )//qtd diferente ou tipo de oleo diferente
			
			// 1o. Estorna
	
		    cQuery := "SELECT ZF0.* " 
			cQuery += "  FROM ZF0010 ZF0 ," 
			cQuery += "       ZF5010 ZF5 ,"
			cQuery += "       SB1010 SB1  "
			cQuery += "    WHERE ZF0_CODSEL = '"  + MV_PAR01 +"'" 
			cQuery += "      AND ZF0_COLETA = ZF5_COLETA " 
			cQuery += "      AND ZF5_CODPRO = B1_COD   "  
			cQuery += "      AND ZF0_UF     = '" +  aCols[nX][1]  + "'"
            cQuery += "      AND B1_AUTOIND = '" +  aCols[nX][2]  + "'"
			cQuery += "      AND ZF0.D_E_L_E_T_ <> '*' " 
			cQuery += "      AND ZF5.D_E_L_E_T_ <> '*' "          
			cQuery += "      AND SB1.D_E_L_E_T_ <> '*' "          
			cQuery := ChangeQuery(cQuery)
			dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRABA',.f.,.t.)
			DbGoTop()
			Do While !Eof()

				// Repoe saldo no ZF6
				cQuery := " SELECT R_E_C_N_O_ RECNOZF6 "
				cQuery += " FROM " + RetSqlName('ZF6') + " ZF6 "
				cQuery += " WHERE ZF6_FILIAL = '" + xFilial("ZF6")    + "'"  
				cQuery += "   AND ZF6_COLETA = '" + TRABA->ZF0_COLETA + "' "
				cQuery += "   AND ZF6_CERTIF = '" + TRABA->ZF0_CERTIF + "' "
				cQuery += "   AND ZF6_UF     = '" + TRABA->ZF0_UF     + "' "
				cQuery += "   AND ZF6_CODMUN = '" + TRABA->ZF0_CODMUN + "' "
				cQuery += "   AND ZF6.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery(cQuery)
				dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRABA2',.f.,.t.)
				DbGoTop()
				Do While !Eof()
	
					DbSelectArea("ZF6")
					DbGoTo( TRABA2->RECNOZF6 )
					RecLock( "ZF6", .f. )
					ZF6->ZF6_SALDO  += TRABA->ZF0_QTDVEN //devolve saldo
	   		    	ZF6->ZF6_SELECA := Space(6) //limpa a selecao
					MsUnLock()
				
					DbSelectArea("TRABA2")
					DbSkip()
				EndDo
				DbSelectArea("TRABA2")
				DbCloseArea()
				
	           	// Apaga registro na ZF0
	           	DbSelectArea( "ZF0" )
	           	DbGoTo( TRABA->R_E_C_N_O_ )
	   		    RecLock( "ZF0" , .F.)
			    DbDelete()
	        	MsUnLock()
				
				DbSelectArea("TRABA")
				DbSkip()
			EndDo
			DbSelectArea("TRABA")
			DbCloseArea()
				
			// 2o. Efetua Novamente com a nova quantidade
			nQtdSel := aCols[nX][5] //aCols[nX][4]
			
			If nQtdSel > 0 
			
				//Posiciona no cabecalho da venda
				ZF9->( DbSetOrder(1) ) // ZF9_FILIAL + ZF9_CODSEL
				ZF9->( DbSeek( xFilial("ZF9") + MV_PAR01 ) )

				// Soma as Quantidades Disponiveis por UF + Municipio E TIPO DE OLEO
				cQuery := " SELECT ZF6_CODMUN, ZF6_DATA,ZF6_QTDE, ZF6_NOMMUN, ZF6_SALDO, ZF6.R_E_C_N_O_ AS TB_RECNO "
				cQuery += " FROM " + RetSqlName('ZF6') + " ZF6, "+ RetSqlName('ZF5') + " ZF5 ,"+ RetSqlName('SB1') + " SB1 "
				cQuery += " WHERE  ZF6_FILIAL      = '" + xFilial("ZF6")    + "' "
				cQuery += "  AND   ZF6_UF          = '" + aCols[nX][1]      + "' "
				cQuery += "  AND   ZF6_STATUS      = 'S' "
				cQuery += "  AND   ZF6_SALDO       > 0   "
				cQuery += "  AND   ZF5_FILIAL      = '" + xFilial("ZF5")   	+ "' "				
				cQuery += "  AND   ZF5_COLETA      = ZF6_COLETA "
				cQuery += "  AND   ZF5_CODPRO      = B1_COD " 
	            cQuery += "  AND   B1_AUTOIND      = '" +  aCols[nX][4]     + "'" //NOVO TIPO DE OLEO
				cQuery += "  AND   SB1.D_E_L_E_T_ <> '*' "          
				cQuery += "  AND   ZF6.D_E_L_E_T_ <> '*' "
				cQuery += "  AND   ZF5.D_E_L_E_T_ <> '*' "
				cQuery += " ORDER BY ZF6_FILIAL,ZF6_DATA, ZF6_CODMUN "
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),'TRB01',.f.,.t.)
				DbSelectArea('TRB01')
				DbGoTop()
			    DO WHILE !EOF('TRB01')
			    	
			    	nSALDO := TRB01->ZF6_SALDO
			    	
			    	//Se houver quantidade a ser atendida
			    	If nQtdSel > 0
			    	
			    		DbSelectArea( "ZF6" )
			    		DbGoTo( TRB01->TB_RECNO )

			    		//Se o saldo no registro for maior ou igual que a selecionada...
			    		IF ZF6->ZF6_SALDO >= nQtdSel

			    			//Abato a quantidade selecionada do saldo da coleta...
			    			RECLOCK("ZF6",.F.)
			    			ZF6->ZF6_SALDO 	:= ZF6->ZF6_SALDO - nQtdSel
			    			ZF6->ZF6_SELECA := ZF9->ZF9_CODSEL
			    			MSUNLOCK()
			    				    			
			    			//Gravo a venda no ZF0
			    			DbSelectArea("ZF0")
			    			Reclock("ZF0",.T.)
			    			ZF0->ZF0_FILIAL := xFILIAL("ZF0")
			    			ZF0->ZF0_CODSEL	:= ZF9->ZF9_CODSEL
			    			ZF0->ZF0_CODCLI := ZF9->ZF9_CODCLI
			    			ZF0->ZF0_LOJA	:= ZF9->ZF9_LOJCLI
			    			ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
			    			ZF0->ZF0_UF		:= ZF6->ZF6_UF
			    			ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
			    			ZF0->ZF0_QTDVEN	:= nQtdSel        
			    			ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
			    			MSUNLOCK()
			    		    
			    			//...e diminuo o saldo do nQtdSel...
			    			nQtdSel -= nQtdSel //- nSaldo
		
			    		//Se o saldo no registro for menor que a selecionada... 
			    		ELSEIF ZF6->ZF6_SALDO < nQtdSel

			    			//Marco o saldo como zero e abato o valor da Qtd Selecionada...
			    			RECLOCK("ZF6",.F.)
			    			ZF6->ZF6_SALDO 	:= 0
			    			ZF6->ZF6_SELECA := ZF9->ZF9_CODSEL
			    			MSUNLOCK()
			    			
			    			//Gravo a venda no ZF0
			    			DbSelectArea("ZF0")
			    			Reclock("ZF0",.T.)
			    			ZF0->ZF0_FILIAL := xFILIAL("ZF9")
			    			ZF0->ZF0_CODSEL	:= ZF9->ZF9_CODSEL
			    			ZF0->ZF0_CODCLI	:= ZF9->ZF9_CODCLI
			    			ZF0->ZF0_LOJA	:= ZF9->ZF9_LOJCLI
			    			ZF0->ZF0_COLETA	:= ZF6->ZF6_COLETA
			    			ZF0->ZF0_UF		:= ZF6->ZF6_UF
			    			ZF0->ZF0_CODMUN := ZF6->ZF6_CODMUN
			    			ZF0->ZF0_QTDVEN	:= nSaldo         
			    			ZF0->ZF0_CERTIF := ZF6->ZF6_CERTIF
			    			MSUNLOCK()
		                    
							nQtdSel := nQtdSel - nSaldo
		
			    		ENDIF
					ENDIF
					
					DbSelectArea("TRB01")
				    DBSKIP()
				ENDDO
			
				DbSelectArea("TRB01")
				DbCloseArea()
		    EndIf
		EndIf
	Next nX

End Transaction

// Restaura areas
RestArea( aArea )

Return ( Nil )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LinGetDad ³ Autor ³ Joao Mattos           ³ Data ³ 06-04-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha digitada                                         ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSM100                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function LinGetDad( oDlg, aCols, oNovaQtd  )
	
Local lRet     := .t.
Local nX       := 0

nNovaQtd := 0
	                                     
For nX := 1 to Len(aCols)

	nNovaQtd += aCols[nX][5]
Next nX


ObjectMethod(oNovaQtd,"Refresh()")

DlgRefresh(oDlg)
    
Return(lRet)                                                                                         


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg º Autor ³ Joao Mattos         º Data ³  06/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Perguntas Dicionario SX1		                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ValidPerg()

	Local nn
	Local aPerg :={}
	
	//..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
	aAdd( aPerg , { "01", "Codigo Selecao?" , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,""   , "       "  ,"          " ,"   		 " ,"   	   " ," ", " " ,""   ,""   })
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.t.)
			Replace X1_GRUPO   With cPerg		, X1_ORDEM   With aPerg[nn,01],;
					X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
					X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
					X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
					X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
					X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
					X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
					X1_Def05   With aPerg[nn,14]
			MsUnlock()
		End
	Next
	
Return Nil

