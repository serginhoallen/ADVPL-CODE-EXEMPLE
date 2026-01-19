#include "rwmake.ch"     
#include "topconn.ch"

User Function RelFalSAbo()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("WRTMMKO"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - Faltas nao Abononadas") 

//aAdd(aRegs,{cPerg,"01","Filial      :","","","mv_ch1","C",002,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"01","PF - Dt Inic:","","","mv_ch2","D",008,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","PF - Dt Fim :","","","mv_ch3","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","PA - Dt Inic:","","","mv_ch4","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","PA - Dt Fim :","","","mv_ch5","D",008,0,0,"G","","mv_par04","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   
Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Faltas nao Abononadas" ) ) 
AADD(aSays,OemToAnsi("PF - Periodo Fechado" ) ) 
AADD(aSays,OemToAnsi("PA - Periodo Aberto" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	MsAguarde({|lEnd| fGerX__(@lEnd)},"Geracao...","Gerando informacoes ...",.T.)   
Endif

Return Nil

Static Function fGerX__(lEnd)
           
Local cPathArq	 := "C:\TEMP\REL_FALTAS_SEM_ABONOS.XML" 
Local cQuery_    := ""
//Local nVzx__	 := 0 
Local nnx		 := 0 

Private cFilx__ := ""
Private dPFIni_ := AllTrim(DTOS(mv_par01))
Private dPFFim_ := AllTrim(DTOS(mv_par02)) 

Private dPAIni_ := AllTrim(DTOS(mv_par03))
Private dPAFim_ := AllTrim(DTOS(mv_par04)) 

Private aInfo__	 := {}
Private aEmp__	 := {}
Private oExcel 	 := FWMSEXCEL():NEW()  

//CARREGANDO DADOS DA EMPRESA
//fCarEmp()

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("FALTAS_SEM_ABONO") 
OEXCEL:ADDTABLE 	("FALTAS_SEM_ABONO", "FUNCIONARIOS")   
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'FILIAL'		  		 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'MATRICULA'		  					,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'CONC'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'NOME'								,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'NOME CARGO'						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'CPF'			 					,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'DATA'			 					,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'COD EVENTO'						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'TIPO MARC'							,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'AUSENCIA'							,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'QTD CALC'							,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'MOTIVO ABONO'						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'QTD ABONADA'						,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'COD CC'							,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'DESC CC'							,1 ,1) 
OEXCEL:ADDCOLUMN	("FALTAS_SEM_ABONO", "FUNCIONARIOS",'DESLIGAMENTO'						,1 ,1) 

//For nVzx__ := 1 To Len(aEmp__)

//cFilx__ := ""
//cFilx__ := aEmp__[nVzx__,2]

cQuery_ := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPH") + " SPH "
cQuery_ += " WHERE SPH.PH_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPH.PH_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SPH.PH_FILIAL = '" + cFilx__ + "' " 
cQuery_ += " AND SPH.PH_DATA >= '" + dPFIni_ + "' " 
cQuery_ += " AND SPH.PH_DATA <= '" + dPFFim_ + "' " 
cQuery_ += " AND SPH.PH_PD = '519' " //CONSIDERANDO APENAS O EVENTO DE FALTA INTEGRAL
cQuery_ += " AND SPH.PH_ABONO = '' " //CONSIDERANDO APENAS SEM ABONO
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SPH.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SPH.PH_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 

	aADd(aInfo__,{	ARQTRB->RA_FILIAL,;
					ARQTRB->RA_MAT,;
					ARQTRB->RA_FILIAL + ARQTRB->RA_MAT,;
					ARQTRB->RA_NOME,;
					UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))),;
					ARQTRB->RA_CIC,;
					StoD(ARQTRB->PH_DATA),;
					"519",;
					"FALTA",;
					"1",;
					ARQTRB->PH_QUANTC,;
					UPPER(AllTrim(GetAdvFVal( "SP6", "P6_DESC" , XFILIAL("SP6") + ARQTRB->PH_ABONO ))),;
					ARQTRB->PH_QTABONO,;
					ARQTRB->RA_CC,;
					UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))),;
					StoD(ARQTRB->RA_DEMISSA)})


ARQTRB->(dbSkip()) 
EndDo 

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

cQuery_ := ""
cQuery_ := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SPC") + " SPC "
cQuery_ += " WHERE SPC.PC_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPC.PC_MAT = SRA.RA_MAT "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SPC.PC_FILIAL = '" + cFilx__ + "' " 
cQuery_ += " AND SPC.PC_DATA >= '" + dPAIni_ + "' " 
cQuery_ += " AND SPC.PC_DATA <= '" + dPAFim_ + "' " 
cQuery_ += " AND SPC.PC_PD = '519' " //CONSIDERANDO APENAS O EVENTO DE FALTA INTEGRAL
cQuery_ += " AND SPC.PC_ABONO = '' " //CONSIDERANDO APENAS SEM ABONO
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SPC.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SRA.RA_FILIAL, SRA.RA_MAT, SPC.PC_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARTRB") > 0
	dbSelectArea("ARTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARTRB" 
                                                                     
DBSelectArea("ARTRB") 
dbGoTop()          
While !ARTRB->(EOF()) 

	aADd(aInfo__,{	ARTRB->RA_FILIAL,;
					ARTRB->RA_MAT,;
					ARTRB->RA_FILIAL + ARTRB->RA_MAT,;
					ARTRB->RA_NOME,;
					UPPER(AllTrim(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARTRB->RA_CODFUNC ))),;
					ARTRB->RA_CIC,;
					StoD(ARTRB->PC_DATA),;
					"519",;
					"FALTA",;
					"1",;
					ARTRB->PC_QUANTC,;
					UPPER(AllTrim(GetAdvFVal( "SP6", "P6_DESC" , XFILIAL("SP6") + ARTRB->PC_ABONO ))),;
					ARTRB->PC_QTABONO,;
					ARTRB->RA_CC,;
					UPPER(AllTrim(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARTRB->RA_CC ))),;
					StoD(ARTRB->RA_DEMISSA)})


ARTRB->(dbSkip()) 
EndDo 

If Select("ARTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARTRB")
    dbCloseArea()
EndIf 

//Next

If len(aInfo__) > 0 

	aSort(aInfo__,,,{ |x,y| x[1]+x[2]+DtoS(x[7]) < y[1]+y[2]+DtoS(y[7]) })

	For nnx := 1 To Len(aInfo__)

		oExcel:ADDROW	("FALTAS_SEM_ABONO", "FUNCIONARIOS",{	aInfo__[nnx,01],;
																aInfo__[nnx,02],;
																aInfo__[nnx,03],;
																aInfo__[nnx,04],;
																aInfo__[nnx,05],;
																aInfo__[nnx,06],;
																aInfo__[nnx,07],;
																aInfo__[nnx,08],;
																aInfo__[nnx,09],;
																aInfo__[nnx,10],;
																aInfo__[nnx,11],;
																aInfo__[nnx,12],;
																aInfo__[nnx,13],;
																aInfo__[nnx,14],;
																aInfo__[nnx,15],;
																aInfo__[nnx,16]})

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
	If (nPos := ASCAN(aEmp__,{|x| x[1]+X[2] == cEmpAnt + SM0->M0_CODFIL })) = 0 
		aAdd(aEmp__,{SM0->M0_CODIGO,SM0->M0_CODFIL,StrTran(UPPER(ALLTRIM(SM0->M0_FILIAL)),"-","")})  
	EndIf
dbSkip()
EndDo

SM0->(DBCLOSEAREA())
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
