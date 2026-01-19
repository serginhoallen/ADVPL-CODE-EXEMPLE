#include 'protheus.ch'
#include 'parmtype.ch'
#include "rwmake.ch" 
#DEFINE  ENTER CHR(13)+CHR(10) 

User Function DWPFAT02()

	Private _dwrec	:= GetMV("DW_CANREC") // Recebido
	Private _dwsc	:= GetMV("DW_CANSC")  // Sem Canhoto
	Private _dwtro	:= GetMV("DW_CANTRO") // Troca NF
	Private _dwrei	:= GetMV("DW_CANREI") // Reimpresso
	Private _dwdev	:= GetMV("DW_CANDEV") // Devolucao
	Private _dwobs	:= GetMV("DW_CANOBS") // Observacao
	Private _dwrcbto:= GetMV("DW_CANRECE") // Data Recebimento
	Private _dwrema := GetMV("DW_CANREMA") // Reenvio Mercadoria - 20180320
	Private cPerg	:= Padr("DWPFAT02",Len(SX1->X1_GRUPO))
	Private bLinOk	:= {|| _LinhaOk()}
	Private bValCanh:= {|| ValidCampo("F2_CANHOTO")} //20181205
	Private bValObs := {|| ValidCampo("F2_OBSCANH")} //20181205
	Private oLista
	Private _cUser	:= UPPER(ALLTRIM(Substr(cUsername,1,15))) //20181205

	//Declarando os objetos de cores para usar na coluna de status do grid
	Private oVerde  	:= LoadBitmap( GetResources(), "BR_VERDE")
	Private oCancel 	:= LoadBitmap( GetResources(), "BR_CANCEL")
	Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO")
	Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO")
	Private oCinza		:= LoadBitmap( GetResources(), "BR_CINZA")
	Private oLaranja	:= LoadBitmap( GetResources(), "BR_LARANJA")
	Private oVioleta	:= LoadBitmap( GetResources(), "BR_VIOLETA")
	Private oMarron		:= LoadBitmap( GetResources(), "BR_MARRON_OCEAN") //20180319
	Private oPink		:= LoadBitmap( GetResources(), "BR_PINK") //20180320
	Private oAzulClaro	:= LoadBitmap( GetResources(), "BR_AZUL_CLARO") //20180409

	Private _aColsAnt  := {}

	ChkFile("ZZZ")
	nOpcx := 1

	_ValidPerg ()
	//If Pergunte(cPerg,.T.)  20171204              
	Pergunte(cPerg,.F.)

	DEFINE MSDIALOG oDlg1 TITLE "Canhotos" FROM 371,334 TO 503,1032 PIXEL 

	//Botões
	@ 010,015 Say "Programa com o objetivo de selecionar as Notas Fiscais para adicionar canhoto as mesmas" Size 298,028 COLOR CLR_BLACK PIXEL OF oDlg1
	oBtConf := TButton():New( 045,204,"Parâmetros",oDlg1,{|| Pergunte(cPerg,.T.) 	},037,012,,,,.T.,,'',,,,.F. )
	oBtConf := TButton():New( 045,250,"Confirmar",oDlg1,{|| _MontaGrid() },037,012,,,,.T.,,'',,,,.F. )
	oBtCanc := TButton():New( 045,294,"Cancelar" ,oDlg1,{|| oDlg1:End()	},037,012,,,,.T.,,'',,,,.F. )

	ACTIVATE MSDIALOG oDlg1 CENTERED

	//Endif 20171204
Return

Static Function _MontaGrid()

	Local nCols		:= 0
	//Local aHead		:= {}         //Variavel que montará o aHeader do grid
	Local aCol		:= {}
	Local aAlter	:= {} 
	Local aCampos	:= {"TIPO", "F2_DOC", "F2_SERIE", "F2_CLIENTE", "F2_NOMECLI", "F2_EMISSAO", "F2_CANHOTO", "F2_OBSCANH", "F2_DTRCBTO", "E4_DESCRI", "F2_VEND1", "F2_NOMECLI"} // Campos que serão exibidos na tela
	Local aNomes	:= {"Tipo", "Documento", "Série", "Cód. Cli/For", "Nome Cli/For", "Data", "Canhoto", "Observacao", "Recebimento", "Cond. Pagto", "Rota", "Motorista"} 
	Local nOpc		:= /*GD_INSERT+GD_DELETE+*/GD_UPDATE
	Local cAliasTMP	:= GetNextAlias()
	Local aBotoes	:= {} // Para as legendas do MsNewGetDados
	Local lOk		:= .F.
	Private aHead	:= {} //20181205  

	If mv_par05 == 1
		cQuery := "SELECT DISTINCT 'ENTRADA' TIPO, F1_DOC DOCUMENTO, F1_SERIE SERIE, F1_FORNECE 'COD_CLI_FOR', A2_NOME 'NOME_CLI_FOR' , F1_DTDIGIT 'DATA', " + ENTER
		cQuery += "F1_CANHOTO 'CANHOTO', F1_OBSCANH 'OBSERVACAO', F1_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', '' 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF1010 SF1 INNER JOIN SA2010 SA2 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF1")+" SF1 INNER JOIN "+RetSqlName("SA2")+" SA2 " + ENTER//20210202 - Marchi
		cQuery += "ON SF1.F1_FORNECE = SA2.A2_COD " + ENTER
		//cQuery += "INNER JOIN SF3010 SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER   //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SF3")+" SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER //20210202 - Marchi
		cQuery += "AND SF1.F1_FORNECE = SF3.F3_CLIEFOR " + ENTER
		cQuery += "AND SF1.F1_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF1.F1_DTDIGIT = SF3.F3_ENTRADA " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF1.F1_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF1.F1_COND " + ENTER //20210202 - Marchi
		cQuery += "WHERE SF1.D_E_L_E_T_ = '' AND SA2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F1_FORNECE = A2_COD " + ENTER
		cQuery += "AND F1_FORMUL = 'S' " + ENTER
		cQuery += "AND F1_TIPO IN ('N', 'B', 'I') " + ENTER
		If !Empty(mv_par01)
			cQuery += "AND F1_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F1_DTDIGIT BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F1_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F1_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";")  + " " + ENTER
		EndIf
		If !Empty(mv_par10) //20180320
			cQuery += "AND F1_FORNECE BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' " + ENTER
		EndIf	
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf		
		cQuery += "UNION ALL " + ENTER
		cQuery += "SELECT DISTINCT 'DEV. SAIDA' TIPO, F1_DOC DOCUMENTO, F1_SERIE SERIE, F1_FORNECE 'COD_CLI_FOR', A1_NOME 'NOME_CLI_FOR' , F1_DTDIGIT 'DATA', " + ENTER
		cQuery += "F1_CANHOTO 'CANHOTO', F1_OBSCANH 'OBSERVACAO', F1_DTRCBTO 'RECEBIMENTO', '' 'COND', '' 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF1010 SF1 INNER JOIN SA1010 SA1 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF1")+" SF1 INNER JOIN "+RetSqlName("SA1")+" SA1 " + ENTER //20210202 - Marchi
		cQuery += "ON SF1.F1_FORNECE = SA1.A1_COD " + ENTER 
		//cQuery += "INNER JOIN SF3010 SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER  //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SF3")+" SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER //20210202 - Marchi
		cQuery += "AND SF1.F1_FORNECE = SF3.F3_CLIEFOR " + ENTER
		cQuery += "AND SF1.F1_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF1.F1_DTDIGIT = SF3.F3_ENTRADA " + ENTER
		cQuery += "WHERE SF1.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F1_FORNECE = A1_COD " + ENTER
		cQuery += "AND F1_FORMUL = 'S' " + ENTER
		cQuery += "AND F1_TIPO = 'D' " + ENTER	
		If !Empty(mv_par01)
			cQuery += "AND F1_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F1_DTDIGIT BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F1_CANHOTO = '' " + ENTER
		EndIf				
		If !Empty(mv_par07) //20180320
			cQuery += "AND F1_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf		
		If !Empty(mv_par10) //20180320
			cQuery += "AND F1_FORNECE BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' " + ENTER
		EndIf				
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf				
		cQuery += "ORDER BY TIPO, DOCUMENTO "
	ElseIf mv_par05 == 2
		cQuery := "SELECT DISTINCT 'SAÍDA' TIPO, F2_DOC 'DOCUMENTO', F2_SERIE 'SERIE', F2_CLIENTE 'COD_CLI_FOR', F2_NOMECLI 'NOME_CLI_FOR', F2_EMISSAO 'DATA', " + ENTER
		cQuery += "F2_CANHOTO 'CANHOTO', F2_OBSCANH 'OBSERVACAO', F2_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', F2_VEND1 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF2010 SF2 INNER JOIN SF3010 SF3 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF2")+" SF2 INNER JOIN "+RetSqlName("SF3")+" SF3 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_EMISSAO = SF3.F3_EMISSAO " + ENTER
		cQuery += "AND SF2.F2_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF2.F2_SERIE = SF3.F3_SERIE " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20210202 - Marchi
		cQuery += "WHERE SF2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F2_TIPO IN ('N', 'B', 'I') " + ENTER				
		If !Empty(mv_par01)
			cQuery += "AND F2_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER
		EndIf
		If mv_par06 == 1
			cQuery += "AND F2_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F2_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf
		If !Empty(mv_par08) //20180320
			cQuery += "AND F2_CLIENTE BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' " + ENTER
		EndIf			
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf			
		cQuery += "UNION ALL " + ENTER
		cQuery += "SELECT DISTINCT 'DEV. ENTRADA' TIPO, F2_DOC 'DOCUMENTO', F2_SERIE 'SERIE', F2_CLIENTE 'COD_CLI_FOR', A2_NOME 'NOME_CLI_FOR', F2_EMISSAO 'DATA', " + ENTER
		cQuery += "F2_CANHOTO 'CANHOTO', F2_OBSCANH 'OBSERVACAO', F2_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', F2_VEND1 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF2010 SF2  INNER JOIN SA2010 SA2 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF2")+" SF2  INNER JOIN "+RetSqlName("SA2")+" SA2 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_CLIENTE = SA2.A2_COD " + ENTER
		//cQuery += "INNER JOIN SF3010 SF3 " + ENTER //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SF3")+" SF3 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_EMISSAO = SF3.F3_EMISSAO " + ENTER
		cQuery += "AND SF2.F2_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF2.F2_SERIE = SF3.F3_SERIE " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "WHERE SF2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F2_TIPO = 'D' "+ ENTER				
		If !Empty(mv_par01)
			cQuery += "AND F2_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F2_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F2_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf				
		If !Empty(mv_par08) //20180320
			cQuery += "AND F2_CLIENTE BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' " + ENTER
		EndIf				
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf					
		cQuery += "ORDER BY TIPO, DOCUMENTO " + ENTER	
	Else
		cQuery := "SELECT DISTINCT 'SAÍDA' TIPO, F2_DOC 'DOCUMENTO', F2_SERIE 'SERIE', F2_CLIENTE 'COD_CLI_FOR', F2_NOMECLI 'NOME_CLI_FOR', F2_EMISSAO 'DATA', " + ENTER
		cQuery += "F2_CANHOTO 'CANHOTO', F2_OBSCANH 'OBSERVACAO', F2_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', F2_VEND1 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF2010 SF2 INNER JOIN SF3010 SF3 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF2")+" SF2 INNER JOIN "+RetSqlName("SF3")+" SF3 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_EMISSAO = SF3.F3_EMISSAO " + ENTER
		cQuery += "AND SF2.F2_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF2.F2_SERIE = SF3.F3_SERIE " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "WHERE SF2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F2_TIPO IN ('N', 'B', 'I') " + ENTER				
		If !Empty(mv_par01)
			cQuery += "AND F2_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER
		EndIf
		If mv_par06 == 1
			cQuery += "AND F2_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F2_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf				
		If !Empty(mv_par08) //20180320
			cQuery += "AND F2_CLIENTE BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' " + ENTER
		EndIf				
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf					
		cQuery += "UNION ALL " + ENTER
		cQuery += "SELECT DISTINCT 'DEV. ENTRADA' TIPO, F2_DOC 'DOCUMENTO', F2_SERIE 'SERIE', F2_CLIENTE 'COD_CLI_FOR', A2_NOME 'NOME_CLI_FOR', F2_EMISSAO 'DATA', " + ENTER
		cQuery += "F2_CANHOTO 'CANHOTO', F2_OBSCANH 'OBSERVACAO', F2_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', F2_VEND1 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF2010 SF2  INNER JOIN SA2010 SA2 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF2")+" SF2  INNER JOIN "+RetSqlName("SA2")+" SA2 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_CLIENTE = SA2.A2_COD " + ENTER
		//cQuery += "INNER JOIN SF3010 SF3 " + ENTER //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SF3")+" SF3 " + ENTER //20210202 - Marchi
		cQuery += "ON SF2.F2_EMISSAO = SF3.F3_EMISSAO " + ENTER
		cQuery += "AND SF2.F2_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF2.F2_SERIE = SF3.F3_SERIE " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF2.F2_COND " + ENTER //20210202 - Marchi
		cQuery += "WHERE SF2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F2_TIPO = 'D' "+ ENTER				
		If !Empty(mv_par01)
			cQuery += "AND F2_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F2_CANHOTO = '' " + ENTER
		EndIf	
		If !Empty(mv_par07) //20180320
			cQuery += "AND F2_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf				
		If !Empty(mv_par08) //20180320
			cQuery += "AND F2_CLIENTE BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "' " + ENTER
		EndIf				
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf						
		cQuery += "UNION ALL " + ENTER
		cQuery += "SELECT DISTINCT 'ENTRADA' TIPO, F1_DOC DOCUMENTO, F1_SERIE SERIE, F1_FORNECE 'COD_CLI_FOR', A2_NOME 'NOME_CLI_FOR' , F1_DTDIGIT 'DATA', " + ENTER
		cQuery += "F1_CANHOTO 'CANHOTO', F1_OBSCANH 'OBSERVACAO', F1_DTRCBTO 'RECEBIMENTO', E4_DESCRI 'COND', '' 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF1010 SF1 INNER JOIN SA2010 SA2 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF1")+" SF1 INNER JOIN "+RetSqlName("SA2")+" SA2 " + ENTER //20210202 - Marchi
		cQuery += "ON SF1.F1_FORNECE = SA2.A2_COD " + ENTER
		//cQuery += "INNER JOIN SF3010 SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER  //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SF3")+" SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER  //20210202 - Marchi
		cQuery += "AND SF1.F1_FORNECE = SF3.F3_CLIEFOR " + ENTER
		cQuery += "AND SF1.F1_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF1.F1_DTDIGIT = SF3.F3_ENTRADA " + ENTER
		//cQuery += "INNER JOIN SE4010 SE4 ON SE4.E4_CODIGO = SF1.F1_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqlName("SE4")+" SE4 ON SE4.E4_CODIGO = SF1.F1_COND " + ENTER //20180319 //20210202 - Marchi
		cQuery += "WHERE SF1.D_E_L_E_T_ = '' AND SA2.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' AND SE4.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F1_FORNECE = A2_COD " + ENTER
		cQuery += "AND F1_FORMUL = 'S' " + ENTER
		cQuery += "AND F1_TIPO IN ('N', 'B', 'I') " + ENTER
		If !Empty(mv_par01)
			cQuery += "AND F1_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F1_DTDIGIT BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F1_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F1_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf				
		If !Empty(mv_par10) //20180320
			cQuery += "AND F1_FORNECE BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' " + ENTER
		EndIf
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf								
		cQuery += "UNION ALL " + ENTER
		cQuery += "SELECT DISTINCT 'DEV. SAIDA' TIPO, F1_DOC DOCUMENTO, F1_SERIE SERIE, F1_FORNECE 'COD_CLI_FOR', A1_NOME 'NOME_CLI_FOR' , F1_DTDIGIT 'DATA', " + ENTER
		cQuery += "F1_CANHOTO 'CANHOTO', F1_OBSCANH 'OBSERVACAO', F1_DTRCBTO 'RECEBIMENTO', '' 'COND', '' 'ROTA', '' MOTORISTA, F3_OBSERV " + ENTER
		//cQuery += "FROM SF1010 SF1 INNER JOIN SA1010 SA1 " + ENTER //20210202 - Marchi
		cQuery += "FROM "+RetSqlName("SF1")+" SF1 INNER JOIN "+RetSqlName("SA1")+" SA1 " + ENTER //20210202 - Marchi
		cQuery += "ON SF1.F1_FORNECE = SA1.A1_COD " + ENTER
		//cQuery += "INNER JOIN SF3010 SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER  //20210202 - Marchi
		cQuery += "INNER JOIN "+RetSqLName("SF3")+" SF3 ON SF1.F1_SERIE = SF3.F3_SERIE " + ENTER  //20210202 - Marchi
		cQuery += "AND SF1.F1_FORNECE = SF3.F3_CLIEFOR " + ENTER
		cQuery += "AND SF1.F1_DOC = SF3.F3_NFISCAL " + ENTER
		cQuery += "AND SF1.F1_DTDIGIT = SF3.F3_ENTRADA " + ENTER
		cQuery += "WHERE SF1.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' AND SF3.D_E_L_E_T_ = '' " + ENTER
		cQuery += "AND F1_FORNECE = A1_COD " + ENTER
		cQuery += "AND F1_FORMUL = 'S' " + ENTER
		cQuery += "AND F1_TIPO = 'D' " + ENTER	
		If !Empty(mv_par01)
			cQuery += "AND F1_DOC BETWEEN '" + (mv_par01) + "' AND '" + (mv_par02) + "' " + ENTER
		EndIf
		If !Empty(mv_par03)
			cQuery += "AND F1_DTDIGIT BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER 
		EndIf
		If mv_par06 == 1
			cQuery += "AND F1_CANHOTO = '' " + ENTER
		EndIf
		If !Empty(mv_par07) //20180320
			cQuery += "AND F1_CANHOTO IN " + FormatIN(AllTrim(mv_par07),";") + " " + ENTER
		EndIf				
		If !Empty(mv_par10) //20180320
			cQuery += "AND F1_FORNECE BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' " + ENTER
		EndIf				
		If !Empty(mv_par12) //20180320
			cQuery += "AND E4_CODIGO = " + mv_par12 + " " + ENTER
		EndIf								
		cQuery += "ORDER BY TIPO, DOCUMENTO " 
	EndIf

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)

	AADD(aHead,{ "","IMAGEM","@BMP",3,0,".F.","","C","","V","",""})

	//Carrega a estrutura do aHeader
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aCampos)
		If SX3->(DbSeek(aCampos[nX]))
			AADD(aHead,{aNomes[nX],;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			Iif(aCampos[nX]=="F2_CANHOTO","Eval(bValCanh)",Iif(aCampos[nX]=="F2_OBSCANH","Eval(bValObs)",SX3->X3_VALID))	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT	,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
		ElseIf aCampos[nx] == "TIPO"
			AADD(aHead,{ aCampos[nx],"TIPO","",22,0,"","","","","","",""})
		EndIf
	Next 

	//Carregar dos dados

	//"LEGENDA", "TIPO", "DOCUMENTO", "SERIE", "COD CLI/FOR", "NOME CLI/FOR", "DATA", "CANHOTO", "OBSERVACAO", "RECEBIMENTO", "COND. PAGTO", "ROTA", "MOTORISTA"
	Do While !(cAliasTMP)->(Eof())
		_cCod		:= ""
		_cCodMot	:= ""
		_cMotori	:= "" 
		_cDocPed	:= "" //20180319
		cConserv	:= "" //20180319
		_cTES		:= "" //20180409
		_cRemessa	:= "" //20180409

		//20180319 - Verifica se a NF é referente a comodato para diferenciar na legenda
		If 'SAÍDA' $ (cAliasTMP)->TIPO
			_cDocPed := Fbuscacpo("SD2",3,xFilial("SD2")+(cAliasTMP)->DOCUMENTO+(cAliasTMP)->SERIE, "D2_PEDIDO")
			_cTES	 := Fbuscacpo("SD2",3,xFilial("SD2")+(cAliasTMP)->DOCUMENTO+(cAliasTMP)->SERIE, "D2_TES") //20180409 - Verifica se a nota é de remessa para assistência
		ElseIf 'ENTRADA' $ (cAliasTMP)->TIPO
			_cDocPed := Fbuscacpo("SD1",1,xFilial("SD1")+(cAliasTMP)->DOCUMENTO+(cAliasTMP)->SERIE, "D1_PEDIDO")
			_cTES	 := Fbuscacpo("SD1",1,xFilial("SD1")+(cAliasTMP)->DOCUMENTO+(cAliasTMP)->SERIE, "D1_TES") //20180409 - Verifica se a nota é de remessa para assistência
		EndIf	
		cConserv	 := Fbuscacpo("SC5",,xFilial("SC5")+_cDocPed, "C5_CONSERV")
		_cRemessa	 := Fbuscacpo("SF4",,xFilial("SF4")+_cTES, "F4_TEXTO")

		//20180409 - Verifica se a nota é de remessa para assistência

		_cCod	:= Posicione("DAI",3,xFilial("DAI")+(cAliasTMP)->DOCUMENTO+(cAliasTMP)->SERIE,"DAI_COD")
		_cCodMot:= Posicione("DAK",1,xFilial("DAK")+_cCod,"DAK_MOTORI")
		_cMotori:= Posicione("DA4",1,xFilial("DA4")+_cCodMot,"DA4_NOME")
		//If ((!Empty(mv_par07) .AND. !Empty(_cCodMot) .AND. _cCodMot $ mv_par07) .OR. Empty(mv_par07))
		If AllTrim((cAliasTMP)->F3_OBSERV) == "NF DENEGADA"
			AADD (aCol, {oCancel,;
			AllTrim((cAliasTMP)->TIPO),;
			AllTrim((cAliasTMP)->DOCUMENTO)	,;
			AllTrim((cAliasTMP)->SERIE),;
			AllTrim((cAliasTMP)->COD_CLI_FOR),;
			AllTrim((cAliasTMP)->NOME_CLI_FOR),;
			StoD((cAliasTMP)->DATA)	,;
			(cAliasTMP)->CANHOTO,;
			"NF DENEGADA",;
			StoD((cAliasTMP)->RECEBIMENTO),;
			(cAliasTMP)->COND,; //20180319
			(cAliasTMP)->ROTA,;
			_cMotori,;
			.T.})
			//DbSelectArea(cAliasTMP)
			//DbSkip()			
		Else
			If !Empty(cConserv) .AND. Empty((cAliasTMP)->CANHOTO)
				oLegenda := oMarron
			ElseIf ("REM" $ _cRemessa .AND. AllTrim((cAliasTMP)->TIPO) == "SAÍDA") .AND. Empty((cAliasTMP)->CANHOTO)
				oLegenda := oAzulClaro
			Else
				Do Case
					Case Empty((cAliasTMP)->CANHOTO)
					oLegenda := oCinza
					Case (cAliasTMP)->CANHOTO == "1"
					oLegenda := oVerde
					Case (cAliasTMP)->CANHOTO == "2"
					oLegenda := oVermelho
					Case (cAliasTMP)->CANHOTO == "3"
					oLegenda := oLaranja
					Case (cAliasTMP)->CANHOTO == "4"
					oLegenda := oVioleta	
					Case (cAliasTMP)->CANHOTO == "5"
					oLegenda := oAmarelo	
					Case (cAliasTMP)->CANHOTO == "6"
					oLegenda := oPink						
				EndCase
			EndIf				
			AADD (aCol, {oLegenda,; 
			AllTrim((cAliasTMP)->TIPO),;
			AllTrim((cAliasTMP)->DOCUMENTO)	,;
			AllTrim((cAliasTMP)->SERIE),;
			AllTrim((cAliasTMP)->COD_CLI_FOR),;
			AllTrim((cAliasTMP)->NOME_CLI_FOR),;
			StoD((cAliasTMP)->DATA)	,;
			(cAliasTMP)->CANHOTO,;
			(cAliasTMP)->OBSERVACAO,;
			StoD((cAliasTMP)->RECEBIMENTO),;
			(cAliasTMP)->COND,; //20180319
			(cAliasTMP)->ROTA,;
			_cMotori,;
			.F.})
			//DbSelectArea(cAliasTMP)
			//DbSkip()
		EndIf
		//EndIf
		DbSelectArea(cAliasTMP)
		DbSkip()
	EndDo
	(cAliasTMP)->(DbCloseArea())
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )
	aAlter	:= {"F2_CANHOTO", "F2_OBSCANH", "F2_DTRCBTO"}

	_aColsAnt  := aClone(aCol)
	DEFINE MSDIALOG oDlg TITLE "Canhotos" From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	//Monta o browser
	oLista := MsNewGetDados():New(/*aPosObj[1,1]*/010,aPosObj[1,2],aPosObj[1,3]-20,aPosObj[1,4], nOpc, bLinOk, "AllwaysTrue", "AllwaysTrue", aAlter, , 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHead, aCol)

	//Botões
	oBtConf := TButton():New( aPosObj[1,3]-15, aPosObj[1,4]-220,"Altera Lote",oDlg,{|| _AltLote() },037,012,,,,.T.,,'',,,,.F. )
	oBtConf := TButton():New( aPosObj[1,3]-15, aPosObj[1,4]-175,"Pesquisa" ,oDlg,{|| Pesquisa() },037,012,,,,.T.,,'',,,,.F. )
	oBtConf := TButton():New( aPosObj[1,3]-15, aPosObj[1,4]-130,"Legenda" ,oDlg,{|| Legenda() },037,012,,,,.T.,,'',,,,.F. )
	oBtConf := TButton():New( aPosObj[1,3]-15, aPosObj[1,4]-85,"Confirmar",oDlg,{|| lOk := .T., oDlg:End()},037,012,,,,.T.,,'',,,,.F. )
	oBtCanc := TButton():New( aPosObj[1,3]-15, aPosObj[1,4]-40,"Cancelar" ,oDlg,{|| lOk := .F., oDlg:End()},037,012,,,,.T.,,'',,,,.F. )

	//Legenda
	aadd(aBotoes,{"NG_ICO_LEGENDA", {||Legenda()},"Legenda","Legenda"})

	//Ao abrir a janela o cursor está posicionado no meu objeto
	oLista:oBrowse:SetFocus()

	aHeader := aClone(oLista:aHeader)

	ACTIVATE MSDIALOG oDlg CENTERED

	aCols	:= aClone(oLista:aCols)
	aColsAlt:= {} //Array que receberá as informações dos itens que forem alterados
	aProdAnt:= {} //Array que contém as informações originais dos itens, para efeito de comparação antes de gravar no log.

	If lOk
		For i := 1 To Len(aCols)
			If (aCols[i,8] $ "1/2/3/4/5" .OR. Empty(aCols[i,8]) .OR. !Empty(aCols[i,9]) .OR. !Empty(aCols[i,10])) .AND. aCols[i,9] <> "NF DENEGADA"
				If aCols[i,2] == "SAÍDA" .OR. aCols[i,2] == "DEV. ENTRADA"
					DbSelectArea("SF2")
					DbSetOrder(1)
					If DbSeek(xFilial("SF2")+aCols[i,3]+aCols[i,4])
						RecLock("SF2",.F.)
						SF2->F2_CANHOTO	:= aCols[i,8]
						SF2->F2_OBSCANH := aCols[i,9]
						SF2->F2_DTRCBTO := aCols[i,10]
						MsUnlock("SF2")
					EndIf
				ElseIf aCols[i,2] == "ENTRADA" .OR. aCols[i,2] == "DEV. SAIDA"
					DbSelectArea("SF1")
					DbSetOrder(1)
					If DbSeek(xFilial("SF1")+aCols[i,3]+aCols[i,4])
						RecLock("SF1",.F.)
						SF1->F1_CANHOTO	:= aCols[i,8]
						SF1->F1_OBSCANH := aCols[i,9]
						SF1->F1_DTRCBTO := aCols[i,10]
						MsUnlock("SF1")
					EndIf
				EndIf
				AADD(aColsAlt,{ aCols[i,1], aCols[i,2], aCols[i,3], aCols[i,4], aCols[i,5], aCols[i,6], aCols[i,7], aCols[i,8], aCols[i,9], aCols[i,10]}) 
				AADD(aProdAnt,{ aCol[i,1], aCol[i,2], aCol[i,3], aCol[i,4], aCol[i,5], aCol[i,6], aCol[i,7], aCol[i,8], aCol[i,9], aCol[i,10]}) 
			EndIf
		Next i
		_GravaLog(aColsAlt,aProdAnt)
	EndIf		

Return

Static Function _LinhaOk()
	//Função criada para atualizar a cor da legenda	na troca de linha.
	Local _ret	:= .F.
	Local _li	:= oLista:oBrowse:nAt
	Local _lAlter := .F.

	If oLista:aCols[_li,8] <> _aColsAnt[_li,8] 
		_lAlter := .T.
	Endif

	if _lAlter
		Do Case
			Case (oLista:aCols[_li,9]) == "NF DENEGADA"
			(oLista:aCols[_li,1]) := oCancel
			_ret := .T.
			Case Empty(oLista:aCols[_li,8]) //20190228 - Somente admin pode voltar o status para "Branco"
			If _cUser == "ADMINISTRADOR"
				(oLista:aCols[_li,1]) := oCinza	
				_ret := .T.				
			EndIf	
			Case (oLista:aCols[_li,8]) == "1"
			If _cUser $ _dwrec // Recebido
				(oLista:aCols[_li,1]) := oVerde
				_ret := .T.
			EndIf
			Case (oLista:aCols[_li,8]) == "2"
			If _cUser $ _dwsc // Sem Canhoto
				(oLista:aCols[_li,1]) := oVermelho
				_ret := .T.
			EndIf
			Case (oLista:aCols[_li,8]) == "3"
			If _cUser $ _dwtro // Troca NF
				(oLista:aCols[_li,1]) := oLaranja
				_ret := .T.
			EndIf
			Case (oLista:aCols[_li,8]) == "4"
			If _cUser $ _dwrei // Reimpresso
				(oLista:aCols[_li,1]) := oVioleta	
				_ret := .T.
			EndIf	
			Case (oLista:aCols[_li,8]) == "5"
			If _cUser $ _dwdev // Devolucao
				(oLista:aCols[_li,1]) := oAmarelo	
				_ret := .T.					
			EndIf
			Case (oLista:aCols[_li,8]) == "6" //20180320
			If _cUser $ _dwrema // Reenvio Mercadoria
				(oLista:aCols[_li,1]) := oPink	
				_ret := .T.					
			EndIf													
		EndCase
	Else
		_ret := .T.	
	Endif
	if !Empty(oLista:aCols[_li,9]) .and. _ret
		If _cUser $ _dwobs .or. oLista:aCols[_li,9] == _aColsAnt[_li,9] // Observacao
			_ret := .T.				
		EndIf	
	EndIf


	If !Empty(oLista:aCols[_li,10]) .and. _ret
		If _cUser $ _dwrcbto .or. oLista:aCols[_li,10] == _aColsAnt[_li,10] // Data Recebimento
			_ret := .T.				
		EndIf	
	EndIf

	If !_ret
		oLista:aCols[_li,8] := _aColsAnt[_li,8] 
		MsgAlert("Alteração não permitida, verificar permissões!")
	Endif

	oLista:oBrowse:Refresh()

Return _ret

Static Function ValidCampo(cCampo)
	Local lRet := .F. 
	Local i
	
	If cCampo == "F2_CANHOTO"
		i := oLista:nAt
		Do Case
			Case (oLista:aCols[i,9]) == "NF DENEGADA"
				(oLista:aCols[i,1]) := oCancel
				lRet := .T.
			Case Empty(M->F2_CANHOTO) //20190228 - Somente admin pode voltar o status para "Branco"
			If _cUser == "ADMINISTRADOR"
				(oLista:aCols[i,1]) := oCinza	
				lRet := .T.				
			EndIf
			Case M->F2_CANHOTO == "1"
			If _cUser $ _dwrec // RecebidoaadmFatu
				(oLista:aCols[i,1]) := oVerde
				lRet := .T.
			EndIf
			Case M->F2_CANHOTO == "2"
			If _cUser $ _dwsc // Sem Canhoto
				(oLista:aCols[i,1]) := oVermelho
				lRet := .T.
			EndIf
			Case M->F2_CANHOTO == "3"
			If _cUser $ _dwtro // Troca NF
				(oLista:aCols[i,1]) := oLaranja
				lRet := .T.
			EndIf
			Case M->F2_CANHOTO == "4"
			If _cUser $ _dwrei // Reimpresso
				(oLista:aCols[i,1]) := oVioleta	
				lRet := .T.
			EndIf	
			Case M->F2_CANHOTO == "5"
			If _cUser $ _dwdev // Devolucao
				(oLista:aCols[i,1]) := oAmarelo	
				lRet := .T.					
			EndIf
			Case M->F2_CANHOTO == "6" //20180320
			If _cUser $ _dwrema // Reenvio Mercadoria
				(oLista:aCols[i,1]) := oPink	
				lRet := .T.					
			EndIf				
		EndCase
	ElseIf cCampo == "F2_OBSCANH"
		i := oLista:nAt
		If _cUser $ _dwobs .or. oLista:aCols[i,9] == _aColsAnt[i,9] // Observacao
			lRet := .T.				
		EndIf		
	EndIf
	
	If !lRet
		MsgAlert("Alteração não permitida, verificar permissões!")
		oLista:aCols[i,8] := _aColsAnt[i,8] 
		oLista:aCols[i,8] := _aColsAnt[i,9] 
	EndIf

Return lRet

Static function Legenda()
	Private aLegenda := {}

	AADD(aLegenda,{"BR_CINZA" 		,"   Canhoto Não Informado " })
	AADD(aLegenda,{"BR_VERDE"    	,"   Canhoto Recebido " })
	AADD(aLegenda,{"BR_VERMELHO" 	,"   Sem Canhoto " })
	AADD(aLegenda,{"BR_LARANJA" 	,"   Troca NF " })
	AADD(aLegenda,{"BR_VIOLETA" 	,"   Reimpresso " })
	AADD(aLegenda,{"BR_AMARELO" 	,"   Devolução " })	
	AADD(aLegenda,{"BR_PINK"	 	,"   Reenvio Mercadoria " }) //20180320	
	AADD(aLegenda,{"BR_MARRON_OCEAN","   Remessa / Comodato " }) //20180319
	AADD(aLegenda,{"BR_AZUL_CLARO"	,"   Remessa p/ Assistência/Conserto" }) //20180409
	AADD(aLegenda,{"BR_CANCEL"    	,"   Nota Fiscal Denegada " })

	BrwLegenda("Legenda", "Legenda", aLegenda)
Return Nil

Static function Pesquisa()
	//Função chamada pelo botão "Pesquisar", será exibido o DIALOG para filtrar a NF em questão.

	Local cCampo	:= Space(09)

	@ 000,000 to 140,350 DIALOG oDlg2 Title "Pesquisa de Nota Fiscal"

	@ 030,005 SAY "Nota Fiscal: " SIZE 35,10
	@ 030,050 GET cCampo SIZE 120,10
	@ 055,120 BMPBUTTON TYPE 1 ACTION _Localiza(cCampo)
	@ 055,147 BMPBUTTON TYPE 2 ACTION Close(oDlg2)
	Activate Dialog oDlg2 Centered

Return Nil

Static function _Localiza(cCampo)
	//Função chamada pelo botão "Pesquisar", irá posicionar na tela a NF filtrada.
	oLista:oBrowse:nAt := aScan(oLista:aCols,{|x|x[3] == cCampo})
	if oLista:oBrowse:nAt == 0
		oLista:oBrowse:nAt := 1
	Endif 
	oDlg2:End()
Return Nil

Static function _AltLote()

	Local _cNfIni	:= Space(09)
	Local _cNfFim	:= Space(09)
	Local _aCombo	:= {}
	Local _cCombo	
	Local _dData	:= dDataBase
	Local _lRet		:= .F.
	Local _liMin	:= 0
	Local _liMax	:= 0

	//,,"3=Troca NF",,"5=Devolucao"
	If _cUser $ _dwrec // Recebido
		aadd(_aCombo,"1=Recebido")
	EndIf
	If _cUser $ _dwsc // Sem Canhoto
		aadd(_aCombo,"2=Sem Canhoto")
	EndIf
	If _cUser $ _dwtro // Troca NF
		aadd(_aCombo,"3=Troca NF")
	EndIf
	If _cUser $ _dwtro // Reimpresso
		aadd(_aCombo,"4=Reimpresso")
	EndIf	
	If _cUser $ _dwdev // Devolucao
		aadd(_aCombo,"5=Devolucao")					
	EndIf						
	If _cUser $ _dwrema // Reenvio Mercadoria - 20180320
		aadd(_aCombo,"6=Reenvio Mercadoria")					
	EndIf
	@ 000,000 to 140,350 DIALOG oDlg3 Title "Pesquisa de Nota Fiscal"

	@ 008,010 SAY "Nota Fiscal de: " SIZE 42,10
	@ 008,055 GET _cNfIni SIZE 120,10
	@ 018,010 SAY "Nota Fiscal de: " SIZE 42,10
	@ 018,055 GET _cNfFim SIZE 120,10
	@ 028,010 SAY "Status: " SIZE 42,10
	@ 028,055 ComboBox _cCombo Items _aCombo Size 70,10
	@ 038,010 SAY "Recebimento: " SIZE 42,10
	@ 038,055 GET _dData PICTURE "99/99/99" SIZE 40,7
	@ 055,120 BMPBUTTON TYPE 1 ACTION ( _lRet := .T., oDlg3:End() )
	@ 055,147 BMPBUTTON TYPE 2 ACTION Close(oDlg3)
	Activate Dialog oDlg3 Centered

	If _lRet 
		_liMin := aScan(oLista:aCols,{|x|x[3] == _cNfIni})
		_liMax := aScan(oLista:aCols,{|x|x[3] == _cNfFim})
		For _liMin := _liMin  to _liMax
			Do Case
				Case _cCombo == "1"
				(oLista:aCols[_liMin,1]) := oVerde
				(oLista:aCols[_liMin,8]) := "1"
				(oLista:aCols[_liMin,10]) := _dData
				Case _cCombo == "2"
				(oLista:aCols[_liMin,1]) := oVermelho
				(oLista:aCols[_liMin,8]) := "2"
				(oLista:aCols[_liMin,10]) := _dData
				Case _cCombo == "3"
				(oLista:aCols[_liMin,1]) := oLaranja
				(oLista:aCols[_liMin,8]) := "3"
				(oLista:aCols[_liMin,10]) := _dData
				Case _cCombo == "4"
				(oLista:aCols[_liMin,1]) := oVioleta	
				(oLista:aCols[_liMin,8]) := "4"
				(oLista:aCols[_liMin,10]) := _dData
				Case _cCombo == "5"
				(oLista:aCols[_liMin,1]) := oAmarelo	
				(oLista:aCols[_liMin,8]) := "5"
				(oLista:aCols[_liMin,10]) := _dData
				Case _cCombo == "6"
				(oLista:aCols[_liMin,1]) := oPink	
				(oLista:aCols[_liMin,8]) := "6"
				(oLista:aCols[_liMin,10]) := _dData				
			EndCase	
		Next _liMin
		oLista:oBrowse:Refresh()
	EndIf

Return Nil

Static Function _GravaLog(_aColsAlt,_aProdAnt)

	Local _sUserName:= ""
	Local _aCampos	:= {}
	Local cTpNf		:= ""
	Local cCanhoto	:= ""
	Local cObs		:= ""

	psworder (1)  // Ordena arquivo de senhas por ID do usuario
	PswSeek(__cUserID)  // Pesquisa usuario corrente
	_sUserName := PswRet(1) [1, 2]

	For i := 1 To Len(_aColsAlt)

		Do Case // VERIFICA O TIPO DA NF PARA GRAVAR NA TABELA DE LOGS
			Case _aColsAlt[i,2] == "SAÍDA"
			cTpNf := "1"
			Case _aColsAlt[i,2] == "ENTRADA"
			cTpNf := "2"
			Case _aColsAlt[i,2] == "DEV. SAIDA"
			cTpNf := "3"
			Case _aColsAlt[i,2] == "DEV. ENTRADA"
			cTpNf := "4"
		EndCase

		_aCampos := {}

		If !Empty(_aColsAlt[i,8])
			If (_aColsAlt[i,8] != _aProdAnt[i,8])
				AADD(_aCampos, {"CANHOTO"})
			EndIf
		EndIf
		If !Empty(_aColsAlt[i,9])
			If (_aColsAlt[i,9] != _aProdAnt[i,9])
				AADD(_aCampos, {"OBSERVACAO"})
			EndIf
		EndIf
		If !Empty(_aColsAlt[i,10])
			If (_aColsAlt[i,10] != _aProdAnt[i,10])
				AADD(_aCampos, {"RECEBIMENTO"})
			EndIf
		EndIf		


		//O ARRAY _aColsAlt CONTÉM AS INFORMAÇÕES DAS COLUNAS APÓS A ALTERAÇÃO NO GRID
		//O ARRAY _aProdAnt CONTÉM AS INFORMAÇÕES DAS COUNAS ANTES DAS ALTERAÇÕES
		//É FEITO A COMPARAÇÃO DOS ARRAYS PARA VERIFICAR SE HÁ NECESSIDADE DE GRAVAR NA TABELA DE LOG
		//POSIÇÃO 8 = CANHOTO POSIÇÃO 9 = OBSERVAÇÃO POSICAO 10 = DATA RECEBIMENTO;

		If (_aColsAlt[i,8] != _aProdAnt[i,8]) .OR. (_aColsAlt[i,9] != _aProdAnt[i,9]) .OR. (_aColsAlt[i,10] != _aProdAnt[i,10])
			For x=1 to Len(_aCampos)
				DBSelectArea("ZZZ")
				Reclock("ZZZ",.T.)

				ZZZ->ZZZ_FILIAL	:= xFilial("ZZZ")
				ZZZ->ZZZ_TPNF	:= cTpNf
				ZZZ->ZZZ_NF		:= _aColsAlt[i,3]
				ZZZ->ZZZ_SERIE	:= _aColsAlt[i,4]
				If _aCampos[x,1] == "CANHOTO"
					ZZZ->ZZZ_CAMPO	:= _aCampos[x,1]
					ZZZ->ZZZ_VANT	:= _aProdAnt[i,8]
					ZZZ->ZZZ_VATU	:= _aColsAlt[i,8]
				ElseIf _aCampos[x,1] == "OBSERVACAO"
					ZZZ->ZZZ_CAMPO	:= _aCampos[x,1]
					ZZZ->ZZZ_VANT	:= _aProdAnt[i,9]
					ZZZ->ZZZ_VATU	:= _aColsAlt[i,9]
				ElseIf _aCampos[x,1] == "RECEBIMENTO"
					ZZZ->ZZZ_CAMPO	:= _aCampos[x,1]
					ZZZ->ZZZ_VANT	:= DtoS(_aProdAnt[i,10])
					ZZZ->ZZZ_VATU	:= DtoS(_aColsAlt[i,10])					
				EndIf				
				ZZZ->ZZZ_DATA	:= Date()
				ZZZ->ZZZ_USUARI	:= __cUserID
				ZZZ->ZZZ_NOMUSR	:= _sUserName

				ZZZ->(Msunlock())
			Next x
		EndIf
	Next i
Return

// --------------------------------------------------------------------------
Static Function _Validperg ()
	Local _aRegsPerg	:= {}
	Local _aHelpPerg	:= {}

	aadd (_aRegsPerg, {01, "Nota de        ", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {02, "Nota ate       ", "C", 09, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {03, "Data de		   ", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {04, "Data ate       ", "D", 08, 0,  "",   "   ", {},                           ""})
	aadd (_aRegsPerg, {05, "Tipo		   ", "C", 30, 0,  "",   "   ", {"Entrada", "Saída", "Ambos"},""})
	aadd (_aRegsPerg, {06, "Canhoto	       ", "C", 30, 0,  "",   "   ", {"Apenas Pendentes", "Todos"},""})
	aadd (_aRegsPerg, {07, "Status Canhoto ", "C", 30, 0,  "",   "   ", {},                           ""})
	//aadd (_aRegsPerg, {08, "Motorista       :", "C", 50, 0,  "",   "   ", {},""})
	aadd (_aRegsPerg, {08, "Cliente de	   ", "C", 06, 0,  "",   "SA11", {},                        ""})
	aadd (_aRegsPerg, {09, "Cliente ate	   ", "C", 06, 0,  "",   "SA11", {},                        ""})
	aadd (_aRegsPerg, {10, "Fornecedor de  ", "C", 06, 0,  "",   "SA2", {},                           ""})
	aadd (_aRegsPerg, {11, "Fornecedor ate ", "C", 06, 0,  "",   "SA2", {},                           ""})
	aadd (_aRegsPerg, {12, "Condição Pagto ", "C", 03, 0,  "",   "SE4", {},                           ""})

	//U_ValPerg (cPerg, _aRegsPerg)

	//                 Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	aadd (_aHelpPerg, {"01", {"NF inicial a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"02", {"NF final a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"03", {"Data inicial a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"04", {"Data final a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"05", {"Tipo de NF"}})
	aadd (_aHelpPerg, {"06", {"Define se exibe somente as notas pendentes", "de status ou todas"}})
	aadd (_aHelpPerg, {"07", {"Status do canhotos, separar com ; sendo", "1=RECEBIDO, 2=SEM CANHOTO, 3=TROCA NF, 4=REIMPRESSO", "5=DEVOLUCAO. Ex:1;3;4"}})
	aadd (_aHelpPerg, {"08", {"Cliente inicial a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"09", {"Cliente final a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"10", {"Fornecedor inicial a ser considerar no intervalo", ""}})
	aadd (_aHelpPerg, {"11", {"Fornecedor final a ser considerar no intervalo", ""}})	
	aadd (_aHelpPerg, {"12", {"Condição de pagamento", ""}})	

	U_ValPerg(cPerg, _aRegsPerg, _aHelpPerg)	
Return
