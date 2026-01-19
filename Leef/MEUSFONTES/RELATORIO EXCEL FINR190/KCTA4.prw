user function KCTA4()
	Local cTXT:=""
	Local aPerg := {}
	Private aParUsu:={}
	Private cPerg  := Pad("SERGIO1",Len(SX1->X1_GRUPO))
	Private cNmPgArq    :="Pergunte_"+alltrim(cPerg)+"_"+fwtimestamp(1)+"_"+alltrim(cvaltochar(RetCodUsr()))+"_"+alltrim(UsrRetName(RetCodUsr()))+".txt"

	aAdd(   aPerg , {   "1", "Da data de baixa ?"            , "mv_ch1",  "C",  13 , 0 ,"MV_PAR01 ","G" ,"", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "2", "Ate a data da baixa ?"         , "mv_ch2",  "C",  13 , 0 ,"MV_PAR02 ","G" ,"", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "3", "Do Banco?"                     , "mv_ch3",  "D",  08 , 0 ,"MV_PAR03 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "4", "Até o Banco?"                  , "mv_ch4",  "D",  08 , 0 ,"MV_PAR04 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "5", "Da Natureza?"                  , "mv_ch5",  "D",  08 , 0 ,"MV_PAR05 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "6", "Ate a Natureza?"               , "mv_ch6",  "D",  08 , 0 ,"MV_PAR06 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "7", "Do Código ?"                   , "mv_ch7",  "D",  08 , 0 ,"MV_PAR07 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "8", "Até o Código ?"                , "mv_ch8",  "D",  08 , 0 ,"MV_PAR08 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "9", "Da data digitacao ?"           , "mv_ch9",  "D",  08 , 0 ,"MV_PAR09 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "10", "Ate data digitacao ?"         , "mv_ch10", "D",  08 , 0 ,"MV_PAR10 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "11", "Do Movimento ?"               , "mv_ch11", "D",  08 , 0 ,"MV_PAR11 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "12", "Qual Moeda ?"                 , "mv_ch12", "D",  08 , 0 ,"MV_PAR12 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "13", "Qual Histórico ?"             , "mv_ch13", "D",  08 , 0 ,"MV_PAR13 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "14", "Imprime Baixas ?"             , "mv_ch14", "D",  08 , 0 ,"MV_PAR14 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "15", "Situacoes ?"                  , "mv_ch15", "D",  08 , 0 ,"MV_PAR15 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "16", "Cons.Mov.Fin. da Baixa ?"     , "mv_ch16", "D",  08 , 0 ,"MV_PAR16 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "17", "Cons.filiais abaixo ?"        , "mv_ch17", "D",  08 , 0 ,"MV_PAR17 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "18", "Da Filial ?"                  , "mv_ch18", "D",  08 , 0 ,"MV_PAR18 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "19", "Ate a Filial ?"               , "mv_ch19", "D",  08 , 0 ,"MV_PAR19 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "20", "Do Lote ?"                    , "mv_ch20", "D",  08 , 0 ,"MV_PAR20 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "21", "Ate o Lote ?"                 , "mv_ch21", "D",  08 , 0 ,"MV_PAR21 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "22", "Da Loja ?"                    , "mv_ch22", "D",  08 , 0 ,"MV_PAR22 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "23", "Ate a Loja ?"                 , "mv_ch23", "D",  08 , 0 ,"MV_PAR23 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "24", "NCC Compensados ?"            , "mv_ch24", "D",  08 , 0 ,"MV_PAR24 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "25", "Outras Moedas ?"              , "mv_ch25", "D",  08 , 0 ,"MV_PAR25 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "26", "Do prefixo ?"                 , "mv_ch26", "D",  08 , 0 ,"MV_PAR26 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "27", "Ate o prefixo ?"              , "mv_ch27", "D",  08 , 0 ,"MV_PAR27 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "28", "Imprimir tipos ?"             , "mv_ch28", "D",  08 , 0 ,"MV_PAR28 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "29", "Nao imprimir tipos ?"         , "mv_ch29", "D",  08 , 0 ,"MV_PAR29 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "30", "Imprime Nome ?"               , "mv_ch30", "D",  08 , 0 ,"MV_PAR30 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "31", "Da data Vencto Tit. ?"        , "mv_ch31", "D",  08 , 0 ,"MV_PAR31 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "32", "Ate data Vencto Tit. ?"       , "mv_ch32", "D",  08 , 0 ,"MV_PAR32 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "33", "Da Filial Origem ?"           , "mv_ch33", "D",  08 , 0 ,"MV_PAR33 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "34", "Até Filial Origem ?"          , "mv_ch34", "D",  08 , 0 ,"MV_PAR34 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "35", "Imprime Incl. Adiantamentos ?", "mv_ch35", "D",  08 , 0 ,"MV_PAR35 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "36", "Imprime Titulos em Carteira ?", "mv_ch36", "D",  08 , 0 ,"MV_PAR36 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "37", "Imprime cheque aglutinado ?"  , "mv_ch37", "D",  08 , 0 ,"MV_PAR37 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "38", "Cons. Nat. Aglutinadas ?"     , "mv_ch38", "D",  08 , 0 ,"MV_PAR38 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "39", "Filtrar Natureza Por ?"       , "mv_ch39", "D",  08 , 0 ,"MV_PAR39 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "40", "Seleciona Filiais ?"          , "mv_ch40", "D",  08 , 0 ,"MV_PAR40 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "41", "Coluna Valor Original ?"      , "mv_ch41", "D",  08 , 0 ,"MV_PAR41 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	aAdd(   aPerg , {   "42", "Cons. Bx. por mov. bancaria ?", "mv_ch42", "D",  08 , 0 ,"MV_PAR42 ","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
	DbSelectArea("SX1")
	DbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !DbSeek(cPerg + aPerg[nn,1] )
			RecLock("SX1",.T.)
			Replace ;
				X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
				X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
				X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
				X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
				X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
				X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
				X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
				X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
				X1_Picture   With aPerg[nn,16]
			MsUnlock()
		End
	Next
	Pergunte(cPerg,.T.)
	cTxt := GrvPrgt(cPerg,aPerg,@aParUsu,cNmPgArq)
return(aPerg,aParUsu)

static function GrvPrgt(cPerg,aPerg,aParUsu,cNmPgArq)
	Local nn := 1
	Local cTxt:=''
	For nn := 1 to Len( aPerg )
		cVarPerg:= alltrim(aPerg[nn,07])
		xVarPerg:=''
		if aPerg[nn,04] == "D"
			xVarPerg := dtoc(&cVarPerg)
		elseif aPerg[nn,05] == 1  .and.  empty(aPerg[nn,10])
			xVarPerg := cvaltochar(&cVarPerg)
		elseif aPerg[nn,05] == 1  .and. !(empty(aPerg[nn,10]))
			xVarPerg := iif(&cVarPerg == 1 , aPerg[nn,10], aPerg[nn,11])
		else
			xVarPerg := cvaltochar(&cVarPerg)
		endif
		cTxt+= aPerg[nn,2] + ' -> ' + xVarPerg + CRLF
		aadd(aParUsu,{aPerg[nn,2], xVarPerg})
	Next
	MEMOWRITE( "c:\leef\"+cNmPgArq ,cTxt ) // Grava query na pasta cprova
return(cTxt)
