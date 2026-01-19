#INCLUDE "PROTHEUS.CH" 
#INCLUDE "MATR780.CH"
#Include "Totvs.ch"
#include "font.ch"


/*ﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜ
ｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱ
ｱｱﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿｱｱ
ｱｱｳPrograma  ｳReportDef ｳ Autor ｳ Marco Bianchi         ｳ Data ｳ 19/07/06 ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳDescri㊤o ｳA funcao estatica ReportDef devera ser criada para todos os ｳｱｱ
ｱｱｳ          ｳrelatorios que poderao ser agendados pelo usuario.          ｳｱｱ
ｱｱｳ          ｳ                                                            ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳRetorno   ｳExpO1: Objeto do relatio                                  ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳParametrosｳNenhum                                                      ｳｱｱ
ｱｱｳ          ｳ                                                            ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳ   DATA   ｳ Programador   ｳManutencao efetuada                         ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳ          ｳ               ｳ                                            ｳｱｱ
ｱｱﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙｱｱ
ｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱ
ﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟ
/*/

Static Function K780TMP(aIndice, aStruTmp, cAliasTmp, cAlias)
	
	Local nI, nF, nPos
	Local cFieldName := ""
	nF := (cAlias)->(Fcount())
	
	// Instancia tabela temporaria.  
	If( valtype(oTmpTab_1) == "O")
		oTmpTab_2	:= FWTemporaryTable():New( cAliasTmp )
		
		oTmpTab_2:SetFields( aStruTmp )
		oTmpTab_2:AddIndex("1",aIndice)
		oTmpTab_2:Create()
	Else
		oTmpTab_1	:= FWTemporaryTable():New( cAliasTmp )
		
		oTmpTab_1:SetFields( aStruTmp )
		oTmpTab_1:AddIndex("1",aIndice)
		oTmpTab_1:Create()
	EndIf


	(cAlias)->(DbGoTop())
	While ! (cAlias)->(Eof())
        (cAliasTmp)->(DbAppend())
		For nI := 1 To nF 
			cFieldName := (cAlias)->( FieldName( ni ))
		    If (nPos := (cAliasTmp)->(FieldPos(cFieldName))) > 0
		   		    (cAliasTmp)->(FieldPut(nPos,(cAlias)->(FieldGet((cAlias)->(FieldPos(cFieldName))))))
            EndIf   		
		Next
		(cAlias)->(DbSkip())
	End
	(cAlias)->(dbCloseArea())
    DbSelectArea(cAliasTmp)
Return Nil	

user Function KONE780()

Local  nV := 0
Local cProdAnt	  := "", cLojaAnt := ""
Local lNewProd	  := .T.
Local nTamRef	  := Val(Substr(GetMv("MV_MASCGRD"),1,2))
Local cProdRef	  := ""
Local cUM		  := ""
Local nTotQuant	  := 0
Local nReg		  := 0
Local cFiltro	  := ""
Local cEstoq	  
Local cDupli	  
Local cVends	  := ""
Local nVend		  := FA440CntVend()
Local nDevQtd	  := 0
Local nDevVal	  := 0
Local aDev		  := {}
Local aStru
Local lNfD2Ori	  := .F. 
Local cVendedores := ""
Local lNewCli     := .T.
Local lValadi		:= cPaisLoc == "MEX" .AND. SD2->(FieldPos("D2_VALADI")) > 0 //  Adiantamentos Mexico
Local cFilSA1	:= xFilial("SA1")
Local cFilSD1	:= xFilial("SD1")
Local cFilSD2	:= xFilial("SD2")
Local cFilSB1	:= xFilial("SB1")
Local cFilSA7	:= xFilial("SA7")
Local cFilSF1	:= xFilial("SF1")
Local cFilSF2	:= xFilial("SF2")
Local cWhere:= ""	
//FSY
Local cEmpresa	:= ""
Local dData1	:= ""
Local cCompe	:= ""
Local cNomeMes	:= ""
Local cCC		:= ""
//FSY
Local oFWMsExcel
Local cFile    := cGetFile('Arquivo *|*.*|Arquivo XML|*.XML','Retorna Diretorio',0,'C:\',.T.,GETF_LOCALHARD+GETF_RETDIRECTORY,.F.)
Local cArquivo := 'AprovaReemb_' + StrTran( DTOC(DDATABASE), "/", "-" ) + ".XML" 
Local nX       := 0
Local cObs     := ''

Static cCodProd := ""

Private nIndD1  :=0
Private nDecs	
Private cTipoNf := ""
Private cSD1, cSD2
Private cAliasSD1 := GetNextAlias()
Private cAliasSD2 := GetNextAlias()
Private cAliasSA1 := GetNextAlias()
Private oTmpTab_1 	:= Nil
Private oTmpTab_2 	:= Nil
Private aDados:={}

Pergunte("MR780A",.T.)


cEstoq	  := If( (mv_par13 == 1),"S",If( (mv_par13 == 2),"N","SN" ))
cDupli	  := If( (mv_par14 == 1),"S",If( (mv_par14 == 2),"N","SN" ))
nDecs	:=msdecimais(mv_par09)
oFWMsExcel := FWMSExcel():New()
oFWMsExcel:AddworkSheet("Analise") 
oFWMsExcel:AddTable("Analise","Dados")
oFWMsExcel:AddColumn("Analise","Dados","filial",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Cliente",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Loja",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Nome",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Observa��o",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Produto",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Descri��o",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","num. Docto",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Serie",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Emiss�o",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Unidade",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Quantidade",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Vlr. Unitario",1,1) 
oFWMsExcel:AddColumn("Analise","Dados","Vlr. Total",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Vendedor",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Empresa",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Data vencimento",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Mes/Ano Compentencia",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Cod. Custo",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Centro de Custo",1,1)
oFWMsExcel:AddColumn("Analise","Dados","C�d. Superintendente",1,1)
oFWMsExcel:AddColumn("Analise","Dados","Superintendente",1,1)



cFiltro := SD2->(dbFilter())
If Empty(cFiltro)
	bFiltro := { || .T. }
Else
	cFiltro := "{ || " + cFiltro + " }"
	bFiltro := &(cFiltro)
Endif

DbSelectArea("SD2")
Stru_:={}         
cSD2   := "SD2TMP"
Stru_  := SD2->(dbStruct())
cWhere := "%NOT ("+IsRemito(3,'SD2.D2_TIPODOC')+ ")%"
cWhere2 := "%NOT ("+IsRemito(3,'SD21.D2_TIPODOC')+ ")%"

    BeginSql Alias cAliasSD2
    SELECT SD2.*,SC6.*,SC5.*,AGG_CC,AGG_XTOTAL,AGG_PERC,AGG_PRODUT, AGG_XOBSER
    FROM %Table:SD2% SD2

	LEFT JOIN %table:SC6% SC6 ON SD2.D2_FILIAL = SC6.C6_FILIAL 
	AND SD2.D2_DOC = SC6.C6_NOTA 
	AND SD2.D2_SERIE = SC6.C6_SERIE 
	AND SC6.C6_CLI = SD2.D2_CLIENTE 
	AND SC6.C6_LOJA = SD2.D2_LOJA
	AND SC6.C6_ITEM = SD2.D2_ITEM
	AND SC6.D_E_L_E_T_ = ''
	
	LEFT JOIN %table:SC5% SC5 ON SD2.D2_FILIAL = SC5.C5_FILIAL 
	AND SD2.D2_DOC = SC5.C5_NOTA 
	AND SD2.D2_SERIE = SC5.C5_SERIE 
	AND SC5.C5_CLIENTE = SD2.D2_CLIENTE 
	AND SC5.C5_LOJACLI = SD2.D2_LOJA
	AND SC5.D_E_L_E_T_ = ''

	LEFT JOIN %table:AGG% AGG ON AGG.AGG_FILIAL=SC5.C5_FILIAL 
	AND AGG.AGG_PEDIDO=SC5.C5_NUM 
	AND AGG.D_E_L_E_T_=''

    WHERE 
    	SD2.D2_CLIENTE BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% AND
    	SD2.D2_EMISSAO BETWEEN %Exp:DTOS(mv_par03)% AND %Exp:DTOS(mv_par04)% AND
    	SD2.D2_COD     BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% AND
    	SD2.D2_TIPO <> 'B' AND SD2.D2_TIPO <> 'D' AND
		SD2.D2_FILIAL||SD2.D2_PEDIDO NOT IN (SELECT AGG_FILIAL||AGG_PEDIDO FROM %table:AGG% AGG1 WHERE AGG1.D_E_L_E_T_='') AND 
    	%Exp:cWhere% AND
    	SD2.%NotDel%

	UNION ALL

	SELECT SD21.*,SC6.*,SC5.*,AGG_CC,AGG_XTOTAL,AGG_PERC,AGG_PRODUT, AGG_XOBSER
    FROM %Table:SD2% SD21

	LEFT JOIN %table:SC6% SC6 ON SD21.D2_FILIAL = SC6.C6_FILIAL 
	AND SD21.D2_DOC = SC6.C6_NOTA 
	AND SD21.D2_SERIE = SC6.C6_SERIE 
	AND SC6.C6_CLI = SD21.D2_CLIENTE 
	AND SC6.C6_LOJA = SD21.D2_LOJA
	AND SC6.C6_ITEM = SD21.D2_ITEM
	AND SC6.D_E_L_E_T_ = ''
	
	LEFT JOIN %table:SC5% SC5 ON SD21.D2_FILIAL = SC5.C5_FILIAL 
	AND SD21.D2_DOC = SC5.C5_NOTA 
	AND SD21.D2_SERIE = SC5.C5_SERIE 
	AND SC5.C5_CLIENTE = SD21.D2_CLIENTE 
	AND SC5.C5_LOJACLI = SD21.D2_LOJA
	AND SC5.D_E_L_E_T_ = ''	

	LEFT JOIN %table:AGG% AGG ON AGG.AGG_FILIAL=SC5.C5_FILIAL 
	AND AGG.AGG_PEDIDO = SC5.C5_NUM 
	AND AGG.D_E_L_E_T_= ''

    WHERE 
    	SD21.D2_CLIENTE BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% AND
    	SD21.D2_EMISSAO BETWEEN %Exp:DTOS(mv_par03)% AND %Exp:DTOS(mv_par04)% AND
    	SD21.D2_COD     BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% AND
    	SD21.D2_TIPO <> 'B' AND SD21.D2_TIPO <> 'D' AND
		SD21.D2_FILIAL||SD21.D2_PEDIDO IN (SELECT AGG_FILIAL||AGG_PEDIDO FROM %table:AGG% AGG1 WHERE AGG1.D_E_L_E_T_='') AND 
    	%Exp:cWhere2% AND
    	SD21.%NotDel%
    
    ORDER BY 1,22,23,3,2
    EndSql
	
	
	AADD(Stru_,{"C5_FILIAL"	,"C",TamSx3("C5_FILIAL")[1],0})
	AADD(Stru_,{"C5_DATA1"	,"D",8,0})
	AADD(Stru_,{"C5_XCOMPE"	,"C",TamSx3("C5_XCOMPE")[1],0})
	AADD(Stru_,{"C5_EMISSAO"	,"D",8,0})
	AADD(Stru_,{"C6_CC","C",TamSx3("C6_CC")[1],0})
	AADD(Stru_,{"C6_CLVL","C",TamSx3("C6_CLVL"		)[1],0})

	AADD(Stru_,{"C6_XCODSE1","C",TamSx3("C6_XCODSE1"		)[1],0})
	AADD(Stru_,{"C6_XDESCR1","C",TamSx3("C6_XDESCR1"		)[1],0})
	AADD(Stru_,{"C6_XVALOR1","N",TamSx3("C6_XVALOR1"		)[1],6})

	AADD(Stru_,{"C6_XCODSE2","C",TamSx3("C6_XCODSE2"		)[1],0})
	AADD(Stru_,{"C6_XDESCR2","C",TamSx3("C6_XDESCR2"		)[1],0})
	AADD(Stru_,{"C6_XVALOR2","N",TamSx3("C6_XVALOR2"		)[1],6})
	AADD(Stru_,{"AGG_CC","C",TamSx3("AGG_CC"		)[1],0})
	AADD(Stru_,{"AGG_XTOTAL","N",TamSx3("AGG_XTOTAL"		)[1],6})
	AADD(Stru_,{"AGG_PERC","N",TamSx3("AGG_PERC"		)[1],0})
	AADD(Stru_,{"AGG_PRODUT","C",TamSx3("AGG_PRODUT"		)[1],0})
	AADD(Stru_,{"AGG_XOBSER","C",TamSx3("AGG_XOBSER"		)[1],0})
	

	K780TMP({"D2_CLIENTE","D2_LOJA","D2_COD","D2_SERIE","D2_DOC","D2_ITEM"}, Stru_, cSD2, cAliasSD2)

BeginSql Alias cALiasSA1

	SELECT A1_FILIAL,A1_COD,A1_LOJA,A1_NOME,A1_OBSERV
    FROM %Table:SA1% SA1
    WHERE 
    SA1.A1_COD >= %Exp:MV_PAR01% AND
	SA1.A1_COD <= %Exp:MV_PAR02% AND
    SA1.%NotDel%
    ORDER BY A1_FILIAL,A1_COD
    
EndSql

If ( (cSD2)->D2_GRADE=="S" .And. MV_PAR12 == 1)
	lGrade := .T.
	bGrade := { || Substr((cSD2)->D2_COD, 1, nTamref) }
Else
	lGrade := .F.
	bGrade := { || (cSD2)->D2_COD }
Endif


While (cAliasSA1)->( ! EOF() .AND. A1_COD <= MV_PAR02 ) //.And. (cAliasSA1)->A1_FILIAL == cFilSA1
	
	//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
	//ｳ Procura pelas saidas daquele cliente                     ｳ
	//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
	cTipoNf := ""
	DbSelectArea(cSD2)
	If DbSeek((cAliasSA1)->A1_COD+(cAliasSA1)->A1_LOJA)
		cTipoNf := "SD2" 
		lRet:=ValidMasc((cSD2)->D2_COD,MV_PAR11)
		
		//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
		//ｳ Montagem da quebra do relatorio por  Cliente             ｳ
		//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
		cClieAnt := (cAliasSA1)->A1_COD
		cLojaAnt := (cAliasSA1)->A1_LOJA
		lNewProd := .T.
		lNewCli  := .T.
		While ((cSD2)->(D2_CLIENTE+D2_LOJA)) == (cClieAnt+cLojaAnt)
			
			//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
			//ｳ Verifica Se eh uma tipo de nota valida                   ｳ
			//ｳ Verifica intervalo de Codigos de Vendedor                ｳ
			//ｳ Valida o produto conforme a mascara                      ｳ
			//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
			lRet:=ValidMasc((cSD2)->D2_COD,MV_PAR11)
			If	! Eval(bFiltro) .Or. !U_F780Vend(@cVends,nVend,cFilSF2) .Or. !lRet //.or. SD2->D2_TIPO$"BD" ja esta no filtro
				dbSkip()
				Loop
			EndIf
			
			//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
			//ｳ Impressao da quebra por produto e NF                     ｳ
			//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
			lNewProd := .T.
			cProdAnt := Eval(bGrade)
			While! Eof() .And. (cSD2)->( D2_CLIENTE + D2_LOJA  + EVAL(bGrade) ) == ( cClieAnt   + cLojaAnt + cProdAnt )
				
				
				//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
				//ｳ Avalia TES                                               ｳ
				//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
				lRet:=ValidMasc((cSD2)->D2_COD,MV_PAR11)
				If !AvalTes((cSD2)->D2_TES,cEstoq,cDupli) .Or. !Eval(bFiltro) .Or. !lRet
					dbSkip()
					Loop
				Endif
				
				If !U_F780Vend(@cVends,nVend,cFilSF2)
					dbskip()
					Loop
				Endif
				
				If lNewCli
					lNewCli := .F.
				EndIf
				//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
				//ｳ Se mesmo produto inibe impressao do codigo e descricao   ｳ
				//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
				If lNewProd
					lNewProd := .F.
				//Se for tipo planilha e estilo relatio em formato de tabela.	
				EndIf
				
					
				nTotQuant := (cSD2)->D2_QUANT
					
				
				
				//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
				//ｳ Imprime os dados da NF                                   ｳ
				//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
				if empty((cSD2)->AGG_PRODUT)
					SB1->(dbSeek(cFilSB1 +(cSD2)->D2_COD))
					If mv_par16 = 1
						cDescProd := SB1->B1_DESC
					Else
						If SA7->(dbSeek(cFilSA7+(cSD2)->(D2_COD+D2_CLIENTE+D2_LOJA)))
							cDescProd := SA7->A7_DESCCLI
						Else
							cDescProd := SB1->B1_DESC
						Endif
					EndIf
				else

					SB1->(dbSeek(cFilSB1 +(cSD2)->AGG_PRODUT))
					If mv_par16 = 1
						cDescProd := SB1->B1_DESC
					Else
						If SA7->(dbSeek(cFilSA7+(cSD2)->AGG_PRODUT+(cSD2)->(D2_CLIENTE+D2_LOJA)))
							cDescProd := SA7->A7_DESCCLI
						Else
							cDescProd := SB1->B1_DESC
						Endif
					EndIf

				endif
				SF2->(dbSeek((cSD2)->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)))
				cUM      := (cSD2)->D2_UM
				cDoc     := (cSD2)->D2_DOC
				cSerie   := (cSD2)->&(SerieNfId("SD2",3,"D2_SERIE"))
				dEmissao := (cSD2)->D2_EMISSAO
				
				_x:=(cSD2)->C5_FILIAL
				if !empty(_x)
					cEmpresa  :=  FWSM0Util():GetSM0Data(cEmpAnt , _x, { "M0_NOME" } ) [1][2]
				else
					cEmpresa:=""
				endif
				dData1  := (cSD2)->C5_DATA1
				cCompe  := (cSD2)->C5_XCOMPE
				cNomeMes  := MesExtenso(Month((cSD2)->C5_EMISSAO))
				if (cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0 
					cCC  	:= (cSD2)->AGG_CC
				else
					cCC  	:= (cSD2)->C6_CC
				endif 
				cCTTDesc01 := POSICIONE('CTT',1,XFILIAL('CTT')+cCC,'CTT_DESC01')//Posicione("CTT",1,xFilial("CTT")+SC7->C7_CC,"CTT_DESC01")
				cCLVL  	:= (cSD2)->C6_CLVL
				cCTHDesc01 := POSICIONE('CTH',1,XFILIAL('CTH')+ cCLVL,'CTH_DESC01')
				//FSY

				//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
				//ｳ Faz Verificacao da Moeda Escolhida e Imprime os Valores  ｳ
				//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
				if (cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0 
					//nVlrUnit := xMoeda((cSD2)->AGG_XTOTAL,SF2->F2_MOEDA,MV_PAR09,(cSD2)->D2_EMISSAO,nDecs+1,SF2->F2_TXMOEDA)
					nVlrUnit:=(cSD2)->AGG_XTOTAL
				else
					nVlrUnit := xMoeda((cSD2)->D2_PRCVEN,SF2->F2_MOEDA,MV_PAR09,(cSD2)->D2_EMISSAO,nDecs+1,SF2->F2_TXMOEDA)
				endif
				If lValadi
					nValadi := xMoeda((cSD2)->D2_VALADI,SF2->F2_MOEDA,MV_PAR09,(cSD2)->D2_EMISSAO,nDecs+1,SF2->F2_TXMOEDA)
				EndIf
				
				If (cSD2)->D2_TIPO $ "CIP" 
					If cPaisLoc == "BRA"
						If (cSD2)->D2_TIPO $ "C" .And. SF2->F2_TPCOMPL == "2"	//Complemento de Quantidade
							nVlrTot:= nTotQuant * nVlrUnit
						Else
							nVlrTot:= nVlrUnit
						EndIf
					ElseIf (cSD2)->D2_TIPO $ "C" 
						nVlrTot:= nTotQuant * nVlrUnit
					EndIf	
				Else
					if (cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0
						//nVlrTot:=xmoeda((cSD2)->AGG_XTOTAL,SF2->F2_MOEDA,mv_par09,(cSD2)->D2_EMISSAO,nDecs+1,SF2->F2_TXMOEDA)
						nVlrTot:=(cSD2)->AGG_XTOTAL
					else
						nVlrTot:=xmoeda((cSD2)->D2_TOTAL,SF2->F2_MOEDA,mv_par09,(cSD2)->D2_EMISSAO,nDecs+1,SF2->F2_TXMOEDA)
					endif
				EndIf
				
				cCodProd 	:= Eval(bGrade)
				U_F780Vend(@cVends,nVend,cFilSF2)  
				cVendedores := cVends
				cVends 		:= Subs(cVendedores,1,7)
				//FSY
				If !Empty((cSD2)->C6_XCODSE1)
					if !((cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0)
						nVlrUnit := nVlrUnit - (cSD2)->C6_XVALOR1
						nVlrTot := (nVlrUnit * nTotQuant)
					endif
				End If
				If !Empty((cSD2)->C6_XCODSE2)
					if !((cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0)
						nVlrUnit := nVlrUnit - (cSD2)->C6_XVALOR2
						nVlrTot := (nVlrUnit * nTotQuant)
					endif
				End If
				//FSY
				
				//FSY
				If !Empty((cSD2)->C6_XCODSE1)
					cCodProd 	:= (cSD2)->C6_XCODSE1
					cDescProd 	:= (cSD2)->C6_XDESCR1
					nTotQuant 	:= 1
					if !((cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0)
						nVlrUnit 	:= (cSD2)->C6_XVALOR1
						nVlrTot 	:= (cSD2)->C6_XVALOR1 
					endif
				
				End If
				If !Empty((cSD2)->C6_XCODSE2)
					cCodProd 	:= (cSD2)->C6_XCODSE2
					cDescProd 	:= (cSD2)->C6_XDESCR2
					nTotQuant 	:= 1
					if !((cSD2)->AGG_PERC >0 .or. (cSD2)->AGG_XTOTAL >0)
						nVlrUnit 	:= (cSD2)->C6_XVALOR2
						nVlrTot 	:= (cSD2)->C6_XVALOR2 
					endif
				End If

				if !EMPTY((cSD2)->AGG_PRODUT)
					cCodProd:=(cSD2)->AGG_PRODUT
					cDescProd:=POSICIONE("SB1",1,xfilial("SB1")+cCodProd,"B1_DESC")
				endif
				//FSY
				//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
				//ｳ Impressao dos Vendedores                                 ｳ
				//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
				cObs := (cSD2)->AGG_XOBSER
				
				Aadd(aDados,{(cSD2)->D2_FILIAL,cClieAnt,cLojaAnt,(cAliasSA1)->A1_NOME,cObs/*(cAliasSA1)->A1_OBSERV*/,cCodProd,cDescProd,cDoc,cSerie,dEmissao,cUM,nTotQuant,nVlrUnit,nVlrTot,cVends,dData1,cCompe,cNomeMes,cCC,cCTTDesc01,cCLVL,cCTHDesc01})
				nTotQuant := 0		// Zera variaveis para que nao sejam somadas novamente nos totalizadores
				nVlrTot   := 0		// na impressao dos outros vendedores
				For nV := 8 to Len(cVendedores)
					cVends := Space(20)+Subs(cVendedores,nV,7)
				   	nV += 6
				Next
				
				nTotQuant := 0
				dbSkip()
				
			EndDo
			
			//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
			//ｳ Imprime o total do produto selecionado                   ｳ
			//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
			
			
		EndDo
		
		cClieAnt := ""
		cLojaAnt := ""
		
	EndIf
		
	DbSelectArea(cAliasSA1)
	DbSkip()
EndDo


//TRCell():New(oCliente,"CCLIEANT"	,/*Tabela*/	,RetTitle("D2_CLIENTE"	),PesqPict("SD2","D2_CLIENTE"	),TamSx3("A1_COD"			)[1],/*lPixel*/,{|| cClieAnt		})
//TRCell():New(oCliente,"CLOJA"		,/*Tabela*/	,RetTitle("D2_LOJA"		),PesqPict("SD2","D2_LOJA"		),TamSx3("D2_LOJA"			)[1],/*lPixel*/,{|| cLojaAnt				})
//TRCell():New(oCliente,"A1_NOME"		,/*Tabela*/	,RetTitle("A1_NOME"		),PesqPict("SA1","A1_NOME"		),TamSx3("A1_NOME"			)[1],/*lPixel*/,{|| (cAliasSA1)->A1_NOME	})
//TRCell():New(oCliente,"A1_OBSERV"	,/*Tabela*/	,RetTitle("A1_OBSERV"	) ,PesqPict("SA1","A1_OBSERV"	),TamSx3("A1_OBSERV"		)[1],/*lPixel*/,{|| (cAliasSA1)->A1_OBSERV	})
//TRCell():New(oCliente,"CCODPROD"	,/*Tabela*/,RetTitle("D2_COD"		),PesqPict("SD2","D2_COD"					),nTamB1Cod 				,/*lPixel*/,{|| cCodProd	},,.T.)
//TRCell():New(oCliente,"CDESCPROD"	,/*Tabela*/,RetTitle("B1_DESC"		),PesqPict("SB1","B1_DESC"					),nTamB1Dsc				    ,/*lPixel*/,{|| cDescProd	},,.T.)
//TRCell():New(oCliente,"CDOC"		,/*Tabela*/,RetTitle("D2_DOC"		),PesqPict("SD2","D2_DOC"					),TamSx3("D2_DOC"		)[1],/*lPixel*/,{|| cDoc		})
//TRCell():New(oCliente,"CSERIE" 		,/*Tabela*/,SerieNfId("SD2",7,"D2_SERIE"),PesqPict("SD2","D2_SERIE"			),SerieNfId("SD2",6,"D2_SERIE"),/*lPixel*/,{|| cSerie		})
//TRCell():New(oCliente,"DEMISSAO"	,/*Tabela*/,RetTitle("D2_EMISSAO"	),PesqPict("SD2","D2_EMISSAO"				),nTamData			   ,/*lPixel*/,{|| dEmissao	})
//TRCell():New(oCliente,"CUM"			,/*Tabela*/,RetTitle("B1_UM"		),PesqPict("SB1","B1_UM"					),TamSx3("B1_UM"		)[1],/*lPixel*/,{|| cUM			})
//TRCell():New(oCliente,"NTOTQUANT"	,/*Tabela*/,RetTitle("D2_QUANT"		),PesqPict("SD2","D2_QUANT"					),TamSx3("D2_QUANT"		)[1],/*lPixel*/,{|| nTotQuant	})
//TRCell():New(oCliente,"NVLRUNIT"	,/*Tabela*/,RetTitle("D2_PRCVEN"	),PesqPict("SD2","D2_PRCVEN"				),TamSx3("D2_PRCVEN"	)[1],/*lPixel*/,{|| nVlrUnit	})
//TRCell():New(oCliente,"NVLRTOT"		,/*Tabela*/,RetTitle("D2_TOTAL"		),PesqPict("SD2","D2_TOTAL"					),TamSx3("D2_TOTAL"		)[1],/*lPixel*/,{|| nVlrTot		})
//TRCell():New(oCliente,"CVENDS"		,/*Tabela*/,STR0024					 ,PesqPict("SF2","F2_VEND1"					),TamSx3("F2_VEND1"		)[1],/*lPixel*/,{|| cVends		})	// "Vendedor"
//TRCell():New(oCliente,"CEMPRESA"	,/*Tabela*/,"Empresa"				 ,PesqPict("SD2","D2_FILIAL"				),20,/*lPixel*/,{|| cEmpresa	})
//TRCell():New(oCliente,"DDATA1"		,/*Tabela*/,"Data Vencimento"		 ,PesqPict("SC5","C5_DATA1"					),TamSx3("C5_DATA1"		)[1],/*lPixel*/,{|| dData1		})
//TRCell():New(oCliente,"CCOMPE"		,/*Tabela*/,"Mes/Ano Competencia"	 ,PesqPict("SD2","C5_XCOMPE"				),TamSx3("C5_XCOMPE"	)[1],/*lPixel*/,{|| cCompe		})
//TRCell():New(oCliente,"CNOMEMES"	,/*Tabela*/,"Mes Emissao"			 ,PesqPict("SC6","C6_CC"					),TamSx3("C6_CC"		)[1],/*lPixel*/,{|| cNomeMes	})
//TRCell():New(oCliente,"CCC"			,/*Tabela*/,RetTitle("C6_CC")		 ,PesqPict("SC6","C6_CC"					),TamSx3("C6_CC"		)[1],/*lPixel*/,{|| cCC			})
//TRCell():New(oCliente,"CCTTDESC01"	,/*Tabela*/,"Centro De Custo"		 ,PesqPict("CTT","CTT_DESC01"				),TamSx3("CTT_DESC01"	)[1],/*lPixel*/,{|| cCTTDesc01	})
//TRCell():New(oCliente,"CCLVL"		,/*Tabela*/,"Cod. Superintendente"   ,PesqPict("SC6","C6_CLVL"					),TamSx3("C6_CLVL"		)[1],/*lPixel*/,{|| cCLVL		})//No protheus Classe Valor//No Konect Cód. Superintendente -> C6_CLVL
//TRCell():New(oCliente,"cCTHDESC01"	,/*Tabela*/,"Superintendente"		 ,PesqPict("CTH","CTH_DESC01"				),TamSx3("CTH_DESC01"	)[1],/*lPixel*/,{|| cCTHDesc01	})//No protheus Descricao //No Konect Cód. Superintendente -> CTH_DESC01

//Adicionando as linhas        
For nX:= 1 To len(aDados)			
	oFWMsExcel:AddRow("Analise","Dados",aDados[nX])
Next        
     
//Ativando o arquivo e gerando o xml
oFWMsExcel:Activate()
oFWMsExcel:GetXMLFile(Alltrim(cFile + cArquivo))

ApOleClient( "MSExcel" )
oExcelApp := MsExcel():New()
oExcelApp:WorkBooks:Open(cFile + cArquivo) //Abre a planilha
oExcelApp:SetVisible( .T. )

if !Empty(cFile)
	MsgAlert("Arquivo Gerado com sucesso!" + CHR(10)+ CHR(13) + cFile + cArquivo)
Endif         


Return



/*/
ﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜﾜ
ｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱ
ｱｱﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾂﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿｱｱ
ｱｱｳFun㊤o    ｳ SomaDev  ｳ Autor ｳ Claudecino C Leao     ｳ Data ｳ 28.09.98 ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳDescri㊤o ｳ Soma devolucoes de Vendas                                  ｳｱｱ
ｱｱﾃﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾅﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｴｱｱ
ｱｱｳ Uso      ｳ MATR780			                                          ｳｱｱ
ｱｱﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾝﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙｱｱ
ｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱｱ
ﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟﾟ
/*/
Static Function SomaDev(nDevQtd, nDevVal, aDev, cEstoq, cDupli, cFilSD1, cFilSD2, cFilSF1 )

Local DtMoedaDev  := (cSD2)->D2_EMISSAO

Default cFilSD1		:= xFilial("SD1")
Default cFilSD2		:= xFilial("SD2")
Default cFilSF1		:= xFilial("SF1")

If (cSD1)->(dbSeek(cFilSD1+(cSD2)->(D2_CLIENTE + D2_LOJA + D2_COD )))
	//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
	//ｳ Soma Devolucoes          ｳ
	//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
	While (cSD1)->(D1_FILIAL+D1_FORNECE+D1_LOJA+D1_COD) == (cSD2)->( cFilSD2 +D2_CLIENTE+D2_LOJA+D2_COD).AND.!(cSD1)->(Eof())                   
	
		//ﾚﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄｿ
		//ｳ Avalia TES                                               ｳ
		//ﾀﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾄﾙ
		If !AvalTes((cSD1)->D1_TES,cEstoq,cDupli)
	        (cSD1)->(dbSkip())
			Loop
		Endif
	
        DtMoedaDev  := IIF(MV_PAR17 == 1,(cSD1)->D1_DTDIGIT,(cSD2)->D2_EMISSAO)

		SF1->(dbSeek(cFilSF1+(cSD1)->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)))

		If (cSD1)->(D1_NFORI + D1_SERIORI + AllTrim(D1_ITEMORI)) == (cSD2)->(D2_DOC   + D2_SERIE   + D2_ITEM )

			Aadd(aDev, (cSD1)->(D1_FORNECE + D1_LOJA + D1_COD + D1_NFORI + D1_SERIORI + AllTrim(D1_ITEMORI)))
			nDevQtd -= (cSD1)->D1_QUANT
			nDevVal -=xMoeda((cSD1)->(D1_TOTAL-D1_VALDESC),SF1->F1_MOEDA,mv_par09,DtMoedaDev,nDecs+1,SF1->F1_TXMOEDA)

		ElseIf mv_par15 == 2 .And. (cSD1)->D1_DTDIGIT < (cSD2)->D2_EMISSAO .And.;
			   (cSD1)->(D1_NFORI + D1_SERIORI + AllTrim(D1_ITEMORI)) < ;
			   (cSD2)->(D2_DOC   + D2_SERIE   + D2_ITEM ) .And.;
			   Ascan(aDev, (cSD1)->(D1_FORNECE + D1_LOJA + D1_COD + D1_NFORI + D1_SERIORI + AllTrim(D1_ITEMORI))) == 0

			Aadd(aDev, (cSD1)->(D1_FORNECE + D1_LOJA + D1_COD + D1_NFORI + D1_SERIORI + AllTrim(D1_ITEMORI)))
			nDevQtd -= (cSD1)->D1_QUANT
			nDevVal -=xMoeda((cSD1)->(D1_TOTAL-D1_VALDESC),SF1->F1_MOEDA,mv_par09,DtMoedaDev,nDecs+1,SF1->F1_TXMOEDA)

		EndIf

        (cSD1)->(dbSkip())

	EndDo

EndIf
Return .t.





/*����������������������������������������������������������������������������
������������������������������������������������������������������������������
��������������������������������������������������������������������������Ŀ��
���Funcao    �A780CriaTmp� Autor � Rubens Joao Pante     � Data � 04/07/01 ���
��������������������������������������������������������������������������Ĵ��
���Descri��o �Cria temporario a partir da consulta corrente (TOP)          ���
��������������������������������������������������������������������������Ĵ��
��� Uso      �MATR780 (TOPCONNECT)                                         ���
���������������������������������������������������������������������������ٱ�
������������������������������������������������������������������������������
����������������������������������������������������������������������������*/
Static Function A780CriaTmp(aIndice, aStruTmp, cAliasTmp, cAlias)
	
	Local nI, nF, nPos
	Local cFieldName := ""
	nF := (cAlias)->(Fcount())
	
    //-------------------------------------------------------------------
	// Instancia tabela tempor�ria.  
	//-------------------------------------------------------------------
	If( valtype(oTmpTab_1) == "O")
		oTmpTab_2	:= FWTemporaryTable():New( cAliasTmp )
		
		oTmpTab_2:SetFields( aStruTmp )
		oTmpTab_2:AddIndex("1",aIndice)
		oTmpTab_2:Create()
	Else
		oTmpTab_1	:= FWTemporaryTable():New( cAliasTmp )
		
		oTmpTab_1:SetFields( aStruTmp )
		oTmpTab_1:AddIndex("1",aIndice)
		oTmpTab_1:Create()
	EndIf


	(cAlias)->(DbGoTop())
	While ! (cAlias)->(Eof())
        (cAliasTmp)->(DbAppend())
		For nI := 1 To nF 
			cFieldName := (cAlias)->( FieldName( ni ))
		    If (nPos := (cAliasTmp)->(FieldPos(cFieldName))) > 0
		   		    (cAliasTmp)->(FieldPut(nPos,(cAlias)->(FieldGet((cAlias)->(FieldPos(cFieldName))))))
            EndIf   		
		Next
		(cAlias)->(DbSkip())
	End
	(cAlias)->(dbCloseArea())
    DbSelectArea(cAliasTmp)
Return Nil	
