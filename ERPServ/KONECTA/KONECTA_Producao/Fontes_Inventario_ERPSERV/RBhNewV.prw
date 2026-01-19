#include "rwmake.ch"     
#include "topconn.ch"

User Function RBhNewV()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("48IKPLBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("GESTAO PONTO ELETRONICO - New Bco Hrs") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par01','1 - Excel    ','','','','','2 - Nao','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("GESTAO PONTO ELETRONICO - New Bco Hrs" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerY__(),"Gerando Arquivo ... "})
Endif

Return Nil

Static Function fGerY__()

Local lCnt__ 	 := mv_par01

If lCnt__ == 1
	fGrArq01()
ElseIf lCnt__ == 2
	Return
EndIf

Return

Static Function fGrArq01()

Local nVlrH_	 := 0 
Local nVlrBH_	 := 0 
Local nVlFer_	 := 0 
Local nVl13Fer_  := 0 
Local nVl13_  	 := 0 
Local nVlrTot_	 := 0 
Local nVlDsr_	 := 0 
LOcal nEncr_	 := 0 
Local nSld__	 := 0 
Local cArea_ 	 := ""  
Local cDem__	 := ""  
Local cQuery_ 	 := ""  
Local cLocal_ 	 := ""
Local cCdVrb	 := ""
Local cDsVrb     := ""
Local lFez_		 := .F.
Local oExcel 	 := FWMSEXCEL():NEW()  
Local cPathArq	 := "C:\TEMP\NEW_BH_VLR.XML"

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

OEXCEL:ADDWORKSHEET	("FEC_VLR_BH") 
OEXCEL:ADDTABLE 	("FEC_VLR_BH", "BANCO_DE_HORAS")   
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'AREA'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DIRETORIA'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DESC_CC'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'SALARIO'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'HRS MES'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DTA ADMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DTA DEMISSAO'	 						,1 ,1)
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'COD VERBA'		 						,1 ,1)
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'DESC VERBA'		 						,1 ,1)
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'COMPETENCIA'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'QTD ORIG CRED'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'QTD ORIG DEBI'	   						,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'SALDO ORIG CRED'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'SALDO ORIG DEBI'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'SALDO ATUAL CRED'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'SALDO ATUAL DEBI'	   					,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'STATUS'							    ,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR HORA'						    ,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR BH'								,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR DSR - BH'						,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR FERIAS'							,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR 1/3 FERIAS'						,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR 13'								,1 ,1)  
OEXCEL:ADDCOLUMN	("FEC_VLR_BH", "BANCO_DE_HORAS",'VALOR ENCARGOS'						,1 ,1)  



cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, " + RETSQLNAME("SZH") + " SZH"  
cQuery_ += " WHERE SZH.ZH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SZH.ZH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SRA.RA_FILIAL = '01' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SZH.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SZH.ZH_FILIAL, SZH.ZH_MAT, ZH_COMP "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	nVlrH_	 	:= 0 
	nVlrBH_	 	:= 0 
	nVlFer_	 	:= 0 
	nVl13Fer_  	:= 0 
	nVl13_  	:= 0 
	nVlrTot_	:= 0
	nVlDsr_	 	:= 0  
	nEncr_	 	:= 0 
	nSld__		:= 0 
	cArea_ 		:= ""
	cDem__		:= CtoD("//")
	cCdVrb  	:= ""
	cDsVrb  	:= ""
	lFez_		:= .T.

	If AllTrim(ARQTRB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTRB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTRB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTRB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTRB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTRB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf

	If ARQTRB->ZH_STATUS == "1"
		cSts_	:= "ABERTO"
	ElseIf ARQTRB->ZH_STATUS == "3"
		cSts_	:= "BLOQUEADO"
	else
		cSts_	:= "FECHADO"
	EndIf

	if !Empty(ARQTRB->RA_DEMISSA)
		cDem__ := StoD(ARQTRB->RA_DEMISSA)
	Else
		cDem__ := CtoD("//")
	endif

	If ARQTRB->ZH_QUANTP > 0 
		cCdVrb  := "556"
		cDsVrb  := "PAGAMENTO DE SALDO DE BH"
	endIf

	If ARQTRB->ZH_QUANTN > 0 
		cCdVrb  := "554"
		cDsVrb  := "DESCONTO DE SALDO DE BH"
	endIf

	If ARQTRB->ZH_STATUS == "1"
		If ARQTRB->ZH_QUANTP > ARQTRB->ZH_QUANTN
			nSld__ := (ARQTRB->ZH_QUANTP - ARQTRB->ZH_QUANTN)
		ElseIf ARQTRB->ZH_QUANTN > ARQTRB->ZH_QUANTP
			nSld__ := (ARQTRB->ZH_QUANTN - ARQTRB->ZH_QUANTP)
		EndIf

		If nSld__ > 0 

			nVlrH_	 	:= Round((ARQTRB->RA_SALARIO/ARQTRB->RA_HRSMES),2)
			nVlrBH_	 	:= Round((nSld__*nVlrH_),2)
			nVlDsr_	 	:= Round(((nVlrBH_/25)*5),2)
			nVlFer_	 	:= Round((nVlrBH_/12),2)
			nVl13Fer_  	:= Round(((nVlrBH_/12)/3),2)
			nVl13_  	:= Round((nVlrBH_/12),2)
			nVlrTot_    := Round((nVlrBH_+nVlFer_+nVl13Fer_+nVl13_+nVlDsr_),2)
			nEncr_	 	:= Round((nVlrTot_*1.168),2)
		
		EndIf
	EndIf

	oExcel:ADDROW		("FEC_VLR_BH", "BANCO_DE_HORAS",{ARQTRB->RA_FILIAL,;
														 ARQTRB->RA_MAT,;
														 ARQTRB->RA_CIC,;
														 cArea_,;
														 ARQTRB->RA_XDIRETO,;
														 ARQTRB->RA_CODFUNC,;
														 UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))),;
														 ARQTRB->RA_CC,;  
														 UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))),;
														 ARQTRB->RA_NOME,;
														 ARQTRB->RA_SALARIO,;
														 ARQTRB->RA_HRSMES,;
														 StoD(ARQTRB->RA_ADMISSA),;
														 cDem__,;
														 cCdVrb,;
														 cDsVrb,;
														 ARQTRB->ZH_COMP,;
														 ARQTRB->ZH_QTDORIP,;
														 ARQTRB->ZH_QTDORIN,;
														 ARQTRB->ZH_QTDSLDP,;
														 ARQTRB->ZH_QTDSLDN,;
														 ARQTRB->ZH_QUANTP,;
														 ARQTRB->ZH_QUANTN,;
														 cSts_,;
														 nVlrH_,;
														 nVlrBH_,;
														 nVlDsr_,;
														 nVlFer_,;
														 nVl13Fer_,;
														 nVl13_,;
														 nEncr_})

ARQTRB->(dbSkip())
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 
	
	
/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

If lFez_
	FWAlertSuccess("Arquivo Gerado no Diretorio C:\TEMP\","Gerado") 
EndIf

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
