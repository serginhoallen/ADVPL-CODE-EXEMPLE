#INCLUDE 'Protheus.ch'

// Libera os pedidos Chargify específicos

User Function SO_FATCHAR()

    Local cQuery := ''
    Local cNumeroNFS := ''
    Local nQtdLib   := 0
    Local aPvlNfs := {}

    RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    IIF( Select('T_SC5E6')  !=0, T_SC5E6->(DbCLoseArea()  ), ) // Tabela amarrando produto x SKU
	cQuery := "SELECT C6_NUM FROM SC6010 "
    cQuery += "WHERE ( "
    cQuery += "C6_NUM = '426340' or "
    cQuery += "C6_NUM = '426341' or "
    cQuery += "C6_NUM = '426342' or "
    cQuery += "C6_NUM = '437574' or "
    cQuery += "C6_NUM = '437573' or "
    cQuery += "C6_NUM = '437694' or "
    cQuery += "C6_NUM = '437698' or "
    cQuery += "C6_NUM = '437697' or "
    cQuery += "C6_NUM = '437744' or "
    cQuery += "C6_NUM = '437751' or "
    cQuery += "C6_NUM = '437754' or "
    cQuery += "C6_NUM = '437773' or "
    cQuery += "C6_NUM = '437804' or "
    cQuery += "C6_NUM = '437860' or "
    cQuery += "C6_NUM = '437876' or "
    cQuery += "C6_NUM = '437878' or "
    cQuery += "C6_NUM = '437884' or "
    cQuery += "C6_NUM = '437891' or "
    cQuery += "C6_NUM = '437905' or "
    cQuery += "C6_NUM = '437906' or "
    cQuery += "C6_NUM = '438000' or "
    cQuery += "C6_NUM = '438021' or "
    cQuery += "C6_NUM = '438050' or "
    cQuery += "C6_NUM = '438053' or "
    cQuery += "C6_NUM = '438103' or "
    cQuery += "C6_NUM = '438109' or "
    cQuery += "C6_NUM = '438123' or "
    cQuery += "C6_NUM = '438145' or "
    cQuery += "C6_NUM = '438157' or "
    cQuery += "C6_NUM = '438158' or "
    cQuery += "C6_NUM = '438160' or "
    cQuery += "C6_NUM = '438213' or "
    cQuery += "C6_NUM = '438256' or "
    cQuery += "C6_NUM = '438262' or "
    cQuery += "C6_NUM = '438266' or "
    cQuery += "C6_NUM = '438269' or "
    cQuery += "C6_NUM = '438270' or "
    cQuery += "C6_NUM = '438275' or "
    cQuery += "C6_NUM = '438313' or "
    cQuery += "C6_NUM = '438312' or "
    cQuery += "C6_NUM = '438324' or "
    cQuery += "C6_NUM = '438329' or "
    cQuery += "C6_NUM = '438331' or "
    cQuery += "C6_NUM = '438339' or "
    cQuery += "C6_NUM = '438343' or "
    cQuery += "C6_NUM = '438349' or "
    cQuery += "C6_NUM = '438352' or "
    cQuery += "C6_NUM = '438371' or "
    cQuery += "C6_NUM = '438390' or "
    cQuery += "C6_NUM = '438399' or "
    cQuery += "C6_NUM = '438402' or "
    cQuery += "C6_NUM = '438411' or "
    cQuery += "C6_NUM = '438429' or "
    cQuery += "C6_NUM = '438438' or "
    cQuery += "C6_NUM = '438501' or "
    cQuery += "C6_NUM = '438507' or "
    cQuery += "C6_NUM = '438540' or "
    cQuery += "C6_NUM = '438553' or "
    cQuery += "C6_NUM = '438578' or "
    cQuery += "C6_NUM = '438604' or "
    cQuery += "C6_NUM = '438618' or "
    cQuery += "C6_NUM = '438621' or "
    cQuery += "C6_NUM = '438668' or "
    cQuery += "C6_NUM = '438672' or "
    cQuery += "C6_NUM = '438685' or "
    cQuery += "C6_NUM = '438689' or "
    cQuery += "C6_NUM = '438696' or "
    cQuery += "C6_NUM = '438710' or "
    cQuery += "C6_NUM = '438716' or "
    cQuery += "C6_NUM = '438721' or "
    cQuery += "C6_NUM = '438727' or "
    cQuery += "C6_NUM = '438734' or "
    cQuery += "C6_NUM = '438741' or "
    cQuery += "C6_NUM = '438745' or "
    cQuery += "C6_NUM = '438749' or "
    cQuery += "C6_NUM = '438756' or "
    cQuery += "C6_NUM = '438761' or "
    cQuery += "C6_NUM = '438776' or "
    cQuery += "C6_NUM = '438779' or "
    cQuery += "C6_NUM = '438782' or "
    cQuery += "C6_NUM = '438786' or "
    cQuery += "C6_NUM = '438790' or "
    cQuery += "C6_NUM = '438793' or "
    cQuery += "C6_NUM = '438801' or "
    cQuery += "C6_NUM = '438802' or "
    cQuery += "C6_NUM = '438805' or "
    cQuery += "C6_NUM = '438809' or "
    cQuery += "C6_NUM = '438812' or "
    cQuery += "C6_NUM = '438814' or "
    cQuery += "C6_NUM = '438815' or "
    cQuery += "C6_NUM = '438822' or "
    cQuery += "C6_NUM = '438832' or "
    cQuery += "C6_NUM = '438835' or "
    cQuery += "C6_NUM = '438838' or "
    cQuery += "C6_NUM = '438839' or "
    cQuery += "C6_NUM = '438849' or "
    cQuery += "C6_NUM = '438856' or "
    cQuery += "C6_NUM = '438879' or "
    cQuery += "C6_NUM = '438893' or "
    cQuery += "C6_NUM = '438895' or "
    cQuery += "C6_NUM = '438910' or "
    cQuery += "C6_NUM = '438913' or "
    cQuery += "C6_NUM = '438936' or "
    cQuery += "C6_NUM = '438938' or "
    cQuery += "C6_NUM = '438955' or "
    cQuery += "C6_NUM = '438956' or "
    cQuery += "C6_NUM = '438960' or "
    cQuery += "C6_NUM = '438962' or "
    cQuery += "C6_NUM = '438968' or "
    cQuery += "C6_NUM = '438986' or "
    cQuery += "C6_NUM = '438987' or "
    cQuery += "C6_NUM = '438990' or "
    cQuery += "C6_NUM = '438994' or "
    cQuery += "C6_NUM = '438996' or "
    cQuery += "C6_NUM = '439001' or "
    cQuery += "C6_NUM = '439002' or "
    cQuery += "C6_NUM = '439005' or "
    cQuery += "C6_NUM = '439011' or "
    cQuery += "C6_NUM = '439012' or "
    cQuery += "C6_NUM = '439021' or "
    cQuery += "C6_NUM = '439027' or "
    cQuery += "C6_NUM = '439058' or "
    cQuery += "C6_NUM = '439082' or "
    cQuery += "C6_NUM = '439087' or "
    cQuery += "C6_NUM = '439090' or "
    cQuery += "C6_NUM = '439100' or "
    cQuery += "C6_NUM = '439112' or "
    cQuery += "C6_NUM = '439124' or "
    cQuery += "C6_NUM = '439126' or "
    cQuery += "C6_NUM = '439135' or "
    cQuery += "C6_NUM = '439148' or "
    cQuery += "C6_NUM = '439163' or "
    cQuery += "C6_NUM = '439165' or "
    cQuery += "C6_NUM = '439168' or "
    cQuery += "C6_NUM = '439170' or "
    cQuery += "C6_NUM = '439172' or "
    cQuery += "C6_NUM = '439173' or "
    cQuery += "C6_NUM = '439174' or "
    cQuery += "C6_NUM = '439189' or "
    cQuery += "C6_NUM = '439192' or "
    cQuery += "C6_NUM = '439198' or "
    cQuery += "C6_NUM = '439217' or "
    cQuery += "C6_NUM = '439226' or "
    cQuery += "C6_NUM = '439231' or "
    cQuery += "C6_NUM = '439235' or "
    cQuery += "C6_NUM = '439243' or "
    cQuery += "C6_NUM = '439245' or "
    cQuery += "C6_NUM = '439248' or "
    cQuery += "C6_NUM = '439250' or "
    cQuery += "C6_NUM = '439249' or "
    cQuery += "C6_NUM = '439259' or "
    cQuery += "C6_NUM = '439273' or "
    cQuery += "C6_NUM = '439280' or "
    cQuery += "C6_NUM = '439283' or "
    cQuery += "C6_NUM = '439282' or "
    cQuery += "C6_NUM = '439291' or "
    cQuery += "C6_NUM = '439295' or "
    cQuery += "C6_NUM = '439299' or "
    cQuery += "C6_NUM = '439300' or "
    cQuery += "C6_NUM = '439309' or "
    cQuery += "C6_NUM = '439323' or "
    cQuery += "C6_NUM = '439326' or "
    cQuery += "C6_NUM = '439330' or "
    cQuery += "C6_NUM = '439346' or "
    cQuery += "C6_NUM = '439356' or "
    cQuery += "C6_NUM = '439358' or "
    cQuery += "C6_NUM = '439363' or "
    cQuery += "C6_NUM = '439365' or "
    cQuery += "C6_NUM = '439379' or "
    cQuery += "C6_NUM = '439381' or "
    cQuery += "C6_NUM = '439388' or "
    cQuery += "C6_NUM = '439390' or "
    cQuery += "C6_NUM = '439392' or "
    cQuery += "C6_NUM = '439391' or "
    cQuery += "C6_NUM = '439393' or "
    cQuery += "C6_NUM = '439398' or "
    cQuery += "C6_NUM = '439411' or "
    cQuery += "C6_NUM = '439412' or "
    cQuery += "C6_NUM = '439423' or "
    cQuery += "C6_NUM = '439427' or "
    cQuery += "C6_NUM = '437827' or "
    cQuery += "C6_NUM = '441056' or "
    cQuery += "C6_NUM = '441057' or "
    cQuery += "C6_NUM = '441054') "
    cQuery += "group by C6_NUM"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SC5E6", .T., .T. )	

    While !T_SC5E6->(EOF())
        DBSelectArea("SC6")
	    SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	    SC6->(DBSeek(xFilial("SC6")+T_SC5E6->C6_NUM))
		
		While (! SC6->(eof())) .and. SC6->C6_NUM == T_SC5E6->C6_NUM
			nQtdLib := 0
            nQtdLib := SC6->C6_QTDVEN
			nQtdLib := MaLibDoFat(SC6->(RecNo()),nQtdLib,,,.T.,.T.,.F.,.F.)
			SC6->(dbskip())	
		EndDo 
		
	    aPvlNfs := {}
		DBSelectArea("SC9")
	    dbSetOrder(1)  //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	    IF dbSeek(xFilial("SC9")+T_SC5E6->C6_NUM) //DOC
	    	While SC9->C9_PEDIDO == T_SC5E6->C6_NUM
	    		DBSelectArea("SC5")
	    		SC5->(DBSetOrder(1)) //C5_FILIAL+C6_NUM
	    		SC5->(DBSeek(xFilial("SC5")+T_SC5E6->C6_NUM))
				RecLock("SC5", .F. ) 
					SC5->C5_LIBEROK := 'S'
				MsUnlock()

	    		DBSelectArea("SC6")
	    		SC6->(DBSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
	    		SC6->(DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))

	    		DBSelectArea("SE4")
	    		SE4->( dbSetOrder(1) ) //E4_FILIAL+E4_CODIGO
	    		SE4->( dbSeek(xFilial("SE4")+SC5->C5_CONDPAG) )

	    		DBSelectArea("SB1")
	    		SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
	    		SB1->( dbSeek(xFilial("SB1")+SC9->C9_PRODUTO) )

	    		DBSelectArea("SB2")
	    		SB2->( dbSetOrder(1) ) //B2_FILIAL+B2_COD+B2_LOCAL
	    		SB2->( dbSeek(xFilial("SB2")+SC9->C9_PRODUTO) )

	    		DBSelectArea("SF4")
	    		SF4->( dbSetOrder(1) ) //F4_FILIAL+F4_CODIGO
	    		SF4->( dbSeek(xFilial("SF4")+SC6->C6_TES) )

	            Aadd(aPvlNfs,{; 
	            SC9->C9_PEDIDO	,;
	            SC9->C9_ITEM 	,;
	            SC9->C9_SEQUEN 	,;
	            SC9->C9_QTDLIB 	,;
	            SC9->C9_PRCVEN 	,;
	            SC9->C9_PRODUTO	,;
	            .f.            	,;
	            SC9->(RecNo()) 	,;
	            SC5->(RecNo()) 	,;
	            SC6->(RecNo()) 	,;
	            SE4->(RecNo()) 	,;
	            SB1->(RecNo()) 	,;
	            SB2->(RecNo()) 	,;
	            SF4->(RecNo()) 	})

	    		dbSelectArea("SC9")
	    		SC9->(DBSkip())
            EndDo
	    ENDIF

        If LEN(aPvlNfs)>0
	    	If AllTrim(aPvlNfs[1][6]) == '001748' .OR. AllTrim(aPvlNfs[1][6]) == '001749'  // Produtos CRM que geram SVA
	    		cNumeroNFS	:= Tabela("01","SVA")
	    		cSerie := 'SVA'
	    	Else // Outros produtos do CRM e Chargify geram RSP
	    		cNumeroNFS	:= Tabela("01","RSP")
	    		cSerie := 'RSP'
	    	EndIf 

	    	MSGRUN(oemtoansi("    Gerando NF de Saída "+cNumeroNFS+" para pedido "+Alltrim(T_SC5E6->C6_NUM)+"..."),"",{|| inkey(1)})
			MaPvlNfs( aPvlNfs, cSerie, .F., .F., .F., .F., .F., 3, 3, .T., .F., "",)
	    EndIf
        T_SC5E6->(dbSkip())
    EndDo 
Return
