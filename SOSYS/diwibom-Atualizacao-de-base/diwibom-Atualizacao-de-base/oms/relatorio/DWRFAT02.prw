#Include 'Protheus.ch'

// -------------------- FUNCAO PRINCIPAL

/* Relatório para fazer o acompnhamento das compras dos clientes
/*
- as compras semanais dos clientes visitados semanalmente
- a relação de clientes que compram somente 01 ou 2 caixas
*/



User Function DWRFAT02
	aVend 	:= {}
	aVend1 	:= {}
	cPerg   := "DWRFAT02"
	_ValidPerg()
	
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório Compras Semanais dos Clientes'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	Local oSection5
	nX:= 1
	
	oReport := TReport():New("DWRFAT02",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Relatório Compras Semanais dos Clientes")
	
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	
	//SESSÃO 1 - ROTAS
	oSection1 := TRSection():New(oReport," ",{""})
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"VENDEDOR"	, 		" ","Rota"		    ,	   		      	,10,/*lPixel*/,{|| TRA->A1_VEND	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"NOMEVEN"    , 		" ","Nome Vendedor"	,         			,40,/*lPixel*/,{|| TRA->A3_NOME	},"LEFT",,,,,,,,.T.)
	
	
	//SESSÃO 2 - Clientes
	oSection2 := TRSection():New(oSection1," ",{""})
	oSection2:SetTotalInLine(.F.)
	//oSection2:SetLeftMargin(5)
	
	TRCell():New(oSection2,"CODCLI"	    , 		" ","Cod.Cli"		,	   		      	,10,/*lPixel*/,{|| TRA->A1_COD	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"LOJACLI"	, 		" ","Loja"	        ,         			,05,/*lPixel*/,{|| TRA->A1_LOJA	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"NOMECLI"	, 		" ","Nome Cliente"	,         			,30,/*lPixel*/,{|| TRA->A1_NOME	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"MUNIC"      , 		" ","Municipio"  	,    				,20,/*lPixel*/,{|| TRA->A1_MUN	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"POTENCIAL"	, 	    " ","Potencial"		,       			,10,/*lPixel*/,{|| _cPotencial  },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"FREQUEN"	,     	" ","Frequencia"	,   				,15,/*lPixel*/,{|| _cFrequen	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection2,"CANAL"    	,     	" ","Canal"	        ,   				,10,/*lPixel*/,{|| TRA->A1_CODCAN	},"LEFT",,,,,,,,,.F.)
	TRCell():New(oSection2,"SEGMENTO"   ,     	" ","Segmento"      ,   				,20,/*lPixel*/,{|| _cSegmento	},"LEFT",,,,,,,,,.F.)
	
	
	//SESSÃO 3 - Compras
	oSection3 := TRSection():New(oSection2," ",{""})
	oSection3:SetTotalInLine(.F.)
	oSection3:SetLeftMargin(05)
	
	TRCell():New(oSection3,"MES_ANO"	, 		" ","Mes/Ano"		,	   		      	  ,20,/*lPixel*/,{|| aSem[nX,1]	},"LEFT",,"LEFT",,,,,,.F.)
	TRCell():New(oSection3,"SEMANA"	    , 		" ","Semana"		,	   		      	  ,20,/*lPixel*/,{|| aSem[nX,2]	},"LEFT",,"LEFT",,,,,,.F.)
	TRCell():New(oSection3,"TOTAL"    , 		" ","Total"      	, "@E 999,999,999.99" ,15,/*lPixel*/,{|| aSem[nX,7]	},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection3,"IMPULSO"    , 		" ","Impulso"      	, "@E 999,999,999.99" ,15,/*lPixel*/,{|| aSem[nX,3]	},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection3,"TAKE"       , 		" ","Take-Home"     , "@E 999,999,999.99" ,15,/*lPixel*/,{|| aSem[nX,4]	},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection3,"SCOOP"      , 		" ","Scooping"      , "@E 999,999,999.99" ,15,/*lPixel*/,{|| aSem[nX,5]	},"RIGHT",,"RIGHT",,,,,,.F.)
	TRCell():New(oSection3,"OUTROS"      , 		" ","Outros"        , "@E 999,999,999.99" ,15,/*lPixel*/,{|| aSem[nX,6]	},"RIGHT",,"RIGHT",,,,,,.F.)
	
	
	//TRCell():New(oSection1,"NOMECLI"	, 		" ","Nome Cliente"	,         			,10,/*lPixel*/,{|| aVend[x,2]	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection1,"MUNIC"      , 		" ","Municipio"  	,    				,40,/*lPixel*/,{|| aVend[x,3]	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection1,"POTENCIAL"	, 	    " ","Potencial"		,       			,10,/*lPixel*/,{|| aVend[x,4]   },"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection1,"FREQUEN"	,     	" ","Frequencia"	,   				,10,/*lPixel*/,{|| aVend[x,5]	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection1,"CANAL"    	,     	" ","Canal"	        ,   				,10,/*lPixel*/,{|| aVend[x,6]	},"LEFT",,,,,,,,.T.)
	
	
	//SESSÃO 4 - Resumo
	oSection4 := TRSection():New(oReport," ",{""})
	oSection4:SetTotalInLine(.F.)
	
	
	TRCell():New(oSection4,"VENDEDOR"	, 		" ","Rota"		    ,	   		         ,10,/*lPixel*/,{|| aResumo[x,1]   	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection4,"CODCLI"	    , 		" ","Cod.Cli"		,	   		      	 ,10,/*lPixel*/,{|| aResumo[x,2]    },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"LOJACLI"	, 		" ","Loja"	        ,         			 ,05,/*lPixel*/,{|| aResumo[x,3]	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"NOMECLI"	, 		" ","Nome Cliente"	,         			 ,30,/*lPixel*/,{|| aResumo[x,4]	},"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"MUNIC"      , 		" ","Municipio"  	,    				 ,20,/*lPixel*/,{|| aResumo[x,5]    },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"FREQUEN"	,     	" ","Frequencia"	,   				 ,15,/*lPixel*/,{|| aResumo[x,6]    },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"POTENCIAL"	, 	    " ","Potencial"		,       			 ,15,/*lPixel*/,{|| aResumo[x,7]    },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection4,"CANAL"    	,     	" ","Canal"	        ,   				 ,15,/*lPixel*/,{|| aResumo[x,8]	},"LEFT",,,,,,,,,.F.)
	TRCell():New(oSection4,"SEGMENTO"   ,     	" ","Segmento"      ,   				 ,20,/*lPixel*/,{|| aResumo[x,9]	},"LEFT",,,,,,,,,.F.)
	TRCell():New(oSection4,"TOTAL"      , 		" ","Total"      	,"@E 999,999,999.99" ,15,/*lPixel*/,{|| aResumo[x,10]	},"RIGHT",,"RIGHT",,,,,,.F.)
	
	//SESSÃO 5 - Resumo Cidade
	oSection5 := TRSection():New(oReport," ",{""})
	oSection5:SetTotalInLine(.F.)
	
	
	TRCell():New(oSection5,"MUNIC"      , 		" ","Municipio"  	,    				 ,20,/*lPixel*/,{|| aResMuni[y,1]    },"LEFT",,,,,,,,.F.)
	TRCell():New(oSection5,"TOTAL"      , 		" ","Total"      	,"@E 999,999,999.99" ,15,/*lPixel*/,{|| aResMuni[y,2]	},"RIGHT",,"RIGHT",,,,,,.F.)
	
Return(oReport)


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(1):Section(1)
	Local oSection3 := oReport:Section(1):Section(1):Section(1)
	Local oSection4 := oReport:Section(2)
	Local oSection5 := oReport:Section(3)
	Local _cQuery := ""

	Private aResumo := {}
	Private aResMuni := {}
	
	cQuery := " SELECT SA1.A1_COD, "
	cQuery += "  SA1.A1_LOJA, "
	cQuery += "  SA1.A1_NOME, "
	cQuery += "  SA1.A1_VEND, "
	cQuery += "  SA3.A3_NOME, "
	cQuery += "  SA1.A1_MUN, "
	cQuery += "  SA1.A1_FREQUEN, "
	cQuery += "  SA1.A1_CODCAN, "
	cQuery += "  SA1.A1_KNVPOTE AS POTENCIAL, "
	cQuery += "  SA1.A1_WTIPNEG AS SEGMENTO "
	cQuery += "  FROM "+RetSqlName("SA1")+" SA1 , "+RetSqlName("SA3")+" SA3 "
	cQuery += "  WHERE SA1.D_E_L_E_T_ = '' "
	cQuery += "  AND SA3.D_E_L_E_T_ = '' "
	cQuery += "  AND SA1.A1_FILIAL = '"+xFilial("SA1")+"' "
	cQuery += "  AND SA3.A3_FILIAL = '"+xFilial("SA3")+"' "
	cQuery += "  AND SA3.A3_COD = SA1.A1_VEND "
	cQuery += "  AND SA1.A1_MSBLQL <>  '1' "
	If mv_par08 <> 5//todas 
		cQuery += "  AND SA1.A1_FREQUEN = '"+cValtochar(mv_par08)+" '
	Endif
	cQuery += "  AND SA1.A1_COD     BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
	cQuery += "  AND SA1.A1_VEND    BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery += "  ORDER BY SA1.A1_VEND, SA1.A1_COD, SA1.A1_LOJA "
	
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),'TRA',.F.,.F.)
	
	//MONTA ARRAY DE DADOS
	_cVend := ""
	_cCli := ""
	While !TRA->(Eof())
		
		If _cVend <> TRA->A1_VEND
			//na troca de vendedor imprime inicia a seção
			oReport:SkipLine()
			oSection1:Init()
			oSection1:PrintLine()
			_cVend :=  TRA->A1_VEND
			
		Endif
		
		oSection2:Init()
		_cPotencial := POTENCIAL(TRA->POTENCIAL)
		_cFrequen   := FREQUEN(TRA->A1_FREQUEN)
		
		DbSelectArea("SX5")
		DbSetOrder(1)
		If DbSeek(xFilial("SX5")+"Z5"+TRA->SEGMENTO+Space(02))
			_cSegmento  := SX5->X5_DESCRI
		Else
			_cSegmento  := ""
		Endif
		
		oSection2:PrintLine()
		oReport:SkipLine()
		
		//sql para montar array agrupando quantidades por semana
		
		
		_sQuery := ""
		_sQuery += " SELECT D2_EMISSAO, D2.D2_GRUPO, "
		_sQuery += "        SUM(D2.D2_QTSEGUM) AS LITROS, "
		_sQuery += "        SUM(D2.D2_TOTAL) AS VALOR, "
		_sQuery += "        SUM(D2.D2_QUANT) AS UNIDADES "
		_sQuery += "   FROM "+RetSqlName("SD2")+" D2, "
		_sQuery += "        "+RetSqlName("SF4")+" F4 "
		_sQuery += "  WHERE D2_FILIAL      = '"+xFilial("SD2") + "' "
		_sQuery += "    AND D2.D2_GRUPO    BETWEEN '0001' AND '0007' "
		_sQuery += "    AND D2_EMISSAO     BETWEEN '" + DTOS(MV_PAR01) + "' AND '"+ DTOS(MV_PAR02)+"' "
		//_sQuery += "    AND D2_CLIENTE     BETWEEN '" + MV_PAR05 + "' AND '"+ MV_PAR06+"' "
		_sQuery += "    AND D2_CLIENTE     = '" + TRA->A1_COD + "' 
		_sQuery += "    AND D2_LOJA     = '" + TRA->A1_LOJA + "'
		_sQuery += "    AND D2.D2_LOCAL    = '01' "
		_sQuery += "    AND D2.D2_TIPO     = 'N' "
		_sQuery += "    AND F4_FILIAL      = '"+xFilial("SF4")+"' "
		_sQuery += "    AND F4_CODIGO      = D2_TES"
		_sQuery += "    AND F4.F4_CALCLIT  = 'S' "
		_sQuery += "    AND D2.D_E_L_E_T_  = '' "
		_sQuery += "    AND F4.D_E_L_E_T_  = '' "
		_sQuery += " GROUP BY D2.D2_GRUPO, D2.D2_EMISSAO "
		_sQuery += " ORDER BY D2.D2_EMISSAO, D2.D2_GRUPO "
		
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),'TRB',.F.,.F.)
		DBSELECTAREA("TRB")
	
		
		oSection3:Init()
		aSem := {}
		Do While !TRB->(Eof())
			AADD( aSem, { 	ALLTRIM(STR(Month(STOD(TRB->D2_EMISSAO))))+"/"+ ALLTRIM(STR(Year(STOD(TRB->D2_EMISSAO)))) , RetWeek( STOD(TRB->D2_EMISSAO) ) ,TRB->D2_GRUPO,TRB->UNIDADES,TRB->LITROS,TRB->VALOR} )							
			TRB->(DbSkip())
		Enddo
		DBSELECTAREA("TRB")
		DBCLOSEAREA("TRB")
		
		
		
		aSem  :=  AjusArray( aSem )
				
		FOR nX :=  1 TO LEN(aSem)
			oSection3:PrintLine()
			
			
			//20160211 - acumula no array de resumo
			_nPosR :=  ascan (aResumo, {|x| x[2]+x[3] == TRA->A1_COD+TRA->A1_LOJA})
			If _nPosR == 0 
				aAdd(aResumo, {TRA->A1_VEND,TRA->A1_COD,TRA->A1_LOJA,TRA->A1_NOME, TRA->A1_MUN, _cFrequen,_cPotencial, TRA->A1_CODCAN, _cSegmento, aSem[nX][7]  })
			Else
				aResumo[_nPosR][10] += aSem[nX][7] //acumula o valor
			Endif
			
			
			//resumo municipio
			//20170105
			_nPosR :=  ascan (aResMuni, {|x| x[1] == TRA->A1_MUN})
			If _nPosR == 0 
				aAdd(aResMuni,{ TRA->A1_MUN,  aSem[nX][7]  })
			Else
				aResMuni[_nPosR][2] += aSem[nX][7] //acumula o valor
			Endif
			
			
			
		NEXT nX
		
		oSection3:Finish()
		oSection2:Finish()  
		//imprime dados semanais
		TRA->(DbSkip())
	Enddo
	
	oSection1:Finish()
	

	//Imprime resumo
	oSection4:Init()
	For x := 1 to len(aResumo)
		oSection4:PrintLine()
	Next
	oSection4:Finish()
	
	//Imprime aResMuni
	oSection5:Init()
	For y := 1 to len(aResMuni)
		oSection5:PrintLine()
	Next
	oSection5:Finish()
Return



//---------------------- PERGUNTAS

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Período De ?      	      ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{02,"Período Ate ?     	      ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{03,"Vendedor de ?    	      ",	"S", 6, 0, "",   	"SA3", {},                           ""})
	AADD(_aRegsPerg,{04,"Vendedor até ?           ",	"S", 6, 0, "",    	"SA3", {},                           ""})
	AADD(_aRegsPerg,{05,"Cliente de ?      	      ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{06,"Cliente até ?            ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{07,"Litros/Reais ?           ",	"N", 1, 0, "",   	""   , {"Unidades","Litros","Reais"},                           ""})
	AADD(_aRegsPerg,{08,"Frequencia ?             ",	"N", 1, 0, "",   	""   , {"Semanal","Bisemanal","Quinzenal 0","Quinzenal 1","Todos"},                           ""})
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return

STATIC FUNCTION RetWeek( _data  )
	
	LOCAL _num 
	LOCAL _dia    :=  Day( _data )
	
	IF _dia <= 7
		_num  := "1"
	ELSEIF _dia  > 7 .AND. _dia <= 14
		_num  := "2"
	ELSEIF _dia  > 14 .AND. _dia <= 21
		_num  := "3"
	ELSEIF _dia  > 21
		_num  := "4"
	ENDIF
	
RETURN (_num)

STATIC FUNCTION AjusArray( _aSem )
	
	LOCAL aSemana  := {}
	LOCAL x 
	LOCAL _impulso  := 0 
	LOCAL _TakeH    := 0
	LOCAL _Scooping := 0 
	LOCAL _Outros	:= 0
	LOCAL _Total	:= 0
	Local PosVal    := 4
	
	
	//4 - Unidades // 5 - litros  // 6 - reais
	If mv_par07 == 1
		PosVal    := 4
	Elseif mv_par07 == 2
		PosVal    := 5
	Elseif mv_par07 == 3
		PosVal    := 6
	Endif
	
	FOR x := 1 TO LEN( _aSem )
		
		IF x < LEN(_aSem) .AND. _aSem[x][1] == _aSem[x+1][1] .AND. _aSem[x][2] == _aSem[x+1][2] 
			
			IF _aSem[x][3]  == "0001"
				_impulso  += _aSem[x][PosVal]
			ELSEIF _aSem[x][3]  == "0002"
				_TakeH    += _aSem[x][PosVal]
			ELSEIF _aSem[x][3]  == "0003"	
				_Scooping += _aSem[x][PosVal]
			ELSE 
				_Outros  +=  _aSem[x][PosVal]		
			ENDIF	
			
			_Total += _aSem[x][PosVal]
		ELSE
		
			IF _aSem[x][3]  == "0001"
				_impulso  += _aSem[x][PosVal]
			ELSEIF _aSem[x][3]  == "0002"
				_TakeH    += _aSem[x][PosVal]
			ELSEIF _aSem[x][3]  == "0003"	
				_Scooping += _aSem[x][PosVal]
			ELSE 
				_Outros  +=  _aSem[x][PosVal]		
			ENDIF
			
			_Total += _aSem[x][PosVal]
			
			AADD(aSemana, { _aSem[x][1], _aSem[x][2], _impulso, _TakeH , _Scooping , _Outros, _Total })
			
			 _impulso  := 0 
			 _TakeH    := 0
			 _Scooping := 0 
			 _Outros   := 0
			 _Total    := 0
		ENDIF
				
	NEXT x 
	
RETURN(aSemana)


Static Function FREQUEN(_cFrequen)    

// Retorna a descricao da frequencia do cliente

cRet:=""
do case
   case _cFrequen=="1"
        cRet:="Semanal"
   case _cFrequen=="2"
        cRet:="Bisemanal"
   case _cFrequen=="3"
        cRet:="Quinzenal 0"
   case _cFrequen=="4"     
        cRet:="Quinzenal 1"
   case _cFrequen=="5"     
        cRet:="Outros"
   case _cFrequen=="6"     
        cRet:="Funcionario"
   case _cFrequen=="7" //20180510     
        cRet:="Funcionario"        
endcase

return(cRet) 



Static Function POTENCIAL(_cPoten)    

// Retorna a descricao da frequencia do cliente

cRet:=""
do case
   case _cPoten=="P"
        cRet:="Platinum"
   case _cPoten=="B"
        cRet:="Bronze"
   case _cPoten=="S"
        cRet:="Silver"
   case _cPoten=="G"     
        cRet:="Gold"
endcase

return(cRet) 