#INCLUDE 'TOTVS.CH'


/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fBaixa  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/10/04		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para realizar baixa dos titulos via ExecAuto         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


/* 
gwOp = 1 - Baixa Automatica
gwOp = 2 - Efetivacao de Perda
*/

/*
gwOpc = 3 - Baixa de Título
gwOpc = 5 - Cancelamento de baixa
gwOpc = 6 - Exclusão de Baixa
*/   

User Function fBaixa(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValor,gwHist,gwMotBx,gwOp,gwOpc)
	local lRet := .T.

	Local aBaixa := {}

	local gwBanco := ""
	local gwAgencia := ""
	local gwConta := ""
	local gwValTit :=  gwValor
	
	default gwMotBx := "" 

	PRIVATE lMsErroAuto := .F. 

	if gwOp = 1

		gwHist := 'BX AUT '+gwHist

		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))//CTT_FILIAL, CTT_CUSTO, R_E_C_N_O_, D_E_L_E_T_

		CTT->(DbGoTop())

		if CTT->(DbSeek(xFilial("CTT") + gwCCusto ))
			//gwBanco := CTT->CTT_XBANCO
			//gwAgencia := CTT->CTT_XAGEN
			//gwConta := CTT->CTT_XCONT
		endif

	elseif gwOp = 2
		gwHist := 'PERDA '+gwHist
	elseif gwOp = 3
		gwHist := gwHist
	endif
	
	if gwOpc == 3
		aBaixa := {;
		{"E1_PREFIXO"  ,gwPrefixo              ,Nil    },;
		{"E1_NUM"      ,gwNumero	           ,Nil    },;
		{"E1_PARCELA"  ,gwParcela			   ,Nil	   },;
		{"E1_TIPO"     ,gwTipo                 ,Nil    },;
		{"AUTMOTBX"    ,gwMotBx                ,Nil    },;
		{"AUTBANCO"    ,gwBanco                ,Nil    },;
		{"AUTAGENCIA"  ,gwAgencia              ,Nil    },;
		{"AUTCONTA"    ,gwConta          	   ,Nil    },;
		{"AUTDTBAIXA"  ,dDataBase              ,Nil    },;
		{"AUTDTCREDITO",dDataBase              ,Nil    },;
		{"AUTHIST"     ,gwHist 			       ,Nil    },;
		{"AUTJUROS"    ,0                      ,Nil,.T.},;
		{"AUTVALREC"   ,gwValor                ,Nil    }}

		Pergunte("FIN070",.F.)

		MSExecAuto({|x,y| Fina070(x,y)},aBaixa,gwOpc) 
	elseif gwOpc == 6
		aBaixa := {;
		{"E1_PREFIXO"      , gwPrefixo         , nil},;
		{"E1_NUM"          , gwNumero              , nil},;
		{"E1_PARCELA"      , gwParcela         , nil},;
		{"E1_TIPO"         , gwTipo           , nil},;
		{"E1_CLIENTE"      , gwCliente        , nil},;
		{"E1_LOJA"         , gwLoja          ,nil}}

		MSExecAuto({|x,y| Fina070(x,y)},aBaixa,gwOpc) 
	endif



	If lMsErroAuto

		cEvento := '992'
		cError := "Segue log do erro em anexo."
		cAssunto := "Erro ao escrever o titulo no sistema"

		cPath   := "\openroad\"
		cNomeArq  := "ErrorLog-dtIn_"+DtoS(date())+'-'+strtran(time(),':','-')+".txt"
		MostraErro(cPath, cNomeArq)

		cFile := cPath + cNomeArq

		U_fEmail(cAssunto,cError,cFile,cEvento)

		cError := "Erro na baixa do titulo log enviado para responsavel por email"

		return .F.

	Else
		if(FWIsInCallStack("U_fAglutina"))
			u_GwLog("\openroad\BaixasOpenRoad.log","Baixa do titulo por AGLUTINACAO Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
		else
			u_GwLog("\openroad\BaixasOpenRoad.log","Baixa do titulo Prefixo:"+alltrim(gwPrefixo) +" Numero: "+alltrim(gwNumero)+ " Tipo: "+alltrim(gwTipo) +" Parcela: "+alltrim(gwParcela) +" Valor: "+cValtoChar(gwValTit)+" realizado com sucesso.")
		endif
		

	Endif

Return lRet