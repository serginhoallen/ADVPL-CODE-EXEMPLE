#include "topconn.ch"
#include "protheus.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "tbicode.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CGPEA002 ³ Autor ³ Diego Bueno           ³ Data ³ 20/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calculo dos Beneficios por Referencia.                     ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Atualizacoes / Especificos / Beneficios                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function CGPEA002

	Private cCadastro := "Beneficios por Fornecedor e Referencia"


	Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
	{"Visualizar","AxVisual",0,2} ,;
	{"Calcular","U_CGPEA02A",0,3} ,;
	{"Complemento","AxAltera",0,4} ,; 
	{"Conferencia","u_RGPER007()",0,2} ,;  
	{"Escala de Trabalho","u_CRFUN034('RELATORIO')",0,2} ,;                        
	{"Gerar Remessa","U_CGPEA02B",0,2} ,;         
	{"Excluir Calculo","AxDeleta",0,5} }

	Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

	Private cString := "SZB"

	dbSelectArea("SZB")
	dbSetOrder(1)

	dbSelectArea(cString)
	mBrowse( 6,1,22,75,cString)

Return


User Function CGPEA02A()
	
	local I := 1
	
	Private	cSitFol := " ("
	Private	cCateg  := " ("
	Private cLayout
	Private cPerg           := "CGPEA002A"
	Private cFornece     	:= ""
	Private cLojafor    	:= ""
	Private cLayout  	 	:= ""
	Private nTipoLayout    	:= 0
	Private cTipoFile		:= ""
	Private dDataDe			:= StoD("")
	Private dDataAte		:= StoD("")
	Private cFilialDe		:= ""
	Private cFilialAte		:= ""
	Private cMatDe			:= ""
	Private cMatAte 		:= ""
	Private cFuncaoDe		:= ""
	Private cFuncaoAte		:= ""
	Private cCCustoDe		:= ""
	Private cCCustoAte		:= ""
	Private dAdmDe			:= StoD("")
	Private dAdmAte			:= StoD("")
	Private dDemDe			:= StoD("")
	Private dDemAte			:= StoD("")
	Private cReferencia  	:= ""

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPerg()
	if ! Pergunte(cPerg,.T.)
		return
	endif

	cFornece     	:= mv_par01
	cLojafor    	:= mv_par02
	cLayout  	 	:= mv_par03
	nTipoLayout    	:= mv_par04
	cReferencia  	:= mv_par05
	dDataDe			:= mv_par06
	dDataAte		:= mv_par07
	cFilialDe		:= mv_par08
	cFilialAte		:= mv_par09
	cMatDe			:= mv_par10
	cMatAte			:= mv_par11
	cFuncaoDe		:= mv_par12
	cFuncaoAte		:= mv_par13
	cCCustoDe		:= mv_par14
	cCCustoAte		:= mv_par15
	dAdmDe			:= mv_par16
	dAdmAte			:= mv_par17
	dDemDe			:= mv_par18
	dDemAte			:= mv_par19

	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	if !SA2->(DbSeek(xFilial("SA2") + cFornece + cLojafor ))
		MsgInfo("Código ou Loja do Fornecedor inválido!","FORNECEDOR LOJA") 
		return(.F.)	
	endif

	DbSelectArea("SZ7")
	SZ7->(DbSetOrder(1))
	if !SZ7->(DbSeek(xFilial("SZ7") + cFornece + cLojafor + cLayout ))
		MsgInfo("Layout nao existe para o fornecedor " + Posicione("SA2",1,xFilial("SA2") + cFornece + cLojafor, "A2_NOME") + "!","LAYOUT") 
		return(.F.)	
	endif

	if SubStr(DtoS(dDataDe),1,6) <>  SubStr(DtoS(dDataAte),1,6)
		MsgInfo("A data de inicio e fim de geração devem pertencer ao unico mes (periodo pagto Folha)!","Gera Data De / Gerar Data Ate") 
		return(.F.)
	Endif

	if Empty(cReferencia)
		MsgInfo("Por favor informe a referencia (MMAAAA)!","REF. MES/ANO") 
		return(.F.)
	Endif

	DbSelectArea("SZB")
	SZB->(DbSetOrder(1)) //ZB_FILIAL+ZB_REFEREN+ZB_FORNECE+ZB_LOJA+ZB_LAYOUT+ZB_TIPO+ZB_MAT                                                                                                
	if SZB->(DbSeek(xFilial("SZB")+cReferencia+cFornece+cLojafor+cLayout+iif(nTipoLayout==1,'E','R')))
		if ! MsgYesNo("Ja existe calculo para refencia "+cReferencia+"! Deseja continuar e recalcular?","JA TEM CALCULO")  
			return(.F.)
		endif
	endif

	For I := 1 To Len(AllTrim(mv_par20))
		cSitFol += "'"+SubSTr(mv_par20,I,1)+"'"
		If I <> Len(AllTrim(mv_par20))
			cSitFol += ","
		EndIf
	Next
	cSitFol += ")"             

	For I := 1 To Len(AllTrim(mv_par21))
		cCateg += "'"+SubSTr(mv_par21,I,1)+"'"
		If I <> Len(AllTrim(mv_par21))
			cCateg += ","
		EndIf
	Next     
	cCateg += ")"

	processa({||CGPEA02Grava()})

return()


User Function CGPEA02B()

	Private	cSitFol := " ("
	Private	cCateg  := " ("
	Private cLayout
	Private cPerg           := "CGPEA002B"
	Private cFornece     	:= ""
	Private cLojafor    	:= ""
	Private cLayout  	 	:= ""
	Private nTipoLayout    	:= 0
	Private cTipoFile		:= ""
	Private dDataDe			:= StoD("")
	Private dDataAte		:= StoD("")
	Private cFilialDe		:= ""
	Private cFilialAte		:= ""
	Private cMatDe			:= ""
	Private cMatAte 		:= ""
	Private cFuncaoDe		:= ""
	Private cFuncaoAte		:= ""
	Private cCCustoDe		:= ""
	Private cCCustoAte		:= ""
	Private dAdmDe			:= StoD("")
	Private dAdmAte			:= StoD("")
	Private dDemDe			:= StoD("")
	Private dDemAte			:= StoD("")
	Private cReferencia  	:= ""
	Private cLocFile        := ""
	Private cFile			:= ""
	Private dCredito		:= StoD("")
	Private dEntrega		:= StoD("")

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPerg2()
	if !Pergunte(cPerg,.T.)
		return
	endif

	cFornece     	:= mv_par01
	cLojafor    	:= mv_par02
	cLayout  	 	:= mv_par03
	nTipoLayout    	:= mv_par04
	cTipoFile		:= mv_par05
	cFilialDe		:= mv_par06
	cFilialAte		:= mv_par07
	dCredito		:= mv_par08
	dEntrega		:= mv_par09
	cReferencia  	:= mv_par10
	cLocFile		:= AllTrim(mv_par11)
	cFile		    := AllTrim(mv_par12)

	if Empty(dCredito)
		MsgInfo("Por favor informe a Data do Credito!","DATA CREDITO") 
		return(.F.)
	Endif

	if Empty(dEntrega)
		MsgInfo("Por favor informe a Data de Entrega!","DATA ENTREGA") 
		return(.F.)
	Endif

	if Empty(cReferencia)
		MsgInfo("Por favor informe a referencia (MMAAAA)!","REF. MES/ANO") 
		return(.F.)
	Endif

	// Busca layout conforme parametros informados e salva em TRB
	cQry:=" SELECT Z7_FORNECE,Z7_LOJAFOR,Z7_DESCFOR,Z7_LAYOUT,Z7_TIPO,Z7_POSCOLU,Z7_DESCAMP,Z7_CONTEUD,Z7_POSINI,Z7_POSFIM,Z7_DECIMAL " 
	cQry+=" FROM "+RetSqlName("SZ7")+" SZ7 "
	cQry+=" WHERE SZ7.D_E_L_E_T_ <> '*' "
	cQry+="	AND Z7_FORNECE = '"+cFornece+"' "
	cQry+="	AND Z7_LOJAFOR = '"+cLojafor+"' "
	cQry+="	AND Z7_LAYOUT  IN ('"+cLayout+"') "
	if nTipoLayout == 1
		cQry+="AND Z7_TIPO = 'E' "
	else
		cQry+="AND Z7_TIPO = 'R' "
	endif
	cQry+="ORDER BY Z7_POSCOLU "

	cQry := ChangeQuery(cQry)

	//MemoWrite("C:\temp\CGPEA002b1.sql",cQry)

	if select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"
	
	TcSetField("TRB","Z7_POSINI","N",17,2)
	TcSetField("TRB","Z7_POSFIM","N",17,2)	
	TcSetField("TRB","Z7_DECIMAL","N",17,2)

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	// Busca calculo conforme parametros informados e salva em TMP1
	cQry:=" SELECT ZB_FILIAL, ZB_REFEREN, ZB_MAT, ZB_NOME, " 
	cQry+="      ZB_FORNECE, ZB_LOJA, ZB_LAYOUT, ZB_TIPO, ZB_TOTDIAS, ZB_QPORDIA, ZB_VLRUNIT, ZB_VLRTOT , ZB_XCARTAO "                                                                                                    																										   
	cQry+=" FROM "+RetSqlName("SZB")+"  SZB"
	cQry+=" WHERE D_E_L_E_T_ <> '*' AND ZB_VLRTOT > 0 "
	cQry+="		AND ZB_FORNECE = '" + cFornece + "' "
	cQry+="		AND ZB_LOJA = '" + cLojafor + "' "
	cQry+="		AND ZB_LAYOUT = '" + cLayout + "' "
	if nTipoLayout == 1
		cQry+="AND ZB_TIPO = 'E' "
	else
		cQry+="AND ZB_TIPO = 'R' "
	endif
	cQry+="	AND ZB_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte  + "' "
	cQry+="	AND ZB_REFEREN = '" + cReferencia + "' "

	cQry := ChangeQuery(cQry)

	//MemoWrite("C:\temp\CGPEA002b1.sql",cQry)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TMP"

	TcSetField("TMP","ZB_VLRTOT","N",17,2)	


	If cTipoFile == 1 // PLANILHA
		processa({||CGPEA02Excel()})
	Else // TXT
		processa({||CGPEA02TXT()})
	Endif

return()



Static Function CGPEA02Grava()

	Dbselectarea("SRA")
	SRA->(DbSetOrder(1))
	SRA->(dbGoTop())

	ProcRegua(SRA->(Reccount()) )

	While ! SRA->(eof())  

		IncProc("Processando a matricula: " + SRA->RA_MAT)

		if SRA->RA_FILIAL < cFilialDe .Or. SRA->RA_FILIAL > cFilialAte
			SRA->(dbskip())
			loop
		endif

		if SRA->RA_MAT < cMatDe .Or. SRA->RA_MAT > cMatAte
			SRA->(dbskip())
			loop
		endif

		if SRA->RA_CODFUNC < cFuncaoDe .Or. SRA->RA_CODFUNC > cFuncaoAte
			SRA->(dbskip())
			loop
		endif

		if SRA->RA_CC < cCCustoDe .Or. SRA->RA_CC > cCCustoAte
			SRA->(dbskip())
			loop
		endif      

		if DtoS(SRA->RA_ADMISSA) < DtoS(dAdmDe) .Or. DtoS(SRA->RA_ADMISSA) > DtoS(dAdmAte)
			SRA->(dbskip())
			loop
		endif      

		if ! Empty(SRA->RA_DEMISSA) .And. ( DtoS(SRA->RA_DEMISSA) < DtoS(dDemDe) .Or. DtoS(SRA->RA_DEMISSA) > DtoS(dDemAte) ) // Chamado 26377 - nao filtrar demissao quando nao demitido
			SRA->(dbskip())
			loop
		endif      

		if ! SRA->RA_SITFOLH $ cSitfol
			SRA->(dbskip())
			loop
		endif

		if ! SRA->RA_CATFUNC $ cCateg
			SRA->(dbskip())
			loop
		endif

		//	if ! ( SRA->RA_XTIPOVR $ 'AR' ) // A=Alimentacao, // R=RefeiÁao
		//			SRA->(dbskip())
		//			loop				
		//		endif

		// Se o Funcion·rio n„o pertence ao layout selecionado
		if ! ( cLayout $ SRA->RA_XTICKET + SRA->RA_XTRANSP + SRA->RA_XSEGVID + SRA->RA_XODONTO + SRA->RA_XPREVID )
			SRA->(dbskip())
			loop				
		endif

		U_CGPEA003( SRA->RA_FILIAL, SRA->RA_MAT , dDataDe, dDataAte , cReferencia, cFornece, cLojafor, cLayout, nTipoLayout)                                                                                                                                                                                                

		SRA->(dbskip())

	enddo

Return(NIL)



Static Function CGPEA02Excel()
	Local oFWMSExcel := FWMSExcel():New()
	Local oMsExcel
	Local aCells
	Local cType
	Local cColumn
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
	Local _aHeadXls :={}
	Local _aColsXls :={}

	Local cWorkSheet := iif(nTipoLayout == 1, 'ENVIO','RETORNO')+" "+AllTrim(SZ7->Z7_LAYOUT)+" - "+AllTrim(SZ7->Z7_DESCFOR)+" - "+DtoC(Date())+" "+Time()
	Local cTable     := cWorkSheet
	Local lTotalize  := .F.
	Local lPicture   := .F.
	Local cHead      := ' '
	Local cCols      := ' '

	dbSelectArea("TRB")
	TRB->(dbGoTop())
	// Preenchimento do layout
	while ! TRB->(EOF())				

		if empty(alltrim(cHead))
			cHead := '{"'+ALLTRIM(TRB->Z7_DESCAMP)
		else
			cHead += '","'+ALLTRIM(TRB->Z7_DESCAMP)
		endif

		if empty(alltrim(cCols))
			cCols := '{'+ALLTRIM(TRB->Z7_CONTEUD)
		else
			cCols += ','+ALLTRIM(TRB->Z7_CONTEUD)
		endif

		TRB->(DBSKIP())
	enddo

	TRB->(DbCloseArea())

	cHead := alltrim(cHead)+'"}' // Finaliza o string para ser usado em macro
	cCols := alltrim(cCols)+'}'
	_aHeadXls := &cHead   // Cabecalho da planilha


	While ! TMP->(eof())  

		IncProc("Processando a matricula: "+TMP->ZB_MAT)		

		DbSelectArea("SRA")
		SRA->(DbSetOrder(1))
		SRA->(dbSeek(TMP->ZB_FILIAL+TMP->ZB_MAT))

		DbSelectArea("SQB")
		SQB->(DbSetOrder(1))
		SQB->(dbSeek(xFilial("SQB")+SRA->RA_DEPTO))

		DbSelectArea("SRJ")
		SRJ->(DbSetOrder(1))
		SRJ->(DbSeek(xFilial("SRJ")+SRA->RA_CODFUNC))

		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		CTT->(DbSeek(xFilial("CTT")+SRA->RA_CC))

		DbSelectArea("SR6")
		SR6->(DbSetOrder(1))
		SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB))

		// Variaveis de Memoria Utilizadas no Cadastro de Layout
		M->DIAS	         := TMP->ZB_TOTDIAS
		M->QUANTIDADE    := TMP->ZB_QPORDIA
		M->VALORUNITARIO := TMP->ZB_VLRUNIT 
		M->VALOR		 := TMP->ZB_VLRTOT                                                                                                                                                                                                                                                     
		M->DATACREDITO   := dCredito
		M->DATAENTREGA   := dEntrega                                                                                                                                                                                                                                             
		M->REFERENCIA    := TMP->ZB_REFEREN    
		M->CARTAO		 := TMP->ZB_XCARTAO                                                                                                                                                                                                                                 

		aAdd(_aColsXls,&cCols)

		TMP->(dbskip())

	enddo

	/*if  'BOAS VINDAS'
	Dbselectarea("SZ8")
	SZ8->(dbGoTop())
	while ! SZ8->(eof())

	if SZ8->Z8_DTPED <> MV_PAR05
	SZ8->(dbskip())
	loop
	endif

	aAdd(_aColsXls,&cCols)

	SZ8->(dbskip())

	enddo
	*/

	If Len(_aColsXls) > 0

		BEGIN SEQUENCE
		
			nFields := Len( _aHeadXls )
			nRows   := Len( _aColsXls )

			If AllTrim(cLayout) $ "ALIMENTACAO/REFEICAO"
			
				oFWMSExcel:AddworkSheet("COMUNICACAO")
				cWorkSheet := "PRIMEIRO PEDIDO"
				oFWMSExcel:AddworkSheet(cWorkSheet)
				oFWMSExcel:AddTable(cWorkSheet,cTable)
							
				For nField  := 1 To nFields
					cType   := "C"
					cType 	:= ValType(_aColsXls[1][nField])
					nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
					nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
					cColumn := _aHeadXls[nField]
					lTotal  := .F. // ( lTotalize .and. cType == "N" )
					oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
				Next nField
			
				aCells := Array(nFields)
				
				For nField := 1 To nFields
					aCells[nField] := space(8) 
				Next
				oFWMSExcel:AddRow(@cWorkSheet,@cTable,aClone(aCells) )
						
			Else
			
				oFWMSExcel:AddworkSheet(cWorkSheet)
				oFWMSExcel:AddTable(cWorkSheet,cTable)
				
				For nField := 1 To nFields
					cType   := "C"
					cType := ValType(_aColsXls[1][nField])
					nAlign  := IF(cType=="C",1,IF(cType=="N",3,2))
					nFormat := IF(cType=="D",4,IF(cType=="N",2,1))
					cColumn := _aHeadXls[nField]
					lTotal  := .F. // ( lTotalize .and. cType == "N" )
					oFWMSExcel:AddColumn(@cWorkSheet,@cTable,@cColumn,@nAlign,@nFormat,@lTotal)
				Next nField				
				
			Endif
					
			oFWMSExcel:CBGCOLOR2LINE := '#FFFFFF'
			oFWMSExcel:CBGCOLORLINE  := '#FFFFFF'

			aCells := Array(nFields)
			nRows  := Len( _aColsXls )
			For nRow := 1 To nRows
				IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")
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

			cFileNew := ( CriaTrab( NIL, .F. ) + ".xls" )

			While File( cFileNew )
				cFileNew := ( CriaTrab( NIL, .F. ) + ".xls" )
			End While

			oFWMSExcel:GetXMLFile( cFileNew )
			oFWMSExcel:DeActivate()

			IF .NOT.( File( cFileNew ) )
				MsgStop("Falha ao tentar criar arquivo "+cFileNew)
				cFileNew := ""
				BREAK
			EndIF

			cLocFile := AllTrim(cLocFile)
			if SubStr(cLocFile,Len(cLocFile),1) <> '\'
				cLocFile += '\'
			endif

			cFileTMP := ( cLocFile + cFile )			

			IF .NOT.( __CopyFile( cFileNew , cFileTMP ) )
				MsgStop("Falha ao tentar salvar arquivo em "+cFileTMP)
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
				MsgStop("Falha ao tentar abrir arquivo "+cFile+". Excel n„o instalado!")
				BREAK
			EndIF

			oMsExcel:= MsExcel():New()
			oMsExcel:WorkBooks:Open( cFile )
			oMsExcel:SetVisible( .T. )
			oMsExcel:= oMsExcel:Destroy()
		END SEQUENCE

		oFWMSExcel := FreeObj( oFWMSExcel )

	else
		MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")

	endif
Return( cFile )



Static Function CGPEA02TXT()

	Local cType
	Local cColumn
	Local cFileTMP
	Local _aHeadXls :={}
	Local _aColsXls :={}

	Local nTamLin, cLin, cCpo

	Local cHead      := ' '
	Local cCols      := ' '
	
	Local nField := 1
	Local nRow := 1
	
	cLocFile := AllTrim(cLocFile)
	if SubStr(cLocFile,Len(cLocFile),1) <> '\'
		cLocFile += '\'
	endif

	cFileTMP := ( cLocFile + AllTrim(cLayout) + "-" + AllTrim(cReferencia) + ".txt" )	

	Private nHdl    := fCreate(cFileTMP)

	Private cEOL    := "CHR(13)+CHR(10)"
	If Empty(cEOL)
		cEOL := CHR(13)+CHR(10)
	Else
		cEOL := Trim(cEOL)
		cEOL := &cEOL
	Endif

	If nHdl == -1
		MsgAlert("O arquivo de nome "+cFileTMP+" n„o pode ser criado! Verifique os parametros.","SALVAR EM?")
		Return
	Endif

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	// Preenchimento do layout
	while ! TRB->(EOF())	
	
		if len(_aHeadXls) <= 0
			_aHeadXls :=  { { TRB->Z7_POSINI,  TRB->Z7_POSFIM, TRB->Z7_DECIMAL } }
		else
			aAdd(_aHeadXls, { TRB->Z7_POSINI,  TRB->Z7_POSFIM, TRB->Z7_DECIMAL} )
		endif

		if empty(alltrim(cCols))
			cCols := '{'+ALLTRIM(TRB->Z7_CONTEUD)
		else
			cCols += ','+ALLTRIM(TRB->Z7_CONTEUD)
		endif
		nTamLin := TRB->Z7_POSFIM // Ultima posicao do arquivo
		TRB->(DBSKIP())
	enddo

	TRB->(DbCloseArea())

	cCols := alltrim(cCols)+'}'

	While ! TMP->(eof())  

		IncProc("Processando a matricula: " + TMP->ZB_MAT)		

		DbSelectArea("SRA")
		SRA->(DbSetOrder(1))
		SRA->(dbSeek(TMP->ZB_FILIAL+TMP->ZB_MAT))

		DbSelectArea("SQB")
		SQB->(DbSetOrder(1))
		SQB->(dbSeek(xFilial("SQB")+SRA->RA_DEPTO))

		DbSelectArea("SRJ")
		SRJ->(DbSetOrder(1))
		SRJ->(DbSeek(xFilial("SRJ")+SRA->RA_CODFUNC))

		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		CTT->(DbSeek(xFilial("CTT")+SRA->RA_CC))

		DbSelectArea("SR6")
		SR6->(DbSetOrder(1))
		SR6->(DbSeek(xFilial("SR6")+SRA->RA_TNOTRAB))

		// Variaveis de Memoria Utilizadas no Cadastro de Layout
		M->VALOR		:= TMP->ZB_VLRTOT                                                                                                                                                                                                                                                     
		M->DATACREDITO  := dCredito
		M->DATAENTREGA  := dEntrega                                                                                                                                                                                                                                             
		M->REFERENCIA   := TMP->ZB_REFEREN                                                                                                                                                                                                                                              

		aAdd(_aColsXls,&cCols)

		TMP->(dbskip())

	enddo

	If Len(_aColsXls) > 0

		nFields := Len( _aHeadXls )
		nRows  := Len( _aColsXls )

		For nRow := 1 To nRows

			IncProc("Gerando planilha.. [Linha: "+TRANSFORM(nRow,"@E 999999")+"]")

			cLin    := Space(nTamLin)+cEOL // Variavel para criacao da linha do registros para gravacao

			For nField := 1 To nFields
				cType   := "C"
				cType := ValType( _aColsXls[1][nField])
				IF(cType=="N")
					nPosIni := ( _aHeadXls[nField][1] )
					nPosFim := ( _aHeadXls[nField][2] )
					nPosDec := ( _aHeadXls[nField][3] )
					cColumn := Transform( _aColsXls[nRow][nField] * 100,"@E 999999"    )
				elseIf(cType=="D")
					nPosIni := ( _aHeadXls[nField][1] )
					nPosFim := ( _aHeadXls[nField][2] )
					nPosDec := ( _aHeadXls[nField][3] )
					cColumn := DtoC(_aColsXls[nRow][nField])
				else
					nPosIni := ( _aHeadXls[nField][1] )
					nPosFim := ( _aHeadXls[nField][2] )
					nPosDec := ( _aHeadXls[nField][3] )
					cColumn := AllTrim(_aColsXls[nRow][nField] )
				Endif

				//ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ
				cCpo := PADR(cColumn, nPosFim - nPosIni + 1 )
				cLin := Stuff(cLin,nPosIni,nPosFim,cCpo)

			Next nField

			cLin := cLin + cEOL
	
			If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
				If !MsgAlert("Ocorreu um erro na gravaÁ„o do arquivo. Continua?","AtenÁ„o!")
					Exit
				Endif
			Endif

		Next nRow


		fClose(nHdl)

	else
		MsgInfo("Nao ha dados para serem impressos!","VERIFIQUE OS PARAMETROS")

	endif
Return( cFile )




Static Function ValPerg()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)

	putSx1(     cPerg,"01","Fornecedor          ?","."   ,"."       ,"mv_CH1","C",06,0,0,"G","","SA2A"/**campo para consulta padro*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Loja fornecedor     ?","."   ,"."       ,"mv_CH2","C",02,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"03","Layout              ?","."   ,"."       ,"mv_CH3","C",20,0,0,"G","","SZ7","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Tipo Layout         ?","."   ,"."       ,"mv_CH4","N",01,0,0,"C","","","","","MV_PAR04","Envio","Envio","Envio","","Retorno","Retorno","Retorno","","","","","","","","","")
	putSx1(     cPerg,"05","Referencia(MMAAAA)?","."     ,"."       ,"mv_CH5","C",06,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"06","Gerar Data De       ?","."   ,"."       ,"mv_CH6","D",08,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"07","Gerar Data Ate      ?","."   ,"."       ,"mv_CH7","D",08,0,0,"G","","","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"08","Filial De?"			,"."     ,"."       ,"mv_CH8","C",02,0,0,"G","","SM0"/**campo para consulta padro*/,"","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"09","Filial Ate?"		,"."     ,"."       ,"mv_CHA","C",02,0,0,"G","","SM0","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"10","Matricula De?"		,"."     ,"."       ,"mv_CHB","C",06,0,0,"G","","SRA","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"11","Matricula Ate?"		,"."     ,"."       ,"mv_CHC","C",06,0,0,"G","","SRA","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"12","Funcao De?"			,"."     ,"."       ,"mv_CHD","C",04,0,0,"G","","SRJ","","","MV_PAR12","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"13","Funcao Ate?"		,"."     ,"."       ,"mv_CHE","C",04,0,0,"G","","SRJ","","","MV_PAR13","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"14","C. Custo De?"		,"."     ,"."       ,"mv_CHF","C",09,0,0,"G","","CTT","","","MV_PAR14","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"15","C. Custo Ate?"		,"."     ,"."       ,"mv_CHG","C",09,0,0,"G","","CTT","","","MV_PAR15","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"16","Data Admissao De?"	,"."     ,"."       ,"mv_CHH","D",08,0,0,"G","","","","","MV_PAR16","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"17","Data Admissao Ate?"	,"."     ,"."       ,"mv_CHI","D",08,0,0,"G","","","","","MV_PAR17","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"18","Data Demissao De?"	,"."     ,"."       ,"mv_CHJ","D",08,0,0,"G","","","","","MV_PAR18","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"19","Data Demissao Ate?"	,"."     ,"."       ,"mv_CHK","D",08,0,0,"G","","","","","MV_PAR19","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"20","Situacao Folha?"	,"."     ,"."       ,"mv_CHL","C",05,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR20","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"21","Categoria?"         ,"."     ,"."       ,"mv_CHM","C",10,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR21","","","","","","","","","","","","","","","","")
	dbSelectArea(_sAlias)
Return()


Static Function ValPerg2()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)

	putSx1(     cPerg,"01","Fornecedor          ?","."   ,"."       ,"mv_CH1","C",06,0,0,"G","","SA2A"/**campo para consulta padrao*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"02","Loja fornecedor     ?","."   ,"."       ,"mv_CH2","C",02,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"03","Layout              ?","."   ,"."       ,"mv_CH3","C",20,0,0,"G","","SZ7","","","MV_PAR03","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"04","Tipo Layout         ?","."   ,"."       ,"mv_CH4","N",01,0,0,"C","","","","","MV_PAR04","Envio","Envio","Envio","","Retorno","Retorno","Retorno","","","","","","","","","")
	putSx1(     cPerg,"05","Tipo Arquivo        ?","."   ,"."       ,"mv_CH5","N",01,0,0,"C","","","","","MV_PAR05","Planilha","Planilha","Planilha","","Arquivo TXT","Arquivo TXT","Arquivo TXT","","","","","","","","","")
	putSx1(     cPerg,"06","Filial De           ?","."   ,"."       ,"mv_CH6","C",02,0,0,"G","","SM0"/**campo para consulta padrao*/,"","","MV_PAR06","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"07","Filial Ate          ?","."   ,"."       ,"mv_CH7","C",02,0,0,"G","","SM0","","","MV_PAR07","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"08","Data Do Credito?"	,"."     ,"."       ,"mv_CH8","D",08,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"09","Data De Entrega?"	,"."     ,"."       ,"mv_CH9","D",08,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"10","Referencia(MMAAAA)?","."     ,"."       ,"mv_CHA","C",06,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"11","Salvar Em          ?","."     ,"."      ,"mv_CHB","C",50,0,0,"G","","GW_DIR","","","MV_PAR11","","","","","","","","","","","","","","","","")
	putSx1(     cPerg,"12","Nome do Arquivo    ?","."     ,"."      ,"mv_CHC","C",50,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","")	

	dbSelectArea(_sAlias)
Return()
