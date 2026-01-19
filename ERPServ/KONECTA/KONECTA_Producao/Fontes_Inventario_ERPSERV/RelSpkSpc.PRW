#include "rwmake.ch"     
#include "topconn.ch"

User Function RelSpkSpc()

Local nOpca 	:= 0
Local aRegs		:= {}
Local cPerg 	:= Substr("UU7RU0O"+Space(10),1,10)
Local aSays		:= {}
Local aButtons	:= {}

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - Apontamentos x Abonos") 

//aAdd(aRegs,{cPerg,"01","Filial      :","","","mv_ch1","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch2","D",008,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch3","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
//aAdd(aRegs,{cPerg,"03","Periodo     :","","","mv_ch4","N",001,0,0,"C","","mv_par03","Aberto","","","","","Fechado","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Apontamentos x Abonos" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo ... "})
Endif

Return Nil

Static Function fGerX__()
           
Local cPathArq	 := "C:\TEMP\REL_APONTAMENTOS_ABONOS.XML" 
Local cQuery_    := ""

Local cFil__  	 := ""
Local cMat__     := ""
Local cNome__    := ""
Local cCpf__	 := ""
Local cCodF__    := ""
Local cDscF__    := ""
Local cCC__		 := ""
Local cDscC__    := ""

Local cTele_	 := ""
Local cEmail_	 := ""
Local cEnd_		 := ""
Local cNUm_		 := ""
LOcal cBair_	 := ""
Local cCid__	 := ""
Local cEstd_	 := ""
lOCAL cCep_	 	 := ""
Local nVzx__ 	 := 0 

Local dDtaOld	 := CtoD("//")
Local dDtaAdmis	 := CtoD("//")
Private cFilx__	 := "" 
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 
Private Abon__	 := {}
Private aEmp__	 := {}
Private oExcel 	 := FWMSEXCEL():NEW()  

//CARREGANDO DADOS DA EMPRESA
fCarEmp()

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("ABONOS_ESCONDIDOS") 
OEXCEL:ADDTABLE 	("ABONOS_ESCONDIDOS", "FUNCIONARIOS")   
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'FILIAL'		  			 			,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'MATRICULA'	  						,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'CPF'									,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'DTA ADMISSAO'	 						,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'COD_FUNCAO'					 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'COD_TURNO'		  			 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'DESC_TURNO'		 			 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'COD_CC'			  			 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'DESC_CC'		 			 			,1 ,1)
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'DIA '						 			,1 ,1)  
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'CODIGO ABONO'					 		,1 ,1) 
OEXCEL:ADDCOLUMN	("ABONOS_ESCONDIDOS", "FUNCIONARIOS",'QTD ABONADA'					 		,1 ,1) 

For nVzx__ := 1 To Len(aEmp__)

cFilx__ := ""
cFilx__ := aEmp__[nVzx__,2]

cQuery_ := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPK") + " SPK "
cQuery_ += " WHERE SPK.PK_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPK.PK_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
If !Empty(cFilx__)
	cQuery_ += " AND SPK.PK_FILIAL = '" + cFilx__ + "' " 
EndIf
cQuery_ += " AND SPK.PK_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPK.PK_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND (SPK.PK_FILIAL + SPK.PK_MAT + SPK.PK_DATA + SPK.PK_CODABO) NOT IN "
cQuery_ += " ( "
cQuery_ += " SELECT (SPCX.PC_FILIAL + SPCX.PC_MAT + SPCX.PC_DATA + SPCX.PC_ABONO) FROM " + RETSQLNAME("SPC") + " SPCX "
cQuery_ += " WHERE  1=1 "
If !Empty(cFilx__)
	cQuery_ += " AND SPCX.PC_FILIAL = '" + cFilx__ + "' " 
EndIf
cQuery_ += " AND SPCX.PC_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPCX.PC_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND SPCX.PC_ABONO <> ' ' "
cQuery_ += " AND SPCX.D_E_L_E_T_ = ' ' "
cQuery_ += " GROUP BY SPCX.PC_FILIAL, SPCX.PC_MAT, SPCX.PC_DATA, SPCX.PC_ABONO "
cQuery_ += " )  "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SPK.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SPK.PK_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	cFil__    := ARQTRB->RA_FILIAL
	cMat__    := ARQTRB->RA_MAT
	cCpf__	  := ARQTRB->RA_CIC
	cCodF__   := ARQTRB->RA_CODFUNC
	cDscF__   := UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + cCodF__ )))
	cCodT__   := ARQTRB->RA_TNOTRAB
	cDscT__   := UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + cCodT__ )))
	cCC__	  := ARQTRB->RA_CC
	cDscC__   := UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + cCC__ )))
	cNome__   := ARQTRB->RA_NOME
	dDtaOld   := StoD(ARQTRB->PK_DATA)
	dDtaAdmis := StoD(ARQTRB->RA_ADMISSA)
	cTele_	  := ARQTRB->RA_NUMCELU
	cEmail_	  := ARQTRB->RA_EMAIL
	cEnd_	  := ARQTRB->RA_LOGRDSC
	cNUm_	  := ARQTRB->RA_LOGRNUM
	cBair_	  := ARQTRB->RA_BAIRRO
	cCid__	  := ARQTRB->RA_MUNICIP
	cEstd_	  := ARQTRB->RA_ESTADO
	cCep_	  := ARQTRB->RA_CEP

		oExcel:ADDROW		("ABONOS_ESCONDIDOS", "FUNCIONARIOS",{	cFil__,;
																cMat__,;
																cCpf__,;
																cNome__,;
																dDtaAdmis,;
																cCodF__,;
																cDscF__,;
																cCodT__,;
																cDscT__,;
																cCC__,;
																cDscC__,;
																dDtaOld,;
																ARQTRB->PK_CODABO,;
																ARQTRB->PK_HRSABO})

ARQTRB->(dbSkip()) 
EndDo 

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

Next
/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Concluido","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

Return


*------------------------------------*
//CARREGANDO O CADASTRO DE EMRPESAS //
*------------------------------------*
Static Function fCarEmp()

Local nPos 		:= 0
 
dbSelectArea("SM0")
dbSetOrder(1)
dbGoTop()
While !EOF()	
	nPos := 0	
	
	If cEmpAnt == SM0->M0_CODIGO
		If (nPos := ASCAN(aEmp__,{|x| x[1]+X[2] == cEmpAnt + SM0->M0_CODFIL })) = 0 
			aAdd(aEmp__,{SM0->M0_CODIGO,SM0->M0_CODFIL,StrTran(UPPER(ALLTRIM(SM0->M0_FILIAL)),"-","")})  
		EndIf
	EndIf

dbSkip()
EndDo

Return 

Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
