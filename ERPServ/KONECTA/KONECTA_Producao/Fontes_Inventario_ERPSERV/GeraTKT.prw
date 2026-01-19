#INCLUDE "rwmake.ch"
#include "topconn.ch"
#DEFINE  CRLF        Chr(13)+Chr(10)
#DEFINE TOTHEA	    1	//Total de Header
#DEFINE TOTDET	 	2	//Total de Detalhe
#DEFINE TOTTRA	 	3	//Total de Trailer
#DEFINE TOTUEN	 	4	//Total de Unidade de Entrega
#DEFINE TOTDEP	 	5	//Total de Departamento
#DEFINE TOTFUT	 	6	//Total de Funcionarios de VT
#DEFINE TOTITT	 	7	//Total de Itens de VT
#DEFINE TOTPAS	 	8	//Total de Passagens
#DEFINE TOTQVR	 	9	//Total de Vale Refeicao
#DEFINE TOTVVR		10	//Total de Valor de VR
#DEFINE TOTFUE		11	//Total de Funcionarios VR Eletronico
#DEFINE TOTFUA  	12	//Total de Funcionarios VA Eletronico
#DEFINE TOTTVR  	13	//Valor Total VR Eletronico
#DEFINE TOTTVA  	14	//Valor Total VA Eletronico

User Function GeraTkT()

Private	lEnd		:= .F.
Private	lContinua	:= .T.
Private	lAbortPrint	:= .F.
Private	lDetVT		:= .F.
Private	lDetVR		:= .F.
Private	lDetVRE		:= .F.
Private	lDetVAE		:= .F.
Private	nHdl		:= 0
Private	nDafas		:= 0
//Private	cPerg		:= "MEDI05   "
Private	cPerg		:= SUBSTR("MEDI05   " + SPACE(10),1,10)
Private	cNomeArq	:= ""
Private	cArq		:= ""
Private	cArqInd		:= ""

ValidPerg()
pergunte(cPerg,.F.)

@ 200,001	TO 380,450 DIALOG oDlg TITLE OemToAnsi( "Geracao Kit Beneficio" )
@ 002,010	TO 080,420
@ 010,018	Say " Este programa ira gerar um arquivo texto, conforme Lay Out da Ticket "
@ 018,018	Say " e parametros definidos  pelo usuario "
@ 070,128	BMPBUTTON TYPE 01 ACTION OkGeraTxt()
@ 070,158	BMPBUTTON TYPE 02 ACTION Close(oDlg)
@ 070,188	BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)
Activate Dialog oDlg Centered
If nHdl > 0
	If fClose(nHdl)
		If (lDetVT .Or. lDetVR .Or. lDetVRE	.Or. lDetVAE) .And. lContinua 
			Aviso('AVISO','Gerado o arquivo ' + AllTrim(cNomeArq) + '...',{'OK'})
		Else
			If fErase(cNomeArq) == 0
				If lContinua
					Aviso('AVISO','Nao existem registros a serem gravados. A gera‡„o do arquivo ' + AllTrim(cNomeArq) + ' foi abortada ...',{'OK'})
				EndIf
			Else
				MsgAlert('Ocorreram problemas na tentativa de delecao do arquivo '+AllTrim(cNomeArq)+'.')
			EndIf
		EndIf
	Else
		MsgAlert('Ocorreram problemas no fechamento do arquivo '+AllTrim(cNomeArq)+'.')
	EndIf
EndIf
//Fechamento do Arquivo Temporario
If File(cArq+GetDbExtension())
	//Seleciona Area
	dbSelectArea('TMPT')
	dbCloseArea('TMPT')
	Ferase(cArq+GetDbExtension())
	Ferase (cArqInd+OrdBagExt())
Endif
Return

*-----------------------------*
//INICIANDO O PROCESSAMENTO  //
*-----------------------------*
Static Function OkGeraTxt()
	Close(oDlg)
	Processa({|| fRunTKT() },"Processando...")
Return

*-----------------------------*
//INICIANDO O PROCESSAMENTO  //
*-----------------------------*
Static Function fRunTkt()

Local aArea 		:= GetArea()   
Private	aTotVal		:= {0,0,0,0,0,0,0,0,0,0,0,0,0,0} 
Private	lFlag		:= .F.
Private	lTran		:= .F.
Private	lAlim		:= .F.
Private	lRef		:= .F.
Private	cFilSRO		:= ""
Private	cFilSRN		:= ""
Private	cTexto		:= ""
Private	cValAnt		:= ""
Private	nTVlrServ	:= 0
Private	nSeq		:= 1
Private	nDtrab		:= 0
Private	nRef		:= 0        
Private nVrDesc_ 	:= 0     
Private aFuncsVR_  	:= {}
Private aFuncsVT_  	:= {}
Private aFCplVR_	:= {}
Private _MesAno_  	:= StrZero(Month(mv_par01),2) + Str(Year(mv_par01),4)    
Private cFilDeVT	:= mv_par04
Private cFilAteVT   := mv_par05
Private cMatDeVT    := mv_par06
Private cMatAteVT   := mv_par07   
Private lIntervalo  := .F.  
Private cIntMat     := ""
Private dUtilDe     := mv_par12
Private dUtilAte    := mv_par13  
Private _aFeriado	:= fFeriado(dUtilDe,dUtilAte)
Private lProp_		:= .F.     
Private nDVTSRH		:= 0    
Private nDVRSRH		:= 0    
Private nVlSrh_		:= 0
Private dDtSRHDe	:= mv_par37
Private dDtSRHAte   := mv_par38     
Private nDSegSex	:= mv_par39     
Private nDSegSab	:= mv_par40      
Private lBum__		:= If (mv_par41==1,.T.,.F.)
Private lGerBUM__   := .T.
Private lVTNorm__	:= .T.
Private _xTp 		:= ""
Private _xRef		:= ""
Private _xVlr		:= 0
Private _xQtd		:= 0
Private _aAdt		:= {}


Pergunte(cPerg,.F.)
dDataRef	:= If(Empty(mv_par01),dDataBase,mv_par01) // Periodo de Referencia
cAnoMes     := Str(Year(dDataRef),4) + StrZero(Month(dDataRef),2)
_cMesAno_	:= StrZero(Month(dDataRef),2) + Str(Year(dDataRef),4)
_cDesc_     := ""
nRef		:= mv_par02
lTran		:= If(mv_par03==1,.T.,.F.)
lAlim		:= .F.
cFilDe      := MV_PAR04
cFilAte     := mv_par05
cMatDe      := mv_par06
cMatAte     := mv_par07
cCcDe       := mv_par08
cCcAte      := mv_par09
cSit        := mv_par10
cCat        := mv_par11
dEntrMin    := mv_par14
dEntrMax    := mv_par15
dVrEntr     := mv_par16
dVAEntr     := mv_par17
nPercKit    := mv_par17
nVlPonto    := mv_par18
cCodcli		:= " "
cCodclie	:= mv_par19
cUser		:= mv_par20
cNomeArq	:= mv_par21
lPedNorm	:= .T.
cFilial_ 	:= ""   
cFilVR_  	:= ""         
cFilVRP_ 	:= ""
cDepto_  	:= ""  
cAfast 		:= "S" 
cFerias 	:= "S"   
cAdmissao 	:= "S"   
nPos_		:=0                                      
dData_		:= MV_PAR01
aDepto 		:= {}    
cInter_1    := Mv_par33 
cInter_2    := Mv_par34 
cInter_3    := Mv_par35 
cInter_4    := Mv_par36          
cTip_		:= ""    
nPVr_		:= 0                         
aItens__	:= {}

cIntervalo :=  (cInter_1 + cInter_2 + cInter_3 + cInter_4)

If !Empty(cIntervalo)
                               
	cIntMat := "("
	For nx := 1 to Len(cIntervalo)
	   If Substr(cIntervalo,nx,1) != ";"
		   If cIntMat == "("
	    	  cIntMat += "'"
		   Else
	    	  cIntMat += "','"
		   EndIF
		   cIntMat += Substr(cIntervalo,nx,6) 
		   nx+=5
		EndIF   
	Next
	cIntMat += "')"  
	
	lIntervalo := .T.
    
EndIF

//Cria DBF
fCriaDBF()
//Cria o arquivo texto
While .T.
	If File(cNomeArq)
		If (nAviso := Aviso('AVISO','Deseja substituir o ' + AllTrim(cNomeArq) + ' existente ?', {'Sim','Nao','Cancela'})) == 1
			If fErase(cNomeArq) == 0
				Exit
			Else
				MsgAlert('Ocorreram problemas na tentativa de delecao do arquivo '+AllTrim(cNomeArq)+'.')
			EndIf
		ElseIf nAviso == 2
			Pergunte(cPerg,.T.)
			Loop
		Else
			Return
		EndIf
	Else
		Exit
	EndIf
EndDo
nHdl := fCreate(cNomeArq)
If nHdl == -1
	MsgAlert('O arquivo '+AllTrim(cNomeArq)+' nao pode ser criado! Verifique os parametros.','Atencao!')
	Return
Endif
//Posiciona Tabelas
dbSelectArea( "SRA" )
dbSetOrder(2)
dbGotop()
ProcRegua(SRA->(RecCount()))
// Processamento
While !SRA->(Eof()) .And. SRA->RA_FILIAL + SRA->RA_CC + SRA->RA_MAT <= cFilAte + cCcAte + cMatAte .And. lContinua
	nDtrab  	:= 30
	If lAbortPrint .Or. lEnd
		If Aviso('ATENCAO','Deseja abandonar a Geracaoo do arquivo ' + AllTrim(AllTrim(cNomeArq)) + ' ?',{'Sim','Nao'}) == 1
			lContinua := .F.
			Exit
		EndIf
	Endif
	
	If lIntervalo

		If SRA->RA_FILIAL	< cFilDe	.Or. SRA->RA_FILIAL	> cFilAte	.Or. ;
			SRA->RA_CC		< cCcDe	.Or. SRA->RA_CC		> cCcAte		.Or. ;
			!(SRA->RA_MAT $ cIntMat)	.Or. ;
			!(SRA->RA_SITFOLH $ cSit) .Or. !(SRA->RA_CATFUNC $ cCat)
			SRA->(dbSkip())
			Loop
		EndIf   
	
	Else
		// Verifica Filtro Conforme Parametros
		If SRA->RA_FILIAL	< cFilDe	.Or. SRA->RA_FILIAL	> cFilAte	.Or. ;
			SRA->RA_CC		< cCcDe	.Or. SRA->RA_CC		> cCcAte		.Or. ;
			SRA->RA_MAT		< cMatDe	.Or. SRA->RA_MAT		> cMatAte	.Or. ;
			!(SRA->RA_SITFOLH $ cSit) .Or. !(SRA->RA_CATFUNC $ cCat)
			SRA->(dbSkip())
			Loop
		EndIf     

	EndIf	
	
	//Gera Vale Transporte
	If lTran   			
		
		cFilSR0 := If(Empty(xFilial('SR0')),xFilial('SR0'),SRA->RA_FILIAL)
		cFilSRN := If(Empty(xFilial('SRN')),xFilial('SRN'),SRA->RA_FILIAL)
		lGerBUM__	:= .F.
		lVTNorm__	:= .F.      
		
		SR0->(dbSetOrder(3)) //R0_FILIAL+R0_MAT+R0_XBUM
		
		If SR0->(dbSeek(cFilSR0 + SRA->RA_MAT,.F.))
			//Verifica Dias de Vales > Zero e se o mesmo tem o Codigo do Depto no Cadastro de Funcionario
			//If SR0->R0_QDIACAL <= 0 .Or. Empty(SRA->RA_DPTKT) .Or. SR0->R0_VALCAL < 11
			If Empty(SRA->RA_DPTKT)  //SR0->R0_QDIACAL <= 0 .Or. Empty(SRA->RA_DPTKT) .Or. SR0->R0_VALCAL < 11
				SRA->(dbSkip())
				//Incrementa a regua
				IncProc('Gerando o Arquivo... ')
				Loop
			Endif
			
			
			If cFilial_ <> SRA->RA_FILIAL
				cFilial_ := SRA->RA_FILIAL
		 		fGerTTUN()
			EndIF			
				
				
			If cDepto_ <> SRA->RA_DPTKT
				cDepto_:= SRA->RA_DPTKT
			   	If ( nPos_ := Ascan(aDepto, { |x| SRA->RA_FILIAL+SRA->RA_DPTKT = X[2]})) = 0 
					aAdd(aDepto,{AllTrim(cDepto_),SRA->RA_FILIAL+SRA->RA_DPTKT})
		   	  			fGerTTDE()
				EndIF
			EndIF
				
			//Funcao responsavel por verificar se o funcionario possui BUM
			fVrfBum()
		   
	   		If SR0->R0_QDIACAL <= 0
				SRA->(dbSkip())
				Loop
			Endif
						
			If (lGerBUM__ .And. lBum__) .Or. (lVTNorm__) 
				//Grava Funcionario
				fGerTTFU()   			  				
				nSeqFu_	:= 0
				lDetVT	:= .T.  //Flag de Detalhe de Funcionario com VT
			EndIf  
				
			
			Do While !SR0->(Eof()) .And. cFilSR0 + SR0->R0_MAT == SRA->RA_FILIAL + SRA->RA_MAT .And. lContinua
				If SR0->R0_QDIACAL <= 0 .Or. AllTrim(SR0->R0_CODIGO) == '99' .Or.  SR0->R0_VALCAL < 11 .or. !SRN->(dbSeek(cFilSRN + AllTrim(SR0->R0_CODIGO), .F.))
					SR0->(dbSkip())
					Loop
				Endif
			
				If Empty(SRN->RN_ITEMPED)
					SR0->(dbSkip())
					Loop
				EndIf
				
				If SRN->RN_XBUM == "1" .And. !lBum__ //REALIZANDO CONSISTENCIA PARA TIPO DE BENEFICIO - BUM
					SR0->(dbSkip())
					Loop
				EndIf
				
				cCodVT  := AllTrim(SRN->RN_ITEMPED)
				cOper	:= AllTrim(SRN->RN_OPER_)
				nVUnit  := SRN->RN_VUNIATU
				nSeqFu_	+= 1
				//Gera Itens de VT
		   		fGerTTIT()
			  	
				SR0->(dbSkip())
			EndDo
		EndIF
	EndIf
	
	If nRef == 1 //Gera Vale Refeicao

        If ! Empty(SRA->RA_VALEREF) //Oficial           
	    //If ! Empty(SRA->RA_VALEREF) .And. (SRA->RA_SINDICA == "10" .Or. SRA->RA_SINDICA == "11" .Or. SRA->RA_SINDICA == "  ")  //Para ADM            
	    //If ! Empty(SRA->RA_VALEREF) .And. (SRA->RA_SINDICA == "20" .Or. SRA->RA_SINDICA == "21" .Or. SRA->RA_SINDICA == "22")    //Para CALL CENTER  
   	    //If ! Empty(SRA->RA_VALEREF) .And. (SRA->RA_CC <> "0065010102" .And. SRA->RA_CC <> "0065010202" .And. SRA->RA_CC <> "0065010302" .And. SRA->RA_CC <> "0065010402" .And. SRA->RA_CC <> "0065010502" .And. SRA->RA_CC <> "0065010802" .And. SRA->RA_CC <> "0065010902")  //Para TICKET (SEM HONDA)            
	    //If ! Empty(SRA->RA_VALEREF) .And. (SRA->RA_CC == "0065010102" .Or. SRA->RA_CC == "0065010202" .Or. SRA->RA_CC == "0065010302" .Or. SRA->RA_CC == "0065010402" .Or. SRA->RA_CC == "0065010502" .Or. SRA->RA_CC == "0065010802" .Or. SRA->RA_CC == "0065010902")    //Para ALELO (HONDA) 	            
	    //If (SRA->RA_VALEREF == "01" .Or. SRA->RA_VALEREF == "08" .Or. SRA->RA_VALEREF == "09" .Or. SRA->RA_VALEREF == "14") .And. (SRA->RA_SINDICA == "20" .Or. SRA->RA_SINDICA == "21" .Or. SRA->RA_SINDICA == "22")
   	    //If (SRA->RA_VALEREF == "07" .Or. SRA->RA_VALEREF == "11") .And. (SRA->RA_SINDICA == "10" .Or. SRA->RA_SINDICA == "11" .Or. SRA->RA_SINDICA == "  ")
	    
   		
			nTotBen := 0                    
			nDVRSRH := 0
			
			If cValAnt != SRA->RA_VALEREF

				If !Empty(SRA->RA_VALEREF) .And. SRX->(dbSeek(xFilial('SRX') + '26' + SRA->RA_FILIAL + SRA->RA_VALEREF, .F.))
					lFlag := .T.
				ElseIf !Empty(SRA->RA_VALEREF) .And. SRX->(dbSeek(xFilial('SRX') + '26            ' + SRA->RA_VALEREF, .F.))
					lFlag := .T.
				End

				cValAnt := SRA->RA_VALEREF

			Else

				lFlag := .T.

			Endif
			
			If lFlag
			
   				nQtRef_ := Val(Subst(SRX->RX_TXT,33,3))
				nVlUnit := Val(Subst(SRX->RX_TXT,21,12))				
   				
   				If nQtRef_ <= 0
	
					CalcDias_(dUtilDe,dUtilAte,@nQtRef_) 
														
				EndIF
				
				nVlSrh_:= nVrDesc_ 	:= 0
				cFilMat_	:= (SRA->RA_FILIAL + SRA->RA_MAT)

			   	fDescVR(cFilMat_) // Funcao utilizada para abater quantidade de Vales informadas na Tabela SZ8  
				
				If (SRA->RA_VALEREF == "08" .or. SRA->RA_VALEREF == "09" .or. SRA->RA_VALEREF == "10" .or. SRA->RA_VALEREF == "12" .or. SRA->RA_VALEREF == "16") .And. (SRA->RA_SINDICA == "10" .Or. SRA->RA_SINDICA == "11")
					nQtRef_ += nDSegSab	    
				ElseIf SRA->RA_VALEREF <> "08" .And. SRA->RA_VALEREF <> "09" .And. SRA->RA_VALEREF <> "10" .And. SRA->RA_VALEREF <> "12" .And. SRA->RA_VALEREF <> "16" .And. (SRA->RA_SINDICA == "10" .Or. SRA->RA_SINDICA == "11" .Or. SRA->RA_SINDICA == "  ")
					nQtRef_ += nDSegSex
				EndIf
		   	    
		   	    If Len(_aAdt) > 0 
				
					For xxwx := 1 To Len(_aAdt)
			   	    
				   	    If _aAdt[xxwx,2] > 0 // Quantidade
				   	    
						   	If _aAdt[xxwx,1] ==  "0" // Desconta
						
						   	    nQtRef_ := (nQtRef_ - _aAdt[xxwx,2]) 	
						   	    	   	    				   	    
						   	   	If nQtRef_ < 0 
					   	    		nQtRef_ := 0
					   	    	EndIf
						
						   	ElseIf _aAdt[xxwx,1] ==  "1" // Soma
						
						   	    nQtRef_ := (nQtRef_ + _aAdt[xxwx,2]) 		   	    
						
						   	EndIf 
						   	
						   	nTotBen     := Round( nVlUnit * nQtRef_, 2 )
						
						EndIf   				   	    
					   	
					   	If _aAdt[xxwx,4] > 0 // Valor   
					   			   	        
							nTotBen     := Round( nVlUnit * nQtRef_, 2 )
							
							If _aAdt[xxwx,3] ==  "0" // Desconta								   				   	    
						
						   	    nTotBen := Round((nTotBen - _aAdt[xxwx,4]),2)
						
						   	    If nTotBen < 0 			   	
					   	    		nTotBen := 0			   	
					   	    	EndIf
		
						   	ElseIf _aAdt[xxwx,3] ==  "1" // Soma
		
							   	nTotBen := Round((nTotBen + _aAdt[xxwx,4]),2)
		
						   	EndIf			   		
		
						EndIf	   	       
				   	
				   	Next                                  	   	    		   	    		   	    

				Else  

					nTotBen     := Round( nVlUnit * nQtRef_, 2 )
					   	
				EndIf		   	                                         	   	    		   	    		   	    
		   				 
				DiasVRSRH() //Verifica quantidade importada da SRH				
				
				nVlSrh_ := (nDVRSRH * nVlUnit)
				
				nTotBen += nVlSrh_		   				 
		   				   			     		 
				lFlag := .F.
					
				If nRef == 1 .And. nTotBen > 0 //Vale Refeicao Eletronico
					
					If cFilVR_ <> SRA->RA_FILIAL
						cFilVR_ := SRA->RA_FILIAL
						fGerTTREX()
					EndIF
					
					//Gera Item Funcionario
					fGerTRE()
					fGerTRF()                                                         
					fGerTTRE()
					lDetVRE := .T. //Flag de Detalhe de Funcionario com VR Eletronico 
					
					_cDesc_ := Substr(Posicione("SRX",1,xFilial("SRX")+"26            "+SRA->RA_VALEREF,"RX_TXT"),1,15)  
					
					If nVlSrh_ > 0 
						aAdd(aFCplVR_,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_VALEREF,_cDesc_,nDVRSRH,nVlUnit,nVlSrh_,Date(),_MesAno_,"C"}) // Carrega os dados dos Funcionarios											
					EndIf	
					
					aAdd(aFuncsVR_,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_VALEREF,_cDesc_,nQtRef_,nVlUnit,(nTotBen - nVlSrh_),Date(),_MesAno_,"N"}) // Carrega os dados dos Funcionarios					
					
				Endif
				
			EndIf
			
		Endif
		
	Endif
	
	//Vale Alimentação (Cesta Basica)
	If lAlim
		If SRA->RA_CESTAB == "S"
			If SRX->(dbSeek(xFilial('SRX') + '35' + SRA->RA_FILIAL,.F.))
				lFlag := .T.
			Else
				If SRX->(dbSeek(xFilial('SRX') + '35  ', .F.))
					lFlag := .T.
				End
			End
			If lFlag
				//Valor Cesta
				nValRef := Val(Subst(SRX->RX_TXT,1,11))
				
				If	( SRA->RA_SITFOLH == "F" .And. GetMv("MV_CALREFE") == "S" ) .Or.;
					( SRA->RA_SITFOLH == "A" .And. GetMv("MV_CALREAF") == "S" ) .Or.;
					( SRA->RA_SITFOLH == " " )
				
					If ( SRA->RA_SITFOLH == "F" .And. GetMv("MV_CALREFE") == "S" .And.;
						GetMv("MV_CALREPR") == "S" ) .Or.;
						( SRA->RA_SITFOLH == "A" .And. GetMv("MV_CALREAF") == "S" .And.;
						GetMv("MV_CALREPR") == "S" ) .Or.;
						( SRA->RA_SITFOLH == " " .And. GetMv("MV_CALREAD") == "S" )
						nTotBen := Round(nValRef/30 * nDtrab,2)
				
					Else
				
						nTotBen := nValRef
				
					Endif
				Else
					nTotBen := 0
				Endif
				lFlag := .F.
				If nTotBen > 0
					//Pesquisa e Grava Unidade de Entrega
					If !TMPT->(dbSeek("TRA  " + SRA->RA_CC),Found())
						fGerTAE()
					Endif
					//Gera Item Funcionario
					fGerTAF()
					lDetVAE := .T. //Flag de Detalhe de Funcionario com VA Eletronico
				Endif
			Endif
		Endif
	Endif
	SRA->(dbSkip())
	IncProc('Gerando o Arquivo... ')
Enddo

If lTran
	fGravaSZ3() // Funcao Responsavel pela Gravacao da Tabela SZ3 
EndIf

If Len(aFuncsVR_) > 0
	fGravaSZ4() // Funcao Responsavel pela Gravacao da Tabela SZ4 
EndIf

//Grava Arquivo
	If lDetVRE //Funcionario com Detalhe de VR Eletronico
		//Inicia Sequencia
		nSeq	:= 1
		//Header do Vale Refeicao
		fGerHTRE()     
		//Unidades de entrega de VR
		If TMPT->(dbSeek("TRE"),Found())
			While TMPT->TIPREG = "TRE"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,9) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Item de Vale Refeicao
		If TMPT->(dbSeek("TRF"),Found())
			While TMPT->TIPREG = "TRF"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,9) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Item Incluso
		If TMPT->(dbSeek("TTRE"),Found())
			While TMPT->TIPREG = "TTRE"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,9) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Item Incluso 2
		If TMPT->(dbSeek("TTREX"),Found())
			While TMPT->TIPREG = "TTREX"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,9) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Trailler de VR
		fGerTTREF()
	Endif

If (lDetVT .Or. lDetVR .Or. lDetVAE) //Flag de Detalhe de Funcionario com VT,VR (Papel e Eletronico) ou VA Eletronico

  	fGerLSUP5()

	If lDetVT //Funcionario com Detalhe de VT
		//Header do Arquivo de VT
		fGerT()
		//Calculo do Valor do Servico
		nTVlrServ := (nPercKit * aTotVal[TOTPAS]) + (aTotVal[TOTUEN] * nVlPonto)
		//Registro de Pedido
		fGerTTPE()
		//Unidade de Entrega
		If TMPT->(dbSeek("TTUN"),Found())
			While TMPT->TIPREG = "TTUN"
				fGravaReg(AllTrim(TMPT->TEXTO))
				TMPT->(dbSkip())
			Enddo
		Endif
		//Departamento
		If TMPT->(dbSeek("TTDE"),Found())
			While TMPT->TIPREG = "TTDE"
				fGravaReg(AllTrim(TMPT->TEXTO))
				TMPT->(dbSkip())
			Enddo
		Endif
		//Funcionarios
		If TMPT->(dbSeek("TTFU"),Found())
			While TMPT->TIPREG = "TTFU"
				fGravaReg(AllTrim(TMPT->TEXTO))
				TMPT->(dbSkip())
			Enddo
		Endif
		//Item de Vale Transporte
		If TMPT->(dbSeek("TTIT"),Found())
			While TMPT->TIPREG = "TTIT"
				fGravaReg(AllTrim(TMPT->TEXTO))
				TMPT->(dbSkip())
			Enddo
		Endif
		//Trailler de VT
		fGerTT99()
	Endif
	If lDetVR //Funcionario com Detalhe de VR
		//Header do Vale Refeicao
		fGerTR010()
		//Unidades de entrega de VR
		If TMPT->(dbSeek("TR012"),Found())
			While TMPT->TIPREG = "TR012"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,5) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Item de Vale Refeicao
		If TMPT->(dbSeek("TR013"),Found())
			While TMPT->TIPREG = "TR013"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,5) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Trailler de VR
		fGerTR019()
	Endif
	If lDetVAE //Funcionario com Detalhe de VA Eletronico
		//Inicia Sequencia
		nSeq	:= 1
		//Header do Vale Alimentacao
		fGerHTAE()
		//Unidades de entrega de VA
		If TMPT->(dbSeek("TRA"),Found())
			While TMPT->TIPREG = "TRA"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,5) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Item de Vale Alimentacao
		If TMPT->(dbSeek("TAF"),Found())
			While TMPT->TIPREG = "TAF"
				cTexto	:= AllTrim(TMPT->TEXTO)
				cTexto 	+= StrZero(nSeq,5) + CRLF
				fGravaReg(cTexto)
				TMPT->(dbSkip())
				nSeq	+= 1
			Enddo
		Endif
		//Trailler de VA
		fGerTTAE()
	Endif
	//Trailler do Arquivo
	fGerLSUP9()
Endif

RestArea(aArea)
Return

*---------------------*
//GERANDO O HEADER T //
*---------------------*
Static Function fGerT()
	cTexto := fGerStr(4,"T")										// 001 - 004 -> Tipo do Pacote
	cTexto += "A"														// 005 - 005 -> Ordem do Kit
	cTexto += GravaData(dDataBase,.F.,8)						// 006 - 013 -> Data da Geracao
	cTexto += "V4.0"													// 014 - 017 -> Ordem do Kit
	cTexto += Space(60)												// 018 - 077 -> Brancos
	cTexto += CRLF
	aTotVal[TOTHEA] += 1
	fGravaReg(AllTrim(cTexto))
Return

*----------------------*
//GERANDO O LOTE TTPE //
*----------------------*
Static Function fGerTTPE()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "TTPE"										  // 001 - 004 -> Tipo do Produto
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )	  // 005 - 022 -> Cnpj Principal
cTexto += "K."+Dtoc(dDataRef)                             // 023 - 032 -> Numero do Pedido
cTexto += StrZero(aTotVal[TOTUEN],4)                      // 033 - 036 -> Qde Unidades Pedido
cTexto += StrZero(aTotVal[TOTDEP],4)                      // 037 - 040 -> Qde Deptos Pedido
cTexto += StrZero(aTotVal[TOTFUT],5)                      // 041 - 045 -> Qde Funcionario Pedido
cTexto += StrZero(aTotVal[TOTITT],6)                      // 046 - 051 -> Qde Itens Pedido
cTexto += Transform(nTVlrServ,'9999999999999.99')         // 052 - 067 -> Valor Servicos Pedido
cTexto += Transform(aTotVal[TOTPAS],'9999999999999.99')   // 068 - 083 -> Valor Bilhetes Pedido
cTexto += GravaData(dDataBase,.F.,8)                      // 084 - 091  -> Data de Geracao
cTexto += " "                                             // 092 - 092 -> Espacos
cTexto += GravaData(dUtilDe,.F.,8)                        // 093 - 100  -> Periodo Utilizacao De
cTexto += GravaData(dUtilAte,.F.,8)                       // 101 - 108  -> Periodo Utilizacao Ate
cTexto += Transform(nPercKit,'999999999.99')              // 109 - 120 -> Preco de 01 Kit
cTexto += Transform(nVlPonto,'999999999.99')              // 121 - 132 -> Preco por Ponto Entrega
cTexto += "N"                                             // 133 - 133 -> Tipo do Pedido
cTexto += StrZero(aTotVal[TOTUEN],4)                      // 134 - 137 -> Qde Unidades Pagas
cTexto += "C"                                             // 138 - 138 -> Ordem do Pedido TT
cTexto += "P"                                             // 139 - 139 -> Tipo Rateio Entregas
cTexto += "%  "                                           // 140 - 142 -> Moeda do Kit
cTexto += "R$ "                                           // 143 - 145 -> Moeda da Entrega
cTexto += CRLF
aTotVal[TOTDET] += 1
fGravaReg(AllTrim(cTexto))
Return

*----------------------*
//GERANDO O LOTE TTUN //
*----------------------*
Static Function fGerTTUN()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]          
	cNome_ := aEmp[nPos,3]          
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "TTUN"                                                // 001 - 004 -> Tipo de Registro
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )       // 005 - 022 -> CNPJ
cTexto += "K."+Dtoc(dDataRef)                                   // 023 - 032 -> Numero do Pedido
cTexto += StrZero(Val(SRA->RA_FILIAL),6)                             // 033 - 038 -> Codigo da Unidade
cTexto += fGerStr(26,cNome_)                           // 039 - 064 -> Nome Uni.Entrega
cTexto += fGerStr(4,"R")                                        // 065 - 068 -> Tipo Logradouro
cTexto += fGerStr(30,mv_par23)                                  // 069 - 098 -> Nome do Logradouro
cTexto += fGerZero(6,mv_par24)                                  // 099 - 104 -> Numero do Logradouro
cTexto += fGerStr(10,mv_par25)                                  // 105 - 114 -> Complemento do Logradouro
cTexto += fGerStr(15,mv_par26)                                  // 115 - 129 -> Bairro
cTexto += fGerStr(25,mv_par27)                                  // 130 - 154 -> Municipio
cTexto += Subst(mv_par28,1,5) + "-" + Subst(mv_par28,6,3)       // 155 - 163 -> CEP
cTexto += mv_par29                                              // 164 - 165 -> Estado
cTexto += GravaData(dEntrMin,.F.,8)                             // 166 - 173 -> Data Minima Entrega
cTexto += GravaData(dEntrMax,.F.,8)                             // 174 - 181 -> Data Maxima Entrega
cTexto += fGerStr(20,mv_par30)                                  // 182 - 201 -> Responsavel Recebimento //AQUI
cTexto += "011"+ Strzero(Val(mv_par31),8)                       // 202 - 212 -> Fone Contato  //AQUI
cTexto += fGerZero(4,"0")                                       // 213 - 216 -> Ramal
cTexto += If(mv_par32=1,"S","N")                                // 217 - 217 -> Lista de Assinatura
cTexto += Space(40)                                             // 218 - 257 -> Reservado
cTexto += "N"                                                   // 258 - 258 -> Separacao por Departamento
cTexto += CRLF
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTUN"
	TMPT->CODIGO	:= SM0->M0_CODIGO + SM0->M0_CODFIL
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTUEN] += 1
	aTotVal[TOTDET] += 1
Endif
Return

*----------------------*
//GERANDO O LOTE TTDE //
*----------------------*
Static Function fGerTTDE()


aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "TTDE"                                             // 001 - 004 -> Tipo de Produto
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )    // 005 - 022 -> CNPJ
cTexto += "K."+Dtoc(dDataRef)                                // 023 - 032 -> Numero do Pedido
cTexto += StrZero(Val(SRA->RA_FILIAL),6)                             // 033 - 038 -> Codigo da Unidade
cTexto += fGerZero(6,SRA->RA_DPTKT)                          // 039 - 044 -> Codigo Departamento
cTexto += fGerStr(26,Posicione("SZ0",1,xFilial("SZ0") + SRA->RA_DPTKT,"Z0_DESC"))      // 045 - 070 -> Nome Departamento //LRS
cTexto += Space(20)                                          // 071 - 090 -> Reservado
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )    // 091 - 108 -> CNPJ de Faturamento
cTexto += CRLF
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTDE"
	TMPT->CODIGO	:= SM0->M0_CODIGO+SM0->M0_CODFIL
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTDEP]	+= 1
	aTotVal[TOTDET]	+= 1
Endif
Return

*----------------------*
//GERANDO O LOTE TTFU //
*----------------------*
Static Function fGerTTFU()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
Else
	cCNPJ_ := "99999999999999"
EndIf

cTexto := "TTFU"                                           // 001 - 004 -> Tipo do Produto
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )  // 005 - 022 -> Cnpj Principal
cTexto += "K."+Dtoc(dDataRef)                              // 023 - 032 -> Numero do Pedido
cTexto += StrZero(Val(SRA->RA_FILIAL),6)                             // 033 - 038 -> Codigo da Unidade
cTexto += fGerZero(6,SRA->RA_DPTKT)
cTexto += StrZero(Val(SRA->RA_CIC),12)				        // 045 - 052 -> Codigo do Funcionario //Alterado de RA_MAT por RA_CIC
cTexto += fGerStr(30,SRA->RA_NOME)                         // 057 - 086 -> Nome do Funcionario
cTexto += fGerStr(10,STRTRAN(SRA->RA_RG,".",""),1,10)      // 087 - 096 -> Nro RG do funcionário
cTexto += fGerZero(11,SRA->RA_CIC)                         // 097 - 107 -> Nro CPF do funcionário
cTexto += Space(4)							                    // 108 - 111 -> Reservado
cTexto += GravaData(SRA->RA_NASC,.F.,8)           		     // 112 - 119 -> Data Nascimento aaaammdd
cTexto += "SP" //SRA->RA_RGORG                        	  // 120 - 121 -> Estado de Emissao do RG ALTERAR - CRIAR CAMPO ESPECIFICO
cTexto += SRA->RA_SEXO                        			     // 122 - 122 -> Sexo do funcionário
cTexto += fGerStr(30,SRA->RA_MAE)                          // 123 - 152 -> Nome da Mãe do funcionário
cTexto += fGerStr(5,"R")                       			     // 153 - 157 -> Tipo do Logradouro fixamos "RUA"
cTexto += fGerStr(40,SRA->RA_ENDEREC)                      // 158 - 197 -> Nome da Mãe do funcionário
cTexto += fGerZero(6,"0")                                  // 198 - 203 -> Nro. do Logradouro fixamos "000000"
cTexto += fGerStr(15,SRA->RA_COMPLEM)                      // 204 - 218 -> Complemento do Endereco
cTexto += fGerStr(40,SRA->RA_MUNICIP)                  	  // 219 - 258 -> Municipio do Endereco
cTexto += fGerStr(30,SRA->RA_BAIRRO)               		  // 259 - 288 -> Municipio do Endereco
cTexto += fGerZero(8,SRA->RA_CEP)             			     // 289 - 296 -> Cep do Endereco
cTexto += SRA->RA_ESTADO  								           // 297  - 298 -> Estado do Endereco
cTexto += "000201"
cTexto += CRLF
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTFU"
	TMPT->CODIGO	:= SRA->RA_FILIAL + SRA->RA_NOME //SRA->RA_FILIAL + SRA->RA_MAT
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTFUT]	+= 1
	aTotVal[TOTDET]	+= 1
Endif
Return

*----------------------*
//GERANDO O LOTE TTIT //
*----------------------*
Static Function fGerTTIT()

aEmp := {}
fDePara(@aEmp)            

// Carrega a Quantidade de Dias importados atraves de SRH
nDVTSRH := 0 
DiasVTSRH() 

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
Else
	cCNPJ_ := "99999999999999"
EndIf

cTexto := "TTIT"                                             // 001 - 004 -> Tipo do Produto
cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )    // 005 - 022 -> Cnpj Principal
cTexto += "K."+Dtoc(dDataRef)                           	    // 023 - 032 -> Numero do Pedido
cTexto += StrZero(Val(SRA->RA_FILIAL),6)                             // 033 - 038 -> Codigo da Unidade
cTexto += fGerStr(06,SRA->RA_DPTKT)
cTexto += StrZero(Val(SRA->RA_CIC),12)				        // 045 - 052 -> Codigo do Funcionario //Alterado de RA_MAT por RA_CIC
cTexto += StrZero(nSeqFu_,3)                          		 // 057 - 059 -> Seq Itens Funcionario
cTexto += StrZero((SR0->R0_QDIACAL + nDVTSRH),8)                         // 060 - 067 -> Qde Bilhetes/Viagens
cTexto += fGerZero(9,Transform(SRN->RN_VUNIATU,'999999.99')) // 068 - 076 -> Valor Tarifa do Item
cTexto += fGerStr(6,SRN->RN_OPER_)                           // 077 - 082 -> Codigo Operadora Transp
cTexto += fGerStr(12,SRN->RN_ITEMPED)                        // 083 - 094 -> Codigo Bilhete Operadora
cTexto += fGerStr(4,SRN->RN_TIPBIL_)                         // 095 - 098 -> Tipo Bilhete
cTexto += IF ( lPedNorm,"N","C")                           	 // 099 - 099 -> Flag Tipo Pedido
cTexto += CRLF
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTIT"
	TMPT->CODIGO	:= Space(8)
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTITT]	+= 1
	aTotVal[TOTPAS]	+= SR0->R0_QDIACAL
	aTotVal[TOTDET]	+= 1
Endif   

If nDVTSRH > 0 
	aAdd(aFuncsVT_,{SRA->RA_FILIAL,SRA->RA_MAT, AllTrim(SR0->R0_CODIGO),SRN->RN_DESC, SR0->R0_DIASPRO,SR0->R0_QDIAINF,SR0->R0_QDNUTIL,nDVTSRH,(SRN->RN_VUNIATU*nDVTSRH),;
	SR0->R0_QDIADIF,SR0->R0_VALDIF,SR0->R0_CC,SR0->R0_SALBASE,_MesAno_,"C"})
EndIf

Return

*----------------------*
//GERANDO O LOTE TT99 //
*----------------------*
Static Function fGerTT99()
cTexto := "9999"                               // 001 - 004 -> Fixo "9999"
cTexto += StrZero(aTotVal[TOTITT],8)           // 005 - 012 -> Total Linhas
cTexto += Space(152)                           // 013 - 164 -> Brancos
cTexto += CRLF
aTotVal[TOTTRA]	+= 1
fGravaReg(AllTrim(cTexto))
Return

*-----------------------*
//GERANDO O LOTE TR010 //
*-----------------------*
Static Function fGerTR010()
cTexto := "TR01"                                   // 001 - 004 -> Tipo do Produto
cTexto += "0"                                      // 005 - 005 -> Tipo Registro
cTexto += "R"                                      // 006 - 006 -> Refeicao
cTexto += cCodCli				                        // 007 - 016 -> Codigo Cliente Ticket
cTexto += fGerStr(30,SM0->M0_NOMECOM)              // 017 - 046 -> Nome da Empresa
cTexto += GravaData(dDataBase,.F.,8)               // 047 - 054 -> Data de Geracao
cTexto += GravaData(dVrEntr,.F.,8)                 // 055 - 062 -> Data de Entrega
cTexto += "A"                                      // 063 - 063 -> Tipo do Pedido
cTexto += " "                                      // 064 - 064 -> Brancos
cTexto += "S"                                      // 065 - 065 -> Relatorio Assinaturas
cTexto += "1"                                      // 066 - 066 -> 1a Linha Pers Ticket
cTexto += "2"                                      // 067 - 067 -> 2a Linha Pers Ticket
cTexto += "4"                                      // 068 - 068 -> 1a Linha Pers Rotulo
cTexto += "5"                                      // 069 - 069 -> 2a Linha Pers Rotulo
cTexto += "N"                                      // 070 - 070 -> Recibo Encarte
cTexto += "N"                                      // 071 - 071 -> Relatorio Gerencial
cTexto += "N"                                      // 072 - 072 -> Resumo Unidades
cTexto += Space(7)                                 // 073 - 079 -> Brancos
cTexto += StrZero(Month(dDataRef),2)               // 080 - 081 -> Mes Utilizacao
cTexto += Space(19)                                // 082 - 100 -> Brancos
cTexto += "04"                                     // 101 - 102 -> Tipo de Lay-Out
cTexto += Space(56)								         // 103 - 158 -> Reservado
cTexto += StrZero(nSeq,6)                          // 159 - 164 -> Controle Sequencia
cTexto += CRLF
nSeq	+= 1
aTotVal[TOTHEA] += 1
fGravaReg(AllTrim(cTexto))
aTotVal[TOTDET]	+= 1
Return

*-----------------------*
//GERANDO O LOTE TR012 //
*-----------------------*
Static Function fGerTR012()

cTexto := "TR01" 						         	       	// 001 - 004 -> Tipo do Produto
cTexto += "2"									               // 005 - 005 -> Tipo Registro
cTexto += fGerZero(6,SM0->M0_CODIGO+SM0->M0_CODFIL)   // 006 - 011 -> Codigo do Depto
cTexto += fGerStr(20,SM0->M0_NOMECOM)   				   // 012 - 031 -> Nome do Depto
cTexto += fGerStr(4,"R")                              // 032 - 035 -> Tipo de Logradouro
cTexto += fGerStr(30,mv_par23)                        // 036 - 065 -> Nome do Logradouro
cTexto += fGerZero(6,mv_par24)                        // 066 - 071 -> Numero do Logradouro
cTexto += mv_par25                                    // 072 - 081 -> Complemento do Logradouro
cTexto += fGerStr(25,mv_par27)                        // 082 - 106 -> Municipio
cTexto += fGerStr(15,mv_par26)                        // 107 - 121 -> Bairro
cTexto += Subst(mv_par28,1,5)                         // 122 - 126 -> CEP
cTexto += mv_par29                                    // 127 - 128 -> Estado
cTexto += fGerStr(20,mv_par30)                        // 129 - 148 -> Responsavel
cTexto += Subst(mv_par28,5,3)                         // 149 -  151 -> Complemento CEP
cTexto += Space(7)                                    // 152 - 158 -> Reservado
cTexto += "0"                                         // 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TR012"
	TMPT->CODIGO	:= SM0->M0_CODIGO+SM0->M0_CODFIL
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTDET]	+= 1
Endif
Return

*-----------------------*
//GERANDO O LOTE TR013 //
*-----------------------*
Static Function fGerTR013()

cTexto := "TR01"                                                                         // 001 - 004 -> Tipo do Produto
cTexto += "3"                                                                            // 005 - 005 -> Tipo Registro
cTexto += fGerZero(6,SRA->RA_DPTKT)                                                         // 006 - 011 -> Codigo do Depto
cTexto += fGerStr(20,Posicione("SZ0",1,xFilial("SZ0") + SRA->RA_DPTKT,"Z0_DESC"))     // 012 - 031 -> Nome do Depto
cTexto += fGerZero(12,SRA->RA_FILIAL + SRA->RA_MAT)                                      // 032 - 043 -> Codigo do Funcionario
cTexto += Space(26)                                                                      // 044 - 069 -> Personalizacao By Cliente
cTexto += fGerZero(6,SM0->M0_CODIGO+SM0->M0_CODFIL)                                      // 070 - 075 -> Codigo da Unidade  //LRS2
cTexto += fGerStr(20,SM0->M0_NOMECOM)                                                    // 076 - 095 -> Descricao da Unidade
cTexto += StrZero(nQtdBen,3)                                                             // 096 - 098 -> Total Tickets Func
cTexto += StrZero(nQtdBen,2)                                                             // 099 - 100 -> Tickets Por Talao
cTexto += StrZero(Int(nValRef*100),9)                                                    // 101 - 109 -> Valor Facial Ticket
cTexto += "R"                                                                            // 110 - 110 -> Refeicao
cTexto += "C"                                                                            // 111 - 111 -> Carne
cTexto += fGerStr(30,SRA->RA_NOME)                                                       // 112 - 141 -> Nome do Funcionario
cTexto += Space(17)                                                                      // 142 - 158 -> Brancos
cTexto += "0"                                                                            // 159 - 164 -> Controle Sequencia
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TR013"
	TMPT->CODIGO	:= Space(8)
	TMPT->TEXTO		:= cTexto
	MSunLock()
	aTotVal[TOTQVR]	+= nQtdBen
	aTotVal[TOTVVR]	+= (nValRef * nQtdBen)
	aTotVal[TOTDET]	+= 1
Endif

*-----------------------*
//GERANDO O LOTE TR019 //
*-----------------------*
Static Function fGerTR019()
cTexto := "TR01"                                // 001 - 004 -> Tipo do Produto
cTexto += "9"                                   // 005 - 005 -> Tipo Registro
cTexto += StrZero(aTotVal[TOTQVR],8)            // 006 - 013 -> Total Tickets
cTexto += StrZero(aTotVal[TOTVVR] * 100,14)     // 014 - 027 -> Total Pedidos
cTexto += Space(131)                            // 028 - 158 -> Brancos
cTexto += StrZero(nSeq,6)                       // 159 - 164 -> Controle Sequencia
cTexto += CRLF
aTotVal[TOTTRA]	+= 1
nSeq			+= 1
fGravaReg(AllTrim(cTexto))
Return

*----------------------*
//GERANDO O LOTE SUP5 //
*----------------------*
Static Function fGerLSUP5()
cTexto := "LSUP5"                      // 001 - 005 -> Tipo do Registro
cTexto += fGerStr(8,cUser)             // 006 - 013 -> Nome do Usuario que gerou o arquivo
cTexto += Space(11)                    // 014 - 024 -> Brancos
cTexto += GravaData(dDataBase,.F.,8 )  // 025 - 032 -> Data da Geracao
cTexto += Time()	   				       // 033 - 040 -> Hora da Gravação HH.MM.SS
cTexto += "LAYOUT-05/05/2008"           // 041 - 057 -> VERSAO
cTexto += Space(106)                   // 047 - 207 -> Brancos
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
Return

*----------------------*
//GERANDO O LOTE HTRE //
*----------------------*
Static Function fGerHTRE()
aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "00"           	           									// 001 - 002 -> Tipo do Registro
cTexto += "011"			    	       									// 003 - 005 -> VERSAO
cTexto += cCNPJ_									                    // 006 - 019 -> CNPJ
//cTexto += Transform(cCNPJ_,'@R 99.999.999/9999-99' )                    // 006 - 019 -> CNPJ
cTexto += fGerStr(40,cNome_)		  									// 020 - 059 -> Razao Social
cTexto += Space(282)   				   									// 060 - 341 -> Brancos
cTexto += StrZero(nSeq,9)	          									// 342 - 350 -> Controle Sequencia
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
nSeq += 1
aTotVal[TOTHEA] += 1
Return

*---------------------*
//GERANDO O LOTE TRE //
*---------------------*
Static Function fGerTRE()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "10"														// 001 - 002 -> Fixo 00
cTexto += cCNPJ_													// 003 - 016 -> CNPJ
cTexto += "Cod01"+Space(25)											// 017 - 046 -> Cod. Local Entrega
cTexto += "Matriz"+Space(74)										// 047 - 126 -> Nome Local Entrega
cTexto += fGerStr(20,"Rua")											// 127 - 146 -> Tipo Logradouro
cTexto += fGerStr(40,mv_par23)										// 147 - 186 -> Logradouro
cTexto += fGerZero(6,mv_par24)										// 187 - 192 -> Numero
cTexto += fGerZero(20,mv_par25)										// 193 - 212 -> Complemento
cTexto += fGerStr(30,mv_par26)										// 213 - 242 -> Bairro
cTexto += fGerStr(30,mv_par27)										// 243 - 272 -> Cidade
cTexto += mv_par29													// 273 - 274 -> UF
cTexto += Subst(mv_par28,1,8)                                       // 275 - 282 -> CEP
cTexto += fGerStr(30,mv_par30)										// 283 - 312 -> Nome Interlocutor
cTexto += Space(29)													// 313 - 341 -> Filler
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TRE  "
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif
Return

*---------------------*
//GERANDO O LOTE TRF //
*---------------------*
Static Function fGerTRF()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "30"														// 001 - 002 -> Fixo 30
cTexto += cCNPJ_													// 003 - 016 -> CNPJ
cTexto += StrZero(Val(SRA->RA_CIC),11)								// 017 - 027 -> CPF
cTexto += "Cod01"+Space(25)											// 028 - 057 -> Cod. Local de Entrega
cTexto += Space(12)											   		// 058 - 069 -> Cod. do C.C.
cTexto += StrZero(Val(SRA->RA_MAT),10)								// 070 - 079 -> Matrícula
cTexto += fGerStr(40,SRA->RA_NOME)					        		// 080 - 119 -> Nome do Funcionario
cTexto += Space(24)													// 120 - 143 -> Nome Impresso Cartão
cTexto += GravaData(SRA->RA_NASC,.F.,8)								// 144 - 151 -> Data Nascimento									
cTexto += SRA->RA_SEXO									   			// 152 - 152 -> Sexo
cTexto += Space(02)													// 153 - 154 -> Faixa Salarial
cTexto += Space(187)												// 155 - 341 -> Filler
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TRF"
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif
Return

*----------------------*
//GERANDO O LOTE TTRE //
*----------------------*
Static Function fGerTTRE()
aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "50"														// 001 - 002 -> Fixo 50
cTexto += cCNPJ_													// 003 - 016 -> CNPJ
cTexto += "VBR"														// 017 - 019 -> Cod. Produto
cTexto += GravaData(dVrEntr,.F.,8)									// 020 - 027 -> Data Agendamento
cTexto += Space(314)												// 028 - 341 -> Filler
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTRE"
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif
Return

*----------------------*
//GERANDO O LOTE TTREX //
*----------------------*   
Static Function fGerTTREX()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "60"														// 001 - 002 -> Fixo 60
cTexto += cCNPJ_													// 003 - 016 -> CNPJ
cTexto += "VBR"														// 017 - 019 -> Cod. Produto
cTexto += StrZero(Val(SRA->RA_CIC),11)								// 020 - 030 -> CPF
cTexto += Space(40)											   		// 031 - 070 -> Nome Provisorio
cTexto += StrZero(Round(nTotBen * 100,2),11)						// 071 - 081 -> Valor Total do Beneficio
cTexto += Space(260)												// 082 - 341 -> Brancos
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TTREX  "
	TMPT->CODIGO	:= SM0->M0_CODIGO+SM0->M0_CODFIL
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif

Return 

*----------------------*
//GERANDO O LOTE TTREF //
*----------------------*   
Static Function fGerTTREF()

aEmp := {}
fDePara(@aEmp)

If(nPos:=Ascan(aEmp,{|x| x[1] == cFilAnt}))>0
	cCNPJ_ := aEmp[nPos,2]
	cNome_ := aEmp[nPos,3]
Else
	cCNPJ_ := "99999999999999"
	cNome_ := ""
EndIf

cTexto := "99"													// 001 - 002 -> Fixo 99
cTexto += cCNPJ_												// 003 - 016 -> CNPJ
cTexto += Space(325)											// 017 - 341 -> Brancos
cTexto += StrZero(nSeq,9)										// 342 - 350 -> Controle Sequencia
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
nSeq += 1
Return

*----------------------*
//GERANDO O LOTE HTAE //
*----------------------*
Static Function fGerHTAE()
cTexto := "T"														// 001 - 001 -> Fixo T
cTexto += "A"														// 002 - 002 -> Alimentacao
cTexto += "02"														// 003 - 004 -> Fixo 02
cTexto += "0"														// 005 - 005 -> 0
cTexto += "R"														// 006 - 006 -> Refeicao
cTexto += cCodClie												// 007 - 016 -> Codigo Cliente Ticket
cTexto += fGerStr(30,SM0->M0_NOMECOM)						// 017 - 046 -> Nome da Empresa
cTexto += GravaData(dDataBase,.F.,8)						// 047 - 054 -> Data de Geracao
cTexto += GravaData(dVAEntr,.F.,8)							// 055 - 062 -> Data de Entrega
cTexto += "C"														// 063 - 063 -> C
cTexto += Space(16)												// 064 - 079 -> Brancos
cTexto += StrZero(Month(dDataBase),2)						// 080 - 081 -> Mes de Referencia
cTexto += Space(19)												// 082 - 100 -> Brancos
cTexto += "04"														// 101 - 102 -> 04
cTexto += "33"														// 103 - 104 -> Tipo de Cartao - (TRE
cTexto += Space(48)												// 105 - 152 -> Brancos
cTexto += fGerStr(06,"SUP")									// 153 - 158 -> Preencher com "SUP"
cTexto += StrZero(nSeq,6)										// 159 - 164 -> Controle Sequencia
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
nSeq += 1
aTotVal[TOTHEA] += 1
Return

*---------------------*
//GERANDO O LOTE TAE //
*---------------------*
Static Function fGerTAE()

cTexto := "T"														// 001 - 001 -> Tipo do Produto
cTexto += "A"														// 005 - 005 -> Produto Alimentacao
cTexto += "02"														// 003 - 004 -> Fixo 02
cTexto += "2"														// 005 - 005 -> 2
cTexto += fGerStr(26,SM0->M0_NOMECOM)  			    	// 006 - 031 -> Nome do Depto
cTexto += fGerStr(4,"R")										// 032 - 035 -> Tipo de Logradouro
cTexto += fGerStr(30,mv_par23)					   		// 036 - 065 -> Nome do Logradouro
cTexto += fGerZero(6,mv_par24)							   // 066 - 071 -> Numero do Logradouro
cTexto += mv_par25												// 072 - 081 -> Complemento do Logradouro
cTexto += fGerStr(25,mv_par27)			      			// 082 - 106 -> Municipio
cTexto += fGerStr(15,mv_par26)	      					// 107 - 121 -> Bairro
cTexto += Subst(Subst(mv_par28,1,5),1,5)				   // 122 - 126 -> CEP
cTexto += mv_par29												// 127 - 128 -> Estado
cTexto += fGerStr(20,mv_par30)	      					// 129 - 148 -> Responsavel
cTexto += Subst(Subst(mv_par28,5,3),5,3)				   // 149 - 151 -> Complemento CEP
cTexto += Space(7)												// 152 - 158 -> Reservado
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TAE"
	TMPT->CODIGO	:= SM0->M0_CODIGO+SM0->M0_CODFIL
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif
aTotVal[TOTDET] += 1
Return

*---------------------*
//GERANDO O LOTE TAF //
*---------------------*
Static Function fGerTAF()

cTexto := "T"														// 001 - 001 -> Fixo T
cTexto += "A"														// 002 - 002 -> A Alimentacao
cTexto += "02"														// 003 - 004 -> Fixo 02
cTexto += "3"														// 005 - 005 -> Fixo 3
cTexto += fGerStr(26,SRA->RA_DPTKT)								   // 006 - 031 -> Codigo do Departamento
cTexto += fGerZero(12,SRA->RA_CIC)									// 032 - 043 -> Codigo do Funcionario
cTexto += GravaData(SRA->RA_NASC,.F.,5)								// 044 - 051 -> Data de Nascimento
cTexto += Space(18)													// 052 - 069 -> Branco
cTexto += fGerStr(26,Posicione("SZ0",1,xFilial("SZ0") + SRA->RA_DPTKT,"Z0_DESC"))	   // 070 - 095 -> Nome do Depto LRS5
cTexto += "00101"													// 096 - 100 -> Preencher 00101
cTexto += StrZero(Round(nTotBen * 100,2),9)							// 101 - 109 -> Valor Total do Beneficio
cTexto += "A"														// 110 - 110 -> Produto
cTexto += "E"														// 111 - 111 -> Eletronico
cTexto += fGerStr(30,SRA->RA_NOME)									// 112 - 141 -> Nome do Funcionario
cTexto += Space(17)													// 142 - 158 -> Brancos
cTexto += "0"														// 159 - 164 -> Sequencial
If RecLock("TMPT",.T.)
	TMPT->TIPREG	:=	"TAF"
	TMPT->TEXTO		:= cTexto
	MSunLock()
Endif
aTotVal[TOTFUA] += 1
aTotVal[TOTTVA] += nTotBen
aTotVal[TOTDET] += 1
Return

*----------------------*
//GERANDO O LOTE TTAE //
*----------------------*
Static Function fGerTTAE()
cTexto := "T"														// 001 - 001 -> Tipo do Registro
cTexto += "A"														// 002 - 002 -> Alimentacao
cTexto += "02"														// 003 - 003 -> 02
cTexto += "9"														// 005 - 005 -> Tipo de Registro
cTexto += StrZero(aTotVal[TOTFUA],8)								// 006 - 013 -> Total de Funcionarios
cTexto += StrZero(aTotVal[TOTTVA] * 100,14)							// 014 - 027 -> Valor Total dos Funcionarios
cTexto += Space(131)												// 028 - 158 -> Brancos
cTexto += StrZero(nSeq,6)											// 159 - 164 -> Controle Sequencia
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
aTotVal[TOTTRA]	+= 1
Return

*-----------------------*
//GERANDO O LOTE LSUP9 //
*-----------------------*
Static Function fGerLSUP9()
cTexto := "LSUP9"													// 001 - 005 -> Tipo do Registro
cTexto += StrZero(aTotVal[TOTHEA],8)						// 006 - 013 -> Total Header´s
cTexto += StrZero(aTotVal[TOTTRA],8)						// 014 - 021 -> Total Trailler´s
cTexto += StrZero(aTotVal[TOTDET],8)						// 022 - 029 -> Total Registros
cTexto += Space(277)												// 030 - 306 -> Brancos
cTexto += CRLF
fGravaReg(AllTrim(cTexto))
Return

*------------------------------*
//FUNCAO PARA INCLUIR ESPACOS //
*------------------------------*
Static Function fGerStr(nNum,cVaria)
Local cVar
cVar := AllTrim(cVaria) + Space(nNum)
cVar := Subst(cVar,1,nNum)
Return(cVar)

*----------------------------*
//FUNCAO PARA INCLUIR ZEROS //
*----------------------------*
Static Function fGerZero(nNum,cVaria)
Local cVar
cVar := AllTrim(cVaria)
While Len(cVar) < nNum
	cVar := "0" + cVar
End
Return(cVar)

*----------------------------*
//FUNCAO PARA CRIAR ARQ DBF //
*----------------------------*
Static Function fCriaDBF()
Local aCamp 	:= {}
Local cInd		:= ""

aadd(aCamp,{'TIPREG','C',5,0})
aadd(aCamp,{'CODIGO','C',8,0})
aadd(aCamp,{'TEXTO','C',310,0})

cArq := Criatrab(aCamp,.t.)

dbUseArea(.t.,,cArq,'TMPT')
dbSelectArea('TMPT')

cArqInd := CriaTrab(Nil,.F.)
cInd := "TIPREG + CODIGO"

IndRegua("TMPT",cArqInd,cInd,,,"Selecionando Registros")
Return

*-------------------------------*
//FUNCAO PARA GRAVAR REGISTROS //
*-------------------------------*
Static Function fGravaReg(cLin)
If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
	If !MsgYesNo('Ocorreu um erro na grava‡„o do arquivo '+AllTrim(cNomeArq)+'.   Continua?','Aten‡„o!')
		lContinua := .F.
		Return
	Endif
Endif
Return

*-----------------------------------------------*
//FUNCAO PARA SELECIONAR DIRETORIO DE GARVACAO //
*-----------------------------------------------*
Static Function fGetPath()
Local cRet  :=Alltrim(ReadVar())
Local cPath  := cNomeArq
oWnd := GetWndDefault()
While .T.
	If Empty(cPath)
		cPath := cGetFile( "Arquivos Texto de Importacao | *.TXT ",OemToAnsi("Selecione Arquivo"))
	EndIf
	If Empty(cPath)
		Return .F.
	EndIf
	&cRet := cPath
	Exit
EndDo
If oWnd != Nil
	GetdRefresh()
EndIf
Return .T.

*---------------------------------*
//FUNCAO PARA CRIAR AS PERGUNTAS //
*---------------------------------*
Static Function ValidPerg()
aRegs    	:=	{}
nSX1Order	:=	SX1->(IndexOrd())
SX1->(dbSetOrder(1))
cPerg	:=	PadR(cPerg,10)
aAdd(aRegs,{cPerg,'01','Data de Referencia      ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'02','Refeicao                ?','','','mv_ch2','N',01,0,0,'C','           ','mv_par02','Sim            ','','','','','Nao          ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'03','Transporte              ?','','','mv_ch3','N',01,0,0,'C','           ','mv_par03','Sim            ','','','','','Nao          ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'04','Filial De               ?','','','mv_ch5','C',02,0,0,'G','           ','MV_PAR04','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SM0','','',''})
aAdd(aRegs,{cPerg,'05','Filial Ate              ?','','','mv_ch6','C',02,0,0,'G','NaoVazio   ','mv_par05','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SM0','','',''})
aAdd(aRegs,{cPerg,'06','Matricula De            ?','','','mv_ch7','C',06,0,0,'G','           ','mv_par06','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA','','',''})
aAdd(aRegs,{cPerg,'07','Matricula Ate           ?','','','mv_ch8','C',06,0,0,'G','NaoVazio   ','mv_par07','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA','','',''})
aAdd(aRegs,{cPerg,'08','Centro de Custo De      ?','','','mv_ch9','C',20,0,0,'G','           ','mv_par08','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SI3','','',''})
aAdd(aRegs,{cPerg,'09','Centro de Custo Ate     ?','','','mv_cha','C',20,0,0,'G','NaoVazio   ','mv_par09','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SI3','','',''})
aAdd(aRegs,{cPerg,'10','Situacoes a Imprimir    ?','','','mv_chb','C',05,0,0,'G','fSituacao  ','mv_par10','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'11','Categorias a Imprimir   ?','','','mv_chc','C',12,0,0,'G','fCategoria ','mv_par11','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'12','Utilizacao De           ?','','','mv_chd','D',08,0,0,'G','           ','mv_par12','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'13','Utilizacao Ate          ?','','','mv_che','D',08,0,0,'G','           ','mv_par13','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'14','VT - Dt Entrega Minima  ?','','','mv_chf','D',08,0,0,'G','           ','mv_par14','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'15','VT - Dt Entrega Maxima  ?','','','mv_chg','D',08,0,0,'G','           ','mv_par15','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'16','VR - Data Entrega       ?','','','mv_chh','D',08,0,0,'G','           ','mv_par16','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'17','Perc do Kit             ?','','','mv_chj','N',06,2,0,'G','           ','mv_par17','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'18','Valor Ponto de Entrega  ?','','','mv_chk','N',12,2,0,'G','NaoVazio   ','mv_par18','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'19','Cod. Cliente Eletronico ?','','','mv_chm','C',10,0,0,'G','NaoVazio   ','mv_par19','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'20','Usuário do Sistema      ?','','','mv_chn','C',08,0,0,'G','NaoVazio   ','mv_par20','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'21','Nome do Arquivo         ?','','','mv_cho','C',25,0,0,'G','           ','mv_par21','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'22','Pedido                  ?','','','mv_chp','N',01,0,0,'C','           ','mv_par22','Normal         ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'23','Logradouro Entrega      ?','','','mv_chq','C',30,0,0,'G','NaoVazio   ','mv_par23','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'24','N. Logradouro Entrega   ?','','','mv_chr','C',06,0,0,'G','NaoVazio   ','mv_par24','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'25','Complemento Entrega     ?','','','mv_chs','C',10,0,0,'G','           ','mv_par25','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'26','Bairro Entrega          ?','','','mv_cht','C',15,0,0,'G','           ','mv_par26','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'27','Municipio Entrega       ?','','','mv_chu','C',25,0,0,'G','NaoVazio   ','mv_par27','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'28','CEP Entrega             ?','','','mv_chv','C',09,0,0,'G','NaoVazio   ','mv_par28','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'29','UF Entrega              ?','','','mv_chx','C',02,0,0,'G','NaoVazio   ','mv_par29','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'30','Responsavel             ?','','','mv_chy','C',20,0,0,'G','NaoVazio   ','mv_par30','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'31','Telefone Responsavel    ?','','','mv_chz','C',08,0,0,'G','NaoVazio   ','mv_par31','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'32','Imprime Lista Assinatura?','','','mv_ch0','N',01,0,0,'C','           ','mv_par32','Sim            ','','','','','Não          ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'33','Intervalo Matricula I   ?','','','mv_chi','C',56,0,0,'G','           ','mv_par33','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'34','Intervalo Matricula II  ?','','','mv_ch4','C',56,0,0,'G','           ','mv_par34','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'35','Intervalo Matricula III ?','','','mv_chl','C',56,0,0,'G','           ','mv_par35','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'36','Intervalo Matricula IV  ?','','','mv_chw','C',56,0,0,'G','           ','mv_par36','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'37','Dta SRH De              ?','','','mv_ch4','D',08,0,0,'G','           ','mv_par37','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'38','Dta SRH Ate             ?','','','mv_ch0','D',08,0,0,'G','           ','mv_par38','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'39','Dias Compl Seg/Sex      ?','','','irl_01','N',02,0,0,'G','           ','mv_par39','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'40','Dias Compl Seg/Sab      ?','','','irl_02','N',02,0,0,'G','           ','mv_par40','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})
aAdd(aRegs,{cPerg,'41','Gera BUM                ?','','','irl_03','N',01,0,0,'C','           ','mv_par41','Sim            ','','','','','Nao          ','','','','','             ','','','','','              ','','','','','               ','','','','    ','','',''})

For nX:=1 to Len(aRegs)
	If !SX1->(dbSeek(cPerg+aRegs[nX,2]))
		RecLock("SX1",.T.)
		For nY:=1 to FCount()
			If nY <= Len(aRegs[nX])
				SX1->(FieldPut(nY,aRegs[nX,nY]))
			Endif
		Next nY
		MsUnlock()
	Endif
Next nX
SX1->(dbSetOrder(nSX1Order))
Return


*---------------------------------------------------*
//FUNCAO PARA CRIAR O CADASTRO DE LOCAL DE ENTREGA //
*---------------------------------------------------*
User Function AxCadSZ0()

AxCadastro("SZ0","Cadastro Local de Entrega")

Return

*----------------------------------------------------*
//FUNCAO PARA REALIZAR DE/PARA DE CODIGO DE EMPRESA //
*----------------------------------------------------*
Static Function fDePara(aEmp) 

Local aArea:=GetArea()

dbSelectArea("SM0")
dbGoTop()
While !EOF()
	aAdd(aEmp,{SM0->M0_CODFIL,SM0->M0_CGC,SM0->M0_NOMECOM})
dbSkip()
End

RestArea(aArea)
Return

*------------------------------------------------------------*
//FUNCAO PARA REALIZAR O DESCONTO DE ADIANTAMENTO REALIZADO //
*------------------------------------------------------------*
Static Function fDescVR(cFilMat_) 

Local aArea := GetArea() 
Local _xQtdN:= 0
Local _xQtdP:= 0      
Local _xVlrP:= 0
Local _xVlrN:= 0
Local _xTpQ := ""
Local _xTpV := ""
Local _xVlr:= 0
Local _xQtd:= 0 

_aAdt := {}

cQRY_X := " SELECT * FROM " + RetSqlName("SZ8")
cQRY_X += " WHERE Z8_FILIAL = '" + Substr(cFilMat_,1,2) + "'"
cQRY_X += " AND Z8_MAT = '" + Substr(cFilMat_,3,6) + "'"  
cQRY_X += " AND Z8_DATA >= '" + DtoS(dUtilDe) + "' AND Z8_DATA <= '" + DtoS(dUtilAte) + "'"
cQRY_X += " AND Z8_FLAG = '0' "                       
cQRY_X += " AND D_E_L_E_T_ <> '*' " 

TcQuery cQRY_X New Alias "SZ8NEW"

DbSelectArea("SZ8NEW")
DbGotop()
While !SZ8NEW->(Eof())

	If SZ8NEW->Z8_TIPO == "0" .And. SZ8NEW->Z8_REF == "1" 		//Subtrai e Quantidade 
		_xQtdN += SZ8NEW->Z8_QUANT  
	ElseIf SZ8NEW->Z8_TIPO == "1" .And. SZ8NEW->Z8_REF == "1" 	//Soma e Quantidade		
		_xQtdP += SZ8NEW->Z8_QUANT 
	EndIf
	
	If SZ8NEW->Z8_TIPO == "0" .And. SZ8NEW->Z8_REF == "0" 		//Subtrai e Valor
		_xVlrN += SZ8NEW->Z8_VLR  
	ElseIf SZ8NEW->Z8_TIPO == "1" .And. SZ8NEW->Z8_REF == "0" 	//Soma e Valor		
		_xVlrP += SZ8NEW->Z8_VLR 
	EndIf
	 

SZ8NEW->(dbSkip())
EndDo   

If (_xVlrP > 0)  .Or. (_xVlrN > 0) 
	If _xVlrP > _xVlrN
		_xVlr := (_xVlrP - _xVlrN)  
		_xTpV  := "1" //SOMA
	ElseIf _xVlrP < _xVlrN
		_xVlr := (_xVlrN - _xVlrP)  
		_xTpV  := "0" //SUBTRAI
	EndIf
EndIf


If (_xQtdN > 0)  .Or. (_xQtdP > 0) 
	If _xQtdP > _xQtdN
		_xQtd  := (_xQtdP - _xQtdN)  
		_xTpQ  := "1"  //SOMA
	ElseIf _xQtdP < _xQtdN
		_xQtd  := (_xQtdN - _xQtdP)  
		_xTpQ  := "0" //SUBTRAI
	EndIf
EndIf

If (_xQtd > 0) .Or. (_xVlr > 0) 
	aAdD(_aAdt,{_xTpQ,_xQtd,_xTpV,_xVlr})
EndIf
   
SZ8NEW->(DBCLOSEAREA())      

cQRY_XY := "UPDATE " + RetSqlName("SZ8")
cQRY_XY += " SET Z8_FLAG = '1', Z8_DTAPED = '" + DTOS(DATE()) + "' "  
cQRY_XY += " WHERE Z8_FILIAL = '" + Substr(cFilMat_,1,2) + "'"
cQRY_XY += " AND Z8_MAT = '" + Substr(cFilMat_,3,6) + "'"  
cQRY_XY += " AND Z8_DATA >= '" + DtoS(dUtilDe) + "' AND Z8_DATA <= '" + DtoS(dUtilAte) + "'"
cQRY_XY += " AND Z8_FLAG = '0' "                       
cQRY_XY += " AND D_E_L_E_T_ <> '*' "    

tcSqlExec(cQRY_XY)


RestArea(aArea)

Return()

*-------------------------------------------------------*
//FUNCAO PARA GRAVAR BACKUP DO CALCULO NA TABELA - SZ4 //
*-------------------------------------------------------*
Static Function fGravaSZ4()
Local nx:=0   
Local xy:=0

For nx := 1 To Len(aFuncsVR_)
			IF !SZ4->(dbSeek(aFuncsVR_[nx,1] + aFuncsVR_[nx,2] + Str(aFuncsVR_[nx,6],2,0) + aFuncsVR_[nx,10] + DtoS(aFuncsVR_[nx,9]) ))	 // Filial + Mat + Qtd + MesAno
		  		RecLock("SZ4",.T.) 
			Else
				RecLock("SZ4",.F.) 
			EndIF
				SZ4->Z4_FILIAL  := aFuncsVR_[nx,1]
				SZ4->Z4_MAT     := aFuncsVR_[nx,2]    
				SZ4->Z4_CC      := aFuncsVR_[nx,3]  
				SZ4->Z4_COD     := aFuncsVR_[nx,4]  
				SZ4->Z4_DESC    := aFuncsVR_[nx,5]
				SZ4->Z4_QTD     := aFuncsVR_[nx,6]
				SZ4->Z4_VALUNIT := aFuncsVR_[nx,7]
				SZ4->Z4_VALTOT  := aFuncsVR_[nx,8] 
				SZ4->Z4_DATARQ	:= aFuncsVR_[nx,9]
				SZ4->Z4_MESANO 	:= aFuncsVR_[nx,10]
				SZ4->Z4_TIPO 	:= aFuncsVR_[nx,11]
			SZ4->(MsUnlock())
Next nx
aFuncsVR_:= {} // Reiniciando o array com os dados dos funcionarios  


For xy := 1 To Len(aFCplVR_)
			IF !SZ4->(dbSeek(aFCplVR_[xy,1] + aFCplVR_[xy,2] + Str(aFCplVR_[xy,6],2,0) + aFCplVR_[xy,10] + DtoS(aFCplVR_[xy,9])))	 // Filial + Mat + Qtd + MesAno
		  		RecLock("SZ4",.T.) 
			Else
				RecLock("SZ4",.F.) 
			EndIF
				SZ4->Z4_FILIAL  := aFCplVR_[xy,1]
				SZ4->Z4_MAT     := aFCplVR_[xy,2]    
				SZ4->Z4_CC      := aFCplVR_[xy,3]  
				SZ4->Z4_COD     := aFCplVR_[xy,4]  
				SZ4->Z4_DESC    := aFCplVR_[xy,5]
				SZ4->Z4_QTD     := aFCplVR_[xy,6]
				SZ4->Z4_VALUNIT := aFCplVR_[xy,7]
				SZ4->Z4_VALTOT  := aFCplVR_[xy,8] 
				SZ4->Z4_DATARQ	:= aFCplVR_[xy,9]
				SZ4->Z4_MESANO 	:= aFCplVR_[xy,10]
				SZ4->Z4_TIPO 	:= aFCplVR_[xy,11]				
			SZ4->(MsUnlock())
Next xy
aFCplVR_:= {} // Reiniciando o array com os dados dos funcionarios
Return                         

*-------------------------------------------------------*
//FUNCAO PARA GRAVAR BACKUP DO CALCULO NA TABELA - SZ3 //
*-------------------------------------------------------*
Static Function fGravaSZ3()

Local cQuery
  
cQuery := "SELECT * FROM " + RETSQLNAME("SR0")
cQuery += " WHERE R0_VALCAL > 0 "
cQuery += " AND R0_FILIAL >= '" + cFilDeVT + "' AND R0_FILIAL <= '" + cFilAteVT + "'"
If lIntervalo
	cQuery += " AND R0_MAT IN " + cIntMat  
Else
	cQuery += " AND R0_MAT >= '" + cMatDeVT + "' AND R0_MAT <= '" + cMatAteVT + "'"
EndIf
cQuery += " AND D_E_L_E_T_<>'*'"
cQuery += " ORDER BY R0_FILIAL, R0_MAT" 
cQuery := CHANGEQUERY(cQuery)     

If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"
                                                                    
DBSelectArea("ARQTRB") 
dbGoTop()           
While !ARQTRB->(EOF())  
		IF !SZ3->(dbSeek(ARQTRB->R0_FILIAL  + ARQTRB->R0_MAT + AllTrim(ARQTRB->R0_CODIGO) + Str(ARQTRB->R0_QDIACAL,3,0) + _MesAno_ + DtoS(Date()) ))	
//APOS ATUALIZACAO DEVERA USAR ESTA LINHA --  IF !SZ3->(dbSeek(ARQTRB->R0_FILIAL  + ARQTRB->R0_MAT + ARQTRB->R0_COD + Str(ARQTRB->R0_QDIACAL,3,0) + _MesAno_ + DtoS(Date()) ))	
			RecLock("SZ3",.T.) 
		Else                   
			RecLock("SZ3",.F.) 
		EndIf
			SZ3->Z3_FILIAL  := ARQTRB->R0_FILIAL 
			SZ3->Z3_MAT     := ARQTRB->R0_MAT    
			SZ3->Z3_MEIO    := AllTrim(ARQTRB->R0_CODIGO) //ARQTRB->R0_CODIGO
			SZ3->Z3_DESC    := Left(POSICIONE("SRN",1,xFILIAL("SRN") + AllTrim(ARQTRB->R0_CODIGO), "RN_DESC") + Space(15),15) // Left(POSICIONE("SRN",1,xFILIAL("SRN") + ARQTRB->R0_CODIGO, "RN_DESC") + Space(15),15
			SZ3->Z3_DIASPRO := ARQTRB->R0_DIASPRO 
			SZ3->Z3_QDIAINF := ARQTRB->R0_QDIAINF 
			SZ3->Z3_QDNUTIL := ARQTRB->R0_QDNUTIL 
			SZ3->Z3_QDIACAL := ARQTRB->R0_QDIACAL 
			SZ3->Z3_VALCAL  := ARQTRB->R0_VALCAL  
			SZ3->Z3_QDIADIF := ARQTRB->R0_QDIADIF 
			SZ3->Z3_VALDIF  := ARQTRB->R0_VALDIF  
			SZ3->Z3_CC      := ARQTRB->R0_CC   
			SZ3->Z3_SALBASE := ARQTRB->R0_SALBASE  
			SZ3->Z3_MESANO	:= _MesAno_ 
			SZ3->Z3_DATARQ	:= Date()
			SZ3->Z3_TIPO	:= "N"
						
			SZ3->(MsUnlock())
ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf   

For n := 1 To Len(aFuncsVT_)   

	c1 := Alltrim(aFuncsVT_[n,1])    //Filial
	c2 := AllTrim(aFuncsVT_[n,2])    //Matricula
	c3 := AllTrim(aFuncsVT_[n,3])    //Codigo
	n1 := aFuncsVT_[n,8]		     //Quantidade de Dias
	c4 := AllTrim(aFuncsVT_[n,14])    //MesAno    
	c5 := DtoS(Date())
	
	IF !SZ3->(dbSeek(c1  + c2 + c3 + Str(n1,3,0) + c4 + c5))	
				RecLock("SZ3",.T.) 
			Else                   
				RecLock("SZ3",.F.) 
			EndIf
			
			SZ3->Z3_FILIAL  := aFuncsVT_[n,1]
			SZ3->Z3_MAT     := aFuncsVT_[n,2]   
			SZ3->Z3_MEIO    := aFuncsVT_[n,3] 
			SZ3->Z3_DESC    := aFuncsVT_[n,4]
			SZ3->Z3_DIASPRO := aFuncsVT_[n,5] 
			SZ3->Z3_QDIAINF := aFuncsVT_[n,6] 
			SZ3->Z3_QDNUTIL := aFuncsVT_[n,7]
			SZ3->Z3_QDIACAL := aFuncsVT_[n,8]
			SZ3->Z3_VALCAL  := aFuncsVT_[n,9]
			SZ3->Z3_QDIADIF := aFuncsVT_[n,10]
			SZ3->Z3_VALDIF  := aFuncsVT_[n,11]
			SZ3->Z3_CC      := aFuncsVT_[n,12]
			SZ3->Z3_SALBASE := aFuncsVT_[n,13]
			SZ3->Z3_MESANO	:= aFuncsVT_[n,14]
			SZ3->Z3_DATARQ	:= Date()
			SZ3->Z3_TIPO	:= "C"  
			
	SZ3->(MsUnlock())

Next n

Return   

*---------------------------------------------------------*
//FUNCAO PARA GERAR ARQUIVO COM O CALCULO REALIZADO - VR //
*---------------------------------------------------------*
User Function BkpVR()

Local nOpca 		:= 0
Local aRegs			:={}
Local cPerg 		:= Padr("EXPVR",Len(SX1->X1_GRUPO))
Local aSays			:={ }, aButtons:= { } 
Local cTextAviso 	:= ""
Private lAbortPrint := .F.
Private cFilSRA   	:= ""  
Private lExport   	:= .F.
	
cCadastro := OemToAnsi("Exportar Calculo de VR") 

Aadd(aRegs,{cPerg,"01","Per De (MMAAAA)?","","","mv_ch1","C",006,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"02","Per Ate(MMAAAA)?","","","mv_ch2","C",006,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"03","Nome Arquivo   ?","","","mv_ch3","C",030,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})

AjustaSx1(aRegs)
	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Exportar Calculo de VR" ) ) 
	
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
FormBatch( cCadastro, aSays, aButtons )
		
If nOpca == 1
	Processa({|lEnd| GeraArqVR(),"Geracao"})
	IF lExport 
		MsgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR03)) 
	EndIF
Endif

Return Nil

Static Function GeraArqVR()

Local cQuery	:= ""
Local cTxT		:= "" 
Local nRet
Local dPerDe    := MV_PAR01
Local dPerAte   := MV_PAR02
Local cPathArq  := AllTrim(mv_par03)  

If Empty(dPerDe) .Or. Empty(dPerAte) .Or. Empty(cPathArq)       
	MsgAlert("Existem campos obrigatorios nao preenchidos !")
	Return()
EndIf	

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

cQuery := "SELECT * FROM " + RETSQLNAME("SZ4")
cQuery += " WHERE Z4_MESANO >= '" + dPerDe + "' AND Z4_MESANO <= '" + dPerAte + "'" 	
cQuery += " AND D_E_L_E_T_<>'*' "
cQuery += " ORDER BY Z4_FILIAL, Z4_MAT" 
cQuery := CHANGEQUERY(cQuery)     

If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"//CRIA ARQUIVO TEMPORARIO

cTxT := "FILIAL"    + Space(02)
cTxT += "MATRICULA" + Space(01)
cTxT += "COD" 		+ Space(01)                 
cTxt += "DESCRICAO" + Space(07)
cTxT += "QUANTIDADE"+ Space(02)
cTxT += "VAL UNIT"	+ Space(02)
cTxT += "VAL TOTAL" + Space(02)
cTxT += "C CUSTO"   + Space(03)
cTxT += "DATA"		+ Space(07)
cTxT += "MES/ANO"   + Space(02)
fGrava(cTxT,500)
                                                                     
DBSelectArea("ARQTRB") //ABRE O ARQUIVO TEMPORARIO
dbGoTop()             // ALINHA NO PRIMEIRO REGISTRO
While !ARQTRB->(EOF())  
        			
		cTxT := ARQTRB->Z4_FILIAL  	+ Space(06)
		cTxT += ARQTRB->Z4_MAT		+ Space(04)
		cTxT += ARQTRB->Z4_COD  	+ Space(02) 
		cTxT += ARQTRB->Z4_DESC 	+ Space(01)
		cTxT += Transform(ARQTRB->Z4_QTD,'@E 999')+ Space(09)
		cTxT += Transform(ARQTRB->Z4_VALUNIT ,'@E 999.99')+ Space(05)
		cTxT += Transform(ARQTRB->Z4_VALTOT ,'@E 999.99')+ Space(04)
		cTxT += ARQTRB->Z4_CC		+ Space(01)
		cTxT += Substr(ARQTRB->Z4_DATARQ,7,2) + "/" +Substr(ARQTRB->Z4_DATARQ,5,2) + "/" + Substr(ARQTRB->Z4_DATARQ,1,4)	+ Space(01) 
		cTxT += ARQTRB->Z4_MESANO 
		fGrava(cTxT,500)   						
		
		lExport := .T.

ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
  	
EndDo

If Select("ARQTRB") > 0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Fclose(nHandle)

Return()        

*---------------------------------------------------------*
//FUNCAO PARA GERAR ARQUIVO COM O CALCULO REALIZADO - VT //
*---------------------------------------------------------*

User Function BkpVT()

Local nOpca 		:= 0
Local aRegs			:={}
Local cPerg			:= Padr("EXPVT",Len(SX1->X1_GRUPO))
Local aSays			:={ }, aButtons:= { }  
Local cTextAviso 	:= ""
Private lAbortPrint := .F.
Private cFilSRA   	:= ""  
Private lCopia	  	:= .F.
Private lExport   	:= .F.
	
cCadastro := OemToAnsi("Exportar do Calculo de VT") 

Aadd(aRegs,{cPerg,"01","Per De (MMAAAA)?","","","mv_ch1","C",006,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"02","Per Ate(MMAAAA)?","","","mv_ch2","C",006,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   "})
Aadd(aRegs,{cPerg,"03","Nome Arquivo   ?","","","mv_ch3","C",030,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})

AjustaSx1(aRegs) 
	
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Exportar Calculo de VT" ) ) 
	
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
FormBatch( cCadastro, aSays, aButtons )
		
If nOpca == 1
	Processa({|lEnd| GeraArqVT(),"Geracao"})
	IF lExport 
		MsgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR03)) 
	EndIF
Endif

Return Nil

Static Function GeraArqVT()

Local cQuery	:= ""
Local cTxT		:= "" 
Local nRet
Local dPerDe    := MV_PAR01
Local dPerAte   := MV_PAR02
Local cPathArq  := AllTrim(mv_par03)  

If Empty(dPerDe) .Or. Empty(dPerAte) .Or. Empty(cPathArq)       
	MsgAlert("Existem campos obrigatorios nao preenchidos !")
	Return()
EndIf	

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

cQuery := "SELECT * FROM " + RETSQLNAME("SZ3")
cQuery += " WHERE Z3_MESANO >= '" + dPerDe + "' AND Z3_MESANO <= '" + dPerAte + "'" 	
cQuery += " AND D_E_L_E_T_<>'*' "
cQuery += " ORDER BY Z3_FILIAL, Z3_MAT" 
cQuery := CHANGEQUERY(cQuery)                                 


If Select("ARQTRB") >0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery NEW ALIAS "ARQTRB"//CRIA ARQUIVO TEMPORARIO

cTxT := "FILIAL"    + Space(02)
cTxT += "MATRICULA" + Space(01)
cTxT += "COD" 		+ Space(01)                 
cTxt += "DESCRICAO" + Space(07)
cTxT += "DIAS PROP"	+ Space(02)
cTxT += "QT DIA" 	+ Space(02)
cTxT += "QT N UTIL" + Space(01)
cTxT += "QT TOTAL"  + Space(02)
cTxT += "VALOR TOT" + Space(02)
cTxT += "QT DIF"	+ Space(02)		
cTxT += "VALOR DIF" + Space(02)
cTxT += "C CUSTO"   + Space(03)
cTxT += "DATA"		+ Space(07)
cTxT += "MES/ANO"   + Space(02)
fGrava(cTxT,500)
                                                                  
DBSelectArea("ARQTRB") //ABRE O ARQUIVO TEMPORARIO
dbGoTop()             // ALINHA NO PRIMEIRO REGISTRO
While !ARQTRB->(EOF())  
	cTxT := ARQTRB->Z3_FILIAL  	+ Space(06)
	cTxT += ARQTRB->Z3_MAT		+ Space(04)
	cTxT += ARQTRB->Z3_MEIO 	+ Space(02) 
	cTxT += ARQTRB->Z3_DESC 	+ Space(01)
	cTxT += Transform(ARQTRB->Z3_DIASPRO,'@E 999')+ Space(09)
	cTxT += Transform(ARQTRB->Z3_QDIAINF,'@E 999')+ Space(05)
	cTxT += Transform(ARQTRB->Z3_QDNUTIL,'@E 999')+ Space(07)
	cTxT += Transform(ARQTRB->Z3_QDIACAL,'@E 999')+ Space(07)
	cTxT += Transform(ARQTRB->Z3_VALCAL ,'@E 999.99')+ Space(05)
	cTxT += Transform(ARQTRB->Z3_QDIADIF,'@E 999')+ Space(05)
	cTxT += Transform(ARQTRB->Z3_VALDIF ,'@E 999.99')+ Space(04)
	cTxT += ARQTRB->Z3_CC		+ Space(01)
	cTxT += Substr(ARQTRB->Z3_DATARQ,7,2) + "/" +Substr(ARQTRB->Z3_DATARQ,5,2) + "/" + Substr(ARQTRB->Z3_DATARQ,1,4)	+ Space(01) 
	cTxT += ARQTRB->Z3_MESANO
	fGrava(cTxT,500)   
	
	lExport := .T.				

ARQTRB->(dbSkip()) //PULA PARA O PROXIMO REGISTRO DO ARQUIVO TEMPORARIO
  	
EndDo

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Fclose(nHandle)        

Return()

Static Function fGrava( cConteudo, nbytes )
Local cMsg

cConteudo := Left(cConteudo+Space(nBytes),nBytes)+CHR(13)+CHR(10)

Fwrite(nHandle,cConteudo,Len(cConteudo))

If Ferror() # 0
	cMsg := "Erro de gravacao, codigo DOS:" + STR(Ferror(),2) 
	Help(" ",1, , ,cMsg )
	Return (.F.)
Endif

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

*----------------------------------------------------*
//FUNCAO RESPONSAVEL POR CALCULAR QTD DE DIAS UTEIS //
*----------------------------------------------------*
Static Function CalcDias_(dUtilDe,dUtilAte,nQtRef_)

Local aAfast   := {}
Local dDataIni := dUtilDe
Local dDataFim := dUtilAte 
Local cDias    := If (SRA->RA_VALEREF=="08" .or. SRA->RA_VALEREF=="09" .or. SRA->RA_VALEREF=="10" .or. SRA->RA_VALEREF=="12" .or. SRA->RA_VALEREF=="16",'234567','23456')//Posicione("SR6",1,xFilial("SR6")+SRA->RA_TNOTRAB,"R6_XDIASVR")

lProp_   := .F. // Reiniciando a variavel proporcional

//-- Verifica Admissao no periodo e diminui o numero de dias a ser pesquisado 
If SRA->RA_ADMISSA > dDataIni
	dDataIni := SRA->RA_ADMISSA 
	lProp_   := .T.
EndIf     

If SRA->RA_XDTAAV < dDataFim .and. !Empty(SRA->RA_XDTAAV)
	dDataFim := SRA->RA_XDTAAV
eNDiF

fRetAfas(dDataIni,dDataFim , , , , , @aAfast ) 

For n := dDataIni to dDataFim
   
   If Str(Dow(dDataIni),1) $ cDias
  
		nPos1 := ascan(aAfast,{|x| !Empty(x[4]) .and. dDataIni >= x[3] .and. dDataIni <= x[4]}  )
		If nPos1 == 0
			nPos1  := ascan(aAfast,{|x| Empty(x[4]) .and. dDataIni >= x[3] .and. dDataIni <= dDataFim  })
		Endif 
	   
		If  nPos1 <= 0  .and. ( Ascan(_aFeriado,{ |x| x[1] = SRA->RA_FILIAL .AND. x[2] = dDataIni } ) = 0 ) 
		    nQtRef_ ++
		Endif

		If nPos1 > 0 // Este IF esta sendo utilizado para verificar se algum dia do periodo houve afastamento
			lProp_ := .T.
		EndIf
		
   EndIf
  
   dDataIni ++

Next

Return

*------------------------------------------------------------*
//FUNCAO RESPONSAVEL POR VERIFICAR O CALENDARIO DE FERIADOS //
*------------------------------------------------------------*
Static Function fFeriado(_dPerIni,_dPerFim)

_aFeriado := {}

DbSelectArea("SP3")
DbGotop()
While !EOF()
   
   dDataFer := If ( SP3->P3_FIXO = "S",CTOD(STRZERO(DAY(SP3->P3_DATA),2)+"/"+STRZERO(MONTH(SP3->P3_DATA),2)+"/"+STRZERO(YEAR(_dPerFim),4)),SP3->P3_DATA)
   If dDataFer < _dPerIni .or. dDataFer > _dPerFim
      DbSkip()
      Loop
   EndIf
   aAdd(_aFeriado,{SP3->P3_FILIAL,dDataFer})
   DbSkip()

EndDo

Return(_aFeriado)

*-----------------------------------------------------*
//FUNCAO RESPONSAVEL POR CARREGAR OS REEMBOLSOS - VT //
*-----------------------------------------------------*
Static Function DiasVTSRH()

Local aArea := GetArea()
Local cQuery_ := ""     
Local cQry__  := ""

nDVTSRH		:= 0 // Zerando a Variavel 

cQuery_ := "SELECT SUM(Z7_QTD) VLTOTAL FROM " + RETSQLNAME("SZ7") + " A "
cQuery_ += " WHERE A.Z7_FILIAL = '" + SRA->RA_FILIAL + "'"
cQuery_ += " AND A.Z7_MAT = '" + SRA->RA_MAT + "'"
cQuery_ += " AND A.Z7_COD = '" + AllTrim(SR0->R0_CODIGO) + "'"
cQuery_ += " AND A.Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND A.Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQuery_ += " AND A.Z7_TIPO = '1' " 
cQuery_ += " AND A.Z7_FLAG = 'N' " 
cQuery_ += " AND A.D_E_L_E_T_ = ' ' " 
cQuery_ += " GROUP BY A.Z7_FILIAL, A.Z7_MAT,A.Z7_COD,A.Z7_MESANO "
cQuery_ := CHANGEQUERY(cQuery_)     

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf

TcQuery cQuery_ New alias "SZ7NEW"

While SZ7NEW->(!eof()) 	                   

   	nDVTSRH += SZ7NEW->VLTOTAL
	
	SZ7NEW->(dbSkip())
EndDo 

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf 

cQry__ := " UPDATE " + RETSQLNAME("SZ7")
cQry__ += " SET Z7_FLAG = 'S' "
cQry__ += " WHERE Z7_FILIAL = '" + SRA->RA_FILIAL + "'"
cQry__ += " AND Z7_MAT = '" + SRA->RA_MAT + "'"
cQry__ += " AND Z7_COD = '" + AllTrim(SR0->R0_CODIGO) + "'"
cQry__ += " AND Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQry__ += " AND Z7_FLAG = 'N' "   
cQry__ += " AND Z7_TIPO = '1' " 
cQry__ += " AND D_E_L_E_T_ = ' ' "  

TcSqlExec( cQry__ )

RestArea(aArea)
Return              

*-----------------------------------------------------*
//FUNCAO RESPONSAVEL POR CARREGAR OS REEMBOLSOS - VR //
*-----------------------------------------------------*
Static Function DiasVRSRH()

Local aArea := GetArea()
Local cQuery_ := ""     
Local cQry__  := ""

nDVRSRH		:= 0 // Zerando a Variavel 

cQuery_ := "SELECT SUM(Z7_QTD) VLTOTAL FROM " + RETSQLNAME("SZ7") + " A "
cQuery_ += " WHERE A.Z7_FILIAL = '" + SRA->RA_FILIAL + "'"
cQuery_ += " AND A.Z7_MAT = '" + SRA->RA_MAT + "'"
cQuery_ += " AND A.Z7_COD = '" + SRA->RA_VALEREF + "'"
cQuery_ += " AND A.Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND A.Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQuery_ += " AND A.Z7_FLAG = 'N' " 
cQuery_ += " AND A.Z7_TIPO = '2' " 
cQuery_ += " AND A.D_E_L_E_T_ = ' ' " 
cQuery_ += " GROUP BY A.Z7_FILIAL, A.Z7_MAT,A.Z7_COD,A.Z7_MESANO "
cQuery_ := CHANGEQUERY(cQuery_)     

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf

TcQuery cQuery_ New alias "SZ7NEW"

While SZ7NEW->(!eof()) 	                   

   	nDVRSRH += SZ7NEW->VLTOTAL
	
	SZ7NEW->(dbSkip())
EndDo 

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf 

cQry_A := " UPDATE " + RETSQLNAME("SZ7")
cQry_A += " SET Z7_FLAG = 'S' "
cQry_A += " WHERE Z7_FILIAL = '" + SRA->RA_FILIAL + "'"
cQry_A += " AND Z7_MAT = '" + SRA->RA_MAT + "'"
cQry_A += " AND Z7_COD = '" + SRA->RA_VALEREF + "'"
cQry_A += " AND Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQry_A += " AND Z7_FLAG = 'N' "   
cQry_A += " AND Z7_TIPO = '2' " 
cQry_A += " AND D_E_L_E_T_ = ' ' "  

TcSqlExec( cQry_A )

RestArea(aArea)
Return

*--------------------------------------------------------------*
//FUNCAO RESPONSAVEL POR CADASTRO DE CONTROLE DE ADIANTAMENTO //
*--------------------------------------------------------------*
User Function AxCadSZ8()

Axcadastro("SZ8", "Controle de Adiant VR") 

Return  

User Function ValidInfo__()

Local cFilSZ8 := cFilAnt
Local cMatSZ8 := M->Z8_MAT
Local cDtaSZ8 := DTOS(M->Z8_DATA)
Local lRet_	  := .F.

If SZ8->(DbSeek(cFilSZ8+cMatSZ8+cDtaSZ8)) 
	MsgAlert("Lancamento em duplicidade, por favor, verifique os dados informados !")
	lRet_	  := .F.                                                                 
Else                                                                                 
	lRet_	  := .T.   
EndIF                                                              

Return(lRet_)

*-----------------------------------------------*
//FUNCAO RESPONSAVEL POR COMPRA DE VT PELA BUM //
*-----------------------------------------------*
Static Function fVrfBum()

Local aArea1 := GetArea() 
Local cQry_  := ""

cQry_ := "SELECT RA_FILIAL, RA_MAT,RA_NOME,RN_XBUM FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SRN") + " B, " + RETSQLNAME("SR0") + " C "
cQry_ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' "
cQry_ += " AND A.RA_FILIAL = '" + SRA->RA_FILIAL + "' AND A.RA_MAT = '" + SRA->RA_MAT + "' "
cQry_ += " AND A.RA_MAT = C.R0_MAT "
cQry_ += " AND A.RA_FILIAL = C.R0_FILIAL "
//cQry_ += " AND B.RN_COD = C.R0_CODIGO "    admin	
cQry_ += " AND B.RN_COD = C.R0_CODIGO "
cQry_ := ChangeQuery(cQry_)			
			
If Select("ARQTRAB") > 0
	dbSelectArea("ARQTRAB")
	dbCloseArea("ARQTRAB")
EndIf
	
TcQuery cQry_ new Alias "ARQTRAB"

DbSelectArea("ARQTRAB")
DbGotop()	
While ARQTRAB->(!eof())
	
	If ARQTRAB->RN_XBUM == "1"
		lGerBUM__ := .T.
	Else
		lVTNorm__ := .T.
	EndIf
	
	ARQTRAB->(dbSkip()) 			
EndDo

If Select("ARQTRAB") > 0 
	dbSelectArea("ARQTRAB")
    dbCloseArea("ARQTRAB")
EndIf

RestArea(aArea1)
Return
