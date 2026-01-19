#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RGPER007 ³ Autor ³ Diego Bueno           ³ Data ³ 25/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatório de Conferência de Benefícios.                    ³±±
±±³          ³                                      			          ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Atualizações / Especificos / Benefícios                    ³±±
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

#DEFINE FILIAL     	1
#DEFINE MATRICULA  	2
#DEFINE NOME		3
#DEFINE DATAADM		4
#DEFINE DATADEM		5
#DEFINE DESCFUNCAO	6
#DEFINE FUNCAO		7
#DEFINE CODCCUSTO	8
#DEFINE SALARIO		9

User Function RGPER007() 
Processa( {||fGeraRel() },"Gerando relatorio..." )
Return(.F.)


Static Function fGeraRel()

// Declaracao de Variaveis                                             
Local aArea 		:= GetArea()
Local cFornece		:= ""
Local cLojafor		:= ""
Local cLayout		:= ""
Local cFilialDe  	:= ""
Local cFilialAte  	:= ""
Local cMatDe  		:= ""
Local cMatAte  		:= ""
Local cFuncaoDe 	:= ""
Local cFuncaoAte  	:= ""
Local cCustoDe  	:= ""
Local cCustoAte 	:= ""
Local dDtadmDe  	:= StoD("")
Local dDtadmAte  	:= StoD("")
Local cQry         	:= ""
Local cEol         	:= chr(13)+chr(10)
Local cSitFol 		:= " ("
Local cCateg  		:= " ("
Local cReferencia   := ""

Local I := 1

Private cLocFile    := ''
Private cPerg       := "RGPER007"

////////////////////////////////////////////////////////////////////////
///Cria as perguntas no SX1
////////////////////////////////////////////////////////////////////////
ValPerg()

if !Pergunte(cPerg,.T.)
	return
endif

cFornece		:= mv_par01
cLojafor		:= mv_par02
cLayout			:= mv_par03
cReferencia     := mv_par04
cFilialDe     	:= mv_par05
cFilialAte    	:= mv_par06
cMatDe   		:= mv_par07
cMatAte  		:= mv_par08
cFuncaoDe     	:= mv_par09
cFuncaoAte    	:= mv_par10
cCustoDe	    := mv_par11
cCustoAte   	:= mv_par12
dDtadmDe	    := mv_par13
dDtadmAte   	:= mv_par14

For I := 1 To Len(AllTrim(mv_par15))
	cSitFol += "'"+SubSTr(mv_par15,I,1)+"'"
	If I <> Len(AllTrim(mv_par15))
		cSitFol += ","
	EndIf
Next     
cSitFol += ")"

For I := 1 To Len(AllTrim(mv_par16))
	cCateg += "'"+SubSTr(mv_par16,I,1)+"'"
	If I <> Len(AllTrim(mv_par16))
		cCateg += ","
	EndIf
Next     
cCateg += ")"

cLocFile		:= mv_par17

if Empty((cLocFile))
	MsgInfo("Por favor, informe o diretório onde será salvo a Planilha Eletrônica!","PARAMETROS INVALIDOS")
	return
endif

cQry+=" SELECT ZB_FILIAL, ZB_REFEREN, ZB_MAT, ZB_NOME, RA_CC, CTT_DESC01, ZB_FORNECE,ZB_LOJA, A2_NREDUZ, "+cEOL
cQry+=" ZB_LAYOUT,CASE WHEN ZB_TIPO = 'E' THEN 'ENVIO' WHEN ZB_TIPO = 'R' THEN 'RETORNO' ELSE ' ' END AS ZB_TIPO, "+cEOL
cQry+=" RA_TNOTRAB, R6_DESC, ZB_DIASESC, ZB_DIATESC, ZB_DIASEXC, ZB_FALDESC, ZB_FALDEVM, ZB_FOLMEAT, "+cEOL
cQry+=" ZB_TOTDIAS, ZB_QPORDIA, ZB_VLRUNIT, ZB_COMPLEM, ZB_VLRTOT, ZB_DATA, ZB_HORA, ZB_USUARIO, "+cEOL  
cQry+=" ZB_DIASFOR, ZB_DIASAFA, ZB_AFASESC, ZB_DIASABO, ZB_XCARTAO "+cEOL                
cQry+=" FROM "+RetSqlName("SZB")+" SZB "+cEOL
cQry+=" INNER JOIN "+RetSqlName("SRA")+" SRA ON RA_FILIAL = ZB_FILIAL AND RA_MAT = ZB_MAT "+cEOL 
cQry+=" 	AND SZB.D_E_L_E_T_ = SRA.D_E_L_E_T_ "+cEOL
cQry+=" LEFT JOIN "+RetSqlName("SR6")+" SR6 ON R6_FILIAL = '"+xFilial("SR6")+"' AND R6_TURNO = RA_TNOTRAB "+cEOL 
cQry+=" 	AND SR6.D_E_L_E_T_ = SZB.D_E_L_E_T_  "+cEOL 
cQry+=" LEFT JOIN "+RetSqlName("SA2")+" SA2 ON A2_FILIAL = '"+xFilial("SA2")+"' AND A2_COD = ZB_FORNECE "+cEOL
cQry+=" 	AND A2_LOJA = ZB_LOJA AND SZB.D_E_L_E_T_ = SA2.D_E_L_E_T_ "+cEOL
cQry+=" LEFT JOIN "+RetSqlName("CTT")+" CTT ON CTT_FILIAL = '"+xFilial("CTT")+"' AND RA_CC = CTT_CUSTO "+cEOL
cQry+=" 	AND CTT.D_E_L_E_T_ = SRA.D_E_L_E_T_ "+cEOL
cQry+=" WHERE SZB.D_E_L_E_T_ <> '*' "+cEOL
cQry+="	  AND ZB_FORNECE = '" + cFornece + "' "
cQry+="	  AND ZB_LOJA = '" + cLojafor + "' "
cQry+="	  AND ZB_LAYOUT = '" + cLayout + "' "
cQry+="	  AND ZB_REFEREN = '"+cReferencia+"' "+cEOL
cQry+="   AND SRA.RA_FILIAL   BETWEEN '"+ cFilialDe     +"' AND '"+ cFilialAte  +"' "+cEOL
cQry+="   AND SRA.RA_MAT      BETWEEN '"+ cMatDe        +"' AND '"+ cMatAte     +"' "+cEOL
cQry+="   AND SRA.RA_CODFUNC  BETWEEN '"+ cFuncaoDe     +"' AND '"+ cFuncaoAte  +"' "+cEOL
cQry+="   AND SRA.RA_CC       BETWEEN '"+ cCustoDe      +"' AND '"+ cCustoAte   +"' "+cEOL
cQry+="   AND SRA.RA_ADMISSA  BETWEEN '"+ DtoS(dDtadmDe)+"' AND '"+ DtoS(dDtadmAte)+"' "+cEOL 
cQry+="AND SRA.RA_SITFOLH IN "+cSitFol+" "+cEOL   
cQry+="AND SRA.RA_CATFUNC IN "+cCateg+" "+cEOL 
cQry+="GROUP BY ZB_FILIAL, ZB_REFEREN, ZB_MAT, ZB_NOME,ZB_FORNECE,ZB_LOJA, A2_NREDUZ, "+cEOL
cQry+=" ZB_LAYOUT, ZB_XCARTAO, ZB_TIPO, RA_CC, CTT_DESC01,  "+cEOL
cQry+=" RA_TNOTRAB, R6_DESC, ZB_DIASESC, ZB_DIATESC, ZB_DIASEXC,ZB_FALDESC, ZB_FALDEVM, ZB_FOLMEAT, "+cEOL
cQry+=" ZB_TOTDIAS, ZB_QPORDIA, ZB_VLRUNIT, ZB_COMPLEM, ZB_VLRTOT, ZB_DATA, ZB_HORA, ZB_USUARIO, ZB_DIASFOR, ZB_DIASAFA, ZB_AFASESC, ZB_DIASABO "+cEOL
cQry+="ORDER BY  ZB_FILIAL, ZB_REFEREN, ZB_MAT"

//MemoWrite("C:\temp\RGPER007.sql",cQry)

cQry := ChangeQuery(cQry)
if Select("TRB") > 0
	TRB->(DbCloseArea())
endif

TcQuery cQry New Alias "TRB"

TcSetField("TRB","ZB_DATA","D",8,0)
TcSetField("TRB","ZB_DIASESC","N",3,0)
TcSetField("TRB","ZB_DIATESC","N",3,0)
TcSetField("TRB","ZB_DIASEXC","N",3,0)
TcSetField("TRB","ZB_FALDESC","N",3,0)
TcSetField("TRB","ZB_FALDEVM","N",3,0)
TcSetField("TRB","ZB_FOLMEAT","N",3,0)
TcSetField("TRB","ZB_TOTDIAS","N",3,0)
TcSetField("TRB","ZB_DIASAFA","N",3,0)
TcSetField("TRB","ZB_AFASESC","N",3,0)
TcSetField("TRB","ZB_DIASABO","N",3,0)
TcSetField("TRB","ZB_QPORDIA","N",2,0)
TcSetField("TRB","ZB_VLRUNIT","N",17,2)
TcSetField("TRB","ZB_COMPLEM","N",17,2)
TcSetField("TRB","ZB_VLRTOT","N",17,2)

dbSelectArea("TRB")
TRB->(dbGoTop())

SPCPR07Excel()

TRB->(DbCloseArea())
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ ValPerg()  ³ Autor ³ Diego Bueno               ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria perguntas no SX1	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValPerg()
_sAlias	:=	Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg 	:=	PADR(cPerg,10)

putSx1(     cPerg,"01","Fornecedor          ?","."   ,"."       ,"mv_CH1","C",06,0,0,"G","","SA2A"/**campo para consulta padrï¿½o*/,"","","MV_PAR01","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"02","Loja fornecedor     ?","."   ,"."       ,"mv_CH2","C",02,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"03","Layout              ?","."   ,"."       ,"mv_CH3","C",20,0,0,"G","","SZ7","","","MV_PAR03","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"04","Referencia(MMAAAA)?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"05","Filial De?"		,"."     ,"."       ,"mv_CH5","C",02,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"06","Filial Ate?"	,"."     ,"."       ,"mv_CH6","C",02,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"07","Matricula De?"	,"."     ,"."       ,"mv_CH7","C",06,0,0,"G","","SRA","","","MV_PAR07","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"08","Matricula Ate?"	,"."     ,"."       ,"mv_CH8","C",06,0,0,"G","","SRA","","","MV_PAR08","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"09","Funcao De?"		,"."     ,"."       ,"mv_CH9","C",04,0,0,"G","","SRJ","","","MV_PAR09","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"10","Funcao Ate?"	,"."     ,"."       ,"mv_CHA","C",04,0,0,"G","","SRJ","","","MV_PAR10","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"11","C.Custo de?"	,"."     ,"."       ,"mv_CHB","C",10,0,0,"G","","CTT","","","MV_PAR11","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"12","C.Custo ate?"	,"."     ,"."       ,"mv_CHC","C",10,0,0,"G","","CTT","","","MV_PAR12","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"13","Admissao de?"	,"."     ,"."       ,"mv_CHD","D",08,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"14","Admissao ate?"	,"."     ,"."       ,"mv_CHE","D",08,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"15","Situacao Folha?","."     ,"."       ,"mv_CHF","C",10,0,0,"G","fSituacao()"/*campo para validacao na pergunta*/,"","","","MV_PAR15","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"16","Categoria?      ","."     ,"."      ,"mv_CHG","C",10,0,0,"G","fCategoria()"/*campo para validacao na pergunta*/,"","","","MV_PAR16","","","","","","","","","","","","","","","","")
putSx1(     cPerg,"17","Salvar Em     ?","."     ,"."       ,"mv_CHI","C",50,0,0,"G","","GW_DIR","","","MV_PAR17","","","","","","","","","","","","","","","","")

dbSelectArea(_sAlias)

Return(0)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  SPCPR07Excel   ºAutor ³Diego Bueno      º Data ³  20/03/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera a impressão em planilha eletronica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SPCPR07Excel()
Local oFWMSExcel := FWMSExcel():New()
Local oMsExcel
Local aCells
Local cType
Local cColumn
Local cFile := ''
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

Local cWorkSheet := "Conferencia Beneficio"
Local cTable     := "Conferencia Beneficio em "+DtoC(Date())+" as "+Time()
Local lTotalize  := .F.
Local lPicture   := .F.
Local nValorTotalDoPedido := 0

dbSelectArea("TRB")
TRB->(dbGoTop())

ProcRegua(TRB->(Reccount()) )
  
_aHeadXls := {"Filial","Referencia","Matricula","Nome",'Centro de Custo','Desc. Centro de Custo','Fornecedor','Loja',"Nome Fornecedor","Layout",;
 "Numero do Cartão", "Tipo", "Turno", "Desc. Turno", "Dias da Escala Prevista","Dias de Trabalho Previsto na Escala","Dias Afastado na Escala","Dias de Afastamento no mês","Dias Excecao Nao Trabalhado","Dias de Faltas Descontados",;
 "Dias de Ausencias Abonadas no Periodo Anterior" ,"Dias de Faltas Devolvidos",;
 "Dias Trabalhados em Folga","Total de Dias","Quantidade Por Dia","Valor Unitario","Valor de Complemento","Valor Total"," % do Valor Total","Data Calculo",;
 "Hora do Calculo","Usuario"}

// Obtem o total para calcular %
While !TRB->(Eof())
	
	IncProc("Totalizando... ")
	
	nValorTotalDoPedido += TRB->ZB_VLRTOT
	
	TRB->(DbSkip())
	
End

TRB->(DbGoTop())
While !TRB->(Eof())
	
	IncProc("Processando a matricula: "+TRB->ZB_MAT)
	
	aAdd(_aColsXls,{TRB->ZB_FILIAL, TRB->ZB_REFEREN, TRB->ZB_MAT, TRB->ZB_NOME, TRB->RA_CC, TRB->CTT_DESC01, TRB->ZB_FORNECE, TRB->ZB_LOJA, TRB->A2_NREDUZ, ;
					TRB->ZB_LAYOUT, TRB->ZB_XCARTAO, TRB->ZB_TIPO,  TRB->RA_TNOTRAB, TRB->R6_DESC, TRB->ZB_DIASESC, TRB->ZB_DIATESC, TRB->ZB_AFASESC ,TRB->ZB_DIASAFA, TRB->ZB_DIASEXC,TRB->ZB_FALDESC, ;
					TRB->ZB_DIASABO, TRB->ZB_FALDEVM, ;
					TRB->ZB_FOLMEAT, TRB->ZB_TOTDIAS, TRB->ZB_QPORDIA, TRB->ZB_VLRUNIT, TRB->ZB_COMPLEM, TRB->ZB_VLRTOT, (TRB->ZB_VLRTOT / nValorTotalDoPedido * 100 ), TRB->ZB_DATA, TRB->ZB_HORA, ;
					TRB->ZB_USUARIO})
	
	TRB->(DbSkip())
	
End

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
	
else
	MsgInfo("Não há dados para serem impressos!","VERIFIQUE OS PARAMETROS")
endif

Return