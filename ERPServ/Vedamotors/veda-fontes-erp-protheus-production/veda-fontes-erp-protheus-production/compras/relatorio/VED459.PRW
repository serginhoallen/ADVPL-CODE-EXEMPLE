#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED459    บAutor  ณWillian Wamser         บ Data ณ  14/01/22 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefugo por Recurso                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED459()
	**********************
	Local oReport
	Local cPerg	:= 'VED459'

	fAjusteSx1(cPerg)

	if Pergunte(cPerg,.T.)
		oReport:= ReportDef()
		oReport:PrintDialog()
	Endif

Return

Static Function ReportDef()

	Local oReport
	Local oSection1
    Local cPicture := "@E 999,999,999.99"

	oReport := TReport():New('VED459',"Recebimentos de Cargas",,{|oReport| PrintReport(oReport)},"Recebimentos de Cargas")
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection1 := TRSection():New(oReport,"Recebimentos de Cargas",{"QRY"},/*Ordem*/)
	oSection1:SetHeaderBreak()
	oSection1:SetReadOnly()

    TRCell():New(oSection1,"DB1_NRAVRC"	,"QRY","Nr.Aviso"           ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DB1_NRDOC"	,"QRY","Docto"              ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"DB3_NUMPC"	,"QRY","Pedido"             ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"A2_NOME"	,"QRY","Cliente/Fornecedor" ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,"B1_COD"	    ,"QRY","Codigo"             ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_DESC"	,"QRY","Produto"            ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DB3_QTDERE"	,"QRY","Qtde Recebida"      ,cPicture,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"B1_UM"	    ,"QRY","UM"                 ,/*cPicture*/,15,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DB1_HOMOLO"	,"QRY","Status"             ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    TRCell():New(oSection1,"DB1_USRLIB"	,"QRY","Usr. Homologou"     ,/*cPicture*/,50,.F.,/*{|| code-block de impressao }*/)
    
    //Totalizadores
    oSection1:SetTotalInLine(.F.)
	oSection1:SetPageBreak(.T.)

Return oReport

Static Function PrintReport(oReport)

	Local oSection1 := oReport:Section(1)
	Local cQuery:=""
    
    cQuery+=" SELECT "
    cQuery+="     DB1_NRAVRC, "
    cQuery+="     DB1_NRDOC, "
    cQuery+="     DB3_NUMPC, "
    cQuery+="     DB1_CLIFOR, "
    cQuery+="     A1_NOME, "
    cQuery+="     A2_NOME, "
    cQuery+="     DB1_ENTREG, "
    cQuery+="     B1_COD, "
    cQuery+="     B1_DESC, "
    cQuery+="     B1_UM, "
    cQuery+="     DB1_VOLUME, "
    cQuery+="     DB1_ESPECI, "
    cQuery+="     DB3_QTDERE, "
    cQuery+="     CASE "
    cQuery+="         WHEN DB1_HOMOLO = '1' THEN 'A.R. Nao Homologado' "
    cQuery+="         WHEN DB1_HOMOLO = '2' THEN 'A.R. Parcialmente Homologado' "
    cQuery+="         WHEN DB1_HOMOLO = '3' THEN 'A.R. Homologado' "
    cQuery+="         WHEN DB1_HOMOLO = '8' THEN 'A.R. Nใo homologado aguardando recebimento' "
    cQuery+="         WHEN DB1_HOMOLO = '9' THEN 'A.R. Com Divergencia' "
    cQuery+="     END DB1_HOMOLO, "
    cQuery+="     DB1_TIPO, "
    cQuery+="     DB1_USRLIB "
    
    cQuery+=" From "+RetSqlName("DB1")+" DB1 "
    
    cQuery+="     LEFT JOIN "+RetSqlName("SA1")+" As SA1 On SA1.D_E_L_E_T_ <> '*' "
    cQuery+="       AND A1_FILIAL = '"+xFilial("SA1")+"' "
    cQuery+="       AND A1_COD = DB1_CLIFOR "
    cQuery+="       AND A1_LOJA = DB1_LOJA "

    cQuery+="     LEFT JOIN "+RetSqlName("SA2")+" As SA2 On SA2.D_E_L_E_T_ <> '*' "
    cQuery+="       AND A2_FILIAL = '"+xFilial("SA2")+"' "
    cQuery+="       AND A2_COD = DB1_CLIFOR "
    cQuery+="       AND A2_LOJA = DB1_LOJA "

    cQuery+="     INNER JOIN "+RetSqlName("DB3")+" DB3 On DB3.D_E_L_E_T_ <> '*' "
    cQuery+="       AND DB3_FILIAL = '"+xFilial("DB3")+"' "
    cQuery+="       AND DB3_NRAVRC = DB1_NRAVRC "
    
    cQuery+="     INNER JOIN "+RetSqlName("SB1")+" SB1 On SB1.D_E_L_E_T_ <> '*' "
    cQuery+="       AND B1_FILIAL = '"+xFilial("SB1")+"' "
    cQuery+="       AND B1_COD = DB3_CODPRO "
    
    cQuery+=" WHERE DB1.D_E_L_E_T_ <> '*' "
    cQuery+="     AND DB1_FILIAL = '"+xFilial("DB1")+"' "
    cQuery+="     AND DB1_HOMOLO In ('1', '2', '3', '8', '9') "
    cQuery+="     AND DB1_EMISSA BETWEEN '"+DtoS(mv_par01)+"' AND '"+DtoS(mv_par02)+"' "
    
    If(mv_par07=1)
        cQuery+="     AND DB1_CLIFOR BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
    Else
        cQuery+="     AND DB1_CLIFOR BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
    EndIf

    cQuery+="     AND DB1_NRAVRC BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' "
    
    cQuery+=" ORDER BY DB1_CLIFOR, DB1_NRDOC "
	
	If Select("QRY") > 0
		dbSelectARea("QRY")
		dbCloseArea()
	Endif

    cQuery := ChangeQuery(cQuery)
	TCQUERY cQuery NEW ALIAS "QRY"

    oSection1:CELL("DB1_NRAVRC"):SetBlock({|| QRY->DB1_NRAVRC })
    oSection1:CELL("DB1_NRDOC"):SetBlock({||QRY->DB1_NRDOC})
    oSection1:CELL("DB3_NUMPC"):SetBlock({||QRY->DB3_NUMPC})
    oSection1:CELL("A2_NOME"):SetBlock({|| Iif(DB1_TIPO=='1',QRY->A1_NOME,QRY->A2_NOME)})
	oSection1:CELL("B1_COD"):SetBlock({|| QRY->B1_COD})
	oSection1:CELL("B1_DESC"):SetBlock({|| QRY->B1_DESC})
    oSection1:CELL("DB3_QTDERE"):SetBlock({|| QRY->DB3_QTDERE})
    oSection1:CELL("B1_UM"):SetBlock({|| QRY->B1_UM})
    oSection1:CELL("DB1_HOMOLO"):SetBlock({|| QRY->DB1_HOMOLO})
    oSection1:CELL("DB1_USRLIB"):SetBlock({|| QRY->DB1_USRLIB})
                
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

	EndDo

	oSection1:Finish()

	oReport:IncMeter()

Return

Static Function fAjusteSx1(cPerg)
	**********************************
    
    U_XPutSx1(cPerg,"01","Data De"		    ,"","","MV_CH1","D",08,0,0,"G","",""	,"","","MV_PAR01","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"02","Data Ate"			,"","","MV_CH2","D",08,0,0,"G","",""	,"","","MV_PAR02","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"03","Fornecedor De"	,"","","MV_CH3","C",06,0,0,"G","","SA2"	,"","","MV_PAR03","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"04","Fornecedor Ate"	,"","","MV_CH4","C",06,0,0,"G","","SA2"	,"","","MV_PAR04","","","","","","","","","","","","","","","","",{""},{""},{""})
    U_XPutSx1(cPerg,"05","Documento De"		,"","","MV_CH5","C",09,0,0,"G","","DB1"	,"","","MV_PAR05","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"06","Documento Ate"	,"","","MV_CH6","C",09,0,0,"G","","DB1"	,"","","MV_PAR06","","","","","","","","","","","","","","","","",{""},{""},{""})
    U_xPutSx1(cPerg,"07","Tipo Cli/For" ,"","","mv_ch7","N",1,0,1,"C","","","","","mv_par07","Cliente","","","","Fornecedor","","","","","","","","","","","",{"Cliente"},{"Fornecedor"})
    U_XPutSx1(cPerg,"08","Cliente De"	,"","","MV_CH8","C",06,0,0,"G","","SA1"	,"","","MV_PAR08","","","","","","","","","","","","","","","","",{""},{""},{""})
	U_XPutSx1(cPerg,"09","Cliente Ate"	,"","","MV_CH9","C",06,0,0,"G","","SA1"	,"","","MV_PAR09","","","","","","","","","","","","","","","","",{""},{""},{""})
    
Return
