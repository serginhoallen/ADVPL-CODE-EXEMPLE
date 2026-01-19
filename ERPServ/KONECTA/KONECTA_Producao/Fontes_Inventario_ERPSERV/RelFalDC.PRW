#include "rwmake.ch"     
#include "topconn.ch"

User Function RelFalDC()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("W123344"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - FALTAS CONSECUTIVAS") 

aAdd(aRegs,{cPerg,"01","Filial      :","","","mv_ch1","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Inicial:","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Data Final  :","","","mv_ch3","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Periodo     :","","","mv_ch4","N",001,0,0,"C","","mv_par04","Aberto","","","","","Fechado","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Tipo        :","","","mv_ch7","N",001,0,0,"C","","mv_par05","Planilha","","","","","Arquivo","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - FALTAS CONSECUTIVAS" ) ) 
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
           
Local cPathArq	 := ""
Local cQuery_    := ""
Local cChv__     := ""
Local nDc_		 := 0
Local nDcP_		 := 0

Local xnx		 := 0 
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
Local cDDD_	     := ""
Local cCmpL_	 := ""
Local cCodT__    := ""
Local cDscT__    := ""
Local cPdOld__	 := ""
Local dDtaOld	 := CtoD("//")
Local dDtaAdmis	 := CtoD("//")
Local dDtaInx	 := CtoD("//")
Private cFilx__	 := AllTrim(mv_par01)
Private dDtaIni_ := AllTrim(DTOS(mv_par02))
Private dDtaFim_ := AllTrim(DTOS(mv_par03)) 
Private lPer__	 := mv_par04
Private cPd__	 := "519" //"519" //EVENTO DE FALTA 
Private cPd2__	 := "117" //"117" //EVENTO DE FOLGA (DSR)
Private _aFeriado:= {}   
Private aDc__	 := {}
Private nDiasC_	 := "7"
Private nPosyz__ := 0 

If mv_par05 == 1
	
	Private oExcel 	 := FWMSEXCEL():NEW()  
	cPathArq := "C:\TEMP\REL_DIAS_CONSECUTIVOS.XML" 

	//TRATAMENTO PARA CRIACAO DO ARQUIVO//
	fErase(cPathArq)

	If At(".",Alltrim(cPathArq)) > 0 
		cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
	Else
		cPathArq := AllTrim(cPathArq) + ".XML"
	EndIF  

else
	//Chama a funcao que sera executada pelo Schedule
	//u_arqfdc()
	Alert("Rotina Bloqueada!")
	Alert("Em processo de levantamento das regras!")
	return
EndIf

If lPer__ == 2
	Alert("Geracao somente disponivel para os periodos abertos !")
	Return
EndIf

OEXCEL:ADDWORKSHEET	("FALTAS_CONSECUTIVAS") 
OEXCEL:ADDTABLE 	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS")   
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'NOME'			 						,1 ,1) 

OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DDD'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'TELEFONE'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'EMAIL'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'ENDERECO'		 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'NUMERO'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'COMPLEMENTO'	 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'BAIRRO'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'CIDADE'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'ESTADO'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'CEP'			 						,1 ,1) 

OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DTA ADMISSAO'	 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'COD_TURNO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DESC_TURNO'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DESC_CC'		 				 		,1 ,1)
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DIA INICIAL'					 		,1 ,1)  
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'QUANTIDADE FALTA'				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",'DIAS CONSECUTIVOS'				 		,1 ,1) 


cQuery_ := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPC") + " SPC "
cQuery_ += " WHERE SPC.PC_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPC.PC_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SRA.RA_FILIAL = '02' AND SRA.RA_MAT = '030184' "

If !Empty(AllTrim(cFilx__))
	cQuery_ += " AND SPC.PC_FILIAL = '" + cFilx__ + "' " 
EndIf
cQuery_ += " AND SPC.PC_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPC.PC_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND (SPC.PC_PD = '" + cPd__ + "' OR SPC.PC_PD = '" + cPd2__  + "' ) "
cQuery_ += " AND SPC.PC_ABONO = '' "
cQuery_ += " AND (SPC.PC_FILIAL + SPC.PC_MAT) IN "

cQuery_ += "( "
cQuery_ += "SELECT (SPCX.PC_FILIAL+SPCX.PC_MAT) FROM " + RETSQLNAME("SRA") + " SRAX, " + RETSQLNAME("SPC") + " SPCX "
cQuery_ += " WHERE 1=1 "
If !Empty(AllTrim(cFilx__))
	cQuery_ += " AND SPCX.PC_FILIAL = '" + cFilx__ + "' " 
EndIf
cQuery_ += " AND SPCX.PC_FILIAL = SRAX.RA_FILIAL "
cQuery_ += " AND SPCX.PC_MAT = SRAX.RA_MAT "
cQuery_ += " AND SRAX.RA_DEMISSA = '' "
cQuery_ += " AND SRAX.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRAX.RA_CATFUNC = 'M' "
cQuery_ += " AND SPCX.PC_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPCX.PC_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND (SPCX.PC_PD = '" + cPd__ + "' OR SPCX.PC_PD = '" + cPd2__  + "' ) "
cQuery_ += " AND SPCX.PC_ABONO = '' "
cQuery_ += " GROUP BY SPCX.PC_FILIAL, SPCX.PC_MAT "
cQuery_ += " HAVING COUNT(*) >= " + AllTrim(nDiasC_)
cQuery_ += ") "

cQuery_ += " AND SRA.D_E_L_E_T_ <> '*' "
cQuery_ += " AND SPC.D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SPC.PC_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 
/*
	If cChv__ == "04033816"	
		xnx := 0 
	EndIf
*/
	If cChv__ == (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT) 

		If (dDtaOld + 1) == StoD(ARQTRB->PC_DATA) 

			//ATRIBUINDO O 1º DO CICLO DE FALTAS
			If nDc_ = 1 .And. nDcP_ = 1
				dDtaInx := dDtaOld
			EndIf

			//CONTANDO OS DIAS CONSECUTIVOS
			If ARQTRB->PC_PD == cPd__
				nDc_++
			ElseIf ARQTRB->PC_PD == cPd2__
				nDcP_++
			EndIf
		
		Else
			
			If (nDc_ + nDcP_) >= 7

				//Retiro 1 dos contadores, pois foi adicinado na abertura da contagem do ciclo
				nDc_	:= (nDc_-1)
				
				nPosyz__ := 0 		     
	     		If (nPosyz__ := ASCAN(aDc__,{|x| x[1] + x[2] == cFil__ + cMat__ })) = 0  
				aADd(aDc__,{cFil__,;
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
							nDc_,;
							nDcP_,;
							dDtaInx,;
							cTele_,;	
							cEmail_,;	
							cEnd_,;	
							cNUm_,;	
							cBair_,;	
							cCid__,;	
							cEstd_,;	
							cCep_,;
							cDDD_,;
							cCmpL_})	
				EndIf
			EndIf

			nDc_ := 1
			nDcP_:= 1 
			dDtaInx := CTOD("//")
		EndIf
	
	Else

		If (nDc_ + nDcP_) >= Val(nDiasC_)

			//Retiro 1 dos contadores, pois foi adicinado na abertura da contagem do ciclo
			nDc_	:= (nDc_-1)

			nPosyz__ := 0 		     
	     	If (nPosyz__ := ASCAN(aDc__,{|x| x[1] + x[2] == cFil__ + cMat__ })) = 0  
			aADd(aDc__,{cFil__,;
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
						nDc_,;
						nDcP_,;
						dDtaInx,;
						cTele_,;	
						cEmail_,;	
						cEnd_,;	
						cNUm_,;	
						cBair_,;	
						cCid__,;	
						cEstd_,;	
						cCep_,;
						cDDD_,;
						cCmpL_})	
			EndIf		
		EndIf

		nDc_ := 1
		nDcP_:= 1 
		dDtaInx := CTOD("//")
		
	EndIf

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
dDtaOld   := StoD(ARQTRB->PC_DATA)
dDtaAdmis := StoD(ARQTRB->RA_ADMISSA)
cPdOld__  := ARQTRB->PC_PD
cTele_	  := ARQTRB->RA_NUMCELU
cEmail_	  := ARQTRB->RA_EMAIL
cEnd_	  := ARQTRB->RA_LOGRDSC
cNUm_	  := ARQTRB->RA_LOGRNUM
cBair_	  := ARQTRB->RA_BAIRRO
cCid__	  := ARQTRB->RA_MUNICIP
cEstd_	  := ARQTRB->RA_ESTADO
cCep_	  := ARQTRB->RA_CEP
cDDD_	  := ARQTRB->RA_DDDCELU
cCmpL_	  := ARQTRB->RA_COMPLEM

cChv__	:= (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)

ARQTRB->(dbSkip()) 
EndDo 

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

aSort(aDc__,,,{ |x,y| x[1]+x[2] < y[1]+y[2] })

If Len(aDc__) > 0 
	For xnx := 1 To Len(aDc__)
		
		oExcel:ADDROW		("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",{aDc__[xnx,01],;
															        aDc__[xnx,02],;
																	aDc__[xnx,03],;
																	aDc__[xnx,04],;
																	aDc__[xnx,23],;
																	aDc__[xnx,15],;
																	aDc__[xnx,16],;
																	aDc__[xnx,17],;
																	aDc__[xnx,18],;
																	aDc__[xnx,24],;
																	aDc__[xnx,19],;
																	aDc__[xnx,20],;
																	aDc__[xnx,21],;
																	aDc__[xnx,22],;
																	aDc__[xnx,05],;
																	aDc__[xnx,06],;
																	aDc__[xnx,07],;
																	aDc__[xnx,08],;
																	aDc__[xnx,09],;
																	aDc__[xnx,10],;
																	aDc__[xnx,11],;
																	aDc__[xnx,14],;
																	aDc__[xnx,12],;
																	aDc__[xnx,12]+aDc__[xnx,13]})
																	//IIF(aDc__[xnx,13] < 5, 5,aDc__[xnx,13])  })	

	Next

EndIf	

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
