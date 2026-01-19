#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VED463    ºAutor  ³Willian Wamser         º Data ³  01/02/22 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatório de Compras CM x STD.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function VED463()
	**********************
	Local oReport
	Local cPerg	:= 'VED463'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()

	Local oReport
	Local oSection1
    Local aItens:={}
    Local i:=1
    //Local cPicture := "@E 999,999.99"

	oReport := TReport():New('VED463',"Compras CM x STD",,{|oReport| PrintReport(oReport)},"Compras CM x STD")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Compras CM x STD",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()
   
    TRCell():New(oSection1,"B1_COD"	      ,"QRY","Produto"       ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	  ,"QRY","Desc. Produto" ,/*cPicture*/,90,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_TIPO"	  ,"QRY","Tipo"          ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_GRUPO"	  ,"QRY","Grupo"         ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_CMDZ"      ,"QRY","CM "+("31"+"/12/"+substr(cValToChar(Year(MV_PAR01)-1),3,2))     ,"@E 999,999.9999",15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"STD"          ,"QRY","Custo STD"     ,"@E 999,999.9999",15,.F.,/*{|| code-block de impressao }*/)

    aItens:=fRetColums()

    If(Len(aItens)>0)
    
        While(i<=Len(aItens)) //cria as colunas
            TRCell():New(oSection1,"B9_CM1"+cValToChar(i)	  ,"","CM "+DTOC(StoD(aItens[i]))  ,"@E 999,999.9999",20,.F.,/*{|| code-block de impressao }*/)
            TRCell():New(oSection1,"VARIACAO"+cValToChar(i)	  ,"","Variação Mês %"          ,/*cPicture*/,20,.F.,/*{|| code-block de impressao }*/)
            i+=1
        EndDo
    
    EndIf
    
    //Totalizadores
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function fRetColums()

    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT DISTINCT(B9_DATA ) B9_DATA "
    cQuery+=" FROM "+RetSqlName("SB9")+" B9 "
    cQuery+="     INNER JOIN "+RetSqlName("SB1")+" B1 ON B1_COD = B9_COD "
    cQuery+="     AND B1_LOCPAD = B9_LOCAL "
    cQuery+="     AND B1.D_E_L_E_T_ <> '*' "
    cQuery+="     AND B9_FILIAL = '"+xFilial("SB9")+"' "
    cQuery+=" WHERE B9.D_E_L_E_T_ <> '*' "
    cQuery+="     AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="   AND B9_DATA BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+=" ORDER BY B9_DATA "

    If Select("QRY003") > 0
		dbSelectARea("QRY003")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY003"

    If(QRY003->(!Eof()))
        While(QRY003->(!Eof()))
            aadd(aRetorno,QRY003->B9_DATA)
            
            QRY003->(dbSkip())
        EndDo
    EndIf

Return aRetorno

Return

Static Function fR12AnoAnt(sData,cProduto,cTipo,cGrupo)
    
    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT "
    cQuery+="   B9_DATA, "
    cQuery+="   B9_CM1 CM1"
    
    cQuery+=" FROM "+RetSqlName("SB9")+" B9 "
    cQuery+="   INNER JOIN "+RetSqlName("SB1")+" B1  ON "
    cQuery+="       B1_COD = B9_COD AND B1_LOCPAD = B9_LOCAL AND B1.D_E_L_E_T_ <>'*' AND B9_FILIAL ='"+xFilial("SB9")+"' "
    
    cQuery+=" WHERE "
    cQuery+="   B9.D_E_L_E_T_ <>'*'  "
    cQuery+="   AND B1_FILIAL ='"+xFilial("SB1")+"' "
    cQuery+="   AND B9_DATA = '"+sData+"'"
    cQuery+="   AND B1_COD = '"+cProduto+"' "
    cQuery+="   AND B1_TIPO  = '"+cTipo+"' "
    cQuery+="   AND B1_GRUPO  = '"+cGrupo+"' "

    If Select("QRY002") > 0
		dbSelectARea("QRY002")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY002"

    If(QRY002->(!Eof()))
        While(QRY002->(!Eof()))
            aadd(aRetorno,QRY002->B9_DATA)
            aadd(aRetorno,QRY002->CM1)
            
            QRY002->(dbSkip())
        EndDo
    Else
        aadd(aRetorno,StoD(sData))
        aadd(aRetorno,0)
    EndIf

Return aRetorno

Static Function fRetItens(cProduto)
    
    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT "
    cQuery+="   B9_DATA, "
    cQuery+="   B9_CM1 CM1"
    
    cQuery+=" FROM "+RetSqlName("SB9")+" B9 "
    cQuery+="   INNER JOIN "+RetSqlName("SB1")+" B1  ON "
    cQuery+="       B1_COD = B9_COD AND B1_LOCPAD = B9_LOCAL AND B1.D_E_L_E_T_ <>'*' AND B9_FILIAL ='"+xFilial("SB9")+"' "
    
    cQuery+=" WHERE "
    cQuery+="   B9.D_E_L_E_T_ <>'*'  "
    cQuery+="   AND B1_FILIAL ='"+xFilial("SB1")+"' "
    cQuery+="   AND B9_DATA BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="   AND B1_COD = '"+cProduto+"' "
    cQuery+=" ORDER BY B9_DATA "
    /*cQuery+="   AND B1_TIPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
    cQuery+="   AND B1_GRUPO  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "*/

    If Select("QRY001") > 0
		dbSelectARea("QRY001")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY001"

    If(QRY001->(!Eof()))
        While(QRY001->(!Eof()))
            aadd(aRetorno,{QRY001->B9_DATA,QRY001->CM1})
            QRY001->(dbSkip())
        EndDo
    EndIf

Return aRetorno

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    Local aItens:={}
    Local i:=1
    Local j:=1
    Local cNome1:=""
    Local cNome2:=""
    Local nValor1:=0
    Local a12AnoAnt:={}
    Local aColumns:={}
         
    cQuery+="   SELECT "
    cQuery+="       B1_COD, "
    cQuery+="       B1_DESC, "
    cQuery+="       B1_TIPO, "
    cQuery+="       B1_GRUPO, "
    cQuery+="       B1_CUSTD STD "
        
    cQuery+="   FROM "+RetSqlName("SB9")+" B9 "
    cQuery+="       INNER JOIN "+RetSqlName("SB1")+" B1  ON "
    cQuery+="           B1_COD = B9_COD AND B1_LOCPAD = B9_LOCAL AND B1.D_E_L_E_T_ <>'*' AND B9_FILIAL ='"+xFilial("SB9")+"' "
    
    cQuery+="   WHERE "
    cQuery+="       B9.D_E_L_E_T_ <>'*'  "
    cQuery+="       AND B1_FILIAL ='"+xFilial("SB1")+"' "
    cQuery+="       AND B9_DATA BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' "
    cQuery+="       AND B1_COD  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
    cQuery+="       AND B1_TIPO  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
    cQuery+="       AND B1_GRUPO  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
    
    cQuery+="   GROUP BY "
	cQuery+="       B1_COD, "
    cQuery+="       B1_DESC, "
    cQuery+="       B1_TIPO, "
    cQuery+="       B1_GRUPO, "
    cQuery+="       B1_CUSTD "

    cQuery+="   ORDER BY "
    cQuery+="       B1_COD "

	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"
     
	cQuebra := ''

	oReport:SetMeter(RecCount())

	cQuebra := ""
	DbSelectArea("QRY")

	oSection1:Init()

    aColumns:=fRetColums()

	While QRY->(!Eof())
		//coloca os registros na tela

		If oReport:Cancel()
			Exit
		ENDIF

        

        oSection1:CELL("B1_COD"):SetValue(QRY->B1_COD )
        oSection1:CELL("B1_DESC"):SetValue(QRY->B1_DESC)
        oSection1:CELL("B1_TIPO"):SetValue(QRY->B1_TIPO)
        oSection1:CELL("B1_GRUPO"):SetValue(QRY->B1_GRUPO)
        
        a12AnoAnt:=fR12AnoAnt(DTOS(CTOD("31"+"/12/"+substr(cValToChar(Year(MV_PAR01)-1),3,2))),QRY->B1_COD,QRY->B1_TIPO,QRY->B1_GRUPO)
	    oSection1:CELL("B1_CMDZ"):SetValue(a12AnoAnt[2])
        
        oSection1:CELL("STD"):SetValue(QRY->STD)

        aItens:=fRetItens(AllTrim(QRY->B1_COD))

        If(Len(aItens)>0)
        
            While(i<=Len(aItens))
                
                cNome1:="B9_CM1"+cValToChar(i)
                
                cNome2:="VARIACAO"+cValToChar(i)
               
                nValor1:=aItens[i][2]
                
                oSection1:CELL(cNome1):SetValue(nValor1)            
                
                If(i=1)
                    If(QRY->STD>0)
                        oSection1:CELL(cNome2):SetValue(((nValor1-QRY->STD)/QRY->STD)*100)
                    Else
                        oSection1:CELL(cNome2):SetValue(0)
                    EndIf
                ElseIf(i>1)
                    If(aItens[i-1][2]>0)
                        oSection1:CELL(cNome2):SetValue(((nValor1-aItens[i-1][2])/aItens[i-1][2])*100)
                    Else
                        oSection1:CELL(cNome2):SetValue(0)
                    EndIf
                EndIf
                i:=i+1
            EndDo
            i:=1
            aItens:={}
        EndIf

		oSection1:PrintLine()

		QRY->(dbSkip())

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
    
    U_XPutSx1(cPerg,"01","Data De"		,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"02","Data Ate"		,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	
    U_XPutSx1(cPerg,"03","Produto De"	    ,"","","MV_CH3","C",15,0,0,"G","","SB1"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"04","Produto Ate"	,"","","MV_CH4","C",15,0,0,"G","","SB1"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})

    U_XPutSx1(cPerg,"05","Tipo De"	,"","","MV_CH5","C",02,0,0,"G","","02"	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"06","Tipo Ate"	,"","","MV_CH6","C",02,0,0,"G","","02"	,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""})
   
    U_XPutSx1(cPerg,"07","Grupo De"	,"","","MV_CH7","C",04,0,0,"G","","SBM"	,"","","MV_PAR07","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"08","Grupo Ate"	,"","","MV_CH8","C",04,0,0,"G","","SBM"	,"","","MV_PAR08","","","","","","","","","","","","","","","","",{""},{""},{""})
    
    
    
Return
