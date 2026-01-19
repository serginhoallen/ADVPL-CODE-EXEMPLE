//ORIGINAL FUNCIONANDO 25/11
#include "rwmake.ch"
#include 'totvs.ch'
#include 'TOPCONN.CH'
#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DWPON1 ³ Autor ³ Valmor Marchi   ³ Data ³ Nov/2019 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo de Hora Extra x Banco de Horas               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DWPON1()
Local oFunc := ""
Local cFunc := Space(6)
Local oCCIni := ""
Local cCCIni := Space(6)
Local oCCFim := ""
Local cCCFim := Space(6)
Local cDataFim := STOD("")
Local cDataIni := STOD("")
Local oDataFim := STOD("")
Local oDataIni := STOD("")
														  		   
DEFINE MSDIALOG oDlg TITLE "Recalcular Horas Extras" FROM C(210),C(166) TO C(450),C(438) PIXEL

	// Cria Componentes Padroes do Sistema
	   //V      H
	@ C(019),C(018) Say "Data Inicial:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(030),C(018) MsGet oDataIni Var cDataIni Size C(040),C(009) COLOR CLR_BLACK VALID NaoVazio(cDataIni)PIXEL OF oDlg
	@ C(019),C(089) Say "Data Final:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg	
	@ C(030),C(089) MsGet oDataFim Var cDataFim Size C(040),C(009) COLOR CLR_BLACK VALID NaoVazio(cDataFim) PIXEL OF oDlg	
	
	@ C(051),C(018) Say "Centro Custo De:"  Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(062),C(018) MsGet oCCIni Var cCCIni Size C(040),C(009) COLOR CLR_BLACK PICTURE "@!" F3 "CTT" VALID Iif(!empty(cCCIni),ExistCpo("CTT", cCCIni),"")PIXEL OF oDlg
	@ C(051),C(089) Say "Centro Custo Até:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg	
	@ C(062),C(089) MsGet oCCFim Var cCCFim Size C(040),C(009) COLOR CLR_BLACK PICTURE "@!" F3 "CTT" VALID Iif(!empty(cCCFim),ExistCpo("CTT", cCCFim),"")PIXEL OF oDlg
	
	@ C(083),C(038) Say "Matricula:" Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg	
	@ C(083),C(058) MsGet oFunc Var cFunc Size C(040),C(009)  COLOR CLR_BLACK  PICTURE "@!" F3 "SRA" VALID Iif(!empty(cFunc),ExistCpo("SRA", cFunc),"") PIXEL OF oDlg 

	@ C(103),C(072) Button "Cancelar" Size C(037),C(012) PIXEL OF oDlg Action ( oDlg:End())
	@ C(103),C(031) Button "Atualizar" Size C(037),C(012) PIXEL OF oDlg Action (Processa({|| U_DWPON1A(cFunc,cCCIni,cCCFim,cDataIni,cDataFim) ,"Recalculando horas..."}),oDlg:End())
	
	// Cria ExecBlocks dos Componentes Padroes do Sistema

ACTIVATE MSDIALOG oDlg CENTERED 

Return

User Function DWPON1A(cFunc,cCCIni,cCCFim,cDataIni,cDataFim)
   
   Local cQuery := ""
   Local cTmpAlias := GetNextAlias()
   Local nHr2Dec := 0.00
   Local nHDec := 0.00
   Local nTot105PI := 0.00
   Local nTot107PI := 0.00
   Local nTot105PB := 0.00
   Local nTot107PB := 0.00
   Local nTot105PC := 0.00
   Local nTot107PC := 0.00
   Local nTot119PC := 0.00
   Local aTotVerba := {}
   Local aListFunc := {}
   
   Private dDate := STOD("")  
   Private cParPer
   
   //Valida intervalo de datas
   If !(zValInt(cDataIni,cDataFim))   
      Alert("Só são aceitos intervalos de datas conforme parâmetro MV_PONMES (" + TRANSFORM(STOD(LEFT(cParPer,(At("/",cParPer)-1))), "@D" ) + " a " + TRANSFORM(STOD(RIGHT(cParPer,(At("/",cParPer)-1))), "@D" ) +  "). O processo será cancelado")       
      Return   
   EndIf
   
   //Valida os campos inseridos
   If !zValCpo(cFunc,cCCIni,cCCFim)   	
   	  Return   
   EndIf
   
   //As verbas devem ser adicionadas aos "Pares", pois a lógica do cálculo foi pensada desta maneira
   //   50%   100%
	AADD(aTotVerba, {"145","147","159","156"})  //20191221 - Marchi AADD(aTotVerba, {"105","107","119","116"})
	AADD(aTotVerba, {"170","171","171","171"})  //20191221 - Marchi AADD(aTotVerba, {"120","121","121","121"})
	AADD(aTotVerba, {"175","176","176","176"})  //20191221 - Marchi AADD(aTotVerba, {"125","126","126","126"})
	
	//Crio Array com as matrículas que serão alteradas //20191122
	cQuery := "SELECT DISTINCT PC_MAT"
	cQuery += " FROM "+RetSqlName("SPC")+" SPC "
	cQuery += " WHERE D_E_L_E_T_ = ''"	
	If !empty(cCCIni) .And. !empty(cCCFim)
		cQuery += " AND PC_CC BETWEEN '"+cCCIni+"' AND '"+cCCFim+"' " 
	EndIf
	If !empty(cFunc)
		cQuery += " AND PC_MAT = '"+cFunc+"'" 
	EndIf
	cQuery += "ORDER BY PC_MAT
	aListFunc := U_Qry2Array (cQuery)
   
   For x := 1 To Len(aTotVerba)
      
   	   For i := 1 To Len (aListFunc)// 20191122
   	  
   	   dDate :=  cDataini  
	   While dDate <= cDataFim   	
	      //Zera as variáveis
		   nHDec := 0.00
		   nHr2Dec := 0.00
		   cHora25 := 0.00   	   
		   
		   cQuery := " SELECT PC_MAT, PC_DATA,PC_PD, PC_QUANTC "
		   cQuery += " FROM "+RetSqlName("SPC")+" SPC "
		   cQuery += " WHERE D_E_L_E_T_ = ''"
		   cQuery += " AND PC_MAT = "+aListFunc[i][1] //20191122
		   cQuery += " AND PC_DATA = "+DTOS(dDate)
		   cQuery += " AND PC_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+")" 
		   cQuery += " ORDER BY PC_DATA,PC_MAT"   
		   DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)
		   
		   //Pega a soma das horas da verba 105 e 107 (HE 50% e 100%) na data
		   While !(cTmpAlias)->(Eof())
		   
		   		nHr2Dec := zHr2Val(Str((cTmpAlias)->PC_QUANTC,7,2),".")
		   		nHDec := nHDec + nHr2Dec
		   		
		   		(cTmpAlias)->(dbSkip())	   			   
		   End
		   (cTmpAlias)->(DbCloseArea())
		   
		   //Desconta 25% do valor
		   cHora25 := nHDec -(nHDec * 0.25)
		   
		   If cHora25 > 2
		        nQtd105 := 0.00
		        nDifer  := 0.00
		        nQtd107 := 0.00
		        nQtd107v := 0.00
		        
		        cTmpAlias := GetNextAlias()	        
				cQuery := " SELECT PI_MAT, PI_DATA,PI_PD, PI_QUANT, PI_QUANTV, R_E_C_N_O_ RECNO"
				cQuery += " FROM SPI010 "
				cQuery += " WHERE D_E_L_E_T_ = '' "
				cQuery += " AND PI_DATA = "+DTOS(dDate)
				cQuery += " AND PI_MAT = "+aListFunc[i][1] //20191122
				cQuery += " AND PI_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+")"  
				cQuery += " ORDER BY PI_DATA,PI_PD,PI_MAT 
			    DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)   
				
				While !(cTmpAlias)->(Eof())
					
				    
					If (cTmpAlias)->PI_PD == aTotVerba[x][1]//"145"
					
					   DbSelectArea("SPI")
					   DbGoto((cTmpAlias)->RECNO)
					   //Salvo o valor da verba 105 para caso precise alterar na 107				   
					   nQtd105 := ((cTmpAlias)->PI_QUANT)
					 
					   RecLock("SPI",.F.)				   
					   SPI->PI_QUANT := 2
					   //Como vai ser sempre 2, não dá erro em aplicar 50% diretamente
					   SPI->PI_QUANTV := (SPI->PI_QUANT*1.50)
					   MsUnLock()
		        
					   DbCloseArea("SPI")
					ElseIf ((cTmpAlias)->PI_PD) == aTotVerba[x][2]//"147"
					
					   DbSelectArea("SPI")
					   DbGoto((cTmpAlias)->RECNO)
					   
					   nDifer := 2 - zHr2Val(Str(nQtd105,7,2),".")
					   nQtd107 := zHr2Val(Str(((cTmpAlias)->PI_QUANT),7,2),".") - nDifer
					    //Necessário calcular a quantidade valorizada de forma decimal, pois pode ocorrer casos de decimal acima de 50 Ex.: 1,65
					   nQtd107v := 	nQtd107*2 // aplica 100%		   
					   nQtd107 := Val(zVal2Hora(nQtd107, "."))				  
					   nQtd107v := Val(zVal2Hora(nQtd107v, "."))
					   
					   
					   RecLock("SPI",.F.)				   
					   SPI->PI_QUANT := nQtd107
					   SPI->PI_QUANTV := nQtd107v
					   MsUnLock()
				
					  DbCloseArea("SPI")
					EndIf			
				
				(cTmpAlias)->(dbSkip())			
				End
			   (cTmpAlias)->(DbCloseArea())
		   
		   else////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////20191121
		
		   		nQtd107 := 0.00
		        nDifer  := 0.00
		        nQtd105 := 0.00
		        nQtd105v := 0.00
		        
		        cTmpAlias := GetNextAlias()	        
				cQuery := " SELECT PI_MAT, PI_DATA,PI_PD, PI_QUANT, PI_QUANTV, R_E_C_N_O_ RECNO"
				cQuery += " FROM SPI010 "
				cQuery += " WHERE D_E_L_E_T_ = '' "
				cQuery += " AND PI_DATA = "+DTOS(dDate)
				cQuery += " AND PI_MAT = "+aListFunc[i][1]  
				cQuery += " AND PI_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+")"
				cQuery += " ORDER BY PI_DATA,PI_PD DESC,PI_MAT  " //20191121
			    DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)   
				
				While !(cTmpAlias)->(Eof())
					
				    _data := (cTmpAlias)->PI_DATA
				    
					If (cTmpAlias)->PI_PD == aTotVerba[x][2]//"147"
					
					   DbSelectArea("SPI")
					   DbGoto((cTmpAlias)->RECNO)
					   //Salvo o valor da verba 105 para caso precise alterar na 107				   
					   nQtd107 := ((cTmpAlias)->PI_QUANT)
					   
					   RecLock("SPI",.F.)				   
					   SPI->PI_QUANT := 0
					   //Como vai ser sempre 2, não dá erro em aplicar 50% diretamente
					   SPI->PI_QUANTV := 0//(SPI->PI_QUANT*1.50)
					   MsUnLock()
		        
					   DbCloseArea("SPI")
					ElseIf ((cTmpAlias)->PI_PD) == aTotVerba[x][1]//"145"
					
					   DbSelectArea("SPI")
					   DbGoto((cTmpAlias)->RECNO)
					   
					   
					   nQtd105 := zHr2Val(Str(((cTmpAlias)->PI_QUANT),7,2),".") + zHr2Val(Str((nQtd107),7,2),".")   //20191121 zHr2Val(Str(((cTmpAlias)->PI_QUANT),7,2),".") + nQtd107
					    //Necessário calcular a quantidade valorizada de forma decimal, pois pode ocorrer casos de decimal acima de 50 Ex.: 1,65
					   nQtd105v := 	nQtd105*1.5    
					   nQtd105 := Val(zVal2Hora(nQtd105, "."))				  
					   nQtd105v := Val(zVal2Hora(nQtd105v, "."))
					   
					   
					   RecLock("SPI",.F.)				   
					   SPI->PI_QUANT := nQtd105
					   SPI->PI_QUANTV := nQtd105v
					   MsUnLock()
					   nQtd107 := 0 //20191121 - para zerar valor para proximos dias
					  DbCloseArea("SPI")
					EndIf			
				
				(cTmpAlias)->(dbSkip())			
				End
			   (cTmpAlias)->(DbCloseArea())		
		   
		   EndIf
		   	  
		   dDate := DaySum(dDate ,1)   
	   End
	   
	   
	   //Depois de atualizar a SPI, atualiza a SPB  
	   //Regra: Soma todos valores da SPI no intervalo selecionado. Depois Soma todos valores da SPC no intervalo selecionado. Subtrai o total da SPC pelo Total da SPI. O resto é aplicado na SPB
	   
	   //Zera as variáveis
	   nTot105PI := 0.00
	   nTot107PI := 0.00
	   
	   cTmpAlias := GetNextAlias()
	   cQuery := " SELECT PI_MAT, PI_DATA,PI_PD, PI_QUANT, PI_QUANTV, R_E_C_N_O_ RECNO"
	   cQuery += " FROM SPI010 "
	   cQuery += " WHERE D_E_L_E_T_ = '' "
	   cQuery += " AND PI_DATA BETWEEN "+DTOS(cDataIni)+" AND "+DTOS(cDataFim)+" "
	   cQuery += " AND PI_MAT = "+aListFunc[i][1] 
	   cQuery += " AND PI_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+")"
	   cQuery += " ORDER BY PI_DATA,PI_PD,PI_MAT 
	   DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)      
	   While !(cTmpAlias)->(Eof())
	       
	       //Soma as horas não-valorizadas
		   nHr2Dec := zHr2Val(Str((cTmpAlias)->PI_QUANT,7,2),".")
		   
		   If (cTmpAlias)->PI_PD == aTotVerba[x][1]//"145"
		      nTot105PI := nTot105PI + nHr2Dec
		   ElseIf (cTmpAlias)->PI_PD == aTotVerba[x][2]//"147"
		      nTot107PI := nTot107PI + nHr2Dec
		   EndIf
		   
		 
	   (cTmpAlias)->(dbSkip())	
	   End
	   (cTmpAlias)->(DbCloseArea())
	   
	   //zero as variáveis
	   nTot105PC :=0.00
	   nTot107PC :=0.00
	   
	   cTmpAlias := GetNextAlias()
	   cQuery := " SELECT PC_DATA,PC_MAT,PC_PD,PC_QUANTC"
	   cQuery += " FROM SPC010 "
	   cQuery += " WHERE D_E_L_E_T_ = ''"
	   cQuery += " AND PC_MAT = "+aListFunc[i][1] 
	   cQuery += " AND PC_DATA BETWEEN "+DTOS(cDataIni)+" AND "+DTOS(cDataFim)+" "
	   cQuery += " AND PC_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+","+aTotVerba[x][3]+","+aTotVerba[x][4]+")" 
	   cQuery += " ORDER BY PC_DATA,PC_MAT,PC_PD"
	   DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)      
	   While !(cTmpAlias)->(Eof())
	       
	       //Soma as horas não-valorizadas
		   nHr2Dec := zHr2Val(Str((cTmpAlias)->PC_QUANTC,7,2),".")
		   
		   If (cTmpAlias)->PC_PD == aTotVerba[x][1]//"145"
		      nTot105PC := nTot105PC + nHr2Dec
		   ElseIf (cTmpAlias)->PC_PD == aTotVerba[x][2] .Or. (cTmpAlias)->PC_PD == aTotVerba[x][3] .Or. (cTmpAlias)->PC_PD == aTotVerba[x][4] //"147"
		      nTot107PC := nTot107PC + nHr2Dec
		   EndIf
		 
	   (cTmpAlias)->(dbSkip())	
	   End
	   (cTmpAlias)->(DbCloseArea())
	   
	   //Faço a Diferença entre a soma da SPC e a Soma da SPI(75%)
	   nTot105PB := nTot105PC - nTot105PI
	   nTot107PB := nTot107PC - nTot107PI
	   
	   cTmpAlias := GetNextAlias()
	   cQuery := " SELECT PB_DATA,PB_MAT,PB_PD,PB_HORAS, R_E_C_N_O_ RECNO"
	   cQuery += "   FROM SPB010 "
	   cQuery += "  WHERE D_E_L_E_T_ = '' "
	   cQuery += "    AND PB_DATA  BETWEEN "+DTOS(cDataIni)+" AND "+DTOS(cDataFim)+" "
	   cQuery += " AND PB_MAT = "+aListFunc[i][1]
	   if aTotVerba[x][1] == "170" .and. aTotVerba[x][2] == "171"  //20191121
	   		cQuery += "    AND PB_PD IN ('105', '107')" 
	   else
	   		cQuery += "    AND PB_PD IN ('105', '107')" // AND PB_PD IN ("+aTotVerba[x][1]+","+aTotVerba[x][2]+")" 
	   endif
	   cQuery += "    ORDER BY PB_DATA,PB_MAT,PB_PD "
	   DbuseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cTmpAlias,.T.,.F.)
	   While !(cTmpAlias)->(Eof())
	   
	   		If ((cTmpAlias)->PB_PD == "105" .And. aTotVerba[x][1] =="145")// .OR. (cTmpAlias)->PB_PD == "105" .And. aTotVerba[x][1] =="175" //.OR. aTotVerba[x][1] == "170"   //"145" 
	   		     DbSelectArea("SPB")
				 DbGoto((cTmpAlias)->RECNO)			 
				   
				 RecLock("SPB",.F.)				   
				 SPB->PB_HORAS := nTot105PB
				 MsUnLock()
		   
				 DbCloseArea("SPB")
	   		
	   		ElseIf (cTmpAlias)->PB_PD == "107" .And. aTotVerba[x][2] == "147" //.OR. aTotVerba[x][2] == "171"  //"147"
	   			 DbSelectArea("SPB")
				 DbGoto((cTmpAlias)->RECNO)			 
								   
				 RecLock("SPB",.F.)				   
				 SPB->PB_HORAS := nTot107PB
				 MsUnLock()
			
				 DbCloseArea("SPB")
			
			ElseIf (cTmpAlias)->PB_PD == "105" .OR. aTotVerba[x][2] == "170"  //"147"
	   			 DbSelectArea("SPB")
				 DbGoto((cTmpAlias)->RECNO)			 
								   
				 RecLock("SPB",.F.)				   
				 SPB->PB_HORAS += nTot105PB
				 MsUnLock()
			
				 DbCloseArea("SPB")
				 
			ElseIf (cTmpAlias)->PB_PD == "107" .OR. aTotVerba[x][2] == "171"  //"147"
	   			 DbSelectArea("SPB")
				 DbGoto((cTmpAlias)->RECNO)			 
								   
				 RecLock("SPB",.F.)				   
				 SPB->PB_HORAS += nTot107PB
				 MsUnLock()
			
				 DbCloseArea("SPB")
	   		EndIf
	   
	   
	   (cTmpAlias)->(dbSkip())	
	   End
	   (cTmpAlias)->(DbCloseArea())
	   
	   Next
   
   Next
   
   MsgInfo("Alteração efetuada com sucesso!")

Return
 

//Rotina que converte hora para valor
Static Function zHr2Val(cHora, cSep)
    Local aArea   := GetArea()
    Local nAux    := 0
    Local cMin    := ""
    Local nValor  := 0
    Local nPosSep := 0
     
    //Se tiver a hora
    If !Empty(cHora)
        nPosSep := RAt(cSep, cHora)
        nAux    := Val(SubStr(cHora, nPosSep+1, 2))
        nAux    := Int(Round((nAux*100)/60, 0))
        cMin    := Iif(nAux > 10, cValToChar(nAux), "0"+cValToChar(nAux))
        nValor  := Val(SubStr(cHora, 1, nPosSep-1)+"."+cMin)
    EndIf
     
    RestArea(aArea)
Return nValor

Static Function zVal2Hora(nValor, cSepar)
    Local cHora := ""
    Local cMinutos := ""
  
     
    //Se for valores negativos, retorna a hora atual
    If nValor < 0
        cHora := SubStr(Time(), 1, 5)
        cHora := StrTran(cHora, ".", cSepar)
         
    //Senão, transforma o valor numérico
    Else
        cHora := Alltrim(Transform(nValor, "@E 99.99"))
         
        //Se o tamanho da hora for menor que 5, adiciona zeros a esquerda
        If Len(cHora) < 5
            cHora := Replicate("0", 5-Len(cHora)) + cHora
        EndIf
         
        //Fazendo tratamento para minutos
        cMinutos := SubStr(cHora, At(",", cHora)+1, 2)
        cMinutos := StrZero((Val(cMinutos)*60)/100, 2)
         
        //Atualiza a hora com os novos minutos
        cHora := SubStr(cHora, 1, At(",", cHora))+cMinutos
         
        //Atualizando o separador
        cHora := StrTran(cHora, ',', cSepar)
    EndIf
  
Return cHora

Static Function zValInt(cDataIni,cDataFim)
Local lRet := .T.
Local cDtIni := DTOS(cDataIni)
Local cDtFim := DTOS(cDataFim)   

cParPer := SuperGetMv("MV_PONMES") 
    
    If cDtIni <> LEFT(cParPer,(At("/",cParPer)-1)) .Or. cDtFim <> RIGHT(cParPer,(At("/",cParPer)-1))  //Substr(cParPer, 1,(At("/",cParPer)-1))
      lRet := .F.    
    EndIf

Return lRet

Static Function zValCpo(cFunc,cCCIni,cCCFim)
Local lRet := .T.
  If Empty(cFunc) .And. Empty(cCCIni) .And. Empty(cCCFim)
      Alert("Deve ser informada a Matrícula ou o intervalo de Centro de Custo. <br><br>O processo será cancelado.")
      lRet := .F.
  ElseIf !Empty(cCCIni) .And. Empty(cCCFim)
  	 Alert("Deve ser informado o campo ''Centro Custo Até:'' . <br><br>O processo será cancelado.")
     lRet := .F.
  ElseIf Empty(cCCIni) .And. !Empty(cCCFim)
   	 Alert("Deve ser informado o campo ''Centro Custo De:'' . <br><br>O processo será cancelado.")
     lRet := .F.
  ElseIf !Empty(cCCIni) .And. !Empty(cCCFim) .And. Val(cCCFim) < Val(cCCIni)
   	 Alert("O valor do campo  ''Centro Custo Até:'' não pode ser menor que o valor do campo ''Centro Custo De:''. <br><br>Revise os filtros.")
     lRet := .F.
  EndIf

Return lRet
	
