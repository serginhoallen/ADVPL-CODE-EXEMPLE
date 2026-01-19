#include "rwmake.ch"
#include "protheus.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE "TCBROWSE.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SCHSB1    ºAutor  ³Josue Valente       º Data ³ 19/Set/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela para visualizacao de documentos no cadastro de Produ  º±±
±±º          ³ tos                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER LTDA.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SCHZD1_a()

	Private cCadastro	:= "Cadastro de Documentos - Produtos"
	Private cDelFunc	:= ".T."
	Private cString		:= "ZD1"
	Private aRotina		:= {	{ "Pesquisar" , "AxPesqui" , 0 , 1 } ,;
								{ "" , "" , 0 , 2 } ,;
								{ "" , "" , 0 , 4 } ,;
								{ "Visualizar" , "U_ABREDOC" , 0 , 2 } ,;
								{ "" , "" , 0 , 4 } ,;
								{ "" , "" , 0 , 2 } }

	dbSelectArea("ZD1")
	dbSetOrder(1)

	dbSelectArea(cString)
	mBrowse( 005, 005,093,180,cString )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPUDOCP   ºAutor  ³Josue Valente       º Data ³ 29/AGO/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Visualizacao de documentos via Protheus                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
User Function SPUDOCP()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³	
	//³ identIficando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("COD_COL,COD_IMP,CPORTA,NHDLL,DTVAL_COL,QTDET_COL,_NQTDETI,_NCOUNT,UM_IMP,NNOTAMIN,CBAKING")
	SetPrvt("CHAVE_COL,USUAR_COL,DATA_IMP,DTVAL_IMP,QTDET_IMP,CHAVE_IMP,_CSTRQTD,_DDATA,_NDATA")
	SetPrvt("USUAR_IMP,NUMNF_IMP,SERNF_IMP,CODFOR_IMP,LOJFOR_IMP,BAR_IMP,_AAREA,ODLG,NPN")  
	SetPrvt("DESC_IMP,DESC_TEC,GRUP_IMP,POS_IMP,ARADIO,_NRADIO,_NRADIOPRN,CDOCINSP,CDIRDCQ")
	SetPrvt("CPN1,CPN2,CPN3,CPN4,CPN5,CPN6,CPN7,CPN8,CPN9,CPN10,CPN11,CPMANUAL,_CCST,_CCKD")
	SetPrvt("DOC_COL,FORN_COL,LOJA_COL,SER_COL,_CROHS,_CLOTE_COL,_CLOTE_IMP,_NNUMSEQ,_CNUMSEQ,_CQUERY")

	//Private LPN1	:= .T.
	//Private LPN2	:= LPN3 := LPN4 := LPN5 := LPN6 := LPN7 := LPN8 := LPN9 := lPN10 := LPN11 := .F.

	Private _lDocPdf5 := _lDocPdf4 := _lDocPdf3 := _lDocPdf2 := _lDocPdf1 := .F.
	Private _lDocImg5 := _lDocImg4 := _lDocImg3 := _lDocImg2 := _lDocImg1 := .F.
	Private _lDocTxt5 := _lDocTxt4 := _lDocTxt3 := _lDocTxt2 := _lDocTxt1 := .F.

	Private _cDocPDF1 := _cDocPDF2 := _cDocPDF3 := _cDocPDF4 := _cDocPDF5 := CriaVar("B1_DOCPDF1")
	Private _cDocIMG1 := _cDocIMG2 := _cDocIMG3 := _cDocIMG4 := _cDocIMG5 := Criavar("B1_DOCIMG1")
	Private _cDocTXT1 := _cDocTXT2 := _cDocTXT3 := _cDocTXT4 := _cDocTXT5 := Criavar("B1_DOCTXT1")

	PRIVATE oFont6  := NIL

	Private _aAlias := SB1->(GetArea())

	oFont06		:= TFont():New("Arial",08,20,,.F.,,,,.T.,.F.)

	// Localiza informacoes de Documentos

//	cPManual	:= Space(70)
//	cDirDCq		:= AllTrim(GetMV("MV_DIRDCQ"))
//	_nQtdEti	:= 1

	// Colunas no grid de CQ

//	cod_col    	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_PRODUTO"})		//01
//	dtval_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_DATVAL"})		//09
//	qtdet_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_QTDE"})			//10
//	chave_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_CHAVE"})		//03
//	usuar_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_USUARIO"})		//14
//	doc_col		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_DOC"})			//25
//	forn_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_FORNECE"})		//26
//	loja_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_LOJA"}) 		//27
//	ser_col		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_SERIE"})		//28
//	_cLote_col	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_LOTECTL"})		//22
//	_nNumSeq	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_NUMSEQ"})
//	_nData		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D7_DATA"})
	
	
//	cod_imp    := aCols[1,cod_col]
//	SB1->( dbSeek( xFilial('SB1')+ALLTRIM(cod_imp ) ) )
	
	If !EMPTY(SB1->B1_DOCPDF1)
		_cDocPDF1 := AllTrim(SB1->B1_DOCPDF1)
	Else
		_cDocPDF1 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCPDF2)
		_cDocPDF2 := AllTrim(SB1->B1_DOCPDF2)
	Else
		_cDocPDF2 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCPDF3)
		_cDocPDF3 := AllTrim(SB1->B1_DOCPDF3)
	Else
		_cDocPDF3 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCPDF4)
		_cDocPDF4 := AllTrim(SB1->B1_DOCPDF4)
	Else
		_cDocPDF4 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCPDF5)
		_cDocPDF5 := AllTrim(SB1->B1_DOCPDF5)
	Else
		_cDocPDF5 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCIMG1)
		_cDocIMG1 := AllTrim(SB1->B1_DOCIMG1)
	Else
		_cDocIMG1 := "N/A"
	EndIf
	
	If !EMPTY(SB1->B1_DOCIMG2)
		_cDocIMG2 := AllTrim(SB1->B1_DOCIMG2)
	Else
		_cDocIMG2 := "N/A"
	EndIf
	
	If !EMPTY(SB1->B1_DOCIMG3)
		_cDocIMG3 := AllTrim(SB1->B1_DOCIMG3)
	Else
		_cDocIMG3 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCIMG4)
		_cDocIMG4 := AllTrim(SB1->B1_DOCIMG4)
	Else
		_cDocIMG4 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCIMG5)
		_cDocIMG5 := AllTrim(SB1->B1_DOCIMG5)
	Else
		_cDocIMG5 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCTXT1)
		_cDocTXT1 := AllTrim(SB1->B1_DOCTXT1)
	Else
		_cDocTXT1 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCTXT2)
		_cDocTXT2 := AllTrim(SB1->B1_DOCTXT2)
	Else
		_cDocTXT2 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCTXT3)
		_cDocTXT3 := AllTrim(SB1->B1_DOCTXT3)
	Else
		_cDocTXT3 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCTXT4)
		_cDocTXT4 := AllTrim(SB1->B1_DOCTXT4)
	Else
		_cDocTXT4 := "N/A"
	EndIf

	If !EMPTY(SB1->B1_DOCTXT5)
		_cDocTXT5 := AllTrim(SB1->B1_DOCTXT5)
	Else
		_cDocTXT5 := "N/A"
	EndIf

	_nRadio		:= 1
	_nRadioPrn	:= 2
	_nRadioMod	:= 2

	_aArea		:= GetArea()
	_cCST		:= " "
	_cCKD		:= " "

	DEFINE MSDIALOG oDlg FROM 150,001 TO 550,880 TITLE OemToAnsi("SCHALTER - Visualizacao de Documentos")	OF oDlg PIXEL
	@ 002,005 TO 180,435 LABEL "Documentos Disponiveis"														OF oDlg PIXEL
	
	@ 020,015 CHECKBOX oDocPDF1	Var _lDocPDF1	PROMPT _cDocPDF1	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(1)
	@ 020,140 CHECKBOX oDocIMG1	Var _lDocIMG1	PROMPT _cDocIMG1	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(2)
	@ 020,280 CHECKBOX oDocTXT1	Var _lDocTXT1	PROMPT _cDocTXT1	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(3)

	@ 040,015 CHECKBOX oDocPDF2	Var _lDocPDF2	PROMPT _cDocPDF2	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(4)
	@ 040,140 CHECKBOX oDocIMG2	Var _lDocIMG2	PROMPT _cDocIMG2	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(5)
	@ 040,280 CHECKBOX oDocTXT2	Var _lDocTXT2	PROMPT _cDocTXT2	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(6)

	@ 060,015 CHECKBOX oDocPDF3	Var _lDocPDF3	PROMPT _cDocPDF3	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(7)
	@ 060,140 CHECKBOX oDocIMG3	Var _lDocIMG3	PROMPT _cDocIMG3	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(8)
	@ 060,280 CHECKBOX oDocTXT3	Var _lDocTXT3	PROMPT _cDocTXT3	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(9)

	@ 080,015 CHECKBOX oDocPDF4	Var _lDocPDF4	PROMPT _cDocPDF4	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(10)
	@ 080,140 CHECKBOX oDocIMG4	Var _lDocIMG4	PROMPT _cDocIMG4	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(11)
	@ 080,280 CHECKBOX oDocTXT4	Var _lDocTXT4	PROMPT _cDocTXT4	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(12)

	@ 100,015 CHECKBOX oDocPDF5	Var _lDocPDF5	PROMPT _cDocPDF5	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(13)
	@ 100,140 CHECKBOX oDocIMG5	Var _lDocIMG5	PROMPT _cDocIMG5	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(14)
	@ 100,280 CHECKBOX oDocTXT5	Var _lDocTXT5	PROMPT _cDocTXT5	FONT oFont06 PIXEL SIZE 200,10			OF oDlg //ON CLICK AdjSelec(15)

//	@ 149,045 GET oPManual VAR cPManual	SIZE 350,10 Picture "@!"															OF oDlg PIXEL
//	ObjectMethod(oPManual,"Disable()")

//	@ 166,190 Say OemToAnsi("Revisao: " + AllTrim(SB1->B1_REVISAO))												 			OF oDlg PIXEL
	
//	@ 013,340 Say "Porta de Impressora"																						OF oDlg PIXEL
//	@ 023,340 RADIO oRadio1 VAR _nRadioPrn ITEMS "COM1","COM2" 3D SIZE 050,010												OF oDlg PIXEL
	
//	@ 050,340 Say "Impressora"																								OF oDlg PIXEL
//	@ 060,340 RADIO oRadio2 VAR _nRadioMod ITEMS "Argox (Par)","Urano" 3D SIZE 050,10										OF oDlg PIXEL
	
//	@ 090,340 Say "Qtd. Etiq."																								OF oDlg PIXEL
//	@ 090,375 GET _nQtdEti	SIZE 20,10 Picture "999" VALID _nQtdEti >= 1													OF oDlg PIXEL
	
//	If !Empty(SB1->B1_DOCINSP)
//		@ 166,250 Say OemToAnsi("Doc. Inspecao: " + AllTrim(SB1->B1_DOCINSP))												OF oDlg PIXEL
//		@ 185,228 BUTTON "&Doc Insp" SIZE 036,012	ACTION ShellExecute("open",cDirDCq + AllTrim(SB1->B1_DOCINSP),"","",2)	OF oDlg PIXEL			// 115
//		ShellExecute("open",cDirDCq + AllTrim(SB1->B1_DOCINSP),"","",2)
//	EndIf
	
	@ 185,010 Say "SELECIONE o(s) Documento(s) e CONFIRME para Visualizar."													OF oDlg PIXEL
	
//	@ 185,268 BUTTON "&Incl NC" 		SIZE 036,012	action U_PURAPNC()													OF oDlg PIXEL			//135,228
	@ 185,348 BUTTON "&Visualizar"	 	SIZE 036,012	ACTION ABREDOCS()													OF oDlg PIXEL			//135,268
	@ 185,388 BUTTON "&Sair" 			SIZE 036,012	ACTION Close(oDlg)													OF oDlg PIXEL 			//135,308
	
	Activate Dialog oDlg Centered
	
//	If _nRadio < 11
//		cPManual := &("cPN" + AllTrim(Str(_nRadio)))		//aRadio[_nRadio]
//	Else
//		cPManual := "DIG " + cPManual
//	EndIf

//	oDlg:End()

	RestArea(_aAlias)
	
Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ABREDOCS  ºAutor  ³Josue Valente       º Data ³ 08/SET/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Abre documentos                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ABREDOC()

//	For _nCount	:= 1 to 5

//		If &("_lDocPDF" + AllTrim(Str(_nCount)))
			ShellExecute("open",ZD1->ZD1_DOC,"","",2)
//		Endif	

//		If &("_lDocIMG" + AllTrim(Str(_nCount)))
//			ShellExecute("open",AllTrim(		&( "_cDocIMG" + AllTrim(Str(_nCount)) ) ),"","",2)
//		Endif	

//		If &("_lDocTXT" + AllTrim(Str(_nCount)))
//			ShellExecute("open",AllTrim(		&( "_cDocTXT" + AllTrim(Str(_nCount)) ) ),"","",2)
//		Endif	

//	Next _nCount	

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AdjSelec  ºAutor  ³Josue Valente       º Data ³  04/14/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Simulacao de RadioButton para tratamento de fonte diferen  º±±
±±º          ³ ciado                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TEIKON S.A.                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Static Function AdjSelec(nPN)

	Local _nCount

	lPN1 := lPN2 := lPN3 := lPN4 := lPN5 := lPN6 := lPN7 := lPN8 := lPN9 := lPN10 := LPN11 := .F.

	//nao pode desmarcar
	&("lPN" + AllTrim(Str(nPN)))	:= .T.

	For _nCount	:= 1 to 11
		ObjectMethod( &("oPN" + AllTrim(Str(_nCount))) ,"Refresh()")
	Next _nCount
	
	//se selecionou o PN11, habilita digitacao
	If	nPN == 11
		ObjectMethod(oPManual,"Enable()")
	Else
		cPManual	:= Space(70)
		ObjectMethod(oPManual,"Disable()")
	Endif

	_nRadio	:= nPN	

Return()

*/


/*

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ IMP_ETIQ ³ Autor ³   Josu‚ Valente       ³ Data ³ 20/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envio e impressao de etiqueta via SERIAL 2 - USE CBC       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ EspecIfico para TEIKON Tecnologia Industrial               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

// Substituido pelo assistente de conversao do AP5 IDE em 22/03/01 ==> Function IMP_ETIQ
Static Function IMP_ETIQ()

	cPorta := "COM2"

	If _nRadioMod = 1
		cPorta	:= "LPT1"
	ElseIf _nRadioPrn = 1
		cPorta := "COM1"
	EndIf

	_cROHS := ""

	// Localiza informacoes

	data_imp   	:= ddatabase
	_dData		:= aCols[n,_nData]

	dtval_imp  	:= aCols[n,dtval_col]
	qtdet_imp  	:= aCols[1,qtdet_col]       
	chave_imp  	:= aCols[1,chave_col]
	usuar_imp  	:= aCols[n,usuar_col]
	_cLote_imp	:= aCols[1,_cLote_col]
	_cNumSeq	:= aCols[1,_nNumSeq]	//Numero SEQ para localizacao da CST na Nf de Entrada

	numnf_imp  := aCols[1,doc_col]               
	sernf_imp  := aCols[1,ser_col]
	codfor_imp := aCols[1,forn_col]
	lojfor_imp := aCols[1,loja_col]

//	HD#19184	
	dbSelectArea("SF1")
	dbSetOrder(1)
	If dbSeek( xFilial("SF1") + numnf_imp + sernf_imp + codfor_imp + lojfor_imp )
		_cCKD	:= AllTrim(SF1->F1_TKRMA)
	Endif

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek( xFilial("SB1") + cod_imp )

//	bar_imp    := substr(cod_imp,1,3) + substr(cod_imp,5,4) + substr(cod_imp,10,4)
	bar_imp    := AllTrim(cod_imp)

//	#24577
	desc_imp  := substr(SB1->B1_DESC,1,54)
	desc_tec  := substr(SB1->B1_DESCTEC,1,54)
	grup_imp  := SB1->B1_GRUPO
	um_imp	  := SB1->B1_UM

//	#30455
	nNotaMin	:= SB1->B1_NOTAMIN
	cBaking		:= SB1->B1_BAKING
	dbSelectArea("SD7")

	If SM0->M0_CODIGO == "01"

		dbSelectArea("SD1")
		dbSetOrder(4)
		If dbSeek( xFilial("SD1") + _cNumSeq )
			_cCST	:= AllTrim(SD1->D1_CST)
		Endif
		
		dbSelectArea("SD7")
		
		If(xFilial("SD7") == "01")
			pos_imp   	:= SB1->B1_POSICAO
		ElseIf(xFilial("SD7") == "02")
			pos_imp		:= SB1->B1_POSICUR 
		ElseIf(xFilial("SD7") == "03")
			pos_imp		:= SB1->B1_POSJAG
		ElseIf(xFilial("SD7") == "90")
			pos_imp		:= SB1->B1_POSICAO
		EndIf

	ElseIf SM0->M0_CODIGO == "04"

		pos_imp   	:= SB1->B1_POSICAO

	Else

		pos_imp   	:= SB1->B1_POSICAO

	EndIf

    // Imprime
               

	// HD#24848
	If "ROHS" $ desc_tec
		_cROHS := " RoHS"
	EndIf

	If _nRadioMod	= 2		//URANO

		Private cDll := "SERIAL.DLL"				// Carrega a Dll do Siga
		hDll := ExecInDllOpen(cDll)					// Abre a Dll
		MsOpenPort(hDll,cPorta+":9600,n,8,2")		// Abre a porta serial

		FOR	_nCount := 1 to _nQtdEti


//			MES PRIMEIRO
			MsWrite(hDll,Chr(27) + "B" + Chr(27) + "D9" + Chr(27) + "A11" + Chr(27) + "M02" + Space(6) + UPPER(MesExtenso(Month(_dData))) + "/" + AllTrim(Str(Year(_dData))) )
//			MsWrite(hDll,Chr(13))
//			MsWrite(hDll,Chr(10))

//			MsWrite(hDll,Chr(27) + "A11" + Chr(27) + "?3" + Chr(27) + Chr(124) + bar_imp + Chr(125))
//			MsWrite(hDll,Chr(13))
//			MsWrite(hDll,Chr(10))


//			BARRAS PRIMEIRO
			MsWrite(hDll,Chr(27) + "B" + Chr(27) + "D9" + Chr(27) + "A11" + Chr(27) + "?3" + Chr(27) + Chr(124) + bar_imp + Chr(125) )
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

//			MsWrite(hDll,Chr(27) + "A11" + Chr(27) + "M02" + Space(6) + UPPER(MesExtenso(Month(_dData))) + "/" + AllTrim(Str(Year(_dData)))	)
			MsWrite(hDll,Chr(27) + "A11" + Chr(27) + "M02" + UPPER(MesExtenso(Month(_dData))) + "/" + AllTrim(Str(Year(_dData)))	+ IF(cBaking = "S"," - BAKING " + STRZERO(nNotaMin,1),"") )
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

			// HD #4284
			MsWrite(hDll,Chr(27) + "A10" + Chr(27) + "M02" + Tabela("Z3",SM0->M0_CODIGO + SM0->M0_CODFIL) + " - " + AllTrim(cod_imp) + Chr(27) + "A21" + _cROHS + Chr(27) + "M00")  
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

			MsWrite(hDll,Chr(27) + "A00" + desc_imp)
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

			MsWrite(hDll,Chr(27) + "A00" + "NF:" + numnf_imp + "-" + sernf_imp + " F:" + codfor_imp + "-" + lojfor_imp + " CST:" + _cCST + " CKD:" + _cCKD)
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

			MsWrite(hDll,Chr(27) + "A00" + "Ins.: " + AllTrim(usuar_imp) + " Val.: " + dtoc(dtval_imp) + " Pos.: " + AllTrim(pos_imp) + " UM: " + um_imp)
			MsWrite(hDll,Chr(13))
			MsWrite(hDll,Chr(10))

			If !Empty(_cLote_imp)
				MsWrite(hDll,Chr(27) + "A21"  + "Lote: " + _cLote_imp )
				MsWrite(hDll,Chr(13))
				MsWrite(hDll,Chr(10))
				MsWrite(hDll,Chr(27) + "A11" + Chr(27) + "?3" + Chr(27) + Chr(124) + _cLote_imp + Chr(125))   
			Else
				MsWrite(hDll,Chr(27) + "A00" + "** Sem Controle de Rastreabilidade **")
			EndIf

			MsWrite(hDll,Chr(12))
			MsWrite(hDll,Chr(27) + "B")
	
		Next

		MsClosePort(hDll)     // Fecha a porta

	ElseIf _nRadioMod = 1	//ARGOX

//		MsgInfo("Argox","Argox")

		MSCBPrinter("ARGOX",cPorta,,,.F.,,,,)
		MSCBCHKStatus(.F.)

		MSCBBegin(_nQtdEti,6)
		MSCBWrite(	Chr(2) + "m" + Chr(13) + ;
		Chr(2) + "L" + Chr(13) + ;
		"H14" + Chr(13) + ;
		"D11" + Chr(13) + ;
		"1e3304002500050C" + bar_imp + Chr(13) + ;                                                                                                                                        
		"103300002200050" + UPPER(MesExtenso(Month(_dData))) + "/" + AllTrim(Str(Year(_dData))) + IF(cBaking = "S"," - BAKING " + STRZERO(nNotaMin,1),"") + Chr(13) + ;
		"103300001800050" + Tabela("Z3",SM0->M0_CODIGO + SM0->M0_CODFIL) + " " + AllTrim(cod_imp)	+ " " + _cROHS + Chr(13) + ;
		"101300001400050" + desc_imp + Chr(13) + ;
		"101300001000050" + "NF: " + numnf_imp + " " + sernf_imp + " F: " + codfor_imp + " " + lojfor_imp + " CST: " + _cCST + " CKD: " + _cCKD + Chr(13) + ;
		"101300000600050" + "Ins.: " + AllTrim(usuar_imp) + " Val.: " + dtoc(dtval_imp) + " Pos.: " + AllTrim(pos_imp) + " UM: " + um_imp + Chr(13) + ;		
		"102300000200050" + If( !Empty(_cLote_imp) ,"Lote: " + _cLote_imp , + "** Sem Controle de Rastreabilidade **" ) + Chr(13) ) 
//		"103300002200050" + Space(3) + UPPER(MesExtenso(Month(_dData))) + "/" + AllTrim(Str(Year(_dData))) + Chr(13) + ;

		MSCBEnd()
		MSCBClosePrinter()

//		"1e3304002600025C" + bar_imp + Chr(13) + ; 
//		"103300002300025" + Tabela("Z3",SM0->M0_CODIGO + SM0->M0_CODFIL) + " " + AllTrim(cod_imp)	+ " " + _cROHS + Chr(13) + ;
//		"101300001900025" + desc_imp + Chr(13) + ;
//		"102300001500025" + "N.Nf.: " + numnf_imp + " " + sernf_imp + " Forn.: " + codfor_imp + " " + lojfor_imp +  Chr(13) + ;
//		"101300001100025" + "Ins.: " + usuar_imp + " Val.: " + dtoc(dtval_imp) + " Pos.: " + pos_imp + Chr(13) + ;		
//		"102300000700025" + If( !Empty(_cLote_imp) ,"Lote: " + _cLote_imp , + "** Sem Controle de Rastreabilidade **" ) + Chr(13) )

	EndIf

Return // function IMP_ETIQ
                                           
*/