#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED322    ºAutor  ³Willian Wamser Rosa    º Data ³  26/02/20º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria estrutura do relatório                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED322()
**********************
    Local oReport
    Local cPerg	:= 'VED322'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()
    Local oReport

    Local oSection1
    oReport := TReport():New('VED322',"Relatório de pedidos por grupo de cliente",,{|oReport| PrintReport(oReport)},"Relatório de pedidos por grupo de cliente")
    oReport:SetLandscape()	
    oReport:SetTotalInLine(.F.)

    oSection1 := TRSection():New(oReport,"Pedidos por grupo de cliente",{"QRY"},/*Ordem*/)
    oSection1:SetHeaderBreak()
    oSection1:SetReadOnly()

    //monta cabeçalho
	
	TRCell():New(oSection1,"C6_NUM"	            ,"QRY","Pedido"   	            ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C5_EMISSAO"		    ,"QRY","Data Emissão"		    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_ENTREG"		    ,"QRY","Data Entrega"	        ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_PRODUTO"		    ,"QRY","Cód. Produto"	        ,,25,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_QTDVEN"		    ,"QRY","Quantidade"	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_VALOR"		    ,"QRY","Valor"	   	            ,"@E 999,999,999.99",15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"C6_PEDCLI"		    ,"QRY","Ped. Cliente"	   	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_CLI"		        ,"QRY","Cód. Cliente"	  	    ,,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"A1_NOME"		    ,"QRY","Nome Cliente"	   	    ,,60,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"C6_LOJA"		    ,"QRY","Loja"	                ,,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"A1_EST"		        ,"QRY","Estado"      	   	    ,,15,.F.,/*{|| code-block de impressao }*/)    
    TRCell():New(oSection1,"A1_MUN"		        ,"QRY","Cidade"                 ,,20,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"ACY_DESCRI"		    ,"QRY","Grupo Cliente"          ,,50,.F.,/*{|| code-block de impressao }*/)

    //oBreak := TRBreak():New(oSection1, {|| QRY->NUMERO } , {|| "S U B - T O T A L --->" },.F. )

    
    TRFunction():New(oSection1:Cell("C6_QTDVEN"),"QTDE","SUM",,,			"@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    TRFunction():New(oSection1:Cell("C6_VALOR"),"VLR","SUM",,,		        "@E 999,999,999.99"/*cPicture*/,/*uFormula*/,/*secao*/.F.,/*report*/.T.,/*pagina*/.F.)
    
    oSection1:SetTotalInLine(.F.)

Return oReport

Static Function PrintReport(oReport)
    Local oSection1 := oReport:Section(1) 
    Local cQuery:=""

    cQuery+=" SELECT " 
    cQuery+="   C6_NUM, "
    cQuery+="   C5_EMISSAO, "
    cQuery+="   C6_ENTREG, "
    cQuery+="   C6_PRODUTO, "
    cQuery+="   C6_QTDVEN, "
    cQuery+="   C6_VALOR, "
    cQuery+="   C6_PEDCLI, "
    cQuery+="   C6_CLI, "
    cQuery+="   C6_LOJA, "
    cQuery+="   A1_EST, "
    cQuery+="   A1_MUN, "
    cQuery+="   A1_NOME, "
    cQuery+="   ACY_DESCRI "
    cQuery+=" FROM  "
    cQuery+="   SC6010 C6  "
    cQuery+="       INNER JOIN SA1010 A1 ON "
    cQuery+="           C6_CLI = A1_COD AND A1_LOJA=C6_LOJA  "
    cQuery+="       INNER JOIN ACY010 AC ON "
    cQuery+="           AC.ACY_GRPVEN = A1_GRPVEN "
    cQuery+="       INNER JOIN SC5010 C5 ON "
    cQuery+="           C5_NUM = C6_NUM AND C6_CLI = C5_CLIENT AND C6_LOJA = C5_LOJACLI "
    cQuery+=" WHERE A1.D_E_L_E_T_ = ' ' "
    cQuery+="   AND C6.D_E_L_E_T_ = ' ' "
    cQuery+="   AND C5.D_E_L_E_T_ = ' ' "
    cQuery+="   AND AC.D_E_L_E_T_ = ' ' "
    cQuery+="   AND A1_FILIAL = ' ' "
    cQuery+="   AND ACY_FILIAL = ' ' "
    cQuery+="   AND C6_FILIAL ='01' "
    cQuery+="   AND C5_FILIAL ='01' "
    cQuery+="   AND C5_NUM BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' " 
    cQuery+="   AND C5_CLIENT BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' " 
    cQuery+="   AND A1_GRPVEN BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' " 
    cQuery+="   AND C6_ENTREG BETWEEN '"+DTOS(mv_par07)+"' AND '"+DTOS(mv_par08)+"' " 
    cQuery+="   AND C5_EMISSAO BETWEEN '"+DTOS(mv_par09)+"' AND '"+DTOS(mv_par10)+"' " 
    cQuery+="   AND C6_QTDVEN <> C6_QTDENT "
    cQuery+="   AND C6_BLQ <> 'R' "
    
    If(mv_par11=1) //Sim
        cQuery+="   AND C5_LIBEROK = 'S' "
    ElseIf(mv_par11=2) //Não
        cQuery+="   AND C5_LIBEROK = '' "
    ElseIf(mv_par11=3) //Ambos
        //NÃO FAZ NADA
    EndIf

  //  cQuery+="   AND C6_PRODUTO in  "
  //  cQuery+=" (SELECT "
  //  cQuery+="   C9_PRODUTO "
  //  cQuery+="  FROM "
  //  cQuery+="   SC9010 "
  //  cQuery+="  WHERE "
  //  cQuery+="   C9_FILIAL ='01'  "
  //  cQuery+="   AND D_E_L_E_T_ = ' ' "
  // cQuery+="   AND C9_PEDIDO = C6_NUM "
  //  cQuery+="   AND C6_PRODUTO = C6_PRODUTO) "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif
	
	cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    TCSetField("QRY","C6_NUM","C")
    TCSetField("QRY","C5_EMISSAO","D")
	TCSetField("QRY","C6_ENTREG","D")
	TCSetField("QRY","C6_PRODUTO","C")
	TCSetField("QRY","C6_QTDVEN","C")
	TCSetField("QRY","C6_VALOR","C")   
	TCSetField("QRY","C6_PEDCLI","C")   
	TCSetField("QRY","C6_CLI","C")   
    TCSetField("QRY","A1_NOME","C")   
    TCSetField("QRY","C6_LOJA","C")  
    TCSetField("QRY","A1_EST","C")  
    TCSetField("QRY","A1_MUN","C")  
    TCSetField("QRY","ACY_DESCRI","C")  
	
    cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

	While QRY->(!Eof())
	//coloca os registros na tela
		
		If oReport:Cancel()
			Exit
		ENDIF
		oSection1:PrintLine()

		QRY->(dbSkip())
		
	End

    oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
**********************************

	U_XPutSx1(cPerg,"01","Pedido de"	 	 	  ,"","","mv_ch1","C",8,0,1,"G","","SC5","","","mv_par01","","","","","","","","","","","","","","","","",{"Pedido Inicial"},{""},{""})
    U_XPutSx1(cPerg,"02","Pedido até"	 	 	  ,"","","mv_ch2","C",8,0,1,"G","","SC5","","","mv_par02","","","","","","","","","","","","","","","","",{"Pedido Final"},{""},{""})
    U_XPutSx1(cPerg,"03","Cliente de"	 	      ,"","","mv_ch3","C",8,0,1,"G","","SA1","","","mv_par03","","","","","","","","","","","","","","","","",{"Cliente Inicial"},{""},{""})
    U_XPutSx1(cPerg,"04","Cliente até"	 	      ,"","","mv_ch4","C",8,0,1,"G","","SA1","","","mv_par04","","","","","","","","","","","","","","","","",{"Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"05","Grupo Cliente de"	 	  ,"","","mv_ch5","C",15,0,1,"G","","ACY","","","mv_par05","","","","","","","","","","","","","","","","",{"Grupo Cliente Inicial"},{""},{""})
    U_XPutSx1(cPerg,"06","Grupo Cliente até"	  ,"","","mv_ch6","C",15,0,1,"G","","ACY","","","mv_par06","","","","","","","","","","","","","","","","",{"Grupo Cliente Final"},{""},{""})
    U_XPutSx1(cPerg,"07","Data Entrega Inicial"	  ,"","","mv_ch7","D",8,0,1,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",{"Data Entrega Inicial"},{""},{""})
    U_XPutSx1(cPerg,"08","Data Entrega Final"	  ,"","","mv_ch8","D",8,0,1,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",{"Data Entrega Final"},{""},{""})
    U_XPutSx1(cPerg,"09","Data Emissão Inicial"	  ,"","","mv_ch9","D",8,0,1,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",{"Data Emissão Inicial"},{""},{""})
    U_XPutSx1(cPerg,"10","Data Emissão Final"	  ,"","","mv_ch10","D",8,0,1,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",{"Data Emissão Final"},{""},{""})
    U_XPutSx1(cPerg,"11","Liberado"	 	 		  ,"","","mv_ch11","N",8,0,1,"C","","","","","mv_par11","Sim","","","","Não","","","Ambos","","","","","","","","",{"Liberado"},{""},{""})

Return
