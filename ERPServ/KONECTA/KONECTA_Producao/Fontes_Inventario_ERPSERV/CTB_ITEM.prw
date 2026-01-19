User Function ItemCTB(c_chave,c_tabela)

Local a_ret
c_tabela:= Upper(c_tabela)
c_chave := Upper(c_chave)
c_CodItem  := ""

If c_tabela = 'SA1'
	a_ret := getadvfval("SA1",{"A1_COD","A1_LOJA","A1_NOME"},Xfilial("SA1")+c_chave,1,{})
Elseif c_tabela = 'SA2'
	a_ret := getadvfval("SA2",{"A2_COD","A2_LOJA","A2_NOME"},Xfilial("SA2")+c_chave,1,{})
Else
	Return nil
Endif

// ITEM CONTABIL (CLIENTE)
If c_tabela = 'SA1'
	If Len(a_ret)  > 0  .and. !Empty(a_ret[1]) .and. !Empty(a_ret[2])
		Dbselectarea("CTD")
		CTD->(Dbgotop())
		Dbsetorder(1)	// CTD_FILIAL, CTD_ITEM
		If !Dbseek(Xfilial("CTD")+"C"+a_ret[1]+a_ret[2],.T.)
			Reclock("CTD",.T.)
			CTD->CTD_FILIAL	:=	xFilial("CTD")
			CTD->CTD_ITEM 	:=	"C"+a_ret[1]+a_ret[2]
			CTD->CTD_CLASSE	:=	'2'
			CTD->CTD_DESC01	:=	Left(a_ret[3],80)				//VERIFICAR O TAMANHO DO CAMPO RAZÃO DO CLIENTE
			CTD->CTD_BLOQ	:=	'2'
			CTD->CTD_DTEXIS :=  CTOD('01/01/80')
			CTD->CTD_ITLP 	:=	"C"+a_ret[1]+a_ret[2]
                        CTD->CTD_NORMAL :=      '2'  
			CTD->CTD_CLOBRG	:= 	'2'
			CTD->CTD_ACCLVL	:= 	'1'
			MsUnlock()
		EndIf
	Endif
Elseif c_tabela = 'SA2'
	If Len(a_ret)  > 0  .and. !Empty(a_ret[1]) .and. !Empty(a_ret[2])
		Dbselectarea("CTD")
		CTD->(Dbgotop())
		Dbsetorder(1)	// CTD_FILIAL, CTD_ITEM
		If !Dbseek(Xfilial("CTD")+"F"+a_ret[1]+a_ret[2],.T.)
			Reclock("CTD",.T.)
			CTD->CTD_FILIAL	:=	xFilial("CTD")
			CTD->CTD_ITEM 	:=	"F"+a_ret[1]+a_ret[2]
			CTD->CTD_CLASSE	:=	'2'
			CTD->CTD_DESC01	:=	Left(a_ret[3],80)				//VERIFICAR O TAMANHO DO CAMPO RAZÃO DO FORNECEDOR.
			CTD->CTD_BLOQ	:=	'2'
			CTD->CTD_DTEXIS :=  CTOD('01/01/80')
			CTD->CTD_ITLP 	:=	"F"+a_ret[1]+a_ret[2]
                        CTD->CTD_NORMAL :=      '1'  
			CTD->CTD_CLOBRG	:= 	'2'
			CTD->CTD_ACCLVL	:= 	'1'
			MsUnlock()
		EndIf
	Endif
Else
	Return nil
Endif

If c_tabela = 'SA1'
	c_CodItem := "C"+a_ret[1]+a_ret[2]
Elseif c_tabela = 'SA2'
	c_CodItem := "F"+a_ret[1]+a_ret[2]
Else
	Return nil
Endif

Return c_CodItem
