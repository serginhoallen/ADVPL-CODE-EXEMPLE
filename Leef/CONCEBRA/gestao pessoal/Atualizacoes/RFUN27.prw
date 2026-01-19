#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"
#INCLUDE "rwmake.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RFUN27  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/11/19	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Mbrowser com os lancamentos do seguro de vida				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function RFUN27()

	Local cArq,cInd
	Local cString := "ZZ7"
	Private cCadastro := "Seguro de Vida"

	Private aRotina := { {"Pesquisar","",0,1} ,;
	{"Visualizar","AxVisual",0,2} ,;
	{"Gerar","U_RFUN27A()" ,0,3}}

	dbSelectArea(cString)
	dbSetOrder(2)

	mBrowse( 6,1,22,75,cString)

Return


user function RFUN27A
	Local cQuery := ""
	Local cEoL := chr(13)+chr(10)

	local aArea := GetArea()

	Local   cFilialDe  := " "
	Local 	cFilialAte  := " "
	local 	cMatriDe  	:=  " "
	local   cMatriAte 	:=  " "
	Local 	cFuncaoDe  	:= " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde 		:= " "
	Local	cCCate 		:= " "
	Local   cDepDe  := " "
	Local   cDepAte := " "
	local 	cDtRef := " "
	Local 	cSitFol := " ("
	Local 	cCateg := "("
	
	local gwDataBase := DtoS(dDataBase)
	
	Local xCount := 1

	local cDtAnt := ""

	Private cLocFile    := ""
	Private cPerg       := "RFUN27"


	ValPer01()

	if !Pergunte(cPerg,.t.)
		return
	endif

	cFilialDe     	:= mv_par01
	cFilialAte    	:= mv_par02
	cMatriDe  	 	:= mv_par03
	cMatriAte   	:= mv_par04
	cFuncaoDe     	:= mv_par05
	cFuncaoAte    	:= mv_par06
	cCCde			:= mv_par07
	cCCate			:= mv_par08	
	cDepDe  		:= mv_par09
	cDepAte 		:= mv_par10	
	cDtRef 			:= mv_par11	

	cLocFile 		:= alltrim(mv_par14)	

	cDtAnt := StoD(cDtRef + '01')
	cDtAnt := SubStr(DtoS(MonthSub(cDtAnt,1)),1,6)
		
	For I := 1 To Len(AllTrim(mv_par13))
		cCateg += "'"+SubSTr(mv_par13,I,1)+"'"
		If I <> Len(AllTrim(mv_par13))
			cCateg += ","
		EndIf
	Next     
	cCateg += ")"
	
	For xCount := 1 To Len(AllTrim(mv_par12))
		cSitFol += "'"+SubSTr(mv_par12,xCount,1)+"'"
		If xCount <> Len(AllTrim(mv_par12))
			cSitFol += ","
		EndIf
	Next     
	cSitFol += ")"

	cQuery := "SELECT SRA.RA_FILIAL,SRA.RA_MAT,SRA.RA_NOME,SRA.RA_CC,SRA.RA_NASC,SRA.RA_SALARIO,SRA.RA_CIC,SR8.R8_CID, CASE WHEN SR8.R8_CID IS NOT NULL THEN 'A' ELSE '' END AS AFASTADO, SUBSTRING(SRA.RA_ADMISSA,1,6) AS RA_ADMISSA  " + cEoL
	cQuery += "FROM " +RetSqlName("SRA")+ " SRA"+ cEoL
	cQuery += "LEFT JOIN ( " + cEoL
	cQuery += "SELECT SR8.R8_FILIAL,SR8.R8_MAT,SR8.R8_CID,CASE WHEN SR8.R8_CID IS NULL THEN '' ELSE 'A' END AS AFASTADO,SR8.R_E_C_N_O_ FROM SR8010 SR8  " + cEoL
	cQuery += "INNER JOIN (SELECT MAX(SR8.R_E_C_N_O_) R_E_C_N_O_  FROM SR8010 SR8 WHERE SR8.D_E_L_E_T_ <> '*' GROUP BY SR8.R8_FILIAL, SR8.R8_MAT)R8MAX ON R8MAX.R_E_C_N_O_ = SR8.R_E_C_N_O_ " + cEoL
	cQuery += "WHERE SR8.D_E_L_E_T_ <> '*' AND SR8.R8_DATAINI <= '"+gwDataBase+"' AND SR8.R8_DATAFIM >= '"+gwDataBase+"' AND SR8.R8_DURACAO >= 15 AND SR8.R8_TIPOAFA <> '001' " + cEoL
	cQuery += ") SR8 " + cEoL
	cQuery += "ON SR8.R8_FILIAL = SRA.RA_FILIAL AND SR8.R8_MAT = SRA.RA_MAT " + cEoL
	cQuery += "WHERE SRA.D_E_L_E_T_ <> '*' "+ cEoL	
	cQuery += "AND SRA.RA_FILIAL BETWEEN '"+cFilialDe+"' AND  '"+cFilialAte+"'"+ cEoL
	cQuery += "AND SRA.RA_MAT BETWEEN '"+ cMatriDe +"' AND '" + cMatriAte + "'"+ cEoL
	cQuery += "AND SRA.RA_CODFUNC BETWEEN '"+cFuncaoDe+"' AND '"+cFuncaoAte+"'"+ cEoL
	cQuery += "AND SUBSTRING(SRA.RA_ADMISSA,1,6) <=  '"+cDtAnt+"'"+ cEoL
	cQuery += "AND SRA.RA_DEMISSA = '' "+ cEoL
	cQuery += "AND SRA.RA_CC BETWEEN '"+cCCde+"' AND '"+cCCate+"'"+ cEoL
	cQuery += "AND SRA.RA_DEPTO BETWEEN '"+cDepDe   +"' AND '"+cDepAte +"'"+ cEoL
	cQuery += "AND SRA.RA_SITFOLH IN " + cSitfol + cEoL
	cQuery += " AND SRA.RA_CATFUNC IN " + cCateg + cEoL
	
	MemoWrite("C:\temp\RFUN27.TXT",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("XSRA") > 0
		XSRA->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "XSRA"

	processa( {|| fCarDados( cDtRef, cDtAnt ) }, "Processando Matriculas", "Processando aguarde...", .T.)

	restArea(aArea)
return

static function fCarDados( cDtRef, cDtAnt )

	Local gwIndice := GetMv("MV_XSVIDC",,36)
	Local calcPremio := GetMv("MV_XSVPRE",,(0.312180/1000))
	Local gwCapital := 0
	Local gwPremio := 0
	Local aArea := GetArea()


	private _aHeadXls :={}
	private _aColsXls :={}

	dbSelectArea("XSRA") 
	XSRA->(dbGoTop())

	ProcRegua(XSRA->(LASTREC()) )

	_aHeadXls := {"MATRICULA","NOME","C CUSTO", "DT NASCIMENTO", "SALARIO",'CPF','CAPITAL',"CID","PREMIO","DPS ADMISSAO","DPS ALTERACAO"}

	while !XSRA->(EoF())
		IncProc("Processando a matricula: " + XSRA->RA_MAT)

		//Reiniciado variaveis
		lAdmissao := XSRA->RA_ADMISSA = cDtAnt //Admitidos no periodo
		gwDPSADM := "" 						   //DPS Admitidos
		gwDPSALT := ""						   //DPS Alteracao

		gwCapital := XSRA->RA_SALARIO*gwIndice //Capital
		gwPremio := gwCapital*calcPremio	   //Premio
		
		DifCap := 0
		PercCap := 0
		
		if lAdmissao //Para admissao
			gwIdade := DateDiffYear(StoD(XSRA->RA_NASC),DATE())
			if gwIdade < 66 .AND. gwCapital > 500000
				gwDPSADM := 'Menor que 65 anos e capital superior a 500.000,00'
			elseif 	gwIdade >= 66 .AND. gwCapital > 200000
				gwDPSADM := 'Maior que 65 anos e capital superior a 200.000,00'
			endif
		else //Para alteracao de salario
			gwCapAnt := fCapAnt(XSRA->RA_FILIAL,XSRA->RA_MAT,cDtAnt)
			if	gwCapAnt <> 0
				DifCap := (gwCapital - gwCapAnt)
				PercCap := (DifCap/gwCapAnt)*100
			endif

			if PercCap >= 40
				gwDPSALT := "Aumento superior a 40%"
			endif

			if DifCap >= 100000
				gwDPSALT := "Aumento superior a 100.000,00"
			endif
		endif


		aAdd(_aColsXls,{XSRA->RA_MAT,XSRA->RA_NOME,XSRA->RA_CC,StoD(XSRA->RA_NASC),XSRA->RA_SALARIO,XSRA->RA_CIC,gwCapital,IIF(Empty(XSRA->R8_CID),IIF(XSRA->AFASTADO = 'A','Afastado',''),XSRA->R8_CID),gwPremio,gwDPSADM,gwDPSALT,XSRA->RA_FILIAL,XSRA->AFASTADO})

		XSRA->(dbskip())
	enddo

	fEscLog(_aColsXls,cDtRef)

	processa( {|| fImpRel() }, "Imprimindo Relatorio", "Processando aguarde...", .T.)
	
	restArea(aArea)
return

static function fImpRel()
	Local oFWMSExcel := FWMSExcel():New()
	Local oMsExcel
	Local aCells
	Local cType
	Local cColumn
	Local cFile
	Local cFileTMP
	Local cPicture
	Local lTotal
	Local nRow
	Local nRows
	Local nField
	Local nFields
	Local nAlign
	Local nFormat
	Local uCell


	Local cWorkSheet := "Seguro de Vida"
	Local cTable     := ""
	Local lTotalize  := .F.
	Local lPicture   := .F.

	ProcRegua(Len(_aColsXls) )

	If Len(_aColsXls) > 0

		BEGIN SEQUENCE

			oFWMSExcel:AddworkSheet(cWorkSheet)
			oFWMSExcel:AddTable(cWorkSheet,cTable)

			nFields := Len( _aHeadXls )
			For nField := 1 To nFields
				cType   := "C"
				cType := ValType(_aColsXls[1][nField])
				nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
				nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
				cColumn := _aHeadXls[nField]
				lTotal  := .F. // ( lTotalize .and. cType == "N" )
				oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
			Next nField

			oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
			oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'

			aCells := Array(nFields)
			nRows  := Len( _aColsXls )
			For nRow := 1 To nRows
				IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+" de "+TRANSFORM(Len(_aColsXls),"@E 999999")+" ]    ")
				For nField := 1 To nFields
					uCell := _aColsXls[nRow][nField]
					If Valtype(uCell) == "D" .AND. EMPTY(uCell)
						aCells[nField] := space(8)
					Else
						aCells[nField] := uCell
					Endif
				Next nField

				oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells))
			Next nRow
			oFWMSExcel:Activate()

			cFile := ( CriaTrab( NIL, .F. ) + ".xls" )

			While File( cFile )
				cFile := ( CriaTrab( NIL, .F. ) + ".xls" )
			End While

			oFWMSExcel:GetXMLFile( cFile )
			oFWMSExcel:DeActivate()

			IF .NOT.( File( cFile ) )
				MsgStop("Falha ao tentar criar arquivo "+cFile)
				cFile := ""
				BREAK
			EndIF

			cLocFile := AllTrim(cLocFile)
			if SubStr(cLocFile,Len(cLocFile),1) <> '\'
				cLocFile += '\'
			endif

			cFileTMP := ( cLocFile + cFile )
			IF .NOT.( __CopyFile( cFile , cFileTMP ) )
				MsgStop("Falha ao tentar salvar arquivo em "+cLocFile)
				fErase( cFile )
				cFile := ""
				BREAK
			EndIF

			fErase( cFile )

			cFile := cFileTMP

			IF .NOT.( File( cFile ) )
				MsgStop("Falha ao tentar salvar arquivo em "+cLocFile)
				cFile := ""
				BREAK
			EndIF

			IF .NOT.( ApOleClient("MsExcel") )
				MsgStop("Falha ao tentar abrir arquivo "+cFile+". Excel não instalado!")
				BREAK
			EndIF

			oMsExcel:= MsExcel():New()
			oMsExcel:WorkBooks:Open( cFile )
			oMsExcel:SetVisible( .T. )
			oMsExcel:= oMsExcel:Destroy()
		END SEQUENCE

		oFWMSExcel := FreeObj( oFWMSExcel )
	endif


return



Static Function ValPer01()
	local _sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	U_xputSx1(     cPerg,"01","Filial De          ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"02","Filial Ate         ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"03","Matricula De       ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SRA","","","MV_PAR03","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"04","Matricula Ate      ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SRA","","","MV_PAR04","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"05","Funcao De          ?","."     ,"."       ,"mv_CH5","C",04,0,0,"G","","SRJ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"06","Funcao Ate         ?","."     ,"."       ,"mv_CH6","C",04,0,0,"G","","SRJ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"07","C.Custo de         ?","."     ,"."       ,"mv_CH7","C",10,0,0,"G","","CTT","","","MV_PAR07","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"08","C.Custo ate        ?","."     ,"."       ,"mv_CH8","C",10,0,0,"G","","CTT","","","MV_PAR08","","","","","","","","","","","","","","","","")
	U_xputSx1(	   cPerg,"09","Depto De           ?","."     ,"."       ,"mv_CH9","C",09,0,0,"G","","SQB","","","MV_PAR09","","","","","","","","","","","","","","","","")
	U_xputSx1( 	   cPerg,"10","Depto Ate          ?","."     ,"."       ,"mv_CHA","C",09,0,0,"G","","SQB","","","MV_PAR10","","","","","","","","","","","","","","","","")
	U_xputSx1( 	   cPerg,"11","Data de Referencia (AAAAMM)        ?","."     ,"."       ,"mv_CHB","C",06,0,0,"G","","SQB","","","MV_PAR11","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"12","Situacao Folha     ?","."     ,"."       ,"mv_CHC","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR12","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"13","Categoria?"         ,"."     ,"."       ,"mv_CHD","C",10,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR13","","","","","","","","","","","","","","","","")
	U_xputSx1(     cPerg,"14","Salvar Em          ?","."    ,"."       ,"mv_CHE","C",50,0,0,"G","","GW_DIR","","","MV_PAR14","","","","","","","","","","","","","","","","")
	dbSelectArea(_sAlias)

Return

static function fCapAnt(gwFilial,gwMat,gwPeriodo)
	local nCapAnt := 0
	local cQuery := ""
	Local cEoL := chr(13)+chr(10)
	Local gwIndice := GetMv("MV_XSVIDC",,36)

	gwPeriodo := StoD(gwPeriodo + '01')
	gwPeriodo := SubStr(DtoS(MonthSub(gwPeriodo,1)),1,6)

	DbSelectArea("ZZ7")
	ZZ7->(DbSetOrder(2))//ZZ7_FILIAL + ZZ7_REFERE + ZZ7_MAT
	ZZ7->(DbGoTop()) 
	if ZZ7->(DbSeek(gwFilial+gwPeriodo+gwPeriodo))
		nCapAnt := ZZ7->ZZ7_CAPITA
	else
		cQuery := "SELECT SRD.RD_VALOR FROM SRD010 SRD" + cEoL
		cQuery += "INNER JOIN SRV010 SRV ON SRV.RV_COD = SRD.RD_PD AND SRV.RV_CODFOL = '0318' AND SRV.D_E_L_E_T_ = SRD.D_E_L_E_T_" +cEoL
		cQuery += "WHERE  SRD.D_E_L_E_T_ <> '*'"+ cEoL
		cQuery += "AND SRD.RD_FILIAL = '"+gwFilial+"' AND SRD.RD_MAT = '"+gwMat+"'"+cEoL
		cQuery += "AND SRD.RD_DATARQ = '"+gwPeriodo+"'"+ cEoL

		MemoWrite("C:\temp\fCapAnt.TXT",cQuery)

		cQuery := ChangeQuery(cQuery)

		if Select("XSRD") > 0
			XSRD->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XSRD"

		dbSelectArea("XSRD") 
		XSRD->(dbGoTop())

		if !XSRD->(EoF())
			nCapAnt := XSRD->RD_VALOR*gwIndice
		else
			MsgAlert("Nao foi encontrado salario anterior para o funcionario Filial: "+alltrim(gwFilial)+" Matricula: "+alltrim(gwMat)+".","Erro registro nao encontrado (fCapAnts)")
		endif
	endif
return nCapAnt

static function fEscLog(gwArray,gwDatRef)
	local lRet := .T.
	local xCount := 1

	DbSelectArea("ZZ7")
	ZZ7->(DbSetOrder(1))//ZZ7_FILIAL + ZZ7_REFERE
	ZZ7->(DbGoTop()) 

	if ZZ7->(DbSeek('01' + gwDatRef))
		lRet := fExcLog(gwDatRef)
	endif
	Begin Transaction
		if lRet
			for xCount := 1 to Len(gwArray)
				RecLock("ZZ7",.T.)
				ZZ7->ZZ7_FILIAL := gwArray[xCount][12]
				ZZ7->ZZ7_REFERE := gwDatRef
				ZZ7->ZZ7_MAT	:= gwArray[xCount][1]
				ZZ7->ZZ7_NOME	:= gwArray[xCount][2]
				ZZ7->ZZ7_CC		:= gwArray[xCount][3]
				ZZ7->ZZ7_NASC	:= gwArray[xCount][4]
				ZZ7->ZZ7_SALARI	:= gwArray[xCount][5]
				ZZ7->ZZ7_CIC	:= gwArray[xCount][6]
				ZZ7->ZZ7_CAPITA	:= gwArray[xCount][7]
				ZZ7->ZZ7_CID	:= gwArray[xCount][8]	
				ZZ7->ZZ7_PREMIO	:= gwArray[xCount][9]	
				ZZ7->ZZ7_DPSADM	:= gwArray[xCount][10]	
				ZZ7->ZZ7_DPSALT	:= gwArray[xCount][11]
				ZZ7->ZZ7_DATA 	:= dDataBase
				ZZ7->ZZ7_HORA 	:= time()
				ZZ7->ZZ7_USRI 	:= cUserName  
				MsUnlock()
			next xCount
		endif
	End Transaction

return lRet

static function fExcLog(gwDatRef)
	local lRet := .F.

	DbSelectArea("ZZ7")
	ZZ7->(DbSetOrder(1))//ZZ7_FILIAL + ZZ7_REFERE
	ZZ7->(DbGoTop()) 

	Begin Transaction
		if ZZ7->(DbSeek('01' + gwDatRef))
			while  !ZZ7->(EoF()) .AND. ZZ7->(ZZ7_REFERE) == gwDatRef
				RecLock("ZZ7",.F.)
				ZZ7->(DBDelete())
				MsUnlock()
				ZZ7->(DbSkip())
			enddo
		endif
	End Transaction
	lRet := .T.
return lRet