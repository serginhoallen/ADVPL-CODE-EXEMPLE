#Include "protheus.ch"
#include "rwmake.ch"     
#include "topconn.ch"

User Function RelFaltasDC(aParam)


Local nOpca 	:= 0
Local aSays		:= {}
Local aButtons	:= {}
Local aRegs	    := {}
Local nTamFil  
Local cPerg     := "RELFALTASD"
Private lSchedule := .F.
Private lAbortPrint := .F.

IF ( !Empty( aParam ) .and. ValType( aParam ) == "A" )

   lSchedule := aParam[2]

else
	
   lSchedule := .F. 

EndIf

If !lSchedule

	nTamFil   := TAMSX3( "RA_FILIAL"  )[1]
	aAdd(aRegs,{cPerg,'01' ,'Filial de  ?',''				 ,''			 ,'mv_ch1','C'  ,nTamFil     ,0      ,0     ,'G','                                ','mv_par02','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SM0',''})
	aAdd(aRegs,{cPerg,'02' ,'Filial Ate ?',''				 ,''			 ,'mv_ch2','C'  ,nTamFil,0      ,0     ,'G','                                ','mv_par03','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SM0',''})
	aAdd(aRegs,{cPerg,'04' ,'Matricula de  ?',''				 ,''			 ,'mv_ch3','C'  ,06     ,0      ,0     ,'G','                                ','mv_par06','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SRA',''})
	aAdd(aRegs,{cPerg,'05' ,'Matricula Ate ?',''				 ,''			 ,'mv_ch4','C'  ,06     ,0      ,0     ,'G','                                ','mv_par07','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SRA',''})
	aAdd(aRegs,{cPerg,'06' ,'Arquivo saida ?',''				 ,''			 ,'mv_ch5','C'  ,50     ,0      ,0     ,'G','u_fOpenArq()','mv_par07','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 ,''   	  ,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'',''})

	AjustaSx1(aRegs) 

	Pergunte(cPerg,.F.)


	cCadastro := OemToAnsi("Geracao de Arquivo - FALTAS CONSECUTIVAS") 
	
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

Else 

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Prepara Ambiente da Empresa											³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
    cEmpX := aParam[1]

    ConOut( "inicio da execução: "+ Time())
	RpcSetEnv(cEmpX,"01",,"GPE")	

	fGerX__()

EndIf 

Static Function fGerX__()

Local cQuery_    := ""
Local nData
Local aEventos
Local cPdFalta
Local cPDHe1   := "132"
Local cPDHe2   := "135"
Local cPDHe3   := "136"
Local cPdHe4   := "BH6"
Local cPDHe5   := "BH8"
Local cFilDe   := mv_par01
Local cFilAte  := MV_Par02    
Local cMatDe   := MV_PAR03
Local cMatAte  := MV_PAR04 
Private aBlqBnf_ := {}
Private cPathArq
Private cUpd__ := ""

/* Excluido por William
If !lSchedule
	If FWAlertYesNo("Deseja limpar o campo de Bloqueio de Beneficios ?", "Desbloqueio de Beneficios!")
		//Iniciando a rotina e desbloquenao TODOS para compra de beneficios
		cUpd__ := ""
		cUpd__ := "UPDATE " + RETSQLNAME("SRA") + " SET RA_XBLQ = '0' WHERE RA_SITFOLH <> 'D' AND D_E_L_E_T_ <> '*' "
		TcSqlExec(cUpd__)

		cUpd__ := ""
		cUpd__ := "UPDATE " + RETSQLNAME("SZL") + " SET ZL_LOGEX   = '" + AllTrim(DtoC(dDatabase)+Space(01)+Time()) + "', ZL_USEREX  = '" + Substr(Alltrim(cUserName),1,30) + "' WHERE ZL_LOGEX = ' ' AND D_E_L_E_T_ <> '*' "
		TcSqlExec(cUpd__)

	EndIf

Else
	//Iniciando a rotina e desbloquenao TODOS para compra de beneficios
	cUpd__ := ""
	cUpd__ := "UPDATE " + RETSQLNAME("SRA") + " SET RA_XBLQ = '0' WHERE RA_SITFOLH <> 'D' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)

	cUpd__ := ""
	cUpd__ := "UPDATE " + RETSQLNAME("SZL") + " SET ZL_LOGEX   = '" + AllTrim(DtoC(dDatabase)+Space(01)+Time()) + "', ZL_USEREX  = '" + Substr(Alltrim(cUserName),1,30) + "' WHERE ZL_LOGEX = ' ' AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)
EndIf 
*/

If !lSchedule
	cPathArq := MV_PAR05 
else
	If cEmpX == "02"
       cPathArq := "\system\integracao\retorno\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
	ElseIf cEmpX == "03"   
       cPathArq := "\system\integracao\retorno\Comdata_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
    EndIF
ENDIF


Private dDtaFim_ := dDataBase - 1
Private dDtaIni_ := dDtaFim_ - 40
Private cEventos 

Private dPerIni  := Ctod("//")
Private dPerFim  := Ctod("//")

Private oExcel 	 

If !lSchedule

	oExcel := FWMSEXCEL():NEW()  

	//TRATAMENTO PARA CRIACAO DO ARQUIVO//
	fErase(cPathArq)

	If At(".",Alltrim(cPathArq)) > 0 
			cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
	Else
			cPathArq := AllTrim(cPathArq) + ".XML"
	EndIF  

   nQtFunc := fContaFun(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04)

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

	OEXCEL:ADDWORKSHEET	("BLOQUEIO_BNF") 
	OEXCEL:ADDTABLE 	("BLOQUEIO_BNF", "FUNCIONARIOS")   
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'FILIAL'		  						,1 ,1) 
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'MATRICULA'								,1 ,1) 
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'CPF'			 						,1 ,1) 
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'NOME'			 						,1 ,1) 
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'QUANTIDADE FALTA'				 		,1 ,1) 
	OEXCEL:ADDCOLUMN	("BLOQUEIO_BNF", "FUNCIONARIOS",'DIAS CONSECUTIVOS'				 		,1 ,1) 

Else 

	nHandle	:= MSFCREATE(cPathArq)

	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		ConOut(cMsg) 
		Return
	EndIF


    cRegistro := 'FILIAL£MATRICULA£CPF£NOME£DDD£TELEFONE£EMAIL£ENDERECO£NUMERO£COMPLEMENTO£BAIRRO£CIDADE£ESTADO£CEP£DTA ADMISSAO£COD_FUNCAO£DESC_FUNCAO£COD_TURNO£DESC_TURNO£COD_CC£DESC_CC£DIA INICIAL£QUANTIDADE FALTA£DIAS CONSECUTIVOS'

	cRegistro := cRegistro+CHR(13)+CHR(10)

	Fwrite(nHandle,cRegistro,Len(cRegistro))

EndIf


cQuery_ := "SELECT RA_FILIAL,RA_MAT,RA_CC,RA_NOME,RA_CIC,RA_CODFUNC,RA_TNOTRAB,RA_SEQTURN,RA_ADMISSA,RA_NUMCELU,RA_DDDCELU,RA_EMAIL,RA_LOGRDSC,RA_LOGRNUM,RA_BAIRRO,RA_COMPLEM,RA_MUNICIP,RA_ESTADO,RA_CEP FROM " + RETSQLNAME("SRA") 
cQuery_ += " WHERE RA_SITFOLH <> 'D' "

If !lSchedule
	cQuery_ += " AND RA_FILIAL >= '"+cFilDe+"' AND RA_FILIAL <= '"+cFilAte+"' "
	cQuery_ += " AND RA_MAT  >= '"+cMatDe+"' AND RA_MAT <= '"+cMatAte+"' "
EndIf 
cQuery_ += " AND RA_CATFUNC = 'M' "
cQuery_ += " AND D_E_L_E_T_ <> '*' "
cQuery_ += " ORDER BY RA_FILIAL,RA_MAT "

cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf
dDFim_ := dDtaFim_
dDIni_ := dDtaIni_
	
TCQUERY cQuery_ NEW ALIAS "ARQTRB" 

cFilAntX_ := "@!#"
DbSelectArea("SRA")
DbSetOrder(1)

DBSelectArea("ARQTRB") 
dbGoTop()          
If !lSchedule
	ProcRegua(nQtFunc)
EndIf 

While !ARQTRB->(EOF()) 
	
	aEventos := {}

	cFilFunc := ARQTRB->RA_FILIAL
	cMatFunc := ARQTRB->RA_MAT 
    cCcFunc  := ARQTRB->RA_CC
	cTurno   := ARQTRB->RA_TNOTRAB
	cSeque   := ARQTRB->RA_SEQTURN
	dAdmissa := Stod(ARQTRB->RA_ADMISSA)

    If !lSchedule
		IncProc("Gerando arquivo: "+cFilFunc+"-"+cMatFunc)
	EndIf 
    
	If cFilAntX_ <> ARQTRB->RA_FILIAL 

		IF ( Empty( dPerIni ) .or. Empty( dPerFim ) )
			lContinua := PerAponta( @dPerIni , @dPerFim , dDatabase , NIL , cFilFunc )
		EndIF

		cFilAntX_ := ARQTRB->RA_FILIAL 
		cPdFalta := Posicione("SP9",2,xFilial("SP9",cFilfunc)+"010A","P9_CODIGO")
		cPdDsr   := Posicione("SP9",2,xFilial("SP9",cFilfunc)+"002A","P9_CODIGO")
    	cEventos := "('"+cPdFalta+"','"+cPdDsr+"','132','135','136','BH6','BH7','BH8')"
	EndIf 

	fBuscaEventos(cFilFunc,cMatFunc,@aEventos)

    // Verifica se o funcionário tem falta no intervalo do periodo 
	aSort(aEventos,,,{ |x,y| x[2] < y[2] })
	If Ascan(aEventos, { |x| x[1] == cPdFalta }) > 0

		aTabCalend := {}
		aTabPadrao := {}
		aExceper   := {}
		aTurnos    := {}
		DbSelectArea("SRA")
		DbSeek(cFilFunc+cMatfunc)

        If dAdmissa > dDtaIni_ 
           dDIni_ := dAdmissa
		Else 
		   dDIni_ := dDtaIni_
		EndIf    


		lCriou := CriaCalend(dDIni_	,; //Periodo Inicial
							dDFim_	,; //Periodo Final (Com um Dia a Mais para a Obtencao da Proxima Sequencia)
							cTurno	,; //Turno de Trabalho
							cSeque	,; //Sequencia de Turno
							@aTabPadrao	,; //Tabela de Horario Padrao
							@aTabCalend	,; //Calendario de Marcacoes
							cFilFunc	,; //Filial do Funcionario
							cMatFunc	,; //Matricula do Funcionario
							cCCFunc ; //Se executa a funcao se sincronismo do calendario
						)
		nDFalta := nDFalCo := 0
		
		dUltDia := dDFim_

		For nData := dDFim_ to dDIni_ Step -1

			// Verifica se teve falta no dia, se sim, soma quantidade
			If  Ascan(aEventos,{ |x| x[1] == cPdFalta .and. x[2] = nData }) > 0 
			    nDFalta ++
                dUltDia := nData
			else
                // Se nao for Falta no dia, Verifica se é DSR 
				If  Ascan(aEventos,{ |x| x[1] == cPdDsr .and. x[2] = nData }) > 0
					// Se nao for dia trabalhado na Tabela, verifica se teve Hora Extra
					If Ascan(aEventos,{ |x| ( x[1] = cPdHe1 .or. x[1] = cPdHe2 .or. x[1] = cPdHe3 .or. x[1] = cPdHe4 .or. x[1] = cPdHe5 ) .and. x[2] = nData }) > 0 
						dUltDia := nData +1
						Exit
       				EndIF
				ElseIf ( nPosCal := Ascan(aTabCalend,{ |x| x[1] == nData .and. x[4] = '1E'}) ) > 0
					cTipoDia := aTabcalend[nPosCal,6]
					If (!cTipoDia $ "D*C*F*N" ) .or. (cTipoDia = "N" .and. aTabCalend[nPoscal,25] $"A*F")
						Exit 
					Else 
						// Se nao for dia trabalhado na Tabela, verifica se teve Hora Extra
						If Ascan(aEventos,{ |x| ( x[1] = cPdHe1 .or. x[1] = cPdHe2 .or. x[1] = cPdHe3 .or. x[1] = cPdHe4 .or. x[1] = cPdHe5 ) .and. x[2] = nData }) > 0 
							dUltDia := nData +1
							Exit
						EndIF
					EndIF 
                EndIf
			EndIf 	
				
		Next 

        nDFalCo :=  dDFim_ - dULtDia +1
		If nDfalta > 0
			cEnd := UPPER(ALLTRIM(ARQTRB->RA_LOGRDSC))
			cEnd := StrTran(cEnd,"Ã","A")
			cEnd := StrTran(cEnd,"Â","A")
			cEnd := StrTran(cEnd,"Á","A")
			cEnd := StrTran(cEnd,"À","A")
			cEnd := StrTran(cEnd,"Ç","C")
			cEnd := StrTran(cEnd,"Í","I")
			cEnd := StrTran(cEnd,"Ô","O")
			cEnd := StrTran(cEnd,"Ú","U")
			cEnd := StrTran(cEnd,"É","E")
			cEnd := StrTran(cEnd,"Ê","E")
			cEnd := StrTran(cEnd,"£","")

			cCid := UPPER(ALLTRIM(ARQTRB->RA_MUNICIP))
			cCid := StrTran(cCid,"Ã","A")
			cCid := StrTran(cCid,"Â","A")
			cCid := StrTran(cCid,"Á","A")
			cCid := StrTran(cCid,"À","A")
			cCid := StrTran(cCid,"Ç","C")
			cCid := StrTran(cCid,"Í","I")
			cCid := StrTran(cCid,"Ô","O")
			cCid := StrTran(cCid,"Ú","U")
			cCid := StrTran(cCid,"É","E")
			cCid := StrTran(cCid,"Ê","E")
			cCid := StrTran(cCid,"£","")

			sUltDia := Dtos(dUltDia)
			sUltDia := Substr(sUltDia,7,2)+"/"+Substr(sUltDia,5,2)+"/"+Substr(sUltDia,1,4)

			/*
			If (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT) == "06032705"
				Alert("06 - 032705")
				Alert(nDfalta)
			EndIf
			*/

			If nDFalCo >= 7
				aADd(aBlqBnf_,{ARQTRB->RA_FILIAL,ARQTRB->RA_MAT,ARQTRB->RA_CIC,ARQTRB->RA_NOME,nDFalta,nDFalCo})
			EndIf

            If !lSchedule
				oExcel:ADDROW		("FALTAS_CONSECUTIVAS", "FUNCIONARIOS",{ARQTRB->RA_FILIAL,;
															        ARQTRB->RA_MAT,;
																	ARQTRB->RA_CIC,;
																	ARQTRB->RA_NOME,;
																	ARQTRB->RA_DDDCELU,;
																	ARQTRB->RA_NUMCELU,;
																	ARQTRB->RA_EMAIL,;
																	cEnd,;
																	ARQTRB->RA_LOGRNUM,;
																	ARQTRB->RA_COMPLEM,;
																	ARQTRB->RA_BAIRRO,;
																	cCid,;
																	ARQTRB->RA_ESTADO,;
																	ARQTRB->RA_CEP,;
																	StoD(ARQTRB->RA_ADMISSA),;
																	ARQTRB->RA_CODFUNC,;
																	GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ),;
																	ARQTRB->RA_TNOTRAB,;
																	GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + ARQTRB->RA_TNOTRAB ),;
																	ARQTRB->RA_CC,;
																	GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ),;
																	dUltDia,;
																	nDFalta,;
																	nDFalCo;
																	})
			Else

				cRegistro := ARQTRB->RA_FILIAL+"£"+;
							ARQTRB->RA_MAT+"£"+;
							ARQTRB->RA_CIC+"£"+;
							ALLTRIM(ARQTRB->RA_NOME)+"£"+;
							ALLTRIM(ARQTRB->RA_DDDCELU)+"£"+;
							ALLTRIM(ARQTRB->RA_NUMCELU)+"£"+;
							ALLTRIM(ARQTRB->RA_EMAIL)+"£"+;
							cEnd+"£"+;
							ALLTRIM(ARQTRB->RA_LOGRNUM)+"£"+;
							StrTran(ALLTRIM(ARQTRB->RA_COMPLEM),"£","")+"£"+;
							StrTran(ALLTRIM(ARQTRB->RA_BAIRRO),"£","")+"£"+;
							cCid+"£"+;
							StrTran(ARQTRB->RA_ESTADO,"£","")+"£"+;
							ARQTRB->RA_CEP+"£"+;
							Substr(ARQTRB->RA_ADMISSA,7,2)+"/"+Substr(ARQTRB->RA_ADMISSA,5,2)+"/"+Substr(ARQTRB->RA_ADMISSA,1,4)+"£"+;
							ARQTRB->RA_CODFUNC+"£"+;
							ALLTRIM(GetAdvFVal( "SRJ", "RJ_DESC" , XFILIAL("SRJ") + ARQTRB->RA_CODFUNC ))+"£"+;
							ARQTRB->RA_TNOTRAB+"£"+;
							ALLTRIM(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + ARQTRB->RA_TNOTRAB ))+"£"+;
							ALLTRIM(ARQTRB->RA_CC)+"£"+;
							ALLTRIM(GetAdvFVal( "CTT", "CTT_DESC01" , XFILIAL("CTT") + ARQTRB->RA_CC ))+"£"+;
							sUltDia+"£"+;
							Str(nDFalta,3)+"£"+;
							Str(nDFalCo,3)

				cRegistro := cRegistro+CHR(13)+CHR(10)

				Fwrite(nHandle,cRegistro,Len(cRegistro))
			
			EndIf 			 

		EndIf

	EndIf 

    DbSelectArea("ARQTRB")
	DbSkip()

ENDDO	

If Select("ARQTRB") >0 //FECHA O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

/* Excluido por William
dbSelectArea("SZL")
dbSetOrder(1)

If Len(aBlqBnf_) > 0 
	For xxnx := 1 To Len(aBlqBnf_)
		oExcel:ADDROW		("BLOQUEIO_BNF", "FUNCIONARIOS",{aBlqBnf_[xxnx,1],;
															 aBlqBnf_[xxnx,2],;
															 aBlqBnf_[xxnx,3],;
															 aBlqBnf_[xxnx,4],;
															 aBlqBnf_[xxnx,5],;
															 aBlqBnf_[xxnx,6]})

		cUpd__ := ""
		cUpd__ := "UPDATE " + RETSQLNAME("SRA") + " SET RA_XBLQ = '1' "
		cUpd__ += "WHERE RA_FILIAL = '" + aBlqBnf_[xxnx,1] + "' "
		cUpd__ += "AND RA_MAT = '" + aBlqBnf_[xxnx,2] + "' "			
		TcSqlExec(cUpd__)

		SZL->(RecLock("SZL",.T.))
			SZL->ZL_FILIAL	:= aBlqBnf_[xxnx,1]
			SZL->ZL_MAT    	:= aBlqBnf_[xxnx,2]
			SZL->ZL_CPF    	:= aBlqBnf_[xxnx,3]
			SZL->ZL_NOME   	:= aBlqBnf_[xxnx,4]
			SZL->ZL_QTDFAL  := aBlqBnf_[xxnx,5]
			SZL->ZL_QTDDC  	:= aBlqBnf_[xxnx,6]
			SZL->ZL_LOGIN  	:= AllTrim(DtoC(dDatabase)+Space(01)+Time())
			SZL->ZL_USERIN  := Substr(Alltrim(cUserName),1,30)
		SZL->(Msunlock())
	Next
EndIf
*/

IF !lSchedule
	/*///////////////////////////////////*/
	//   GRAVANDO AS INFORMACOES NO XML  //
	/*///////////////////////////////////*/
	Aviso("Concluido","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/                                              
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cPathArq )

Else 
	
	Fclose(nHandle)
	Conout("Fim da execução as: " + Time())
	ConOut("Arquivo Gerado no Diretorio: " + cPathArq)

EndIf 

Return


Static Function fBuscaEventos(cFilFunc,cMatFunc,aEventos)

cQuery_ := " SELECT PC_PD ,PC_DATA FROM "+RetSqlName("SPC")
cQuery_ += " WHERE PC_FILIAL = '"+cFilFunc+"' and PC_MAT = '"+cMatFunc+"' "
cQuery_ += " AND PC_DATA >= '" + Dtos(dDtaIni_) + "' " 
cQuery_ += " AND PC_DATA <= '" + Dtos(dDtaFim_) + "' " 
cQuery_ += " AND PC_PD IN"+cEventos 
cQuery_ += " AND PC_ABONO = '' "
cQuery_ += " AND D_E_L_E_T_ = ' '  "

cQuery_ := CHANGEQUERY(cQuery_) 
	           
If Select("SPCNEW") > 0
   SPCNew->(DbCloseArea())
EndIF                    	
	   
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery_),"SPCNEW",.T.,.T.)

While !Eof()

    aAdd(aEventos,{SPCNEW->PC_PD,Stod(SPCNEW->PC_DATA)})
	SPCNEW->(DbSkip())
	
End

cQuery  := " SELECT PH_PD,PH_DATA FROM "+RetSqlName("SPH")
cQuery  += " WHERE PH_FILIAL = '"+cFilFunc+"' "
cQuery  += " AND PH_MAT = '"+cMatFunc+"' "
cQuery  += " AND PH_PD IN"+cEventos
cQuery  += " AND PH_ABONO = '' "
cQuery  += " AND PH_DATA >= '"+ Dtos(dDtaIni_) +"' AND PH_DATA <= '"+Dtos(dDtaFim_)+"' "
cQuery  += " AND D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("SPHNEW") > 0
	SPHNEW->(DBCloseArea())
EndIf 

dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), "SPHNEW", .F., .T. ) 

DBSelectArea("SPHNEW")
DbGotop()
While !eOF()

	If Ascan(aEventos,{ |x| x[2] == Stod(SPHNEW->PH_DATA)}) == 0
		aAdd(aEventos,{SPHNEW->PH_PD,Stod(SPHNEW->PH_DATA)})
	EndIf

	SPHNEW->(DbSkip())

EndDo 

RETURN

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

User Function fOpenArq()


	Local cSvAlias		:= Alias()
	Local cNewPathArq 
    Local Ret

	Default nOpcASO := 0
	
	cTipo	:= "Arquivo XML |*.XML|"
	cDescArq:= "SELECIONE O ARQUIVO *.xml"	  

	cNewPathArq	:= cGetFile( cTipo , cDescArq, , , , nOR(GETF_MULTISELECT, GETF_NETWORKDRIVE, GETF_LOCALHARD) )
	If !Empty( cNewPathArq )
		If Len( cNewPathArq ) > 75
			MsgAlert( "O endereco completo do local onde está o ultrapassou o limite") // "O endereco completo do local onde está o arquivo do Word excedeu o limite de 75 caracteres!"
			Return
		Else
			Aviso( "Arquivo selecionado|" , cNewPathArq , { "OK" } )
		EndIf
	Else
		Return (.t.)
	EndIf

	// Limpa o parametro para a Carga do Novo Arquivo
	Mv_par05 := cNewPathArq
    Ret  := cNewPathArq

	dbSelectArea( cSvAlias )

Return(Ret)

Static Function fContaFun(_cFilDe,_cFilAte,_cMatDe,_cMatAte)
local cQuery
local nCont := 0

cQuery := "SELECT COUNT(*) AS CONT FROM "+RetSqlName("SRA")
cQUery += " WHERE RA_FILIAL >= '"+_cFilDe+"' AND RA_FILIAL <='"+_cFilAte+"' "
cQUery += " AND RA_MAT >= '"+_cMatDe+"' AND RA_MAT <='"+_cMatAte+"' "
cQuery += " AND RA_CATFUNC = 'M' "
cQuery += " AND RA_DEMISSA = ' ' AND D_E_L_E_T_ <> '*' "

ChangeQuery(cQuery)

If Select("SRACOUNT") > 0
   SRACOUNT->(dbCloseArea())
ENDIF

DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"SRACOUNT",.T.,.T.)

dbSelectArea("SRACOUNT")
nCont := SRACOUNT->CONT

RETURN(nCont)

*------------------------------------------*
//AJUSTANDO ARQUIVOS APOS GERACAO/GRAVACAO//
*------------------------------------------*
Static Function fAjusArq_()

Local cPath__ := "\system\integracao\retorno\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"
Local cBckp__ := "\system\integracao\backup\Konecta_abandono_"+Dtos(dDataBase)+"_"+substr(time(),1,2)+substr(time(),4,2)+substr(time(),7,2)+".txt"

//Local cPath__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\retorno\remessa_gestao2_"+dtos(Date())+"_001.TXT"
//Local cBckp__ := "\\172.28.166.10\P$\Outsourcing\Clientes\Z9HF84_PRD\Protheus_Data\system\integracao\backup\remessa_gestao2_"+dtos(Date())+"_001.TXT"
                                                                                         
	__CopyFile(cPathArq,cBckp__)
	fRename(cPathArq,cPath__) 

Return
