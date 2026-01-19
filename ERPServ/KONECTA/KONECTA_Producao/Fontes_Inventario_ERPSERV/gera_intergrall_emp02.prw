#include "rwmake.ch"                                                                                
#Include "topconn.ch"  
#Define CRLF Chr(13) + Chr(10) 

User Function GESTAO2(aParam)

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= SUBSTR("GERA_5" + SPACE(10),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia 
Local cTextAviso 	:= "" 
//Local cDtaEnv_		:= ""
	
If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]     
	
	RpcSetEnv(_cEmp, _cFil,, 'GPE' )  
	
/*	cDtaEnv_ := GetMv("MV_XDTAGE2") // CONTROLE DE EXECUCAO DO ARQUIVO GESTAO  
		
	 //If (SUBSTR(Time(),1,8) > "04:00:00") .AND. (SUBSTR(Time(),1,8) < "04:01:30") 
	 If DtoS(date()) <> cDtaEnv_
	 	ConOut("ARQUIVO GESTAO -->> Garantindo apenas uma geracao diaria !")
	 	ConOut("ARQUIVO GESTAO -->> Execucao Iniciada !")
	 	PutMv("MV_XDTAGE2",DtoS(date()))
	 Else
	 	ConOut("ARQUIVO GESTAO -->> Garantindo apenas uma geracao diaria !")
	 	ConOut("ARQUIVO GESTAO -->> Execucao abortada !")
	 	Return
	 EndIf
*/
EndIf
	                                               
If !_lJob //Verifica se a rotina esta sendo executada pelo JOB ou pelo Usuario - Executada pelo Usuario

	Private lAbortPrint := .F.
	Private cFilSRA   := ""  
	Private lExport   := .F.
		
	cCadastro := OemToAnsi("Exportar Cadastro Intergrall") 
	
	Aadd(aRegs,{cPerg,"01","Nome Arquivo   ?","","","mv_ch1","C",030,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	Aadd(aRegs,{cPerg,"02","Filial De      ?","","","mv_ch2","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"03","Filial Ate     ?","","","mv_ch3","C",002,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"04","Matricula De   ?","","","mv_ch4","C",006,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"05","Matricula Ate  ?","","","mv_ch5","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"06","C. Custo de    ?","","","mv_ch6","C",010,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"07","C. Custo ate   ?","","","mv_ch7","C",010,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})	
	
	ValidPerg(aRegs,cPerg) 
		
	Pergunte(cPerg,.F.)   
		   
	AADD(aSays,OemToAnsi("Exportar Funcionários para o Intergrall Gestão" ) ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
			
	FormBatch( cCadastro, aSays, aButtons ) 
	
	
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
	If nOpca == 1
		Processa({|lEnd| GeraArq__(),"Geracao"})
		IF lExport 
			MsgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR01)) 
		EndIF
	Endif

Else //Verifica se a rotina esta sendo executada pelo JOB - Executada pelo JOB

   GeraArq__(_lJob, _cEmp, _cFil)
   ConOut("Execucao concluida !")
   
EndIF

Return

*------------------------------------*
//INICIANDO A GERACAO DO ARQUIVO    //
*------------------------------------*
Static Function GeraArq__()

Local cQuery		:= ""
Local cTxT			:= "" 
Local nRet     
Local cFilMat 		:= ""   
Local cHor1 		:= ""
Local cHor2 		:= ""
Local cHor3 		:= ""
Local cHor4 		:= ""
Local cFer__		:= ""
Local cSR8__		:= "" 
Local cSM7__		:= "" 
Local Grv_ 			:= .T.   
Local cCEP			:= ""
Local _cnt_			:= 0
Local nLocSPJ       := 0 
Local nLocSPF       := 0
Local nLocSRH		:= 0    
Local nLocSR8		:= 0 
Local nLocSM7		:= 0 
Local fcs			:= 0
Local cVT__			:= "" 
Local cDepto__		:= ""
Local cDescDepto__  := ""
Local cMeio__		:= ""
Private cFilDe		:= ""
Private cFilAte		:= ""
Private cMatDe		:= ""
Private cMatAte		:= ""
Private cCCDe		:= ""
Private cCCAte 		:= "" 
Private  cPathArq 	:= ""      
Private cName__ 	:= "konecta_gestao_"+dtos(Date())+ "_" + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"  
Private nQtd__		:= 	nPos := 0          
Private aSRAf_		:= {}  
Private aSr8__		:= {}
Private aSM7__		:= {}
Private _cDtIni 	:= _cDtFim 	:= ""
Private _cSr8Ini    := _cSr8Fim := ""
Private _aTurn		:= {}
Private _aSpf       := {}
Private _cFimPerP   := ""
Private cFil__		:= ""
Private cMat__		:= ""
Private cSeman_:=c1e_:=c1s_:=c2e_:=c2s_:=c1e_2:=c1s_2:=c2e_2:=c2s_2:=c1e_3:=c1s_3:=c2e_3:=c2s_3 := "00:00" 

If !_lJob 

	cPathArq := AllTrim(mv_par01) 
	cFilDe	:= MV_PAR02
	cFilAte	:= MV_PAR03
	cMatDe	:= MV_PAR04
	cMatAte	:= MV_PAR05
	cCCDe	:= MV_PAR06
	cCCAte 	:= MV_PAR07  

Else  

	cPathArq := "\system\integracao\retorno\tmp_" + cName__     
	//cPathArq := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\retorno\tmp_" + cName__     
	cFilDe	:= "01"
	cFilAte	:= "99"
	cMatDe	:= "000000"
	cMatAte	:= "999999"
	cCCDe	:= "0000000000"
	cCCAte 	:= "9999999999"
	  
EndIF

/*
If _lJob 
	RpcSetEnv(_cEmp, _cFil,, 'GPE' )   
EndIf
*/
	              
nHandle	:= FCREATE(cPathArq)
If !_lJob 	

	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
	    Return
	EndIF
	
Else

	IF Ferror() # 0 .AND. nHandle = -1
		If File(cArqAtu) 
		ConOut("Arquivo "+cPathArq+" , ja existente !")
	 	Return  
	 	endif
	EndIF

EndIf       

*----------------------------------*
//CARREGANDO OS TURNOS UTILIZADOS //
*----------------------------------*
fCarTurn_()

*----------------------------*
//CARREGANDO TROCA DE TURNO //
*----------------------------*
_cFimPerP := SubsTR(GetMv("MV_PONMES"),1,8) //PRIMEIRO DIA DO PERIODO DE PONTO ATUAL
fCarSPF_()   

*---------------------------------------------------------*
//FILTRANDO FUNCIONARIOS EM FERIAS REALIZADAS NO PERIODO //
*---------------------------------------------------------*
fCarSrh_()
                                                           
*---------------------------------------------------*
//FILTRANDO FUNCIONARIOS EM AFASTAMENTO NO PERIODO //
*---------------------------------------------------*
fCarSr8_() 

*-------------------------*
//FILTRANDO FUNCIONARIOS //
*-------------------------*
cQuery := "SELECT * FROM "
cQuery += RETSQLNAME("SRA") + " A, "  + RETSQLNAME("CTT") + " C "
cQuery += " WHERE A.RA_FILIAL >= '"+cFilDe+"' AND A.RA_FILIAL <= '"+cFilAte+"'"
cQuery += " AND A.RA_MAT >= '"+cMatDe+"' AND A.RA_MAT <= '"+cMatAte+"'" 
cQuery += " AND A.RA_CC >= '"+cCcDe+"' AND A.RA_CC <= '"+cCcAte+"'"
//cQuery += " AND A.RA_DEMISSA = '' AND A.RA_SITFOLH <> 'D' "
cQuery += " AND (A.RA_DEMISSA = '' OR A.RA_DEMISSA >= '20220101') "
cQuery += " AND A.RA_AFASFGT NOT IN ('N1','N2','N3') "
cQuery += " AND A.RA_CATFUNC <> 'P'"
cQuery += " AND A.RA_FILIAL = C.CTT_FILIAL   "
cQuery += " AND A.RA_CC = C.CTT_CUSTO   "     
cQuery += " AND A.D_E_L_E_T_<>'*' "
cQuery += " AND C.D_E_L_E_T_<>'*' "
cQuery += " ORDER BY A.RA_FILIAL, A.RA_MAT " 
cQuery := CHANGEQUERY(cQuery)

If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"  
                                                                   
DBSelectArea("ARQTRB") 
dbGoTop()             
While !ARQTRB->(EOF())   
	
	nLocSPF := 0
	nLocSRH := 0 
	nLocSR8 := 0
	nLocSPJ := 0 
	nLocSM7 := 0 
	cTurn__ := ""
	cSeqT__ := "" 
	cTxT 	:= "" 
	cHor1 	:= "00:0000:0000:0000:00"
	cHor2 	:= "00:0000:0000:0000:00"
	cHor3 	:= "00:0000:0000:0000:00"
	cFer__	:= ""
	cSR8__  := ""
	cCep 	:= StrZero(Val(ARQTRB->RA_CEP),8)
	cCep 	:= Substr(cCep,1,5)+"-"+Substr(cCep,6,3)
	_cSr8Ini:= "" 
	_cSr8Fim:= "" 
	_cDtIni := ""
	_cDtFim := ""                                                                   
	
	nQtd__++
	                              	
	cTxT := "K"				  		+ Space(00)
	cTxT += ARQTRB->RA_FILIAL  				   		
	cTxT += ARQTRB->RA_MAT		   					
	cTxT += ARQTRB->RA_NOMECMP	   					
	cTxT += ARQTRB->RA_CODFUNC	   					
	//cTxT += ARQTRB->RA_CPLFUN	   					
	cTxT += fDesc('SRJ',ARQTRB->RA_CODFUNC,'RJ_DESC') + Space(20)
	cTxT += ARQTRB->RA_CC //+ Space(01)					
	cTxT += ARQTRB->CTT_DESC01						
	cTxT += Str(ARQTRB->RA_HRSDIA, 6, 2)			
	cTxT += Substr(ARQTRB->RA_ADMISSA,7,2) + "/" + Substr(ARQTRB->RA_ADMISSA,5,2) + "/" + Substr(ARQTRB->RA_ADMISSA,1,4)
	cTxT += ARQTRB->RA_PIS						
	cTxT += ARQTRB->RA_CIC    					
	cTxT += ARQTRB->RA_RG						
	cTxT += ARQTRB->RA_RGORG								
	cTxT += ARQTRB->RA_RGUF						
	cTxT += Substr(ARQTRB->RA_DTRGEXP,7,2) + "/" +Substr(ARQTRB->RA_DTRGEXP,5,2) + "/" + Substr(ARQTRB->RA_DTRGEXP,1,4)			
	cTxT += ARQTRB->RA_NUMCP   	   	 			
	cTxT += ARQTRB->RA_SERCP   	 				
	cTxT += ARQTRB->RA_UFCP   	  				
	cTxT += Substr(ARQTRB->RA_DTCPEXP,7,2) + "/" +Substr(ARQTRB->RA_DTCPEXP,5,2) + "/" + Substr(ARQTRB->RA_DTCPEXP,1,4)	
	cTxT += ARQTRB->RA_ENDEREC   	  			
	cTxT += ARQTRB->RA_NUMENDE   	  		
	cTxT += Substr(ARQTRB->RA_COMPLEM,1,15)   	  		
	cTxT += ARQTRB->RA_BAIRRO   	  			
	cTxT += ARQTRB->RA_MUNICIP  	  			
	cTxT += ARQTRB->RA_ESTADO   	  			
	cTxT += cCep	     
	
	*-------------------------------*
	//BUSCANDO TURNO E REGRA ATUAL //
	*-------------------------------*		
	If (nLocSPF := Ascan( _aSpf , {|x| x[1]+x[2] == ARQTRB->RA_FILIAL + ARQTRB->RA_MAT  })) > 0
		cTurn__ := Left(Alltrim(_aSpf[nLocSPF,3]) + Space(03),3)
		cSeqT__ := Left(AllTrim(_aSpf[nLocSPF,4]) + Space(02),2)
		cReg_   := Left(AllTrim(_aSpf[nLocSPF,5]) + Space(02),2)
		
	Else
		cTurn__ := Left(AllTrim(ARQTRB->RA_TNOTRAB) + Space(03),3)
		cSeqT__ := LefT(Alltrim(ARQTRB->RA_SEQTURN) + Space(02),2)
		cReg_   := Left(Alltrim(ARQTRB->RA_REGRA)   + Space(02),2)
	EndIf	
	
	*---------------------------*
	//BUSCANDO HORARIOS NA SPJ //
	*---------------------------*		
	If (nLocSPJ := Ascan( _aTurn , {|x| x[2]+X[3] == cTurn__+ cSeqT__ })) > 0
		
		cHor1 := Iif(!Empty(_aTurn[nLocSPJ,4]),_aTurn[nLocSPJ,4],cHor1)
		cHor2 := _aTurn[nLocSPJ,5]
		cHor3 := _aTurn[nLocSPJ,6]		
	EndIf
	
	cTxT += cHor1
	cTxT += cHor2
	cTxT += cHor3
	                                                  
	*----------------------------*
	//BUSCANDO PERIODO DE FERIAS//
	*----------------------------*
	If ( nLocSRH := AsCan(aSRAf_, { |x| ARQTRB->RA_FILIAL + ARQTRB->RA_MAT  = X[1]})) > 0 
		_cDtIni := Substr(aSRAf_[nLocSRH,2],7,2) + "/" + Substr(aSRAf_[nLocSRH,2],5,2) + "/" + Substr(aSRAf_[nLocSRH,2],1,4)
		_cDtFim := Substr(aSRAf_[nLocSRH,3],7,2) + "/" + Substr(aSRAf_[nLocSRH,3],5,2) + "/" + Substr(aSRAf_[nLocSRH,3],1,4)
		If _cDtIni == _cDtFim
			cFer__ += "11/11/111111/11/1111"
		Else
			cFer__ += _cDtIni + _cDtFim 
		EndIf
	Else
		cFer__ += "11/11/111111/11/1111" 
	EndIf    
	
	cTxt += cFer__
	
	cTxT += cTurn__
	cTxT += cSeqT__
	cTxT += cReg_
	
	*----------------------------------*
	//BUSCANDO PERIODO DE AFASTAMENTO //
	*----------------------------------*
	If ( nLocSR8 := AsCan(aSr8__, { |x| ARQTRB->RA_FILIAL + ARQTRB->RA_MAT  = X[1]})) > 0 
		_cSr8Ini := Substr(aSr8__[nLocSR8,2],7,2) + "/" + Substr(aSr8__[nLocSR8,2],5,2) + "/" + Substr(aSr8__[nLocSR8,2],1,4)
		_cSr8Fim := Substr(aSr8__[nLocSR8,3],7,2) + "/" + Substr(aSr8__[nLocSR8,3],5,2) + "/" + Substr(aSr8__[nLocSR8,3],1,4)
		
		If !Empty(aSr8__[nLocSR8,2]) .And. EmpTy(aSr8__[nLocSR8,3]) 
		
			cSR8__ := _cSr8Ini + "11/11/1111" + aSr8__[nLocSR8,4]
		
		ElseIf !Empty(aSr8__[nLocSR8,2]) .And. !EmpTy(aSr8__[nLocSR8,3]) 
		
			cSR8__ := _cSr8Ini + _cSr8Fim + aSr8__[nLocSR8,4]
		
		Endif         

	Else
		cSR8__ := "11/11/111111/11/1111" + Space(03)
	EndIf  
	
	cTxT += cSR8__
	
	*---------------------------------------------*
	//FILTRANDO FUNCIONARIOS COM VALE TRANSPORTE //
	*---------------------------------------------* 
	cFil__ := ARQTRB->RA_FILIAL
	cMat__ := ARQTRB->RA_MAT 
	aSM7__ := {}
	cVT__  := ""	
	fCarSM7_()

	*---------------------------*
	//BUSCANDO VALE TRANSPORTE //
	*---------------------------*   
	If Len(aSM7__) > 0
		cVT__ := "S§" 
		For _cnt_ := 1 To Len(aSM7__)
			cVT__ += aSM7__[_cnt_,2]
			
			If _cnt_ <> Len(aSM7__)
				cVT__ += "§§" 	
			EndIf
			
		Next
		cVT__ += "§"    
		
		cVT__ += Space(33 - Len(cVT__))
		
	Else
		cVT__ := "N"+Space(32)
	EndIf
	
	cTxT += cVT__   	
	//cTxT += Left(AllTrim(Str(ARQTRB->RA_SALARIO)) + SPACE(12),12)
	cTxT += ARQTRB->RA_SEXO
	cTxT += Substr(ARQTRB->RA_NASC,7,2) + "/" +Substr(ARQTRB->RA_NASC,5,2) + "/" + Substr(ARQTRB->RA_NASC,1,4)	+ Space(00)
	cTxT += ARQTRB->RA_TELEFON 		+ Space(00)
	//cTxT += ARQTRB->RA_DEPTO	+ Space(00)
	//cTxt += Left(AllTrim(ARQTRB->RA_DEPTO) + Space(09),09)
	If Empty (ARQTRB->RA_DEPTO)
		cDepto__ := Space(09)
		cDescDepto__ := Space(30)
	Else
		cDepto__ := ARQTRB->RA_DEPTO
		cDescDepto__ := fDesc('SQB',ARQTRB->RA_DEPTO,'QB_DESCRIC',,SRA->RA_FILIAL) + Space(00)
	EndIf
	cTxT += cDepto__
	cTxT += cDescDepto__
	cTxT += ARQTRB->RA_DEFIFIS
	cTxT += ARQTRB->RA_NACIONA
	cTxT += ARQTRB->RA_GRINRAI
	cTxT += ARQTRB->RA_ESTCIVI
	cTxT += ARQTRB->RA_TIPOADM
	cTxT += Str(ARQTRB->RA_HRSMES, 6, 2)
	cTxT += ARQTRB->RA_RACACOR
	cTxT += ARQTRB->RA_SITFOLH
	cTxT += ARQTRB->RA_XAREA
	cTxT += ARQTRB->RA_SINDICA
	cTxT += Substr(ARQTRB->RA_DEMISSA,7,2) + "/" + Substr(ARQTRB->RA_DEMISSA,5,2) + "/" + Substr(ARQTRB->RA_DEMISSA,1,4)
	cTxT += ARQTRB->RA_NSOCIAL
	cTxT += ARQTRB->RA_XLOCAL
	cTxT += CRLF
	Fwrite(nHandle,cTxT)
		
ARQTRB->(dbSkip())    	
EndDo

If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

/*
NESTE MOMENTO E FECHADO O ARQUIVO TEMPORARIO
*/
Fclose(nHandle)

/*
NESTE MOMENTO E RENOMEADO O ARQUIVO TEMPORARIO PARA ARQUIVO OFICIAL
*/
fAjusArq_()      
/*
NESTE MOMENTO E ENVIADO EMAIL DE CONTROLE DE ARQUIVOS GERADOS
*/
fEnvEmail__()

Return()        

*----------------------------------*
//CARREGANDO OS TURNOS UTILIZADOS //
*----------------------------------*
Static Function fCarTurn_()

Local aArea2 	:= GetArea()
Local cQryx  	:= ""
Local nn	 	:= 0 
Local cChv_  	:= ""
Local cTunr__	:= ""
Local cSeman_	:= "" 
Local lFez___	:= .F. //variavel para controlar e garantir carregar somente uma vez o horario de seg a sex
Local lFez1___	:= .F. 
Local lFez2___	:= .F. 

	cQryx := "SELECT * FROM " + RETSQLNAME("SPJ") + " A "
	cQryx += " WHERE A.D_E_L_E_T_ <> '*'  "   
//	cQryx += " AND A.PJ_TURNO = 'M19' "
	cQryx += " ORDER BY PJ_TURNO, PJ_SEMANA "
	cQryx := CHANGEQUERY(cQryx)
	
	If Select("ARQTB1") > 0
		dbSelectArea("ARQTB1")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQryx NEW ALIAS "ARQTB1"  
	                                                                   
	DBSelectArea("ARQTB1") 
	dbGoTop()             
	While !ARQTB1->(EOF())
		nn++ //APENAS CONTROLE PARA GRAVACAO
		If nn == 1
			cChv_ := (AllTrim(ARQTB1->PJ_TURNO)+ARQTB1->PJ_SEMANA)
		EndIf
		/*
		[1] - TIPO (1 SEGUNDA A SEXTA - 2 SABADO - 3 DOMINGO)
		[2] - 1E
		[3] - 1S
		[4] - 2E
		[5] - 2S
		*/      
	
		If (ARQTB1->PJ_DIA $ ("2/3/4/5/6") .AND. !(lFez___) .And. (ARQTB1->PJ_ENTRA1 > 0 .Or. ARQTB1->PJ_SAIDA2 > 0) ) // SEGUNDA - SEXTA
			
			c1e_ := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":"))
			c1s_ := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":"))
			c2e_ := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":"))
			c2s_ := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")) 
			lFez___ := .T.
				
		ElseIf ARQTB1->PJ_DIA == "7" // SABADO 
			c1e_2 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":"))
			c1s_2 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":"))
			c2e_2 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":"))
			c2s_2 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")) 
				
		ElseIf ARQTB1->PJ_DIA == "1" // DSR 
			c1e_3 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA1,"@E 99.99"),",",":"))
			c1s_3 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA1,"@E 99.99"),",",":"))
			c2e_3 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_ENTRA2,"@E 99.99"),",",":"))
			c2s_3 := IF(LEN(ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")))=4,"0"+ALLTRIM(STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")),STRTRAN(TRansform(ARQTB1->PJ_SAIDA2,"@E 99.99"),",",":")) 

		EndIf	
	
		cTunr__:= Left(Alltrim(ARQTB1->PJ_TURNO) + Space(03),3)
		cSeman_:= ARQTB1->PJ_SEMANA
		
	ARQTB1->(dbSkip()) 
	
//		If cChv_ <> (AllTrim(ARQTB1->PJ_TURNO)+ARQTB1->PJ_SEMANA) .And. (!Empty(c1e_) .Or. !Empty(c1e_2) .Or. !Empty(c1e_3)) 
		If (cChv_ <> (AllTrim(ARQTB1->PJ_TURNO)+ARQTB1->PJ_SEMANA)) .And. lFez___
			aADd(_aTurn,{"1",cTunr__,cSeman_,c1e_+c1s_+c2e_+c2s_,c1e_2+c1s_2+c2e_2+c2s_2,c1e_3+c1s_3+c2e_3+c2s_3})
       	
       		/*Reiniciando as variaveis*/
			lFez___ := .F. 
			cTunr__	:= ""
			cSeman_	:= ""
			c1e_:=c1s_:=c2e_:=c2s_:=c1e_2:=c1s_2:=c2e_2:=c2s_2:=c1e_3:=c1s_3:=c2e_3:=c2s_3 := "00:00" //ZERANDO AS VARIAVEIS
		
       	
       	ElseIf (cChv_ <> (AllTrim(ARQTB1->PJ_TURNO)+ARQTB1->PJ_SEMANA)) .And. !lFez___
       	
			//TRATANDO OS CASOS DE TURNOS CADASTRADOS (SR6) E TABELA DE HOARIO PADRAO (SPJ) VAZIA
			c1e_:=c1s_:=c2e_:=c2s_:=c1e_2:=c1s_2:=c2e_2:=c2s_2:=c1e_3:=c1s_3:=c2e_3:=c2s_3 := "00:00" //ZERANDO AS VARIAVEIS                                                                                                                               
			aADd(_aTurn,{"1",cTunr__,cSeman_,c1e_+c1s_+c2e_+c2s_,c1e_2+c1s_2+c2e_2+c2s_2,c1e_3+c1s_3+c2e_3+c2s_3})
		
			
			/*Reiniciando as variaveis*/
			lFez___ := .F. 
			cTunr__	:= ""
			cSeman_	:= ""
			
		EndIf
	
		cChv_ :=  (AllTrim(ARQTB1->PJ_TURNO)+ARQTB1->PJ_SEMANA)
	
	EndDo
	
	If Select("ARQTB1") > 0 
		dbSelectArea("ARQTB1")
	    dbCloseArea()
	EndIf
	
	aSort(_aTurn , , , { |x,y| x[2]+X[3] < y[2]+Y[3] } )

RestArea(aArea2)
Return

*----------------------------*
//CARREGANDO TROCA DE TURNO //
*----------------------------*
Static Function fCarSPF_()

Local aArea3 := GetArea()
Local cQru   := ""
Local nPs	 := 0 

	cQru := "SELECT PF_FILIAL, PF_MAT, PF_TURNOPA,PF_SEQUEPA,PF_REGRAPA,PF_DATA FROM " + RETSQLNAME("SPF") + " A "
	cQru += " WHERE A.D_E_L_E_T_ <> '*'  "
	cQru += " AND A.PF_DATA >= '" + _cFimPerP + "' "   
	cQru += " AND A.PF_FILIAL >= '" + cFilDe + "' AND A.PF_FILIAL <= '" + cFilaTe + "' "
	cQru += " AND A.PF_MAT >= '" + cMatDe + "' AND A.PF_MAT <= '" + cMataTe + "' "
	cQru += " ORDER BY PF_DATA "
	cQru := CHANGEQUERY(cQru)
	
	If Select("ARQTB2") > 0
		dbSelectArea("ARQTB2")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQru NEW ALIAS "ARQTB2"  
	                                                                   
	DBSelectArea("ARQTB2") 
	dbGoTop()             
	While !ARQTB2->(EOF())
	
		/*
		[1] - FILIAL
		[2] - MATRICULA
		[3] - TURNO PARA
		[4] - SEQUENCIA PARA
		[5] - REGRA PARA
		*/
		
		If (nPs := Ascan( _aSpf , {|x| x[1]+x[2] == ARQTB2->PF_FILIAL + ARQTB2->PF_MAT  })) > 0
		
			If (StoD(ARQTB2->PF_DATA) > StoD(_aSpf[nPs,6])) .And. (StoD(ARQTB2->PF_DATA) <= Date()) //GARANTINDO QUE ESTA UTILIZANDO A MAIOR TROCA DE TURNO
			
				_aSpf[nPs,3] := AllTrim(ARQTB2->PF_TURNOPA)
			 	_aSpf[nPs,4] := ARQTB2->PF_SEQUEPA
			 	_aSpf[nPs,5] := ARQTB2->PF_REGRAPA 
			 	_aSpf[nPs,6] := ARQTB2->PF_DATA
			
			EndIf
		Else
		
			If StoD(ARQTB2->PF_DATA) <= Date() //GARANTINDO QUE ESTA UTILIZANDO O HORARIO ATUAL
				aADd(_aSpf,{ARQTB2->PF_FILIAL,ARQTB2->PF_MAT,AllTrim(ARQTB2->PF_TURNOPA),ARQTB2->PF_SEQUEPA,ARQTB2->PF_REGRAPA,ARQTB2->PF_DATA})
			EndIf
		EndIf	
		
	ARQTB2->(dbSkip()) 
	EndDo
	
	If Select("ARQTB2") > 0 
		dbSelectArea("ARQTB2")
	    dbCloseArea()
	EndIf
	
	aSort(_aSpf , , , { |x,y| x[1]+x[2] < y[1]+y[2] } )

RestArea(aArea3)
Return


*---------------------------------------------------------*
//FILTRANDO FUNCIONARIOS EM FERIAS REALIZADAS NO PERIODO //
*---------------------------------------------------------* 
	
Static Function fCarSrh_()
Local aAreaX := GetArea()
    
	cQry := "SELECT * FROM " + RETSQLNAME("SRH") + " A "
	cQry += "WHERE A.RH_MAT >= '"+cMatDe+"' AND A.RH_MAT <= '"+cMatAte+"'" 
	cQry += " AND A.RH_FILIAL >= '"+cFilDe+"' AND A.RH_FILIAL <= '"+cFilAte+"'"
	cQry += " AND A.RH_DATAINI <= '" + DtoS(Date()) + "' AND A.RH_DATAFIM >= '" + DtoS(Date()) +"' " 
	cQry += " AND A.D_E_L_E_T_<>'*' "
	cQry := CHANGEQUERY(cQry)
	
	If Select("ARQTB") >0
		dbSelectArea("ARQTB")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQry NEW ALIAS "ARQTB"  
	                                                                   
	DBSelectArea("ARQTB") 
	dbGoTop()             
	While !ARQTB->(EOF())
		aADd(aSRAf_,{ARQTB->RH_FILIAL+ARQTB->RH_MAT,ARQTB->RH_DATAINI,ARQTB->RH_DATAFIM})
	ARQTB->(dbSkip()) 
	EndDo
	
	If Select("ARQTB") > 0 
		dbSelectArea("ARQTB")
	    dbCloseArea()
	EndIf

RestArea(aAreaX)
Return


*---------------------------------------------------*
//FILTRANDO FUNCIONARIOS EM AFASTAMENTO NO PERIODO //
*---------------------------------------------------* 
Static Function fCarSr8_()
Local aAreaX 	:= GetArea() 
Local cQrY 		:= ""
    
	cQry := "SELECT * FROM " + RETSQLNAME("SR8") + " A "
	cQry += "WHERE A.R8_MAT >= '"+cMatDe+"' AND A.R8_MAT <= '"+cMatAte+"'" 
	cQry += " AND A.R8_FILIAL >= '" + cFilDe + "' AND A.R8_FILIAL <= '" + cFilAte + "'"
	cQry += " AND ((A.R8_DATAINI <= '" + DtoS(Date()) + "' AND A.R8_DATAFIM >= '" + DtoS(Date()) +"') "     
	cQry += " OR (A.R8_DATAINI <= '" + DtoS(Date()) + "' AND A.R8_DATAFIM = '' )) "     
	//cQry += " AND A.R8_TIPO <> 'F' "
	cQry += " AND A.R8_TIPOAFA <> '001' "
	cQry += " AND A.D_E_L_E_T_<>'*' "
	cQry := CHANGEQUERY(cQry)
	
	If Select("XQTB") >0
		dbSelectArea("XQTB")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQry NEW ALIAS "XQTB"  
	                                                                   
	DBSelectArea("XQTB") 
	dbGoTop()             
	While !XQTB->(EOF())
		aADd(aSr8__,{XQTB->R8_FILIAL+XQTB->R8_MAT,XQTB->R8_DATAINI,XQTB->R8_DATAFIM,XQTB->R8_TIPOAFA})
	XQTB->(dbSkip()) 
	EndDo
	
	If Select("XQTB") > 0 
		dbSelectArea("XQTB")
	    dbCloseArea()
	EndIf

RestArea(aAreaX)
Return                           

*---------------------------------------------*
//FILTRANDO FUNCIONARIOS COM VALE TRANSPORTE //
*---------------------------------------------* 
Static Function fCarSM7_()
Local aAreaY 	:= GetArea() 
Local cQrY 		:= ""
Local cMeio___	:= ""
    
	cQry := "SELECT A.M7_FILIAL,A.M7_MAT,A.M7_CODIGO FROM " + RETSQLNAME("SM7") + " A "
	cQry += "WHERE A.M7_MAT = '" + cMat__ + "' "
	cQry += " AND A.M7_FILIAL = '" + cFil__ + "' "
	cQry += " AND A.D_E_L_E_T_<>'*' "   
	cQry += " GROUP BY A.M7_FILIAL,A.M7_MAT,A.M7_CODIGO "
	cQry := CHANGEQUERY(cQry)
	
	If Select("SM7TB") >0
		dbSelectArea("SM7TB")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQry NEW ALIAS "SM7TB"  
	                                                                   
	DBSelectArea("SM7TB") 
	dbGoTop()             
	While !SM7TB->(EOF())
		aADd(aSM7__,{SM7TB->M7_FILIAL+SM7TB->M7_MAT,SM7TB->M7_CODIGO})
	SM7TB->(dbSkip()) 
	EndDo
	
	If Select("SM7TB") > 0 
		dbSelectArea("SM7TB")
	    dbCloseArea()
	EndIf
	
aSort(aSM7__ , , , { |x,y| x[2] < y[2] } )
RestArea(aAreaY)
Return

*------------------------------------------*
//AJUSTANDO ARQUIVOS APOS GERACAO/GRAVACAO//
*------------------------------------------*
Static Function fAjusArq_()

Local cPath__ := "\system\integracao\retorno\konecta_gestao_"+dtos(Date())+ "_" + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"
Local cBckp__ := "\system\integracao\backup\konecta_gestao_"+dtos(Date())+ "_" + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"

//Local cPath__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\retorno\remessa_gestao2_"+dtos(Date())+"_001.TXT"
//Local cBckp__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\backup\remessa_gestao2_"+dtos(Date())+"_001.TXT"
                                                                                         
	__CopyFile(cPathArq,cBckp__)
	fRename(cPathArq,cPath__) 

Return

*---------------------------------------*
//ENVIANDO EMAIL COM STATUS DO PROCESSO//
*---------------------------------------*
Static Function fEnvEmail__()

Local aArea__		:= GetArea()     
 
	Private cMailServer	:= GetMv("MV_RELSERV")
	Private cMailConta 	:= GetMv("MV_RELACNT")
	Private cMailSenha 	:= GetMv("MV_RELPSW")
	Private cDestin_	:= GetMv("MV_XEMAIL")
	Private cAssunto	:= "Arquivo - Gera InterGrall"
	Private cMsg_		:= ""
	Private nHora		:= Val(Substr(Time(),1,2))
	
	If nHora >= 6 .And. nHora <= 12
		cMsg_ := "Bom Dia !" + CRLF + CRLF
	ElseIf nHora >= 13 .And. nHora <= 18
		cMsg_ := "Boa Tarde !" + CRLF + CRLF
	Else
		cMsg_ := "Boa Noite !" + CRLF + CRLF
	EndiF                      
	
	cMsg_ += "Arquivo Gerado -->> " + cName__ + CRLF
	cMsg_ += "Quantidade de Registros -->> " + AllTrim(Str(nQtd__)) + CRLF 
	cMsg_ += "Data do Processamento -->> " + DtoC(date()) + CRLF 
	cMsg_ += "Hora do Processamento -->> " + Substr(Time(),1,8) + CRLF + CRLF + CRLF 
	
	cMsg_ += "EMAIL ENVIADO AUTOMATICAMENTE PELO SISTEMA PROTHEUS. POR FAVOR, NAO RESPONDER !"
	//Funcao responsavel por encaminhar os Emails
	GpeMail(cAssunto,cMsg_,cDestin_)

RestArea(aArea__)
Return
