#include "rwmake.ch"     
#include "topconn.ch"

User Function IRLR001()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("XXIRLR001" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private lAbortPrint := .F.
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Relatorio Status - (Admissao/Demissao/Transferencia)") 

	
	aAdd(aRegs,{cPerg,"01","Filial De     ?","","","mv_ch3","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_ch4","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0",""})
	aAdd(aRegs,{cPerg,"03","Matricula De  ?","","","mv_ch5","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	aAdd(aRegs,{cPerg,"04","Matricula Ate ?","","","mv_ch6","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	aAdd(aRegs,{cPerg,"05","C Custo   De  ?","","","mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	aAdd(aRegs,{cPerg,"06","C Custo Ate   ?","","","mv_ch6","C",10,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
	Aadd(aRegs,{cPerg,"07","Data De       ?","","","mv_ch1","D",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	Aadd(aRegs,{cPerg,"08","Data Ate      ?","","","mv_ch2","D",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	aAdd(aRegs,{cPerg,"09","Caminho Arq   ?","","","mv_ch3","C",50,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","   ",""})
	
	ValidPerg(aRegs,cPerg) 
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Rotina especifica para geracao de Relatorio Status - (Admissao/Demissao/Transferencia)" ) ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| GeraArq__(),"Gerando arquivo ..."}) 
	Endif	

Return Nil

*------------------------------------*
//INICIANDO A GERACAO DO ARQUIVO    //
*------------------------------------*
Static Function GeraArq__()

Local nRet			:= 0 
Local cTxt_			:= ""
Local cSts_			:= ""
Private cFilDe		:= MV_PAR01
Private cFilAte		:= MV_PAR02
Private cMatde      := MV_PAR03
Private cMatAte		:= MV_PAR04
Private cCCDe		:= MV_PAR05
Private cCCAte		:= MV_PAR06
Private dDtaIni		:= DtoS(MV_PAR07)
Private dDtaFim		:= DtoS(MV_PAR08)
Private cPathArq	:= MV_PAR09
Private aDds1		:= {}

/*
ARRAY - aDds1

[01] - FILIAL
[02] - MATRICULA
[03] - NOME
[04] - CENTRO DE CUSTO
[05] - DESC CENTRO DE CUSTO
[06] - FUNCAO
[07] - DESC FUNCAO
[08] - DTA ADMISSAO
[09] - DTA DEMISSAO
[10] - SIT FOLHA
[11] - JORNADA DE TRABALHO
[12] - DTA ALTERACAO SALARIAL
[13] - TIPO ALTERACAO SALARIAL
[14] - DTA TRANSFERENCIA
[15] - FILIAL DE
[16] - FILIAL PARA
[17] - MATRICULA DE
[18] - MATRICULA PARA
[19] - CC DE 
[20] - CC PARA
*/

*----------------------------------------------------*
// CARREGANDO DADOS CONFORME PARAMETROS DO USUARIO //
*----------------------------------------------------*
MsAguarde({|lEnd| fCarDds_(@lEnd)},"Aguarde...","Processando...",.T.)   
aSort(aDds1,,,{ |X,Y| X[1]+X[4]+X[3] < Y[1]+Y[4]+y[3]}) //FILIAL+CC+NOME

MsAguarde({|lEnd| fSr7Dds_(@lEnd)},"Aguarde...","Carregando Alteracoes Salariais...",.T.) 
MsAguarde({|lEnd| fSrEDds_(@lEnd)},"Aguarde...","Carregando Historico de Transferencia...",.T.) 

If Len(aDds1) > 0 
	
	*-------------------------------------------------*
	// COMANDOS PARA CONSULTAR E/OU CRIAR O ARQUIVO //
	*-------------------------------------------------*
	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
		
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF
	
	nHandle	:= FCREATE(cPathArq)
	
	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
	    Return
	EndIF
	
	*------------------------------------*
	// GRAVANDO O CABECALHO DO ARQUIVO  //
	*------------------------------------*
	cCabec := "FILIAL;MATRICULA;NOME;COD CC;DESC CC;COD FUNCAO;DESC FUNCAO;DTA ADMISSAO;DTA DEMISSAO;SIT FOLHA;JORNADA DE TRABALHO;"
	cCabec += "DTA ALT SALARIAL;TIPO ALT SALARIAL;DTA TRANSFERENCIA;FILIAL DE;FILIAL PARA;MATRICULA DE;MATRICULA PARA;CC DE; DESC CC; CC PARA; DESC CC;"
	cCabec += CHR(13)+CHR(10)
	fWrite(nHandle,cCabec)
	
	*---------------------------------*
	// GRAVANDO OS DADOS NO ARQUIVO  //
	*---------------------------------*
	For nz := 1 To Len(aDds1)
       	       	
       	
			cTxT_ 	 := aDds1[nz,1] + ";" 															
			cTxT_    += aDds1[nz,2] + ";" 
			cTxT_    += aDds1[nz,3] + ";"								
			cTxT_    += aDds1[nz,4] + ";"	
			cTxT_    += aDds1[nz,5] + ";"				
			cTxT_    += aDds1[nz,6] + ";"	
			cTxT_    += aDds1[nz,7] + ";"	
			cTxT_    += Substr(aDds1[nz,8],7,2) + "/" + Substr(aDds1[nz,8],5,2) + "/" + Substr(aDds1[nz,8],1,4) + ";"	
			cTxT_    += Substr(aDds1[nz,9],7,2) + "/" + Substr(aDds1[nz,9],5,2) + "/" + Substr(aDds1[nz,9],1,4) + ";"	
			
			If aDds1[nz,10] ==  "A"
				cTxT_    +=  "AFASTADO" + ";"
			ElseIf aDds1[nz,10] ==  "D"
				cTxT_    +=  "DEMITIDO" + ";"
			ElseIf aDds1[nz,10] ==  "F"
				cTxT_    +=  "FERIAS" + ";"
			Else
				cTxT_    +=  "ATIVO" + ";"
			EndIf
			
			cTxT_    += Transform(aDds1[nz,11],"@99.99") + ";"	
			cTxT_    += Substr(aDds1[nz,12],7,2) + "/" + Substr(aDds1[nz,12],5,2) + "/" + Substr(aDds1[nz,12],1,4) + ";"	
			cTxT_    += aDds1[nz,13] + ";"
			cTxT_    += Substr(aDds1[nz,14],7,2) + "/" + Substr(aDds1[nz,14],5,2) + "/" + Substr(aDds1[nz,14],1,4) + ";"
			cTxT_    += aDds1[nz,15] + ";"
			cTxT_    += aDds1[nz,16] + ";"
			cTxT_    += aDds1[nz,17] + ";"
			cTxT_    += aDds1[nz,18] + ";"
			cTxT_    += aDds1[nz,19] + ";"
			cTxT_    += aDds1[nz,20] + ";"
			cTxT_    += aDds1[nz,21] + ";"
			cTxT_    += aDds1[nz,22] + ";"			
				
		cTxT_ += CHR(13)+CHR(10)
		fWrite(nHandle,cTxT_)
	Next
	
	*----------------------*
	// FECHANDO O ARQUIVO //
	*----------------------*
	Fclose(nHandle)
	MsgAlert("Rotina concluida !")
Else
	MsgStop("Nao existem dados a serem impressos !")
EndIf

Return()

*----------------------------------------*
// FUNCAO -> CARREGANDO OS DADOS (SRA)  //
*----------------------------------------*
Static Function fCarDds_(lEnd)

Local xaRea		:= GetArea()
Local cQry_ 	:= "" 

/*
ARRAY - aDds1

[01] - FILIAL
[02] - MATRICULA
[03] - NOME
[04] - CENTRO DE CUSTO
[05] - DESC CENTRO DE CUSTO
[06] - FUNCAO
[07] - DESC FUNCAO
[08] - DTA ADMISSAO
[09] - DTA DEMISSAO
[10] - SIT FOLHA
[11] - JORNADA DE TRABALHO
[12] - DTA ALTERACAO SALARIAL
[13] - TIPO ALTERACAO SALARIAL
[14] - DTA TRANSFERENCIA
[15] - FILIAL DE
[16] - FILIAL PARA
[17] - MATRICULA DE
[18] - MATRICULA PARA
[19] - CC DE 
[20] - DESC CC DE
[21] - CC PARA
[22] - DESC CC PARA
*/
	cQry_ := " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("CTT") + " B "
	cQry_ += " WHERE A.RA_FILIAL >= '" +cFilDe+ "' AND A.RA_FILIAL <= '" +cFilAte+ "' "
	cQry_ += " AND A.RA_MAT >= '" +cMatde+ "' AND A.RA_MAT <= '" +cMatAte+ "' "
	cQry_ += " AND A.RA_CC >= '" +cCCDe+ "' AND A.RA_CC <= '" +cCCAte+ "' "
	cQry_ += " AND ((A.RA_DEMISSA >= '" + dDtaIni + "' AND A.RA_DEMISSA <= '" + dDtaFim + "' AND A.RA_AFASFGT <> '5' ) OR A.RA_DEMISSA = '') "
	cQry_ += " AND A.RA_CC = B.CTT_CUSTO "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 
		
		aADd(aDds1,{VRB_1->RA_FILIAL,;
					VRB_1->RA_MAT,;
					VRB_1->RA_NOMECMP,;
					VRB_1->RA_CC,;
					VRB_1->CTT_DESC01,;
					VRB_1->RA_CODFUNC,;
					VRB_1->RA_CPLFUN,;
					VRB_1->RA_ADMISSA,;
					VRB_1->RA_DEMISSA,;
					VRB_1->RA_SITFOLH,;
					VRB_1->RA_XHRSDIA,;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					""})
	
		VRB_1->(dbSkip()) 
	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf 

RestArea(xaRea)
Return

*----------------------------------------*
// FUNCAO -> CARREGANDO OS DADOS (SR7)  //
*----------------------------------------*
Static Function fSr7Dds_(lEnd)

Local xaRea1    := GetArea()
Local cQry1_ 	:= "" 
Local cChv		:= "@!" 
Local nx		:= 0 
Local nPos		:= 0 

For nx := 1 To Len(aDds1)

	cQry1_ := " SELECT * FROM " + RETSQLNAME("SR7") + " A, " + RETSQLNAME("SX5") + " B "
	cQry1_ += " WHERE A.R7_FILIAL = '" +aDds1[nx,1]+ "' AND A.R7_MAT = '" +aDds1[nx,2]+ "' "
	cQry1_ += " AND A.R7_TIPO = B.X5_CHAVE "
	cQry1_ += " AND B.X5_TABELA = '41' "
	cQry1_ += " AND A.R7_TIPO <> '003' "
	cQry1_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry1_ += " AND B.D_E_L_E_T_ <> '*' "
	cQry1_ += " ORDER BY A.R7_DATA DESC "
	
	cQry1_ := CHANGEQUERY(cQry1_)                  
		                                   
	If Select("SR7NEW") > 0
		dbSelectArea("SR7NEW")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry1_ NEW ALIAS "SR7NEW" 
		                                                                   
	DBSelectArea("SR7NEW") 
	dbGoTop()          
	While !SR7NEW->(EOF()) 
	
		IF (cChv <> (SR7NEW->R7_FILIAL + SR7NEW->R7_MAT))
			If (nPos := Ascan(aDds1,{ |x| x[1] = SR7NEW->R7_FILIAL .and. x[2] = SR7NEW->R7_MAT })) > 0
				aDds1[nPos,12] := SR7NEW->R7_DATA
				aDds1[nPos,13] := SR7NEW->X5_DESCRI
			EndIf
		EndIf
	
		SR7NEW->(dbSkip()) 
		cChv := (SR7NEW->R7_FILIAL + SR7NEW->R7_MAT)
	EndDo
Next
				
If Select("SR7NEW") > 0 
	dbSelectArea("SR7NEW")
    dbCloseArea()
EndIf 
	
RestArea(xaRea1)
Return


*----------------------------------------*
// FUNCAO -> CARREGANDO OS DADOS (SRE)  //
*----------------------------------------*
Static Function fSrEDds_(lEnd)

Local xaRea2    := GetArea()
Local cQry2_ 	:= "" 
Local cChv		:= "@!" 
Local nx		:= 0 
Local nPos		:= 0 

For nx := 1 To Len(aDds1)

	cQry2_ := " SELECT * FROM " + RETSQLNAME("SRE") + " A, " + RETSQLNAME("CTT") + " B " 
	cQry2_ += " WHERE A.RE_FILIALP = '" +aDds1[nx,1]+ "' AND A.RE_MATP = '" +aDds1[nx,2]+ "' "
	cQry2_ += " AND A.RE_CCD = B.CTT_CUSTO "
	cQry2_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry2_ += " AND B.D_E_L_E_T_ <> '*' "
	cQry2_ += " ORDER BY A.RE_DATA DESC "
	
	cQry2_ := CHANGEQUERY(cQry2_)                  
		                                   
	If Select("SRENEW") > 0
		dbSelectArea("SRENEW")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry2_ NEW ALIAS "SRENEW" 
		                                                                   
	DBSelectArea("SRENEW") 
	dbGoTop()          
	While !SRENEW->(EOF()) 
	
		IF (cChv <> (SRENEW->RE_FILIALP + SRENEW->RE_MATP))
			If (nPos := Ascan(aDds1,{ |x| x[1] = ALLTRIM(SRENEW->RE_FILIALP) .and. x[2] = SRENEW->RE_MATP })) > 0
				aDds1[nPos,14] := SRENEW->RE_DATA
				aDds1[nPos,15] := Alltrim(SRENEW->RE_FILIALD)
				aDds1[nPos,16] := AllTrim(SRENEW->RE_FILIALP)
				aDds1[nPos,17] := SRENEW->RE_MATD
				aDds1[nPos,18] := SRENEW->RE_MATP
				aDds1[nPos,19] := SRENEW->RE_CCD
				aDds1[nPos,20] := POSICIONE("CTT",1,XFILIAL("CTT")+SRENEW->RE_CCD,"CTT_DESC01")
				aDds1[nPos,21] := SRENEW->RE_CCP
				aDds1[nPos,22] := POSICIONE("CTT",1,XFILIAL("CTT")+SRENEW->RE_CCP,"CTT_DESC01")
			EndIf
		EndIf
	
		SRENEW->(dbSkip()) 
		cChv := (SRENEW->RE_FILIALP + SRENEW->RE_MATP)
	EndDo
Next
				
If Select("SRENEW") > 0 
	dbSelectArea("SRENEW")
    dbCloseArea()
EndIf 
	
RestArea(xaRea2)
Return