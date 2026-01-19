#INCLUDE 'protheus.ch'
#INCLUDE 'parmtype.ch'
#INCLUDE "TOPCONN.CH"

User Function DWROMS01()
    
    cPerg    := Padr("DWROMS01",Len(SX1->X1_GRUPO))
    ValidPerg()
    Pergunte(cPerg,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro                         ³
	//³ mv_par01              Do Vendedor                           ³
	//³ mv_par02              Ate o Vendedor                        ³
	//³ mv_par03              Do Cliente                            ³
	//³ mv_par04              Ate o Cliente                         ³
	//³ mv_par05              Da Loja                               ³
	//³ mv_par06              Ate a Loja                            ³
	//³ mv_par07              Da Data                               ³
	//³ mv_par08              Ate a Data                            ³
	//³ mv_par09              Imprime Hora (Sim/Nao)                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

Static Function ReportDef()

	Local oReport
	Local oBreak
	Local cTitulo := 'Atendimentos por Vendedor'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	Local oSection5
	Local oSection6
	
	oReport := TReport():New("DWROMS01",cTitulo,cPerg,{|oReport| PrintReport(oReport)},'Atendimentos por Vendedor')
	
	oReport:HideParamPage()			// Não imprime página de parâmetros

	oSection1 := TRSection():New(oReport,'Atendimentos Não Realizados',{""})
	oSection1:SetTotalInLine(.F.)
	TRCell():New(oSection1,"DATA", 			" ","DATA",	   	" "			     	  ,15,/*lPixel*/,{|| _dTMPData		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"HORA", 			" ","HORA",	   	" "			     	  ,10,/*lPixel*/,{|| _dTMPHora		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"MOTIVO", 		" ","MOTIVO",	" "					  ,30,/*lPixel*/,{|| _cTMPMtvo		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"CLIENTE", 		" ","CLIENTE",  " "					  ,50,/*lPixel*/,{|| _cTMPClie		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"CIDADE", 		" ","CIDADE", 	" "					  ,30,/*lPixel*/,{|| _cTMPMuni		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"PEDIDO", 		" ","PEDIDO",	" "					  ,20,/*lPixel*/,{|| _cTMPPedi		},"LEFT",,,,,,,,.T.)
		
	oSection2 := TRSection():New(oReport,"",{""})
	oSection2:SetTotalInLine(.F.)
	TRCell():New(oSection2,"RESUMO1", 			" ","",	   	" "			     	  ,100,/*lPixel*/,{|| _cResumo1		},"LEFT",,,,,,,,.T.)
	
	oSection3 := TRSection():New(oReport,"",{"Atendimentos Antecipados"})
	oSection3:SetTotalInLine(.F.)
	TRCell():New(oSection3,"DATA", 			" "," ",	   	" "			     	  ,15,/*lPixel*/,{|| _dSZVData		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"HORA", 			" "," ",	   	" "			     	  ,10,/*lPixel*/,{|| _dSZVHora		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"MOTIVO", 		" "," ",		" "					  ,30,/*lPixel*/,{|| _cSZVMtvo		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"CLIENTE", 		" "," ",  		" "					  ,50,/*lPixel*/,{|| _cSZVClie		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"CIDADE", 		" "," ", 		" "					  ,30,/*lPixel*/,{|| _cSZVMuni		},"LEFT",,,,,,,,.T.)

	oSection4 := TRSection():New(oReport,"",{""})
	oSection4:SetTotalInLine(.F.)
	TRCell():New(oSection4,"RESUMO2", 			" ","",	   	" "			     	  ,100,/*lPixel*/,{|| _cResumo2		},"LEFT",,,,,,,,.T.)	

	oSection5 := TRSection():New(oReport,"",{"Pedidos Recebidos"})
	oSection5:SetTotalInLine(.F.)
	TRCell():New(oSection5,"DATA", 			" "," ",	   	" "			     	  ,15,/*lPixel*/,{|| _dVENData		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"HORA", 			" "," ",	   	" "			     	  ,10,/*lPixel*/,{|| _dVENHora		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"MOTIVO", 		" "," ",		" "					  ,30,/*lPixel*/,{|| _cVENMtvo		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"CLIENTE", 		" "," ",  		" "					  ,50,/*lPixel*/,{|| _cVENClie		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"CIDADE", 		" "," ", 		" "					  ,30,/*lPixel*/,{|| _cVENMuni		},"LEFT",,,,,,,,.T.)

	oSection6 := TRSection():New(oReport,"",{""})
	oSection6:SetTotalInLine(.F.)
	TRCell():New(oSection6,"RESUMO3", 			" ","",	   	" "			     	  ,100,/*lPixel*/,{|| _cResumo3		},"LEFT",,,,,,,,.T.)	
	
Return oReport

Static Function PrintReport(oReport)

	Local oSection1 	:= oReport:Section(1)
	Local oSection2 	:= oReport:Section(2)
	Local oSection3		:= oReport:Section(3)
	Local oSection4		:= oReport:Section(4)
	Local oSection5		:= oReport:Section(5)
	Local oSection6		:= oReport:Section(6)
		 	
	cQuery1 := " SELECT A3_COD "
	cQuery1 += " FROM " + RetSqlName("SA3") +""
	cQuery1 += " WHERE D_E_L_E_T_ ='' "
	cQuery1 += " AND A3_COD BETWEEN '"+mv_par01 +"' AND '"+mv_par02+"'"
	
	VENDEDOR = U_Qry2Array(cQuery1)
	
	For x:=1 to len(VENDEDOR)
		//pedidos não entregues
		cQuery := "SELECT ZT.ZT_VEND,ZT.ZT_DATA,ZT.ZT_HORA,ZT.ZT_MOTIVO,"
		cQuery := cQuery + " ZT.ZT_CLIENTE,ZT.ZT_LOJA,ZT.ZT_PEDIDO,"
		cQuery := cQuery + " A1.A1_NOME,A1.A1_MUN,A3.A3_NOME, "
		cQuery := cQuery + " (SELECT SX5.X5_DESCRI FROM "+RetSqlName("SX5")+" SX5 
		cQuery := cQuery + " 	WHERE SX5.X5_FILIAL = '"+xfilial("SX5")+"' AND SX5.D_E_L_E_T_ = ''  
		cQuery := cQuery + " 	AND SX5.X5_TABELA  = 'A5' and SX5.X5_CHAVE = ZT.ZT_MOTIVO) AS DESC_MOTIVO"
		cQuery := cQuery + " FROM " + RetSqlName("SZT") + " ZT (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK) "
		cQuery := cQuery + " WHERE ZT.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + " AND A3.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + " AND ZT.ZT_FILIAL = '"+xFilial("SZT")+"'"
		cQuery := cQuery + " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
		cQuery := cQuery + " AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
		cQuery := cQuery + " AND ZT.ZT_CLIENTE = A1.A1_COD AND ZT.ZT_LOJA = A1.A1_LOJA"
		cQuery := cQuery + " AND ZT.ZT_VEND = A3.A3_COD"
		cQuery := cQuery + " AND ZT.ZT_VEND = '"+VENDEDOR[x,1]+"'"
		cQuery := cQuery + " AND ZT.ZT_CLIENTE >= '"+mv_par03+"'"
		cQuery := cQuery + " AND ZT.ZT_CLIENTE <= '"+mv_par04+"'"
		cQuery := cQuery + " AND ZT.ZT_LOJA >= '"+mv_par05+"'"
		cQuery := cQuery + " AND ZT.ZT_LOJA <= '"+mv_par06+"'"
		cQuery := cQuery + " AND ZT.ZT_DATA >= '"+Dtos(mv_par07)+"'"
		cQuery := cQuery + " AND ZT.ZT_DATA <= '"+Dtos(mv_par08)+"'"
		cQuery := cQuery + " ORDER BY ZT.ZT_VEND,ZT.ZT_DATA,ZT.ZT_HORA,ZT.ZT_CLIENTE,ZT.ZT_LOJA"
		
		cQuery := changequery(cquery)
		TCQuery cQuery NEW ALIAS "TMP"
		TCSETFIELD("TMP","ZT_DATA","D")
		
		// atendimentos fora do roteiro
		cQuery := "SELECT ZV.ZV_VEND, ZV.ZV_DATA, ZV.ZV_HORA, ZV.ZV_DESCRMV, A3.A3_NOME, A1.A1_NOME, A1.A1_MUN, ZV.ZV_DESCRMV, ZV.ZV_CLIENTE, ZV.ZV_LOJA "
		cQuery := cQuery + " FROM "
		cQuery := cQuery + RetSqlName("SZV") + " ZV (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK)  "
		cQuery := cQuery + " WHERE ZV.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND A3.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND ZV.ZV_FILIAL = '"+xFilial("SZV")+"'"
		cQuery := cQuery + "   AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
		cQuery := cQuery + "   AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
		cQuery := cQuery + "   AND ZV.ZV_CLIENTE = A1.A1_COD AND ZV.ZV_LOJA = A1.A1_LOJA"
		cQuery := cQuery + "   AND ZV.ZV_VEND = A3.A3_COD"
		cQuery := cQuery + "   AND ZV.ZV_VEND >= '"+VENDEDOR[x,1]+"'"
		cQuery := cQuery + "   AND ZV.ZV_CLIENTE >= '"+mv_par03+"'"
		cQuery := cQuery + "   AND ZV.ZV_CLIENTE <= '"+mv_par04+"'"
		cQuery := cQuery + "   AND ZV.ZV_LOJA >= '"+mv_par05+"'"
		cQuery := cQuery + "   AND ZV.ZV_LOJA <= '"+mv_par06+"'"
		cQuery := cQuery + "   AND ZV.ZV_DATA >= '"+Dtos(mv_par07)+"'"
		cQuery := cQuery + "   AND ZV.ZV_DATA <= '"+Dtos(mv_par08)+"'"
		cQuery := cQuery + " ORDER BY ZV.ZV_VEND, ZV.ZV_DATA, ZV.ZV_HORA, ZV.ZV_CLIENTE, ZV.ZV_LOJA"
		
		cQuery := changequery(cquery)
		TCQuery cQuery NEW ALIAS "_SZV"
		TCSETFIELD("_SZV","ZV_DATA","D")
		
		//pedidos entregues
		cQuery := " SELECT C5.C5_VEND1 VENDEDOR, C5.C5_DDTVISI AS DATAENT, C5.C5_DHORVIS AS HORAENT, 'Pedido Recebido' AS MOTIVO, "
		cQuery := cQuery + " A3.A3_NOME AS NOME, A1.A1_NOME AS NOMECLI, A1.A1_MUN AS MUNICIPIO, C5.C5_CLIENTE AS CLIENTE, C5.C5_LOJACLI AS LOJACLI "
		cQuery := cQuery + " FROM "
		cQuery := cQuery + RetSqlName("SC5") + " C5 (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA1") + " A1 (NOLOCK), "
		cQuery := cQuery + RetSqlName("SA3") + " A3 (NOLOCK)  "
		cQuery := cQuery + " WHERE C5.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND A1.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND A3.D_E_L_E_T_ <> '*' "
		cQuery := cQuery + "   AND C5.C5_FILIAL = '"+xFilial("SC5")+"'"
		cQuery := cQuery + "   AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
		cQuery := cQuery + "   AND A3.A3_FILIAL = '"+xFilial("SA3")+"'"
		cQuery := cQuery + "   AND C5.C5_CLIENTE = A1.A1_COD
		cQuery := cQuery + "   AND C5.C5_LOJACLI = A1.A1_LOJA"
		cQuery := cQuery + "   AND C5.C5_VEND1 = A3.A3_COD"
		cQuery := cQuery + "   AND C5.C5_VEND1 = '"+VENDEDOR[x,1]+"'"
		cQuery := cQuery + "   AND C5.C5_CLIENTE >= '"+mv_par03+"'"
		cQuery := cQuery + "   AND C5.C5_CLIENTE <= '"+mv_par04+"'"
		cQuery := cQuery + "   AND C5.C5_LOJACLI >= '"+mv_par05+"'"
		cQuery := cQuery + "   AND C5.C5_LOJACLI <= '"+mv_par06+"'"
		cQuery := cQuery + "   AND C5.C5_DDTVISI >= '"+Dtos(mv_par07)+"'"
		cQuery := cQuery + "   AND C5.C5_DDTVISI <= '"+Dtos(mv_par08)+"'"
		cQuery := cQuery + " ORDER BY C5.C5_VEND1, C5.C5_DDTVISI, C5.C5_DHORVIS, C5.C5_CLIENTE, C5.C5_LOJACLI"
		
		cQuery := changequery(cquery)
		TCQuery cQuery NEW ALIAS "VEN"
		TCSETFIELD("VEN","C5_DDTVISI","D")
		
		_xMot01 := 0
		_xMot02 := 0
		_xMot03 := 0
		_xMot04 := 0
		_xMot05 := 0
		_xMot06 := 0
		_xMot07 := 0
		_xMotCp := 0
		_aMotivos := {}
		
		
		//SetRegua(TMP->(LastRec()))
		TMP->(dbgotop())
		Do While !TMP->(Eof())
			cVend  := TMP->ZT_VEND
			Do While TMP->ZT_VEND == cVend .And. !TMP->(Eof())
				Do While TMP->ZT_VEND == cVend .And. !TMP->(Eof())
					oSection1:Init()
					//IncRegua()
					_dTMPData	:= TMP->ZT_DATA
					_dTMPHora	:= TMP->ZT_HORA
					_cTMPMtvo	:= TMP->ZT_MOTIVO + " " + LEFT(TMP->DESC_MOTIVO,25)
					_cTMPClie	:= LEFT(TMP->ZT_CLIENTE+"-"+TMP->ZT_LOJA+"  "+TMP->A1_NOME, 52)
					_cTMPMuni	:= LEFT(TMP->A1_MUN,19)
					_cTMPPedi	:= TMP->ZT_PEDIDO
					
					_nPosMot := Ascan(_aMotivos,{|x| Alltrim(x[1]) == TMP->ZT_MOTIVO})
					if _nPosMot > 0 //já está, acumula
						_aMotivos[_nPosMot][3] += 1 		
					Else
						Aadd(_aMotivos, {TMP->ZT_MOTIVO,  TMP->DESC_MOTIVO, 1 })
					Endif
					
					TMP->(DbSkip())
					oSection1:PrintLine()
				Enddo
				oSection1:Finish()
				
				oSection2:Init()
				nTot := 0
				_cResumo1	:= "** RESUMO DE ATENDIMENTOS NÃO REALIZADOS **"
				oSection2:PrintLine()
				For nx := 1 to len (_aMotivos)
				    _cResumo1	:= ""
				    _cResumo1	:= Padr("TOTAL "+Alltrim(_aMotivos[nx][2])+": ",35)  +Str( _aMotivos[nx][3],4,0)			
					nTot += _aMotivos[nx][3]
					oSection2:PrintLine()
				Next
				_cResumo1	:= "TOTAL GERAL ATENDIMENTOS NÃO REALIZADOS: "+Str(nTot,4,0)
				oSection2:PrintLine()
				oSection2:Finish()
				oReport:ThinLine()	
				
				//SetRegua(_SZV -> (LastRec()))
				_SZV -> (dbgotop())
				nTotAnt:=0
				Do While _SZV -> ZV_VEND == cVend .And. !_SZV -> (Eof())
					oSection3:Init()
					//IncRegua()
					_dSZVData	:= _SZV->ZV_DATA
					_dSZVHora	:= _SZV->ZV_HORA
					_cSZVMtvo	:= LEFT(_SZV -> ZV_DESCRMV,20)
					_cSZVClie	:= _SZV->ZV_CLIENTE + "-" +_SZV->ZV_LOJA+"  "+_SZV->A1_NOME
					_cSZVMuni	:= _SZV -> A1_MUN
					
					nTotAnt:=nTotAnt+1
					_SZV -> (DbSkip())
					oSection3:PrintLine()
				Enddo
				oSection3:Finish()
				
				oSection4:Init()
				_cResumo2	:= ""
				_cResumo2	:= "** RESUMO DE ATENDIMENTOS ANTECIPADOS**"
				oSection4:PrintLine()
				
				_cResumo2	:= "TOTAL GERAL ATENDIMENTOS ANTECIPADOS: "+Str(nTotAnt,4,0)
				oSection4:PrintLine()
				
				oSection4:Finish()
				oReport:ThinLine()
				
				//SetRegua(VEN -> (LastRec()))
				VEN -> (dbgotop())
				nTotEnt:=0
				Do While VEN -> VENDEDOR == cVend .And. !VEN -> (Eof())
					oSection5:Init()
					//IncRegua()
					
					//Mostra se esse pedido teve Motivo de não atendimento informado 
					/*_lMotivo := .F.
					TMP->(dbgotop())
					Do While !TMP->(Eof()) .and. _lMotivo == .F.
						if VEN->CLIENTE +VEN->LOJACLI == TMP->ZT_CLIENTE+TMP->ZT_LOJA
							_lMotivo := .T.
						Endif
						TMP->(DbSkip())
					Enddo*/
					
					_dVENData	:= StoD(VEN->DATAENT)
					_dVENHora	:= VEN->HORAENT 
					_cVENClie	:= VEN->CLIENTE + "-" + VEN->LOJACLI + "  " + VEN->NOMECLI
	                _cVENMuni	:= VEN->MUNICIPIO
					_cVENMtvo	:= VEN->MOTIVO  //IIF(_lMotivo, "*"+VEN->MOTIVO,VEN->MOTIVO)
	
					nTotEnt:=nTotEnt+1
					VEN->(DbSkip())
					oSection5:PrintLine()
				Enddo    
				oSection5:Finish()
				
				oSection6:Init()
				_cResumo3	:= ""
				_cResumo3	:= "(*) - CLIENTE COM PEDIDO E ATENDIMENTO NÃO REALIZADO"
				oSection6:PrintLine()
				oReport:SkipLine(1)
				
				_cResumo3	:= "** RESUMO DE PEDIDOS RECEBIDOS **"
				oSection6:PrintLine()
				
				_cResumo3	:= "TOTAL GERAL PEDIDOS RECEBIDOS: "+Str(nTotEnt,4,0)
				oSection6:PrintLine()
				
				oSection6:Finish()
				oReport:ThinLine()
			EndDo
		EndDo
		DbSelectArea("_SZV")
		DbCloseArea()
		DbSelectArea("TMP")
		DbCloseArea()
		DbSelectArea("VEN")
		DbCloseArea()
	Next
Return oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function ValidPerg
	cAlias := Alias()
	aRegs  :={}
	
	AADD(aRegs,{cPerg,"01","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"02","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"03","Do cliente         ?","Do cliente         ?","Do cliente         ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"04","Ate o cliente      ?","Ate o cliente      ?","Ate o cliente      ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
	AADD(aRegs,{cPerg,"05","Da loja            ?","Da loja            ?","Da loja            ?","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06","Ate a loja         ?","Ate a loja         ?","Ate a loja         ?","mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"07","Data inicio        ?","Data inicio        ?","Data inicio        ?","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08","Data final         ?","Data final         ?","Data final         ?","mv_ch8","D",08,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"09","Imprime hora       ?","Imprime hora       ?","Imprime hora       ?","mv_ch9","N",01,0,0,"C","","mv_par09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)

Return